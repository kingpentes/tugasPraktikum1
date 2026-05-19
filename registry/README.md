# Docker Registry Practice

Bagian ini mengimplementasikan halaman 120-131 dari materi Docker Dockerfile, yaitu push image ke Docker Hub dan DigitalOcean Container Registry.

## Docker Hub

Docker Hub menggunakan proses login ke akun Docker. Gunakan access token sebagai password ketika login.

```powershell
docker login -u <dockerhub-username>
docker image tag pzn/multi-stage:1.0.0 <dockerhub-username>/multi-stage:1.0.0
docker image push <dockerhub-username>/multi-stage:1.0.0
```

Script praktikum:

```powershell
.\scripts\docker-hub-push.ps1 -Username <dockerhub-username> -Login
```

## DigitalOcean Container Registry

DigitalOcean dapat memakai Docker config terpisah. Unduh credential dari halaman Container Registry DigitalOcean, ubah namanya menjadi `config.json`, lalu simpan ke folder `.docker-digital-ocean`.

```powershell
New-Item -ItemType Directory -Force .docker-digital-ocean
# Simpan credential sebagai .docker-digital-ocean/config.json
docker image tag pzn/multi-stage:1.0.0 registry.digitalocean.com/<registry-name>/multi-stage:1.0.0
docker --config .docker-digital-ocean push registry.digitalocean.com/<registry-name>/multi-stage:1.0.0
```

Script praktikum:

```powershell
.\scripts\digital-ocean-push.ps1 -RegistryName <registry-name>
```

## Catatan Keamanan

Jangan menyimpan token Docker Hub atau file `config.json` DigitalOcean di repository publik. File credential DigitalOcean sudah dikecualikan melalui `.gitignore`.
