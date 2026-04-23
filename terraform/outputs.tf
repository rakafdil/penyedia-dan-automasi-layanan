output "instance_name" {
  description = "Nama instance VM yang berhasil dibuat"
  value       = google_compute_instance.vm_instance.name
}

output "public_ip" {
  description = "Alamat IP Publik dari VM untuk diakses publik"
  value       = google_compute_instance.vm_instance.network_interface[0].access_config[0].nat_ip
}