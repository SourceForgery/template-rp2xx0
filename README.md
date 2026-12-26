# template-rp2xx0

TinyGo firmware template for RP2040 and RP2350. Set TARGET in the Makefile for your hardware (default: pico). Install Go 1.24.6 and TinyGo 0.39.0. Run `make check`, `make flash`, or `make build TARGET=pico2`. CI checks both example targets. Adapt the target matrix to your project. Push a v-prefixed SemVer tag to publish UF2 firmware and SHA-256 checksums. The firmware prints its version and seven-character Git revision over serial.
