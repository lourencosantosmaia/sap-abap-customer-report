# SAP ABAP: Customer Selection Report (ALV & Inner Join)

## 🇧🇷 Descrição do Projeto
Este repositório contém um relatório customizado desenvolvido em **ABAP** para o sistema SAP S/4HANA. O objetivo do programa é permitir a consulta dinâmica de dados mestres de clientes (tabela `KNA1`), enriquecendo as informações com dados geográficos através de junções de tabelas.

### Principais Funcionalidades:
- **Busca Flexível:** Implementação de busca por cidade com suporte a *Wildcards* (`LIKE %`) e tratamento de sensibilidade de caixa (*Case Sensitive*).
- **Inner Join Avançado:** Conexão entre as tabelas `KNA1` (Clientes) e `T005T` (Nomes de Países) para exibir descrições completas em vez de apenas códigos técnicos.
- **Interface ALV Profissional:** Utilização da função `REUSE_ALV_GRID_DISPLAY` com um **Field Catalog** personalizado para renomear colunas técnicas para termos de negócio (ex: de `NAME1` para "Razão Social").
- **Eventos de Cabeçalho:** Uso do evento `TOP-OF-PAGE` para exibir metadados do sistema (Usuário, Data e Filtros aplicados) de forma elegante.

---

## 🇺🇸 Project Description
Custom ABAP report developed for SAP S/4HANA to perform dynamic customer master data queries (table `KNA1`), focusing on user experience and data integrity.

### Key Features:
- **Dynamic Filtering:** Search by city using Wildcards and string handling to ensure accurate results regardless of case formatting.
- **Relational Data:** Optimized **Inner Join** between `KNA1` and `T005T` to fetch descriptive country names based on the system language (`SY-LANGU`).
- **ALV Grid Integration:** Professional data display using `REUSE_ALV_GRID_DISPLAY` with a custom **Field Catalog** for user-friendly column headers.
- **Header Events:** Implementation of `TOP-OF-PAGE` callback to provide report metadata and audit trails.

---

## 🛠️ Tecnologias / Technologies
- **Language:** ABAP (Advanced Business Application Programming)
- **Database:** OpenSQL
- **Tools:** SAP GUI, ALV Grid, Field Catalog

---

## 📸 Screenshots
![Relatório Final](caminho_para_sua_imagem.png)
*(Dica: Faça o upload do seu print final para a pasta do projeto e atualize este link acima)*

---
**Desenvolvido por Lourenço Maia**
