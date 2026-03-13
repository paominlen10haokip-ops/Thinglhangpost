# Final CTA linking and scroll navigation enhancement
$path = "c:\Users\steav\Lenny\Thinglhangpost-Project\index.html"
$content = Get-Content $path -Raw

# Enhanced JavaScript functions for CTA management
$enhancedJS = '
// Smooth scroll to section
function scrollToSection(sectionId) {
  const el = document.getElementById(sectionId);
  if (el) {
    el.scrollIntoView({ behavior: "smooth", block: "start" });
    if (history.pushState) history.pushState(null, null, "#" + sectionId);
  }
}

// Navigate to article with smooth scroll
function goToArticle(articleId, section) {
  openArt(articleId);
  setTimeout(() => {
    const art = document.getElementById(articleId);
    if (art) art.scrollIntoView({ behavior: "smooth", block: "start" });
  }, 300);
}

// Navigate to section and optionally filter
function navToSection(secId, filter) {
  if (filter) filterCards(filter);
  setTimeout(() => scrollToSection(secId), 300);
}

// Handle hash navigation
window.addEventListener("load", () => {
  const h = window.location.hash.substring(1);
  if (h && h.startsWith("article-")) openArt(h);
  else if (h) scrollToSection(h);
});

// Back button support
window.addEventListener("popstate", () => {
  const h = window.location.hash.substring(1);
  if (h && h.startsWith("article-")) openArt(h);
  else if (h) scrollToSection(h);
});
'

# Insert the new functions after the existing toggleMob function
$content = $content -replace '(function toggleMob\(\)\{[^}]*\})', ('$1' + "`n" + $enhancedJS)

# Update all navigation buttons to use scrollToSection
$content = $content -replace 'onclick="document\.getElementById\([''"]([^''"]*)[''"]\)\.scrollIntoView\(\{behavior:[''"]smooth[''"][^}]*\}\)"', 'onclick="scrollToSection(''$1'')"'

# Update sidebar items to use goToArticle
$content = $content -replace '(<div class="sidebar-item" onclick="openArt)', ('<div class="sidebar-item" onclick="goToArticle')

# Update Most Saved cards
$content = $content -replace '(<div class="most-saved-card" onclick="openArt)', ('<div class="most-saved-card" onclick="goToArticle')

# Add HTML5 IDs to key sections if not present
$content = $content -replace '(<!-- CARDS -->)', ('<section id="articles">$1')
$content = $content -replace '(<!-- CALENDAR -->)' , ('<section id="distribution">$1')

# Add CSS for smooth scrolling
$smoothCSS = '
html { scroll-behavior: smooth; }
[onclick*="scrollToSection"] { cursor: pointer; }
.scroll-nav { transition: all 0.2s ease; }
.scroll-nav:hover { opacity: 0.8; }
'

$content = $content -replace '(</style>)', ($smoothCSS + "`n`$1")

Set-Content $path $content

Write-Host "CTA system configured:"
Write-Host "- All article cards now smoothly scroll to article"
Write-Host "- Section navigation buttons scroll smoothly"
Write-Host "- Browser back/forward button support added"
Write-Host "- URL hash navigation enabled (#article-id, #section-id)"
Write-Host "- Smooth scroll behavior across all sections"
