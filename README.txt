VIET SMART LIFE - LUU DU LIEU CUNG THU MUC APP

CACH MO APP:
1. Giai nen toan bo thu muc VIET_SMART_LIFE vao noi ban muon (vi du D:\VIET SMART LIFE).
2. May tinh can co Python 3.
3. Mo START_VIET_SMART_LIFE.bat de chay app. Khong mo truc tiep index.html nua.
4. Trinh duyet se mo dia chi localhost. De cua so server chay nen trong luc su dung app.

TU DONG SAO LUU:
- App tu dong tao/cap nhat VIET_SMART_LIFE_DATA_BACKUP.json ngay canh index.html.
- Tu dong luu khi LocalStorage thay doi va quet bo sung moi 60 giay de bat cac thay doi IndexedDB (kho anh, tai lieu...).
- Nut Luu ngay de sao luu tuc thi; nut Khoi phuc de nap lai tu file JSON cung thu muc.
- Khong can chon thu muc, khong can email.

LUU Y:
- Python 3 can duoc cai tren Windows. Server chi lang nghe tren may tinh nay (127.0.0.1), khong mo cong ra Internet.
- Khi muon dung app, hay mo bang file BAT. Neu tat server/cua so may chu, app khong the ghi file sao luu.
- Du lieu van duoc giu trong bo nho trinh duyet va duoc sao luu them thanh file JSON cung thu muc app.
- File sao luu co the chua du lieu ca nhan. Khong chia se file nay cong khai.

KHOA LICH LAM VIEC (v5.9):
- Trong muc LICH LAM VIEC, bam "Khoa chinh sua" de khoa cac o tich Ca 1/Ca 2/Ca 3 va nut Bo tich ngay nay.
- Khi lich dang khoa, van xem lich, chuyen thang va xuat CSV duoc; khong the sua diem danh.
- Bam "Mo khoa chinh sua" khi can thay doi. Trang thai khoa duoc luu tren trinh duyet nay va giu lai sau khi mo lai app.
- Day la khoa thao tac tranh sua nham, khong phai khoa bao mat bang mat khau.


LOC FILE TRUNG (v5.10):
- Mo muc LOC FILE TRUNG, chon thu muc muon kiem tra va bam Quet file trung.
- App so sanh noi dung bang SHA-256, nen phat hien file trung du ten/duoi file; ap dung cho anh, video, Excel, PDF, Word va cac loai file khac.
- Mac dinh danh dau cac ban trung tu ban thu hai tro di, giu ban dau. Co the bo/chon lai tung file truoc khi xoa.
- Xoa chi thuc hien sau khi xac nhan; file bi xoa khoi thu muc that va khong the hoan tac.
- Can Edge/Chrome moi va mo app bang START_VIET_SMART_LIFE.bat de su dung chuc nang chon va xoa file trong thu muc.
- Viec quet va tinh ma bam dien ra tren may, khong tai file len Internet.


PHIEN BAN 5.12 - TO MAU DO NGAY TUONG LAI DA XEP CA
- Them muc GIAI TRI voi cau do vui, meo va kien thuc.
- Moi cau tra loi dung duoc cong 1 diem ban linh; moi cau chi tinh diem mot lan trong thang.
- Du 30 diem trong thang mo khoa 1 la co tren muc TONG QUAN.
- Diem va danh sach cau da tinh diem duoc luu tren trinh duyet/thiet bi hien tai; sang thang moi tu bat dau lai.


CAP NHAT v5.12 - LICH LAM VIEC
- Co the chon ngay trong tuong lai va danh dau ca lam truoc.
- Ngay tuong lai da co ca lam se hien mau do de phan biet.
- Den ngay do hoac qua ngay, mau do tu dong mat va lich tro ve mau binh thuong.
- Giu nguyen khoa lich, thong ke cong va xuat CSV.


PHIEN BAN 5.13: Them quan ly AN/HIEN cho tung muc trong Kho tien ich. Trang thai duoc luu tren trinh duyet; Kho tien ich luon hien de co the bat lai cac muc da an.

