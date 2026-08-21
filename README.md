# Dibimbingid-Project-Credit-Risk-Analysis
This project was completed as an assignment for diBimbingid. For this project, I evaluated the parameters of an automated credit approval system using SQL and Tableau.

# Credit Risk Portfolio & Default Mitigation

## 📌 Project Overview
Proyek ini bertujuan mengevaluasi parameter *decision engine* otomatis pada portofolio kredit konsumen. Dari total eksposur sebesar $3.43 Miliar, ditemukan bahwa tingkat kerugian finansial (*Financial Loss Rate*) mencapai 19.20%, melampaui rasio akun gagal bayar (*Account Default Rate*) di angka 17.89%. Proyek ini mengidentifikasi titik kebocoran margin dan merekomendasikan pembaruan parameter persetujuan otomatis guna memitigasi kerugian.

**📊 [LIHAT DASHBOARD INTERAKTIF DI TABLEAU PUBLIC](Masukkan_Link_Tableau_Public_Anda_Di_Sini)**

## 🛠️ Tools Used
*   **SQL (DBeaver):** Data cleaning, feature engineering (pengkategorian DTI & stabilitas masa kerja), dan agregasi data.
*   **Tableau:** Visualisasi data tingkat lanjut, formulasi metrik finansial dinamis, dan penyusunan narasi *Pyramid Principle*.

## 🔑 Key Findings
1. **Beban Hutang Mendominasi Risiko:** Kategori DTI > 35 ('Berisiko Tinggi') mencatat tingkat gagal bayar ekstrem sebesar **30.45%**.
2. **Intensi Pembiayaan Berisiko:** Pengajuan kredit dengan tujuan *Small Business* menelan kerugian terburuk dengan tingkat gagal bayar mencapai **28.89%**.
3. **Penyangga Stabilitas Fundamental:** Nasabah menengah (masa kerja 2-5 tahun) memiliki risiko terendah (17.32%). Anomali justru ditemukan pada pegawai paling senior (>5 tahun) yang menyentuh angka 18.16%, mengindikasikan pengambilan eksposur limit yang terlalu besar pada segmen tersebut.

## 🎯 Strategic Action Plan
Berdasarkan wawasan data, direkomendasikan pembaruan parameter instan pada mesin *credit scoring*:
*   Terapkan aturan penolakan mutlak (*Hard Reject*) untuk aplikasi dengan DTI Kategori 4.
*   Wajibkan agunan tambahan atau syarat *Loan-to-Value* (LTV) yang lebih ketat khusus untuk aplikasi *Small Business*.

## 📂 Repository Contents
*   `credit_risk_query.sql`: Skrip DDL, manipulasi data, dan rekayasa fitur (*feature engineering*).
*   `Dashboard_Screenshot.png`: Tangkapan layar visualisasi Tableau.
