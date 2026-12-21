# Earnapp for Docker
Multi-Arch Docker-Image for https://earnapp.com/.

You can donate by using my invite link https://earnapp.com/i/z23pjdm.

## Available Tags
- **latest** - Built from `main`, and rebuilt weekly (Mondays, 06:00 UTC) to pick up base-image and package updates
- **Version tags** (e.g. `v1.2.3`) - Built from Git tags

Each image is built for all supported platforms, scanned with Trivy (HIGH and CRITICAL findings fail the build), and signed with Cosign (keyless, via GitHub OIDC).

## Platforms
- linux/amd64 (x64)
- linux/arm64
- linux/arm/v7 (Raspberry Pi)

linux/arm/v6 is not supported by EarnApp and is not built.

## Health check
The image checks every minute whether `earnapp run` is running. Docker marks the container as unhealthy if it is not. The first 120 seconds after start are not checked, to allow for registration.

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

## License
The scripts, Dockerfile, workflows and documentation in this repository are licensed under the MIT License (see [LICENSE](LICENSE)).

The EarnApp software that the image installs is provided by Bright Data and is not covered by this license. Its terms apply.
