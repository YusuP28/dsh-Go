// What a host can generate with (docs/design/media-generation.md §4.3,
// §4.6.5; the dsh-media plugin's MEDIA-CATALOG-CONTRACT): its model catalogue
// crossed with the services really configured there.
//
// The catalogue is metadata, not a setting: settings/describe carries it on
// the plugin's `services` field, `meta.extra["dsh-go/media/catalog"]`, under
// whatever namespace the host gave the plugin. A catalogue that is missing,
// damaged or of an unknown version gives no generation mode (ordinary chat
// still works); there is no built-in model table to fall back on. A model is
// on offer only through a service that is switched on, whose key the host
// says is there, that lists it — and only when the parameter header can name
// it exactly (§4.6.1).
//
// Pure: no providers here, so the engine settings can ask which keys to read.

import 'package:dsh_client/dsh_client.dart';

<<<<<<< HEAD
import '../ui/chat/media/generate_header.dart';
=======
import '../media/generate_header.dart';
>>>>>>> upstream/main

/// The metadata key the catalogue sits under.
const mediaCatalogMetaKey = 'dsh-go/media/catalog';

/// The catalogue contract this app reads.
const mediaCatalogContract = 'dsh-go/media/catalog';
const mediaCatalogVersion = 1;

enum MediaCatalogStatus {
  /// Settings not read yet.
  loading,

  /// No namespace carries a catalogue.
  missing,

  /// A catalogue of another version or contract.
  unsupported,

  /// A catalogue this app can't read.
  broken,

  /// Read; [MediaCatalog.entries] says what can generate (maybe nothing yet).
  ready,
}

/// A model's price as the catalogue gives it.
class MediaPrice {
  const MediaPrice({required this.perSecond, required this.amount, this.currency = 'CNY'});

  final bool perSecond;
  final double amount;
  final String currency;
}

/// One model of the catalogue (§4.3), with only the values a header can
/// carry.
class MediaModel {
  const MediaModel({
    required this.id,
    required this.label,
    required this.kind,
    this.profile,
    this.ratios = const [],
    this.qualities = const [],
    this.maxN = 1,
    this.durations = const [],
    this.resolutions = const [],
    this.maxRefs = 0,
    this.firstFrame = false,
    this.lastFrame = false,
    this.edit = false,
    this.price,
  });

  final String id;
  final String label;
  final GenerateKind kind;

  /// The request protocol a service must speak to serve it.
  final String? profile;

  /// `1:1`, `3:2`… Empty: the aspect is the host's to choose.
  final List<String> ratios;

  /// The catalogue's own values: `1k`, `2k`, `high`… (image).
  final List<String> qualities;

  /// Pictures at once, 1–4, already within every limit.
  final int maxN;

  /// Seconds the model allows (video).
  final List<int> durations;

  /// `720p`, `1080p` (video).
  final List<String> resolutions;
  final int maxRefs;
  final bool firstFrame;
  final bool lastFrame;
  final bool edit;
  final MediaPrice? price;

  MediaModel _limitedTo(int? limit) => limit == null || limit >= maxN
      ? this
      : MediaModel(
          id: id,
          label: label,
          kind: kind,
          profile: profile,
          ratios: ratios,
          qualities: qualities,
          maxN: limit < 1 ? 1 : limit,
          durations: durations,
          resolutions: resolutions,
          maxRefs: maxRefs,
          firstFrame: firstFrame,
          lastFrame: lastFrame,
          edit: edit,
          price: price,
        );
}

/// One provider template the plugin publishes in its catalogue
/// (`meta.extra["dsh-go/media/catalog"].presets[]`, plugin 0.3.0+): the
/// values a new service starts with, so the settings page never asks for a
/// protocol id, an API root or a model list. Older catalogues carry none and
/// [fallbackMediaPresets] keeps the page usable.
class MediaPreset {
  const MediaPreset({
    required this.id,
    required this.label,
    this.labelEn = '',
    required this.provider,
    required this.profile,
    required this.baseUrl,
    this.responseFormat = '',
    required this.models,
    required this.kind,
    required this.keyGroup,
  });

  final String id;

  /// Chinese label as the plugin gives it.
  final String label;

  /// English label; empty uses [label].
  final String labelEn;
  final String provider;
  final String profile;
  final String baseUrl;

  /// '', 'url' or 'b64_json'.
  final String responseFormat;
  final List<String> models;
  final GenerateKind kind;

  /// Presets of one provider share keys (image + video of Ark need one key).
  final String keyGroup;

  String title(bool english) => english && labelEn.isNotEmpty ? labelEn : label;

  /// The catalogue models this preset can offer, in the plugin's order.
  List<MediaModel> catalogModels(MediaCatalog catalog) => [
    for (final id in models)
      if (catalog.modelOf(id) case final model? when model.profile == profile && model.kind == kind) model,
  ];
}

/// One configured service of the plugin (`value.services[]`).
class MediaService {
  const MediaService({required this.id, this.label = '', this.provider});

  final String id;
  final String label;
  final String? provider;

  /// What the model page groups under.
  String get title => label.isNotEmpty ? label : id;
}

/// Which model a mode means: where it is (namespace, service, model id) and
/// its name. Without [service] and [id] it is only a name the app could not
/// pin to one choice; the person picks again.
class MediaModelRef {
  const MediaModelRef({this.namespace, this.service, this.id, required this.label});

  static MediaModelRef? fromJson(Object? json) {
    if (json is! Map) return null;
    String? read(String key) => json[key] is String && (json[key] as String).isNotEmpty ? json[key] as String : null;
    final label = json['label'];
    if (label is! String) return null;
    return MediaModelRef(namespace: read('ns'), service: read('service'), id: read('id'), label: label);
  }

  final String? namespace;
  final String? service;
  final String? id;
  final String label;

  bool get pinned => service != null && id != null;

  /// The header's model field.
  GenerateModelTag get tag => GenerateModelTag(label, service: pinned ? service : null, id: pinned ? id : null);

  Map<String, Object?> toJson() => {'ns': ?namespace, 'service': ?service, 'id': ?id, 'label': label};

  @override
  bool operator ==(Object other) =>
      other is MediaModelRef &&
      other.namespace == namespace &&
      other.service == service &&
      other.id == id &&
      other.label == label;

  @override
  int get hashCode => Object.hash(namespace, service, id, label);

  @override
  String toString() => '$namespace/$service/$id ($label)';
}

/// One choice: a model through one service of one plugin namespace.
class MediaEntry {
  const MediaEntry({required this.namespace, required this.service, required this.model});

  final String namespace;
  final MediaService service;
  final MediaModel model;

  GenerateKind get kind => model.kind;

  MediaModelRef get ref => MediaModelRef(namespace: namespace, service: service.id, id: model.id, label: model.label);

  /// Unique across the catalogue.
  String get key => '$namespace\u0000${service.id}\u0000${model.id}';
}

/// One default the plugin names (`value.defaults`): the general pair, or the
/// image/video pair added in plugin 0.3.0.
class MediaDefault {
  const MediaDefault({required this.namespace, required this.service, required this.model, this.kind});

  final String namespace;
  final String service;
  final String model;

  /// Null for the legacy general default (`serviceId`/`modelId`).
  final GenerateKind? kind;
}

/// What the current host offers.
class MediaCatalog {
  const MediaCatalog({
    this.status = MediaCatalogStatus.ready,
    this.entries = const [],
    this.models = const {},
    this.defaults = const [],
  });

  static const loading = MediaCatalog(status: MediaCatalogStatus.loading);
  static const missing = MediaCatalog(status: MediaCatalogStatus.missing);

  final MediaCatalogStatus status;

  /// In the host's order: namespace, then service, then the service's list.
  final List<MediaEntry> entries;

  /// Every model the catalogue declares, by id, whether or not a service
  /// currently serves it (a disabled service or a missing key still lets the
  /// settings page name its models).
  final Map<String, MediaModel> models;

  /// Each namespace's `value.defaults`, in the host's order.
  final List<MediaDefault> defaults;

  MediaModel? modelOf(String id) => models[id];

  /// A catalogue this app can read: generation mode is possible here.
  bool get usable => status == MediaCatalogStatus.ready;

  /// Something to generate with right now.
  bool get configured => usable && entries.isNotEmpty;

  /// The kinds with at least one choice, image first.
  List<GenerateKind> get kinds => [
    for (final kind in GenerateKind.values)
      if (entries.any((e) => e.kind == kind)) kind,
  ];

  List<MediaEntry> of(GenerateKind kind) => [
    for (final e in entries)
      if (e.kind == kind) e,
  ];

  /// The one choice [ref] pins, of [kind]; null when it pins none (a bare
  /// name, a service since switched off).
  MediaEntry? resolve(MediaModelRef? ref, GenerateKind kind) {
    if (ref == null || !ref.pinned) return null;
    final found = [
      for (final e in of(kind))
        if (e.service.id == ref.service &&
            e.model.id == ref.id &&
            (ref.namespace == null || e.namespace == ref.namespace))
          e,
    ];
    return found.length == 1 ? found.single : null;
  }

  /// A header's model as a mode's (§4.6.5): by its marker, else by a name only
  /// one choice of [kind] has. Anything else stays an unpinned name.
  MediaModelRef refOfTag(GenerateModelTag tag, GenerateKind kind) {
    final found = [
      for (final e in of(kind))
        if (tag.marked ? e.service.id == tag.service && e.model.id == tag.id : e.model.label == tag.label) e,
    ];
    return found.length == 1 ? found.single.ref : MediaModelRef(label: tag.label);
  }

