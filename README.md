# PlayStation Hotel WiFi Connection Tool

A Docker-based development environment for creating tools to connect PlayStation consoles to hotel WiFi networks that require web-based authentication.

## 🐳 Docker Environment

This project includes a complete Docker environment to keep your system clean while providing all necessary networking tools for WiFi analysis and connection automation.

### Prerequisites

- Docker Desktop installed and running
- Basic familiarity with command line

### Quick Start

1. **Build and start the environment:**
   ```bash
   ./scripts/dev.sh build
   ./scripts/dev.sh start
   ```

2. **Connect to the development environment:**
   ```bash
   ./scripts/dev.sh shell
   ```

3. **Stop the environment when done:**
   ```bash
   ./scripts/dev.sh stop
   ```

## 📁 Project Structure

```
connectplaystationtotohotelwifi/
├── Dockerfile                 # Docker image definition
├── docker-compose.yml        # Container orchestration
├── .dockerignore             # Files to exclude from build
├── scripts/
│   └── dev.sh               # Development environment manager
├── data/                    # Persistent data directory
└── README.md               # This file
```

## 🛠 Available Tools in Container

The Docker environment comes pre-installed with:

### Networking Tools
- `nmap` - Network discovery and security auditing
- `tcpdump` - Packet analyzer
- `wireshark-common` - Network protocol analyzer tools
- `arp-scan` - ARP scanning and fingerprinting
- `netcat` - Network utility for reading/writing network connections
- `ping`, `dig`, `nslookup` - Basic network diagnostics

### WiFi Tools
- `wireless-tools` - Tools for manipulating Linux Wireless Extensions
- `wpasupplicant` - WPA/WPA2/IEEE 802.1X Supplicant
- `hostapd` - IEEE 802.11 AP and IEEE 802.1X/WPA/WPA2/EAP/RADIUS Authenticator

### Development Tools
- `python3` with networking libraries (`requests`, `scapy`, `beautifulsoup4`, `netaddr`)
- `nodejs` and `npm`
- Text editors (`vim`, `nano`)
- Version control (`git`)
- Utilities (`curl`, `wget`, `jq`, `tree`)

## 🚀 Usage

### Development Script Commands

The `./scripts/dev.sh` script provides easy management of your Docker environment:

```bash
# Build the Docker image
./scripts/dev.sh build

# Start the development environment
./scripts/dev.sh start

# Connect to the running container
./scripts/dev.sh shell

# Show container status
./scripts/dev.sh status

# View container logs
./scripts/dev.sh logs

# Stop the environment
./scripts/dev.sh stop

# Clean up (removes container and image)
./scripts/dev.sh clean

# Show help
./scripts/dev.sh help
```

### Working in the Container

Once inside the container (`./scripts/dev.sh shell`), you have access to:

1. **Your project files** mounted at `/app`
2. **Persistent data directory** at `/app/data`
3. **All networking and development tools**
4. **Network access** with host networking mode for WiFi interaction

### Example Workflow

```bash
# Build and start the environment
./scripts/dev.sh build
./scripts/dev.sh start

# Connect to the container
./scripts/dev.sh shell

# Inside the container - scan for networks
iwlist scan

# Analyze network traffic
tcpdump -i wlan0

# Run Python scripts for automation
python3 wifi_connector.py

# Exit the container
exit

# Stop the environment
./scripts/dev.sh stop
```

## ⚠️ Security Considerations

### Privileged Mode
The container runs in privileged mode with host networking to access WiFi interfaces. This is necessary for network operations but comes with security implications:

- Only use this environment on trusted networks
- Be cautious with network operations
- Don't run untrusted code in the container

### Network Access
The container has full network access and can:
- Scan for WiFi networks
- Capture network traffic
- Make network connections
- Access your host's network interfaces

## 🔧 Customization

### Adding New Tools

To add new tools to the environment:

1. Edit `Dockerfile` and add packages to the `apt-get install` section
2. Rebuild the image: `./scripts/dev.sh build`

### Modifying Network Configuration

Edit `docker-compose.yml` to change:
- Network mode (currently set to `host` for WiFi access)
- Volume mounts
- Environment variables

### Persistent Data

The `data/` directory is mounted into the container at `/app/data` and persists between container restarts. Use this for:
- Configuration files
- Captured network data
- Scripts and tools you develop

## 🚨 Troubleshooting

### Docker Issues
- **"Docker is not running"**: Start Docker Desktop
- **Permission denied**: Make sure the dev.sh script is executable: `chmod +x scripts/dev.sh`

### Network Issues
- **Can't see WiFi networks**: Ensure host networking mode is enabled in docker-compose.yml
- **No network access**: Check if Docker has network permissions on macOS

### Container Issues
- **Container won't start**: Check logs with `./scripts/dev.sh logs`
- **Out of space**: Clean up with `./scripts/dev.sh clean`

## 📝 Development Notes

This environment is designed for:
- WiFi network analysis and automation
- Hotel captive portal bypass techniques
- PlayStation network configuration
- Network security research (ethical use only)

Always ensure your use complies with local laws and terms of service of networks you're connecting to.

## 🤝 Contributing

When developing in this environment:
1. Use the `data/` directory for persistent files
2. Test your changes in the isolated container
3. Document any new dependencies in the Dockerfile
4. Update this README if you add new features

---

Happy coding! 🎮📶