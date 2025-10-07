cd /home/sobfoxx/Desktop/LAB1-DevSecOps
git fetch origin

LOCAL_HASH=$(git rev-parse HEAD)
REMOTE_HASH=$(git rev-parse origin/main)
if [ "$LOCAL_HASH" != "$REMOTE_HASH" ]; then
    echo "New commits detected. Redeploying..."
    # Stop and remove existing container
    docker stop myflaskapp 2>/dev/null || true
    docker rm myflaskapp 2>/dev/null || true
    # Rebuild and run the container
    docker build -t sobfoxx3/flask-api:latest .
    docker run -d --name myflaskapp -p 5000:5000 sobfoxx3/flask-api:latest
    echo "Redeployment complete."
else
    echo "No new commits."
fi
