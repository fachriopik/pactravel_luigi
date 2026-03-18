# ✈️ Data Warehouse & ELT Pipeline Project (PacTravel)

## 📌 Objective

Project ini bertujuan untuk:

* Membangun **Data Warehouse Schema (Dimensional Model)**
* Mengimplementasikan **ELT Pipeline menggunakan dbt**
* Mengorkestrasi pipeline menggunakan **Luigi**

---

# 📊 Step 1 — Requirements Gathering

## 🧾 Data Source

Dataset: **PacTravel Dataset**
Sumber: [https://github.com/Kurikulum-Sekolah-Pacmann/pactravel-dataset.git](https://github.com/Kurikulum-Sekolah-Pacmann/pactravel-dataset.git)

Dataset mencakup:

* Flights (aircraft, airlines, airports)
* Hotels
* Customers
* Bookings (flight & hotel)

---

## 🧠 Business Understanding

### 🎯 Kebutuhan User

1. **Track Daily Booking Volume**

   * Jumlah booking flight & hotel per hari

2. **Monitor Average Ticket Price**

   * Analisis fluktuasi harga tiket

---

## ❗ Problem

* Data tersebar di banyak tabel (tidak siap analisis)
* Tidak ada agregasi harian
* Sulit melihat trend harga & demand

---

## ✅ Solution

* Membangun **Data Warehouse (Star Schema)**
* Membuat **fact table untuk analisis agregasi**
* Menggunakan **dbt untuk transformasi terstruktur**

---

# 🏗️ Step 2 — Data Warehouse Design

## 1. Select Business Process

* Booking (Flight & Hotel)

---

## 2. Declare Grain

* 1 baris = 1 transaksi booking hotal & pesawat
* 1 baris = agregasi harian booking

---

## 3. Dimension Tables

* `dim_customer`
* `dim_airline`
* `dim_airport`
* `dim_hotel`
* `dim_date`

---

## 4. Fact Tables

### ✅ 1. Transaction Fact

* `fact_flight_booking`
* Granularity: per transaksi

### ✅ 2. Transaction Fact

* `fact_hotel_booking`
* Granularity: per transaksi

### ✅ 3. Aggregated Fact

* `fct_daily_order`
* Granularity: per hari

📊 Digunakan untuk:

* Trend analysis
* Dashboard

---

## 5. SCD Strategy

Menggunakan:

* **SCD Type 1**

Tujuan:

* Tidak perlu melakukan

---

## 6. ERD (Conceptual)

```
![alt text](image.png)
```
---

# ⚙️ Step 3 — ELT Pipeline Implementation

## 🧰 Tools & Technology

* **Python** → Extract & Load
* **Luigi** → Orchestration
* **dbt** → Transform
* **PostgreSQL** → Data Warehouse

---

## 🔄 Workflow

```
Extract → Data Warehouse(Load (Staging) → Transform (dbt))
```

---

## 🧩 Pipeline Detail

### 1. Extract

* Ambil data dari source
* Simpan ke temporary storage

### 2. Load

* Insert ke schema staging

### 3. Transform (dbt)

* Build dimension tables
* Build fact tables
* Aggregation (daily summary)

---

## ⏰ Scheduling

* Menggunakan Luigi scheduler

```bash
luigid --port 8082
```

---

## 🚨 Alerting

* Logging pipeline
* Status: Success / Failed
* Error disimpan di log file

---

# 📊 Step 4 — Pipeline Result

## ✅ Output Tables

### 1. fact_booking_hotel

* Detail transaksi hotel

### 2. fact_flight_booking

* Detail transaksi penerbangan

### 3. fct_daily_booking

* Total booking per hari
* Average ticket price

---

## 📈 Sample Query

### Daily Booking Volume

```sql
SELECT booking_date, COUNT(*) AS total_booking
FROM fct_booking
GROUP BY booking_date
ORDER BY booking_date;
```

---

### Average Ticket Price

```sql
SELECT booking_date, AVG(ticket_price) AS avg_price
FROM fct_booking
GROUP BY booking_date;
```

---

## ✅ Validation

* Data berhasil masuk ke warehouse
* Query menghasilkan insight sesuai kebutuhan

---

# 🧾 Step 5 — Report

Project ini mencakup:

* Data Warehouse Design
* ELT Pipeline
* dbt Transformation
* Luigi Orchestration

---

# 🚀 Key Highlights

* Menggunakan **Star Schema**
* Implementasi **3 jenis fact table**
* Pipeline **modular & scalable**
* Menggunakan **dbt best practice**

---

# 🔮 Future Improvement

* Integrasi ke **Apache Airflow**
* Data Quality Check (Great Expectations)
* Dashboard (Metabase / Tableau)

---

# 👨‍💻 Author

Riesya Fachri Rofi

---

# 📌 Notes

Pastikan sebelum running:

* dbt sudah terinstall
* database aktif
* env variable sudah benar

---
