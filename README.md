# On-chip Debugging with OpenOCD

```sh
openocd \
  -c 'adapter driver bcm2835gpio' \
  -c 'bcm2835gpio peripheral_base 0x3F000000' \
  -c 'adapter gpio swdio 8' \
  -c 'adapter gpio swclk 11' \
  -c 'transport select swd' \
  -f target/atsame5x.cfg \
  -c 'adapter speed 500' \
  -c "bindto 0.0.0.0"
```
