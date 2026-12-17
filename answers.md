# Câu trả lời lý thuyết

## Phần 3.6: Khác nhau giữa `git revert` và `git reset --hard`
- `git revert <commit>`: Tạo ra một commit MỚI để đảo ngược lại các thay đổi của commit cũ. Lịch sử commit vẫn được giữ nguyên vẹn, an toàn khi làm việc nhóm trên nhánh đã push lên remote.
- `git reset --hard <commit>`: Xóa bỏ hoàn toàn các commit sau đó khỏi lịch sử và ghi đè lại thư mục làm việc. Có nguy cơ mất dữ liệu và gây xung đột nếu nhánh đó đã chia sẻ với người khác.