  /// A card's request as a mode's model: the tool result names the provider
  /// and the model, not the service, so it pins only when one choice fits.
  MediaModelRef? refOfRequest(MediaRequestInfo request, GenerateKind kind) {
    final id = request.model;
    final label = request.label;
    if (id == null && label == null) return null;
    final found = [
      for (final e in of(kind))
        if (id != null
            ? e.model.id == id && (request.provider == null || e.service.provider == request.provider)
            : e.model.label == label)
          e,
    ];
    return found.length == 1 ? found.single.ref : MediaModelRef(label: label ?? id!);
  }

  /// What a fresh mode of [kind] starts on, with the same order the plugin
  /// uses: the kind's service even when only its model went away, then the
  /// legacy service, then the first choice. Within that service: the kind's
  /// model, the legacy model, then the service's first model.
  MediaEntry? defaultFor(GenerateKind kind) {
    final choices = of(kind);
    if (choices.isEmpty) return null;
    MediaDefault? firstWhere(Iterable<MediaDefault> values, bool Function(MediaDefault) test) {
      for (final value in values) {
        if (test(value)) return value;
      }
      return null;
    }

    final kindDefault = firstWhere(defaults, (d) => d.kind == kind && d.service.isNotEmpty);
    final legacy = firstWhere(defaults, (d) => d.kind == null && d.service.isNotEmpty);
    MediaEntry? serviceEntry(MediaDefault? d) =>
        d == null ? null : choices.where((e) => e.namespace == d.namespace && e.service.id == d.service).firstOrNull;
    final selected = serviceEntry(kindDefault) ?? serviceEntry(legacy) ?? choices.first;
    final forService = [
      for (final e in choices)
        if (e.namespace == selected.namespace && e.service.id == selected.service.id) e,
    ];
    String? modelId;
    if (kindDefault != null && kindDefault.namespace == selected.namespace && kindDefault.model.isNotEmpty) {
      modelId = kindDefault.model;
    }
    if (modelId == null || !forService.any((e) => e.model.id == modelId)) {
      modelId = legacy != null && legacy.namespace == selected.namespace && legacy.model.isNotEmpty
          ? legacy.model
          : null;
    }
    return forService.where((e) => e.model.id == modelId).firstOrNull ?? forService.first;
  }
}

// ── Reading settings/describe ────────────────────────────────────────────────

/// The catalogue [view] carries, as sent; null when it carries none.
Object? mediaCatalogMetaOf(SettingsNamespaceView view) {
  final services = view.schema.fields?['services'];
  if (services == null) return null;
  // On the field itself (a transform): its effective array may not carry it.
  for (final node in [services, services.effective]) {
    final extra = node.meta.extra;
    if (extra is Map && extra.containsKey(mediaCatalogMetaKey)) return extra[mediaCatalogMetaKey];
  }
  return null;
}

/// Namespaces that carry a catalogue, in the host's order.
List<String> mediaNamespacesOf(Map<String, SettingsNamespaceView> namespaces) => [
  for (final view in namespaces.values)
    if (mediaCatalogMetaOf(view) != null) view.ns,
];

/// The provider templates [view]'s catalogue publishes, validated; the
/// app's own list when the plugin predates `presets` (0.2.x) or publishes
/// none this app can read. The plugin's list wins wholesale: a partially
/// readable newer list is still the host's answer.
List<MediaPreset> mediaPresetsOf(SettingsNamespaceView view) {
  final raw = mediaCatalogMetaOf(view);
  final list = raw is Map ? raw['presets'] : null;
  if (list is! List) return fallbackMediaPresets;
  final out = <MediaPreset>[];
  final ids = <String>{};
  for (final row in list) {
    final preset = _presetFrom(row);
    if (preset != null && ids.add(preset.id)) out.add(preset);
  }
  // An absent list means an older catalogue (use the app's list); an empty
  // list is the plugin saying it publishes none, and is honoured.
  return List.unmodifiable(out);
}

