#!/bin/bash
#
# ProPilkki2 Wine launcher for Flatpak
# Lataa ja asentaa pelin automaattisesti ensimmäisellä käynnistyksellä.
#

set -euo pipefail

PP2_DOWNLOAD_URL="http://propilkki.ddns.net/propilkki2/download/PP2_download.php?id=0"
WINEPREFIX="${WINEPREFIX:-/var/data/wine}"
PP2_INSTALL_DIR="${WINEPREFIX}/drive_c/ProPilkki2"
PP2_EXE="${PP2_INSTALL_DIR}/ProPilkki2.exe"
PP2_SETUP="/var/data/PP2setup.exe"

export WINEPREFIX
export WINEDLLOVERRIDES="${WINEDLLOVERRIDES:-mscoree=d;mshtml=d}"
export WINEDEBUG="${WINEDEBUG:--all}"

# Alusta Wine prefix jos ei ole olemassa
init_wine_prefix() {
    if [ ! -d "${WINEPREFIX}" ]; then
        echo "Alustetaan Wine-ympäristöä..."
        wineboot --init
        # Odota Wine-alustuksen valmistumista
        wineserver --wait
    fi
}

# Lataa installer
download_installer() {
    echo "Ladataan Pro Pilkki 2 -asennusohjelmaa..."
    echo "Tämä voi kestää muutaman minuutin riippuen verkkoyhteydestä."

    if ! wget -q --show-progress -O "${PP2_SETUP}" "${PP2_DOWNLOAD_URL}"; then
        echo "VIRHE: Installerin lataus epäonnistui."
        echo "Tarkista verkkoyhteytesi ja yritä uudelleen."
        rm -f "${PP2_SETUP}"
        exit 1
    fi
}

# Asenna peli hiljaisesti
install_game() {
    echo "Asennetaan Pro Pilkki 2..."

    # Luo asennuskansio valmiiksi
    mkdir -p "${PP2_INSTALL_DIR}"

    # Suorita NSIS-installer hiljaisesti oikeaan kansioon
    wine "${PP2_SETUP}" /S /D="C:\\ProPilkki2"

    # Odota asennuksen valmistumista
    wineserver --wait

    # Siivoa installer
    rm -f "${PP2_SETUP}"

    if [ -f "${PP2_EXE}" ]; then
        echo "Pro Pilkki 2 asennettu onnistuneesti!"
    else
        echo "VAROITUS: Asennuksessa saattoi olla ongelma."
        echo "Yritetään käynnistää peli silti..."
    fi
}

# Käynnistä peli
launch_game() {
    echo "Käynnistetään Pro Pilkki 2..."
    cd "${PP2_INSTALL_DIR}"
    wine "${PP2_EXE}" "$@"
    wineserver --wait
}

# Pääohjelma
main() {
    init_wine_prefix

    # Asenna peli jos sitä ei ole
    if [ ! -f "${PP2_EXE}" ]; then
        download_installer
        install_game
    fi

    launch_game "$@"
}

main "$@"
