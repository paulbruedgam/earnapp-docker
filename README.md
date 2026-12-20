# Earnapp for Docker
Multi-Arch Docker-Image for https://earnapp.com/.

You can donate by using my invite link https://earnapp.com/i/z23pjdm.

## Available Tags
- **latest** - Built and updated daily

## Platforms
- linux/amd64 (x64)
- linux/arm64
- linux/arm/v7 (Raspberry Pi)

linux/arm/v6 is not supported by EarnApp and is not built.

## CPU/GPU sharing
EarnApp enables CPU/GPU sharing by default for new users, which runs background AI tasks for Bright Data customers on your idle hardware. The option is only switched off in the EarnApp app under Passive Income → CPU/GPU Sharing; this image has no setting for it.

## Usage
### Using Docker
```bash
# create data dir
mkdir earnapp-data
# start container
docker run -d \
  --restart unless-stopped \
  -v $PWD/earnapp-data:/etc/earnapp \
  --name earnapp \
  ghcr.io/paulbruedgam/earnapp-docker/earnapp:latest
```

### Using docker-compose
Clone Repository
```bash
git clone https://github.com/paulbruedgam/earnapp-docker.git
# change to directory
cd earnapp-docker
# start container
docker-compose up -d
```

## Like my work?
Consider donating.
- Earnapp: https://earnapp.com/i/z23pjdm
- PayPal: [@pbruedgam](https://www.paypal.me/pbruedgam)
