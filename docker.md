# SEI em Docker

Este Compose cria uma base local para o SEI 3.0 com Apache, PHP 5.6, Memcached e MySQL 5.7.

> Importante: este repositório não contém scripts SQL de criação/carga das tabelas do SEI/SIP. O banco sobe vazio, com os bancos `sei` e `sip` criados. A importação da estrutura/dados deve seguir o `SEI-Instalacao-v3.0.pdf`.

## Arquivos criados

- `Dockerfile`: imagem PHP 5.6 + Apache, extrai `SEI-Fontes-v3.0.0.tar.gz` e aplica `sei-v3.0.11.tar.gz`.
- `docker-compose.yml`: serviços `app`, `db` e `memcached`.
- `.env.example`: variáveis para URLs, banco, cache e e-mail.
- `docker/apache/sei.conf`: aliases `/sei` e `/sip`.
- `docker/php/sei.ini`: ajustes de PHP exigidos pelo SEI.
- `docker/sei/ConfiguracaoSEI.php`: configuração dinâmica via variáveis de ambiente.
- `docker/sei/ConfiguracaoSip.php`: configuração dinâmica via variáveis de ambiente.

## Como subir

Copie o exemplo de ambiente:

```bash
cp .env.example .env
```

No Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

Construa e suba:

```bash
docker compose up --build
```

Acesse:

- SEI: <http://localhost/sei>
- SIP: <http://localhost/sip>

## Banco de dados

O serviço `db` cria apenas:

- banco `sei`
- banco `sip`
- usuário `sei` com senha `sei`
- usuário `sip` com senha `sip`

Depois de subir o banco, importe a estrutura e os dados oficiais do SEI/SIP conforme a documentação de instalação.

Exemplo para importar um dump local:

```bash
docker compose exec -T db mysql -uroot -proot sei < caminho/para/sei.sql
docker compose exec -T db mysql -uroot -proot sip < caminho/para/sip.sql
```

No Windows PowerShell, use o helper:

```powershell
.\docker\import-db.ps1 -Database sip -SqlFile C:\caminho\para\sip.sql
.\docker\import-db.ps1 -Database sei -SqlFile C:\caminho\para\sei.sql
```

Se os arquivos SQL forem colocados em `docker/mysql/init`, eles só serão executados automaticamente na primeira criação do volume `mysql_data`. Como o volume já existe, use o helper acima ou recrie tudo com:

```bash
docker compose down -v
docker compose up -d --build
```

## Variáveis principais

- `SEI_BASE_URL`: URL pública do SEI, padrão `http://localhost/sei`.
- `SIP_BASE_URL`: URL pública do SIP, padrão `http://localhost/sip`.
- `SEI_DB_*`: conexão do banco do SEI.
- `SIP_DB_*`: conexão do banco do SIP.
- `MEMCACHED_HOST`: serviço Memcached, padrão `memcached`.
- `SEI_REPOSITORY_PATH`: repositório de arquivos, padrão `/dados`.

## Limitações conhecidas

- Não inclui Solr/JODConverter/.NET Edoc; as URLs ficam configuráveis por ambiente.
- Não inclui scripts oficiais de criação/população do banco.
- A base usa PHP 5.6, tecnologia antiga e sem suporte; use preferencialmente em ambiente isolado.
