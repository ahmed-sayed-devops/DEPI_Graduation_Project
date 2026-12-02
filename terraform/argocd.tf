# Deploy Argo CD automatically after RKE2 cluster bootstrap
resource "null_resource" "argocd_setup" {
  depends_on = [
    null_resource.bastion_ansible_bootstrap,
    aws_lb.app_alb
  ]

  triggers = {
    bootstrap_id         = null_resource.bastion_ansible_bootstrap.id
    argocd_playbook_hash = filesha256("${path.module}/../ansible/argocd.yml")
  }

  connection {
    type        = "ssh"
    host        = aws_eip.bastion_eip.public_ip
    user        = "ubuntu"
    private_key = tls_private_key.rsa_key.private_key_pem
    timeout     = "5m"
  }

  provisioner "file" {
    source      = "${path.module}/../ansible/argocd.yml"
    destination = "/home/ubuntu/argocd.yml"
  }

  provisioner "remote-exec" {
    inline = [
      "mkdir -p /home/ubuntu/ansible",
      "mv -f /home/ubuntu/argocd.yml /home/ubuntu/ansible/argocd.yml",
      "cd /home/ubuntu/ansible && ansible-playbook argocd.yml -e \"alb_dns=${aws_lb.app_alb.dns_name}\""
    ]
  }
}
