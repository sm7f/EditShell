#!/bin/bash

# Cores
CYAN='\033[0;36m'
BLUE='\033[0;34m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
PURPLE='\033[0;35m'
WHITE='\033[1;37m'
GRAY='\033[0;90m'
NC='\033[0m'
BOLD='\033[1m'

clear

# POLVO HACKER (o original que ficou legal!)
echo -e "${PURPLE}"
cat << "EOF"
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
EOF
echo -e "${NC}"

# Header
echo -e "${BOLD}${PURPLE}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${BOLD}${PURPLE}║${NC}     ${BOLD}${CYAN}🐙 OCTOPUS TERMINAL - Multi-Task Master 🐙${NC}        ${BOLD}${PURPLE}║${NC}"
echo -e "${BOLD}${PURPLE}╚════════════════════════════════════════════════════════╝${NC}"
echo ""

# Informações do sistema
echo -e "${CYAN}┌─[${BOLD}System Information${NC}${CYAN}]${NC}"
echo -e "${CYAN}│${NC}"
echo -e "${CYAN}├──${NC} ${PURPLE}User:${NC}       ${BOLD}${WHITE}$(whoami)${NC}"
echo -e "${CYAN}├──${NC} ${PURPLE}Hostname:${NC}   ${BOLD}${WHITE}$(hostname)${NC}"
echo -e "${CYAN}├──${NC} ${PURPLE}OS:${NC}         ${BOLD}${WHITE}$(uname -s) $(uname -r)${NC}"
echo -e "${CYAN}├──${NC} ${PURPLE}Date/Time:${NC}  ${BOLD}${WHITE}$(date '+%d/%m/%Y %H:%M:%S')${NC}"
echo -e "${CYAN}├──${NC} ${PURPLE}Uptime:${NC}     ${BOLD}${WHITE}$(uptime -p | sed 's/up //')${NC}"
echo -e "${CYAN}└──${NC} ${PURPLE}Local IP:${NC}   ${BOLD}${WHITE}$(hostname -I | awk '{print $1}')${NC}"
echo ""

# Mensagem motivacional aleatória
MESSAGES=(
    "8 tentáculos, infinitas possibilidades! 🐙"
    "Multitarefa é meu sobrenome! 💪"
    "Hackeando com todos os braços! 💻"
    "No oceano digital, eu sou o rei! 🌊"
    "CTF? Eu resolvo com um tentáculo amarrado! 🎯"
    "Inteligente, adaptável, imparável! 🧠"
    "Think like an octopus: flexible and smart! 🔐"
)
RANDOM_MSG=${MESSAGES[$RANDOM % ${#MESSAGES[@]}]}
echo -e "${YELLOW}💡 ${BOLD}${RANDOM_MSG}${NC}"
echo ""
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
