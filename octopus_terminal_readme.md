# 🐙 Octopus Terminal - Intro Customizada para Shell

Uma intro personalizada e estilosa para o seu terminal Linux com um polvo hacker em ASCII art!

![Terminal](https://img.shields.io/badge/Terminal-Linux-green?style=for-the-badge)
![Shell](https://img.shields.io/badge/Shell-Bash%20%7C%20Zsh-blue?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-purple?style=for-the-badge)

## 📋 Preview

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
```

## 🚀 Características

- ✨ ASCII art de polvo hacker estilizado
- 🎨 Interface colorida com informações do sistema
- 📊 Exibe: usuário, hostname, OS, data/hora, uptime e IP local
- 💬 Mensagens motivacionais aleatórias
- 🔧 Fácil personalização
- 🐧 Compatível com Bash e Zsh

## 📦 Instalação

### 1. Clone ou baixe o script

```bash
cd ~
curl -O https://raw.githubusercontent.com/SEU_USUARIO/SEU_REPO/main/octopus-intro.sh
# OU
wget https://raw.githubusercontent.com/SEU_USUARIO/SEU_REPO/main/octopus-intro.sh
```

### 2. Dê permissão de execução

```bash
chmod +x octopus-intro.sh
```

### 3. Configure para executar automaticamente

**Para Bash:**
```bash
echo "" >> ~/.bashrc
echo "# Octopus Terminal Intro" >> ~/.bashrc
echo "~/octopus-intro.sh" >> ~/.bashrc
```

**Para Zsh:**
```bash
echo "" >> ~/.zshrc
echo "# Octopus Terminal Intro" >> ~/.zshrc
echo "~/octopus-intro.sh" >> ~/.zshrc
```

### 4. Aplique as mudanças

```bash
source ~/.bashrc  # ou source ~/.zshrc
```

## 🎨 Personalização

### Mudar as cores

Edite as variáveis de cor no início do script:

```bash
CYAN='\033[0;36m'
PURPLE='\033[0;35m'
GREEN='\033[0;32m'
# etc...
```

### Adicionar mensagens personalizadas

Edite o array `MESSAGES` no script:

```bash
MESSAGES=(
    "8 tentáculos, infinitas possibilidades! 🐙"
    "Sua mensagem aqui! 🎯"
    # Adicione mais mensagens...
)
```

### Mudar o ASCII art

Substitua o conteúdo dentro do bloco `cat << "EOF"` com seu próprio ASCII art.

Sites úteis para ASCII art:
- [ASCII Art Archive](https://www.asciiart.eu/)
- [Text to ASCII Art Generator](https://patorjk.com/software/taag/)

### Adicionar mais informações do sistema

Exemplos de comandos úteis:

```bash
# Memória RAM livre
free -h | awk '/^Mem:/ {print $7}'

# Uso de disco
df -h / | awk 'NR==2 {print $5}'

# Número de processos
ps aux | wc -l

# Temperatura da CPU (se disponível)
sensors | grep 'Core 0' | awk '{print $3}'
```

## 🔧 Desinstalação

Para remover a intro:

```bash
# Remove a linha do .bashrc ou .zshrc
sed -i '/octopus-intro.sh/d' ~/.bashrc
# ou
sed -i '/octopus-intro.sh/d' ~/.zshrc

# Remove o script
rm ~/octopus-intro.sh

# Aplica as mudanças
source ~/.bashrc  # ou source ~/.zshrc
```

## 📝 Código Fonte

O script completo está disponível em `octopus-intro.sh`.

## 🤝 Contribuindo

Contribuições são bem-vindas! Sinta-se à vontade para:

1. Fazer um fork do projeto
2. Criar uma branch para sua feature (`git checkout -b feature/MinhaFeature`)
3. Commit suas mudanças (`git commit -m 'Adiciona MinhaFeature'`)
4. Push para a branch (`git push origin feature/MinhaFeature`)
5. Abrir um Pull Request

## 💡 Ideias para melhorias

- [ ] Adicionar detecção de distro Linux
- [ ] Mostrar atualizações disponíveis
- [ ] Integração com Git (branch atual)
- [ ] Clima local via API
- [ ] Citações motivacionais via API
- [ ] Diferentes temas de cores
- [ ] ASCII art animado
- [ ] Suporte para mais shells (Fish, etc)

## 📜 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## 👤 Autor

**Seu Nome Aqui**
- GitHub: [@seu_usuario](https://github.com/seu_usuario)
- TryHackMe: [seu_perfil](https://tryhackme.com/p/seu_perfil)

## 🙏 Agradecimentos

- Inspirado pela comunidade de cybersecurity
- ASCII art da comunidade
- Todos que contribuíram com ideias

---

⭐ Se você gostou, deixe uma estrela no repositório!

🐙 **"8 tentáculos, infinitas possibilidades!"**
