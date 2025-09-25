#!/bin/bash

# PlayStation Hotel WiFi - Development Environment Script
# This script helps you manage your Docker development environment

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Docker is running
check_docker() {
    if ! docker info > /dev/null 2>&1; then
        print_error "Docker is not running. Please start Docker Desktop."
        exit 1
    fi
}

# Build the Docker image
build() {
    print_info "Building Docker image..."
    docker-compose build
    print_success "Docker image built successfully!"
}

# Start the development environment
start() {
    print_info "Starting development environment..."
    docker-compose up -d dev-environment
    print_success "Development environment started!"
    print_info "You can now connect with: ./scripts/dev.sh shell"
}

# Stop the development environment
stop() {
    print_info "Stopping development environment..."
    docker-compose down
    print_success "Development environment stopped!"
}

# Connect to the running container
shell() {
    print_info "Connecting to development environment..."
    if ! docker ps | grep -q ps-hotel-wifi-dev; then
        print_warning "Container is not running. Starting it now..."
        start
        sleep 2
    fi
    docker exec -it ps-hotel-wifi-dev /bin/bash
}

# Show container logs
logs() {
    docker-compose logs -f dev-environment
}

# Clean up Docker resources
clean() {
    print_warning "This will remove the container and image. Are you sure? (y/N)"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        print_info "Cleaning up Docker resources..."
        docker-compose down
        docker rmi playstation-hotel-wifi:latest 2>/dev/null || true
        print_success "Cleanup completed!"
    else
        print_info "Cleanup cancelled."
    fi
}

# Show status of containers
status() {
    print_info "Docker containers status:"
    docker-compose ps
}

# Show help
show_help() {
    echo "PlayStation Hotel WiFi - Docker Development Environment"
    echo ""
    echo "Usage: ./scripts/dev.sh [command]"
    echo ""
    echo "Commands:"
    echo "  build     Build the Docker image"
    echo "  start     Start the development environment"
    echo "  stop      Stop the development environment"
    echo "  shell     Connect to the running container"
    echo "  logs      Show container logs"
    echo "  status    Show container status"
    echo "  clean     Remove container and image"
    echo "  help      Show this help message"
    echo ""
    echo "Examples:"
    echo "  ./scripts/dev.sh build && ./scripts/dev.sh start"
    echo "  ./scripts/dev.sh shell"
    echo "  ./scripts/dev.sh stop"
}

# Main script logic
case "${1:-help}" in
    build)
        check_docker
        build
        ;;
    start)
        check_docker
        start
        ;;
    stop)
        check_docker
        stop
        ;;
    shell)
        check_docker
        shell
        ;;
    logs)
        check_docker
        logs
        ;;
    status)
        check_docker
        status
        ;;
    clean)
        check_docker
        clean
        ;;
    help|--help|-h)
        show_help
        ;;
    *)
        print_error "Unknown command: $1"
        show_help
        exit 1
        ;;
esac