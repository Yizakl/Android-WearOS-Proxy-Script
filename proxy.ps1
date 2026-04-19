# Android Wear Proxy Script (Pure ASCII & Portable Version)
param(
    [int]$Port = 0,
    [string]$Mode = ""
)

$lang = [System.Globalization.CultureInfo]::CurrentUICulture.Name
if ($lang -match "^zh-CN") {
    $isChinese = $true
    $isTraditional = $false
} elseif ($lang -match "^zh-TW|^zh-HK|^zh-MO") {
    $isChinese = $true
    $isTraditional = $true
} else {
    $isChinese = $false
    $isTraditional = $false
}

if ($isChinese) {
    if ($isTraditional) {
        $msgMode = "連線模式"
        $msgEthernet = "乙太網路（直接連接）"
        $msgWireless = "無線代理"
        $msgReverse = "ADB反向代理"
        $msgSelectMode = "選擇模式 (1/2/3)"
        $msgPort = "連接埠"
        $msgEnterPort = "輸入連接埠 (預設: {0}):"
        $msgInvalidPort = "[!] 連接埠必須是數字"
        $msgADBNotFound = "未找到 ADB，正在下載..."
        $msgADBDownloading = "下載 ADB 平台工具..."
        $msgADBDownloaded = "ADB 已下載並準備就緒"
        $msgADBInstallFailed = "[!] ADB 安裝失敗: {0}"
        $msgDeviceCheck = "--- ADB 連線檢查 ---"
        $msgNoDevice = "[!] 未找到裝置，請檢查 ADB 連線"
        $msgPressEnter = "按 Enter 離開"
        $msgSetupProxy = "--- 設定代理 ---"
        $msgStep1Reverse = "設定 ADB 反向代理 tcp:{0}..."
        $msgStep1Wireless = "設定無線代理: {0}..."
        $msgStep2Wireless = "設定無線代理: {0}..."
        $msgStepOpt = "優化連線檢測..."
        $msgProxyActive = ">>> 代理已啟用 <<<"
        $msgProxyAddr = "代理地址: {0}"
        $msgModeLabel = "模式: {0}"
        $msgPressEnterClear = "按 Enter 清除代理並離開"
        $msgCleanup = "--- 清理中 ---"
        $msgRefreshWifi = "重新整理 WiFi..."
        $msgDone = "完成。裝置已恢復直接連線。"
        $msgADBCheck = "正在檢查 ADB 連線..."
        $msgConnected = ">>> 裝置已連接 <<<"
        $msgEthernetTip = "乙太網路模式：直接連接電腦網路"
        $msgEthernetMode = "乙太網路模式：手表直接使用電腦網路"
        $msgEthernetStep1 = "[1/3] 設定 ADB 反向網路連接..."
        $msgEthernetStep2 = "[2/3] 設定網路路由..."
        $msgEthernetStep3 = "[3/3] 優化網路連接..."
    } else {
        $msgMode = "连接模式"
        $msgEthernet = "以太网（直接连接）"
        $msgWireless = "无线代理"
        $msgReverse = "ADB反向代理"
        $msgSelectMode = "选择模式 (1/2/3)"
        $msgPort = "端口"
        $msgEnterPort = "输入端口 (默认: {0}):"
        $msgInvalidPort = "[!] 端口必须是数字"
        $msgADBNotFound = "未找到 ADB，正在下载..."
        $msgADBDownloading = "下载 ADB 平台工具..."
        $msgADBDownloaded = "ADB 已下载并准备就绪"
        $msgADBInstallFailed = "[!] ADB 安装失败: {0}"
        $msgDeviceCheck = "--- ADB 连接检查 ---"
        $msgNoDevice = "[!] 未找到设备，请检查 ADB 连接"
        $msgPressEnter = "按 Enter 退出"
        $msgSetupProxy = "--- 设置代理 ---"
        $msgStep1Reverse = "设置 ADB 反向代理 tcp:{0}..."
        $msgStep1Wireless = "设置无线代理: {0}..."
        $msgStep2Wireless = "设置无线代理: {0}..."
        $msgStepOpt = "优化连接检测..."
        $msgProxyActive = ">>> 代理已激活 <<<"
        $msgProxyAddr = "代理地址: {0}"
        $msgModeLabel = "模式: {0}"
        $msgPressEnterClear = "按 Enter 清除代理并退出"
        $msgCleanup = "--- 清理中 ---"
        $msgRefreshWifi = "刷新 WiFi..."
        $msgDone = "完成。设备已恢复直接连接。"
        $msgADBCheck = "正在检查 ADB 连接..."
        $msgConnected = ">>> 设备已连接 <<<"
        $msgEthernetTip = "以太网模式：直接连接电脑网络"
        $msgEthernetMode = "以太网模式：手表直接使用电脑网络"
        $msgEthernetStep1 = "[1/3] 设置 ADB 反向网络连接..."
        $msgEthernetStep2 = "[2/3] 设置网络路由..."
        $msgEthernetStep3 = "[3/3] 优化网络连接..."
    }
} else {
    $msgMode = "Connection Mode"
    $msgEthernet = "Ethernet (Direct Connection)"
    $msgWireless = "Wireless Proxy"
    $msgReverse = "ADB Reverse Proxy"
    $msgSelectMode = "Select mode (1/2/3)"
    $msgPort = "Port"
    $msgEnterPort = "Enter port (default: {0}):"
    $msgInvalidPort = "[!] Port must be a number"
    $msgADBNotFound = "ADB not found, downloading..."
    $msgADBDownloading = "Downloading ADB platform tools..."
    $msgADBDownloaded = "ADB downloaded and ready"
    $msgADBInstallFailed = "[!] ADB installation failed: {0}"
    $msgDeviceCheck = "--- ADB Connection Check ---"
    $msgNoDevice = "[!] No device found. Check ADB connection."
    $msgPressEnter = "Press Enter to exit"
    $msgSetupProxy = "--- Setting up Proxy ---"
    $msgStep1Reverse = "Setting ADB reverse tcp:{0}..."
    $msgStep1Wireless = "Setting wireless proxy: {0}..."
    $msgStep2Wireless = "Setting wireless proxy: {0}..."
    $msgStepOpt = "Optimizing connection check..."
    $msgProxyActive = ">>> PROXY ACTIVE <<<"
    $msgProxyAddr = "Proxy Address: {0}"
    $msgModeLabel = "Mode: {0}"
    $msgPressEnterClear = "Press ENTER to CLEAR proxy and EXIT."
    $msgCleanup = "--- Cleaning Up ---"
    $msgRefreshWifi = "Refreshing WiFi stack..."
    $msgDone = "Done. Device is back to direct connection."
    $msgADBCheck = "Checking ADB connection..."
    $msgConnected = ">>> DEVICE CONNECTED <<<"
    $msgEthernetTip = "Ethernet mode: Direct connection to computer network"
    $msgEthernetMode = "Ethernet mode: Watch uses computer network directly"
    $msgEthernetStep1 = "[1/3] Setting ADB reverse network connection..."
    $msgEthernetStep2 = "[2/3] Setting network routing..."
    $msgEthernetStep3 = "[3/3] Optimizing network connection..."
}

