# Automação de Testes - Gestão de Alunos

## Escolha da Abordagem
**API Testing** - Foco na validação do contrato OpenAPI e regras de negócio críticas através de testes automatizados com **Karate DSL**.

## 🚀 Como Executar os Testes

### 📋 **Pré-requisitos - Instalação Completa**

#### **1. Java JDK 11+**
**Onde baixar:**
- Recomendado: [Eclipse Temurin (Adoptium)](https://adoptium.net/temurin/releases/?version=17)
- Alternativa Open Source: [OpenJDK](https://adoptium.net/)

**Como instalar:**
- **Windows:**
  1. Execute o instalador `.exe`
  2. Configure variável de ambiente `JAVA_HOME`:
     ```bash
     # No PowerShell (como Admin):
     [System.Environment]::SetEnvironmentVariable("JAVA_HOME", "C:\Program Files\Eclipse Foundation\jdk-17.x.x-hotspot", "Machine")
     ```
  3. Adicione ao `PATH`:
     ```bash
     [System.Environment]::SetEnvironmentVariable("Path", "$env:Path;C:\Program Files\Java\jdk-11.0.x\bin", "Machine")
     ```

- **Linux/macOS:**
  ```bash
  # Verificar instalação
  java -version
  
  # Se não tiver, no Ubuntu/Debian:
  sudo apt update
  sudo apt install temurin-17-jdk
  
  # Configurar JAVA_HOME (adicione ao ~/.bashrc ou ~/.zshrc)
  export JAVA_HOME=$(dirname $(dirname $(readlink -f $(which java))))
  export PATH=$JAVA_HOME/bin:$PATH
  ```

#### **2. Apache Maven**
**Onde baixar:**
- Site oficial: [Apache Maven Downloads](https://maven.apache.org/download.cgi)

**Como instalar:**
- **Windows:**
  1. Extraia o ZIP para `C:\Program Files\Apache\maven`
  2. Configure variáveis:
     ```bash
     # Variáveis de ambiente:
     M2_HOME = C:\Program Files\Apache\maven\apache-maven-3.9.x
     PATH = %PATH%;%M2_HOME%\bin
     ```

- **Linux/macOS:**
  ```bash
  # Ubuntu/Debian:
  sudo apt install maven
  
  # Ou manualmente:
  tar -xvzf apache-maven-3.9.x-bin.tar.gz
  sudo mv apache-maven-3.9.x /opt/maven
  echo 'export PATH=/opt/maven/bin:$PATH' >> ~/.bashrc
  source ~/.bashrc
  ```

**Verificar instalação:**
```bash
mvn --version
```

#### **3. Karate Framework (NÃO precisa instalar separadamente)**
O Karate é gerenciado automaticamente pelo Maven através do `pom.xml`:

```xml
<!-- O Maven baixa automaticamente -->
<dependency>
    <groupId>com.intuit.karate</groupId>
    <artifactId>karate-junit5</artifactId>
    <version>1.4.1</version>
    <scope>test</scope>
</dependency>
```

### 🗂️ **Estrutura do Projeto**
```
projeto-automacao/
├── pom.xml                    # Configuração Maven (dependências Karate)
├── src/test/java/
│   ├── runners/              # Classes de execução (TestRunner.java)
│   ├── karate/features/      # Arquivos .feature (cenários Gherkin)
│   │   └── students/         # Features de gestão de alunos
│   ├── karate/helpers/       # Scripts JS para dados
│   └── karate/mocks/         # Simulações da API
└── target/                   # Gerado após build (relatórios)
    └── karate-reports/       # Relatórios HTML
```

### ▶️ **Comandos para Execução**

1. **Primeira execução (baixa dependências):**
```bash
mvn clean test-compile
```

2. **Executar TODOS os testes:**
```bash
mvn test
```

3. **Executar apenas uma feature específica:**
```bash
mvn test -Dtest=TestRunner -Dkarate.options="classpath:karate/features/students/cadastro.feature"
```

4. **Executar com tags específicas:**
```bash
# Apenas testes de autenticação
mvn test -Dtest=TestRunner -Dkarate.options="--tags @auth"

# Excluir testes manuais
mvn test -Dtest=TestRunner -Dkarate.options="--tags ~@manual"
```

5. **Gerar relatório detalhado:**
```bash
mvn test -Dkarate.options="--output=target/karate-reports/detailed"
```

### 📊 **Visualizar Resultados**
Após execução, ao final dos testes, o Maven imprimirá um link começando com file:///. Basta copiar o link inteiro e colar na barra de endereços do seu navegador (Chrome, Edge ou Firefox).:
```
file:///caminho/do/projeto/target/karate-reports/karate-summary.html
```

## ❌ **Cenário com Falha Proposital** *(Continuaria igual)*

### **Cenário: Validar imutabilidade do RA na edição**
*(Mantém todo o conteúdo anterior sobre o cenário falhando)*

## 🔧 **Troubleshooting Comum**

**Problema:** `JAVA_HOME not set`
```bash
# Verificar se Java está instalado
where java  # Windows
which java  # Linux/macOS

# Configurar JAVA_HOME
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk # Ajuste caminho
```

**Problema:** `mvn: command not found`
```bash
# Verificar instalação Maven
mvn --version

# Se faltar, instale:
# Windows: reinicie após configurar variáveis
# Linux: sudo apt install maven
```

**Problema:** Dependências não baixam
```bash
# Limpar cache do Maven
mvn dependency:purge-local-repository

# Forçar download
mvn clean install -U
```

**Problema:** Karate não executa
```bash
# Verificar pom.xml
# Garantir que tem a dependência do Karate

# Executar com mais logs
mvn test -X
```