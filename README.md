# n8n Installation Script

This repository provides a simple script to install and run **[n8n](https://n8n.io/)** using Docker.
The script sets up n8n in detached mode with common environment variables preconfigured.

---

## 📦 Requirements

* Docker installed on your system
* Git (to clone this repository)

---

## ⚙️ Installation

Clone this repository:

```bash
git clone https://github.com/inkotany/n8n-install.git
cd n8n-install
```

Make the script executable:

```bash
chmod +x install_n8n.sh
```

Run the script:

```bash
./install_n8n.sh
```

---

## 🚀 What the Script Does

* Pulls the **latest stable n8n image** from Docker Hub
* Runs n8n in **detached mode** (`-d`)
* Maps port `5678` on your machine to n8n’s default port
* Configures environment variables:

  * `N8N_BASIC_AUTH_USER`
  * `N8N_BASIC_AUTH_PASSWORD`
  * `N8N_HOST`
  * `N8N_PORT`
  * `GENERIC_TIMEZONE`
* Creates a persistent Docker volume `n8n_data` for workflows and credentials

---

## 🔧 Configuration

Edit the environment variables inside the script before running it:

```bash
export N8N_BASIC_AUTH_USER="admin"
export N8N_BASIC_AUTH_PASSWORD="strongpassword"
export N8N_HOST="localhost"
export N8N_PORT=5678
export GENERIC_TIMEZONE="Africa/Kigali"
```

---

## 🌐 Access n8n

After installation, open your browser and visit:
👉 [http://localhost:5678](http://localhost:5678)

Login using your configured credentials.

---

## 📤 Updating n8n

To update to the latest stable version:

```bash
docker pull n8nio/n8n:stable
docker stop n8n
docker rm n8n
./install_n8n.sh
```
