# MuJoCo Unitree G1 离线依赖抓取脚本 (纯 Windows PowerShell)
$ErrorActionPreference = "Stop"
$libs = Join-Path $PSScriptRoot "libs"
$mpDir = Join-Path $libs "mediapipe"
New-Item -ItemType Directory -Force -Path $libs, $mpDir | Out-Null

$baseFiles = @{
    "three.min.js"  = "https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"
    "cannon.min.js" = "https://cdnjs.cloudflare.com/ajax/libs/cannon.js/0.6.2/cannon.min.js"
    "tailwind.js"   = "https://cdn.tailwindcss.com"
}
foreach ($kv in $baseFiles.GetEnumerator()) {
    Invoke-WebRequest -Uri $kv.Value -OutFile (Join-Path $libs $kv.Key) -UseBasicParsing
}
$mpFiles = @("hands.js","hands_solution_packed_assets.data","hands_solution_packed_assets_loader.js","hands_solution_simd_wasm_bin.js","hands_solution_simd_wasm_bin.wasm","hands_solution_wasm_bin.js","hands_solution_wasm_bin.wasm","hand_landmark_lite.tflite","hand_landmark_full.tflite")
foreach ($f in $mpFiles) {
    try { Invoke-WebRequest -Uri "https://cdn.jsdelivr.net/npm/@mediapipe/hands/$f" -OutFile (Join-Path $mpDir $f) -UseBasicParsing } catch {}
}
$src = if (Test-Path (Join-Path $PSScriptRoot "index.html")) { Join-Path $PSScriptRoot "index.html" } elseif (Test-Path (Join-Path $PSScriptRoot "robot_sim_studio.html")) { Join-Path $PSScriptRoot "robot_sim_studio.html" } else { Write-Host "请先将本页保存为 index.html 或 robot_sim_studio.html" -ForegroundColor Red; Pause; exit 1 }
$html = (Get-Content -Raw -Encoding UTF8 $src).Replace("https://cdn.tailwindcss.com","./libs/tailwind.js").Replace("https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js","./libs/three.min.js").Replace("https://cdnjs.cloudflare.com/ajax/libs/cannon.js/0.6.2/cannon.min.js","./libs/cannon.min.js").Replace("https://cdn.jsdelivr.net/npm/@mediapipe/hands/hands.js","./libs/mediapipe/hands.js").Replace("https://cdn.jsdelivr.net/npm/@mediapipe/hands/","./libs/mediapipe/")
Set-Content -Path (Join-Path $PSScriptRoot "robot_sim_offline.html") -Value $html -Encoding UTF8
Write-Host "离线版 robot_sim_offline.html 已生成！" -ForegroundColor Green
Pause
