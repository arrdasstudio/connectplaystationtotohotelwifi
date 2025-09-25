# Use Ubuntu as base image for better networking tool support
FROM ubuntu:22.04

# Avoid prompts from apt
ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies and networking tools
RUN apt-get update && apt-get install -y \
    # Basic utilities
    curl \
    wget \
    git \
    vim \
    nano \
    tree \
    htop \
    # Networking tools
    net-tools \
    iputils-ping \
    iproute2 \
    dnsutils \
    netcat-openbsd \
    tcpdump \
    wireshark-common \
    nmap \
    arp-scan \
    # WiFi and wireless tools
    wireless-tools \
    wpasupplicant \
    hostapd \
    # Development tools
    python3 \
    python3-pip \
    nodejs \
    npm \
    # Additional useful tools
    jq \
    unzip \
    zip \
    screen \
    tmux \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Install Python packages that might be useful for networking
RUN pip3 install \
    requests \
    beautifulsoup4 \
    scapy \
    netaddr \
    python-nmap

# Create a non-root user
RUN useradd -m -s /bin/bash developer && \
    usermod -aG sudo developer

# Create working directory
WORKDIR /app

# Copy project files (when they exist)
COPY . /app/

# Change ownership of the working directory
RUN chown -R developer:developer /app

# Switch to non-root user
USER developer

# Set up bash aliases and environment
RUN echo "alias ll='ls -alF'" >> ~/.bashrc && \
    echo "alias la='ls -A'" >> ~/.bashrc && \
    echo "alias l='ls -CF'" >> ~/.bashrc && \
    echo "export PS1='\[\033[01;32m\]docker-dev\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '" >> ~/.bashrc

# Default command
CMD ["/bin/bash"]