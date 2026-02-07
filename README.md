# 🪟 Windows Development Environment Setup

<div align="center">

[![Windows](https://img.shields.io/badge/Windows-0078D4?style=for-the-badge&logo=windows&logoColor=white)](https://www.microsoft.com/windows)
[![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](https://github.com/PowerShell/PowerShell)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

*Automate your Windows development environment setup in minutes*

</div>

## ✨ Overview

This project provides a **one-click automated setup script** for Windows developers who frequently format their systems or need to quickly establish a productive development environment. The script installs essential development tools using **Winget** - Windows' official package manager.

## 🚀 What Gets Installed

| Tool | Description | Purpose |
|------|-------------|---------|
| **Visual Studio Build Tools** | Microsoft C++ compiler and build tools | C/C++ development |
| **Git** | Version control system | Source code management |
| **Visual Studio Code** | Lightweight code editor | General coding |
| **Windows Terminal** | Modern terminal experience | Command-line interface |
| **Python 3.12** | Python programming language | Python development |
| **Node.js** | JavaScript runtime | Web/JS development |
| **7-Zip** | File compression tool | Archive management |
| **WSL** (optional) | Windows Subsystem for Linux | Linux environment |

## 📋 Prerequisites

- **Windows 10/11** (version 1709 or later)
- **Winget** (Windows App Installer) - included in modern Windows versions
- **Administrator privileges** (recommended for smooth installation)

## 🛠️ Quick Start

### Method 1: Direct Download
1. Download `setup-dev-env.cmd` from the [Releases](https://github.com/yourusername/windows-dev-setup/releases) page
2. Right-click → **"Run as administrator"**
3. Follow the prompts

### Method 2: Clone Repository
```bash
git clone https://github.com/yourusername/windows-dev-setup.git
cd windows-dev-setup
setup-dev-env.cmd
```

## 🎯 Usage

1. **Run as Administrator** for the smoothest experience
2. The script will automatically detect and install all tools
3. Optional WSL installation will prompt for user choice
4. **Restart your computer** after completion
5. Verify installations with:
   ```cmd
   cl          # C++ compiler
   git --version
   code --version
   python --version
   node --version
   ```

## 📁 Project Structure

```
windows-dev-setup/
├── setup-dev-env.cmd     # Main setup script
├── README.md             # This file
├── LICENSE               # MIT License
└── .gitignore           # Git ignore file
```

## ⚙️ Script Features

- ✅ **Silent installation** with progress feedback
- ✅ **Error handling** with clear warning messages
- ✅ **Dependency checking** (verifies winget availability)
- ✅ **Optional WSL** installation with user confirmation
- ✅ **Administrator privilege awareness**
- ✅ **Verification instructions** after completion

## 🎨 Customization

You can easily modify the `setup-dev-env.cmd` script to:

- **Add more tools**: Edit the winget install commands
- **Remove unwanted tools**: Comment out or delete sections
- **Change versions**: Modify package identifiers
- **Add configuration**: Include setup commands after installations

Example to add a tool:
```cmd
:: Your Custom Tool
echo Installing Your Tool...
winget install Publisher.ToolName --silent --accept-package-agreements-and-terms
```

## 🐛 Troubleshooting

### Winget Not Found
```cmd
# Install from Microsoft Store
# Or download from: https://aka.ms/getwinget
```

### Visual Studio Build Tools Fails
- Ensure you have sufficient disk space (~6GB)
- Try running with administrator privileges
- Manually download from [Visual Studio website](https://visualstudio.microsoft.com/downloads/#build-tools-for-visual-studio-2022)

### General Tips
- **Run as Administrator** if installations fail
- **Check Windows Update** for latest system updates
- **Restart** between script runs if needed
- **Check internet connection** - all tools are downloaded online

## 🔄 Maintenance

The script stays current by using Winget, which automatically fetches the latest versions. No script updates needed for version changes!

## 🤝 Contributing

Contributions are welcome! Feel free to:

1. **Fork** the repository
2. Create a **feature branch**
3. Submit a **pull request**
4. Open **issues** for bugs or suggestions

### Areas for Contribution
- 🌟 Additional development tools
- 🌐 Localization support
- 📊 Installation progress bars
- 🔧 Configuration options

## 📄 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Microsoft** for Winget and Windows development tools
- **Package maintainers** for the tools included in this script
- The **Windows developer community** for feedback and suggestions

---

<div align="center">

**⭐ Star this repository if it helped you!**

Made with ❤️ for Windows developers everywhere

</div>