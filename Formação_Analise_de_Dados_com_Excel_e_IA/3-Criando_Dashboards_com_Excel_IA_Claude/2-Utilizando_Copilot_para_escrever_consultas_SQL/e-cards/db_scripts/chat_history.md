# Documento de Arquitetura
## Projeto Pokémon TCG Database

**Versão:** 1.0  
**Data:** 10/12/2026  
**Status:** Em Evolução  
**Autor:** Registro de Sessão de Desenvolvimento

---

# 1. Introdução

## 1.1 Objetivo

O objetivo deste documento é registrar as decisões arquiteturais tomadas durante a modelagem de um banco de dados relacional destinado ao armazenamento de informações do Pokémon Trading Card Game (Pokémon TCG).

Além de documentar a estrutura final, este documento também descreve a evolução do modelo ao longo da sessão, justificando as decisões tomadas e apresentando possíveis evoluções futuras.

---

# 2. Contexto Inicial

A necessidade inicial era criar uma estrutura simples para armazenar:

- Cartas do Pokémon TCG;
- Coleções (Sets) do Pokémon TCG.

O requisito inicial previa apenas duas tabelas relacionadas por chave estrangeira.

As informações solicitadas para as cartas eram:

- HP
- Nome
- Estágio
- Tipo
- Informações adicionais
- Ataque
- Dano
- Fraqueza
- Resistência
- Custo de Recuo
- Número da carta na coleção

Já as coleções deveriam armazenar:

- Nome da coleção
- Data de lançamento
- Quantidade total de cartas

---

# 3. Primeira Modelagem

Inicialmente foi proposta uma solução composta por apenas duas tabelas.

## tbl_collections

Responsável por armazenar informações de cada coleção.

Campos:

- id
- collectionSetName
- releaseDate
- totalCardsInCollection

## tbl_cards

Responsável por armazenar as cartas.

Campos:

- id
- hp
- name
- stage
- type
- info
- attack
- damage
- weak
- resist
- retreat
- cardNumberInCollection

---

# 4. Relacionamento Inicial

O relacionamento definido foi:

```text
tbl_collections (1)
        │
        │
        └─────── (N) tbl_cards
```

Uma coleção pode possuir várias cartas.

Exemplo:

```text
Base Set
 ├─ Charizard
 ├─ Blastoise
 ├─ Venusaur
 └─ Pikachu
```

---

# 5. Revisão dos Tipos de Dados

Após a criação da primeira versão do modelo foi realizada uma análise dos tipos de dados utilizados.

Inicialmente diversos campos utilizavam:

```sql
VARCHAR(255)
```

Foi identificado que essa abordagem gerava desperdício de armazenamento.

Os tamanhos foram reduzidos para valores mais adequados à realidade do Pokémon TCG.

Exemplos:

```sql
name VARCHAR(80)
stage VARCHAR(20)
pokemonType VARCHAR(15)
damage VARCHAR(20)
```

Também foram realizados ajustes nos campos numéricos:

```sql
hp SMALLINT UNSIGNED

retreat TINYINT UNSIGNED

cardNumberInCollection SMALLINT UNSIGNED

totalCardsInCollection SMALLINT UNSIGNED
```

### Benefícios

- Menor consumo de espaço;
- Índices menores;
- Melhor desempenho de consultas;
- Melhor legibilidade do modelo.

---

# 6. Processo de Normalização

Durante a revisão percebeu-se que alguns campos continham grande repetição de valores.

Principais candidatos:

```text
type
stage
weak
resist
```

Exemplos de repetição:

```text
Fire
Fire
Fire
Fire
Fire
```

```text
Basic
Basic
Basic
Basic
Basic
```

Foi decidido aplicar normalização para eliminar redundância e aumentar a consistência dos dados.

---

# 7. Criação da Tabela de Tipos

Foi criada a entidade:

```sql
tbl_types
```

Objetivo:

Centralizar todos os tipos existentes de Pokémon.

Estrutura:

```sql
CREATE TABLE tbl_types (
    id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(15) NOT NULL UNIQUE
);
```

---

## Dados Iniciais

```text
Grass
Fire
Water
Lightning
Psychic
Fighting
Darkness
Metal
Dragon
Colorless
Fairy
```

---

# 8. Criação da Tabela de Estágios

Foi criada a entidade:

```sql
tbl_stages
```

Objetivo:

Armazenar os estágios evolutivos dos Pokémon.

Estrutura:

```sql
CREATE TABLE tbl_stages (
    id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL UNIQUE
);
```

---

## Dados Iniciais

```text
Basic
Stage 1
Stage 2
Baby
EX
GX
V
VMAX
VSTAR
ex
```

---

# 9. Refatoração da Tabela de Cartas

Após a criação das tabelas auxiliares, a tabela principal foi remodelada.

## Antes

```text
type
stage
weak
resist
```

## Depois

```text
type_id
stage_id
weak_type_id
resist_type_id
```

---

# 10. Modelo Relacional Final

```text
tbl_collections
       │
       │
       ▼
tbl_cards
       │
       ├────────► tbl_stages
       │
       ├────────► tbl_types (tipo principal)
       │
       ├────────► tbl_types (fraqueza)
       │
       └────────► tbl_types (resistência)
```

---

# 11. Estrutura Consolidada

## tbl_collections

```text
id
collectionSetName
releaseDate
totalCardsInCollection
```

---

## tbl_types

```text
id
name
```

---

## tbl_stages

```text
id
name
```

---

## tbl_cards

