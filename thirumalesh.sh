#!/bin/bash

# Hide cursor
printf "\033[?25l"

# Colors
CYAN="\033[1;36m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
RED="\033[1;31m"
MAGENTA="\033[1;35m"
BLUE="\033[1;34m"
RESET="\033[0m"

clear

# Neon Loading Bar
loading_bar() {
    local message=$1

    for i in {1..100}; do
        filled=$((i / 4))
        empty=$((25 - filled))

        printf "\r${CYAN}["
        printf "%0.s█" $(seq 1 $filled)
        printf "${MAGENTA}%0.s░" $(seq 1 $empty)
        printf "${CYAN}] ${GREEN}${message} %3d%%${RESET}" "$i"

        sleep 0.01
    done
    echo
}

# Tech Loading Animation
tech_loading() {
    local msg=$1

    printf "${YELLOW}[+] ${CYAN}%s${RESET}" "$msg"

    for i in {1..5}; do
        printf "."
        sleep 0.20
    done

    printf " ${GREEN}[ OK ]${RESET}\n"
    sleep 0.15
}

# Clear screen
clear

echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo -e "${CYAN}           INITIALIZING SECURE TERMINAL${RESET}"
echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo

# Boot progress bar
loading_bar "BOOTING SECURE TERMINAL..."

echo

# Tech themed loading
tech_loading "Checking Kernel Integrity"
tech_loading "Initializing CPU Cores"
tech_loading "Allocating Memory Blocks"
tech_loading "Loading Network Modules"
tech_loading "Starting Secure Services"
tech_loading "Initializing Docker Engine"
tech_loading "Connecting Kubernetes Cluster"
tech_loading "Loading DevOps Environment"
tech_loading "Scanning Active Processes"
tech_loading "Authenticating User"

sleep 0.5
echo

# Show cursor again
printf "\033[?25h"

# Slow print function
slow_print() {
    while IFS= read -r line; do
        printf "%b\n" "$line"
        sleep 0.05
    done
}

slow_print <<'BANNER'
\033[1;35m__________  ____  __________  ____  ____  ______    __    ___________ __  __\033[0m
\033[1;35m/_  __/ / / /  _/ __ \/ / / / /  |/  / |/ / __ |  / /   / ____/ ___// / / /\033[0m
\033[1;35m / / / /_/ // // /_/ / / / / / /|_/ /    / /_/ | / /   / __/  \__ \/ /_/ / \033[0m
\033[1;35m/ / / __  // // _, _/ /_/ / / /  / / /|  / __  |/ /___/ /___ ___/ / __  /  \033[0m
\033[1;35m/_/ /_/ /_/___/_/ |_|\____/_/_/  /_/_/ |_/_/ |_/_____/_____//____/_/ /_/   \033[0m
\033[1;35m                                                                             \033[0m

\033[1;36m╔══════════════════════════════════════════════════════╗\033[0m
\033[1;36m║\033[0m \033[1;33mUSER   :\033[0m \033[1;32mTHIRUMALESH                                 \033[1;36m║\033[0m
\033[1;36m║\033[0m \033[1;33mROLE   :\033[0m \033[1;31mNO ROLE ONLY CHICKEN ROLL                   \033[1;36m║\033[0m
\033[1;36m║\033[0m \033[1;33mSTATUS :\033[0m \033[1;32mONLINE                                      \033[1;36m║\033[0m
\033[1;36m║\033[0m \033[1;33mACCESS :\033[0m \033[1;32mAUTHENTICATED                               \033[1;36m║\033[0m
\033[1;36m║\033[0m \033[1;33mMODE   :\033[0m \033[1;34mKUBERNETES • LINUX • DOCKER                 \033[1;36m║\033[0m
\033[1;36m╚══════════════════════════════════════════════════════╝\033[0m

\033[1;34m➜ CODE   \033[1;35m➜ DEPLOY   \033[1;36m➜ AUTOMATE   \033[1;32m➜ REPEAT\033[0m
BANNER

echo