/// The provider templates of a plugin that predates `presets`; their model
/// ids are the ones the 0.2.x catalogue verified. The settings page filters
/// them through the live catalogue, so an id a newer catalogue dropped
/// simply doesn't appear.
const fallbackMediaPresets = <MediaPreset>[
  MediaPreset(
    id: 'ark-image',
    label: '火山方舟 · 图片',
    labelEn: 'Volcengine Ark · Image',
    provider: 'ark',
    profile: 'ark-image',
    baseUrl: 'https://ark.cn-beijing.volces.com',
    models: ['doubao-seedream-5-0-pro-260628'],
    kind: GenerateKind.image,
    keyGroup: 'ark',
  ),
  MediaPreset(
    id: 'ark-video',
    label: '火山方舟 · 视频',
    labelEn: 'Volcengine Ark · Video',
    provider: 'ark',
    profile: 'ark-video',
    baseUrl: 'https://ark.cn-beijing.volces.com',
    models: ['doubao-seedance-2-5-260628'],
    kind: GenerateKind.video,
    keyGroup: 'ark',
  ),
  MediaPreset(
    id: 'aliyun-image',
    label: '阿里云百炼 · 图片',
    labelEn: 'Alibaba Model Studio · Image',
    provider: 'aliyun',
    profile: 'ali-wan-image',
    baseUrl: 'https://dashscope.aliyuncs.com',
    models: ['wan2.7-image'],
    kind: GenerateKind.image,
    keyGroup: 'aliyun',
  ),
  MediaPreset(
    id: 'aliyun-video',
    label: '阿里云百炼 · 视频',
    labelEn: 'Alibaba Model Studio · Video',
    provider: 'aliyun',
    profile: 'ali-video',
    baseUrl: 'https://dashscope.aliyuncs.com',
    models: ['wan2.7-t2v-2026-06-12', 'wan2.7-i2v-2026-04-25'],
    kind: GenerateKind.video,
    keyGroup: 'aliyun',
  ),
  MediaPreset(
    id: 'siliconflow-image',
    label: '硅基流动 · 图片',
    labelEn: 'SiliconFlow · Image',
    provider: 'siliconflow',
    profile: 'silicon-image',
    baseUrl: 'https://api.siliconflow.cn',
    models: ['Qwen/Qwen-Image', 'Qwen/Qwen-Image-Edit-2509'],
    kind: GenerateKind.image,
    keyGroup: 'siliconflow',
  ),
  MediaPreset(
    id: 'siliconflow-video',
    label: '硅基流动 · 视频',
    labelEn: 'SiliconFlow · Video',
    provider: 'siliconflow',
    profile: 'silicon-video',
    baseUrl: 'https://api.siliconflow.cn',
    models: ['Wan-AI/Wan2.2-T2V-A14B', 'Wan-AI/Wan2.2-I2V-A14B'],
    kind: GenerateKind.video,
    keyGroup: 'siliconflow',
  ),
  MediaPreset(
    id: 'openai-image',
    label: 'OpenAI · 图片',
    labelEn: 'OpenAI · Image',
    provider: 'openai',
    profile: 'openai-gpt-image',
    baseUrl: 'https://api.openai.com/v1',
    models: ['gpt-image-2', 'gpt-image-2.5-sunburst', 'gpt-image-2.5-flare'],
    kind: GenerateKind.image,
    keyGroup: 'openai',
  ),
  MediaPreset(
    id: 'gemini-image',
    label: 'Gemini · 图片',
    labelEn: 'Gemini · Image',
    provider: 'gemini',
    profile: 'openai-compatible',
    baseUrl: 'https://generativelanguage.googleapis.com/v1beta/openai',
    responseFormat: 'b64_json',
    models: ['gemini-2.5-flash-image'],
    kind: GenerateKind.image,
    keyGroup: 'gemini',
  ),
<<<<<<< HEAD
  // ─── New providers added ──────────────────────────────────────────────────
  // Agnes AI
  MediaPreset(
    id: 'agnes-image',
    label: 'Agnes AI · 图片',
    labelEn: 'Agnes AI · Image',
    provider: 'agnes',
    profile: 'openai-compatible',
    baseUrl: 'https://api.agnes.ai/v1',
    models: ['agnes-image-v1'],
    kind: GenerateKind.image,
    keyGroup: 'agnes',
  ),
  // Alibaba (already have aliyun, but adding specific Alibaba presets)
  MediaPreset(
    id: 'alibaba-image',
    label: '阿里巴巴 · 图片',
    labelEn: 'Alibaba · Image',
    provider: 'alibaba',
    profile: 'openai-compatible',
    baseUrl: 'https://dashscope.aliyuncs.com',
    models: ['qwen-image', 'qwen-image-edit'],
    kind: GenerateKind.image,
    keyGroup: 'alibaba',
  ),
  MediaPreset(
    id: 'alibaba-coding',
    label: '阿里巴巴 · 编程',
    labelEn: 'Alibaba Coding',
    provider: 'alibaba',
    profile: 'openai-compatible',
    baseUrl: 'https://dashscope.aliyuncs.com',
    models: ['qwen2.5-coder-32b-instruct', 'qwen2.5-coder-7b-instruct'],
    kind: GenerateKind.image,
    keyGroup: 'alibaba',
  ),
  // Anthropic
  MediaPreset(
    id: 'anthropic-image',
    label: 'Anthropic · 图片',
    labelEn: 'Anthropic · Image',
    provider: 'anthropic',
    profile: 'anthropic',
    baseUrl: 'https://api.anthropic.com/v1',
    models: ['claude-3-5-sonnet-20241022', 'claude-3-5-haiku-20241022'],
    kind: GenerateKind.image,
    keyGroup: 'anthropic',
  ),
  // AssemblyAI
  MediaPreset(
    id: 'assemblyai-audio',
    label: 'AssemblyAI · 音频',
    labelEn: 'AssemblyAI · Audio',
    provider: 'assemblyai',
    profile: 'assemblyai',
    baseUrl: 'https://api.assemblyai.com/v2',
    models: ['assemblyai-speech-to-text', 'assemblyai-tts'],
    kind: GenerateKind.image,
    keyGroup: 'assemblyai',
  ),
  // AWS Bedrock
  MediaPreset(
    id: 'aws-bedrock-image',
    label: 'AWS Bedrock · 图片',
    labelEn: 'AWS Bedrock · Image',
    provider: 'aws-bedrock',
    profile: 'bedrock',
    baseUrl: 'https://bedrock-runtime.us-east-1.amazonaws.com',
    models: ['amazon.titan-image-generator-v2', 'stability.stable-diffusion-xl-v1'],
    kind: GenerateKind.image,
    keyGroup: 'aws-bedrock',
  ),
  MediaPreset(
    id: 'aws-bedrock-video',
    label: 'AWS Bedrock · 视频',
    labelEn: 'AWS Bedrock · Video',
    provider: 'aws-bedrock',
    profile: 'bedrock-video',
    baseUrl: 'https://bedrock-runtime.us-east-1.amazonaws.com',
    models: ['amazon.nova-reel-v1:0'],
    kind: GenerateKind.video,
    keyGroup: 'aws-bedrock',
  ),
  // AWS Polly
  MediaPreset(
    id: 'aws-polly-audio',
    label: 'AWS Polly · 语音',
    labelEn: 'AWS Polly · Speech',
    provider: 'aws-polly',
    profile: 'polly',
    baseUrl: 'https://polly.us-east-1.amazonaws.com',
    models: ['polly-neural-tts'],
    kind: GenerateKind.image,
    keyGroup: 'aws-polly',
  ),
  // Azure OpenAI
  MediaPreset(
    id: 'azure-openai-image',
    label: 'Azure OpenAI · 图片',
    labelEn: 'Azure OpenAI · Image',
    provider: 'azure-openai',
    profile: 'azure-openai',
    baseUrl: 'https://{resource}.openai.azure.com',
    models: ['dall-e-3', 'gpt-image-1'],
    kind: GenerateKind.image,
    keyGroup: 'azure-openai',
  ),
  // B.AI
  MediaPreset(
    id: 'bai-image',
    label: 'B.AI · 图片',
    labelEn: 'B.AI · Image',
    provider: 'bai',
    profile: 'openai-compatible',
    baseUrl: 'https://api.bai.chat/v1',
    models: ['bai-image-v1'],
    kind: GenerateKind.image,
    keyGroup: 'bai',
  ),
  // Baidu Qianfan
  MediaPreset(
    id: 'baidu-qianfan-image',
    label: '百度千帆 · 图片',
    labelEn: 'Baidu Qianfan · Image',
    provider: 'baidu-qianfan',
    profile: 'qianfan',
    baseUrl: 'https://qianfan.baidubce.com/v2',
    models: ['ernie-vilg-v2', 'sd-xl-base-1.0'],
    kind: GenerateKind.image,
    keyGroup: 'baidu-qianfan',
  ),
  // Black Forest Labs
  MediaPreset(
    id: 'black-forest-labs-image',
    label: 'Black Forest Labs · 图片',
    labelEn: 'Black Forest Labs · Image',
    provider: 'black-forest-labs',
    profile: 'openai-compatible',
    baseUrl: 'https://api.bfl.ml/v1',
    models: ['flux-1.1-pro', 'flux-1-dev', 'flux-1-schnell'],
    kind: GenerateKind.image,
    keyGroup: 'black-forest-labs',
  ),
  // BluesMinds
  MediaPreset(
    id: 'bluesminds-image',
    label: 'BluesMinds · 图片',
    labelEn: 'BluesMinds · Image',
    provider: 'bluesminds',
    profile: 'openai-compatible',
    baseUrl: 'https://api.bluesminds.ai/v1',
    models: ['bluesminds-image-v1'],
    kind: GenerateKind.image,
    keyGroup: 'bluesminds',
  ),
  // Brave Search
  MediaPreset(
    id: 'brave-search',
    label: 'Brave Search · 搜索',
    labelEn: 'Brave Search · Search',
    provider: 'brave-search',
    profile: 'brave-search',
    baseUrl: 'https://api.search.brave.com/res/v1',
    models: ['brave-web-search'],
    kind: GenerateKind.image,
    keyGroup: 'brave-search',
  ),
  // Cartesia
  MediaPreset(
    id: 'cartesia-audio',
    label: 'Cartesia · 语音',
    labelEn: 'Cartesia · Speech',
    provider: 'cartesia',
    profile: 'cartesia',
    baseUrl: 'https://api.cartesia.ai/v1',
    models: ['sonic-english', 'sonic-multilingual'],
    kind: GenerateKind.image,
    keyGroup: 'cartesia',
  ),
  // Cerebras
  MediaPreset(
    id: 'cerebras-image',
    label: 'Cerebras · 图片',
    labelEn: 'Cerebras · Image',
    provider: 'cerebras',
    profile: 'openai-compatible',
    baseUrl: 'https://api.cerebras.ai/v1',
    models: ['cerebras-llama-3.1-70b', 'cerebras-llama-3.1-8b'],
    kind: GenerateKind.image,
    keyGroup: 'cerebras',
  ),
  // Chutes AI
  MediaPreset(
    id: 'chutes-image',
    label: 'Chutes AI · 图片',
    labelEn: 'Chutes AI · Image',
    provider: 'chutes',
    profile: 'openai-compatible',
    baseUrl: 'https://api.chutes.ai/v1',
    models: ['chutes-flux', 'chutes-sdxl'],
    kind: GenerateKind.image,
    keyGroup: 'chutes',
  ),
  // Cloudflare
  MediaPreset(
    id: 'cloudflare-image',
    label: 'Cloudflare · 图片',
    labelEn: 'Cloudflare · Image',
    provider: 'cloudflare',
    profile: 'cloudflare',
    baseUrl: 'https://api.cloudflare.com/client/v4/accounts/{account_id}/ai/run',
    models: ['@cf/black-forest-labs/flux-1-schnell', '@cf/runwayml/stable-diffusion-v1-5'],
    kind: GenerateKind.image,
    keyGroup: 'cloudflare',
  ),
  // Cohere
  MediaPreset(
    id: 'cohere-image',
    label: 'Cohere · 图片',
    labelEn: 'Cohere · Image',
    provider: 'cohere',
    profile: 'cohere',
    baseUrl: 'https://api.cohere.ai/v1',
    models: ['cohere-embed-v3', 'command-r-plus'],
    kind: GenerateKind.image,
    keyGroup: 'cohere',
  ),
  // ComfyUI
  MediaPreset(
    id: 'comfyui-image',
    label: 'ComfyUI · 图片',
    labelEn: 'ComfyUI · Image',
    provider: 'comfyui',
    profile: 'comfyui',
    baseUrl: 'http://localhost:8188',
    models: ['comfyui-sdxl', 'comfyui-flux'],
    kind: GenerateKind.image,
    keyGroup: 'comfyui',
  ),
  // Command Code
  MediaPreset(
    id: 'command-code',
    label: 'Command Code · 编程',
    labelEn: 'Command Code · Coding',
    provider: 'command-code',
    profile: 'openai-compatible',
    baseUrl: 'https://api.commandcode.ai/v1',
    models: ['command-code-7b', 'command-code-34b'],
    kind: GenerateKind.image,
    keyGroup: 'command-code',
  ),
  // Dahl Inference
  MediaPreset(
    id: 'dahl-inference',
    label: 'Dahl Inference · 推理',
    labelEn: 'Dahl Inference · Inference',
    provider: 'dahl',
    profile: 'openai-compatible',
    baseUrl: 'https://api.dahl.ai/v1',
    models: ['dahl-llama-3.1-70b', 'dahl-llama-3.1-8b'],
    kind: GenerateKind.image,
    keyGroup: 'dahl',
  ),
  // Deepgram
  MediaPreset(
    id: 'deepgram-audio',
    label: 'Deepgram · 音频',
    labelEn: 'Deepgram · Audio',
    provider: 'deepgram',
    profile: 'deepgram',
    baseUrl: 'https://api.deepgram.com/v1',
    models: ['nova-2', 'nova-3', 'aura-tts'],
    kind: GenerateKind.image,
    keyGroup: 'deepgram',
  ),
  // DeepRelay
  MediaPreset(
    id: 'deeprelay',
    label: 'DeepRelay · 中继',
    labelEn: 'DeepRelay · Relay',
    provider: 'deeprelay',
    profile: 'openai-compatible',
    baseUrl: 'https://api.deeprelay.ai/v1',
    models: ['deeprelay-proxy'],
    kind: GenerateKind.image,
    keyGroup: 'deeprelay',
  ),
  // DeepSeek
  MediaPreset(
    id: 'deepseek-image',
    label: 'DeepSeek · 图片',
    labelEn: 'DeepSeek · Image',
    provider: 'deepseek',
    profile: 'openai-compatible',
    baseUrl: 'https://api.deepseek.com/v1',
    models: ['deepseek-vl2', 'deepseek-coder'],
    kind: GenerateKind.image,
    keyGroup: 'deepseek',
  ),
  // ElevenLabs
  MediaPreset(
    id: 'elevenlabs-audio',
    label: 'ElevenLabs · 语音',
    labelEn: 'ElevenLabs · Speech',
    provider: 'elevenlabs',
    profile: 'elevenlabs',
    baseUrl: 'https://api.elevenlabs.io/v1',
    models: ['elevenlabs-tts', 'elevenlabs-sts'],
    kind: GenerateKind.image,
    keyGroup: 'elevenlabs',
  ),
  // Exa
  MediaPreset(
    id: 'exa-search',
    label: 'Exa · 搜索',
    labelEn: 'Exa · Search',
    provider: 'exa',
    profile: 'exa',
    baseUrl: 'https://api.exa.ai',
    models: ['exa-search', 'exa-deep-research'],
    kind: GenerateKind.image,
    keyGroup: 'exa',
  ),
  // Fal.ai
  MediaPreset(
    id: 'fal-image',
    label: 'Fal.ai · 图片',
    labelEn: 'Fal.ai · Image',
    provider: 'fal',
    profile: 'fal',
    baseUrl: 'https://queue.fal.run',
    models: ['fal-flux', 'fal-sdxl', 'fal-flux-pro'],
    kind: GenerateKind.image,
    keyGroup: 'fal',
  ),
  MediaPreset(
    id: 'fal-video',
    label: 'Fal.ai · 视频',
    labelEn: 'Fal.ai · Video',
    provider: 'fal',
    profile: 'fal-video',
    baseUrl: 'https://queue.fal.run',
    models: ['fal-video-kling', 'fal-video-luma', 'fal-video-svd'],
    kind: GenerateKind.video,
    keyGroup: 'fal',
  ),
  // Featherless
  MediaPreset(
    id: 'featherless-image',
    label: 'Featherless · 图片',
    labelEn: 'Featherless · Image',
    provider: 'featherless',
    profile: 'openai-compatible',
    baseUrl: 'https://api.featherless.ai/v1',
    models: ['featherless-flux', 'featherless-sdxl'],
    kind: GenerateKind.image,
    keyGroup: 'featherless',
  ),
  // Firecrawl
  MediaPreset(
    id: 'firecrawl',
    label: 'Firecrawl · 爬虫',
    labelEn: 'Firecrawl · Crawler',
    provider: 'firecrawl',
    profile: 'firecrawl',
    baseUrl: 'https://api.firecrawl.dev/v1',
    models: ['firecrawl-scrape', 'firecrawl-crawl'],
    kind: GenerateKind.image,
    keyGroup: 'firecrawl',
  ),
  // Fireworks AI
  MediaPreset(
    id: 'fireworks-image',
    label: 'Fireworks AI · 图片',
    labelEn: 'Fireworks AI · Image',
    provider: 'fireworks',
    profile: 'openai-compatible',
    baseUrl: 'https://api.fireworks.ai/inference/v1',
    models: ['fireworks-flux', 'fireworks-sdxl', 'fireworks-llama-3.1-70b'],
    kind: GenerateKind.image,
    keyGroup: 'fireworks',
  ),
  MediaPreset(
    id: 'fireworks-video',
    label: 'Fireworks AI · 视频',
    labelEn: 'Fireworks AI · Video',
    provider: 'fireworks',
    profile: 'fireworks-video',
    baseUrl: 'https://api.fireworks.ai/inference/v1',
    models: ['fireworks-video-gen'],
    kind: GenerateKind.video,
    keyGroup: 'fireworks',
  ),
  // Fish Audio
  MediaPreset(
    id: 'fish-audio',
    label: 'Fish Audio · 音频',
    labelEn: 'Fish Audio · Audio',
    provider: 'fish-audio',
    profile: 'fish-audio',
    baseUrl: 'https://api.fish.audio/v1',
    models: ['fish-tts', 'fish-vc'],
    kind: GenerateKind.image,
    keyGroup: 'fish-audio',
  ),
  // Gemini (already exists, but adding more models)
  MediaPreset(
    id: 'gemini-image-v2',
    label: 'Gemini · 图片 (新)',
    labelEn: 'Gemini · Image (New)',
    provider: 'gemini',
    profile: 'openai-compatible',
    baseUrl: 'https://generativelanguage.googleapis.com/v1beta/openai',
    responseFormat: 'b64_json',
    models: ['gemini-2.5-flash-image', 'gemini-2.5-pro-image'],
    kind: GenerateKind.image,
    keyGroup: 'gemini',
  ),
  // GLM (China)
  MediaPreset(
    id: 'glm-image',
    label: 'GLM · 图片',
    labelEn: 'GLM · Image',
    provider: 'glm',
    profile: 'openai-compatible',
    baseUrl: 'https://open.bigmodel.cn/api/paas/v4',
    models: ['glm-4v-plus', 'glm-4v'],
    kind: GenerateKind.image,
    keyGroup: 'glm',
  ),
  // Google PSE
  MediaPreset(
    id: 'google-pse-search',
    label: 'Google PSE · 搜索',
    labelEn: 'Google PSE · Search',
    provider: 'google-pse',
    profile: 'google-pse',
    baseUrl: 'https://www.googleapis.com/customsearch/v1',
    models: ['google-custom-search'],
    kind: GenerateKind.image,
    keyGroup: 'google-pse',
  ),
  // Groq
  MediaPreset(
    id: 'groq-image',
    label: 'Groq · 图片',
    labelEn: 'Groq · Image',
    provider: 'groq',
    profile: 'openai-compatible',
    baseUrl: 'https://api.groq.com/openai/v1',
    models: ['groq-llama-3.1-70b', 'groq-llama-3.1-8b', 'groq-mixtral-8x7b'],
    kind: GenerateKind.image,
    keyGroup: 'groq',
  ),
  // HuggingFace
  MediaPreset(
    id: 'huggingface-image',
    label: 'HuggingFace · 图片',
    labelEn: 'HuggingFace · Image',
    provider: 'huggingface',
    profile: 'huggingface',
    baseUrl: 'https://api-inference.huggingface.co',
    models: ['black-forest-labs/FLUX.1-schnell', 'stabilityai/stable-diffusion-xl-base-1.0'],
    kind: GenerateKind.image,
    keyGroup: 'huggingface',
  ),
  // Hyperbolic
  MediaPreset(
    id: 'hyperbolic-image',
    label: 'Hyperbolic · 图片',
    labelEn: 'Hyperbolic · Image',
    provider: 'hyperbolic',
    profile: 'openai-compatible',
    baseUrl: 'https://api.hyperbolic.xyz/v1',
    models: ['hyperbolic-flux', 'hyperbolic-sdxl', 'hyperbolic-llama-3.1-70b'],
    kind: GenerateKind.image,
    keyGroup: 'hyperbolic',
  ),
  // Inworld TTS
  MediaPreset(
    id: 'inworld-tts',
    label: 'Inworld · TTS',
    labelEn: 'Inworld · TTS',
    provider: 'inworld',
    profile: 'inworld',
    baseUrl: 'https://api.inworld.ai/v1',
    models: ['inworld-tts'],
    kind: GenerateKind.image,
    keyGroup: 'inworld',
  ),
  // Jina AI
  MediaPreset(
    id: 'jina-image',
    label: 'Jina AI · 图片',
    labelEn: 'Jina AI · Image',
    provider: 'jina',
    profile: 'jina',
    baseUrl: 'https://api.jina.ai/v1',
    models: ['jina-clip-v2', 'jina-embeddings-v3'],
    kind: GenerateKind.image,
    keyGroup: 'jina',
  ),
  MediaPreset(
    id: 'jina-reader',
    label: 'Jina Reader · 阅读',
    labelEn: 'Jina Reader · Reader',
    provider: 'jina',
    profile: 'jina-reader',
    baseUrl: 'https://r.jina.ai',
    models: ['jina-reader'],
    kind: GenerateKind.image,
    keyGroup: 'jina',
  ),
  // Kilo Gateway
  MediaPreset(
    id: 'kilo-gateway',
    label: 'Kilo Gateway · 网关',
    labelEn: 'Kilo Gateway · Gateway',
    provider: 'kilo-gateway',
    profile: 'kilo-gateway',
    baseUrl: 'https://gateway.kilo.ai/v1',
    models: ['kilo-gateway-proxy'],
    kind: GenerateKind.image,
    keyGroup: 'kilo-gateway',
  ),
  // Linkup
  MediaPreset(
    id: 'linkup-search',
    label: 'Linkup · 搜索',
    labelEn: 'Linkup · Search',
    provider: 'linkup',
    profile: 'linkup',
    baseUrl: 'https://api.linkup.so/v1',
    models: ['linkup-search'],
    kind: GenerateKind.image,
    keyGroup: 'linkup',
  ),
  // LLM7
  MediaPreset(
    id: 'llm7',
    label: 'LLM7 · 模型',
    labelEn: 'LLM7 · Model',
    provider: 'llm7',
    profile: 'openai-compatible',
    baseUrl: 'https://api.llm7.io/v1',
    models: ['llm7-70b', 'llm7-7b'],
    kind: GenerateKind.image,
    keyGroup: 'llm7',
  ),
  // Minimax (China)
  MediaPreset(
    id: 'minimax-image',
    label: 'MiniMax · 图片',
    labelEn: 'MiniMax · Image',
    provider: 'minimax',
    profile: 'minimax',
    baseUrl: 'https://api.minimax.chat/v1',
    models: ['minimax-abab6.5-image', 'minimax-video-01'],
    kind: GenerateKind.image,
    keyGroup: 'minimax',
  ),
  MediaPreset(
    id: 'minimax-video',
    label: 'MiniMax · 视频',
    labelEn: 'MiniMax · Video',
    provider: 'minimax',
    profile: 'minimax-video',
    baseUrl: 'https://api.minimax.chat/v1',
    models: ['minimax-video-01'],
    kind: GenerateKind.video,
    keyGroup: 'minimax',
  ),
  // Minimax Coding
  MediaPreset(
    id: 'minimax-coding',
    label: 'MiniMax · 编程',
    labelEn: 'MiniMax · Coding',
    provider: 'minimax',
    profile: 'openai-compatible',
    baseUrl: 'https://api.minimax.chat/v1',
    models: ['minimax-coder-7b'],
    kind: GenerateKind.image,
    keyGroup: 'minimax',
  ),
  // Mistral
  MediaPreset(
    id: 'mistral-image',
    label: 'Mistral · 图片',
    labelEn: 'Mistral · Image',
    provider: 'mistral',
    profile: 'mistral',
    baseUrl: 'https://api.mistral.ai/v1',
    models: ['mistral-large-2', 'mistral-nemo', 'pixtral-12b'],
    kind: GenerateKind.image,
    keyGroup: 'mistral',
  ),
  // MMF
  MediaPreset(
    id: 'mmf-image',
    label: 'MMF · 图片',
    labelEn: 'MMF · Image',
    provider: 'mmf',
    profile: 'openai-compatible',
    baseUrl: 'https://api.mmf.ai/v1',
    models: ['mmf-flux', 'mmf-sdxl'],
    kind: GenerateKind.image,
    keyGroup: 'mmf',
  ),
  // Morph
  MediaPreset(
    id: 'morph-image',
    label: 'Morph · 图片',
    labelEn: 'Morph · Image',
    provider: 'morph',
    profile: 'openai-compatible',
    baseUrl: 'https://api.morph.ai/v1',
    models: ['morph-image-v1'],
    kind: GenerateKind.image,
    keyGroup: 'morph',
  ),
  // Nace Drex
  MediaPreset(
    id: 'nace-drex',
    label: 'Nace Drex · 模型',
    labelEn: 'Nace Drex · Model',
    provider: 'nace-drex',
    profile: 'openai-compatible',
    baseUrl: 'https://api.nacedrex.com/v1',
    models: ['nacedrex-7b', 'nacedrex-34b'],
    kind: GenerateKind.image,
    keyGroup: 'nace-drex',
  ),
  // NanoBanana API
  MediaPreset(
    id: 'nanobanana',
    label: 'NanoBanana · API',
    labelEn: 'NanoBanana · API',
    provider: 'nanobanana',
    profile: 'openai-compatible',
    baseUrl: 'https://api.nanobanana.com/v1',
    models: ['nanobanana-v1'],
    kind: GenerateKind.image,
    keyGroup: 'nanobanana',
  ),
  // Nebius AI
  MediaPreset(
    id: 'nebius-image',
    label: 'Nebius AI · 图片',
    labelEn: 'Nebius AI · Image',
    provider: 'nebius',
    profile: 'openai-compatible',
    baseUrl: 'https://api.studio.nebius.com/v1',
    models: ['nebius-flux', 'nebius-sdxl', 'nebius-llama-3.1-70b'],
    kind: GenerateKind.image,
    keyGroup: 'nebius',
  ),
  // NVIDIA NIM
  MediaPreset(
    id: 'nvidia-nim-image',
    label: 'NVIDIA NIM · 图片',
    labelEn: 'NVIDIA NIM · Image',
    provider: 'nvidia-nim',
    profile: 'nvidia-nim',
    baseUrl: 'https://integrate.api.nvidia.com/v1',
    models: ['nvidia/nim-flux', 'nvidia/nim-sdxl', 'nvidia/nim-llama-3.1-70b'],
    kind: GenerateKind.image,
    keyGroup: 'nvidia-nim',
  ),
  // Ollama Cloud
  MediaPreset(
    id: 'ollama-cloud-image',
    label: 'Ollama Cloud · 图片',
    labelEn: 'Ollama Cloud · Image',
    provider: 'ollama-cloud',
    profile: 'ollama',
    baseUrl: 'https://ollama.com/api',
    models: ['llama3.1:70b', 'llama3.1:8b', 'llama3.1:70b-instruct'],
    kind: GenerateKind.image,
    keyGroup: 'ollama-cloud',
  ),
  // Ollama Local
  MediaPreset(
    id: 'ollama-local-image',
    label: 'Ollama Local · 图片',
    labelEn: 'Ollama Local · Image',
    provider: 'ollama-local',
    profile: 'ollama',
    baseUrl: 'http://localhost:11434',
    models: ['llama3.1:70b', 'llama3.1:8b', 'phi3:14b', 'qwen2.5:72b'],
    kind: GenerateKind.image,
    keyGroup: 'ollama-local',
  ),
  // Ollama Search
  MediaPreset(
    id: 'ollama-search',
    label: 'Ollama Search · 搜索',
    labelEn: 'Ollama Search · Search',
    provider: 'ollama-search',
    profile: 'ollama-search',
    baseUrl: 'https://ollama.com/search',
    models: ['ollama-model-search'],
    kind: GenerateKind.image,
    keyGroup: 'ollama-search',
  ),
  // OpenAI (already exists, adding more models)
  MediaPreset(
    id: 'openai-image-v2',
    label: 'OpenAI · 图片 (新)',
    labelEn: 'OpenAI · Image (New)',
    provider: 'openai',
    profile: 'openai-gpt-image',
    baseUrl: 'https://api.openai.com/v1',
    models: ['gpt-image-2', 'gpt-image-2.5-sunburst', 'gpt-image-2.5-flare', 'dall-e-3', 'dall-e-2'],
    kind: GenerateKind.image,
    keyGroup: 'openai',
  ),
  // OpenCode Go
  MediaPreset(
    id: 'opencode-go',
    label: 'OpenCode Go · 编程',
    labelEn: 'OpenCode Go · Coding',
    provider: 'opencode-go',
    profile: 'openai-compatible',
    baseUrl: 'https://api.opencode.ai/v1',
    models: ['opencode-go-7b', 'opencode-go-34b'],
    kind: GenerateKind.image,
    keyGroup: 'opencode-go',
  ),
  // OpenCode Zen
  MediaPreset(
    id: 'opencode-zen',
    label: 'OpenCode Zen · 禅',
    labelEn: 'OpenCode Zen · Zen',
    provider: 'opencode-zen',
    profile: 'openai-compatible',
    baseUrl: 'https://api.opencode.ai/v1',
    models: ['opencode-zen-7b', 'opencode-zen-34b'],
    kind: GenerateKind.image,
    keyGroup: 'opencode-zen',
  ),
  // OpenDesign Go
  MediaPreset(
    id: 'opendesign-go',
    label: 'OpenDesign Go · 设计',
    labelEn: 'OpenDesign Go · Design',
    provider: 'opendesign-go',
    profile: 'openai-compatible',
    baseUrl: 'https://api.opendesign.ai/v1',
    models: ['opendesign-go-v1'],
    kind: GenerateKind.image,
    keyGroup: 'opendesign-go',
  ),
  // OpenRouter
  MediaPreset(
    id: 'openrouter-image',
    label: 'OpenRouter · 图片',
    labelEn: 'OpenRouter · Image',
    provider: 'openrouter',
    profile: 'openrouter',
    baseUrl: 'https://openrouter.ai/api/v1',
    models: ['openrouter/auto', 'openrouter/flux', 'openrouter/sdxl', 'openrouter/gpt-4o'],
    kind: GenerateKind.image,
    keyGroup: 'openrouter',
  ),
  // Perplexity
  MediaPreset(
    id: 'perplexity-search',
    label: 'Perplexity · 搜索',
    labelEn: 'Perplexity · Search',
    provider: 'perplexity',
    profile: 'perplexity',
    baseUrl: 'https://api.perplexity.ai',
    models: ['perplexity-sonar', 'perplexity-sonar-pro', 'perplexity-sonar-large'],
    kind: GenerateKind.image,
    keyGroup: 'perplexity',
  ),
  MediaPreset(
    id: 'perplexity-agent',
    label: 'Perplexity Agent · 代理',
    labelEn: 'Perplexity Agent · Agent',
    provider: 'perplexity',
    profile: 'perplexity-agent',
    baseUrl: 'https://api.perplexity.ai',
    models: ['perplexity-agent'],
    kind: GenerateKind.image,
    keyGroup: 'perplexity',
  ),
  // PlayHT
  MediaPreset(
    id: 'playht-audio',
    label: 'PlayHT · 语音',
    labelEn: 'PlayHT · Speech',
    provider: 'playht',
    profile: 'playht',
    baseUrl: 'https://api.play.ht/api/v2',
    models: ['playht-tts', 'playht-voice-clone'],
    kind: GenerateKind.image,
    keyGroup: 'playht',
  ),
  // Poolside
  MediaPreset(
    id: 'poolside-coding',
    label: 'Poolside · 编程',
    labelEn: 'Poolside · Coding',
    provider: 'poolside',
    profile: 'openai-compatible',
    baseUrl: 'https://api.poolside.ai/v1',
    models: ['poolside-coder-7b', 'poolside-coder-34b'],
    kind: GenerateKind.image,
    keyGroup: 'poolside',
  ),
  // QwenCloud
  MediaPreset(
    id: 'qwencloud-image',
    label: 'QwenCloud · 图片',
    labelEn: 'QwenCloud · Image',
    provider: 'qwencloud',
    profile: 'openai-compatible',
    baseUrl: 'https://dashscope.aliyuncs.com',
    models: ['qwen2.5-vl-72b', 'qwen2.5-vl-7b', 'qwen-image'],
    kind: GenerateKind.image,
    keyGroup: 'qwencloud',
  ),
  // Recraft
  MediaPreset(
    id: 'recraft-image',
    label: 'Recraft · 图片',
    labelEn: 'Recraft · Image',
    provider: 'recraft',
    profile: 'recraft',
    baseUrl: 'https://api.recraft.ai/v1',
    models: ['recraft-v3', 'recraft-v2'],
    kind: GenerateKind.image,
    keyGroup: 'recraft',
  ),
  // Runcrate
  MediaPreset(
    id: 'runcrate',
    label: 'Runcrate · 运行',
    labelEn: 'Runcrate · Run',
    provider: 'runcrate',
    profile: 'openai-compatible',
    baseUrl: 'https://api.runcrate.com/v1',
    models: ['runcrate-runner'],
    kind: GenerateKind.image,
    keyGroup: 'runcrate',
  ),
  // Runway ML
  MediaPreset(
    id: 'runway-image',
    label: 'Runway ML · 图片',
    labelEn: 'Runway ML · Image',
    provider: 'runway',
    profile: 'runway',
    baseUrl: 'https://api.runwayml.com/v1',
    models: ['runway-gen-3', 'runway-gen-2'],
    kind: GenerateKind.image,
    keyGroup: 'runway',
  ),
  MediaPreset(
    id: 'runway-video',
    label: 'Runway ML · 视频',
    labelEn: 'Runway ML · Video',
    provider: 'runway',
    profile: 'runway-video',
    baseUrl: 'https://api.runwayml.com/v1',
    models: ['runway-gen-3', 'runway-gen-2'],
    kind: GenerateKind.video,
    keyGroup: 'runway',
  ),
  // SambaNova
  MediaPreset(
    id: 'sambanova-image',
    label: 'SambaNova · 图片',
    labelEn: 'SambaNova · Image',
    provider: 'sambanova',
    profile: 'openai-compatible',
    baseUrl: 'https://api.sambanova.ai/v1',
    models: ['sambanova-llama-3.1-70b', 'sambanova-llama-3.1-8b'],
    kind: GenerateKind.image,
    keyGroup: 'sambanova',
  ),
  // SD WebUI
  MediaPreset(
    id: 'sd-webui-image',
    label: 'SD WebUI · 图片',
    labelEn: 'SD WebUI · Image',
    provider: 'sd-webui',
    profile: 'sd-webui',
    baseUrl: 'http://localhost:7860',
    models: ['sd-webui-sdxl', 'sd-webui-flux', 'sd-webui-1.5'],
    kind: GenerateKind.image,
    keyGroup: 'sd-webui',
  ),
  // SearchAPI
  MediaPreset(
    id: 'searchapi',
    label: 'SearchAPI · 搜索',
    labelEn: 'SearchAPI · Search',
    provider: 'searchapi',
    profile: 'searchapi',
    baseUrl: 'https://api.searchapi.io/v1',
    models: ['searchapi-google', 'searchapi-bing', 'searchapi-duckduckgo'],
    kind: GenerateKind.image,
    keyGroup: 'searchapi',
  ),
  // Self-hosted Embedding
  MediaPreset(
    id: 'self-hosted-embedding',
    label: '自托管嵌入',
    labelEn: 'Self-hosted Embedding',
    provider: 'self-hosted-embedding',
    profile: 'openai-compatible',
    baseUrl: 'http://localhost:8080',
    models: ['bge-large-zh', 'bge-large-en', 'e5-large-v2'],
    kind: GenerateKind.image,
    keyGroup: 'self-hosted-embedding',
  ),
  // Self-hosted STT
  MediaPreset(
    id: 'self-hosted-stt',
    label: '自托管语音识别',
    labelEn: 'Self-hosted STT',
    provider: 'self-hosted-stt',
    profile: 'self-hosted-stt',
    baseUrl: 'http://localhost:8081',
    models: ['whisper-large-v3', 'faster-whisper-large'],
    kind: GenerateKind.image,
    keyGroup: 'self-hosted-stt',
  ),
  // Self-hosted TTS
  MediaPreset(
    id: 'self-hosted-tts',
    label: '自托管语音合成',
    labelEn: 'Self-hosted TTS',
    provider: 'self-hosted-tts',
    profile: 'self-hosted-tts',
    baseUrl: 'http://localhost:8082',
    models: ['piper-tts', 'coqui-tts', 'bark-tts'],
    kind: GenerateKind.image,
    keyGroup: 'self-hosted-tts',
  ),
  // SenseNova
  MediaPreset(
    id: 'sensenova-image',
    label: 'SenseNova · 图片',
    labelEn: 'SenseNova · Image',
    provider: 'sensenova',
    profile: 'sensenova',
    baseUrl: 'https://api.sensenova.cn/v1',
    models: ['sensenova-5.5', 'sensenova-4.0'],
    kind: GenerateKind.image,
    keyGroup: 'sensenova',
  ),
  MediaPreset(
    id: 'sensenova-intl-image',
    label: 'SenseNova Intl · 图片',
    labelEn: 'SenseNova Intl · Image',
    provider: 'sensenova-intl',
    profile: 'sensenova',
    baseUrl: 'https://api.sensenova.cn/v1',
    models: ['sensenova-5.5-intl', 'sensenova-4.0-intl'],
    kind: GenerateKind.image,
    keyGroup: 'sensenova',
  ),
  // Serper
  MediaPreset(
    id: 'serper-search',
    label: 'Serper · 搜索',
    labelEn: 'Serper · Search',
    provider: 'serper',
    profile: 'serper',
    baseUrl: 'https://google.serper.dev',
    models: ['serper-search', 'serper-news', 'serper-places'],
    kind: GenerateKind.image,
    keyGroup: 'serper',
  ),
  // SiliconFlow (already exists, adding more models)
  MediaPreset(
    id: 'siliconflow-image-v2',
    label: '硅基流动 · 图片 (新)',
    labelEn: 'SiliconFlow · Image (New)',
    provider: 'siliconflow',
    profile: 'silicon-image',
    baseUrl: 'https://api.siliconflow.cn',
    models: ['Qwen/Qwen-Image', 'Qwen/Qwen-Image-Edit-2509', 'black-forest-labs/FLUX.1-schnell', 'stabilityai/stable-diffusion-xl-base-1.0'],
    kind: GenerateKind.image,
    keyGroup: 'siliconflow',
  ),
  // Stability AI
  MediaPreset(
    id: 'stability-image',
    label: 'Stability AI · 图片',
    labelEn: 'Stability AI · Image',
    provider: 'stability',
    profile: 'stability',
    baseUrl: 'https://api.stability.ai/v2beta',
    models: ['stable-diffusion-3.5-large', 'stable-diffusion-3.5-medium', 'stable-diffusion-xl-1.0'],
    kind: GenerateKind.image,
    keyGroup: 'stability',
  ),
  MediaPreset(
    id: 'stability-video',
    label: 'Stability AI · 视频',
    labelEn: 'Stability AI · Video',
    provider: 'stability',
    profile: 'stability-video',
    baseUrl: 'https://api.stability.ai/v2beta',
    models: ['stable-video-diffusion'],
    kind: GenerateKind.video,
    keyGroup: 'stability',
  ),
  // Synthetic
  MediaPreset(
    id: 'synthetic-image',
    label: 'Synthetic · 图片',
    labelEn: 'Synthetic · Image',
    provider: 'synthetic',
    profile: 'openai-compatible',
    baseUrl: 'https://api.synthetic.ai/v1',
    models: ['synthetic-flux', 'synthetic-sdxl'],
    kind: GenerateKind.image,
    keyGroup: 'synthetic',
  ),
  // Tavily
  MediaPreset(
    id: 'tavily-search',
    label: 'Tavily · 搜索',
    labelEn: 'Tavily · Search',
    provider: 'tavily',
    profile: 'tavily',
    baseUrl: 'https://api.tavily.com/v1',
    models: ['tavily-search', 'tavily-extract'],
    kind: GenerateKind.image,
    keyGroup: 'tavily',
  ),
  // Tencent Hunyuan
  MediaPreset(
    id: 'tencent-hunyuan-image',
    label: '腾讯混元 · 图片',
    labelEn: 'Tencent Hunyuan · Image',
    provider: 'tencent-hunyuan',
    profile: 'hunyuan',
    baseUrl: 'https://api.hunyuan.cloud.tencent.com/v1',
    models: ['hunyuan-image-1.0', 'hunyuan-video-1.0'],
    kind: GenerateKind.image,
    keyGroup: 'tencent-hunyuan',
  ),
  MediaPreset(
    id: 'tencent-hunyuan-video',
    label: '腾讯混元 · 视频',
    labelEn: 'Tencent Hunyuan · Video',
    provider: 'tencent-hunyuan',
    profile: 'hunyuan-video',
    baseUrl: 'https://api.hunyuan.cloud.tencent.com/v1',
    models: ['hunyuan-video-1.0'],
    kind: GenerateKind.video,
    keyGroup: 'tencent-hunyuan',
  ),
  // TinyFish
  MediaPreset(
    id: 'tinyfish',
    label: 'TinyFish · 模型',
    labelEn: 'TinyFish · Model',
    provider: 'tinyfish',
    profile: 'openai-compatible',
    baseUrl: 'https://api.tinyfish.ai/v1',
    models: ['tinyfish-7b', 'tinyfish-1.5b'],
    kind: GenerateKind.image,
    keyGroup: 'tinyfish',
  ),
  // Together AI
  MediaPreset(
    id: 'together-image',
    label: 'Together AI · 图片',
    labelEn: 'Together AI · Image',
    provider: 'together',
    profile: 'openai-compatible',
    baseUrl: 'https://api.together.xyz/v1',
    models: ['black-forest-labs/FLUX.1-schnell', 'stabilityai/stable-diffusion-xl-base-1.0', 'meta-llama/Meta-Llama-3.1-70B-Instruct'],
    kind: GenerateKind.image,
    keyGroup: 'together',
  ),
  // Token Harbor
  MediaPreset(
    id: 'token-harbor',
    label: 'Token Harbor · 代币',
    labelEn: 'Token Harbor · Token',
    provider: 'token-harbor',
    profile: 'token-harbor',
    baseUrl: 'https://api.tokenharbor.ai/v1',
    models: ['token-harbor-gateway'],
    kind: GenerateKind.image,
    keyGroup: 'token-harbor',
  ),
  // TokenRouter
  MediaPreset(
    id: 'tokenrouter',
    label: 'TokenRouter · 路由',
    labelEn: 'TokenRouter · Router',
    provider: 'tokenrouter',
    profile: 'tokenrouter',
    baseUrl: 'https://api.tokenrouter.ai/v1',
    models: ['tokenrouter-gateway'],
    kind: GenerateKind.image,
    keyGroup: 'tokenrouter',
  ),
  // Topaz
  MediaPreset(
    id: 'topaz-image',
    label: 'Topaz · 图片',
    labelEn: 'Topaz · Image',
    provider: 'topaz',
    profile: 'topaz',
    baseUrl: 'https://api.topazlabs.com/v1',
    models: ['topaz-gigapixel', 'topaz-denoise', 'topaz-sharpen'],
    kind: GenerateKind.image,
    keyGroup: 'topaz',
  ),
  // v1m (System One)
  MediaPreset(
    id: 'v1m-system-one',
    label: 'v1m System One · 系统',
    labelEn: 'v1m System One · System',
    provider: 'v1m',
    profile: 'openai-compatible',
    baseUrl: 'https://api.v1m.ai/v1',
    models: ['v1m-system-one'],
    kind: GenerateKind.image,
    keyGroup: 'v1m',
  ),
  // Venice AI
  MediaPreset(
    id: 'venice-image',
    label: 'Venice AI · 图片',
    labelEn: 'Venice AI · Image',
    provider: 'venice',
    profile: 'openai-compatible',
    baseUrl: 'https://api.venice.ai/v1',
    models: ['venice-flux', 'venice-llama-3.1-70b', 'venice-dolphin-72b'],
    kind: GenerateKind.image,
    keyGroup: 'venice',
  ),
  // Veo AI Free Web
  MediaPreset(
    id: 'veo-ai-free-web',
    label: 'Veo AI Free Web · 视频',
    labelEn: 'Veo AI Free Web · Video',
    provider: 'veo-ai',
    profile: 'veo-ai',
    baseUrl: 'https://api.veo.ai/v1',
    models: ['veo-2-free'],
    kind: GenerateKind.video,
    keyGroup: 'veo-ai',
  ),
  // Vercel AI Gateway
  MediaPreset(
    id: 'vercel-ai-gateway',
    label: 'Vercel AI Gateway · 网关',
    labelEn: 'Vercel AI Gateway · Gateway',
    provider: 'vercel-ai-gateway',
    profile: 'vercel-ai-gateway',
    baseUrl: 'https://ai-gateway.vercel.sh/v1',
    models: ['vercel-gateway-auto'],
    kind: GenerateKind.image,
    keyGroup: 'vercel-ai-gateway',
  ),
  // Vertex Partner
  MediaPreset(
    id: 'vertex-partner',
    label: 'Vertex Partner · 合作伙伴',
    labelEn: 'Vertex Partner · Partner',
    provider: 'vertex-partner',
    profile: 'vertex-partner',
    baseUrl: 'https://aiplatform.googleapis.com/v1',
    models: ['vertex-partner-gemini', 'vertex-partner-imagen'],
    kind: GenerateKind.image,
    keyGroup: 'vertex-partner',
  ),
  // Volcengine Ark (already exists as ark, adding more models)
  MediaPreset(
    id: 'ark-image-v2',
    label: '火山方舟 · 图片 (新)',
    labelEn: 'Volcengine Ark · Image (New)',
    provider: 'ark',
    profile: 'ark-image',
    baseUrl: 'https://ark.cn-beijing.volces.com',
    models: ['doubao-seedream-5-0-pro-260628', 'doubao-seedream-4-0', 'doubao-seedance-2-5-260628'],
    kind: GenerateKind.image,
    keyGroup: 'ark',
  ),
  MediaPreset(
    id: 'ark-video-v2',
    label: '火山方舟 · 视频 (新)',
    labelEn: 'Volcengine Ark · Video (New)',
    provider: 'ark',
    profile: 'ark-video',
    baseUrl: 'https://ark.cn-beijing.volces.com',
    models: ['doubao-seedance-2-5-260628', 'doubao-seedance-3-0'],
    kind: GenerateKind.video,
    keyGroup: 'ark',
  ),
  // Voyage AI
  MediaPreset(
    id: 'voyage-embedding',
    label: 'Voyage AI · 嵌入',
    labelEn: 'Voyage AI · Embedding',
    provider: 'voyage',
    profile: 'voyage',
    baseUrl: 'https://api.voyageai.com/v1',
    models: ['voyage-3-large', 'voyage-3-lite', 'voyage-code-2'],
    kind: GenerateKind.image,
    keyGroup: 'voyage',
  ),
  // Xiaomi MiMo (Token Plan)
  MediaPreset(
    id: 'xiaomi-mimo',
    label: '小米 MiMo · 代币',
    labelEn: 'Xiaomi MiMo · Token',
    provider: 'xiaomi-mimo',
    profile: 'xiaomi-mimo',
    baseUrl: 'https://api.mimo.xiaomi.com/v1',
    models: ['xiaomi-mimo-token'],
    kind: GenerateKind.image,
    keyGroup: 'xiaomi-mimo',
  ),
  // Xquik
  MediaPreset(
    id: 'xquik',
    label: 'Xquik · 快速',
    labelEn: 'Xquik · Quick',
    provider: 'xquik',
    profile: 'openai-compatible',
    baseUrl: 'https://api.xquik.ai/v1',
    models: ['xquik-v1'],
    kind: GenerateKind.image,
    keyGroup: 'xquik',
  ),
  // You.com Search
  MediaPreset(
    id: 'you-search',
    label: 'You.com · 搜索',
    labelEn: 'You.com · Search',
    provider: 'you',
    profile: 'you-search',
    baseUrl: 'https://api.you.com/v1',
    models: ['you-search', 'you-research'],
    kind: GenerateKind.image,
    keyGroup: 'you',
  ),
=======
>>>>>>> upstream/main
];

