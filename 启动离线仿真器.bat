@echo off
chcp 65001 >nul
title MuJoCo Unitree G1 本地离线服务
start "" "msedge" "http://localhost:8088/robot_sim_offline.html"
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
"$root=(Get-Location).Path;$l=New-Object System.Net.HttpListener;$l.Prefixes.Add('http://localhost:8088/');$l.Start(); ^
$m=@{'.html'='text/html; charset=utf-8';'.js'='application/javascript';'.wasm'='application/wasm';'.data'='application/octet-stream';'.tflite'='application/octet-stream'}; ^
while($l.IsListening){$c=$l.GetContext();$r=$c.Request.Url.LocalPath.TrimStart('/');if(-not $r){$r='robot_sim_offline.html'};$p=Join-Path $root $r; ^
if(Test-Path $p -PathType Leaf){$e=[IO.Path]::GetExtension($p).ToLower();$c.Response.ContentType=if($m.ContainsKey($e)){$m[$e]}else{'application/octet-stream'}; ^
$b=[IO.File]::ReadAllBytes($p);$c.Response.ContentLength64=$b.Length;$c.Response.OutputStream.Write($b,0,$b.Length)}else{$c.Response.StatusCode=404};$c.Response.Close()}"
