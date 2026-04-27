# Bounty Toolkit

<div align="center">

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform](https://img.shields.io/badge/platform-Linux-green.svg)
![Shell](https://img.shields.io/badge/shell-bash-yellow.svg)

**Instalación y configuración automatizada de herramientas de bug bounty para Kali Linux**

[English](./README.md) | [Español](#español)

</div>

---

## Español

### 📋 Descripción General

**Bounty Toolkit** es un instalador automatizado para herramientas de bug bounty y reconocimiento, similar a PimpMyKali pero enfocado específicamente en flujos de trabajo de bug bounty hunting. Simplifica la configuración de herramientas esenciales utilizadas en investigación de seguridad y descubrimiento de vulnerabilidades.

### ✨ Características

- 🚀 **Instalación con un solo comando** de más de 40 herramientas de bug bounty
- 📦 **Descarga automatizada de wordlists** (SecLists, Assetnote, OneListForAll, etc.)
- 🔧 **Configuración inteligente** de API keys y ajustes de herramientas
- 🔄 **Actualizaciones fáciles** para todas las herramientas instaladas
- 🎯 **Desinstalación limpia** cuando sea necesario
- 🛡️ **Instalación segura** en directorios de usuario (sin contaminar el sistema)

### 🛠️ Herramientas Instaladas

#### Enumeración de Subdominios
- subfinder, assetfinder, amass, chaos-client, dnsx, findomain

#### Sondeo HTTP
- httpx, httprobe

#### Descubrimiento de URLs
- waybackurls, gau, katana, hakrawler, gospider

#### Escaneo de Vulnerabilidades
- nuclei (con templates auto-actualizados), dalfox, sqlmap, xsstrike, crlfuzz

#### Análisis de JavaScript
- subjs, linkfinder, secretfinder, truffleHog, jsluice

#### Fuzzing y Descubrimiento
- ffuf, gobuster, dirsearch, feroxbuster

#### Capturas de Pantalla y Visualización
- gowitness, aquatone, eyewitness

#### Subdomain Takeover
- subjack

#### Utilidades
- anew, qsreplace, unfurl, gf (con patrones), meg, html-tool, urldedupe

### 📥 Instalación

```bash
# Clonar el repositorio
git clone https://github.com/id0nthack/bounty-toolkit.git
cd bounty-toolkit

# Hacer los scripts ejecutables
chmod +x install.sh update.sh uninstall.sh

# Ejecutar el instalador
./install.sh
```

#### Opciones de Instalación

```bash
# Instalar todo (por defecto)
./install.sh

# Instalar solo herramientas (sin wordlists)
./install.sh --tools

# Instalar solo wordlists
./install.sh --wordlists-only
```

### 🔧 Configuración

#### Configuración de API Keys

Después de la instalación, configura tus API keys:

```bash
# Editar el archivo de API keys
nano ~/.config/bounty-toolkit/api-keys.env

# Editar configuración de subfinder
nano ~/.config/subfinder/provider-config.yaml

# Cargar tus API keys
source ~/.config/bounty-toolkit/api-keys.env
```

#### Proveedores de API Soportados

- SecurityTrails
- VirusTotal
- Censys
- Shodan
- GitHub
- Chaos (ProjectDiscovery)
- FOFA

### 📚 Wordlists

Las wordlists se instalan en `~/wordlists/` con enlaces simbólicos convenientes:

- `subdomains-5k.txt` - Top 5,000 subdominios
- `subdomains-20k.txt` - Top 20,000 subdominios
- `subdomains-110k.txt` - Top 110,000 subdominios
- `common-dirs.txt` - Directorios comunes
- `raft-dirs.txt` - Directorios RAFT
- `params.txt` - Nombres de parámetros

### 🔄 Actualizar Herramientas

```bash
# Actualizar todas las herramientas a las últimas versiones
./update.sh
```

Esto actualizará:
- Todas las herramientas basadas en Go
- Todas las herramientas Python
- Herramientas Rust (feroxbuster, rustscan, findomain)
- Templates de Nuclei
- Repositorios de wordlists

### 🗑️ Desinstalación

```bash
# Remover todas las herramientas y configuraciones instaladas
./uninstall.sh
```

El desinstalador:
- Eliminará todas las herramientas instaladas
- Limpiará las configuraciones
- Opcionalmente eliminará las wordlists
- Preservará los runtimes de lenguajes (Go, Rust, Python)

### 📂 Estructura de Directorios

```
bounty-toolkit/
├── install.sh              # Instalador principal
├── update.sh               # Script de actualización
├── uninstall.sh           # Script de desinstalación
├── config/
│   ├── tools.conf         # Definiciones de herramientas
│   └── api-keys.env.template
├── lib/
│   ├── colors.sh          # Formato de salida
│   ├── install-go.sh      # Instalador de herramientas Go
│   ├── install-python.sh  # Instalador de herramientas Python
│   ├── install-rust.sh    # Instalador de herramientas Rust
│   └── wordlists.sh       # Descargador de wordlists
└── README.md
```

### 🔍 Ubicaciones de Herramientas

- **Binarios**: `~/.local/bin/` (se añade automáticamente al PATH)
- **Datos de herramientas**: `~/.local/share/bounty-toolkit/`
- **Configuraciones**: `~/.config/bounty-toolkit/`
- **Wordlists**: `~/wordlists/`

### 🐛 Solución de Problemas

#### Herramientas no encontradas después de la instalación

```bash
# Reinicia tu shell o recarga la configuración
source ~/.bashrc

# O añade manualmente al PATH
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"
```

#### Problemas de permisos

Asegúrate de NO ejecutar como root:
```bash
# Ejecutar como usuario normal
./install.sh

# El script pedirá sudo cuando sea necesario
```

### 🤝 Contribuir

¡Las contribuciones son bienvenidas! Siéntete libre de:

- Reportar bugs
- Sugerir nuevas herramientas para incluir
- Mejorar la documentación
- Enviar pull requests

### 📝 Licencia

Este proyecto está licenciado bajo la Licencia MIT - consulta el archivo [LICENSE](LICENSE) para más detalles.

### ⚠️ Descargo de Responsabilidad

Este toolkit está destinado únicamente para pruebas de seguridad autorizadas y programas de bug bounty. Siempre asegúrate de tener la autorización adecuada antes de probar cualquier sistema. Los autores no asumen responsabilidad por el mal uso de estas herramientas.

### 🙏 Agradecimientos

- Todos los increíbles desarrolladores de herramientas en la comunidad de bug bounty
- [ProjectDiscovery](https://github.com/projectdiscovery) por sus excelentes herramientas
- [TomNomNom](https://github.com/tomnomnom) por las utilidades esenciales
- El proyecto [SecLists](https://github.com/danielmiessler/SecLists)

---

**¡Feliz Caza! 🎯**