final _presetId = RegExp(r'^[a-z][a-z0-9-]{0,31}$');
final _responseFormat = RegExp(r'^(|url|b64_json)$');
final _control = RegExp(r'[\u0000-\u001f]');

MediaPreset? _presetFrom(Object? raw) {
  if (raw is! Map) return null;
  final id = raw['id'];
  final label = raw['label'];
  final labelEn = raw['labelEn'];
  final provider = raw['provider'];
  final profile = raw['profile'];
  final baseUrl = raw['baseUrl'];
  final responseFormat = raw['responseFormat'] ?? '';
  final models = raw['models'];
  final kind = switch (raw['kind']) {
    'image' => GenerateKind.image,
    'video' => GenerateKind.video,
    _ => null,
  };
  if (id is! String || !_presetId.hasMatch(id) || label is! String || label.isEmpty || label.length > 80) return null;
  if (labelEn != null && (labelEn is! String || labelEn.isEmpty || labelEn.length > 80)) return null;
  if (provider is! String || provider.isEmpty || provider.length > 80 || _control.hasMatch(provider)) return null;
  if (profile is! String || profile.isEmpty || profile.length > 80) return null;
  if (baseUrl is! String) return null;
  final url = Uri.tryParse(baseUrl);
  if (url == null ||
      url.scheme != 'https' ||
      url.host.isEmpty ||
      url.userInfo.isNotEmpty ||
      url.hasQuery ||
      url.hasFragment) {
    return null;
  }
  if (responseFormat is! String || !_responseFormat.hasMatch(responseFormat)) return null;
  if (models is! List || models.isEmpty || models.length > 16) return null;
  final ids = <String>{};
  for (final model in models) {
    if (model is! String || model.isEmpty || model.length > 160 || !ids.add(model)) return null;
  }
  if (kind == null) return null;
  final keyGroup = raw['keyGroup'];
  final group = keyGroup is String && _presetId.hasMatch(keyGroup) ? keyGroup : id.split('-').first;
  return MediaPreset(
    id: id,
    label: label,
    labelEn: labelEn is String ? labelEn : '',
    provider: provider,
    profile: profile,
    baseUrl: baseUrl,
    responseFormat: responseFormat,
    models: List.unmodifiable(ids),
    kind: kind,
    keyGroup: group,
  );
}

