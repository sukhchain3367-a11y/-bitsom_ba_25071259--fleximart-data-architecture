# NoSQL Analysis for FlexiMart

## Section A: Limitations of Relational Databases (RDBMS)

Relational databases such as MySQL are effective when data follows a fixed and well-defined structure. However, in an e-commerce environment like FlexiMart, products often differ significantly in their attributes. For instance, electronic products require specifications like RAM, processor, and storage, whereas fashion items depend on size, color, and fabric type. Managing such variability in a relational schema results in frequent table alterations, increasing maintenance complexity.

Moreover, storing customer reviews in MySQL would require multiple related tables and complex joins, which negatively impacts query performance. Any addition of new product attributes would also require schema modification, affecting existing applications and increasing the risk of data inconsistency.

---

## Section B: Benefits of MongoDB

MongoDB follows a document-oriented data model, allowing each product to store attributes relevant to its category without enforcing a rigid schema. This flexibility makes MongoDB well-suited for handling diverse product types and frequent changes in data structure.

Additionally, MongoDB supports embedded documents, enabling customer reviews to be stored directly within product records. This improves read efficiency and simplifies data retrieval. MongoDB also provides horizontal scalability, allowing FlexiMart to handle increasing data volumes and high traffic loads efficiently.

---

## Section C: Trade-offs of MongoDB

Despite its advantages, MongoDB has certain limitations. The absence of strict relational constraints such as foreign keys can lead to potential data integrity issues if not carefully managed at the application level. Furthermore, performing complex multi-document transactions in MongoDB can be more challenging compared to traditional relational databases.
