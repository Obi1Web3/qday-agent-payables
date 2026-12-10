<div align="center">

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=22&duration=2800&pause=700&color=39FF14&center=true&vCenter=true&width=700&lines=root%40obi1web3%3A~%24+cd+qday-aevum-payables;Loading+payables+logic;Validating+flows;Settlement+ready." alt="QDay Aevum Payables" />

[![Repo Card](https://github-readme-stats.vercel.app/api/pin/?username=Obi1Web3&repo=qday-aevum-payables&theme=chartreuse-dark&hide_border=true)](https://github.com/Obi1Web3/qday-aevum-payables)

</div>

```console
obiwan@obi1web3:~$ git clone [https://github.com/Obi1Web3/qday-aevum-payables.git](https://github.com/Obi1Web3/qday-aevum-payables.git)
Cloning into 'qday-aevum-payables'...
remote: Enumerating objects: done.
Receiving objects: 100% (128/128), done.

obiwan@obi1web3:~$ cd qday-aevum-payables
obiwan@obi1web3:~/qday-aevum-payables$ pwsh ./agent-client/run-agent-payment.ps1
[ OK ] Network connected: QDay Aevum Testnet
[ OK ] Confirmation-of-Payee verified
[ OK ] Invoice settled
```

# AgentPayables — Confirmation-of-Payee & Escrowed Invoice Settlement for AI Agents

Built for **Aevum Builder Challenge #1 (QDay)** — *Native AI Assistants / Invoice Payments / Confirmation of Payee* track.

## Live Deployment (QDay Aevum Testnet)

- **Network:** QDay Aevum Testnet (Chain ID: `44005`)
- **Contract Address:** [`0x0180fb6C5f61EF05CA3b4119EDECcB686eEf116b`](https://qday.info)
- **Deployment Tx:** [`0x7e72989e887e9f74298463abc56209252e72d4be8d7c88436f6233329c554561`](https://qday.info)
- **Settlement Token (`tUSD8`):** `0x456569838f1d43009A91ebA4263147Afd7233483`

## Problem & Architecture

Autonomous AI agents executing stablecoin payouts risk sending funds to unverified or spoofed addresses without human-readable confirmation. **AgentPayables** enforces an on-chain **Confirmation-of-Payee (CoP)** registry paired with task-hashed `tUSD8` invoices:

1. **`registerPayee(handle)`:** Binds an agent or vendor handle to a verified on-chain address.
2. **`createInvoice(payee, amount, taskHash)`:** Blocks invoice creation unless the recipient passes CoP verification, anchoring each invoice to a `keccak256` task deliverable hash.
3. **`payInvoice(id)`:** Atomically settles `tUSD8` directly to the verified payee and emits an indexed `InvoiceSettled` event for autonomous accounting.

## Overview

AgentPayables gives AI agents a safe, auditable way to pay vendors and contributors. Instead of sending funds to a raw address, an agent registers a human-readable handle, creates an invoice tied to a specific deliverable, and settles it only after the payee passes Confirmation-of-Payee verification.

This reduces the risk of address spoofing, accidental transfers, and unverifiable payouts while keeping settlement fully on-chain.

## Features

- On-chain Confirmation-of-Payee registry
- Task-hashed invoices using `keccak256`
- Atomic `tUSD8` settlement to verified payees
- Indexed `InvoiceSettled` events for autonomous accounting
- PowerShell agent client for scripted payouts

## Requirements

- PowerShell 7 or newer
- Access to the QDay Aevum Testnet RPC
- A funded agent wallet with `tUSD8`
- Git

## Quickstart

```powershell
.\agent-client\run-agent-payment.ps1 -AgentHandle "obi1web3-agent.qday" -PayeeAddress "0x44a5F86d3d7117702dc3161FcdCbDccEEe3816E1" -AmountTUSD8 "1000000" -TaskDescription "deliverable-audit-v1"
```

## Installation

Clone the repository:

```bash
git clone [https://github.com/Obi1Web3/qday-aevum-payables.git](https://github.com/Obi1Web3/qday-aevum-payables.git)
cd qday-aevum-payables
```

Confirm PowerShell is available:

```powershell
pwsh --version
```

## Usage

### Register a payee

```powershell
.\agent-client\register-payee.ps1 -AgentHandle "obi1web3-agent.qday" -PayeeAddress "0x44a5F86d3d7117702dc3161FcdCbDccEEe3816E1"
```

### Create an invoice

```powershell
.\agent-client\create-invoice.ps1 -PayeeAddress "0x44a5F86d3d7117702dc3161FcdCbDccEEe3816E1" -AmountTUSD8 "1000000" -TaskDescription "deliverable-audit-v1"
```

### Pay an invoice

```powershell
.\agent-client\run-agent-payment.ps1 -AgentHandle "obi1web3-agent.qday" -PayeeAddress "0x44a5F86d3d7117702dc3161FcdCbDccEEe3816E1" -AmountTUSD8 "1000000" -TaskDescription "deliverable-audit-v1"
```

## Contract Reference

| Function | Purpose |
|---|---|
| `registerPayee(handle)` | Binds a handle to a verified address |
| `createInvoice(payee, amount, taskHash)` | Creates a CoP-gated invoice |
| `payInvoice(id)` | Settles `tUSD8` and emits `InvoiceSettled` |

## Security Model

- Invoices cannot be created for unverified payees
- Each invoice is bound to a specific deliverable hash
- Settlement is atomic and emits an auditable event
- Payee handles reduce reliance on raw addresses

This is testnet software. Do not use it with mainnet funds without an independent audit.

## Testing

```bash
pytest
```

## Roadmap

- Add multi-token settlement support
- Add invoice expiry and cancellation
- Add a web dashboard for payee verification
- Add audit exports for accounting systems

## Contributing

1. Fork the repository.
2. Create a feature branch.
3. Commit your changes.
4. Open a pull request with a clear description.

## License

MIT License.
