# Ferramenta de Controle de Investimentos em Fundos Imobiliários (Excel)

![Logo](imgs/Logo.png)

Planilha com cara de aplicativo que simula investimentos em fundos imobiliários (FIIs): do aporte mensal ao patrimônio acumulado e aos dividendos que ele rende, com a divisão do aporte por perfil de investidor.

Projeto desenvolvido como desafio do curso da DIO "Formação Análise de Dados com Excel e IA".

> Os valores da planilha (salário, aporte, taxas e percentuais) são exemplos, não são dados pessoais nem recomendação de investimento.

## Arquivo

`Desafio - Ferramenta de Controle de Investimentos.xlsx`, com duas abas:

- **Home**: a ferramenta em si (configurações, simulação, cenários e divisão por perfil).
- **Tabela_auxiliar**: tabela de apoio com perfil, tipo de fundo e percentual, usada pela divisão por perfil.

## Perguntas que a ferramenta responde

Todas aparecem no bloco **INVESTIMENTO MENSAL** da aba Home.

| Pergunta | Célula | Como é obtida |
|---|---|---|
| Quanto investir por mês? | `D14` | Valor informado pelo usuário |
| Por quantos anos tem que investir? | `D15` | Valor informado pelo usuário |
| Taxa de rendimento mensal? | `D16` | Valor informado pelo usuário |
| Quanto de patrimônio acumulado? | `D17` | Calculado com a função VF |
| Dividendos mensais? | `D18` | Patrimônio multiplicado pelo rendimento da carteira |

No bloco **CONFIGURAÇÕES** ficam o salário (`D9`), o rendimento da carteira (`D10`) e a sugestão de investimento (`D11`), que é 30% do salário.

## Como o VF e o PROCX entram nos cálculos

### VF (valor futuro)

O patrimônio acumulado é calculado com:

```
=VF(taxa_mensal; qtd_anos*12; aporte*-1)
```

- `taxa_mensal`: taxa de rendimento por mês.
- `qtd_anos*12`: número de períodos, já que a taxa é mensal e o prazo é informado em anos.
- `aporte*-1`: o pagamento mensal entra negativo, para o resultado vir positivo.

Os dividendos mensais são o patrimônio multiplicado pelo rendimento da carteira:

```
=patrimonio*Rendimento_Carteira
```

### Cenários de 2 a 30 anos

A mesma fórmula é repetida para 2, 5, 10, 20 e 30 anos (linhas 21 a 25). O número de anos fica na coluna A e é referenciado com `$A21`, uma referência absoluta na coluna, para a fórmula não se perder ao ser arrastada para as linhas de baixo.

### PROCX com chave composta

Na aba Tabela_auxiliar, a coluna `CHAVE_COMPOSTA` junta perfil e tipo de fundo (por exemplo `Conservador-PAPEL`). Na aba Home, o percentual de cada tipo de fundo é buscado com:

```
=PROCX($D$27&"-"&B31; Tabela_auxiliar!B:B; Tabela_auxiliar!E:E)
```

O perfil escolhido na lista (`D27`) é unido ao tipo de fundo da linha (`B31`) para formar a chave. O PROCX procura essa chave na coluna `CHAVE_COMPOSTA` e devolve o percentual da coluna `%`. Cada percentual é multiplicado pelo aporte mensal para chegar ao valor a investir em cada tipo de fundo.

Usei o PROCX no lugar do PROCV porque é a função mais atual do Excel e dispensa a regra de a coluna de busca ficar à esquerda. Ele exige Excel 2021 ou Microsoft 365. O resultado é o mesmo que o do PROCV com a mesma chave composta.

## Intervalos nomeados

| Nome | Célula | O que guarda |
|---|---|---|
| `salario` | `Home!D9` | Salário |
| `Rendimento_Carteira` | `Home!D10` | Rendimento da carteira |
| `sugestao_investimento` | `Home!D11` | Sugestão de investimento (30% do salário) |
| `aporte` | `Home!D14` | Valor investido por mês |
| `qtd_anos` | `Home!D15` | Prazo em anos |
| `taxa_mensal` | `Home!D16` | Taxa de rendimento mensal |
| `patrimonio` | `Home!D17` | Patrimônio acumulado |

## Perfis e percentuais

O perfil é escolhido numa lista (validação de dados) na célula `D27` da aba Home. Trocar o perfil muda a divisão do aporte e o gráfico de pizza. Cada perfil soma 100%.

| Tipo de FII | Conservador | Moderado | Agressivo |
|---|---|---|---|
| Papel | 30% | 32% | 50% |
| Tijolo | 50% | 40% | 10% |
| Híbridos | 10% | 8% | 5% |
| FOFs | 10% | 10% | 5% |
| Desenvolvimentos | 0% | 5% | 20% |
| Hotelarias | 0% | 5% | 10% |
| **Total** | **100%** | **100%** | **100%** |

Origem dos percentuais: são os valores do exemplo apresentado na aula do curso, usados como estão. Não são recomendação de investimento.

## Exemplo de uso

Simulação com salário de R$ 5.000,00, aporte de R$ 500,00 por mês, 5 anos e taxa mensal de 1,079%:

- Patrimônio acumulado: R$ 41.888,46
- Dividendos mensais (rendimento da carteira de 0,6%): R$ 251,33

A mesma simulação nos três perfis. Repare que o patrimônio e os dividendos não mudam, só a divisão do aporte e o gráfico:

### Conservador

![Perfil Conservador](imgs/Perfil_Conservador.png)

### Moderado

![Perfil Moderado](imgs/Perfil_Moderado.png)

### Agressivo

![Perfil Agressivo](imgs/Perfil_Agressivo.png)

## O que mudei em relação à ferramenta do Expert

Segui a estrutura da aula e fiz uma única mudança: usei o **PROCX** no lugar do PROCV para buscar o percentual de cada tipo de fundo com a chave composta. O restante (VF, cenários, intervalos nomeados, lista de perfis e tabela de apoio) segue o que foi apresentado.

## Como usar

1. Abra o arquivo no Excel 2021 ou Microsoft 365.
2. Na aba Home, altere os valores das células de entrada (salário, rendimento da carteira, aporte, prazo e taxa mensal).
3. Escolha o perfil na lista da célula `D27`.
4. Os campos calculados atualizam sozinhos.
