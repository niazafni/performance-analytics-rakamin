Analisis Kinerja Kimia Farma Tahun 2020-2023. 
Tujuan analisis ini adalah melakukan evaluasi kinerja bisnis kimia farma pada periode tersebut sehingga dapat memperoleh wawasan yang mendalam.
## Sumber Data
Proyek ini menggunakan data transaksi, produk, dan kantor cabang yang disimpan di Google BigQuery dengan detail sebagai berikut:
- *Project ID:* rakaminkf-21147
- *Tabel Utama:* kf_final_transaction
- *Kolom-Kolom mandatory yang digunakan:*
  1. transaction_id : kode id transaksi, 
  2. date : tanggal transaksi dilakukan, 
  3. branch_id : kode id cabang Kimia Farma, 
  4. branch_name : nama cabang Kimia Farma, 
  5. kota : kota cabang Kimia Farma, 
  6. provinsi : provinsi cabang Kimia Farma, 
  7. rating_cabang : penilaian konsumen terhadap cabang Kimia Farma
  8. customer_name : Nama customer yang melakukan transaksi,
  9. product_id : kode product obat,
  10. product_name : nama obat, 
  11. actual_price : harga obat, 
  12. discount_percentage : Persentase diskon yang diberikan pada obat, 
  13. persentase_gross_laba : Persentase laba yang seharusnya diterima dari obat dengan ketentuan berikut:
      - Harga <= Rp 50.000 -> laba 10%
      - Harga > Rp 50.000 - 100.000 -> laba 15%
      - Harga > Rp 100.000 - 300.000 -> laba 20%
      - Harga > Rp 300.000 - 500.000 -> laba 25%
      - Harga > Rp 500.000 -> laba 30%,
  14. nett_sales : harga setelah diskon,
  15. nett_profit : keuntungan yang diperoleh Kimia Farma,
  16. rating_transaksi : penilaian konsumen terhadap transaksi yang dilakukan.
## Metrik Kunci yang Dihitung
Query SQL (rakamin-kimia-farma1.sql) menghasilkan metrik penting, termasuk:
1.  *Nett Sales (Penjualan Bersih)*
2.  *Nett Profit (Laba Bersih)*
3.  *Persentase Gross Laba* (dihitung berdasarkan harga jual dan diskon).
