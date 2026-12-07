# Solenra Server Setup

Ubuntu 26.04 / MacBook / Tailscale. Repository offline, không tự thực thi.

1. Mở `Solenra_Setup_Tracker.xlsx` để cập nhật trạng thái (bản gốc giữ nguyên).
2. Tra ID tương ứng trong [TASK_INDEX.md](TASK_INDEX.md).
3. Đọc script rồi chạy riêng từng file, ví dụ `bash 7_docker_environment/7_1_install_docker_engine.sh`.
4. Chạy đúng máy theo header. Các bước tại nhà có xác nhận LOCAL; xác nhận này không kiểm chứng vị trí thực tế.
5. Không chạy hàng loạt. Không reboot từ xa cho đến khi kiểm thử tại nhà. Không bypass inhibitor.

Các script sử dụng thông tin tracker và hướng dẫn trước đó; phiên bản package, model, driver phải kiểm tra thực tế. Script cài đặt không đảm bảo idempotent. Không chạy bằng sudo toàn bộ script. Một số bước BIOS/GUI là hướng dẫn tương tác, không thể tự động hóa an toàn. Excel giữ nguyên nên một số lệnh cũ có thể khác script đã bổ sung guard; ưu tiên script và README.

## Khởi tạo Git (tuỳ chọn)
```bash
git init
git add .
git commit -m "Initial Solenra setup handbook"
```
Không commit secrets; repo chứa IP nội bộ và username, nên giữ private.

## Handbook
Mở `website/index.html` trực tiếp hoặc dùng scripts nhóm 5 để deploy. Hình SVG trong `references/` là sơ đồ minh họa tự tạo, không phải ảnh chụp sản phẩm. Links chính thức ở `references/README.md`.
# solenra-setup
