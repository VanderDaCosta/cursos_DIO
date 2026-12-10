# Organizador de Dados para Declaração de Imposto de Renda (Excel)

Ferramenta em Excel que reúne, em um só lugar, as informações essenciais para preparar a declaração de imposto de renda: dados do titular, informes de rendimentos bancários e entradas de receita mês a mês. A planilha tem interface de aplicativo, com menu lateral, botões de navegação e validações que evitam erros de preenchimento.

Projeto desenvolvido como desafio do curso da DIO "Formação Análise de Dados com Excel e IA".

> Todos os dados deste repositório (nome, CPF, endereço, bancos e valores) são fictícios, criados apenas para demonstrar o funcionamento da ferramenta.

## Objetivo

Criar um agregador de dados em que o usuário controle suas informações de forma organizada e validada, sem precisar mexer em fórmulas. A solução é construída inteiramente no Excel.

## Estrutura da planilha

Arquivo: `Ferramenta.xlsx`

| Aba | Função |
|---|---|
| **TITULAR** | Cadastro dos dados pessoais do contribuinte |
| **INFORMES** | Informes de rendimentos de até quatro bancos, com total geral |
| **NOTAS** | Entradas de receita mês a mês (holerite, CNPJ ou freelance) |
| **Base_Bancos** (oculta) | Lista de apoio com 50 bancos, usada na escolha do banco |

O arquivo `bancos_apoio.xlsx` é a lista de bancos fornecida no curso como material de apoio.

## Funcionalidades

### Navegação

Menu lateral com as três telas (o item da tela atual fica destacado) e botões **PRÓXIMO ->** e **<- ANTERIOR** para percorrer as etapas em ordem.

### Validação de dados

- **TITULAR**: os campos "Houve alterações da entrega anterior", "Dependente cônjuge" e "Residente no exterior" são listas com as opções SIM e NÃO.
- **NOTAS**: a coluna Categoria é uma lista com HOLERITE, CNPJ e FREELANCE, e aceita até 21 lançamentos.
- **INFORMES**: o banco é escolhido a partir da lista da aba oculta Base_Bancos, com código e nome. Se o usuário digitar um banco que não está na lista, a planilha mostra o aviso "Informe um banco da lista".

### Cálculo automático

Na aba INFORMES, o total geral soma todos os valores atuais informados, com a fórmula:

```
=SOMASE(C9:C220;"VALOR ATUAL";D9:D220)
```

Ela percorre a coluna de rótulos, procura as linhas "VALOR ATUAL" e soma os valores ao lado. Assim, se um novo bloco de banco for adicionado abaixo, ele entra no total sem alterar a fórmula.

### Tabela do Excel

As entradas da aba NOTAS ficam numa Tabela do Excel (`Tabela1`), com filtros nas colunas Data, Categoria e Valor e formatação em faixas.

### Proteção e acabamento

- Campos de preenchimento destacados em amarelo, para o usuário saber onde digitar.
- Linhas de grade ocultas e identidade visual própria, com menu escuro e destaque em verde.
- A aba de apoio com a lista de bancos fica oculta para não poluir a interface.

## Como usar

1. Abra `Ferramenta.xlsx` no Excel.
2. Em **TITULAR**, preencha os dados da pessoa física e clique em **PRÓXIMO ->**.
3. Em **INFORMES**, escolha o banco, informe o valor atual e o nome do arquivo anexo de cada banco. O total aparece no topo.
4. Em **NOTAS**, registre cada entrada de receita com data, categoria e valor.

## Prints da ferramenta

### 1. Dados do titular

![Tela Titular](1-imgs/titular.png)

### 2. Informes de rendimentos bancários

![Tela Informes](1-imgs/INFORMES.png)

### 3. Notas bancárias ou extrato de holerites

![Tela Notas](1-imgs/Notas.png)

## O que aprendi

Antes deste desafio, eu via o Excel apenas como uma planilha de células e fórmulas. Não sabia que era possível montar um visual de sistema dentro dele: menu lateral, botões que levam de uma tela a outra, campos de preenchimento destacados e a grade escondida, de modo que quem usa nem percebe que está numa planilha. Essa foi a maior descoberta do projeto, porque abre muitas possibilidades para criar ferramentas simples e fáceis de usar, mesmo para quem não conhece fórmulas.

Na prática, o projeto me fez exercitar:

- **Navegação com hiperlinks internos**: botões e menu que levam para células de outras abas.
- **Validação de dados**: listas fixas (SIM/NÃO e categorias) e uma lista que busca os bancos em outra aba, com mensagem de erro personalizada.
- **Aba oculta de apoio**: manter a base de bancos fora da vista do usuário.
- **Tabela do Excel**: organizar as entradas de receita com filtros e formatação automática.
- **SOMASE**: calcular o total dos informes de forma que novos blocos de banco entrem na soma sem mudar a fórmula.
- **Documentação no GitHub**: registrar o processo num README com prints, para que outra pessoa entenda como a ferramenta funciona.

## Tecnologias

- Microsoft Excel (validação de dados, tabelas, SOMASE, abas ocultas, botões de navegação com hiperlinks internos)
- Git e GitHub para versionamento e documentação
