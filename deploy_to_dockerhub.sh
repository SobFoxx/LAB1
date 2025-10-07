commit=$(git rev-parse --short HEAD)
# Tag the image with the commit hash
docker tag sobfoxx3/flask-api:latest sobfoxx3/flask-api:$commit
echo "Tagged image with commit $commit"

# Login to Docker Hub (prompts for password/token):contentReference[oaicite:2]{index=2}
docker login --username sobfoxx3
# Push the tagged image to Docker Hub
docker push sobfoxx3/flask-api:$commit

echo "Image pushed to Docker Hub: mydockerhubuser/flask-api:$commit"
