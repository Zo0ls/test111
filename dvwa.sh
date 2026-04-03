#!/bin/bash

# 설정

CONTAINER_NAME="dvwa"
PORT="8080"
IMAGE="vulnerables/web-dvwa"

echo "[*] Docker 설치 여부 확인..."

if ! command -v docker &> /dev/null
then
echo "[!] Docker가 설치되어 있지 않음 → 설치 진행"

```
sudo pacman -Sy --noconfirm docker

echo "[*] Docker 서비스 활성화 및 시작"
sudo systemctl enable docker
sudo systemctl start docker

echo "[*] 현재 유저를 docker 그룹에 추가"
sudo usermod -aG docker $USER

echo "[!] ⚠️ 재로그인 필요 (docker 그룹 적용)"
echo "[!] 다시 로그인 후 이 스크립트를 다시 실행하세요."
exit 1
```

fi

echo "[*] Docker 실행 상태 확인..."
if ! systemctl is-active --quiet docker; then
echo "[!] Docker가 실행 중이 아님 → 시작"
sudo systemctl start docker
fi

echo "[*] 기존 컨테이너 확인 및 제거..."
if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
echo "[!] 기존 컨테이너 삭제 중..."
docker rm -f ${CONTAINER_NAME}
fi

echo "[*] 이미지 다운로드 (없으면)..."
docker pull ${IMAGE}

echo "[*] DVWA 컨테이너 실행 (로컬 전용)..."
docker run -d 
--name ${CONTAINER_NAME} 
-p 127.0.0.1:${PORT}:80 
${IMAGE}

echo "[*] 실행 완료!"
echo "👉 접속: [http://127.0.0.1:${PORT}](http://127.0.0.1:${PORT})"
echo "👉 ID: admin / PW: password"
