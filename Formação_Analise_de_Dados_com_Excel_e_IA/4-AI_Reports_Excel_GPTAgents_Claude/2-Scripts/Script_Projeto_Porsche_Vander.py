#!/usr/bin/env python3
"""Agente de sanitização da base de vendas Porsche.

Lê um .xlsx com as 12 colunas canônicas, aplica as regras do
Schema_Projeto_Porsche.md e grava um novo .xlsx em que cada coluna
sanitizada aparece logo depois da coluna de origem.

Uso:
    python3 sanitize_porsche.py BasePorsche.xlsx BasePorsche_Tratada.xlsx
"""
import difflib
import re
import sys
from copy import copy
from datetime import date, datetime
from decimal import ROUND_HALF_UP, Decimal

import openpyxl
from openpyxl.styles import Alignment, Font, PatternFill
from openpyxl.utils import get_column_letter

INVALID = "INVALID"

# ---------------------------------------------------------------- números em texto
UNITS = {
    "zero": 0, "one": 1, "two": 2, "three": 3, "four": 4, "five": 5, "six": 6,
    "seven": 7, "eight": 8, "nine": 9, "ten": 10, "eleven": 11, "twelve": 12,
    "thirteen": 13, "fourteen": 14, "fifteen": 15, "sixteen": 16,
    "seventeen": 17, "eighteen": 18, "nineteen": 19,
}
TENS = {"twenty": 20, "thirty": 30, "forty": 40, "fifty": 50, "sixty": 60,
        "seventy": 70, "eighty": 80, "ninety": 90}


def words_to_int(text):
    """'eighty two thousand' -> 82000. Retorna None se não for número por extenso."""
    tokens = [t for t in re.split(r"[\s\-]+", text.lower().strip()) if t and t != "and"]
    if not tokens:
        return None
    total = current = 0
    for t in tokens:
        if t in UNITS:
            current += UNITS[t]
        elif t in TENS:
            current += TENS[t]
        elif t == "hundred":
            current = max(current, 1) * 100
        elif t == "thousand":
            total += max(current, 1) * 1000
            current = 0
        else:
            return None
    return total + current


# ---------------------------------------------------------------- números em dígitos
def parse_number(s):
    """Interpreta '1.200', '1,200', '103.750,00', '153,200.50', '9.5' como Decimal.

    Com os dois separadores, o último é o decimal. Com um só tipo repetido ou
    seguido de exatamente 3 dígitos, é separador de milhar.
    """
    s = s.strip()
    if not re.fullmatch(r"\d[\d.,]*", s):
        return None
    has_dot, has_com = "." in s, "," in s
    if has_dot and has_com:
        dec = "." if s.rfind(".") > s.rfind(",") else ","
        thou = "," if dec == "." else "."
        s = s.replace(thou, "").replace(dec, ".")
    elif has_dot or has_com:
        sep = "." if has_dot else ","
        parts = s.split(sep)
        if len(parts) > 2 or len(parts[-1]) == 3:
            s = "".join(parts)
        else:
            s = ".".join(parts)
    try:
        return Decimal(s)
    except Exception:
        return None


def round_half_up(d):
    return int(d.quantize(Decimal("1"), rounding=ROUND_HALF_UP))


# ---------------------------------------------------------------- datas
MONTHS = {m: i for i, m in enumerate(
    ["january", "february", "march", "april", "may", "june", "july",
     "august", "september", "october", "november", "december"], 1)}
MONTHS.update({k[:3]: v for k, v in list(MONTHS.items())})
MONTHS["sept"] = 9


def _mk(y, m, d):
    try:
        return date(int(y), int(m), int(d)).isoformat()
    except ValueError:
        return INVALID


def sanitize_date(v):
    if isinstance(v, datetime):
        return v.date().isoformat()
    if isinstance(v, date):
        return v.isoformat()
    if not isinstance(v, str):
        return INVALID
    s = v.strip()
    m = re.fullmatch(r"(\d{4})[-/.](\d{1,2})[-/.](\d{1,2})", s)
    if m:
        return _mk(*m.groups())
    m = re.fullmatch(r"(\d{1,2})[/-](\d{1,2})[/-](\d{4})", s)
    if m:
        mo, d, y = m.groups()
        return _mk(y, mo, d)
    m = re.fullmatch(r"(\d{1,2})[/-](\d{1,2})[/-](\d{2})", s)
    if m:
        mo, d, y = m.groups()
        return _mk(2000 + int(y), mo, d)
    m = re.fullmatch(r"([A-Za-z]+)\.?\s+(\d{1,2})(?:st|nd|rd|th)?,?\s+(\d{4})", s)
    if m:
        name, d, y = m.groups()
        mo = MONTHS.get(name.lower())
        return _mk(y, mo, d) if mo else INVALID
    return INVALID


