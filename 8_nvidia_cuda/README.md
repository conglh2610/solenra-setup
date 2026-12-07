# 8. GPU

Run individually after reading each script.

- [SOL-048 — NVIDIA driver](8_1_nvidia_driver.sh) — Tại nhà; GPU đã lắp; reboot tại nhà; nvidia-smi
- [SOL-049 — NVIDIA Container Toolkit](8_2_nvidia_container_toolkit.sh) — Ubuntu; Thêm repo NVIDIA theo tài liệu chính thức trước
- [SOL-050 — PyTorch CUDA](8_3_pytorch_cuda.sh) — Ubuntu; Chọn wheel phù hợp driver; torch.cuda.is_available()
- [SOL-051 — Benchmark GPU & CPU](8_4_benchmark.sh) — Tại nhà; Theo dõi nhiệt độ; dừng nếu bất thường
