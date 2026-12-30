-- Creating a temporary table for the original JSON text
CREATE TEMP TABLE operations_json (document TEXT);

-- Storing the original JSON document
INSERT INTO operations_json (document)
VALUES ('{
  "suppliers": [
    {
      "supplier_id": "S001",
      "supplier_name": "Fictional Supplier 1",
      "location": "Oshakati"
    },
    {
      "supplier_id": "S002",
      "supplier_name": "Fictional Supplier 2",
      "location": "Windhoek"
    },
    {
      "supplier_id": "S003",
      "supplier_name": "Fictional Supplier 3",
      "location": "Windhoek"
    },
    {
      "supplier_id": "S004",
      "supplier_name": "Fictional Supplier 4",
      "location": "Oshakati"
    },
    {
      "supplier_id": "S005",
      "supplier_name": "Fictional Supplier 5",
      "location": "Walvis Bay"
    },
    {
      "supplier_id": "S006",
      "supplier_name": "Fictional Supplier 6",
      "location": "Windhoek"
    }
  ],
  "products": [
    {
      "product_id": "P001",
      "product_name": "Tops Style 1",
      "category": "Tops",
      "supplier_id": "S001",
      "unit_cost": 120,
      "unit_price": 190,
      "reorder_level": 10
    },
    {
      "product_id": "P002",
      "product_name": "Trousers Style 2",
      "category": "Trousers",
      "supplier_id": "S002",
      "unit_cost": 280,
      "unit_price": 340,
      "reorder_level": 10
    },
    {
      "product_id": "P003",
      "product_name": "Dresses Style 3",
      "category": "Dresses",
      "supplier_id": "S003",
      "unit_cost": 260,
      "unit_price": 390,
      "reorder_level": 10
    },
    {
      "product_id": "P004",
      "product_name": "Footwear Style 4",
      "category": "Footwear",
      "supplier_id": "S004",
      "unit_cost": 70,
      "unit_price": 210,
      "reorder_level": 10
    },
    {
      "product_id": "P005",
      "product_name": "Accessories Style 5",
      "category": "Accessories",
      "supplier_id": "S005",
      "unit_cost": 180,
      "unit_price": 230,
      "reorder_level": 10
    },
    {
      "product_id": "P006",
      "product_name": "Outerwear Style 6",
      "category": "Outerwear",
      "supplier_id": "S006",
      "unit_cost": 50,
      "unit_price": 110,
      "reorder_level": 10
    },
    {
      "product_id": "P007",
      "product_name": "Tops Style 7",
      "category": "Tops",
      "supplier_id": "S001",
      "unit_cost": 110,
      "unit_price": 190,
      "reorder_level": 10
    },
    {
      "product_id": "P008",
      "product_name": "Trousers Style 8",
      "category": "Trousers",
      "supplier_id": "S002",
      "unit_cost": 210,
      "unit_price": 350,
      "reorder_level": 10
    },
    {
      "product_id": "P009",
      "product_name": "Dresses Style 9",
      "category": "Dresses",
      "supplier_id": "S003",
      "unit_cost": 50,
      "unit_price": 180,
      "reorder_level": 10
    },
    {
      "product_id": "P010",
      "product_name": "Footwear Style 10",
      "category": "Footwear",
      "supplier_id": "S004",
      "unit_cost": 110,
      "unit_price": 260,
      "reorder_level": 10
    },
    {
      "product_id": "P011",
      "product_name": "Accessories Style 11",
      "category": "Accessories",
      "supplier_id": "S005",
      "unit_cost": 270,
      "unit_price": 400,
      "reorder_level": 10
    },
    {
      "product_id": "P012",
      "product_name": "Outerwear Style 12",
      "category": "Outerwear",
      "supplier_id": "S006",
      "unit_cost": 180,
      "unit_price": 260,
      "reorder_level": 10
    },
    {
      "product_id": "P013",
      "product_name": "Tops Style 13",
      "category": "Tops",
      "supplier_id": "S001",
      "unit_cost": 190,
      "unit_price": 330,
      "reorder_level": 10
    },
    {
      "product_id": "P014",
      "product_name": "Trousers Style 14",
      "category": "Trousers",
      "supplier_id": "S002",
      "unit_cost": 130,
      "unit_price": 180,
      "reorder_level": 10
    },
    {
      "product_id": "P015",
      "product_name": "Dresses Style 15",
      "category": "Dresses",
      "supplier_id": "S003",
      "unit_cost": 290,
      "unit_price": 360,
      "reorder_level": 10
    },
    {
      "product_id": "P016",
      "product_name": "Footwear Style 16",
      "category": "Footwear",
      "supplier_id": "S004",
      "unit_cost": 270,
      "unit_price": 380,
      "reorder_level": 10
    },
    {
      "product_id": "P017",
      "product_name": "Accessories Style 17",
      "category": "Accessories",
      "supplier_id": "S005",
      "unit_cost": 150,
      "unit_price": 240,
      "reorder_level": 10
    },
    {
      "product_id": "P018",
      "product_name": "Outerwear Style 18",
      "category": "Outerwear",
      "supplier_id": "S006",
      "unit_cost": 90,
      "unit_price": 170,
      "reorder_level": 10
    },
    {
      "product_id": "P019",
      "product_name": "Tops Style 19",
      "category": "Tops",
      "supplier_id": "S001",
      "unit_cost": 290,
      "unit_price": 390,
      "reorder_level": 10
    },
    {
      "product_id": "P020",
      "product_name": "Trousers Style 20",
      "category": "Trousers",
      "supplier_id": "S002",
      "unit_cost": 80,
      "unit_price": 140,
      "reorder_level": 10
    },
    {
      "product_id": "P021",
      "product_name": "Dresses Style 21",
      "category": "Dresses",
      "supplier_id": "S003",
      "unit_cost": 170,
      "unit_price": 230,
      "reorder_level": 10
    },
    {
      "product_id": "P022",
      "product_name": "Footwear Style 22",
      "category": "Footwear",
      "supplier_id": "S004",
      "unit_cost": 160,
      "unit_price": 260,
      "reorder_level": 10
    },
    {
      "product_id": "P023",
      "product_name": "Accessories Style 23",
      "category": "Accessories",
      "supplier_id": "S005",
      "unit_cost": 240,
      "unit_price": 330,
      "reorder_level": 10
    },
    {
      "product_id": "P024",
      "product_name": "Outerwear Style 24",
      "category": "Outerwear",
      "supplier_id": "S006",
      "unit_cost": 300,
      "unit_price": 350,
      "reorder_level": 10
    },
    {
      "product_id": "P025",
      "product_name": "Tops Style 25",
      "category": "Tops",
      "supplier_id": "S001",
      "unit_cost": 280,
      "unit_price": 400,
      "reorder_level": 10
    },
    {
      "product_id": "P026",
      "product_name": "Trousers Style 26",
      "category": "Trousers",
      "supplier_id": "S002",
      "unit_cost": 220,
      "unit_price": 280,
      "reorder_level": 10
    },
    {
      "product_id": "P027",
      "product_name": "Dresses Style 27",
      "category": "Dresses",
      "supplier_id": "S003",
      "unit_cost": 170,
      "unit_price": 230,
      "reorder_level": 10
    },
    {
      "product_id": "P028",
      "product_name": "Footwear Style 28",
      "category": "Footwear",
      "supplier_id": "S004",
      "unit_cost": 220,
      "unit_price": 310,
      "reorder_level": 10
    },
    {
      "product_id": "P029",
      "product_name": "Accessories Style 29",
      "category": "Accessories",
      "supplier_id": "S005",
      "unit_cost": 250,
      "unit_price": 390,
      "reorder_level": 10
    },
    {
      "product_id": "P030",
      "product_name": "Outerwear Style 30",
      "category": "Outerwear",
      "supplier_id": "S006",
      "unit_cost": 160,
      "unit_price": 300,
      "reorder_level": 10
    }
  ],
  "stock_receipts": [
    {
      "receipt_id": "R0001",
      "product_id": "P001",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 120
    },
    {
      "receipt_id": "R0002",
      "product_id": "P999",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 280
    },
    {
      "receipt_id": "R0003",
      "product_id": "P003",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 260
    },
    {
      "receipt_id": "R0004",
      "product_id": "P004",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 70
    },
    {
      "receipt_id": "R0005",
      "product_id": "P005",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 180
    },
    {
      "receipt_id": "R0006",
      "product_id": "P006",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 50
    },
    {
      "receipt_id": "R0007",
      "product_id": "P007",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 110
    },
    {
      "receipt_id": "R0008",
      "product_id": "P008",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 210
    },
    {
      "receipt_id": "R0009",
      "product_id": "P009",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 50
    },
    {
      "receipt_id": "R0010",
      "product_id": "P010",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 110
    },
    {
      "receipt_id": "R0011",
      "product_id": "P011",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 270
    },
    {
      "receipt_id": "R0012",
      "product_id": "P012",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 180
    },
    {
      "receipt_id": "R0013",
      "product_id": "P013",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 190
    },
    {
      "receipt_id": "R0014",
      "product_id": "P014",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 130
    },
    {
      "receipt_id": "R0015",
      "product_id": "P015",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 290
    },
    {
      "receipt_id": "R0016",
      "product_id": "P016",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 270
    },
    {
      "receipt_id": "R0017",
      "product_id": "P017",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 150
    },
    {
      "receipt_id": "R0018",
      "product_id": "P018",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 90
    },
    {
      "receipt_id": "R0019",
      "product_id": "P019",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 290
    },
    {
      "receipt_id": "R0020",
      "product_id": "P020",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 80
    },
    {
      "receipt_id": "R0021",
      "product_id": "P021",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 170
    },
    {
      "receipt_id": "R0022",
      "product_id": "P022",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 160
    },
    {
      "receipt_id": "R0023",
      "product_id": "P023",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 240
    },
    {
      "receipt_id": "R0024",
      "product_id": "P024",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 300
    },
    {
      "receipt_id": "R0025",
      "product_id": "P025",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 280
    },
    {
      "receipt_id": "R0026",
      "product_id": "P026",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 220
    },
    {
      "receipt_id": "R0027",
      "product_id": "P027",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 170
    },
    {
      "receipt_id": "R0028",
      "product_id": "P028",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 220
    },
    {
      "receipt_id": "R0029",
      "product_id": "P029",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 250
    },
    {
      "receipt_id": "R0030",
      "product_id": "P030",
      "receipt_date": "2026-01-01",
      "quantity": 60,
      "unit_cost": 160
    },
    {
      "receipt_id": "R0031",
      "product_id": "P001",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 120
    },
    {
      "receipt_id": "R0032",
      "product_id": "P002",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 280
    },
    {
      "receipt_id": "R0033",
      "product_id": "P003",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 260
    },
    {
      "receipt_id": "R0034",
      "product_id": "P004",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 70
    },
    {
      "receipt_id": "R0035",
      "product_id": "P005",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 180
    },
    {
      "receipt_id": "R0036",
      "product_id": "P006",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 50
    },
    {
      "receipt_id": "R0037",
      "product_id": "P007",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 110
    },
    {
      "receipt_id": "R0038",
      "product_id": "P008",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 210
    },
    {
      "receipt_id": "R0039",
      "product_id": "P009",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 50
    },
    {
      "receipt_id": "R0040",
      "product_id": "P010",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 110
    },
    {
      "receipt_id": "R0041",
      "product_id": "P011",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 270
    },
    {
      "receipt_id": "R0042",
      "product_id": "P012",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 180
    },
    {
      "receipt_id": "R0043",
      "product_id": "P013",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 190
    },
    {
      "receipt_id": "R0044",
      "product_id": "P014",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 130
    },
    {
      "receipt_id": "R0045",
      "product_id": "P015",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 290
    },
    {
      "receipt_id": "R0046",
      "product_id": "P016",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 270
    },
    {
      "receipt_id": "R0047",
      "product_id": "P017",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 150
    },
    {
      "receipt_id": "R0048",
      "product_id": "P018",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 90
    },
    {
      "receipt_id": "R0049",
      "product_id": "P019",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 290
    },
    {
      "receipt_id": "R0050",
      "product_id": "P020",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 80
    },
    {
      "receipt_id": "R0051",
      "product_id": "P021",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 170
    },
    {
      "receipt_id": "R0052",
      "product_id": "P022",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 160
    },
    {
      "receipt_id": "R0053",
      "product_id": "P023",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 240
    },
    {
      "receipt_id": "R0054",
      "product_id": "P024",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 300
    },
    {
      "receipt_id": "R0055",
      "product_id": "P025",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 280
    },
    {
      "receipt_id": "R0056",
      "product_id": "P026",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 220
    },
    {
      "receipt_id": "R0057",
      "product_id": "P027",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 170
    },
    {
      "receipt_id": "R0058",
      "product_id": "P028",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 220
    },
    {
      "receipt_id": "R0059",
      "product_id": "P029",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 250
    },
    {
      "receipt_id": "R0060",
      "product_id": "P030",
      "receipt_date": "2026-01-31",
      "quantity": 20,
      "unit_cost": 160
    },
    {
      "receipt_id": "R0061",
      "product_id": "P001",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 120
    },
    {
      "receipt_id": "R0062",
      "product_id": "P002",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 280
    },
    {
      "receipt_id": "R0063",
      "product_id": "P003",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 260
    },
    {
      "receipt_id": "R0064",
      "product_id": "P004",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 70
    },
    {
      "receipt_id": "R0065",
      "product_id": "P005",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 180
    },
    {
      "receipt_id": "R0066",
      "product_id": "P006",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 50
    },
    {
      "receipt_id": "R0067",
      "product_id": "P007",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 110
    },
    {
      "receipt_id": "R0068",
      "product_id": "P008",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 210
    },
    {
      "receipt_id": "R0069",
      "product_id": "P009",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 50
    },
    {
      "receipt_id": "R0070",
      "product_id": "P010",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 110
    },
    {
      "receipt_id": "R0071",
      "product_id": "P011",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 270
    },
    {
      "receipt_id": "R0072",
      "product_id": "P012",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 180
    },
    {
      "receipt_id": "R0073",
      "product_id": "P013",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 190
    },
    {
      "receipt_id": "R0074",
      "product_id": "P014",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 130
    },
    {
      "receipt_id": "R0075",
      "product_id": "P015",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 290
    },
    {
      "receipt_id": "R0076",
      "product_id": "P016",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 270
    },
    {
      "receipt_id": "R0077",
      "product_id": "P017",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 150
    },
    {
      "receipt_id": "R0078",
      "product_id": "P018",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 90
    },
    {
      "receipt_id": "R0079",
      "product_id": "P019",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 290
    },
    {
      "receipt_id": "R0080",
      "product_id": "P020",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 80
    },
    {
      "receipt_id": "R0081",
      "product_id": "P021",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 170
    },
    {
      "receipt_id": "R0082",
      "product_id": "P022",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 160
    },
    {
      "receipt_id": "R0083",
      "product_id": "P023",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 240
    },
    {
      "receipt_id": "R0084",
      "product_id": "P024",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 300
    },
    {
      "receipt_id": "R0085",
      "product_id": "P025",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 280
    },
    {
      "receipt_id": "R0086",
      "product_id": "P026",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 220
    },
    {
      "receipt_id": "R0087",
      "product_id": "P027",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 170
    },
    {
      "receipt_id": "R0088",
      "product_id": "P028",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 220
    },
    {
      "receipt_id": "R0089",
      "product_id": "P029",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 250
    },
    {
      "receipt_id": "R0090",
      "product_id": "P030",
      "receipt_date": "2026-03-02",
      "quantity": 20,
      "unit_cost": 160
    },
    {
      "receipt_id": "R0091",
      "product_id": "P001",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 120
    },
    {
      "receipt_id": "R0092",
      "product_id": "P002",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 280
    },
    {
      "receipt_id": "R0093",
      "product_id": "P003",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 260
    },
    {
      "receipt_id": "R0094",
      "product_id": "P004",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 70
    },
    {
      "receipt_id": "R0095",
      "product_id": "P005",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 180
    },
    {
      "receipt_id": "R0096",
      "product_id": "P006",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 50
    },
    {
      "receipt_id": "R0097",
      "product_id": "P007",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 110
    },
    {
      "receipt_id": "R0098",
      "product_id": "P008",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 210
    },
    {
      "receipt_id": "R0099",
      "product_id": "P009",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 50
    },
    {
      "receipt_id": "R0100",
      "product_id": "P010",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 110
    },
    {
      "receipt_id": "R0101",
      "product_id": "P011",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 270
    },
    {
      "receipt_id": "R0102",
      "product_id": "P012",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 180
    },
    {
      "receipt_id": "R0103",
      "product_id": "P013",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 190
    },
    {
      "receipt_id": "R0104",
      "product_id": "P014",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 130
    },
    {
      "receipt_id": "R0105",
      "product_id": "P015",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 290
    },
    {
      "receipt_id": "R0106",
      "product_id": "P016",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 270
    },
    {
      "receipt_id": "R0107",
      "product_id": "P017",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 150
    },
    {
      "receipt_id": "R0108",
      "product_id": "P018",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 90
    },
    {
      "receipt_id": "R0109",
      "product_id": "P019",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 290
    },
    {
      "receipt_id": "R0110",
      "product_id": "P020",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 80
    },
    {
      "receipt_id": "R0111",
      "product_id": "P021",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 170
    },
    {
      "receipt_id": "R0112",
      "product_id": "P022",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 160
    },
    {
      "receipt_id": "R0113",
      "product_id": "P023",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 240
    },
    {
      "receipt_id": "R0114",
      "product_id": "P024",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 300
    },
    {
      "receipt_id": "R0115",
      "product_id": "P025",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 280
    },
    {
      "receipt_id": "R0116",
      "product_id": "P026",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 220
    },
    {
      "receipt_id": "R0117",
      "product_id": "P027",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 170
    },
    {
      "receipt_id": "R0118",
      "product_id": "P028",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 220
    },
    {
      "receipt_id": "R0119",
      "product_id": "P029",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 250
    },
    {
      "receipt_id": "R0120",
      "product_id": "P030",
      "receipt_date": "2026-04-01",
      "quantity": 20,
      "unit_cost": 160
    },
    {
      "receipt_id": "R0121",
      "product_id": "P001",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 120
    },
    {
      "receipt_id": "R0122",
      "product_id": "P002",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 280
    },
    {
      "receipt_id": "R0123",
      "product_id": "P003",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 260
    },
    {
      "receipt_id": "R0124",
      "product_id": "P004",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 70
    },
    {
      "receipt_id": "R0125",
      "product_id": "P005",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 180
    },
    {
      "receipt_id": "R0126",
      "product_id": "P006",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 50
    },
    {
      "receipt_id": "R0127",
      "product_id": "P007",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 110
    },
    {
      "receipt_id": "R0128",
      "product_id": "P008",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 210
    },
    {
      "receipt_id": "R0129",
      "product_id": "P009",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 50
    },
    {
      "receipt_id": "R0130",
      "product_id": "P010",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 110
    },
    {
      "receipt_id": "R0131",
      "product_id": "P011",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 270
    },
    {
      "receipt_id": "R0132",
      "product_id": "P012",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 180
    },
    {
      "receipt_id": "R0133",
      "product_id": "P013",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 190
    },
    {
      "receipt_id": "R0134",
      "product_id": "P014",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 130
    },
    {
      "receipt_id": "R0135",
      "product_id": "P015",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 290
    },
    {
      "receipt_id": "R0136",
      "product_id": "P016",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 270
    },
    {
      "receipt_id": "R0137",
      "product_id": "P017",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 150
    },
    {
      "receipt_id": "R0138",
      "product_id": "P018",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 90
    },
    {
      "receipt_id": "R0139",
      "product_id": "P019",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 290
    },
    {
      "receipt_id": "R0140",
      "product_id": "P020",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 80
    },
    {
      "receipt_id": "R0141",
      "product_id": "P021",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 170
    },
    {
      "receipt_id": "R0142",
      "product_id": "P022",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 160
    },
    {
      "receipt_id": "R0143",
      "product_id": "P023",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 240
    },
    {
      "receipt_id": "R0144",
      "product_id": "P024",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 300
    },
    {
      "receipt_id": "R0145",
      "product_id": "P025",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 280
    },
    {
      "receipt_id": "R0146",
      "product_id": "P026",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 220
    },
    {
      "receipt_id": "R0147",
      "product_id": "P027",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 170
    },
    {
      "receipt_id": "R0148",
      "product_id": "P028",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 220
    },
    {
      "receipt_id": "R0149",
      "product_id": "P029",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 250
    },
    {
      "receipt_id": "R0150",
      "product_id": "P030",
      "receipt_date": "2026-05-01",
      "quantity": 20,
      "unit_cost": 160
    },
    {
      "receipt_id": "R0151",
      "product_id": "P001",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 120
    },
    {
      "receipt_id": "R0152",
      "product_id": "P002",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 280
    },
    {
      "receipt_id": "R0153",
      "product_id": "P003",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 260
    },
    {
      "receipt_id": "R0154",
      "product_id": "P004",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 70
    },
    {
      "receipt_id": "R0155",
      "product_id": "P005",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 180
    },
    {
      "receipt_id": "R0156",
      "product_id": "P006",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 50
    },
    {
      "receipt_id": "R0157",
      "product_id": "P007",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 110
    },
    {
      "receipt_id": "R0158",
      "product_id": "P008",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 210
    },
    {
      "receipt_id": "R0159",
      "product_id": "P009",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 50
    },
    {
      "receipt_id": "R0160",
      "product_id": "P010",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 110
    },
    {
      "receipt_id": "R0161",
      "product_id": "P011",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 270
    },
    {
      "receipt_id": "R0162",
      "product_id": "P012",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 180
    },
    {
      "receipt_id": "R0163",
      "product_id": "P013",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 190
    },
    {
      "receipt_id": "R0164",
      "product_id": "P014",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 130
    },
    {
      "receipt_id": "R0165",
      "product_id": "P015",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 290
    },
    {
      "receipt_id": "R0166",
      "product_id": "P016",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 270
    },
    {
      "receipt_id": "R0167",
      "product_id": "P017",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 150
    },
    {
      "receipt_id": "R0168",
      "product_id": "P018",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 90
    },
    {
      "receipt_id": "R0169",
      "product_id": "P019",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 290
    },
    {
      "receipt_id": "R0170",
      "product_id": "P020",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 80
    },
    {
      "receipt_id": "R0171",
      "product_id": "P021",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 170
    },
    {
      "receipt_id": "R0172",
      "product_id": "P022",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 160
    },
    {
      "receipt_id": "R0173",
      "product_id": "P023",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 240
    },
    {
      "receipt_id": "R0174",
      "product_id": "P024",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 300
    },
    {
      "receipt_id": "R0175",
      "product_id": "P025",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 280
    },
    {
      "receipt_id": "R0176",
      "product_id": "P026",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 220
    },
    {
      "receipt_id": "R0177",
      "product_id": "P027",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 170
    },
    {
      "receipt_id": "R0178",
      "product_id": "P028",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 220
    },
    {
      "receipt_id": "R0179",
      "product_id": "P029",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 250
    },
    {
      "receipt_id": "R0180",
      "product_id": "P030",
      "receipt_date": "2026-05-31",
      "quantity": 20,
      "unit_cost": 160
    }
  ],
  "expenses": [
    {
      "expense_id": "E0001",
      "expense_date": "2026-02-19",
      "category": "Rent",
      "amount": -100
    },
    {
      "expense_id": "E0002",
      "expense_date": "2026-06-19",
      "category": "Utilities",
      "amount": 790
    },
    {
      "expense_id": "E0003",
      "expense_date": "2026-01-21",
      "category": "Utilities",
      "amount": 300
    },
    {
      "expense_id": "E0004",
      "expense_date": "2026-04-08",
      "category": "Transport",
      "amount": 1210
    },
    {
      "expense_id": "E0005",
      "expense_date": "2026-06-12",
      "category": "Transport",
      "amount": 460
    },
    {
      "expense_id": "E0006",
      "expense_date": "2026-04-05",
      "category": "Transport",
      "amount": 580
    },
    {
      "expense_id": "E0007",
      "expense_date": "2026-06-21",
      "category": "Transport",
      "amount": 230
    },
    {
      "expense_id": "E0008",
      "expense_date": "2026-06-05",
      "category": "Utilities",
      "amount": 1410
    },
    {
      "expense_id": "E0009",
      "expense_date": "2026-03-04",
      "category": "Utilities",
      "amount": 1230
    },
    {
      "expense_id": "E0010",
      "expense_date": "2026-04-08",
      "category": "Transport",
      "amount": 1470
    },
    {
      "expense_id": "E0011",
      "expense_date": "2026-02-26",
      "category": "Transport",
      "amount": 190
    },
    {
      "expense_id": "E0012",
      "expense_date": "2026-02-28",
      "category": "Rent",
      "amount": 850
    },
    {
      "expense_id": "E0013",
      "expense_date": "2026-04-13",
      "category": "Transport",
      "amount": 210
    },
    {
      "expense_id": "E0014",
      "expense_date": "2026-02-24",
      "category": "Salaries",
      "amount": 850
    },
    {
      "expense_id": "E0015",
      "expense_date": "2026-02-24",
      "category": "Marketing",
      "amount": 1060
    },
    {
      "expense_id": "E0016",
      "expense_date": "2026-06-14",
      "category": "Marketing",
      "amount": 410
    },
    {
      "expense_id": "E0017",
      "expense_date": "2026-03-09",
      "category": "Utilities",
      "amount": 680
    },
    {
      "expense_id": "E0018",
      "expense_date": "2026-05-24",
      "category": "Salaries",
      "amount": 720
    },
    {
      "expense_id": "E0019",
      "expense_date": "2026-05-30",
      "category": "Marketing",
      "amount": 1070
    },
    {
      "expense_id": "E0020",
      "expense_date": "2026-04-03",
      "category": "Utilities",
      "amount": 400
    },
    {
      "expense_id": "E0021",
      "expense_date": "2026-05-11",
      "category": "Marketing",
      "amount": 280
    },
    {
      "expense_id": "E0022",
      "expense_date": "2026-01-13",
      "category": "Rent",
      "amount": 440
    },
    {
      "expense_id": "E0023",
      "expense_date": "2026-06-10",
      "category": "Utilities",
      "amount": 1130
    },
    {
      "expense_id": "E0024",
      "expense_date": "2026-06-02",
      "category": "Rent",
      "amount": 1030
    },
    {
      "expense_id": "E0025",
      "expense_date": "2026-04-08",
      "category": "Salaries",
      "amount": 1240
    },
    {
      "expense_id": "E0026",
      "expense_date": "2026-05-16",
      "category": "Transport",
      "amount": 1460
    },
    {
      "expense_id": "E0027",
      "expense_date": "2026-01-03",
      "category": "Rent",
      "amount": 1420
    },
    {
      "expense_id": "E0028",
      "expense_date": "2026-03-10",
      "category": "Transport",
      "amount": 330
    },
    {
      "expense_id": "E0029",
      "expense_date": "2026-03-17",
      "category": "Marketing",
      "amount": 450
    },
    {
      "expense_id": "E0030",
      "expense_date": "2026-04-27",
      "category": "Rent",
      "amount": 720
    },
    {
      "expense_id": "E0031",
      "expense_date": "2026-05-09",
      "category": "Utilities",
      "amount": 1340
    },
    {
      "expense_id": "E0032",
      "expense_date": "2026-01-28",
      "category": "Transport",
      "amount": 1340
    },
    {
      "expense_id": "E0033",
      "expense_date": "2026-06-05",
      "category": "Utilities",
      "amount": 440
    },
    {
      "expense_id": "E0034",
      "expense_date": "2026-04-06",
      "category": "Utilities",
      "amount": 1430
    },
    {
      "expense_id": "E0035",
      "expense_date": "2026-05-16",
      "category": "Rent",
      "amount": 870
    },
    {
      "expense_id": "E0036",
      "expense_date": "2026-05-06",
      "category": "Rent",
      "amount": 330
    },
    {
      "expense_id": "E0037",
      "expense_date": "2026-04-03",
      "category": "Transport",
      "amount": 660
    },
    {
      "expense_id": "E0038",
      "expense_date": "2026-01-15",
      "category": "Utilities",
      "amount": 1500
    },
    {
      "expense_id": "E0039",
      "expense_date": "2026-01-21",
      "category": "Rent",
      "amount": 1290
    },
    {
      "expense_id": "E0040",
      "expense_date": "2026-01-18",
      "category": "Salaries",
      "amount": 370
    },
    {
      "expense_id": "E0041",
      "expense_date": "2026-02-02",
      "category": "Marketing",
      "amount": 1450
    },
    {
      "expense_id": "E0042",
      "expense_date": "2026-02-12",
      "category": "Transport",
      "amount": 1400
    },
    {
      "expense_id": "E0043",
      "expense_date": "2026-06-05",
      "category": "Marketing",
      "amount": 590
    },
    {
      "expense_id": "E0044",
      "expense_date": "2026-05-19",
      "category": "Utilities",
      "amount": 840
    },
    {
      "expense_id": "E0045",
      "expense_date": "2026-04-13",
      "category": "Transport",
      "amount": 1170
    },
    {
      "expense_id": "E0046",
      "expense_date": "2026-05-13",
      "category": "Marketing",
      "amount": 350
    },
    {
      "expense_id": "E0047",
      "expense_date": "2026-03-05",
      "category": "Utilities",
      "amount": 210
    },
    {
      "expense_id": "E0048",
      "expense_date": "2026-03-28",
      "category": "Rent",
      "amount": 1460
    },
    {
      "expense_id": "E0049",
      "expense_date": "2026-02-28",
      "category": "Salaries",
      "amount": 610
    },
    {
      "expense_id": "E0050",
      "expense_date": "2026-01-02",
      "category": "Rent",
      "amount": 200
    },
    {
      "expense_id": "E0051",
      "expense_date": "2026-02-28",
      "category": "Rent",
      "amount": 130
    },
    {
      "expense_id": "E0052",
      "expense_date": "2026-03-26",
      "category": "Rent",
      "amount": 1360
    },
    {
      "expense_id": "E0053",
      "expense_date": "2026-03-02",
      "category": "Transport",
      "amount": 1290
    },
    {
      "expense_id": "E0054",
      "expense_date": "2026-02-24",
      "category": "Salaries",
      "amount": 380
    },
    {
      "expense_id": "E0055",
      "expense_date": "2026-05-27",
      "category": "Salaries",
      "amount": 1260
    },
    {
      "expense_id": "E0056",
      "expense_date": "2026-03-04",
      "category": "Marketing",
      "amount": 1090
    },
    {
      "expense_id": "E0057",
      "expense_date": "2026-02-18",
      "category": "Rent",
      "amount": 290
    },
    {
      "expense_id": "E0058",
      "expense_date": "2026-06-18",
      "category": "Marketing",
      "amount": 950
    },
    {
      "expense_id": "E0059",
      "expense_date": "2026-04-19",
      "category": "Marketing",
      "amount": 1240
    },
    {
      "expense_id": "E0060",
      "expense_date": "2026-01-14",
      "category": "Rent",
      "amount": 200
    },
    {
      "expense_id": "E0061",
      "expense_date": "2026-04-14",
      "category": "Transport",
      "amount": 320
    },
    {
      "expense_id": "E0062",
      "expense_date": "2026-03-05",
      "category": "Utilities",
      "amount": 530
    },
    {
      "expense_id": "E0063",
      "expense_date": "2026-05-18",
      "category": "Marketing",
      "amount": 400
    },
    {
      "expense_id": "E0064",
      "expense_date": "2026-04-19",
      "category": "Utilities",
      "amount": 760
    },
    {
      "expense_id": "E0065",
      "expense_date": "2026-04-29",
      "category": "Utilities",
      "amount": 240
    },
    {
      "expense_id": "E0066",
      "expense_date": "2026-04-24",
      "category": "Salaries",
      "amount": 300
    },
    {
      "expense_id": "E0067",
      "expense_date": "2026-01-13",
      "category": "Salaries",
      "amount": 80
    },
    {
      "expense_id": "E0068",
      "expense_date": "2026-01-24",
      "category": "Utilities",
      "amount": 470
    },
    {
      "expense_id": "E0069",
      "expense_date": "2026-04-15",
      "category": "Marketing",
      "amount": 1280
    },
    {
      "expense_id": "E0070",
      "expense_date": "2026-02-24",
      "category": "Marketing",
      "amount": 200
    },
    {
      "expense_id": "E0071",
      "expense_date": "2026-02-12",
      "category": "Marketing",
      "amount": 50
    },
    {
      "expense_id": "E0072",
      "expense_date": "2026-04-10",
      "category": "Transport",
      "amount": 1210
    },
    {
      "expense_id": "E0002",
      "expense_date": "2026-06-19",
      "category": "Utilities",
      "amount": 790
    }
  ]
}');

