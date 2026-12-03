#!/bin/bash
set -e
echo "=== MEMULAI SETUP ==="
cd "$(dirname "$0")"

# 0. Cek & Install Foundry
if ! command -v forge &> /dev/null; then
    echo "[*] Foundry belum terinstall. Menginstall..."
    curl -L https://foundry.paradigm.xyz | bash
    ~/.foundry/bin/foundryup
fi

# 1. Clone DVT & Submodules (pakai path relatif)
if [ ! -d "targets/damn-vulnerable-defi" ]; then
    echo "[*] Folder DVT belum ada. Meng-clone dari GitHub..."
    mkdir -p targets
    git clone https://github.com/tinchoabbate/damn-vulnerable-defi.git targets/damn-vulnerable-defi
    cd targets/damn-vulnerable-defi
    git submodule update --init --recursive
    cd ../..
fi

# 2. Buat Project SideEntrance
if [ ! -d "targets/sideentrance" ]; then
    echo "[*] Project SideEntrance belum ada. Membuat project baru..."
    forge init targets/sideentrance --no-git --no-commit
    cd targets/sideentrance

    cp ../damn-vulnerable-defi/src/side-entrance/SideEntranceLenderPool.sol src/
    cp ../damn-vulnerable-defi/src/DamnValuableToken.sol src/
    cp ../damn-vulnerable-defi/test/side-entrance/SideEntrance.t.sol test/
    rm -f test/Counter.t.sol

    cp -r ../damn-vulnerable-defi/lib/solady lib/
    cp -r ../damn-vulnerable-defi/lib/solmate lib/

    # Fix import paths (macOS BSD sed butuh -i '')
    sed -i '' 's|../../src/side-entrance/SideEntranceLenderPool.sol|../src/SideEntranceLenderPool.sol|g' test/SideEntrance.t.sol
    sed -i '' 's|./DamnValuableToken.sol|../DamnValuableToken.sol|g' src/SideEntranceLenderPool.sol

    cat > remappings.txt << 'REMAP'
forge-std/=lib/forge-std/src/
solmate/=lib/solmate/src/
solady/=lib/solady/src/
REMAP
    cd ../..
fi

echo "=== SETUP OK ==="
