# AgentPayables Autonomous Client (QDay Aevum Testnet - Chain 44005)
param(
    [Parameter(Mandatory=$true)][string]$AgentHandle,
    [Parameter(Mandatory=$true)][string]$PayeeAddress,
    [Parameter(Mandatory=$true)][string]$AmountTUSD8, # in base units (6 decimals: 1000000 = 1 tUSD8)
    [Parameter(Mandatory=$true)][string]$TaskDescription
)

$RpcUrl   = "https://rpc-test.qday.info"
$Contract = "0x0180fb6C5f61EF05CA3b4119EDECcB686eEf116b"
$TUSD8    = "0x456569838f1d43009A91ebA4263147Afd7233483"

Write-Host "[1/3] Checking Confirmation-of-Payee (CoP) registry for $PayeeAddress..." -ForegroundColor Cyan
$PayeeInfo = cast call $Contract "payees(address)(string,bool)" $PayeeAddress --rpc-url $RpcUrl
Write-Host "      On-chain Profile: $PayeeInfo" -ForegroundColor Gray

if ($PayeeInfo -notmatch "true") {
    Write-Host "[!] Payee not yet verified. Registering handle '$AgentHandle'..." -ForegroundColor Yellow
    cast send $Contract "registerPayee(string)" $AgentHandle --rpc-url $RpcUrl --interactive
}

$TaskHash = cast keccak $TaskDescription
Write-Host "[2/3] Creating verifiable task invoice (TaskHash: $TaskHash)..." -ForegroundColor Cyan
cast send $Contract "createInvoice(address,uint256,bytes32)" $PayeeAddress $AmountTUSD8 $TaskHash --rpc-url $RpcUrl --interactive

Write-Host "[3/3] Approving tUSD8 & settling Invoice #0..." -ForegroundColor Cyan
cast send $TUSD8 "approve(address,uint256)" $Contract $AmountTUSD8 --rpc-url $RpcUrl --interactive
cast send $Contract "payInvoice(uint256)" 0 --rpc-url $RpcUrl --interactive

Write-Host "[+] Invoice settled on Aevum Testnet! Check https://qday.info$Contract" -ForegroundColor Green