-- Loading suppliers from JSON
INSERT INTO raw_suppliers (
    supplier_id, supplier_name, location
)
SELECT
    json_extract(value, '$.supplier_id'),
    json_extract(value, '$.supplier_name'),
    json_extract(value, '$.location')
FROM operations_json, json_each(document, '$.suppliers');

-- Loading products from JSON
INSERT INTO raw_products (
    product_id, product_name, category, supplier_id, unit_cost, unit_price, reorder_level
)
SELECT
    json_extract(value, '$.product_id'),
    json_extract(value, '$.product_name'),
    json_extract(value, '$.category'),
    json_extract(value, '$.supplier_id'),
    json_extract(value, '$.unit_cost'),
    json_extract(value, '$.unit_price'),
    json_extract(value, '$.reorder_level')
FROM operations_json, json_each(document, '$.products');

-- Loading stock receipts from JSON
INSERT INTO raw_stock_receipts (
    receipt_id, product_id, receipt_date, quantity, unit_cost
)
SELECT
    json_extract(value, '$.receipt_id'),
    json_extract(value, '$.product_id'),
    json_extract(value, '$.receipt_date'),
    json_extract(value, '$.quantity'),
    json_extract(value, '$.unit_cost')
FROM operations_json, json_each(document, '$.stock_receipts');

-- Loading expenses from JSON
INSERT INTO raw_expenses (
    expense_id, expense_date, category, amount
)
SELECT
    json_extract(value, '$.expense_id'),
    json_extract(value, '$.expense_date'),
    json_extract(value, '$.category'),
    json_extract(value, '$.amount')
FROM operations_json, json_each(document, '$.expenses');

-- Removing the temporary JSON table
DROP TABLE operations_json;
