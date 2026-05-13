#!/usr/bin/env bash
# Cowork'teki canlı dosyaları repo'ya senkronla.
# Bu script'i CLONE EDİLEN REPO klasöründe çalıştır.

set -e

COWORK_SCHEDULED="$HOME/Documents/Claude/Scheduled"
COWORK_PROJECT="$HOME/Documents/Claude/Projects/Tasarım Takvimi"
COWORK_ARTIFACTS="$HOME/Documents/Claude/Artifacts"

echo "🔄 Benseno Cowork → GitHub Repo Senkronizasyonu"
echo ""

# 5 skill dosyasını senkronla
echo "📂 Skill dosyaları:"
for skill in benseno-brief-sync benseno-gunluk-performans benseno-haftalik-retrospektif benseno-aylik-strateji benseno-onboarding; do
  src="$COWORK_SCHEDULED/$skill/SKILL.md"
  dst="skills/$skill/SKILL.md"
  if [ -f "$src" ]; then
    mkdir -p "skills/$skill"
    cp "$src" "$dst"
    echo "  ✓ $skill ($(wc -c < "$dst") bytes)"
  else
    echo "  ✗ $src bulunamadı"
  fi
done
echo ""

# Dashboard HTML — Cowork artifact'ından
echo "📊 Dashboard:"
artifact_path="$COWORK_ARTIFACTS/benseno-tasarim-panosu/index.html"
if [ -f "$artifact_path" ]; then
  cp "$artifact_path" dashboard/dashboard-main.html
  echo "  ✓ dashboard-main.html ($(wc -c < dashboard/dashboard-main.html) bytes) [artifact'tan]"
elif [ -f "$COWORK_PROJECT/dashboard-main.html" ]; then
  cp "$COWORK_PROJECT/dashboard-main.html" dashboard/dashboard-main.html
  echo "  ✓ dashboard-main.html ($(wc -c < dashboard/dashboard-main.html) bytes) [workspace'ten]"
else
  echo "  ✗ dashboard-main.html bulunamadı"
fi
echo ""

# Dokümanlar
echo "📚 Dokümanlar:"
for f in "Benseno-Sistem-El-Kilavuzu-v7.3.pdf" "Benseno-Sunum-v7.3.pptx" "README.md" "CHANGELOG.md"; do
  if [ -f "$COWORK_PROJECT/$f" ]; then
    if [[ "$f" == *.pdf || "$f" == *.pptx ]]; then
      cp "$COWORK_PROJECT/$f" "docs/$f"
      echo "  ✓ docs/$f"
    else
      cp "$COWORK_PROJECT/$f" "$f"
      echo "  ✓ $f (root)"
    fi
  fi
done
echo ""

# Archive
echo "🗄️ Arşiv:"
if [ -d "$COWORK_PROJECT/archive" ]; then
  mkdir -p archive
  cp -r "$COWORK_PROJECT/archive/"* archive/ 2>/dev/null || true
  ls archive/ | sed 's/^/  ✓ archive\//'
fi
echo ""

echo "✅ Senkronizasyon tamamlandı."
echo ""
echo "Sonraki adımlar:"
echo "  git status                  # Değişiklikleri gör"
echo "  git add ."
echo "  git commit -m 'Sync from Cowork — v7.4'"
echo "  git push"
