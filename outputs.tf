# ECS Service Name Output
output "service_name" {
  value = aws_ecs_service.mcp_service.name
}

# ECS Cluster Name Output
output "cluster_name" {
  value = aws_ecs_cluster.main.name
}
