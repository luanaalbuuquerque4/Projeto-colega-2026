# Deploy Adorela

Este guia cobre as configurações de rede e execução do projeto, especialmente focado no ambiente do Frontend (VM3).

## 1. Configuração de DNS Local (`/etc/hosts`)

Para simular o isolamento entre sistemas na rede local e permitir que o Keycloak e o Frontend resolvam corretamente os domínios, adicione as seguintes entradas no arquivo `/etc/hosts` da sua máquina (ou das VMs, se aplicável):

No **Windows**, o arquivo fica em: `C:\Windows\System32\drivers\etc\hosts`
No **Linux/Mac**, o arquivo fica em: `/etc/hosts`

Adicione as linhas:

```text
127.0.0.1   sistema1.net
127.0.0.1   sistema2.net
```

*(Substitua `127.0.0.1` pelo IP da VM correspondente caso esteja acessando de fora do host)*

## 2. Geração de Certificados (HTTPS/TLS)

Para que o Nginx suba corretamente escutando na porta 443 (HTTPS), é necessário gerar os certificados.
Criamos um script facilitador para isso.

1. Acesse o diretório do frontend:
   ```bash
   cd adorela-web
   ```
2. Execute o script de geração (necessita bash e openssl):
   ```bash
   chmod +x generate-certs.sh
   ./generate-certs.sh
   ```
   *(No Windows, pode ser executado via Git Bash)*
3. Os arquivos `front-cert.pem` e `front-key.pem` serão gerados na pasta `adorela-web/certs/`.

## 3. Políticas de Segurança (CSP e HSTS)

A configuração do Nginx (`nginx.conf` e `nginx.conf.template`) foi atualizada para incluir:
- **Redirecionamento:** Todo tráfego HTTP (porta 80) é redirecionado para HTTPS (porta 443).
- **HSTS (Strict-Transport-Security):** Garante que os navegadores se conectem exclusivamente via HTTPS.
- **CSP (Content-Security-Policy):** Mitiga ataques XSS encontrados em relatórios do ZAP, restringindo a execução de scripts e estilos inline inseguros.

## 4. Subindo o Frontend com Docker

Após gerar os certificados, você pode subir o container do frontend:

```bash
docker compose -f docker-compose.web.yml up -d --build
```
