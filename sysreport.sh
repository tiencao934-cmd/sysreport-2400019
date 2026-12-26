#!/bin/bash
# Tac gia: Cao Van Tien
# MSSV: 2400019
# Mo ta: Thu thap thong tin he thong Linux va xuat ra bao cao

if [ -z "$1" ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

OUTPUT_FILE="$1"

lay_danh_sach_user() {
    echo "=== NGUOI DUNG (UID >= 1000) ==="
    for u in $(awk -F: '$3 >= 1000 {print $1}' /etc/passwd); do
        echo "- $u"
    done
}

{
    echo "=== BAO CAO HE THONG ==="
    echo "Thoi diem: $(date)"
    echo "Ten may: $(hostname)"
    echo "Kernel: $(uname -r)"
    echo ""
    echo "=== DUNG LUONG RAM ==="
    free -h
    echo ""
    echo "=== DUNG LUONG O DIA (/) ==="
    df -h /
    echo ""
    echo "=== SO TIEN TRINH DANG CHAY ==="
    ps aux --no-heading | wc -l
    echo ""
    echo "=== TOP 5 TIEN TRINH CHIEU NHIEU RAM ==="
    ps aux --sort=-%mem | head -n 6
    echo ""
    lay_danh_sach_user
} > "$OUTPUT_FILE"

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
if [ "$DISK_USAGE" -gt 80 ]; then
    echo "CANH BAO: O dia sap day (${DISK_USAGE}%)"
else
    echo "O dia on dinh (${DISK_USAGE}%)"
fi

ip -br addr >> "$OUTPUT_FILE"
ss -tuln >> "$OUTPUT_FILE"

ip -br addr >> "$OUTPUT_FILE"
ss -tuln >> "$OUTPUT_FILE"
