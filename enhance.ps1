# Enhancement script for Thinglhang Post HTML
$path = "c:\Users\steav\Lenny\Thinglhangpost-Project\index.html"
$content = Get-Content $path -Raw

# CSS for author bios
$authorBiosCSS = @"
/* AUTHOR BIOS */
.author-bio{display:flex;gap:14px;border:1px solid var(--border);border-left:4px solid var(--gold);background:var(--gold-pale);padding:18px;margin:26px 0;border-radius:2px}
.author-photo{width:70px;height:70px;border-radius:50%;background:linear-gradient(135deg,var(--gold),var(--red));flex-shrink:0;display:flex;align-items:center;justify-content:center;font-size:32px;color:white}
.author-info{flex:1}
.author-name{font-family:'Playfair Display',serif;font-size:16px;font-weight:700;color:var(--ink);margin-bottom:4px}
.author-title{font-family:'DM Sans',sans-serif;font-size:11px;font-weight:600;letter-spacing:.1em;text-transform:uppercase;color:var(--gold);margin-bottom:6px}
.author-bio-text{font-family:'DM Sans',sans-serif;font-size:12px;color:var(--muted);line-height:1.5}

/* MOST SAVED SECTION */
.most-saved{background:var(--paper-dark);padding:48px 0;border-top:1px solid var(--border);border-bottom:1px solid var(--border)}
.most-saved-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:1px;background:var(--border);border:1px solid var(--border)}
.most-saved-card{background:var(--card-bg);padding:20px 18px;cursor:pointer;transition:all .3s;position:relative}
.most-saved-card::before{content:'';position:absolute;top:0;left:0;width:4px;height:100%;background:var(--gold);transform:scaleY(0);transition:transform .3s;transform-origin:bottom}
.most-saved-card:hover{background:var(--paper-dark)}
.most-saved-card:hover::before{transform:scaleY(1)}
.most-saved-meta{font-family:'DM Sans',sans-serif;font-size:9px;font-weight:600;letter-spacing:.2em;text-transform:uppercase;color:white;background:var(--red);display:inline-block;padding:3px 8px;margin-bottom:10px}
.most-saved-title{font-family:'Playfair Display',serif;font-size:15px;font-weight:700;color:var(--ink);line-height:1.25;margin-bottom:10px}
.most-saved-saves{font-family:'DM Sans',sans-serif;font-size:11px;color:var(--muted)}

/* ARTICLE CARD IMAGES */
.card-image{width:100%;height:160px;background:linear-gradient(135deg,var(--gold),var(--red));display:flex;align-items:center;justify-content:center;font-size:48px;margin:-28px -24px 16px;color:white;font-weight:700}

@media(max-width:900px){.most-saved-grid{grid-template-columns:repeat(2,1fr)}}
@media(max-width:600px){.most-saved-grid{grid-template-columns:1fr}}
"@

# Add the CSS before </style>
$updated = $content -replace '</style>', ($authorBiosCSS + "`n</style>")

# Add author bio section to article-itlf
$authorBioHTML = @"
    <div class="author-bio">
      <div class="author-photo">📰</div>
      <div class="author-info">
        <strong class="author-name">Thinglhang Post Desk</strong>
        <div class="author-title">Lamka Bureau</div>
        <div class="author-bio-text">The Thinglhang Post newsroom team covers CSO developments, political updates, and regional issues affecting the Kuki-Zo community. Based in Churachandpur, we prioritize dignity, accuracy, and community voice.</div>
      </div>
    </div>
"@

$updated = $updated -replace '(Thinglhang Post Desk.*Kuki Inpi</p>)', ('$1' + $authorBioHTML)

# Add Most Saved section before calendar
$mostSavedHTML = @"
<!-- MOST SAVED ARTICLES -->
<section class="most-saved">
  <div class="container">
    <div style="margin-bottom:14px"><span class="section-label gold">Community Favorites</span><span style="font-family:'Playfair Display',serif;font-size:22px;font-weight:900;color:var(--ink);margin-left:14px;letter-spacing:-.01em">Most Saved This Week</span></div>
    <div class="most-saved-grid">
      <div class="most-saved-card" onclick="openArt('article-itlf')">
        <span class="most-saved-meta">Churachandpur · ITLF</span>
        <div class="most-saved-title">ITLF Denounces Attacks on Leadership</div>
        <div class="most-saved-saves"><strong>247</strong> readers saved this</div>
      </div>
      <div class="most-saved-card" onclick="openArt('article-cotu')">
        <span class="most-saved-meta">Kangpokpi · Breaking</span>
        <div class="most-saved-title">CoTU Issues NH-2 Shutdown Ultimatum</div>
        <div class="most-saved-saves"><strong>189</strong> readers saved this</div>
      </div>
      <div class="most-saved-card" onclick="openArt('article-jiribam')">
        <span class="most-saved-meta">Jiribam · Human Interest</span>
        <div class="most-saved-title">A CM's Visit, A Community's Hope</div>
        <div class="most-saved-saves"><strong>156</strong> readers saved this</div>
      </div>
      <div class="most-saved-card" onclick="openArt('article-official')">
        <span class="most-saved-meta">Chandel · KSO</span>
        <div class="most-saved-title">Kuki Inpi & KSO: UT Demand for Safety</div>
        <div class="most-saved-saves"><strong>143</strong> readers saved this</div>
      </div>
    </div>
  </div>
</section>

"@

$updated = $updated -replace '(<!-- CALENDAR -->)', ($mostSavedHTML + "`n`$1")

# Add images to article cards
$updated = $updated -replace '(<div class="article-card.*?data-c="cotu">)', ('$1<div class="card-image">🔥</div>')
$updated = $updated -replace '(<div class="article-card.*?id="human-interest">)', ('$1<div class="card-image">🤝</div>')
$updated = $updated -replace '(<div class="article-card.*?id="official">)', ('$1<div class="card-image">📜</div>')

# Save updated content
Set-Content $path $updated
Write-Host "✓ HTML enhancements applied successfully"
Write-Host "✓ Author bios CSS added"
Write-Host "✓ Most Saved section added"
Write-Host "✓ Article card images added"
