# 2. Boot

Run individually after reading each script.

- [SOL-014 — Chẩn đoán reboot lỗi](2_1_diagnose_boot.sh) — Tại nhà; Ghi nhận màn hình BIOS/GRUB và nguyên nhân
- [SOL-015 — BIOS boot Ubuntu](2_2_bios_boot_ubuntu.sh) — Tại nhà; UEFI Boot Option #1 Ubuntu; #2 Windows
- [SOL-016 — GRUB timeout 20s](2_3_grub_timeout.sh) — Tại nhà; Ubuntu mặc định sau 20 giây; xem Config
- [SOL-017 — Restore after AC power loss](2_4_restore_ac_power.sh) — Tại nhà; Tự bật sau khi có điện; kiểm thử an toàn
- [SOL-018 — Network autoconnect](2_5_network_autoconnect.sh) — Tại nhà; Mạng online trước login; thay PROFILE_NAME
- [SOL-019 — Kiểm thử reboot](2_6_test_reboot.sh) — Tại nhà; SSH lại được trước khi login GUI; không bypass inhibitor
- [SOL-020 — Kiểm thử cold boot](2_7_test_cold_boot.sh) — Tại nhà; Bật lại trực tiếp; SSH thành công; không cắt điện máy đang chạy
