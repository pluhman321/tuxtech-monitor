# TuxTech Server Monitor 🖥️

<div align="center">

```
████████╗██╗   ██╗██╗  ██╗████████╗███████╗ ██████╗██╗  ██╗
╚══██╔══╝██║   ██║╚██╗██╔╝╚══██╔══╝██╔════╝██╔════╝██║  ██║
   ██║   ██║   ██║ ╚███╔╝    ██║   █████╗  ██║     ███████║
   ██║   ██║   ██║ ██╔██╗    ██║   ██╔══╝  ██║     ██╔══██║
   ██║   ╚██████╔╝██╔╝ ██╗   ██║   ███████╗╚██████╗██║  ██║
   ╚═╝    ╚═════╝ ╚═╝  ╚═╝   ╚═╝   ╚══════╝ ╚═════╝╚═╝  ╚═╝
```

**Integrated Cloud Computing Platform**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![Shell Script](https://img.shields.io/badge/Shell-Bash-green.svg)](https://www.gnu.org/software/bash/)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](http://makeapullrequest.com)

</div>

## 🚀 Overview

TuxTech Server Monitor is a comprehensive Linux server monitoring tool that provides real-time SSH connection tracking, service monitoring, and system resource visualization with a beautiful ASCII art interface.

## ✨ Features

- 🎨 **Beautiful ASCII Art Logo** - Professional TuxTech branding on every connection
- 🔐 **SSH Connection Monitoring** - Real-time tracking of who connects and disconnects
- 📊 **Service Status Dashboard** - Monitor critical services at a glance
- 💻 **System Resource Tracking** - CPU, memory, and disk usage monitoring
- 📝 **Connection Logging** - Complete audit trail of all server access
- 🎯 **Interactive Menu System** - Easy-to-use interface for all features
- 🔔 **Automatic Login Notifications** - Instant awareness of new connections
- 🌈 **Color-Coded Output** - Clear, readable status indicators

## 📋 Requirements

- Linux-based operating system (Ubuntu, Debian, CentOS, etc.)
- Bash shell (4.0+)
- Basic networking tools (`ss` or `netstat`)
- Optional: Root access for full functionality

## 🔧 Installation

### Quick Install (Recommended)

```bash
# Clone the repository
git clone https://github.com/yourusername/tuxtech-monitor.git
cd tuxtech-monitor

# Run the installer
sudo ./install.sh
```

### Manual Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/tuxtech-monitor.git
cd tuxtech-monitor

# Copy the main monitor script
sudo cp src/tuxtech-monitor.sh /usr/local/bin/tuxtech-monitor
sudo chmod +x /usr/local/bin/tuxtech-monitor

# Install SSH login banner (optional)
sudo cp src/tuxtech-banner.sh /etc/profile.d/
sudo chmod +x /etc/profile.d/tuxtech-banner.sh

# Create log file
sudo touch /var/log/tuxtech_monitor.log
sudo chmod 666 /var/log/tuxtech_monitor.log
```

## 📖 Usage

### Interactive Mode
```bash
tuxtech-monitor
```

### Real-Time Monitoring
```bash
sudo tuxtech-monitor --realtime
# or
sudo tuxtech-monitor -r
```

### Command Line Options
```bash
tuxtech-monitor [OPTIONS]

Options:
  -r, --realtime    Start real-time monitoring
  -h, --help        Show help message
  (no options)      Launch interactive menu
```

## 🎯 Menu Options

1. **Show Current Connections** - Display active SSH sessions
2. **Real-time Monitoring** - Watch for new connections live
3. **Service Status** - Check status of important services
4. **System Resources** - View CPU, memory, and disk usage
5. **Exit** - Close the monitor

## 📁 Project Structure

```
tuxtech-monitor/
├── src/
│   ├── tuxtech-monitor.sh      # Main monitoring script
│   └── tuxtech-banner.sh       # SSH login banner
├── install.sh                  # Automated installer
├── uninstall.sh                # Uninstall script
├── LICENSE                     # MIT License
├── README.md                   # This file
└── docs/
    ├── CONTRIBUTING.md         # Contribution guidelines
    └── screenshots/            # Screenshots folder
```

## 🖼️ Screenshots

### Main Dashboard
![Dashboard](docs/screenshots/dashboard.png)

### Real-Time Monitoring
![Monitoring](docs/screenshots/monitoring.png)

### SSH Login Banner
![Login Banner](docs/screenshots/login.png)

## 🛠️ Configuration

### Customizing the Logo

Edit the ASCII art in `src/tuxtech-monitor.sh` within the `display_logo()` function:

```bash
display_logo() {
    echo -e "${CYAN}${BOLD}"
    cat << "EOF"
    # Your custom ASCII art here
EOF
    echo -e "${NC}"
}
```

### Adding Custom Services

Add services to monitor in the `display_services()` function:

```bash
services=("ssh" "nginx" "apache2" "mysql" "your-service")
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

See [CONTRIBUTING.md](docs/CONTRIBUTING.md) for more details.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- TuxTech team for the amazing platform
- Linux community for inspiration
- Contributors and users of this tool

## 📧 Support

For support, please open an issue in the GitHub repository or contact the TuxTech team.

## 🔮 Roadmap

- [ ] Web dashboard interface
- [ ] Email/Slack notifications
- [ ] Docker container monitoring
- [ ] Multi-server support
- [ ] Historical data graphing
- [ ] API endpoint monitoring
- [ ] Custom alert thresholds
- [ ] Integration with monitoring services

## ⭐ Star History

[![Star History Chart](https://api.star-history.com/svg?repos=yourusername/tuxtech-monitor&type=Date)](https://star-history.com/#yourusername/tuxtech-monitor&Date)

---

<div align="center">
Made with ❤️ by TuxTech | Integrated Cloud Computing Platform
</div>