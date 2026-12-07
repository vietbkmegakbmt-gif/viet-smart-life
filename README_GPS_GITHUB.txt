VIET SMART LIFE v5.20 - KẾT NỐI LỘ TRÌNH GPS

1) Tải toàn bộ nội dung thư mục VIET_SMART_LIFE lên thư mục gốc (root) của GitHub repository. Giữ nguyên thư mục assets.
2) Trong Supabase Dashboard của project đã cung cấp, mở SQL Editor > New query, dán toàn bộ nội dung supabase_setup.sql và bấm Run.
3) GitHub: Settings > Pages > Deploy from a branch > main > /(root) > Save. Đợi GitHub cấp URL Pages.
4) Mở URL Pages, vào mục LỘ TRÌNH GPS, bấm Tạo mã QR ghép nối. Dùng điện thoại quét QR, bấm Bắt đầu theo dõi và cho phép vị trí.
5) Trên máy tính, bấm Tải lộ trình mới nhất để xem bản đồ và danh sách điểm.

BẢO MẬT: supabase-config.js chứa URL và publishable key (khóa công khai dành cho trình duyệt), KHÔNG phải service_role key. Tuyệt đối không đưa service_role key vào GitHub. SQL chỉ cho phép gọi các RPC; bảng dữ liệu không mở quyền đọc/ghi trực tiếp. Mã chủ phiên và mã điện thoại được tạo ngẫu nhiên; chỉ chia sẻ QR với điện thoại của bạn.

LƯU Ý: Trước khi dùng thật, hãy kiểm tra kết quả SQL chạy thành công. Trình duyệt cần HTTPS và được cấp quyền vị trí. Web page không đảm bảo GPS chạy liên tục khi khóa màn hình/đóng trình duyệt; hãy giữ trang điện thoại mở trong lúc theo dõi. Dữ liệu vị trí nhạy cảm; chỉ theo dõi thiết bị của chính bạn và kết thúc phiên khi xong.

Ứng dụng máy tính vẫn chạy bằng START_VIET_SMART_LIFE.bat như trước. Trang GPS được host trên GitHub Pages để điện thoại truy cập từ bất kỳ mạng Internet nào.
