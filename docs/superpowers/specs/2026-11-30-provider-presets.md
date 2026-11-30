# Spesifikasi: preset penyedia di form Add provider

Tujuan: pengguna tidak perlu mencari base URL penyedia. Mereka memilih preset, mengetik API key sendiri, lalu menekan tombol `Fetch models` yang sudah ada.

Keputusan yang disetujui 2026-11-30:

- Pakai katalog penyedia asli, bukan preset gateway 9router.
- Tiga preset awal: Groq, OpenRouter, Google Gemini.
- Setelah Bos memeriksa `/connect` di opencode2, cakupan diperluas ke semua penyedia ber-API key dari direktori 9Router/OpenCode yang dipakai daftar itu. Penyedia OAuth, web-cookie, dan endpoint ber-placeholder (`{accountId}`, `{region}`) tidak masuk.
- Base URL tiga preset awal berasal dari dokumentasi resmi. Base URL preset tambahan berasal dari direktori penyedia 9Router/OpenCode yang menjadi acuan daftar `/connect`; klaim tier gratis tidak ditambahkan untuk preset tambahan.
- Preset hanya muncul saat menambah provider. Edit provider tidak berubah.
- Memilih preset mengisi nama, base URL, dan protokol yang tercatat di direktori (`OpenAI`, `Anthropic`, atau `Responses`), serta tidak menyentuh kolom API key.
- Pengguna mengetik API key lalu menekan `Fetch models` sendiri. Tidak ada auto-fetch.
- Daftar model tidak disimpan statis; daftar diambil dari endpoint saat tombol ditekan.
- Tier gratis adalah fakta pada penyedia, bukan jaminan per model. Kuota dan model bisa berubah.

Base URL:

- Groq: `https://api.groq.com/openai/v1` — https://console.groq.com/docs/openai
- OpenRouter: `https://openrouter.ai/api/v1` — https://openrouter.ai/docs/guides/features/compatibility
- Gemini: `https://generativelanguage.googleapis.com/v1beta/openai/` — https://ai.google.dev/gemini-api/docs/openai

Sumber tier gratis:

- Groq: https://console.groq.com/docs/changelog (menyebut free-tier usage)
- OpenRouter: https://openrouter.ai/docs/guides/routing/model-variants/free dan https://openrouter.ai/docs/faq
- Gemini: https://ai.google.dev/gemini-api/docs/pricing

Di luar lingkup: perubahan engine, preset gateway 9router satu alamat, daftar model statis, auto-fetch, pengelolaan kunci penyedia, dan klaim gratis untuk penyedia tambahan.
