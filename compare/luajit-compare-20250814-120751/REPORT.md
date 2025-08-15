# LuaJIT Archive Comparison

**A:** `LuaJIT-2.1.0-beta3.tar.gz`  
**B:** `LuaJIT-2.1.0-beta3_v1.tar.gz`  
Generated: `20250814-120751`

---

## 1) SHA256 Checksums
**A**
```
1ad2e34b111c802f9d0cdf019e986909123237a28c746b21295b63c9e785d9c3  /home/abadawix/luaJIT_diffing/LuaJIT-2.1.0-beta3.tar.gz
```

**B**
```
409f7fe570d3c16558e594421c47bdd130238323c9d6fd6c83dedd2aaeb082a8  /home/abadawix/luaJIT_diffing/LuaJIT-2.1.0-beta3_v1.tar.gz
```

---

## 2) Archive File Lists (sorted) — Differences
`filelist_diff.txt` shows added/removed paths without extracting:
```
--- luajit-compare-20250814-120751/filelist_A.txt	2025-08-14 12:07:51.173510425 -0700
+++ luajit-compare-20250814-120751/filelist_B.txt	2025-08-14 12:07:51.193853720 -0700
@@ -1,4 +1,5 @@
 LuaJIT-2.1.0-beta3/
+LuaJIT-2.1.0-beta3/.gitignore
 LuaJIT-2.1.0-beta3/COPYRIGHT
 LuaJIT-2.1.0-beta3/Makefile
 LuaJIT-2.1.0-beta3/README
@@ -41,9 +42,11 @@
 LuaJIT-2.1.0-beta3/etc/luajit.1
 LuaJIT-2.1.0-beta3/etc/luajit.pc
 LuaJIT-2.1.0-beta3/src/
+LuaJIT-2.1.0-beta3/src/.gitignore
 LuaJIT-2.1.0-beta3/src/Makefile
 LuaJIT-2.1.0-beta3/src/Makefile.dep
 LuaJIT-2.1.0-beta3/src/host/
+LuaJIT-2.1.0-beta3/src/host/.gitignore
 LuaJIT-2.1.0-beta3/src/host/README
 LuaJIT-2.1.0-beta3/src/host/buildvm.c
 LuaJIT-2.1.0-beta3/src/host/buildvm.h
@@ -56,6 +59,7 @@
 LuaJIT-2.1.0-beta3/src/host/genminilua.lua
 LuaJIT-2.1.0-beta3/src/host/minilua.c
 LuaJIT-2.1.0-beta3/src/jit/
+LuaJIT-2.1.0-beta3/src/jit/.gitignore
 LuaJIT-2.1.0-beta3/src/jit/bc.lua
 LuaJIT-2.1.0-beta3/src/jit/bcsave.lua
 LuaJIT-2.1.0-beta3/src/jit/dis_arm.lua
@@ -100,7 +104,6 @@
 LuaJIT-2.1.0-beta3/src/lj_asm_x86.h
 LuaJIT-2.1.0-beta3/src/lj_bc.c
 LuaJIT-2.1.0-beta3/src/lj_bc.h
-LuaJIT-2.1.0-beta3/src/lj_bcdef.h
 LuaJIT-2.1.0-beta3/src/lj_bcdump.h
 LuaJIT-2.1.0-beta3/src/lj_bcread.c
 LuaJIT-2.1.0-beta3/src/lj_bcwrite.c
@@ -140,10 +143,8 @@
 LuaJIT-2.1.0-beta3/src/lj_err.h
 LuaJIT-2.1.0-beta3/src/lj_errmsg.h
 LuaJIT-2.1.0-beta3/src/lj_ff.h
-LuaJIT-2.1.0-beta3/src/lj_ffdef.h
 LuaJIT-2.1.0-beta3/src/lj_ffrecord.c
 LuaJIT-2.1.0-beta3/src/lj_ffrecord.h
-LuaJIT-2.1.0-beta3/src/lj_folddef.h
 LuaJIT-2.1.0-beta3/src/lj_frame.h
 LuaJIT-2.1.0-beta3/src/lj_func.c
 LuaJIT-2.1.0-beta3/src/lj_func.h
@@ -160,7 +161,6 @@
 LuaJIT-2.1.0-beta3/src/lj_lex.h
 LuaJIT-2.1.0-beta3/src/lj_lib.c
 LuaJIT-2.1.0-beta3/src/lj_lib.h
-LuaJIT-2.1.0-beta3/src/lj_libdef.h
 LuaJIT-2.1.0-beta3/src/lj_load.c
 LuaJIT-2.1.0-beta3/src/lj_mcode.c
 LuaJIT-2.1.0-beta3/src/lj_mcode.h
@@ -179,7 +179,6 @@
 LuaJIT-2.1.0-beta3/src/lj_parse.h
 LuaJIT-2.1.0-beta3/src/lj_profile.c
 LuaJIT-2.1.0-beta3/src/lj_profile.h
-LuaJIT-2.1.0-beta3/src/lj_recdef.h
 LuaJIT-2.1.0-beta3/src/lj_record.c
 LuaJIT-2.1.0-beta3/src/lj_record.h
 LuaJIT-2.1.0-beta3/src/lj_snap.c
```
*(Full file: `filelist_diff.txt`)*

---

## 3) Quick Directory Summary (recursive)
Lists only which files differ or exist on one side:
```
Only in luajit-compare-20250814-120751/extracted/B/LuaJIT-2.1.0-beta3: .gitignore
Only in luajit-compare-20250814-120751/extracted/B/LuaJIT-2.1.0-beta3/src: .gitignore
Only in luajit-compare-20250814-120751/extracted/B/LuaJIT-2.1.0-beta3/src/host: .gitignore
Only in luajit-compare-20250814-120751/extracted/B/LuaJIT-2.1.0-beta3/src/jit: .gitignore
Only in luajit-compare-20250814-120751/extracted/A/LuaJIT-2.1.0-beta3/src: lj_bcdef.h
Only in luajit-compare-20250814-120751/extracted/A/LuaJIT-2.1.0-beta3/src: lj_ffdef.h
Only in luajit-compare-20250814-120751/extracted/A/LuaJIT-2.1.0-beta3/src: lj_folddef.h
Only in luajit-compare-20250814-120751/extracted/A/LuaJIT-2.1.0-beta3/src: lj_libdef.h
Only in luajit-compare-20250814-120751/extracted/A/LuaJIT-2.1.0-beta3/src: lj_recdef.h
```
*(Full file: `diff_quick_summary.txt`)*

---

## 4) Full Recursive Diff (unified)
A patch-style diff of all content:
- Full diff: `diff_full.patch`
- Ignoring `.gitignore`: `diff_no_gitignore.patch`
- `src/` only: `diff_src_only.patch` (if both archives have `src/`)

To apply or view with color:
```bash
less -R diff_full.patch
```

---

## 5) Files Only on One Side
(`comm -3` of file trees)
```
	./.gitignore
	./src/.gitignore
	./src/host/.gitignore
	./src/jit/.gitignore
./src/lj_bcdef.h
./src/lj_ffdef.h
./src/lj_folddef.h
./src/lj_libdef.h
./src/lj_recdef.h
```
*(Full file: `only_on_one_side.txt`)*

---

## 6) Deep Dive (if available)
If `diffoscope` was installed, see `diffoscope.txt` for a forensic view.

---

## Notes
- Differences in `.gitignore` are usually packaging-related.
- LuaJIT often generates headers like `lj_bcdef.h`, `lj_ffdef.h`, `lj_folddef.h`, `lj_libdef.h`, `lj_recdef.h` during build; one tarball may include them while another expects the build to generate them.

