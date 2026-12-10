<div align="center">

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=22&duration=2800&pause=700&color=39FF14&center=true&vCenter=true&width=700&lines=root%40obi1web3%3A~%24+cd+qday-aevum-payables;Loading+payables+logic;Validating+flows;Settlement+ready." alt="QDay Aevum Payables" />

</div>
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

## Quickstart
```powershell
.\agent-client\run-agent-payment.ps1 -AgentHandle "obi1web3-agent.qday" -PayeeAddress "0x44a5F86d3d7117702dc3161FcdCbDccEEe3816E1" -AmountTUSD8 "1000000" -TaskDescription "deliverable-audit-v1"
```