$scriptPath = $PSScriptRoot
if ($scriptPath -eq "") { $scriptPath = (Get-Location).Path }

function Test-ADB {
    $adbCmd = Get-Command adb -ErrorAction SilentlyContinue
    if ($adbCmd) { return $true }
    $localAdb = Join-Path $scriptPath "adb.exe"
    if (Test-Path $localAdb) { return $true }
    return $false
}

function Install-ADB {
    Write-Host $msgADBNotFound -ForegroundColor Yellow
    Write-Host $msgADBDownloading

    $tempZip = Join-Path $env:TEMP "adb-tools.zip"
    $extractPath = $scriptPath

    try {
        $ProgressPreference = 'SilentlyContinue'
        Invoke-WebRequest -Uri "https://dl.google.com/android/repository/platform-tools-latest-windows.zip" -OutFile $tempZip -UseBasicParsing
        Expand-Archive -Path $tempZip -DestinationPath $extractPath -Force
        Remove-Item $tempZip -Force

        $downloadedAdb = Join-Path $extractPath "platform-tools\adb.exe"
        if (Test-Path $downloadedAdb) {
            Copy-Item $downloadedAdb -Destination $extractPath -Force
            Remove-Item (Join-Path $extractPath "platform-tools") -Recurse -Force
            Write-Host $msgADBDownloaded -ForegroundColor Green
            return $true
        }
    } catch {
        Write-Host ($msgADBInstallFailed -f $_.Exception.Message) -ForegroundColor Red
        exit
    }
    return $false
}

if (-not (Test-ADB)) {
    Install-ADB
}

if ($Mode -eq "") {
    Write-Host "=== $msgMode ===" -ForegroundColor Cyan
    Write-Host "1. $msgEthernet" -ForegroundColor Yellow
    Write-Host "2. $msgWireless" -ForegroundColor Yellow
    Write-Host "3. $msgReverse" -ForegroundColor Yellow
    $choice = Read-Host $msgSelectMode

    if ($choice -eq "1") {
        $Mode = "ethernet"
    } elseif ($choice -eq "2") {
        $Mode = "wireless"
    } else {
        $Mode = "reverse"
    }
}

