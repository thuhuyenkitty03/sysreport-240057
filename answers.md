# Câu trả lời lý thuyết

## Phần 3.6: Khác nhau giữa `git revert` và `git reset --hard`
- `git revert <commit>`: Tạo ra một commit MỚI để đảo ngược lại các thay đổi của commit cũ. Lịch sử commit vẫn được giữ nguyên vẹn, an toàn khi làm việc nhóm trên nhánh đã push lên remote.
- `git reset --hard <commit>`: Xóa bỏ hoàn toàn các commit sau đó khỏi lịch sử và ghi đè lại thư mục làm việc. Có nguy cơ mất dữ liệu và gây xung đột nếu nhánh đó đã chia sẻ với người khác.

---
# Cau tra loi Phan 5

## (a) Giay phep chon la "permissive" hay "copyleft"?
Giay phep MIT la giay phep permissive.

## (b) Diem khac biet chinh giua MIT va GPL-3.0
MIT cho phep su dung, sua doi va phan phoi lai ma nguon (ke ca trong phan mem dong ma) chi can giu nguyen thong bao ban quyen va giay phep MIT. GPL-3.0 la giay phep copyleft manh, yeu cau khi phan phoi ban phai sinh/sua doi thi phai cap phep lai theo GPL-3.0 va cung cap ma nguon tuong ung.

## (c) 3 phan mem ma nguon mo da dung trong bai va giay phep
1. GNU Bash: GPL-3.0-or-later
2. Git: GPL-2.0
3. GNU Coreutils (ls, cp, mkdir, cat, head, sort, date): GPL-3.0-or-later
