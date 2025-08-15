#!/usr/bin/env bash
# Usage: ./compare_luajit_archives.sh <archiveA.tar.gz> <archiveB.tar.gz>
# Example: ./compare_luajit_archives.sh LuaJIT-2.1.0-beta3.tar.gz LuaJIT-2.1.0-beta3_v1.tar.gz
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "Usage: $0 <archiveA.tar.gz> <archiveB.tar.gz>"
  exit 1
fi

A="$(readlink -f "$1")"
B="$(readlink -f "$2")"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT_DIR="luajit-compare-$STAMP"
mkdir -p "$OUT_DIR"

# 0) Tooling check (non-fatal)
command -v diffoscope >/dev/null 2>&1 && HAVE_DIFFOSCOPE=1 || HAVE_DIFFOSCOPE=0

# 1) Hash both archives
sha256sum "$A" > "$OUT_DIR/sha256_A.txt"
sha256sum "$B" > "$OUT_DIR/sha256_B.txt"

# 2) List archive contents (sorted) and diff lists (no extraction)
tar -tzf "$A" | sort > "$OUT_DIR/filelist_A.txt"
tar -tzf "$B" | sort > "$OUT_DIR/filelist_B.txt"
diff -u "$OUT_DIR/filelist_A.txt" "$OUT_DIR/filelist_B.txt" > "$OUT_DIR/filelist_diff.txt" || true

# 3) Extract into structured dirs
BASE="$OUT_DIR/extracted"
DIR_A="$BASE/A"
DIR_B="$BASE/B"
mkdir -p "$DIR_A" "$DIR_B"
tar -xzf "$A" -C "$DIR_A"
tar -xzf "$B" -C "$DIR_B"

# (Try to detect the top-level dir name inside each tar; fall back to DIR_A/ DIR_B)
TOP_A="$(find "$DIR_A" -mindepth 1 -maxdepth 1 -type d | head -n1 || true)"
TOP_B="$(find "$DIR_B" -mindepth 1 -maxdepth 1 -type d | head -n1 || true)"
[[ -z "$TOP_A" ]] && TOP_A="$DIR_A"
[[ -z "$TOP_B" ]] && TOP_B="$DIR_B"

# 4) Directory-level comparisons
# 4.a) Quick summary of which files differ / exist only on one side
diff -qr "$TOP_A" "$TOP_B" > "$OUT_DIR/diff_quick_summary.txt" || true

# 4.b) Full unified diff (recursive) suitable for code review
diff -urN "$TOP_A" "$TOP_B" > "$OUT_DIR/diff_full.patch" || true

# 4.c) Optional: ignore common noise (e.g., .gitignore) to focus on sources
diff -urN -x '.gitignore' "$TOP_A" "$TOP_B" > "$OUT_DIR/diff_no_gitignore.patch" || true

# 4.d) Show only headers under src/ (often interesting in LuaJIT tarballs)
if [[ -d "$TOP_A/src" && -d "$TOP_B/src" ]]; then
  diff -urN "$TOP_A/src" "$TOP_B/src" > "$OUT_DIR/diff_src_only.patch" || true
fi

# 5) “comm” view: files present in only one tree (text list)
(cd "$TOP_A" && find . -type f | sort) > "$OUT_DIR/tree_files_A.txt"
(cd "$TOP_B" && find . -type f | sort) > "$OUT_DIR/tree_files_B.txt"
comm -3 "$OUT_DIR/tree_files_A.txt" "$OUT_DIR/tree_files_B.txt" > "$OUT_DIR/only_on_one_side.txt" || true

# 6) (Optional) Deep forensics diff (if diffoscope is installed)
if [[ "$HAVE_DIFFOSCOPE" -eq 1 ]]; then
  diffoscope "$A" "$B" > "$OUT_DIR/diffoscope.txt" || true
fi

# 7) Build a Markdown report that’s easy to share
REPORT="$OUT_DIR/REPORT.md"
cat > "$REPORT" <<EOF
# LuaJIT Archive Comparison

**A:** \`$(basename "$A")\`  
**B:** \`$(basename "$B")\`  
Generated: \`$STAMP\`

---

## 1) SHA256 Checksums
**A**
\`\`\`
$(cat "$OUT_DIR/sha256_A.txt")
\`\`\`

**B**
\`\`\`
$(cat "$OUT_DIR/sha256_B.txt")
\`\`\`

---

## 2) Archive File Lists (sorted) — Differences
\`filelist_diff.txt\` shows added/removed paths without extracting:
\`\`\`
$(sed -n '1,200p' "$OUT_DIR/filelist_diff.txt")
\`\`\`
*(Full file: \`filelist_diff.txt\`)*

---

## 3) Quick Directory Summary (recursive)
Lists only which files differ or exist on one side:
\`\`\`
$(sed -n '1,300p' "$OUT_DIR/diff_quick_summary.txt")
\`\`\`
*(Full file: \`diff_quick_summary.txt\`)*

---

## 4) Full Recursive Diff (unified)
A patch-style diff of all content:
- Full diff: \`diff_full.patch\`
- Ignoring \`.gitignore\`: \`diff_no_gitignore.patch\`
- \`src/\` only: \`diff_src_only.patch\` (if both archives have \`src/\`)

To apply or view with color:
\`\`\`bash
less -R diff_full.patch
\`\`\`

---

## 5) Files Only on One Side
(\`comm -3\` of file trees)
\`\`\`
$(sed -n '1,200p' "$OUT_DIR/only_on_one_side.txt")
\`\`\`
*(Full file: \`only_on_one_side.txt\`)*

---

## 6) Deep Dive (if available)
If \`diffoscope\` was installed, see \`diffoscope.txt\` for a forensic view.

---

## Notes
- Differences in \`.gitignore\` are usually packaging-related.
- LuaJIT often generates headers like \`lj_bcdef.h\`, \`lj_ffdef.h\`, \`lj_folddef.h\`, \`lj_libdef.h\`, \`lj_recdef.h\` during build; one tarball may include them while another expects the build to generate them.

EOF

# 8) Convenience: tar up the results for sharing
tar -czf "$OUT_DIR.tar.gz" "$OUT_DIR"
echo
echo "Done. Results in: $OUT_DIR/"
echo "Shareable bundle: $OUT_DIR.tar.gz"
echo "Open the human-readable report: $REPORT"