v5.14 - NHẠC YÊU THÍCH
- Thêm mục NHẠC trong menu và Kho tiện ích.
- Chọn nhiều tệp âm thanh từ máy tính để thêm vào thư viện cá nhân.
- Phát/dừng/tua âm thanh bằng trình phát tích hợp; có thể xóa bài khỏi thư viện.
- Tệp nhạc được lưu trong IndexedDB của trình duyệt trên thiết bị hiện tại; không tải lên Internet.
- Khi mở lại ứng dụng, danh sách nhạc vẫn còn trên cùng trình duyệt/thiết bị. Dữ liệu nhạc không tự đồng bộ sang máy khác.


v5.15 - NHẠC YÊU THÍCH BẰNG LINK YOUTUBE
- Dán link YouTube (youtube.com/watch, youtu.be, Shorts, Live) để lưu vào danh sách yêu thích.
- Chọn video trong danh sách để phát trực tiếp trong ứng dụng; có nút mở trên YouTube.
- Danh sách link lưu trong trình duyệt trên thiết bị; cần Internet và video phải cho phép phát nhúng.


v5.16 - KHO TAI KHOAN QUAN TRONG
- Kich hoat muc TAI KHOAN QUAN TRONG, luu thong tin tai khoan trong kho ma hoa AES-256-GCM tren thiet bi.
- Them xuat tep TXT chua goi du lieu ma hoa va chia se qua ung dung email; nguoi nhan can mat khau chu de giai ma.
- Neu trinh duyet khong ho tro chia se tep, ung dung tai tep TXT va mo email de nguoi dung dinh kem thu cong. Khong co tinh nang tu dong gui email nen; can cau hinh Gmail OAuth va may chu rieng de lam viec do.
- Khong gui mat khau chu qua email; khong gui tep du lieu chua ma hoa.

GIA VANG TRUC TUYEN VA THOI TIET (v5.17):
- Them muc GIA VANG TRUC TUYEN: gia vang the gioi XAU/USD (USD/ounce troy) va vang mieng SJC TP.HCM (mua vao/ban ra, VND/luong).
- Gia vang the gioi lay tu XAUS; gia SJC lay tu API cong khai iGold. Tu lam moi khoang 60 giay khi app dang mo; bam Cap nhat ngay neu muon.
- Them muc THOI TIET: hien tai, cam giac nhu, do am, toc do gio; du bao 24 gio va 2 ngay. Mac dinh TP.HCM, co the nhap toa do hoac dung GPS.
- Du lieu truc tuyen can Internet. Thoi diem cap nhat va nguon du lieu duoc hien thi; neu nha cung cap loi, app khong tu tao gia.
- Gia vang chi mang tinh tham khao, khong phai bao gia giao dich hay khuyen nghi dau tu.


PHIEN BAN 5.18 - LICH BONG DA
- Them muc LICH BONG DA trong menu va Kho tien ich; tu dong hien voi nguoi dung ban cu.
- Theo doi lich thi dau va ty so truc tiep cac giai: Ngoai hang Anh, Champions League, La Liga, Serie A, Bundesliga, Ligue 1, V-League va cac tran doi tuyen Viet Nam khi co lich.
- Du lieu duoc tai tu VsisLiveScore; co lien ket du phong VietNamNet. Neu nha cung cap chan nhung iframe, bam Mo lich day du de xem tren trinh duyet.
- Can ket noi Internet.

PHIEN BAN 5.20 - GPS DIEN THOAI VA DONG BO LO TRINH QUA SUPABASE
- Them muc LO TRINH GPS tren menu may tinh.
- Dien thoai quet QR de ghep noi voi may tinh; ma ghep noi dung mot lan va het han sau 10 phut.
- Dien thoai gui diem GPS len Supabase; may tinh tai danh sach diem va mo tuyen duong tren Google Maps.
- CAN CAU HINH SUPABASE TRUOC KHI DUNG:
  1. Vao Supabase > Authentication > Providers (hoac Sign In / Providers), bat Anonymous sign-ins.
  2. Vao SQL Editor > New query, mo tep supabase_gps_setup.sql trong goi nay, dan toan bo noi dung va bam Run.
  3. Tren GitHub, upload de len cac tep trong thu muc VIET_SMART_LIFE, bao gom index.html, phone.html, README.txt va tep SQL; giu nguyen thu muc assets.
  4. Mo lai GitHub Pages, vao LO TRINH GPS tren may tinh, bam Ket noi / kiem tra, sau do Tao ma QR.
  5. Dung dien thoai quet QR, cho phep vi tri, bam BAT DAU GHI GPS. Giu trang mo trong khi di chuyen.