/// The credential references the plugin's services name: the engine
/// settings read them with the rest, so [mediaCatalogFrom] knows which keys
/// are there.
Set<String> mediaKeyRefsOf(Map<String, SettingsNamespaceView> namespaces) => {
  for (final view in namespaces.values)
    if (mediaCatalogMetaOf(view) != null)
      for (final service in _list(view.value['services']))
        if (service is Map && service['keyRef'] is String && (service['keyRef'] as String).isNotEmpty)
          service['keyRef'] as String,
};

/// [namespaces] (null: not read yet) as what can generate, given which
/// [credentials] the host says are set.
MediaCatalog mediaCatalogFrom(
  Map<String, SettingsNamespaceView>? namespaces, {
  Map<String, CredentialStatus> credentials = const {},
}) {
  if (namespaces == null) return MediaCatalog.loading;
  final read = <(SettingsNamespaceView, _Catalog)>[];
  var found = false;
  var unsupported = false;
  for (final view in namespaces.values) {
    final raw = mediaCatalogMetaOf(view);
    if (raw == null) continue;
    found = true;
    try {
      read.add((view, _Catalog.parse(raw)));
    } on _Unsupported {
      unsupported = true;
    } on _Broken {
      // Counted below: found, but nothing read.
    }
  }
  if (!found) return MediaCatalog.missing;
  if (read.isEmpty) {
    return MediaCatalog(status: unsupported ? MediaCatalogStatus.unsupported : MediaCatalogStatus.broken);
  }

  final entries = <MediaEntry>[];
  final models = <String, MediaModel>{};
  final defaults = <MediaDefault>[];
  for (final (view, catalog) in read) {
    entries.addAll(catalog.entriesFor(view, credentials));
    for (final model in catalog.models.values) {
      models.putIfAbsent(model.id, () => model);
    }
    final d = view.value['defaults'];
    if (d is Map) {
      String read(Object? value) => value is String ? value : '';
      void add(String service, String model, GenerateKind? kind) {
        if (service.isEmpty && model.isEmpty) return;
        defaults.add(MediaDefault(namespace: view.ns, service: service, model: model, kind: kind));
      }

      add(read(d['serviceId']), read(d['modelId']), null);
      add(read(d['imageServiceId']), read(d['imageModelId']), GenerateKind.image);
      add(read(d['videoServiceId']), read(d['videoModelId']), GenerateKind.video);
    }
  }
  // v1's header names no namespace: a service and model two namespaces share
  // can't be told apart, so neither is offered (§4.6.5).
  final seen = <String, int>{};
  for (final e in entries) {
    final key = '${e.service.id}\u0000${e.model.id}';
    seen[key] = (seen[key] ?? 0) + 1;
  }
  return MediaCatalog(
    entries: List.unmodifiable([
      for (final e in entries)
        if (seen['${e.service.id}\u0000${e.model.id}'] == 1) e,
    ]),
    models: Map.unmodifiable(models),
    defaults: List.unmodifiable(defaults),
  );
}

