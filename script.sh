#!/bin/bash

echo "Starting OpenSearch..."
docker run -d -p 9200:9200 \
  -e "discovery.type=single-node" \
  -e "DISABLE_SECURITY_PLUGIN=true" \
  --name opensearch \
  opensearchproject/opensearch:latest

echo "Waiting for OpenSearch to be ready..."

until curl -s http://localhost:9200/_cluster/health | grep -q '"status"'; do
  sleep 2
done

echo "OpenSearch is ready!"

echo "=============================="
echo "  CREATING INDEX"
echo "=============================="
curl -X PUT localhost:9200/products \
  -H "Content-Type: application/json" \
  -d @- <<EOF
{
  "mappings": {
    "properties": {
      "name": { "type": "text" },
      "category": { "type": "keyword" },
      "price": { "type": "float" },
      "in_stock": { "type": "boolean" }
    }
  }
}
EOF

echo
echo "=============================="
echo "  INSERTING PRODUCTS"
echo "=============================="

insert_product () {
  json="$1"

  response=$(curl -s -X POST localhost:9200/products/_doc \
    -H "Content-Type: application/json" \
    -d "$json")

  # Extract fields from input JSON
  name=$(echo "$json" | grep -o '"name":"[^"]*"' | cut -d'"' -f4)
  category=$(echo "$json" | grep -o '"category":"[^"]*"' | cut -d'"' -f4)
  price=$(echo "$json" | grep -o '"price":[0-9.]*' | cut -d':' -f2)
  stock=$(echo "$json" | grep -o '"in_stock":[a-z]*' | cut -d':' -f2)

  # Extract result from response
  result=$(echo "$response" | grep -o '"result":"[^"]*"' | cut -d'"' -f4)

  echo "Product: $name | Category: $category | Price: $price | In stock: $stock | Status: $result"
}


insert_product '{"name":"Gaming Laptop","category":"electronics","price":1000,"in_stock":false}'
insert_product '{"name":"Football Shoes","category":"sports","price":120,"in_stock":true}'
insert_product '{"name":"Skateboard","category":"sports","price":80,"in_stock":true}'
insert_product '{"name":"Office Table","category":"furniture","price":300,"in_stock":true}'
insert_product '{"name":"Office Chair","category":"electronics","price":250,"in_stock":false}'
insert_product '{"name":"Electric Guitar","category":"music","price":600,"in_stock":true}'

echo
echo "Refreshing index..."
curl -X POST localhost:9200/products/_refresh
echo
echo
echo "Total products in index:"
echo "----------------------------"
curl -s localhost:9200/products/_count | grep -o '"count":[0-9]*'

echo "In-stock products under 300:"
echo "----------------------------"

curl -s -X GET localhost:9200/products/_search \
  -H "Content-Type: application/json" \
  -d '{
    "_source": ["name", "price", "in_stock"],
    "query": {
      "bool": {
        "must": [
          { "term": { "in_stock": true }},
          { "range": { "price": { "lt": 300 }}}
        ]
      }
    }
  }' | grep -o '"name":"[^"]*"\|"price":[0-9.]*'
