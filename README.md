# 🐙 Octopus Terminal

> Uma intro elegante e personalizável para seu terminal Linux com um polvo hacker em ASCII art!

<div align="center">

![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Zsh](https://img.shields.io/badge/Zsh-F15A24?style=for-the-badge&logo=zsh&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-purple?style=for-the-badge)

</div>

---

## 📸 Preview

```
                                  ___
                              .-'   `'.
                             /         \
                             |         ;
                             |         |           ___.--,
                    _.._     |0) ~ (0) |    _.---'`__.-( (_.
             __.--'`_.. '.__.\    '--. \_.-' ,.--'`     `""`
            ( ,.--'`   ',__ /./;   ;, '.__.'`    __
            _`) )  .---.__.' / |   |\   \__..--""  """--.,_
           `---' .'.''-._.-'`_./  /\ '.  \ _.-~~~````~~~-._`-.__.'
                 | |  .' _.-' |  |  \  \  '.               `~---`
                  \ \/ .'     \  \   '. '-._)
                   \/ /        \  \    `=.__`~-.
                   / /\         `) )    / / `"".`\
             , _.-'.'\ \        / /    ( (     / /
              `--~`   ) )    .-'.'      '.'.  | (
                     (/`    ( (`          ) )  '-;
                      `      '-;         (-'

╔════════════════════════════════════════════════════════╗
║     🐙 OCTOPUS TERMINAL - Multi-Task Master 🐙        ║
╚════════════════════════════════════════════════════════╝

┌─[System Information]
│
├── User:       seu_usuario
├── Hostname:   seu_host
├── OS:         Linux 6.x
├── Date/Time:  18/12/2025 14:30:00
├── Uptime:     2 hours, 15 minutes
└── Local IP:   192.168.1.100

💡 8 tentáculos, infinitas possibilidades! 🐙
```

---

## ✨ Características

- 🎨 **Visual Atraente**: ASCII art colorido de polvo hacker
- 📊 **Info do Sistema**: Exibe dados relevantes (user, hostname, OS, uptime, IP)
- 💬 **Mensagens Dinâmicas**: Frases motivacionais aleatórias a cada login
- 🎯 **Leve e Rápido**: Script otimizado que carrega instantaneamente
- 🔧 **Personalizável**: Fácil de modificar cores, mensagens e layout
- 🐧 **Multiplataforma**: Compatível com Bash e Zsh

---

## 🚀 Instalação Rápida

### Método 1: Download Direto

```bash
# Baixe o script
cd ~
wget https://raw.githubusercontent.com/SEU_USUARIO/octopus-terminal/main/octopus-intro.sh

# Ou use curl
curl -O https://raw.githubusercontent.com/SEU_USUARIO/octopus-terminal/main/octopus-intro.sh

# Dê permissão de execução
chmod +x octopus-intro.sh

# Configure para executar no login
echo "~/octopus-intro.sh" >> ~/.bashrc

# Aplique imediatamente
source ~/.bashrc
```

### Método 2: Clone do Repositório

```bash
# Clone o repositório
git clone https://github.com/SEU_USUARIO/octopus-terminal.git
cd octopus-terminal

# Copie para o diretório home
cp octopus-intro.sh ~/
chmod +x ~/octopus-intro.sh

# Configure
echo "~/octopus-intro.sh" >> ~/.bashrc
source ~/.bashrc
```

### Para usuários Zsh

Substitua `.bashrc` por `.zshrc` nos comandos acima:

```bash
echo "~/octopus-intro.sh" >> ~/.zshrc
source ~/.zshrc
```

---

## 🎨 Personalização

### 1. Modificar Cores

Edite as variáveis de cor no início do script:

```bash
# Cores disponíveis
CYAN='\033[0;36m'      # Ciano
BLUE='\033[0;34m'      # Azul
GREEN='\033[0;32m'     # Verde
YELLOW='\033[1;33m'    # Amarelo
RED='\033[0;31m'       # Vermelho
PURPLE='\033[0;35m'    # Roxo
WHITE='\033[1;37m'     # Branco
GRAY='\033[0;90m'      # Cinza
```

### 2. Adicionar Mensagens Personalizadas

Localize e edite o array `MESSAGES`:

```bash
MESSAGES=(
    "8 tentáculos, infinitas possibilidades! 🐙"
    "Multitarefa é meu sobrenome! 💪"
    "Sua mensagem customizada aqui! 🎯"
    "Hack the planet! 🌍"
)
```

### 3. Modificar Informações Exibidas

Adicione ou remova linhas na seção de informações:

```bash
# Exemplos de informações adicionais

# Memória RAM disponível
echo -e "${GREEN}├──${NC} ${PURPLE}RAM Free:${NC}   ${BOLD}${WHITE}$(free -h | awk '/^Mem:/ {print $7}')${NC}"

# Uso do disco raiz
echo -e "${GREEN}├──${NC} ${PURPLE}Disk Usage:${NC} ${BOLD}${WHITE}$(df -h / | awk 'NR==2 {print $5}')${NC}"

# Kernel version
echo -e "${GREEN}├──${NC} ${PURPLE}Kernel:${NC}     ${BOLD}${WHITE}$(uname -r)${NC}"

# Shell atual
echo -e "${GREEN}├──${NC} ${PURPLE}Shell:${NC}      ${BOLD}${WHITE}$SHELL${NC}"
```

### 4. Trocar o ASCII Art

Recursos para encontrar ASCII art:
- [ASCII Art Archive](https://www.asciiart.eu/)
- [Text ASCII Art Generator](https://patorjk.com/software/taag/)
- [ASCII Art Generator](https://www.ascii-art-generator.org/)

Substitua o conteúdo entre `cat << "EOF"` e `EOF` pelo seu ASCII art escolhido.

---

## 🔧 Configurações Avançadas

### Executar apenas em terminais interativos

Adicione esta condição no `.bashrc`:

```bash
# Executa apenas em shells interativos
[[ $- == *i* ]] && ~/octopus-intro.sh
```

### Adicionar delay antes de mostrar

```bash
# Adiciona 0.5s de delay
sleep 0.5 && ~/octopus-intro.sh
```

### Executar apenas uma vez por dia

```bash
# No início do octopus-intro.sh, adicione:
MARKER_FILE="/tmp/octopus_shown_$(date +%Y%m%d)"
if [ -f "$MARKER_FILE" ]; then
    exit 0
fi
touch "$MARKER_FILE"
```

---

## 📋 Requisitos

- **Sistema**: Linux (qualquer distribuição)
- **Shell**: Bash 4.0+ ou Zsh 5.0+
- **Comandos**: `whoami`, `hostname`, `date`, `uptime` (geralmente já instalados)

---

## 🗑️ Desinstalação

```bash
# 1. Remova a linha do arquivo de configuração
sed -i '/octopus-intro.sh/d' ~/.bashrc
# ou para Zsh
sed -i '/octopus-intro.sh/d' ~/.zshrc

# 2. Delete o script
rm ~/octopus-intro.sh

# 3. Recarregue o shell
source ~/.bashrc  # ou source ~/.zshrc
```

---

## 🤝 Contribuindo

Contribuições são muito bem-vindas! Aqui está como você pode ajudar:

1. **Fork** este repositório
2. Crie uma **branch** para sua feature (`git checkout -b feature/MinhaFeature`)
3. **Commit** suas mudanças (`git commit -m 'Add: MinhaFeature'`)
4. **Push** para a branch (`git push origin feature/MinhaFeature`)
5. Abra um **Pull Request**

### Ideias para Contribuir

- [ ] Adicionar diferentes temas de cores
- [ ] Criar ASCII arts alternativos (tubarão, dragão, etc)
- [ ] Adicionar detecção automática de distro Linux
- [ ] Mostrar número de atualizações disponíveis
- [ ] Integração com Git (mostrar branch atual)
- [ ] Suporte para Fish shell
- [ ] Modo animado do ASCII art
- [ ] Integração com APIs (clima, cotações, etc)

---

## 📝 Changelog

### v1.0.0 (2025-12-18)
- 🎉 Release inicial
- ✨ ASCII art do polvo hacker
- 📊 Informações do sistema
- 💬 Mensagens motivacionais aleatórias
- 🎨 Suporte a cores

---

## 📜 Licença

Este projeto está licenciado sob a **MIT License** - veja o arquivo [LICENSE](LICENSE) para detalhes.

```
MIT License

Copyright (c) 2025 Seu Nome

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction...
```

---

## 👤 Autor

**Seu Nome**

- 🐙 GitHub: [@seu_usuario](https://github.com/seu_usuario)
- 💼 LinkedIn: [seu-perfil](https://linkedin.com/in/seu-perfil)
- 🎯 TryHackMe: [seu_perfil](https://tryhackme.com/p/seu_perfil)
- 📧 Email: seu.email@exemplo.com

---

## 🙏 Agradecimentos

- 🌊 Inspirado pela comunidade de cybersecurity e hackers éticos
- 🎨 ASCII art da comunidade de arte em terminal
- 💻 Comunidade Linux e open source
- 🐙 A todos os polvos que são gênios do multitasking

---

## 📚 Recursos Úteis

- [Bash Scripting Tutorial](https://www.shellscript.sh/)
- [ANSI Escape Codes](https://gist.github.com/fnky/458719343aabd01cfb17a3a4f7296797)
- [ASCII Art Tutorial](https://www.asciiart.eu/art-and-design/tutorials)

---

<div align="center">

### ⭐ Se você gostou, deixe uma estrela no repositório!

**🐙 "8 tentáculos, infinitas possibilidades!" 🐙**

Made with 💜 by hackers, for hackers

</div>