class _Broken implements Exception {}

class _Unsupported implements Exception {}

List<Object?> _list(Object? value) => value is List ? value : const [];

final _serviceId = RegExp(r'^[a-z][a-z0-9_]{0,31}$');
final _aspect = RegExp(r'^[1-9]\d?:[1-9]\d?$');
final _quality = RegExp(r'^[A-Za-z0-9][A-Za-z0-9_.-]{0,31}$');
final _resolution = RegExp(r'^[1-9]\d{2,3}p$');

/// One namespace's catalogue, checked.
class _Catalog {
  _Catalog(this.models, this.kinds, this.maxN);

  /// By id; unknown kinds already dropped.
  final Map<String, MediaModel> models;

  /// Kinds `capabilities` doesn't turn off.
  final Set<GenerateKind> kinds;

  /// `limits.maxN`.
  final int? maxN;

  static _Catalog parse(Object? raw) {
    if (raw is! Map) throw _Broken();
    final v = raw['v'];
    if (v is! int) throw _Broken();
    if (v != mediaCatalogVersion) throw _Unsupported();
    final contract = raw['contract'];
    if (contract != null && contract != mediaCatalogContract) throw _Unsupported();
    final list = raw['models'];
    if (list is! List) throw _Broken();
    final caps = raw['capabilities'];
    if (caps != null && caps is! Map) throw _Broken();
    final limits = raw['limits'];
    if (limits != null && limits is! Map) throw _Broken();
    final limit = limits is Map ? limits['maxN'] : null;
    if (limit != null && limit is! int) throw _Broken();

    final ids = <String>{};
    final models = <String, MediaModel>{};
    for (final m in list) {
      if (m is! Map) throw _Broken();
      final id = m['id'];
      final label = m['label'];
      final kind = m['kind'];
      if (id is! String || id.isEmpty || !ids.add(id) || label is! String || label.isEmpty || kind is! String) {
        throw _Broken();
      }
      final known = switch (kind) {
        'image' => GenerateKind.image,
        'video' => GenerateKind.video,
        _ => null,
      };
      // A kind of a later version: left for a later app.
      if (known == null) continue;
      models[id] = _model(m, id, label, known);
    }
    bool off(String name) => caps is Map && caps.containsKey(name) && caps[name] != true;
    return _Catalog(models, {
      if (!off('image')) GenerateKind.image,
      if (!off('video')) GenerateKind.video,
    }, limit as int?);
  }

