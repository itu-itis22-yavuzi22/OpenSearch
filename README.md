## 1. What is this tool?
OpenSearch is an open-search search and analytics engine used to store, search and analyze large amounts of unstructured data. It is commonly used for applications such as log analysis, full-text search, and monitoring systems.

---

## 2. Prerequisites

- Operating System: Linux, macOS, or Windows
- Docker Desktop: version 4.37.1 or later
- RAM: minimum of 4 GB recommended

---

## 3. Installation

```
git clone https://github.com/itu-itis22-yavuzi22/OpenSearch
docker pull opensearchproject/opensearch:latest
```

## 4. Running the example

```
cd OpenSearch
chmod +x script.sh
./script.sh 
```

## 5. Expected Output
```
Starting OpenSearch...
1f27f4b124a0bd345706f39b41b067a38067fef3d94e92428b5b176b6d0d416a
Waiting for OpenSearch to be ready...
OpenSearch is ready!
==============================
  CREATING INDEX
==============================
{"acknowledged":true,"shards_acknowledged":true,"index":"products"}
==============================
  INSERTING PRODUCTS
==============================
Product: Gaming Laptop | Category: electronics | Price: 1000 | In stock: false | Status: created
Product: Football Shoes | Category: sports | Price: 120 | In stock: true | Status: created
Product: Skateboard | Category: sports | Price: 80 | In stock: true | Status: created
Product: Office Table | Category: furniture | Price: 300 | In stock: true | Status: created
Product: Office Chair | Category: electronics | Price: 250 | In stock: false | Status: created
Product: Electric Guitar | Category: music | Price: 600 | In stock: true | Status: created

Refreshing index...
{"_shards":{"total":2,"successful":1,"failed":0}}

Total products in index:
----------------------------
"count":6
In-stock products under 300:
----------------------------
"price":120
"name":"Football Shoes"
"price":80
"name":"Skateboard"
```

## 6. AI Usage Disclosure
I used ChatGPT to help me write the Bash script and also to generate an initial image for the slides which I later edited and refined. 

