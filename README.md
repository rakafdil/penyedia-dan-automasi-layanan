# Praktik Mandiri: Automasi dan Penyediaan Layanan Modern

**Oleh: Muhammad Raka Fadillah (NIM: 235150200111009)**  
**Fakultas Ilmu Komputer, Universitas Brawijaya**

Repositori ini disusun sebagai objek kajian praktis untuk mata kuliah Pengantar Penyediaan dan Automasi Layanan. Isi proyek difokuskan pada penerapan beberapa pilar utama DevOps secara sederhana dan terdokumentasi.

## Daftar Isi
1. [Manajemen Versi](#manajemen-versi)
2. [Containerization](#containerization)
3. [Manajemen Konfigurasi](#manajemen-konfigurasi-ansible)
4. [Infrastructure as Code](#infrastructure-as-code-terraform)
5. [CI/CD Pipeline](#cicd-pipeline)
6. [Status Implementasi dan Bukti](#status-implementasi-dan-bukti)
7. [Struktur Folder](#struktur-folder)

## Manajemen Versi
Proyek ini menggunakan Git untuk pelacakan perubahan. File `.gitignore` dipakai untuk mencegah file sensitif, artefak build, dan cache ikut terunggah.

## Containerization
Aplikasi Python dikemas menggunakan Docker agar lebih mudah dijalankan dan dipindahkan antar lingkungan.

Cara menjalankan:

```bash
docker-compose up -d
```

## Manajemen Konfigurasi (Ansible)
Automasi konfigurasi server disimpan pada folder `ansible/`. File inventory dan playbook digunakan untuk menyiapkan dependensi pada server target secara konsisten.

## Infrastructure as Code (Terraform)
Penyediaan resource infrastruktur dikelola menggunakan Terraform pada folder `terraform/`.

## CI/CD Pipeline
Bagian ini disiapkan sebagai target pengembangan pipeline otomatis. Jika workflow GitHub Actions ditambahkan, proses pengujian dan deployment dapat dijalankan setiap kali ada perubahan pada branch utama.

## Status Implementasi dan Bukti

### 1. Bagian yang Bisa Langsung Jalan 100%

#### A. Aplikasi dan Docker (app/)
Jika Docker sudah terinstal, masuk ke folder `app/` lalu jalankan:

```bash
docker-compose up -d
```

Hasilnya: aplikasi langsung berjalan. Pada konfigurasi saat ini, aplikasi dapat diakses melalui `http://localhost:8080` dan akan menampilkan tulisan **"Layanan Automasi Berhasil Berjalan!"**.

Bukti hasil running container:

![Bukti containerization berhasil](assets/containerization.png)

#### B. CI/CD GitHub Actions (.github/workflows/)
Saat seluruh file di-push ke repositori GitHub, tab **Actions** akan otomatis menjalankan workflow. GitHub menjalankan runner, menginstal Python, dan melakukan simulasi build image Docker. Jika sukses, akan muncul status centang hijau sebagai bukti pipeline berjalan.

Bukti pipeline berhasil:

![Bukti CI/CD pipeline berhasil](assets/cicd%20pipeline.png)

### 2. Bagian yang Butuh Konfigurasi Tambahan (Simulasi)

#### C. Infrastructure as Code (terraform/)
Perintah `terraform init` dan `terraform plan` dapat dijalankan untuk validasi konfigurasi. Namun, saat menjalankan `terraform apply` untuk benar-benar membuat resource, proses akan gagal jika kredensial cloud belum disiapkan.

Alasan: konfigurasi Terraform mengarah ke Google Cloud Platform (GCP). Diperlukan kredensial (service account/API credentials) dan project ID yang valid. Jika masih menggunakan nilai dummy, resource tidak dapat dibuat.

Bukti inisialisasi Terraform berhasil:

![Bukti terraform init berhasil](assets/terraform.png)

#### D. Manajemen Konfigurasi (ansible/)
Skrip Ansible secara sintaks valid dan siap dijalankan, tetapi eksekusi ke host akan gagal jika target server belum benar-benar tersedia.

Alasan: IP pada `inventory.ini` masih placeholder (contoh `192.168.1.100`). Agar playbook bisa dieksekusi, dibutuhkan IP server Linux yang nyata serta akses SSH yang valid.

## Struktur Folder
```text
/penyedia-dan-automasi-layanan
├── ansible/
│   ├── inventory.ini            # [Topik 4: Manajemen Konfigurasi]
│   └── setup-server.ini         # [Topik 4: Manajemen Konfigurasi]
├── app/
│   ├── Dockerfile               # [Topik 3: Containerization]
│   ├── docker-compose.yml       # [Topik 3: Containerization]
│   ├── main.py                  # Aplikasi sederhana untuk objek kajian
│   └── requirements.txt
├── terraform/
│   ├── main.tf                  # [Topik 5: Infrastructure as Code]
│   ├── outputs.tf
│   └── variables.tf
├── .gitignore                   # [Topik 2: Version Control]
└── README.md                    # Dokumentasi utama dan panduan
```