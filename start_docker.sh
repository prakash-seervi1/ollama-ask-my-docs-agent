#!/bin/bash

echo "Starting Ask My Docs with Docker..."
echo "======================================"

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "Docker is not running. Please start Docker first."
    exit 1
fi

# Check if Ollama is running
if ! curl -s http://localhost:11434/api/tags > /dev/null 2>&1; then
    echo "Ollama is not running. Please start Ollama first:"
    echo "   ollama serve"
    echo ""
    echo "Then download a model:"
    echo "   ollama pull llama3"
    echo ""
    read -p "Press Enter to continue anyway..."
fi

# Create documents directory if it doesn't exist
mkdir -p documents

# Start the services
echo "Starting Redis Stack and application..."
docker-compose up -d

# Wait a moment for services to start
echo "Waiting for services to start..."
sleep 5

# Check if services are running
if docker-compose ps | grep -q "Up"; then
    echo "Services are running!"
    echo ""
    echo "Access your application:"
    echo "   Web UI: http://localhost:8501"
    echo "   Redis Stack: localhost:6388"
    echo ""
    echo "Add your documents to the 'documents/' folder"
    echo ""
    echo "Useful commands:"
    echo "   View logs: docker-compose logs -f"
    echo "   Stop services: docker-compose down"
    echo "   Restart: docker-compose restart"
else
    echo "Failed to start services. Check logs:"
    docker-compose logs
fi 