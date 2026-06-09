output "loadbalancerdns" {
  value = aws_lb.myalb.dns_name
}
output "instance_id" {
  value = aws_instance.webserver1.id
}