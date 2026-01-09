output "public_ip" {
  description = "IP publica de la instancia"
  value       = aws_instance.ubuntu_instance.public_ip # ¿Qué ponemos aquí?
}
