while true; do
    # Use inotifywait to monitor current directory for changes (modify/create/delete):contentReference[oaicite:1]{index=1}
    inotifywait -r -e modify,create,delete . 
    echo "Changes detected. Rebuilding Docker image..."

    # Stop and remove existing container (if running)
    docker stop myflaskapp 2>/dev/null || true
    docker rm myflaskapp 2>/dev/null || true

    # Build the Docker image (tag latest) and run new container
    docker build -t sobfoxx3/flask-api:latest .
    docker run -d --name myflaskapp -p 5000:5000 sobfoxx3/flask-api:latest

    echo "Deployment complete."
done
