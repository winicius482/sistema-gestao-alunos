# 🏫 Sistema de Gestão de Alunos — EM João Antônio dos Santos

Sistema web local desenvolvido como **projeto de extensão curricularizada** do curso de **Gestão da Tecnologia da Informação (GTI) — UniFECAF**, em parceria com a Escola Municipal João Antônio dos Santos, Embu das Artes – SP.

O sistema substitui o arquivamento manual de fichas físicas por um cadastro digital acessível via navegador, sem necessidade de internet.

---

## 🎯 Objetivo

A escola armazenava todos os dados das crianças em pastas físicas e armários. Localizar uma ficha levava de **5 a 10 minutos** — um problema crítico em situações de emergência. Com o sistema, a busca por nome leva **menos de 1 segundo**.

---

## 🛠️ Tecnologias

| Camada | Tecnologia |
|--------|-----------|
| Back-end | Python 3 + Flask |
| Banco de dados | MySQL 8 (localhost) |
| Front-end | HTML · CSS · JavaScript |
| Conector | mysql-connector-python |

---

## 📁 Estrutura do projeto

```
sistema-gestao-alunos/
├── app.py              # Rotas e lógica de negócio (Flask)
├── database.py         # Conexão com o banco MySQL
├── requirements.txt    # Dependências Python
├── static/             # CSS, JS e imagens
└── templates/          # Páginas HTML (Jinja2)
    ├── index.html
    ├── cadastro.html
    ├── alunos.html
    ├── visualizar.html
    └── editar.html
```

---

## ⚙️ Como rodar localmente

### Pré-requisitos

- Python 3.8+
- MySQL 8 instalado e rodando
- Git

### 1. Clone o repositório

```bash
git clone https://github.com/winicius482/sistema-gestao-alunos.git
cd sistema-gestao-alunos
```

### 2. Instale as dependências

```bash
pip install -r requirements.txt
```

### 3. Configure o banco de dados

Crie o banco e as tabelas no MySQL. Execute o script abaixo no seu cliente MySQL (Workbench, DBeaver ou terminal):

```sql
CREATE DATABASE sistema_creche CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE sistema_creche;

CREATE TABLE alunos (
    id                      INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo           VARCHAR(120),
    foto                    VARCHAR(255),
    data_nascimento         DATE,
    naturalidade            VARCHAR(80),
    sexo                    VARCHAR(20),
    rg                      VARCHAR(30),
    cpf                     VARCHAR(20),
    certidao_nascimento     VARCHAR(60),
    rua                     VARCHAR(150),
    numero                  VARCHAR(10),
    bairro                  VARCHAR(80),
    cidade                  VARCHAR(80),
    cep                     VARCHAR(10),
    tipo_sanguineo          VARCHAR(5),
    alergias                TEXT,
    doencas_cronicas        TEXT,
    observacoes_importantes TEXT,
    numero_matricula        VARCHAR(30),
    turma                   VARCHAR(20),
    serie                   VARCHAR(20),
    ano_letivo              VARCHAR(10),
    relatorio_descritivo    TEXT,
    necessidades_especiais  TEXT,
    comportamento           TEXT,
    data_cadastro           TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE responsaveis (
    id                  INT AUTO_INCREMENT PRIMARY KEY,
    nome_responsavel    VARCHAR(120),
    parentesco          VARCHAR(30),
    telefone_1          VARCHAR(20),
    telefone_2          VARCHAR(20),
    endereco_completo   VARCHAR(255),
    rg                  VARCHAR(30),
    cpf                 VARCHAR(20)
);

CREATE TABLE aluno_responsavel (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno        INT,
    id_responsavel  INT,
    FOREIGN KEY (id_aluno)       REFERENCES alunos(id),
    FOREIGN KEY (id_responsavel) REFERENCES responsaveis(id)
);
```

### 4. Configure a conexão

As credenciais do banco são lidas de variáveis de ambiente, para não ficarem expostas no código. Antes de iniciar, defina:

```bash
# Linux / macOS
export DB_USER="seu_usuario"
export DB_PASSWORD="sua_senha"
export DB_NAME="sistema_creche"

# Windows (PowerShell)
$env:DB_USER="seu_usuario"
$env:DB_PASSWORD="sua_senha"
$env:DB_NAME="sistema_creche"
```

Se não forem definidas, o sistema usa `localhost`, usuário `root` e senha vazia.

### 5. Inicie o servidor

```bash
python app.py
```

Acesse no navegador: [http://localhost:5000](http://localhost:5000)

---

## 🖥️ Funcionalidades

| Funcionalidade | Descrição |
|---|---|
| Cadastro de alunos | Nome, turma, período, nascimento, RG, CPF, certidão |
| Dados de saúde | Tipo sanguíneo, alergias, doenças crônicas, necessidades especiais |
| Endereço | Rua, número, bairro, cidade, CEP |
| Responsáveis | Nome, parentesco, telefones, RG, CPF, endereço |
| Consulta por nome | Busca instantânea com retorno em menos de 1 segundo |
| Edição de registros | Atualização de qualquer campo via interface web |
| Exclusão segura | Remove o aluno e limpa os vínculos com responsáveis |

---

## 📊 Resultados obtidos

- ⏱️ **98% de redução** no tempo de busca (de ~8 min → < 1 seg)
- ✅ **100% de nota 5** no critério "tempo para localizar dados" na avaliação da comunidade
- 📋 Média geral de **4,75 / 5,0** na avaliação com 5 representantes da escola
- 🔒 Dados armazenados localmente, sem exposição na internet

---

## 🏗️ Arquitetura

O sistema roda em arquitetura local (standalone), sem servidor externo:

```
Usuário (navegador)
      ↓
Interface HTML/CSS/JS
      ↓
Back-end Python + Flask  (porta 5000)
      ↓
Banco de dados MySQL  (localhost)
```

Todo o tráfego ocorre dentro da rede local da escola, garantindo privacidade dos dados das crianças.

---

## 👤 Autor

**Winicius Cesar de Santana Pereira**  
Curso de Gestão da Tecnologia da Informação — UniFECAF  
RA: 105430  

Projeto de Extensão Curricularizada — 2026  
Instituição parceira: **EM João Antônio dos Santos**, Embu das Artes – SP  
Supervisão: Coordenadora Monica Adriana da Silva dos Santos

---

## 📄 Licença

Este projeto foi desenvolvido para fins acadêmicos e sociais. Fique à vontade para estudar, adaptar e replicar para outras instituições de ensino público.
