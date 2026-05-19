# Docker Dockerfile Practice

Workspace ini menerapkan contoh-contoh dari materi `Docker Dockerfile.pptx.pdf`.
Setiap folder berisi satu topik Dockerfile agar bisa dibuild dan diuji sendiri-sendiri.

## Struktur

| Folder | Isi |
| --- | --- |
| `from` | Contoh `FROM` |
| `run` | Contoh `RUN` saat build |
| `command` | Contoh `CMD` saat container berjalan |
| `label` | Metadata image dengan `LABEL` |
| `add` | Menyalin file dengan `ADD` |
| `copy` | Menyalin file dengan `COPY` |
| `ignore` | Filter build context dengan `.dockerignore` |
| `expose` | Aplikasi Go web dan `EXPOSE` |
| `env` | `ENV`, pemakaian variable, dan override saat runtime |
| `volume` | `VOLUME` untuk data aplikasi |
| `workdir` | `WORKDIR` sebagai direktori kerja image |
| `user` | Menjalankan container dengan user non-root |
| `argument` | Contoh batasan `ARG` di runtime |
| `argument-env` | Kombinasi `ARG` dan `ENV` agar nilai build bisa dipakai runtime |
| `healthcheck` | `HEALTHCHECK` untuk status container |
| `entrypoint` | Kombinasi `ENTRYPOINT` dan `CMD` |
| `multi-stage` | Multi-stage build untuk image akhir yang lebih kecil |
| `registry` | Dokumentasi push image ke Docker Hub dan DigitalOcean Container Registry |
| `scripts` | Script PowerShell untuk build, run, cek ukuran image, dan push registry |
| `.docker-digital-ocean` | Lokasi credential DigitalOcean Container Registry terpisah |

Pemetaan seluruh halaman materi PDF ke implementasi proyek tersedia di `MATERI_IMPLEMENTASI.md`.

## Build Dasar

Gunakan perintah berikut dari root workspace.

```powershell
docker build -t pzn/from:1.0.0 from
docker build --progress=plain --no-cache -t pzn/run:1.0.0 run
docker build -t pzn/command:1.0.0 command
docker build -t pzn/label:1.0.0 label
docker build -t pzn/add:1.0.0 add
docker build -t pzn/copy:1.0.0 copy
docker build -t pzn/ignore:1.0.0 ignore
```

Atau build seluruh contoh sekaligus:

```powershell
.\scripts\build-all.ps1
```

Jalankan contoh non-web:

```powershell
docker run --rm pzn/command:1.0.0
docker run --rm pzn/add:1.0.0
docker run --rm pzn/copy:1.0.0
docker run --rm pzn/ignore:1.0.0
docker image inspect pzn/label:1.0.0
```

Atau jalankan kumpulan contoh non-web:

```powershell
.\scripts\run-examples.ps1
```

## Contoh Web Go

```powershell
docker build -t pzn/expose:1.0.0 expose
docker run --rm -p 8080:8080 pzn/expose:1.0.0
```

```powershell
docker build -t pzn/env:1.0.0 env
docker run --rm -p 8080:8080 pzn/env:1.0.0
docker run --rm -p 9090:9090 --env APP_PORT=9090 pzn/env:1.0.0
```

```powershell
docker build -t pzn/volume:1.0.0 volume
docker volume create pzn-logs
docker run --rm -p 8080:8080 -v pzn-logs:/logs pzn/volume:1.0.0
```

```powershell
docker build -t pzn/workdir:1.0.0 workdir
docker run --rm -p 8080:8080 pzn/workdir:1.0.0

docker build -t pzn/user:1.0.0 user
docker run --rm -p 8080:8080 pzn/user:1.0.0
```

## ARG dan ENV

Folder `argument` sengaja menunjukkan masalah dari materi: `ARG` hanya tersedia saat build,
sehingga nilai `${app}` pada `CMD` tidak tersedia saat container berjalan.

```powershell
docker build -t pzn/argument:1.0.0 --build-arg app=server argument
docker run --rm -p 8080:8080 pzn/argument:1.0.0
```

Folder `argument-env` adalah versi perbaikannya.

```powershell
docker build -t pzn/argument-env:1.0.0 --build-arg app=server argument-env
docker run --rm -p 8080:8080 pzn/argument-env:1.0.0
```

## Healthcheck, Entrypoint, dan Multi Stage

```powershell
docker build -t pzn/healthcheck:1.0.0 healthcheck
docker run -d --name pzn-health -p 8080:8080 pzn/healthcheck:1.0.0
docker container inspect pzn-health
docker rm -f pzn-health
```

```powershell
docker build -t pzn/entrypoint:1.0.0 entrypoint
docker run --rm -p 8080:8080 pzn/entrypoint:1.0.0
```

```powershell
docker build -t pzn/multi-stage:1.0.0 multi-stage
docker run --rm -p 8080:8080 pzn/multi-stage:1.0.0
docker image ls pzn/expose
docker image ls pzn/multi-stage
```

Perbandingan ukuran image juga bisa ditampilkan dengan:

```powershell
.\scripts\image-size.ps1
```

## Push ke Registry

Docker Hub:

```powershell
docker login
docker image tag pzn/multi-stage:1.0.0 <dockerhub-username>/multi-stage:1.0.0
docker image push <dockerhub-username>/multi-stage:1.0.0
```

Atau gunakan script:

```powershell
.\scripts\docker-hub-push.ps1 -Username <dockerhub-username> -Login
```

DigitalOcean Container Registry dengan config terpisah:

```powershell
New-Item -ItemType Directory -Force .docker-digital-ocean
# Simpan credential hasil download sebagai .docker-digital-ocean/config.json
docker image tag pzn/multi-stage:1.0.0 registry.digitalocean.com/<registry-name>/multi-stage:1.0.0
docker --config .docker-digital-ocean push registry.digitalocean.com/<registry-name>/multi-stage:1.0.0
```

Atau gunakan script:

```powershell
.\scripts\digital-ocean-push.ps1 -RegistryName <registry-name>
```

Detail bagian registry tersedia di `registry/README.md`.
