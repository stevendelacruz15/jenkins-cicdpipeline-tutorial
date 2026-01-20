# -------------------------------------------------------------------
# Public IP address of Jenkins server
# -------------------------------------------------------------------
output "jenkins_public_ip" {
  description = "Public IPv4 address of the Jenkins server"
  value       = aws_instance.jenkins_server.public_ip
}

# -------------------------------------------------------------------
# Jenkins web URL
# -------------------------------------------------------------------
output "jenkins_url" {
  description = "URL to access Jenkins"
  value       = "http://${aws_instance.jenkins_server.public_ip}:8080"
}
