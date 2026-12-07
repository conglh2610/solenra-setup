# Task index

| ID | Priority | Host | Script |
|---|---|---|---|
| SOL-001 | P0 | Tại nhà | [Khôi phục kết nối](1_ssh_tailscale/1_1_recover_connection.sh) |
| SOL-002 | P0 | Ubuntu | [Tailscale startup](1_ssh_tailscale/1_2_tailscale_startup.sh) |
| SOL-003 | P0 | Ubuntu | [OpenSSH startup](1_ssh_tailscale/1_3_openssh_startup.sh) |
| SOL-004 | P0 | Mac | [Kiểm tra SSH](1_ssh_tailscale/1_4_verify_ssh.sh) |
| SOL-005 | P0 | Tại nhà | [Firewall UFW](1_ssh_tailscale/1_5_firewall_ufw.sh) |
| SOL-006 | P0 | Mac | [Tạo Ed25519 key](1_ssh_tailscale/1_6_create_ed25519_key.sh) |
| SOL-007 | P0 | Mac | [Copy public key](1_ssh_tailscale/1_7_copy_public_key.sh) |
| SOL-008 | P0 | Mac | [SSH alias](1_ssh_tailscale/1_8_ssh_alias.sh) |
| SOL-009 | P0 | Mac | [Verify key authentication](1_ssh_tailscale/1_9_verify_key_auth.sh) |
| SOL-010 | P0 | Tại nhà | [Disable SSH password](1_ssh_tailscale/1_10_disable_ssh_password.sh) |
| SOL-011 | P1 | Mac | [VS Code Remote SSH](1_ssh_tailscale/1_11_vscode_remote_ssh.sh) |
| SOL-012 | P1 | Ubuntu GUI | [GNOME RDP](1_ssh_tailscale/1_12_gnome_rdp.sh) |
| SOL-013 | P0 | Ubuntu | [Disable suspend](1_ssh_tailscale/1_13_disable_suspend.sh) |
| SOL-014 | P0 | Tại nhà | [Chẩn đoán reboot lỗi](2_bios_boot/2_1_diagnose_boot.sh) |
| SOL-015 | P0 | Tại nhà | [BIOS boot Ubuntu](2_bios_boot/2_2_bios_boot_ubuntu.sh) |
| SOL-016 | P0 | Tại nhà | [GRUB timeout 20s](2_bios_boot/2_3_grub_timeout.sh) |
| SOL-017 | P1 | Tại nhà | [Restore after AC power loss](2_bios_boot/2_4_restore_ac_power.sh) |
| SOL-018 | P0 | Tại nhà | [Network autoconnect](2_bios_boot/2_5_network_autoconnect.sh) |
| SOL-019 | P0 | Tại nhà | [Kiểm thử reboot](2_bios_boot/2_6_test_reboot.sh) |
| SOL-020 | P0 | Tại nhà | [Kiểm thử cold boot](2_bios_boot/2_7_test_cold_boot.sh) |
| SOL-021 | P2 | Ubuntu GUI | [GNOME tools](3_gnome_macos/3_1_gnome_tools.sh) |
| SOL-022 | P2 | Ubuntu GUI | [WhiteSur GTK](3_gnome_macos/3_2_whitesur_gtk.sh) |
| SOL-023 | P2 | Ubuntu GUI | [WhiteSur icons](3_gnome_macos/3_3_whitesur_icons.sh) |
| SOL-024 | P2 | Ubuntu GUI | [WhiteSur cursors](3_gnome_macos/3_4_whitesur_cursors.sh) |
| SOL-025 | P2 | Ubuntu GUI | [Apply theme & window buttons](3_gnome_macos/3_5_apply_theme.sh) |
| SOL-026 | P2 | Ubuntu GUI | [GNOME extensions & dock](3_gnome_macos/3_6_gnome_extensions.sh) |
| SOL-027 | P2 | Ubuntu GUI | [Golden Gate wallpaper](3_gnome_macos/3_7_golden_gate_wallpaper.sh) |
| SOL-028 | P1 | Ubuntu | [CLI tools](4_hardware_monitoring/4_1_cli_monitoring.sh) |
| SOL-029 | P1 | Tại nhà | [Sensors & RAM](4_hardware_monitoring/4_2_sensors_ram.sh) |
| SOL-030 | P2 | Ubuntu GUI | [Mission Center](4_hardware_monitoring/4_3_mission_center.sh) |
| SOL-031 | P2 | Ubuntu GUI | [Astra Monitor](4_hardware_monitoring/4_4_astra_monitor.sh) |
| SOL-032 | P1 | Ubuntu | [Netdata](4_hardware_monitoring/4_5_netdata.sh) |
| SOL-033 | P2 | Ubuntu | [Tạo static website](5_ubuntu_handbook/5_1_create_website.sh) |
| SOL-034 | P2 | Ubuntu | [Test static website](5_ubuntu_handbook/5_2_test_website.sh) |
| SOL-035 | P2 | Ubuntu | [Deploy Nginx](5_ubuntu_handbook/5_3_deploy_nginx.sh) |
| SOL-036 | P2 | Ubuntu GUI | [GNOME launcher](5_ubuntu_handbook/5_4_gnome_launcher.sh) |
| SOL-037 | P1 | Ubuntu | [Essential packages](6_development_environment/6_1_essential_packages.sh) |
| SOL-038 | P1 | Ubuntu | [Workspace](6_development_environment/6_2_workspace.sh) |
| SOL-039 | P1 | Ubuntu | [Java 25 & Maven](6_development_environment/6_3_java_maven.sh) |
| SOL-040 | P1 | Ubuntu | [Python & uv](6_development_environment/6_4_python_uv.sh) |
| SOL-041 | P1 | Ubuntu | [Node LTS & pnpm](6_development_environment/6_5_node_pnpm.sh) |
| SOL-042 | P1 | Ubuntu | [Claude Code](6_development_environment/6_6_claude_code.sh) |
| SOL-043 | P1 | Ubuntu | [Codex CLI](6_development_environment/6_7_codex_cli.sh) |
| SOL-044 | P2 | Ubuntu GUI | [VS Code Desktop (optional)](6_development_environment/6_8_vscode_desktop.sh) |
| SOL-045 | P1 | Ubuntu | [Docker Engine & Compose](7_docker_environment/7_1_install_docker_engine.sh) |
| SOL-046 | P2 | Ubuntu | [PostgreSQL](7_docker_environment/7_2_postgresql.sh) |
| SOL-047 | P2 | Ubuntu | [Redis](7_docker_environment/7_3_redis.sh) |
| SOL-048 | P1 | Tại nhà | [NVIDIA driver](8_nvidia_cuda/8_1_nvidia_driver.sh) |
| SOL-049 | P1 | Ubuntu | [NVIDIA Container Toolkit](8_nvidia_cuda/8_2_nvidia_container_toolkit.sh) |
| SOL-050 | P1 | Ubuntu | [PyTorch CUDA](8_nvidia_cuda/8_3_pytorch_cuda.sh) |
| SOL-051 | P1 | Tại nhà | [Benchmark GPU & CPU](8_nvidia_cuda/8_4_benchmark.sh) |
| SOL-052 | P1 | Ubuntu | [Ollama](9_ai_environment/9_1_ollama.sh) |
| SOL-053 | P1 | Ubuntu | [Qwen planning](9_ai_environment/9_2_qwen.sh) |
| SOL-054 | P2 | Ubuntu | [Open WebUI](9_ai_environment/9_3_open_webui.sh) |
| SOL-055 | P1 | Ubuntu | [VieNeu-TTS](9_ai_environment/9_4_vieneu_tts.sh) |
| SOL-056 | P2 | Ubuntu | [ElevenLabs SDK](9_ai_environment/9_5_elevenlabs.sh) |
| SOL-057 | P1 | Ubuntu | [ComfyUI](9_ai_environment/9_6_comfyui.sh) |
| SOL-058 | P1 | Ubuntu | [Faster Whisper](9_ai_environment/9_7_faster_whisper.sh) |
| SOL-059 | P1 | Ubuntu | [Remotion](9_ai_environment/9_8_remotion.sh) |
| SOL-060 | P1 | Ubuntu | [Hugging Face CLI](9_ai_environment/9_9_huggingface.sh) |
| SOL-061 | P2 | Ubuntu | [JupyterLab](9_ai_environment/9_10_jupyterlab.sh) |
| SOL-062 | P2 | Ubuntu | [Portainer](10_server_management/10_1_portainer.sh) |
| SOL-063 | P2 | Ubuntu | [Cockpit](10_server_management/10_2_cockpit.sh) |
| SOL-064 | P2 | Ubuntu | [Uptime Kuma](10_server_management/10_3_uptime_kuma.sh) |
| SOL-065 | P1 | Ubuntu | [Backup & restore](10_server_management/10_4_backup_restore.sh) |
| SOL-066 | P2 | Tại nhà | [NanoKVM evaluation](10_server_management/10_5_nanokvm.sh) |
| SOL-067 | P1 | Mac | [SSH tunnels](10_server_management/10_6_ssh_tunnels.sh) |
| SOL-068 | P1 | Ubuntu | [End-to-end test](10_server_management/10_7_end_to_end.sh) |