# ---------------------------------------------------------------- modelos
CANON_MODELS = [
    "911 Carrera", "911 Carrera S", "911 Carrera GTS", "911 Turbo", "911 Turbo S",
    "911 GT3", "911 GT3 RS", "911 Dakar", "911 Targa 4", "911 Targa 4S",
    "718 Cayman", "718 Cayman S", "718 Cayman GT4 RS", "718 Boxster",
    "718 Boxster GTS", "718 Spyder RS", "Cayenne", "Cayenne S", "Cayenne Coupe",
    "Cayenne E-Hybrid", "Cayenne Turbo", "Cayenne Turbo GT", "Macan", "Macan S",
    "Macan T", "Macan GTS", "Macan Electric", "Panamera", "Panamera 4",
    "Panamera 4S", "Panamera Turbo", "Panamera Turbo S", "Panamera 4 E-Hybrid",
    "Taycan", "Taycan 4S", "Taycan GTS", "Taycan Turbo", "Taycan Turbo S",
    "Taycan Cross Turismo",
]
_MODEL_KEY = {re.sub(r"[\s\-]+", " ", m.lower()): m for m in CANON_MODELS}


def sanitize_model(v):
    if v is None or str(v).strip() == "":
        return INVALID
    s = re.sub(r"\s+", " ", str(v).strip())
    key = re.sub(r"[\s\-]+", " ", s.lower())
    if key in _MODEL_KEY:
        return _MODEL_KEY[key]
    # desconhecido: title case, tokens com dígito em maiúsculas (GT4, 4S)
    return " ".join(t.upper() if any(c.isdigit() for c in t) else t.title()
                    for t in s.split(" "))


# ---------------------------------------------------------------- ano do modelo
def sanitize_year(v):
    year = None
    if isinstance(v, (int, float)) and not isinstance(v, bool):
        year = int(v) if float(v).is_integer() else None
    elif isinstance(v, str):
        s = v.strip().lower()
        if re.fullmatch(r"\d{4}", s):
            year = int(s)
        elif re.fullmatch(r"(19|20)[\s\-](\d{2})", s):
            year = int(s[:2]) * 100 + int(s[-2:])
        else:
            tokens = [t for t in re.split(r"[\s\-]+", s) if t]
            if "thousand" in tokens:
                year = words_to_int(s)
            elif len(tokens) >= 2 and tokens[0] in ("nineteen", "twenty"):
                rest = words_to_int(" ".join(tokens[1:])) if tokens[1] != "oh" else None
                if tokens[1] == "oh" and len(tokens) == 3:
                    rest = words_to_int(tokens[2])
                if rest is not None and rest < 100:
                    year = (19 if tokens[0] == "nineteen" else 20) * 100 + rest
    if year is None or not 1990 <= year <= 2035:
        return INVALID
    return year


# ---------------------------------------------------------------- preço
def sanitize_price(v):
    if isinstance(v, bool) or v is None:
        return INVALID
    if isinstance(v, (int, float)):
        amount = Decimal(str(v))
    else:
        s = str(v).strip().lower()
        s = re.sub(r"\b(usd|dollars?)\b|\$", " ", s)
        s = re.sub(r"\s+", " ", s).strip()
        amount = None
        m = re.fullmatch(r"(\d[\d.,]*)\s*k", s)
        if m:
            n = parse_number(m.group(1))
            amount = n * 1000 if n is not None else None
        else:
            n = parse_number(s.replace(" ", ""))
            if n is not None:
                amount = n
            else:
                w = words_to_int(s)
                amount = Decimal(w) if w is not None else None
    if amount is None or amount <= 0:
        return INVALID
    return float(amount.quantize(Decimal("0.01"), rounding=ROUND_HALF_UP))


# ---------------------------------------------------------------- quilometragem
KM_TO_MI = Decimal("0.621371")


