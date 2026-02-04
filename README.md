# Eye Protection Light 🌙💡
![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Xubuntu](https://img.shields.io/badge/Xubuntu-blue?style=for-the-badge&logo=xfce&logoColor=white)
![MIT License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Active-brightgreen?style=for-the-badge)

A simple Bash script to protect your eyes by automatically adjusting your **screen brightness** and **color temperature** based on ambient light.

---

## Features
- Captures a quick photo of the environment using `fswebcam`.
- Calculates the average brightness of the scene.
- Smoothly adjusts screen brightness with `brightnessctl`.
- Changes screen color temperature to a "soft" or "warm" mode using `redshift`.
- Sends a desktop notification with the current brightness and mode.
- Cleans up temporary files automatically.

---

## Prerequisites
- Linux with Bash
- `fswebcam` for capturing images
- `imagemagick` (`convert`) for calculating brightness
- `brightnessctl` for brightness adjustment
- `redshift` for color temperature adjustment
- `libnotify` for notifications (`notify-send`)

```bash
sudo apt install fswebcam imagemagick brightnessctl redshift libnotify-bin
````

---

## Installation

1. Clone the repo:

```bash
git clone https://github.com/your-username/eye-protection-light.git
cd eye-protection-light
```

2. Make the script executable:

```bash
chmod +x eye_protection.sh
```

3. Run it:

```bash
./eye_protection.sh
```

---

## Customization

* Adjust the color temperature `TEMP_COULEUR` (in Kelvin):

  * `6500` = normal (blueish)
  * `4500` = soft
  * `3000` = warm/orange
* Set min/max brightness limits to protect your eyes.

---

## Contributions

Contributions are welcome!

* Improve brightness calculation
* Add automatic scheduling (cron)
* Support multi-monitor setups

---

## License

MIT License – free to use and modify.
