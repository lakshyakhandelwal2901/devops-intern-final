job "hello-devops" {
  datacenters = ["dc1"]
  type = "service"

  group "hello" {
    count = 1

    task "hello-python" {
      driver = "docker"

      config {
        image = "devops-hello:latest"
      }

      resources {
        cpu    = 100  # 100 MHz
        memory = 128  # 128 MB
      }

      # Restart policy
      restart {
        attempts = 3
        interval = "5m"
        delay    = "15s"
        mode     = "delay"
      }
    }
  }
}
