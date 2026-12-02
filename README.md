# Samsung Galaxy M12 / M12s (SM-M127F / SM-M127G) - m12s

Optional Project Infinity X (Android 17, branch `17`) device tree for the Samsung Galaxy M12 / M12s (Exynos 850), inheriting the shared Exynos 850 base from `device/samsung/a12s` and `device/samsung/a12s-common`.

## Hardware Differences vs `a12s`

- Display: 720x1600, 90 Hz PLS LCD (`ili9882n`, `nt36675`, `ili7806s`)
- Audio SmartPA: Awinic `aw8896`
- Grip sensor: Abov `a96t3x6`
- Kernel config: `exynos850-m12nsxx_defconfig` (`dtbo`: `m12_eur_open_w00_r00/r01.dtbo`)
- Partitions: `super` 6018826240 B, `boot` 55574528 B

## Build

```bash
source build/envsetup.sh
lunch infinity_m12s-userdebug
m bacon
```
