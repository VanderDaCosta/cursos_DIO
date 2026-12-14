# Dashboard de vendas Porsche

Dashboard em HTML de arquivo único, com a base embutida, que responde perguntas de negócio sobre 100 vendas de carros Porsche.

Endereço da dashboard publicada: https://vanderdacosta.github.io/dashboard_porsche_sales/

![Topo da dashboard](2-imgs/TopDashboard.png)

Exemplo de filtro aplicado (aba da família 911, que reduz o recorte para 23 de 100 vendas):

![Filtro da família 911](2-imgs/filtro911.png)

## Perguntas de negócio e por que foram escolhidas

1. **Quais modelos mais vendem em cada estado?** Mostra onde cada versão tem força e ajuda a decidir onde manter estoque de cada modelo.
2. **Qual é o mix de formas de pagamento, por quantidade e por receita?** Uma forma pode ser a mais usada em número de vendas e não ser a que mais traz receita. Ver os dois lados evita decidir por uma métrica só.
3. **Como estão os status de entrega, qual a taxa de cancelamento e quanta receita está pendente, em trânsito ou cancelada?** Receita vendida não é receita entregue. Esta pergunta mostra o risco financeiro que ainda está em aberto.
4. **Quais modelos e versões (trims) mais vendem e quais têm o maior preço médio?** Separa volume de valor: o carro que mais sai nem sempre é o que mais rende por unidade.
5. **Carros novos e usados.** A base não tem uma coluna de condição, então defini uma regra: até 1.000 milhas é novo, acima disso é usado. A regra está no código (`miles <= 1000`) e a condição também funciona como filtro.

Indicadores de topo: total de vendas, receita bruta (e receita sem cancelamentos), preço médio e mediana, taxa de cancelamento, ano-modelo líder e percentual de carros novos.

Filtros: família, modelo, ano-modelo, cidade, forma de pagamento, período da venda e condição (novo ou usado).

## Tratamento da base antes da IA

A base crua tinha datas em vários formatos, preços como `188k USD` ou por extenso, quilometragem em milhas e km, estados por nome e sigla, e erros de digitação em status (`DELIVERD`). O tratamento foi feito antes de a base ir para a IA, no curso Criando Agentes de Tratamento de Dados, e resultou nestas regras:

- datas em `AAAA-MM-DD`, ou `INVALID` quando a data não existe (24 das 100 vendas ficaram sem data válida e só entram nos gráficos quando o período está livre);
- preço em dólares com duas casas decimais, quilometragem em milhas inteiras (km convertido por 0,621371);
- ano-modelo com quatro dígitos, estado em sigla USPS, forma de pagamento e status em rótulos controlados;
- colunas sanitizadas ao lado das originais, nunca em branco (usa `INVALID`).

Antes de ir para o HTML, ficaram só as colunas sanitizadas e o preço e o ano viraram número. Nome do cliente e vendedor não foram embutidos no HTML, porque a base vai junto com a página.

## Prompt e evolução

Ferramenta usada: Tentei usar o Canvas do GPT mas sempre ultrapassa os limites da minha conta (gratuita) por isso usei um equivalente que são os recursos de artefatos do Claude

Prompt da versão final:

```
Utilizando o recurso de canvas, renderize um dashboard em html ao lado
#  Filtros

* Modelo da porsche
* Model YEar
* city
* Pay method


#  Perguntas de negocios e KPI (Video Felipão)

* quais os principais modelos de carro vendido por cidade
* qual o ano de modelo de carro que mais saiu em um periodo
* Quero um site de carros populares de vendas com base nos dados de cada cidade



#  Perguntas de negocios e KPI (Vander)

* Modelos mais vendidos em cada estado.
* Mix de formas de pagamento, por quantidade e por receita.
* Distribuição dos status de entrega, taxa de cancelamento e quanto da receita está em pendente, em trânsito ou cancelado.
* Quais modelos e trims mais vendem e quais têm o maior preço médio.
* Sei que não existe uma coluna específica para versões. Por isso, você vai se basear na seguinte coisa: Se o carro tiver até 1000 milhas, ele é novo, caso contrario ele é usado


Sobre o UI/UX se baseie no site oficial da bentley brasil, mas com as cores do site da porsche:

Site bentley:
https://www.bentleymotors.com/en/models.html

Site porsche:
https://www.porschenewcenter.com.br/

Tenha um ar de elegante, refinado e exclusivo
```

O que mudou do primeiro prompt até a versão final:

- Fui montando as perguntas aos poucos e escolhendo como cada uma seria melhor respondida (gráfico, indicador ou tabela).
- Como a base não tem uma coluna de condição do carro, acrescentei por conta própria a regra de até 1.000 milhas para novo e acima disso para usado.

## Arquivos

- `index.html`: a dashboard (arquivo único, base embutida)
- `Promt.md`: o prompt usado para gerar a dashboard
- `2-imgs/`: prints da dashboard (topo e exemplo de filtro)
