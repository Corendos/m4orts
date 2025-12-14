# DMA for screen

* The SPI subsystem can generate a DMA request when the transmit buffer is empty
* The DMA engine can trigger a burst transfer when receiving a request
* I think it's possible to configure it such as:
  * a block contains all the bytes we want to transfer
  * a burst transfer contains one beat
  * we trigger a burst transfer on each request from the SPI subsystem
