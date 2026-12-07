# 1. Remote

Run individually after reading each script.

- [SOL-001 — Khôi phục kết nối](1_1_recover_connection.sh) — Tại nhà; SSH từ Mac hoạt động
- [SOL-002 — Tailscale startup](1_2_tailscale_startup.sh) — Ubuntu; Service enabled và online
- [SOL-003 — OpenSSH startup](1_3_openssh_startup.sh) — Ubuntu; Port 22 listening
- [SOL-004 — Kiểm tra SSH](1_4_verify_ssh.sh) — Mac; Đăng nhập thành công
- [SOL-005 — Firewall UFW](1_5_firewall_ufw.sh) — Tại nhà; SSH vẫn hoạt động; kiểm tra Tailnet ACL
- [SOL-006 — Tạo Ed25519 key](1_6_create_ed25519_key.sh) — Mac; Key riêng có passphrase; không ghi đè key cũ
- [SOL-007 — Copy public key](1_7_copy_public_key.sh) — Mac; Public key vào authorized_keys
- [SOL-008 — SSH alias](1_8_ssh_alias.sh) — Mac; ssh solenra hoạt động; xem Config
- [SOL-009 — Verify key authentication](1_9_verify_key_auth.sh) — Mac; Không yêu cầu mật khẩu Ubuntu
- [SOL-010 — Disable SSH password](1_10_disable_ssh_password.sh) — Tại nhà; Giữ phiên cũ; test phiên mới; xem Config
- [SOL-011 — VS Code Remote SSH](1_11_vscode_remote_ssh.sh) — Mac; Mở workspace remote
- [SOL-012 — GNOME RDP](1_12_gnome_rdp.sh) — Ubuntu GUI; System > Remote Desktop; xác nhận port và ACL
- [SOL-013 — Disable suspend](1_13_disable_suspend.sh) — Ubuntu; systemctl is-enabled suspend.target trả masked
