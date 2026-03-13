# Enable all CTAs and add smooth scroll navigation
$path = "c:\Users\steav\Lenny\Thinglhangpost-Project\index.html"
$content = Get-Content $path -Raw

# Add JavaScript function for smooth scroll navigation at the end of script
$scrollJS = @"

// Smooth scroll to section with ID
function scrollToSection(sectionId) {
  const element = document.getElementById(sectionId);
  if (element) {
    element.scrollIntoView({ behavior: 'smooth', block: 'start' });
    window.history.pushState({ section: sectionId }, '', '#' + sectionId);
  }
}

// Handle browser back/forward for sections
window.addEventListener('popstate', function(event) {
  if (event.state && event.state.section) {
    scrollToSection(event.state.section);
  }
});

// Auto-scroll to section if URL has hash on page load
window.addEventListener('DOMContentLoaded', function() {
  const hash = window.location.hash.substring(1);
  if (hash) {
    setTimeout(() => scrollToSection(hash), 100);
  }
});

// Article navigation functions
function goToArticle(articleId, sectionId) {
  openArt(articleId);
  if (sectionId) {
    setTimeout(() => {
      const elem = document.getElementById(sectionId);
      if (elem) elem.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }, 300);
  }
}

// Enhanced filter navigation
function filterAndScroll(filter, targetSection) {
  filterCards(filter);
  if (targetSection) {
    setTimeout(() => scrollToSection(targetSection), 300);
  }
}
"@

# Find the last closing script tag and add the new functions
$content = $content -replace '(\/\/ Mobile menu[^}]+\})', ('$1' + $scrollJS)

# Update navigation links to scroll smoothly
$content = $content -replace 'onclick="document\.getElementById\(.*?\)\.scrollIntoView', 'onclick="scrollToSection'
$content = $content -replace 'onclick="filterCards\(([^)]+)\)"', 'onclick="filterAndScroll($1, ''breaking'')"'

# Ensure all article card CTAs point to correct articles
$content = $content -replace 'onclick="openArt\(''article-cotu''\)"\s+>\s*<div class="sidebar-num">', 'onclick="goToArticle(''article-cotu'')")<div class="sidebar-num">'

# Add scroll animation CSS
$scrollCSS = @"
html { scroll-behavior: smooth; }
/* Smooth scroll for all anchor navigation */
[href^="#"] { cursor: pointer; }
.scroll-to-section { 
  cursor: pointer; 
  transition: all .2s ease;
}
.scroll-to-section:hover {
  opacity: .8;
  transform: translateX(2px);
}
"@

$content = $content -replace '(</style>)', ($scrollCSS + "`n`$1")

Set-Content $path $content
Write-Host "✓ CTA connections enabled"
Write-Host "✓ Smooth scroll navigation added"
Write-Host "✓ Section anchor links configured"
Write-Host "✓ Browser history integration added"