- Trang thai GPS chi gui toa do, do chinh xac va thoi gian. Khong gui ten, so dien thoai hay danh ba.
- GPS la du lieu vi tri nhay cam. Chi chia se QR voi dien thoai cua ban; co the dung nut tam dung tren dien thoai. De xoa lich su, xoa cac dong trong bang vsl_route_points trong Supabase.
- GIOI HAN QUAN TRONG: Trinh duyet tren dien thoai co the tam dung GPS khi khoa man hinh, chuyen app hoac he dieu hanh tiet kiem pin. Muon theo doi lien tuc khi chay nen can ung dung di dong native.


CAP NHAT v5.21: Bo sung ban do OpenStreetMap (Leaflet), ve duong di GPS, danh dau diem bat dau/ket thuc va tach cac chang khi cach nhau tren 30 phut. Ban do can Internet de tai cac tile OSM.


CAP NHAT GPS NHIEU DIEN THOAI - v5.22
- Ho tro toi da 5 dien thoai ghep noi dong thoi cho moi tai khoan. Gioi han duoc kiem tra o Supabase, khong chi o giao dien.
- Moi dien thoai dat ten rieng; ban do dung mau khac nhau va loc theo tung dien thoai.
- De cap nhat, chay lai TOAN BO file supabase_gps_setup.sql trong Supabase SQL Editor (cac lenh da duoc viet de chay lai an toan), sau do upload de len cac file trong thu muc VIET_SMART_LIFE len GitHub.
- Tren dien thoai, sau khi quet QR, nhap ten thiet bi neu muon.
- Moi nguoi dung phai dong y chia se vi tri va cap quyen GPS. Trang web can duoc mo de ghi; trinh duyet co the dung GPS khi chay nen/khoa man hinh.


PHIEN BAN 5.23 - DOI TEN DIEN THOAI
Trong muc LO TRINH > Thiet bi da ghep noi, bam nut Doi ten ben canh tung dien thoai, nhap ten de nhan biet (toi da 40 ky tu), roi luu. Ten moi se duoc cap nhat tren Supabase va dung trong bo loc, lich su va ban do. Khong can ghep noi lai dien thoai.


VIET SMART LIFE 5.24 WEB – DONG BO DU LIEU
========================================
- Mo index.html tren hosting HTTPS (vi du GitHub Pages), khong mo truc tiep bang file://.
- Bang public.vsl_user_sync duoc tao boi tep supabase_v524_sync_setup.sql.
- O goc phai ben duoi co khung Dang nhap/Dong bo. Chi email vietbk.mega.kbmt@gmail.com duoc phep su dung theo policy SQL.
- De nhan MA OTP thay vi magic link: vao Supabase Dashboard > Authentication > Email Templates > Confirm signup (va Magic Link neu co), sua noi dung email de hien thi {{ .Token }}. Kiem tra Email provider da bat.
- Neu dung GitHub Pages, vao Authentication > URL Configuration, them URL GitHub Pages cua ung dung vao Site URL va Redirect URLs.
- Dang nhap, nhan ma trong email, nhap ma vao ung dung. Lan dau se tao goi dong bo tu localStorage hien co; lan sau se gop du lieu tu may chu va trinh duyet.
- LUU Y: ban 5.24 giai doan nay dong bo localStorage. Anh, tep, tai lieu va cac kho IndexedDB van nam tren tung trinh duyet; chua dong bo len may chu. Can giu ban sao luu rieng truoc khi doi may.
- Kho tai khoan da ma hoa duoc dong bo o dang ciphertext; khong dong bo mat khau chu. Khong dua service_role key vao trinh duyet.
- Neu khung bao loi RLS, hay kiem tra da chay SQL va email OTP da xac thuc dung tai khoan chua.
