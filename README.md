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

Exceptions:
- `docker-entrypoint.d/00-register-client.sh` is based on the install script that Bright Data publishes for EarnApp (its header refers to https://brightdata.com/static/earnapp/install.sh). The license of that original could not be confirmed, so this file is not covered by the MIT license. Please treat it under Bright Data's terms.
- The EarnApp software that the image installs is provided by Bright Data and is not covered by this license. Its terms apply.

## Telemetry
The image sends data to Bright Data in two places. There is no setting to switch either off.

- **Registration** (`docker-entrypoint.d/00-register-client.sh`): on the first start, before the device is registered, the script sends status messages to `perr.luminati.io`. Each message contains a random ID generated per run, a timestamp, the OS name and version string (`uname`), the CPU architecture, and a step name such as `arch_arm64`. The script runs only until the device is registered (`/etc/earnapp/uuid` exists).
- **Public IP lookup** (`docker-entrypoint.sh`): on every start, the entrypoint requests your public IP from `ipinfo.io` and prints it in the log. This script does not send it to Bright Data.

EarnApp itself communicates with Bright Data as part of its normal operation. That is outside this repository.