  static MediaModel _model(Map<Object?, Object?> m, String id, String label, GenerateKind kind) {
    List<String> strings(String key, RegExp keep) {
      final v = m[key];
      if (v == null) return const [];
      if (v is! List || v.any((e) => e is! String)) throw _Broken();
      // Values the header can't carry are not offered (§4.6.4).
      return List.unmodifiable({
        for (final e in v.cast<String>())
          if (keep.hasMatch(e)) e,
      });
    }

    int? integer(String key) {
      final v = m[key];
      if (v == null) return null;
      if (v is! int) throw _Broken();
      return v;
    }

    bool flag(Object? v) {
      if (v == null) return false;
      if (v is! bool) throw _Broken();
      return v;
    }

    final durations = m['durations'];
    if (durations != null && (durations is! List || durations.any((e) => e is! num))) throw _Broken();
    final frames = m['frames'];
    if (frames != null && frames is! Map) throw _Broken();
    final profile = m['profile'];
    if (profile != null && profile is! String) throw _Broken();
    final maxN = integer('maxN') ?? 1;
    return MediaModel(
      id: id,
      label: label,
      kind: kind,
      profile: profile as String?,
      ratios: strings('ratios', _aspect),
      qualities: strings('qualities', _quality),
      maxN: maxN.clamp(1, 4),
      durations: List.unmodifiable({
        for (final e in _list(durations).cast<num>())
          if (e == e.roundToDouble() && e >= 1 && e <= 60) e.toInt(),
      }),
      resolutions: strings('resolutions', _resolution),
      maxRefs: (integer('maxRefs') ?? 0).clamp(0, 99),
      firstFrame: frames is Map && flag(frames['first']),
      lastFrame: frames is Map && flag(frames['last']),
      edit: flag(m['edit']),
      price: _price(m['price']),
    );
  }

