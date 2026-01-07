#!/bin/bash

# Cores
RED="\033[0;31m"
GREEN="\033[0;32m"
YELLOW="\033[1;33m"
BLUE="\033[0;34m"
CYAN="\033[0;36m"
NC="\033[0m"

abrir_link() {
    if command -v xdg-open >/dev/null; then
        xdg-open "$1"
    elif command -v open >/dev/null; then
        open "$1"
    elif command -v start >/dev/null; then
        start "$1"
    else
        echo -e "${RED}Não foi possível abrir o browser automaticamente.${NC}"
        echo "Link: $1"
    fi
}

while true; do
    clear
    echo -e "${CYAN}============================================${NC}"
    echo -e "${GREEN}        Menu de Criptomoedas (EUR €)       ${NC}"
    echo -e "${CYAN}============================================${NC}"

echo -e "${YELLOW}1) Bitcoin${NC}      ${YELLOW}11) Litecoin${NC}"
echo -e "${YELLOW}2) Ethereum${NC}     ${YELLOW}12) Chainlink${NC}"
echo -e "${YELLOW}3) Binance Coin${NC} ${YELLOW}13) Polygon${NC}"
echo -e "${YELLOW}4) Solana${NC}       ${YELLOW}14) Cosmos${NC}"
echo -e "${YELLOW}5) Cardano${NC}      ${YELLOW}15) Stellar${NC}"
echo -e "${YELLOW}6) Ripple${NC}       ${YELLOW}16) Monero${NC}"
echo -e "${YELLOW}7) Polkadot${NC}     ${YELLOW}17) TRON${NC}"
echo -e "${YELLOW}8) Avalanche${NC}    ${YELLOW}18) NEAR Protocol${NC}"
echo -e "${YELLOW}9) Dogecoin${NC}     ${YELLOW}19) Algorand${NC}"
echo -e "${YELLOW}10) Shiba Inu${NC}   ${YELLOW}20) VeChain${NC}"
echo -e "${RED}0) Sair${NC}"
    echo -e "${CYAN}============================================${NC}"

    read -p "Escolhe uma opção: " opcao

    case $opcao in
        1) abrir_link "https://www.coingecko.com/en/coins/bitcoin?vs_currency=eur" ;;
        2) abrir_link "https://www.coingecko.com/en/coins/ethereum?vs_currency=eur" ;;
        3) abrir_link "https://www.coingecko.com/en/coins/binancecoin?vs_currency=eur" ;;
        4) abrir_link "https://www.coingecko.com/en/coins/solana?vs_currency=eur" ;;
        5) abrir_link "https://www.coingecko.com/en/coins/cardano?vs_currency=eur" ;;
        6) abrir_link "https://www.coingecko.com/en/coins/ripple?vs_currency=eur" ;;
        7) abrir_link "https://www.coingecko.com/en/coins/polkadot?vs_currency=eur" ;;
        8) abrir_link "https://www.coingecko.com/en/coins/avalanche-2?vs_currency=eur" ;;
        9) abrir_link "https://www.coingecko.com/en/coins/dogecoin?vs_currency=eur" ;;
        10) abrir_link "https://www.coingecko.com/en/coins/shiba-inu?vs_currency=eur" ;;
        11) abrir_link "https://www.coingecko.com/en/coins/litecoin?vs_currency=eur" ;;
        12) abrir_link "https://www.coingecko.com/en/coins/chainlink?vs_currency=eur" ;;
        13) abrir_link "https://www.coingecko.com/en/coins/matic-network?vs_currency=eur" ;;
        14) abrir_link "https://www.coingecko.com/en/coins/cosmos?vs_currency=eur" ;;
        15) abrir_link "https://www.coingecko.com/en/coins/stellar?vs_currency=eur" ;;
        16) abrir_link "https://www.coingecko.com/en/coins/monero?vs_currency=eur" ;;
        17) abrir_link "https://www.coingecko.com/en/coins/tron?vs_currency=eur" ;;
        18) abrir_link "https://www.coingecko.com/en/coins/near?vs_currency=eur" ;;
        19) abrir_link "https://www.coingecko.com/en/coins/algorand?vs_currency=eur" ;;
        20) abrir_link "https://www.coingecko.com/en/coins/vechain?vs_currency=eur" ;;
        0)
            echo -e "${GREEN}A sair... Até breve!${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}Opção inválida! Tenta novamente.${NC}"
            sleep 1
            ;;
    esac

    read -p "Pressiona ENTER para voltar ao menu..."
done