def sanitize_mileage(v):
    """Valores sem unidade (numéricos puros na célula) são tratados como milhas."""
    if isinstance(v, bool) or v is None:
        return INVALID
    if isinstance(v, (int, float)):
        d = Decimal(str(v))
        return round_half_up(d) if d >= 0 else INVALID
    s = str(v).strip().lower()
    if s in ("new", "new car", "zero", "zero miles"):
        return 0
    is_km = bool(re.search(r"\bkm\b|kilomet", s))
    s = re.sub(r"kilometers?|kilometres?|\bkm\b|miles?|\bmi\b\.?|\bmi\.|mi$|:", " ", s)
    s = re.sub(r"\s+", " ", s).strip()
    n = parse_number(s.replace(" ", ""))
    if n is None:
        w = words_to_int(s)
        n = Decimal(w) if w is not None else None
    if n is None or n < 0:
        return INVALID
    if is_km:
        n = n * KM_TO_MI
    return round_half_up(n)


# ---------------------------------------------------------------- pagamento
PAYMENT_MAP = {
    "credit card": "Credit Card", "credit": "Credit Card",
    "debit card": "Debit Card", "debit": "Debit Card",
    "bank transfer": "Bank Transfer",
    "wire transfer": "Wire Transfer", "wire": "Wire Transfer",
    "bank wire": "Wire Transfer",
    "financing": "Financing", "finance": "Financing",
    "lease": "Lease", "leasing": "Lease",
    "cash": "Cash",
    "ach": "ACH Payment",
    "crypto": "Crypto Payment", "cryptocurrency": "Crypto Payment",
}


def sanitize_payment(v):
    if v is None or str(v).strip() == "":
        return INVALID
    raw = str(v).strip()
    s = re.sub(r"(?<=[a-z])(?=[A-Z])", " ", raw)      # CreditCard -> Credit Card
    s = re.sub(r"[_\-]+", " ", s.lower())
    s = re.sub(r"\s+", " ", s).strip()
    s = re.sub(r"\s(payment|plan)$", "", s)
    if s in PAYMENT_MAP:
        return PAYMENT_MAP[s]
    return re.sub(r"\s+", " ", raw).title()


# ---------------------------------------------------------------- cidade
def sanitize_city(v):
    if v is None or str(v).strip() == "":
        return INVALID
    return re.sub(r"\s+", " ", str(v).strip()).title()


# ---------------------------------------------------------------- estado
STATES = {
    "alabama": "AL", "alaska": "AK", "arizona": "AZ", "arkansas": "AR",
    "california": "CA", "colorado": "CO", "connecticut": "CT", "delaware": "DE",
    "district of columbia": "DC", "florida": "FL", "georgia": "GA", "hawaii": "HI",
    "idaho": "ID", "illinois": "IL", "indiana": "IN", "iowa": "IA", "kansas": "KS",
    "kentucky": "KY", "louisiana": "LA", "maine": "ME", "maryland": "MD",
    "massachusetts": "MA", "michigan": "MI", "minnesota": "MN", "mississippi": "MS",
    "missouri": "MO", "montana": "MT", "nebraska": "NE", "nevada": "NV",
    "new hampshire": "NH", "new jersey": "NJ", "new mexico": "NM", "new york": "NY",
    "north carolina": "NC", "north dakota": "ND", "ohio": "OH", "oklahoma": "OK",
    "oregon": "OR", "pennsylvania": "PA", "rhode island": "RI",
    "south carolina": "SC", "south dakota": "SD", "tennessee": "TN", "texas": "TX",
    "utah": "UT", "vermont": "VT", "virginia": "VA", "washington": "WA",
    "west virginia": "WV", "wisconsin": "WI", "wyoming": "WY",
}
USPS = set(STATES.values())


def sanitize_state(v):
    if v is None:
        return INVALID
    s = re.sub(r"\s+", " ", str(v).strip().replace(".", "").lower())
    if s in STATES:
        return STATES[s]
    if s.upper() in USPS:
        return s.upper()
    return INVALID


# ---------------------------------------------------------------- entrega
DELIVERY = ["Delivered", "Pending", "In Transit", "Cancelled", "Awaiting Delivery",
            "Awaiting Pickup", "Pending Approval", "Pending Review", "Shipped",
            "Awaiting Review"]
_DELIVERY_KEY = {d.lower(): d for d in DELIVERY}
_DELIVERY_KEY.update({"deliverd": "Delivered", "canceled": "Cancelled"})


def sanitize_delivery(v):
    if v is None:
        return INVALID
    s = re.sub(r"[^a-z\s]", " ", str(v).lower().replace("-", " "))
    s = re.sub(r"\s+", " ", s).strip()
    if s in _DELIVERY_KEY:
        return _DELIVERY_KEY[s]
    close = difflib.get_close_matches(s, list(_DELIVERY_KEY), n=1, cutoff=0.85)
    return _DELIVERY_KEY[close[0]] if close else INVALID


