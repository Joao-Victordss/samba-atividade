#!/bin/bash
set -euo pipefail

echo "=== Instalacao concluida, iniciando configuracao do Samba ==="

cp /tmp/smb.conf /etc/samba/smb.conf

groupadd -f escritores
groupadd -f escritores_pub

create_user() {
  local user="$1"

  if ! id "$user" >/dev/null 2>&1; then
    useradd -m -s /bin/bash "$user"
  fi

  echo "${user}:Senha@123" | chpasswd
  (echo "Senha@123"; echo "Senha@123") | smbpasswd -a -s "$user"
  smbpasswd -e "$user"
}

create_user alice
create_user ana
create_user leo
create_user gabriel

usermod -aG escritores alice
usermod -aG escritores ana
usermod -aG escritores leo

usermod -aG escritores_pub alice
usermod -aG escritores_pub ana
usermod -aG escritores_pub leo
usermod -aG escritores_pub gabriel

mkdir -p /samba/material /samba/publico

chown alice:escritores /samba/material
chmod 2770 /samba/material

chown root:escritores_pub /samba/publico
chmod 2775 /samba/publico

testparm -s

echo "=== Samba pronto! ==="
exec /usr/sbin/smbd --foreground --no-process-group
