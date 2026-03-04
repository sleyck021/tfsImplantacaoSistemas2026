# TF01 – CodeWave Solutions

**Aluno**
- Nome: Riquelme Menezes  
- RA: 6324064  
- Curso: Análise e Desenvolvimento de Sistemas

---

## Empresa Fictícia

- **Nome:** CodeWave Solutions  
- **Ramo:** Desenvolvimento de Software e Infraestrutura Web  
- **Descrição:** Empresa especializada em desenvolvimento web, implantação de servidores Linux e soluções digitais escaláveis.

---

## Como Executar

### Pré‑requisitos

- Ubuntu 20.04+
- Acesso `sudo`

### Passos

1. Clone o repositório  
   ```bash
   git clone https://github.com/sleyck021/tfsImplantacaoSistemas2026.git
   ```
2. Acesse a pasta do projeto  
   ```bash
   cd tfsImplantacaoSistemas2026/TF01
   ```
3. Dê permissão ao script  
   ```bash
   chmod +x scripts/install.sh
   ```
4. Execute o deploy  
   ```bash
   ./scripts/install.sh
   ```

### Acesso

- **Site principal:** http://localhost

**Páginas disponíveis:**  
`/sobre.html`  
`/servicos.html`  
`/contato.html`

---

## Configurações Aplicadas

- Virtual Host personalizado: `/etc/nginx/sites-available/codewave.conf`
- Logs dedicados:
  - `/var/log/nginx/codewave_access.log`
  - `/var/log/nginx/codewave_error.log`
- Página 404 customizada
- Permissões seguras:
  - Diretórios: `755`
  - Arquivos: `644`
- Propriedade: `www-data`
- Nginx habilitado no boot: `systemctl enable nginx`
- Script de deploy automatizado: `install.sh`

---

## Comandos úteis

```bash
# Verificar status do Nginx
sudo systemctl status nginx

# Ver logs de acesso
sudo tail -f /var/log/nginx/codewave_access.log

# Ver logs de erro
sudo tail -f /var/log/nginx/codewave_error.log
```