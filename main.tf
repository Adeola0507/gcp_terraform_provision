resource "google_compute_network" "vpc" {
  name                    = "${var.instance_name}-vpc-net"
  auto_create_subnetworks = true

}

resource "google_compute_instance" "web" {
    name         = var.instance_name
  machine_type = var.machine_type

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    network = google_compute_network.vpc.name
    access_config {}
  }
  
  metadata_startup_script = <<-EOT
    #!/bin/bash
    apt-get update
    apt-get install -y apache2

    cat > /var/www/html/index.html <<HTML
    <!DOCTYPE html>
    <html>
      <head><title>Provisioned with Terraform</title></head>
      <body style="font-family: sans-serif; text-align: center; padding-top: 4rem;">
        <h1>Hello from Terraform!</h1>
        <p>This Apache server was provisioned on GCP by Terraform.</p>
        <p>Served by: <strong>$(hostname)</strong></p>
      </body>
    </html>
    HTML

    systemctl enable apache2
    systemctl restart apache2

  EOT
}
  
  