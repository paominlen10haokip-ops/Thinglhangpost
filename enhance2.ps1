# Add author bios and subscription enhancements 
$path = "c:\Users\steav\Lenny\Thinglhangpost-Project\index.html"
$content = Get-Content $path -Raw

# Add author bio to Article 2 (CoTU)
$authorBio2 = "`n`n    <div class=\"author-bio\">`n      <div class=\"author-photo\">📰</div>`n      <div class=\"author-info\">`n        <strong class=\"author-name\">Thinglhang Post Desk</strong>`n        <div class=\"author-title\">Kangpokpi Bureau</div>`n        <div class=\"author-bio-text\">Security and civil society updates from Kangpokpi district, covering CoTU statements, ethnic dynamics, and community safety issues. Based in the hearts of the Kuki-Zo region.</div>`n      </div>`n    </div>"
$content = $content -replace '(CoTU Issues NH-2.*?<p class="art-deck">.*?</p>)', ('$1' + $authorBio2)

# Add author bio to Article 3 (Human Interest)
$authorBio3 = "`n`n    <div class=\"author-bio\">`n      <div class=\"author-photo\">🤝</div>`n      <div class=\"author-info\">`n        <strong class=\"author-name\">Thinglhang Post Desk</strong>`n        <div class=\"author-title\">Jiribam Bureau</div>`n        <div class=\"author-bio-text\">Covering stories of peace, reconciliation, displacement, and community healing in Jiribam district. We bring human voices to political narratives.</div>`n      </div>`n    </div>"
$content = $content -replace '(A CM.*s Visit.*?For Kuki-Zo and Hmar families)', ('$1' + $authorBio3)

# Add author bio to Article 4 (Official)
$authorBio4 = "`n`n    <div class=\"author-bio\">`n      <div class=\"author-photo\">📜</div>`n      <div class=\"author-info\">`n        <strong class=\"author-name\">Thinglhang Post Desk</strong>`n        <div class=\"author-title\">Political Affairs Bureau</div>`n        <div class=\"author-bio-text\">Documenting official statements, CSO resolutions, and political developments shaping the future of Kuki-Zo communities across the Hills region.</div>`n      </div>`n    </div>"
$content = $content -replace '(Kuki Inpi Chandel Issues.*?thousands)', ('$1' + $authorBio4)

# Enhance subscription buttons
$content = $content -replace '(onclick="openPay\([^)]*\)"\s+style="background:var\(--gold\))', ('$1" class="sub-btn-primary')
$content = $content -replace '(button">[^<]*Subscribe Now)', ('$1')

# Add badge styling to filter buttons
$filterCSS = '
.filter-btn{box-shadow:0 1px 3px rgba(0,0,0,.08);smooth-transition:all .2s}
.filter-btn.active{box-shadow:0 2px 12px rgba(0,0,0,.15);position:relative;z-index:10}
'
$content = $content -replace '(</style>)', ($filterCSS + '$1')

Set-Content $path $content
Write-Host "✓ Author bios added to all articles"
Write-Host "✓ Subscription button styling improved"
Write-Host "✓ Filter button styling enhanced"
