#!/bin/bash
set -e
echo "=== MEMULAI SETUP ==="
cd /workspaces/web3-security-audits
export PATH="$PATH:/home/codespace/.foundry/bin"

# 0. Cek & Install Foundry
if ! command -v forge &> /dev/null; then
    echo "[*] Foundry belum terinstall. Menginstall..."
    curl -L https://foundry.paradigm.xyz | bash
    ~/.foundry/bin/foundryup
    export PATH="$PATH:/home/codespace/.foundry/bin"
fi

# 1. Clone DVT & Submodules
if [ ! -d "/workspaces/damn-vulnerable-defi" ]; then
    echo "[*] Folder DVT belum ada. Meng-clone dari GitHub..."
    git clone https://github.com/tinchoabbate/damn-vulnerable-defi.git /workspaces/damn-vulnerable-defi
    cd /workspaces/damn-vulnerable-defi
    git submodule update --init --recursive
fi

# 2. Buat Project SideEntrance
if [ ! -d "/workspaces/sideentrance" ]; then
    echo "[*] Project SideEntrance belum ada. Membuat project baru..."
    forge init /workspaces/sideentrance --no-git --no-commit
    cd /workspaces/sideentrance
    
    cp /workspaces/damn-vulnerable-defi/src/side-entrance/SideEntranceLenderPool.sol src/
    cp /workspaces/damn-vulnerable-defi/src/DamnValuableToken.sol src/
    cp /workspaces/damn-vulnerable-defi/test/side-entrance/SideEntrance.t.sol test/
    rm -f test/Counter.t.sol
    
    cp -r /workspaces/damn-vulnerable-defi/lib/solady lib/
    cp -r /workspaces/damn-vulnerable-defi/lib/solmate lib/
    
    sed -i 's|../../src/side-entrance/SideEntranceLenderPool.sol|../src/SideEntranceLenderPool.sol|g' test/SideEntrance.t.sol
    sed -i 's|./DamnValuableToken.sol|../DamnValuableToken.sol|g' src/SideEntranceLenderPool.sol
    
    cat > remappings.txt << 'REMAP'
forge-std/=lib/forge-std/src/
solmate/=lib/solmate/src/
solady/=lib/solady/src/
REMAP
fi

cd /workspaces/sideentrance
echo "=== SETUP OK ==="