  static MediaPrice? _price(Object? json) {
    if (json is! Map) return null;
    final amount = json['amount'];
    if (amount is! num || amount < 0) return null;
    final currency = json['currency'];
    return MediaPrice(
      perSecond: json['unit'] == 'second',
      amount: amount.toDouble(),
      currency: currency is String ? currency : 'CNY',
    );
  }

  /// The choices [view]'s services make of this catalogue.
  List<MediaEntry> entriesFor(SettingsNamespaceView view, Map<String, CredentialStatus> credentials) {
    final services = _list(view.value['services']);
    final count = <String, int>{};
    for (final s in services) {
      if (s is Map && s['id'] is String) count[s['id'] as String] = (count[s['id'] as String] ?? 0) + 1;
    }
    final hostLimit = switch (view.value['limits']) {
      final Map limits when limits['maxImages'] is int => limits['maxImages'] as int,
      _ => null,
    };
    final out = <MediaEntry>[];
    for (final s in services) {
      if (s is! Map) continue;
      final id = s['id'];
      final keyRef = s['keyRef'];
      if (id is! String || !_serviceId.hasMatch(id) || count[id] != 1) continue;
      if (s['enabled'] != true) continue;
      if (keyRef is! String || credentials[keyRef]?.configured != true) continue;
      final listed = switch (s['models']) {
        final String text => text.split(','),
        final List list => [
          for (final e in list)
            if (e is String) e,
        ],
        _ => const <String>[],
      };
      final service = MediaService(
        id: id,
        label: s['label'] is String ? (s['label'] as String).trim() : '',
        provider: s['provider'] is String ? s['provider'] as String : null,
      );
      final profile = s['profile'] is String ? s['profile'] as String : null;
      final taken = <String>{};
      for (final raw in listed) {
        final modelId = raw.trim();
        final model = models[modelId];
        if (model == null || !taken.add(modelId) || !kinds.contains(model.kind)) continue;
        if (model.profile != null && profile != null && model.profile != profile) continue;
        // Only what a header can name exactly (§4.6.5).
        if (!GenerateModelTag.markable(id, model.id) || !GenerateModelTag.expressible(model.label)) continue;
        final limits = [?maxN, ?hostLimit];
        final limited = limits.isEmpty ? model : model._limitedTo(limits.reduce((a, b) => a < b ? a : b));
        out.add(MediaEntry(namespace: view.ns, service: service, model: limited));
      }
    }
    return out;
  }
}
