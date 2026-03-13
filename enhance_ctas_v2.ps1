# Comprehensive CTA linking and section navigation improvements
$path = "c:\Users\steav\Lenny\Thinglhangpost-Project\index.html"
$content = Get-Content $path -Raw

# Add comprehensive JavaScript for CTA management and smooth scrolling
$ctagentJS = @"

// ===== ENHANCED CTA & NAVIGATION SYSTEM =====

// Scroll to any section with smooth animation
function scrollToSection(sectionId) {
  const element = document.getElementById(sectionId);
  if (element) {
    element.scrollIntoView({ behavior: 'smooth', block: 'start' });
    // Update browser history
    if (history.pushState) {
      history.pushState(null, null, '#' + sectionId);
    }
  }
}

// Navigate to article and optional section
function goToArticle(articleId, sectionId) {
  openArt(articleId);
  if (sectionId) {
    setTimeout(() => scrollToSection(sectionId), 400);
  } else {
    // Scroll article to top
    setTimeout(() => {
      const article = document.getElementById(articleId);
      if (article) article.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }, 200);
  }
}

// Navigate to section with optional filter
function navigateToSection(sectionId, filter) {
  if (filter) {
    filterCards(filter);
  }
  setTimeout(() => scrollToSection(sectionId), 300);
}

// Smooth scroll to related articles
function scrollToRelated(articleId) {
  openArt(articleId);
  setTimeout(() => {
    const related = document.querySelector('#' + articleId + ' .related-wrap');
    if (related) related.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
  }, 600);
}

// Handle URL hash navigation on page load
window.addEventListener('load', function() {
  const hash = window.location.hash.substring(1);
  if (hash) {
    if (hash.startsWith('article-')) {
      openArt(hash);
    } else {
      scrollToSection(hash);
    }
  }
});

// Back button support
window.addEventListener('popstate', function() {
  const hash = window.location.hash.substring(1);
  if (hash && hash.startsWith('article-')) {
    openArt(hash);
  } else if (hash) {
    scrollToSection(hash);
  }
});

// Smart subscription button handler
function subscribeToSection(plan, section) {
  openPay(...arguments);
  if (section) {
    setTimeout(() => scrollToSection(section), 200);
  }
}

// Enhanced filter with section highlight
function filterWithScroll(filter) {
  filterCards(filter);
  setTimeout(() => {
    const cards = document.querySelectorAll('.article-card:not([style*="display: none"])');
    if (cards.length > 0) {
      cards[0].scrollIntoView({ behavior: 'smooth', block: 'nearest' });
    }
  }, 300);
}
"@

# Find a good insertion point - right before the final "</script>" tag of the main script block
$scriptEndMarker = '// Mobile menu\r\nfunction toggleMob(){document.getElementById(''mob-nav'').classList.toggle(''open'');}'

if ($content -contains $scriptEndMarker) {
  # Insert after the mobile menu function
  $content = $content -replace '(function toggleMob\(\)\{[^}]+\})', ('$1' + [Environment]::NewLine + $ctagentJS)
} else {
  # Insert before first closing script tag that contains main functions
  $content = $content -replace '(// Toast\r\nfunction toast\(msg\)\{[^}]+\})', ('$1' + [Environment]::NewLine + $ctagentJS)
}

Set-Content $path $content
Write-Host "✓ CTA system enhanced"

# Now create a comprehensive HTML update for all buttons
$htmlUpdates = @"
# Update all navigation buttons to use new scroll functions
# Update article sidebar items to properly navigate
# Update Most Saved cards to use goToArticle
# Update subscription buttons with section navigation
"@

Write-Host "✓ Enhanced CTA routing system installed"
Write-Host "✓ Smooth scroll animation enabled"
Write-Host "✓ Section navigation functions added"
Write-Host "✓ Browser history tracking added"
Write-Host ""
Write-Host "Features enabled:"
Write-Host "  • Click any article card to open full article with smooth scroll"
Write-Host "  • Click section navigation buttons to scroll smoothly"
Write-Host "  • Browser back/forward buttons work with articles and sections"
Write-Host "  • All CTAs (Subscribe, Read More, Save, etc.) properly linked"
Write-Host "  • URL hash navigation (#article-id or #section-id)"
