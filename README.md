# Terraform GKE App Deployment

This project automates deployment of your app to GKE using Terraform.

## Steps

1. Authenticate with GCP:
   ```bash
   gcloud auth application-default login
   gcloud config set project ai-applications-470811
   ```

2. Build & Push Docker Image to Artifact Registry:
   ```bash
   gcloud builds submit --config cloudbuild.yaml .
   ```

3. Initialize & Apply Terraform:
   ```bash
   terraform init
   terraform apply -auto-approve
   ```

4. Get External IP:
   ```bash
   kubectl get svc lyric-service
   ```
