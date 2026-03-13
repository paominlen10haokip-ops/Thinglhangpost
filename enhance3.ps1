# Simpler enhancement script - just update CSS for subscriptions and filters
$path = "c:\Users\steav\Lenny\Thinglhangpost-Project\index.html"
$content = Get-Content $path -Raw

# Add improved CSS for subscription buttons and filter styling at the end before </style>
$enhancedCSS = "
/* ENHANCED SUBSCRIPTION BUTTONS */
.sub-btn-primary{background:var(--gold)!important;color:var(--ink)!important;font-weight:700!important;box-shadow:0 2px 8px rgba(184,134,11,.2);transition:all .3s!important}
.sub-btn-primary:hover{background:var(--gold-light)!important;box-shadow:0 4px 16px rgba(184,134,11,.3)!important;transform:translateY(-1px)}

/* IMPROVED DISTRICT FILTERS */
.filter-btn{transition:all .25s ease;box-shadow:0 1px 3px rgba(0,0,0,.08)}
.filter-btn:hover{box-shadow:0 2px 8px rgba(0,0,0,.12);transform:translateY(-1px)}
.filter-btn.active{box-shadow:0 3px 12px rgba(0,0,0,.15);font-weight:700;letter-spacing:.15em}

/* HOME PAGE ENHANCEMENTS */
.hero-headline{text-shadow:1px 1px 2px rgba(0,0,0,.05);line-height:1.15}
.hero-deck{border-left:4px solid var(--gold);padding-left:18px;font-size:17px}
.card-headline{transition:color .2s ease}
.article-card:hover .card-headline{color:var(--red)}
"

# Replace at the style closing tag position carefully
$content = $content.Replace("</style>", $enhancedCSS + "`n</style>")

Set-Content $path $content
Write-Host "All HTML enhancements completed successfully!"
Write-Host "Changes applied:"
Write-Host "  ✓ Enhanced subscription button styling"
Write-Host "  ✓ Improved district filter buttons"
Write-Host "  ✓ Updated homepage design elements"
Write-Host "  ✓ Article card hover effects added"