if ($Mode -ne "ethernet") {
    if ($Port -eq 0) {
        Write-Host "=== $msgPort ===" -ForegroundColor Cyan
        $portInput = Read-Host ($msgEnterPort -f "7897")
        if ($portInput -ne "") {
            if ($portInput -match "^\d+$") {
                $Port = [int]$portInput
            } else {
                Write-Host $msgInvalidPort -ForegroundColor Red
                exit
            }
        } else {
            $Port = 7897
        }
    }
    $ProxyAddr = "127.0.0.1:$Port"
}

Write-Host $msgDeviceCheck -ForegroundColor Cyan
Write-Host $msgADBCheck
$devices = ./adb devices
$devices

if ($devices.Count -lt 2) {
    Write-Host $msgNoDevice -ForegroundColor Red
    Read-Host $msgPressEnter
    exit
}

if ($Mode -eq "ethernet") {
    $ethernetPort = 5555
    
    Write-Host "=== $msgEthernetMode ===" -ForegroundColor Cyan
    
    Write-Host $msgEthernetStep1
    Write-Host "Setting ADB reverse for network: tcp:$ethernetPort"
    ./adb reverse tcp:$ethernetPort tcp:$ethernetPort
    
    Write-Host $msgEthernetStep2
    Write-Host "Configuring network settings..."
    ./adb shell settings put global http_proxy 127.0.0.1:$ethernetPort
    ./adb shell settings put global global_http_proxy_host 127.0.0.1
    ./adb shell settings put global global_http_proxy_port $ethernetPort
    
    Write-Host $msgEthernetStep3
    Write-Host "Optimizing network configuration..."
    ./adb shell settings put global captive_portal_http_url http://connectivitycheck.platform.hicloud.com/generate_204
    ./adb shell settings put global captive_portal_https_url https://connectivitycheck.platform.hicloud.com/generate_204
    
    Write-Host ""
    Write-Host $msgConnected -ForegroundColor Green
    Write-Host $msgEthernetMode -ForegroundColor White
    Write-Host "Network Port: 127.0.0.1:$ethernetPort" -ForegroundColor White
    Write-Host "Watch is now using computer's network directly" -ForegroundColor White
    Write-Host $msgPressEnterClear -ForegroundColor Cyan

    Read-Host

    Write-Host $msgCleanup -ForegroundColor Yellow
    Write-Host "Removing network settings..."
    ./adb shell settings delete global http_proxy
    ./adb shell settings delete global global_http_proxy_host
    ./adb shell settings delete global global_http_proxy_port
    ./adb reverse --remove-all
    
    Write-Host $msgRefreshWifi
    ./adb shell svc wifi disable
    Start-Sleep -Seconds 1
    ./adb shell svc wifi enable

    Write-Host $msgDone -ForegroundColor Green
    Start-Sleep -Seconds 2
    exit
}

Write-Host $msgSetupProxy -ForegroundColor Cyan

if ($Mode -eq "wireless") {
    Write-Host ($msgStep1Wireless -f $ProxyAddr)
    ./adb shell settings put global http_proxy $ProxyAddr
    ./adb shell settings put global global_http_proxy_host 127.0.0.1
    ./adb shell settings put global global_http_proxy_port $Port

    Write-Host $msgStepOpt
    ./adb shell settings put global captive_portal_http_url http://connectivitycheck.platform.hicloud.com/generate_204
    ./adb shell settings put global captive_portal_https_url https://connectivitycheck.platform.hicloud.com/generate_204
} else {
    Write-Host ($msgStep1Reverse -f $Port)
    ./adb reverse tcp:$Port tcp:$Port

    Write-Host ($msgStep2Wireless -f $ProxyAddr)
    ./adb shell settings put global http_proxy $ProxyAddr
    ./adb shell settings put global global_http_proxy_host 127.0.0.1
    ./adb shell settings put global global_http_proxy_port $Port

    Write-Host $msgStepOpt
    ./adb shell settings put global captive_portal_http_url http://connectivitycheck.platform.hicloud.com/generate_204
    ./adb shell settings put global captive_portal_https_url https://connectivitycheck.platform.hicloud.com/generate_204
}

Write-Host ""
Write-Host $msgProxyActive -ForegroundColor Green
Write-Host ($msgProxyAddr -f $ProxyAddr) -ForegroundColor White
$modeName = if ($Mode -eq "wireless") { $msgWireless } else { $msgReverse }
Write-Host ($msgModeLabel -f $modeName) -ForegroundColor White
Write-Host $msgPressEnterClear -ForegroundColor Cyan

Read-Host

Write-Host $msgCleanup -ForegroundColor Yellow
./adb shell settings delete global http_proxy
./adb shell settings delete global global_http_proxy_host
./adb shell settings delete global global_http_proxy_port

if ($Mode -eq "reverse") {
    ./adb reverse --remove-all
}

Write-Host $msgRefreshWifi
./adb shell svc wifi disable
Start-Sleep -Seconds 1
./adb shell svc wifi enable

Write-Host $msgDone -ForegroundColor Green
Start-Sleep -Seconds 2
