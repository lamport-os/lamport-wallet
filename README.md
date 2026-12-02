<img src="docs/social-preview.png" alt="LAMPORT WALLET" width="100%">

# Lamport Wallet

A terminal Solana wallet for [LAMPORT OS](https://github.com/LamportOS/lamport-os), built on the official [Solana CLI](https://github.com/anza-xyz/agave). See also [Lamport Browser](https://github.com/LamportOS/lamport-browser).

<img width="1280" height="640" alt="image" src="https://github.com/user-attachments/assets/645f691e-5bf0-405e-9da6-bc9452c6068e" />


## Features

- Create a new wallet or import one from a seed phrase (same derivation path as Phantom, `m/44'/501'/0'/0'`)
- Show your address and balance
- Send SOL, with a typed `yes` confirmation before anything is sent
- Switch between Mainnet, Devnet and Testnet
- Devnet airdrop for free test SOL
- `token` command that prints the LAMPORT token contract address

## Install

On any Debian or Ubuntu-based Linux:

```bash
sudo ./install.sh
```

The Solana CLI must also be installed. LAMPORT OS ships it in `/opt/solana`; elsewhere, install it with the official script shown by `install.sh`.

## Run

```bash
lamport-wallet
```

Or open **Lamport Wallet** from the app menu.

## Security

- Your key is stored **unencrypted** at `~/.config/solana/id.json`, the same as the official Solana CLI. Anyone with access to that file controls the funds.
- Write your seed phrase down offline and never share it.
- Use this wallet for small amounts. For larger funds, use a hardware wallet.

## Files

| File | Purpose |
| --- | --- |
| `bin/lamport-wallet` | The wallet menu (bash) |
| `bin/token` | Prints the LAMPORT token contract address |
| `share/lamport-wallet.desktop` | App menu entry |
| `share/wallet.svg` | Desktop app icon |
| `install.sh` | Installer |
| `docs/social-preview.png` | README and social image |
| `docs/icon.png` | LAMPORT mark |
