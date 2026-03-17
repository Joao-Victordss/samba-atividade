# Atividade Samba com Docker

Projeto da atividade de Administracao e Gerencia de Redes para subir um servidor Samba em container Docker, criar usuarios automaticamente e validar dois compartilhamentos com regras diferentes de acesso.

## Arquivos

- `docker-compose.yml`: sobe o container `samba-atividade` com Samba e `smbclient`.
- `smb.conf`: configuracao dos compartilhamentos `material` e `publico`.
- `setup.sh`: cria usuarios, grupos, diretorios e inicia o `smbd`.

## Requisitos

- Docker Desktop ou Docker Engine instalado
- Docker Compose habilitado
- Permissao para iniciar o servico do Docker no Windows

## Como executar

No diretorio do projeto:

```powershell
docker compose up
```

Aguarde a mensagem abaixo no log:

```text
=== Samba pronto! ===
```

Para encerrar:

```powershell
docker compose down
```

## Como descobrir o IP do container

```powershell
docker inspect samba-atividade
```

Se quiser filtrar no Linux:

```bash
docker inspect samba-atividade | grep IPAddress
```

## Como acessar o shell do container

```powershell
docker exec -it samba-atividade bash
```

## Usuarios criados

Todos usam a senha `Senha@123`.

- `alice`
- `ana`
- `leo`
- `gabriel`

## Grupos

- `escritores`: `alice`, `ana`, `leo`
- `escritores_pub`: `alice`, `ana`, `leo`, `gabriel`

## Compartilhamentos

### `material`

- Caminho: `/samba/material`
- Escrita permitida para `alice`, `ana` e `leo`
- Acesso negado para `gabriel`

### `publico`

- Caminho: `/samba/publico`
- Leitura para `alice`, `ana`, `leo` e `gabriel`
- Escrita apenas para `alice` e `ana`

## Testes com `smbclient`

Rode os testes abaixo dentro do container:

```bash
smbclient //localhost/material -U alice%Senha@123 -c "put /etc/hostname teste_alice.txt; ls"
smbclient //localhost/material -U ana%Senha@123 -c "put /etc/hostname teste_ana.txt; ls"
smbclient //localhost/material -U leo%Senha@123 -c "put /etc/hostname teste_leo.txt; ls"
smbclient //localhost/material -U gabriel%Senha@123 -c "ls"

smbclient //localhost/publico -U alice%Senha@123 -c "put /etc/hostname arq_alice.txt; ls"
smbclient //localhost/publico -U ana%Senha@123 -c "put /etc/hostname arq_ana.txt; ls"
smbclient //localhost/publico -U leo%Senha@123 -c "put /etc/hostname arq_leo.txt; ls"
smbclient //localhost/publico -U gabriel%Senha@123 -c "put /etc/hostname arq_gabriel.txt; ls"
```

## Verificacoes extras

```bash
ls -la /samba/
getent group escritores
getent group escritores_pub
```

## Observacao

Se `docker compose up` falhar no Windows com erro de acesso ao daemon, abra o Docker Desktop e garanta que o servico do Docker esteja iniciado antes de repetir o comando.
