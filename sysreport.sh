#!/bin/bash
# Tac gia: Thu Huyen
# MSSV: 240057
# Mo ta: Script thu thap thong tin he thong Linux va xuat ra bao cao

if [ $# -ne 1 ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

OUTPUT_FILE="$1"

get_users() {
    awk -F: '$3 >= 1000 {print $1 " (UID: " $3 ")"}' /etc/passwd
}

{
    echo "=========================================="
    echo "       BAO CAO HE THONG LINUX"
    echo "=========================================="
    echo "Thoi diem tao: $(date)"
    echo "Ten may (Hostname): $(hostname)"
    echo "Phien ban Kernel: $(uname -r)"
    echo ""
    echo "--- DUNG LUONG RAM ---"
    free -h
    echo ""
    echo "--- DUNG LUONG O DIA (/) ---"
    df -h /
    echo ""
    echo "--- SO TIEN TRINH DANG CHAY ---"
    echo "Tong so tien trinh: $(ps -e --no-headers | wc -l)"
    echo ""
    echo "--- TOP 5 TIEN TRINH CHIEM NHIEU RAM NHAT ---"
    ps aux --sort=-%mem | head -n 6
    echo ""
    echo "--- DANH SACH NGUOI DUNG (UID >= 1000) ---"
    for user in $(awk -F: '$3 >= 1000 {print $1}' /etc/passwd); do
        uid=$(id -u "$user")
        echo "- $user (UID: $uid)"
    done
    echo "=========================================="
} > "$OUTPUT_FILE"

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
if [ "$DISK_USAGE" -gt 80 ]; then
    echo "CẢNH BÁO: Ổ đĩa sắp đầy (${DISK_USAGE}%)"
else
    echo "Ổ đĩa ổn định (${DISK_USAGE}%)"
fi

{
    echo ""
    echo "--- THONG TIN MANG (IP) ---"
    ip -br addr
    echo ""
    echo "--- CAC CONG DANG LANG NGHE ---"
    ss -tuln
} >> "$OUTPUT_FILE"
# TODO: Add CPU temperature check
