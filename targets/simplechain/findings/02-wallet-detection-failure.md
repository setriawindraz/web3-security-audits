## Wallet Integration Denial of Service (EIP-6963 Failure)

**Context:**
- **Severity:** P2 (High - Denial of Service for non-MetaMask users)
- **Network/Environment:** SimpleChain Testnet, Chain ID: 1913, OS/Tools: MacBook Mid-2012 (Catalina) / Brave, Wallet: Rabby Wallet v0.94.18, Timestamp: 2026-11-28 23:47 (UTC+7)
- **Objective:** Analyze DApp wallet connection flow and multi-provider compatibility.

**Steps to Reproduce:**
1. Install and activate Rabby Wallet (v0.94.18) on Brave browser. Ensure MetaMask is disabled.
2. Open SimpleChain Task Hub (`https://task.simplechain.com`).
3. Click "Connect Wallet".
4. Observe the modal: It only displays "ChainBox" and "MetaMask". Rabby is not listed.
5. Click "MetaMask" to attempt connection (as Rabby injects as an EIP-1193 provider).
6. The DApp incorrectly shows "Install MetaMask Wallet" instead of triggering the Rabby pop-up.

**Expected Behavior:**
DApp should detect Rabby via EIP-6963 (Multi Injected Provider Discovery) or trigger the Rabby extension pop-up when clicking MetaMask.

**Actual Behavior:**
DApp relies solely on legacy `window.ethereum` injection and ignores the EIP-6963 standard. Clicking MetaMask forces a "Please install MetaMask" screen, completely blocking Rabby users from interacting with the protocol.

**Security Impact:** 
This creates an Access Control/Denial of Service (DoS) condition for users utilizing modern multi-provider wallets. By failing to parse EIP-6963, the DApp breaks the user journey and may inadvertently push users toward installing redundant extensions, increasing their local attack surface.

**Evidence:**
- **DevTools/Console Error:** EIP-6963 provider object is not parsed by the DApp.
- **X Thread:** https://x.com/setriawindra_z/status/2126729305019584799
- **Status:** Draft

**Reproducibility:**
3/3 (Always fails)

**Duplicate Check:**
No similar issues found on GitHub/Discord.
