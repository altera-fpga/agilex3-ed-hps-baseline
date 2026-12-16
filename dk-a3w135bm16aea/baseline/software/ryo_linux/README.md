# Roll-your-own Linux

Reference example for building minimal software required for Altera Agilex 3 HPS platforms
(DK-A3W135BM16AEA).

The script guides you through building Arm Trusted Firmware (ATF), U-Boot, the Linux kernel,
and a minimal root filesystem using default configurations. It also downloads the toolchains
needed for the build.

This flow prioritizes simplicity and demonstration over optimization. The resulting SD card
boot image showcases the initial HPS boot flow only. It does **not** configure FPGA core
fabric in U-Boot or Linux.

ATF / U-Boot / Linux branches match `software/yocto_linux/kas/bsp.yml`. Platform names match
`software/yocto_linux/kas/machine.yml` (`agilex3`, `socfpga_agilex3_*`).

## Build

From this directory:

```bash
./ryo_linux_sd.sh
```

Or from the design root:

```bash
make software-ryo_linux_sd-build-sw
make software-ryo_linux_sd-install-sw
```

See [ryo_linux_sd.sh](ryo_linux_sd.sh) for host requirements, output layout, and script options.

To remove build artifacts:

```bash
./clean_build.sh
```