# ---------------------------------------------------------------- pipeline
RULES = [  # (coluna de origem, coluna de saída, função, formato Excel)
    ("sale_date", "SaleDateSanitized", sanitize_date, "@"),
    ("porsche_model", "PorscheModelSanitized", sanitize_model, "General"),
    ("model_year", "ModelYearSanitized", sanitize_year, "0"),
    ("sale_price", "SalesPriceSanitized", sanitize_price, "0.00"),
    ("vehicle_mileage", "VehicleMileageSanitized", sanitize_mileage, "0"),
    ("payment_method", "PayMethodSanitized", sanitize_payment, "General"),
    ("city", "CitySanitized", sanitize_city, "General"),
    ("state", "StateSanitized", sanitize_state, "General"),
    ("delivery_status", "DeliveryStatusSanitized", sanitize_delivery, "General"),
]
REQUIRED = ["sale_id", "sale_date", "customer_name", "porsche_model", "model_year",
            "sale_price", "vehicle_mileage", "payment_method", "city", "state",
            "salesperson", "delivery_status"]


def run(src, dst):
    wb = openpyxl.load_workbook(src)
    ws = wb.active
    header = [c.value for c in ws[1]]
    missing = [c for c in REQUIRED if c not in header]
    if missing:
        raise SystemExit(f"Colunas ausentes na entrada: {missing}")
    rows = [list(r) for r in ws.iter_rows(min_row=2, values_only=True)
            if any(v is not None for v in r)]
    idx = {h: i for i, h in enumerate(header)}
    rule_by_src = {r[0]: r for r in RULES}

    out_cols = []  # (nome, origem_idx ou None, regra ou None)
    for h in header:
        out_cols.append((h, idx[h], None))
        if h in rule_by_src:
            out_cols.append((rule_by_src[h][1], idx[h], rule_by_src[h]))

    out = openpyxl.Workbook()
    ow = out.active
    ow.title = ws.title[:31]
    base_font = Font(name="Aptos Narrow", size=11)
    hdr_font = Font(name="Aptos Narrow", size=11, bold=True, color="FFFFFF")
    red = PatternFill("solid", fgColor="C00000")
    dark = PatternFill("solid", fgColor="404040")
    center = Alignment(horizontal="center")

    for j, (name, _, rule) in enumerate(out_cols, 1):
        c = ow.cell(row=1, column=j, value=name)
        c.font, c.alignment = hdr_font, center
        c.fill = dark if rule else red
    for i, row in enumerate(rows, 2):
        for j, (name, src_i, rule) in enumerate(out_cols, 1):
            raw = row[src_i]
            if rule:
                val = rule[2](raw)
                c = ow.cell(row=i, column=j, value=val)
                c.number_format = rule[3] if val != INVALID else "General"
            else:
                c = ow.cell(row=i, column=j, value=raw)
                src_cell = ws.cell(row=i, column=src_i + 1)
                c.number_format = src_cell.number_format
            c.font = base_font

    for j, (name, src_i, rule) in enumerate(out_cols, 1):
        letter = get_column_letter(j)
        width = max(len(str(name)), *(len(str(ow.cell(row=r, column=j).value or ""))
                                      for r in range(2, len(rows) + 2))) + 3
        ow.column_dimensions[letter].width = min(max(width, 10), 32)
    ow.row_dimensions[1].height = 14
    ow.freeze_panes = "B2"
    ow.auto_filter.ref = ow.dimensions

    # aba de resumo: contagem de INVALID por coluna sanitizada
    rs = out.create_sheet("Resumo")
    rs.append(["Coluna sanitizada", "Linhas", "INVALID"])
    for cell in rs[1]:
        cell.font, cell.fill, cell.alignment = hdr_font, dark, center
    for j, (name, _, rule) in enumerate(out_cols, 1):
        if rule:
            col = [ow.cell(row=r, column=j).value for r in range(2, len(rows) + 2)]
            rs.append([name, len(col), sum(1 for v in col if v == INVALID)])
    for letter, w in zip("ABC", (28, 10, 10)):
        rs.column_dimensions[letter].width = w

    out.save(dst)
    return len(rows)


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit(__doc__)
    n = run(sys.argv[1], sys.argv[2])
    print(f"{n} linhas tratadas -> {sys.argv[2]}")