```text
id
collection_id
stage_id
type_id
hp
name
info
attack
damage
weak_type_id
resist_type_id
retreat
cardNumberInCollection
```

---

# 12. Estratégia de Popularização da Base

Após a conclusão da modelagem foi necessário criar uma massa de dados para testes.

Objetivos:

- Validar relacionamentos;
- Testar consultas;
- Simular uso real;
- Preparar futuras APIs.

---

# 13. Seed de Tipos

Foram inseridos registros para todos os tipos de Pokémon utilizados no modelo.

Quantidade:

```text
11 registros
```

---

# 14. Seed de Estágios

Foram inseridos estágios evolutivos utilizados ao longo das gerações.

Quantidade:

```text
10 registros
```

---

# 15. Seed de Coleções

Foram criadas inicialmente três coleções clássicas.

```text
Base Set
Jungle
Fossil
```

---

# 16. Seed de Cartas

A população da tabela de cartas ocorreu em múltiplas etapas.

## Primeira Carga

20 cartas.

Exemplos:

```text
Bulbasaur
Ivysaur
Venusaur

Charmander
Charmeleon
Charizard

Squirtle
Wartortle
Blastoise
```

---

## Segunda Carga

30 cartas adicionais.

Exemplos:

```text
Caterpie
Metapod
Butterfree

Oddish
Gloom
Vileplume

Poliwag
Poliwhirl
Poliwrath
```

---

## Terceira Carga

50 cartas adicionais.

Objetivos:

- Aumentar diversidade;
- Simular volume de dados;
- Exercitar filtros e consultas.

---

# 17. Volume Atual

Ao término da sessão foram geradas aproximadamente:

```text
100 cartas
```

para compor a base de testes.

---

# 18. Limitações Identificadas

Durante a modelagem observou-se uma simplificação importante.

Atualmente:

```sql
attack TEXT
```

permite apenas um ataque por carta.

No entanto, no Pokémon TCG real uma carta pode possuir múltiplos ataques.

Exemplo:

```text
Pikachu
 ├─ Thunder Jolt
 └─ Agility
```

---

# 19. Evolução Arquitetural Recomendada

Para aderir melhor ao modelo real foi sugerida a criação das seguintes tabelas:

## Sistema de Ataques

```text
tbl_attacks
tbl_card_attacks
```

Relacionamento:

```text
Card 1:N Attacks
```

---

## Sistema de Habilidades

```text
tbl_abilities
tbl_card_abilities
```

---

## Sistema de Raridade

```text
tbl_rarities
```

Exemplos:

```text
Common
Uncommon
Rare
Holo Rare
Ultra Rare
Secret Rare
```

---

## Sistema de Artistas

```text
tbl_artists
tbl_card_artists
```

---

## Sistema de Imagens

```text
tbl_card_images
```

---

# 20. Criação de uma Camada de Consulta

Após a modelagem foi identificada a necessidade de simplificar o consumo dos dados pelas aplicações.

Objetivo:

Evitar que o cliente precise montar JOINs complexos.

---

# 21. Criação da View vw_cards_complete

Foi criada a view:

```sql
vw_cards_complete
```

A view consolida informações provenientes de:

```text
tbl_cards
tbl_collections
tbl_stages
tbl_types
```

---

## Benefícios

- Simplificação das consultas;
- Melhor legibilidade;
- Menor repetição de JOINs;
- Facilidade de integração com APIs.

---

# 22. Campos Expostos Pela View

```text
id
name
hp
stage
pokemon_type
info
attack
damage
weakness
resistance
retreat
card_number_in_collection
collection_set_name
release_date
total_cards_in_collection
```

---

# 23. Padrão de Consulta Recomendado

Durante a sessão foi adotada a prática de evitar:

```sql
SELECT *
```

e priorizar consultas explícitas.

Exemplo:

```sql
SELECT
    id,
    name,
    hp,
    stage,
    pokemon_type,
    info,
    attack,
    damage,
    weakness,
    resistance,
    retreat,
    card_number_in_collection,
    collection_set_name,
    release_date,
    total_cards_in_collection
FROM vw_cards_complete;
```

---

# 24. Estado Atual da Solução

Atualmente a solução possui:

## Estrutura

- 4 tabelas principais
- Normalização aplicada
- Integridade referencial
- Foreign Keys implementadas

## Dados

- Tipos cadastrados
- Estágios cadastrados
- Coleções cadastradas
- Aproximadamente 100 cartas

## Consultas

- View consolidada
- Consultas simplificadas

---

# 25. Próximos Passos Recomendados

1. Criar sistema de ataques normalizado;
2. Criar sistema de habilidades;
3. Criar sistema de raridades;
4. Criar sistema de artistas;
5. Criar sistema de imagens;
6. Criar índices adicionais para otimização;
7. Criar procedures de pesquisa;
8. Criar API REST utilizando a view como camada de leitura.

---

# 26. Conclusão

A modelagem evoluiu de uma estrutura simples composta por duas tabelas para uma arquitetura relacional normalizada, preparada para crescimento futuro e mais aderente ao domínio do Pokémon Trading Card Game.

As principais decisões tomadas ao longo do processo tiveram como foco:

- redução de redundância;
- melhoria da integridade dos dados;
- manutenção simplificada;
- preparação para escalabilidade;
- facilidade de consumo por aplicações externas.

O resultado final representa uma base sólida para desenvolvimento de APIs, aplicações web, sistemas administrativos e futuras expansões relacionadas ao ecossistema Pokémon TCG.