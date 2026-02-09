# Phase IV: Deployment Plan

This plan outlines the steps to deploy the Todo Chatbot application to Minikube.

1.  **Analyze Project Structure:**
    *   Review the contents of the `backend` and `frontend` directories to understand the application stacks and dependencies.
    *   Examine the existing `helm/chatbot` directory to assess the current state of the Helm chart.

2.  **Containerize Applications:**
    *   Create a `Dockerfile` for the backend FastAPI application in `backend/Dockerfile`.
    *   Create a `Dockerfile` for the frontend Next.js application in `frontend/Dockerfile`.

3.  **Build Docker Images:**
    *   Start the Minikube cluster.
    *   Set the local environment to use Minikube's Docker daemon.
    *   Build the Docker image for the backend.
    *   Build the Docker image for the frontend.

4.  **Update Helm Chart:**
    *   Review and update `helm/chatbot/Chart.yaml` with the correct chart information.
    *   Review and update `helm/chatbot/values.yaml` to configure the deployments, services, and image tags.
    *   Ensure the image pull policy is set to `Never` or `IfNotPresent` to use the locally built images.
    *   Review and correct the template files in `helm/chatbot/templates/` to ensure they are valid and use the values from `values.yaml`.

5.  **Deploy to Minikube:**
    *   Use `helm install` or `helm upgrade` to deploy the chatbot application using the updated Helm chart.
    *   The release name will be `chatbot`.

6.  **Verify Deployment:**
    *   Check the status of the pods using `kubectl get pods`.
    *   Check the status of the services using `kubectl get services`.
    *   Get the URL for the frontend service using `minikube service chatbot-frontend --url`.
    *   Access the URL in a browser to verify that the application is running.
