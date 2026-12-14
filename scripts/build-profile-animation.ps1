param(
    [string]$ImagePath = "assets/profile-offering-laptop.png",
    [string]$OutputPath = "assets/profile-animation.svg"
)

$imageBytes = [System.IO.File]::ReadAllBytes((Resolve-Path $ImagePath))
$imageData = [Convert]::ToBase64String($imageBytes)

$svg = @"
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1536 1024" role="img" aria-label="Phone Wint Tun holding a Myanmar offering arrangement while looking at a laptop">
  <defs>
    <clipPath id="messageClip">
      <rect x="1180" y="78" width="0" height="58">
        <animate attributeName="width" values="0;0;250;250;0" keyTimes="0;.08;.58;.9;1" dur="5s" repeatCount="indefinite"/>
      </rect>
    </clipPath>
  </defs>

  <image width="1536" height="1024" href="data:image/png;base64,$imageData" preserveAspectRatio="xMidYMid meet"/>

  <circle cx="1100" cy="360" r="210" fill="#ffb86c" opacity=".04">
    <animate attributeName="r" values="190;230;190" dur="4.6s" repeatCount="indefinite"/>
    <animate attributeName="opacity" values=".02;.08;.02" dur="4.6s" repeatCount="indefinite"/>
  </circle>
  <circle cx="355" cy="480" r="170" fill="#7ee787" opacity=".03">
    <animate attributeName="r" values="155;195;155" dur="5.4s" repeatCount="indefinite"/>
    <animate attributeName="opacity" values=".02;.06;.02" dur="5.4s" repeatCount="indefinite"/>
  </circle>

  <g font-family="Noto Sans Myanmar, Myanmar Text, sans-serif" font-size="34" font-weight="700">
    <text x="1180" y="120" clip-path="url(#messageClip)" fill="#ffffff" stroke="#17141f" stroke-width="7" paint-order="stroke fill">Error ကင်းပါစေ</text>
    <rect x="1180" y="83" width="4" height="47" rx="2" fill="#ffffff">
      <animate attributeName="x" values="1180;1180;1430;1430;1180" keyTimes="0;.08;.58;.9;1" dur="5s" repeatCount="indefinite"/>
      <animate attributeName="opacity" values="1;.2;1;.2;0" keyTimes="0;.2;.58;.9;1" dur="5s" repeatCount="indefinite"/>
    </rect>
  </g>
</svg>
"@

$resolvedOutput = Join-Path (Get-Location) $OutputPath
[System.IO.File]::WriteAllText($resolvedOutput, $svg, [System.Text.UTF8Encoding]::new($false))
Write-Output "Built $OutputPath"
