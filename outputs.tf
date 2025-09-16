output "service_ip" {
  description = "The external IP of the load balancer"
  value       = kubernetes_service.app_service.status[0].load_balancer[0].ingress[0].ip
}
