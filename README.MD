# Simuverse

![Minimum Rust Version](https://img.shields.io/badge/min%20rust-1.95-green.svg)
[![Build Status](https://github.com/jinleili/simuverse/workflows/CI/badge.svg)](https://github.com/jinleili/simuverse/actions)
[![MIT License](https://img.shields.io/badge/license-MIT-blue.svg)](https://github.com/jinleili/simuverse#license)

Simulate particle vector fields, fluid dynamics, procedural textures, and position-based dynamics based on [wgpu](https://github.com/gfx-rs/wgpu) + [egui](https://github.com/emilk/egui).

It is not only a complete example but also an extension of the [学习 wgpu](https://github.com/jinleili/learn-wgpu-zh).

**[Online Demo](https://jinleili.github.io/learn-wgpu-zh/simuverse)**

## Screenshot

|                                         |                                            |
| --------------------------------------- | ------------------------------------------ |
| ![Julia Set](screenshots/julia_set.png) | ![Spirl](screenshots/spirl.png)            |
| ![Wood](screenshots/wood.png)           | ![Marble](screenshots/marble.png)          |
| ![PBD Cloth](screenshots/cloth.png)     | ![LBM Fluid](screenshots/lbm.png)          |
| ![Load .obj](screenshots/obj.png)       | ![B-Spline animation](screenshots/bsp.png) |

## Running

**On native**:

```sh
cargo run
```

**On web browser**:
_Need Chrome 113+ or [Chrome Canary](https://jinleili.github.io/learn-wgpu-zh/#如何开启浏览器-webgpu-试验功能)_

```sh
cargo run-wasm
```

## Web release

The web build requires WebGPU. Install the `wasm32-unknown-unknown` Rust target,
`wasm-bindgen-cli` matching `Cargo.lock`, Binaryen (`wasm-opt`), and Brotli.
Run `./build-wasm.sh` to generate `wasm/simuverse.js`, the optimized
`wasm/simuverse_bg.wasm`, and its Brotli-compressed copy `simuverse_bg.wasm.br`.
The JavaScript loads `simuverse_bg.wasm` directly. Keep the generated
`assets/preprocessed-wgsl/` and `assets/cloth_500x500.png` available to the app.

## License

Licensed under the [MIT License](https://github.com/jinleili/simuverse/blob/main/LICENSE.MIT).
