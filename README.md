# ArkNAS plugins

The packages behind the page **Plugins** of [ArkNAS](https://github.com/pingpongshow/ArkNAS). From version 1.3.0 on, a server gets them from here: on that page, choose **Install** or **Update**.

| Plugin | What it's for | Fits |
|---|---|---|
| Nvidia driver | Containers can use graphics cards from Nvidia | One kernel, so there is one for each version of ArkNAS with a new kernel |
| Tailscale | Reach the server from away without opening a port | Every version |
| Intel graphics | Shows which videos the graphics unit can convert, its load, and sets its clock | Every version |
| AMD graphics | The same for AMD, and a limit for its power | Every version |

The files are in the release [Packages](https://github.com/pingpongshow/arknas-plugins/releases/tag/packages).

## How a server uses them

- It looks once a day for newer versions of the plugins that are installed, and tells you. It loads them by itself only if you choose that on the plugin's page.
- After an update of ArkNAS with a new kernel, it fetches the matching Nvidia driver by itself.
- Every package is signed. A server refuses a package that isn't, or that was changed.
- Nothing about your server is sent here. GitHub sees its address on the internet, as with every download.

Without internet, load the `.pkg` file on another computer, and choose **From a file …** on the plugin's page. The Nvidia driver has the kernel in its name. Your server shows its own under Tools, Hardware.

## Plugins in containers

Plugins that run in a container of their own are in [arknas-apps](https://github.com/pingpongshow/arknas-apps).

## Licences

What is written for this project is under the [MIT licence](LICENSE). The packages hold the work of others, under their own licences. Each package has their texts in its folder `licences`:

- **Nvidia driver:** belongs to Nvidia. Its files are unchanged, and come under [Nvidia's licence](licences/nvidia.txt). By installing it, you agree to that. The kernel modules are built from [Nvidia's open source code](https://github.com/NVIDIA/open-gpu-kernel-modules). ArkNAS isn't connected with Nvidia.
- **Tailscale:** BSD 3-Clause, built from [its source code](https://github.com/tailscale/tailscale). ArkNAS isn't connected with Tailscale Inc.
- **Intel and AMD graphics:** programs from Debian. `licences/sources.txt` in the package names each source package and its version. The sources are at [snapshot.debian.org](https://snapshot.debian.org).

How they are built is in [ArkNAS, folder `os`](https://github.com/pingpongshow/ArkNAS/tree/main/os).
