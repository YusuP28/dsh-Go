# Preset penyedia Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Menambahkan preset penyedia ber-API key di form Add provider supaya pengguna hanya mengetik API key lalu menekan `Fetch models`. Cakupan awal tiga preset; setelah Bos memeriksa `/connect` di opencode2, cakupan diperluas ke semua penyedia ber-API key dari direktori 9Router/OpenCode yang dipakai daftar itu.

**Architecture:** Daftar konstanta di halaman form menyimpan nama, base URL, dan protokol penyedia. Dropdown di bagian Informasi dasar mengisi field nama, base URL, dan protokol saat dipilih. Tombol `Fetch models` yang ada tidak diubah; model tetap diambil dari endpoint saat itu.

**Tech Stack:** Flutter/Dart, Riverpod, ARB l10n (en/zh/id), widget test.

**Spec:** `docs/superpowers/specs/2026-11-30-provider-presets.md`

## Global Constraints

- Teks UI hanya ditambahkan di `app/lib/l10n/parts/engine_{en,zh,id}.arb`; generated l10n dibuat oleh `python3 app/tool/l10n_merge.py`, tidak disunting manual.
- Preset hanya terlihat saat `widget.existing == null`, bukan saat `_isEdit`, karena `_isEdit` berubah setelah create yang key-nya gagal.
- Memilih preset tidak boleh menimpa API key yang sudah diketik pengguna.
- Tidak ada auto-fetch, daftar model statis, atau perubahan engine.
- Dart memakai spasi, bukan tab. Tidak ada build APK lokal; golden diperbarui dari artifact CI.
- Patch dan commit tidak boleh dalam blok yang sama; tunggu konfirmasi Bos sebelum commit.

## Review Focus

- Edit provider lama: preset tidak muncul dan field yang tersimpan tidak berubah — diuji oleh test edit mode di Task 2.
- API key yang sudah diketik: tetap ada setelah berpindah preset — diuji oleh test "keeps typed key" di Task 2.
- URL Gemini berakhir `/`: harus dinormalisasi menjadi `.../v1beta/openai`, bukan ditambah `/v1` — diuji oleh test "sends normalized Gemini URL" di Task 2.
- Protokol tersimpan: memilih preset Groq setelah memilih Anthropic harus kembali ke `OpenAI` — diuji oleh test yang sama.
- Preset Anthropic harus memilih `ProviderApi.anthropicMessages`, bukan `OpenAI` — perlu test tambahan setelah cakupan diperluas.
- Mode Manual: tidak mengubah field apa pun — diuji oleh test "manual leaves fields untouched" di Task 2.

---

### Task 1: String l10n untuk preset

**Files:**
- Modify: `app/lib/l10n/parts/engine_en.arb`
- Modify: `app/lib/l10n/parts/engine_zh.arb`
- Modify: `app/lib/l10n/parts/engine_id.arb`
- Generated (do not hand-edit): `app/lib/l10n/app_en.arb`, `app/lib/l10n/app_zh.arb`, `app/lib/l10n/app_id.arb`, `app/lib/l10n/gen/*`, `app/lib/l10n/app_localizations.dart`

**Interfaces:**
- Produces: `l10n.engineProviderPreset`, `l10n.engineProviderPresetNone`, `l10n.engineProviderPresetHint` (semua `String`), dipakai Task 2.

- [ ] **Step 1: Tambahkan tiga key ke ketiga part ARB**

Nilai persis:

| Key | en | zh | id |
| --- | --- | --- | --- |
| `engineProviderPreset` | `Preset` | `预设渠道` | `Preset` |
| `engineProviderPresetNone` | `Manual` | `手动` | `Manual` |
| `engineProviderPresetHint` | `Fills the name and Base URL. Enter the API key yourself.` | `自动填写名称和 Base URL，API Key 仍需自行填写。` | `Mengisi nama dan Base URL. API key tetap diisi sendiri.` |

- [ ] **Step 2: Regenerate katalog**

Run: `python3 app/tool/l10n_merge.py`
Expected: generator selesai tanpa error.

- [ ] **Step 3: Verifikasi gate l10n**

Run: `python3 app/tool/l10n_merge.py --check`
Expected: `✓ 81 parts, 9081 keys (zh, en, id)` atau jumlah key bertambah 3 per locale tanpa error.

- [ ] **Step 4: Commit setelah konfirmasi Bos**

