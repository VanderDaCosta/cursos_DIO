# Dashboard de Vendas de Assinaturas Xbox Game Pass (Excel)

Dashboard em Excel que transforma uma base de assinaturas do Xbox Game Pass em indicadores visuais: faturamento por tipo de assinatura, faturamento por renovação automática e total vendido dos passes adicionais (EA Play e Minecraft Season Pass). Tudo é filtrado por uma segmentação de dados, sem fórmulas para o usuário digitar.

Projeto desenvolvido como desafio do curso da DIO "Criando Dashboards com Excel, IA e Claude".

## Prévia

![Dashboard de vendas do Xbox](imgs/dashboard.png)

## Arquivos

| Arquivo | Descrição |
|---|---|
| `Dashboard.xlsx` | Dashboard concluído, com base, cálculos e painel |
| `Base_De_Dados.xlsx` | Base de dados original, sem análise, para quem quiser refazer o projeto do zero |

O `Dashboard.xlsx` tem quatro abas. Apenas a aba **Dashboard** fica visível, e as demais ficam ocultas para manter a interface limpa:

| Aba | Função |
|---|---|
| **Assets** | Paleta de cores (verde Xbox `#9BC848` e `#22C55E`, cinza `#E8E6E9`) e ícones usados no painel |
| **Bases** | Tabela com os dados das assinaturas (`Tabela1`) |
| **Cálculos** | Tabelas dinâmicas que respondem às perguntas de negócio |
| **Dashboard** | Painel final, com cards, gráfico e segmentação |

## Dados utilizados

Base de dados fornecida pelo curso, com **295 assinantes** e dados de **01/01/2024 a 16/12/2024**. São dados de exemplo, e os nomes são fictícios.

| Coluna | O que representa |
|---|---|
| `Subscriber ID` | Identificador do assinante |
| `Name` | Nome do assinante |
| `Plan` | Plano: Core (R$ 5), Standard (R$ 10) ou Ultimate (R$ 15) |
| `Start Date` | Data de início da assinatura |
| `Auto Renewal` | Renovação automática (Yes ou No) |
| `Subscription Price` | Preço do plano |
| `Subscription Type` | Tipo de cobrança: Monthly, Quarterly ou Annual |
| `EA Play Season Pass` | Se contratou o EA Play (Yes ou No) |
| `EA Play Season Pass Price` | Valor do EA Play, com `-` para quem não contratou |
| `Minecraft Season Pass` | Se contratou o Minecraft Season Pass (Yes ou No) |
| `Minecraft Season Pass Price` | Valor do Minecraft Season Pass |
| `Coupon Value` | Valor do cupom de desconto |
| `Total Value` | Valor total da assinatura |

O `Total Value` é o preço do plano somado aos passes adicionais e menos o cupom. Conferi esse cálculo nas 295 linhas e não há divergências. A soma geral do `Total Value` é R$ 7.633.

Distribuição da base: 139 assinaturas mensais, 85 trimestrais e 71 anuais; 148 com renovação automática e 147 sem; 101 no plano Core, 96 no Standard e 98 no Ultimate.

## Perguntas de negócio

A aba Cálculos organiza quatro perguntas, e cada uma é uma tabela dinâmica. Todas respondem ao tipo de assinatura escolhido na segmentação de dados do painel:

1. Qual o faturamento total de vendas do tipo de assinatura selecionado?
2. Qual o faturamento total, separado por assinaturas com e sem renovação automática?
3. Qual o total de vendas do passe EA Play?
4. Qual o total de vendas do passe Minecraft Season Pass?

Resultados para cada seleção da segmentação (valores em R$):

| Tipo de assinatura | Faturamento total | Com renovação automática | Sem renovação automática | EA Play | Minecraft |
|---|---|---|---|---|---|
| Annual | 1.754 | 1.537 | 217 | 600 | 940 |
| Monthly | 3.571 | 747 | 2.824 | 1.350 | 1.800 |
| Quarterly | 2.308 | 1.502 | 806 | 990 | 1.140 |
| **Todos** | **7.633** | **3.786** | **3.847** | **2.940** | **3.880** |

### O que os dados mostram

- As assinaturas mensais concentram o maior faturamento (R$ 3.571 de R$ 7.633), e a maior parte vem de quem não tem renovação automática (R$ 2.824).
- Nos tipos anual e trimestral acontece o contrário: a maior parte do faturamento vem de assinaturas com renovação automática (R$ 1.537 de R$ 1.754 no anual e R$ 1.502 de R$ 2.308 no trimestral).
- O EA Play só foi contratado por assinantes do plano Ultimate. O Minecraft Season Pass foi contratado por assinantes dos planos Standard e Ultimate, e nenhum assinante do Core comprou passes adicionais.

## Como o dashboard funciona

- **Tabelas dinâmicas** (aba Cálculos) somam `Total Value` por renovação automática, o preço do EA Play por plano e o preço do Minecraft Season Pass por plano. Todas partem da `Tabela1`.
- **Segmentação de dados** `Subscription Type` conectada às três tabelas dinâmicas. Ao clicar em Monthly, Quarterly ou Annual, todo o painel é recalculado.
- **Cards** de EA Play e de Minecraft, ligados às células de totais da aba Cálculos, que usam a função INFODADOSTABELADINÂMICA (GETPIVOTDATA, em inglês) para ler o total da tabela dinâmica.
- **Gráfico de barras horizontais** com o faturamento separado por renovação automática, ligado à tabela dinâmica da pergunta 2.
- **Acabamento**: linhas de grade ocultas, formas com cantos arredondados, ícones e a paleta verde Xbox, com as abas de apoio ocultas.

## Como reproduzir

Requer Excel 2016 ou superior (ou Microsoft 365), sem macros.

1. Abra o `Base_De_Dados.xlsx`. A aba **Bases** já tem os dados formatados como tabela (`Tabela1`).
2. Crie uma aba de cálculos e insira três tabelas dinâmicas a partir da `Tabela1`:
   - **Total por renovação automática**: linhas em `Auto Renewal`, valores em soma de `Total Value`.
   - **EA Play por plano**: linhas em `Plan`, valores em soma de `EA Play Season Pass Price`.
   - **Minecraft por plano**: linhas em `Plan`, valores em soma de `Minecraft Season Pass Price`.
3. Em uma das tabelas dinâmicas, vá em Análise de Tabela Dinâmica, Inserir Segmentação de Dados e escolha `Subscription Type`. Em Conexões de Relatório, marque as três tabelas para que a segmentação filtre todas.
4. Use INFODADOSTABELADINÂMICA para trazer o total do EA Play e o total do Minecraft para células soltas.
5. Crie uma aba **Dashboard**, desative as linhas de grade (Exibir, Linhas de Grade) e monte o layout com formas de cantos arredondados e os ícones.
6. Em cada card, selecione a forma, clique na barra de fórmulas e digite `=` seguido da célula do total, para o texto acompanhar o cálculo.
7. Insira um gráfico de barras com os dados da tabela de renovação automática e posicione-o no painel junto com a segmentação.
8. Oculte as abas de apoio (clique com o botão direito na aba e escolha Ocultar).
