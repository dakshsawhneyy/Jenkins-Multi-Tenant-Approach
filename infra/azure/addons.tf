# Create a k8s namespace for jenkins -- best practice
resource "kubernetes_namespace" "jenkins" {
  metadata {
    name = "jenkins"
  }
}

# Deploy Jenkins using the Helm chart
resource "helm_release" "jenkins" {
  depends_on = [kubernetes_namespace.jenkins] # Ensure namespace is created first

  name       = "jenkins"
  repository = "https://charts.jenkins.io"
  chart      = "jenkins"
  namespace  = kubernetes_namespace.jenkins.metadata[0].name

  set = [{
    name  = "controller.serviceType"
    value = "LoadBalancer" # Use LoadBalancer to easily access Jenkins externally
  },
  # We also need pvc for it, so it retains data
  {
    name = "controller.persistence.enabled"
    value = "true"
  },
  {
    name = "controller.persistence.size"
    value = "20Gi"
  },
  # NO build will ever run on the controller [controller manager]
  {
    name = "controller.numExecutors" 
    value = "0"
  },
  # enable agent to build our jobs
  {
    name = "agent.enabled"
    value = "true"
  },
  # Jenkins needs an initial admin user.
  {
    name = "controller.admin.username"
    value = "admin"
  }]
}


# For password of admin, use this
# kubectl get secret -n jenkins jenkins \
#   -o jsonpath="{.data.jenkins-admin-password}" | base64 --decode