#!/bin/sh
# Dùng: tools/fblogin/build.sh /đường/dẫn/tới/MessengerX
# Cần go-qnx (https://github.com/XIAZY/go-qnx) trong PATH.
set -e
MX="$1"
[ -d "$MX/backend" ] || { echo "Dùng: $0 <thư mục MessengerX>"; exit 1; }
HERE="$(cd "$(dirname "$0")" && pwd)"
OUT="$HERE/../../core/fblogin"
mkdir -p "$MX/backend/cmd/fblogin"
cp "$HERE/main.go" "$MX/backend/cmd/fblogin/main.go"
cd "$MX/backend"
GOOS=qnx GOARCH=arm GOARM=7 CGO_ENABLED=0 go build -trimpath -ldflags "-s -w" -o "$OUT" ./cmd/fblogin
echo "Đã tạo $OUT"
echo "Giờ bỏ chú thích dòng <asset path=\"core/fblogin\" ...> trong bar-descriptor.xml rồi build lại app."