```bash
git add app/lib/l10n/parts/engine_en.arb app/lib/l10n/parts/engine_zh.arb app/lib/l10n/parts/engine_id.arb app/lib/l10n/app_en.arb app/lib/l10n/app_zh.arb app/lib/l10n/app_id.arb app/lib/l10n/gen app/lib/l10n/app_localizations.dart
git commit -m "l10n(id): add provider preset strings"
```

### Task 2: Dropdown preset di form provider

**Files:**
- Modify: `app/lib/ui/providers/provider_form_page.dart:389-414`
- Test: `app/test/providers/provider_form_test.dart`

**Interfaces:**
- Consumes: tiga getter l10n dari Task 1, `ProviderApi.openaiCompletions`, `_field(String label)`, `_open(...)`, `FakeProviderBackend.calls`.
- Produces: `ValueKey('provider-preset')` untuk dropdown; konstanta `_providerPresets` berisi `Groq`, `OpenRouter`, `Google Gemini` dengan base URL dari spec.

- [ ] **Step 1: Tulis test yang gagal**

Tambahkan empat `testWidgets` di `provider_form_test.dart`:

1. `preset fills name and base URL but keeps the typed key` — buka form baru, ketik `sk-user` di `API Key`, buka dropdown `ValueKey('provider-preset')`, pilih `OpenRouter`. Assert field `名称` = `OpenRouter`, field `Base URL` = `https://openrouter.ai/api/v1`, field `API Key` = `sk-user`.
2. `preset resets protocol to OpenAI` — pilih segmen `Anthropic`, lalu pilih preset `Groq`. Assert field `Base URL` = `https://api.groq.com/openai/v1` dan `SegmentedPill<ProviderApi>` terpilih `ProviderApi.openaiCompletions`.
3. `Gemini preset sends normalized base URL` — pilih preset `Google Gemini`, ketik key, tekan `获取模型`. Assert `backend.calls` memuat `('discover', ...)` dengan `'baseURL': 'https://generativelanguage.googleapis.com/v1beta/openai'`.
4. `edit mode has no preset selector` — buka form dengan `existing: _headerProfile`. Assert `find.byKey(const ValueKey('provider-preset'))` tidak ditemukan dan field `Base URL` tetap `https://gw.example.com/v1`.

Tambahkan juga `manual leaves fields untouched` — pilih preset lalu pilih `手动`; assert nama dan base URL tidak berubah.

- [ ] **Step 2: Jalankan test sampai gagal karena widget belum ada**

Run: `(cd app && flutter test test/providers/provider_form_test.dart --no-pub)`
Expected: FAIL pada pencarian `ValueKey('provider-preset')`.

- [ ] **Step 3: Implementasikan preset di form**

Tambahkan konstanta bertipe `Map<String, ({String name, String baseUrl, ProviderApi api})>`. Isi dengan tiga preset awal lebih dulu, lalu seluruh penyedia ber-API key dari direktori 9Router/OpenCode yang dipakai `/connect`, kecuali endpoint ber-placeholder (`{accountId}`, `{region}`) atau `localhost`. Tambahkan field state `_preset = 'manual'`. Tambahkan `FormFieldBlock` pertama di `SettingsSection` `engineProviderBasicInfo`, hanya bila `widget.existing == null`, berisi `DropdownButtonFormField<String>` dengan `key: const ValueKey('provider-preset')`, `initialValue: _preset`, item `manual` plus semua preset, dan `onChanged` yang mengabaikan `null`, menyimpan pilihan, lalu untuk preset bukan `manual` menimpa `_name.text`, `_baseUrl.text`, dan `_api = preset.api`. Jangan menyentuh `_key`.

- [ ] **Step 4: Jalankan test lagi**

Run: `(cd app && flutter test test/providers/provider_form_test.dart --no-pub)`
Expected: PASS semua test di file itu.

- [ ] **Step 5: Jalankan analyze seluruh app**

Run: `(cd app && flutter analyze)`
Expected: `No issues found!`

- [ ] **Step 6: Perbarui golden lewat CI, bukan lokal**

Setelah perubahan di-push, CI akan menghasilkan artifact `golden-failures-*`. Unduh artifact itu dan salin hanya PNG `provider_form_*` yang berubah ke `app/test/providers/goldens/`, lalu jalankan ulang CI sampai hijau. Jangan menjalankan `flutter test --update-goldens` di HP.

- [ ] **Step 7: Commit setelah konfirmasi Bos**

```bash
git add app/lib/ui/providers/provider_form_page.dart app/test/providers/provider_form_test.dart app/test/providers/goldens
git commit -m "feat(app): add API-key provider presets from opencode2 directory"
```
