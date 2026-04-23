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
6. [Struktur Folder](#struktur-folder)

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