variable "project_id" {
  description = "ID dari project Google Cloud"
  type        = string
  default     = "proyek-filkom-ub"
}

variable "region" {
  description = "Region utama untuk penyediaan resource"
  type        = string
  default     = "asia-southeast2" 
}

variable "machine_type" {
  description = "Spesifikasi ukuran komputasi VM"
  type        = string
  default     = "e2-micro"
}