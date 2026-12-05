; ModuleID = 'typemaps.arm64-v8a.ll'
source_filename = "typemaps.arm64-v8a.ll"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128"
target triple = "aarch64-unknown-linux-android21"

%struct.TypeMapJava = type {
	i32, ; uint32_t module_index
	i32, ; uint32_t type_token_id
	i32 ; uint32_t java_name_index
}

%struct.TypeMapModule = type {
	[16 x i8], ; uint8_t module_uuid[16]
	i32, ; uint32_t entry_count
	i32, ; uint32_t duplicate_count
	ptr, ; TypeMapModuleEntry map
	ptr, ; TypeMapModuleEntry duplicate_map
	ptr, ; char* assembly_name
	ptr, ; MonoImage image
	i32, ; uint32_t java_name_width
	ptr ; uint8_t java_map
}

%struct.TypeMapModuleEntry = type {
	i32, ; uint32_t type_token_id
	i32 ; uint32_t java_map_index
}

@map_module_count = dso_local local_unnamed_addr constant i32 13, align 4

@java_type_count = dso_local local_unnamed_addr constant i32 702, align 4

; Managed modules map
@map_modules = dso_local local_unnamed_addr global [13 x %struct.TypeMapModule] [
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x0f, i8 u0x07, i8 u0xa7, i8 u0xbf, i8 u0x8b, i8 u0xf8, i8 u0x08, i8 u0x44, i8 u0xbc, i8 u0x8d, i8 u0x6e, i8 u0x17, i8 u0xf3, i8 u0xf2, i8 u0xd9, i8 u0xeb ], ; module_uuid: bfa7070f-f88b-4408-bc8d-6e17f3f2d9eb
		i32 14, ; uint32_t entry_count
		i32 2, ; uint32_t duplicate_count
		ptr @module0_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module0_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.0_assembly_name, ; assembly_name: Java.Interop
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 0
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x49, i8 u0x60, i8 u0x97, i8 u0xdb, i8 u0x56, i8 u0xf1, i8 u0x34, i8 u0x4d, i8 u0xa3, i8 u0x16, i8 u0x56, i8 u0xf9, i8 u0xab, i8 u0xd9, i8 u0xc6, i8 u0xf6 ], ; module_uuid: db976049-f156-4d34-a316-56f9abd9c6f6
		i32 136, ; uint32_t entry_count
		i32 75, ; uint32_t duplicate_count
		ptr @module1_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module1_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.1_assembly_name, ; assembly_name: Xamarin.AndroidX.Media3.ExoPlayer
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 1
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x52, i8 u0x28, i8 u0xa4, i8 u0x27, i8 u0x96, i8 u0xf9, i8 u0x64, i8 u0x43, i8 u0x99, i8 u0x6c, i8 u0x59, i8 u0xf1, i8 u0x3f, i8 u0x11, i8 u0x79, i8 u0x76 ], ; module_uuid: 27a42852-f996-4364-996c-59f13f117976
		i32 11, ; uint32_t entry_count
		i32 5, ; uint32_t duplicate_count
		ptr @module2_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module2_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.2_assembly_name, ; assembly_name: Xamarin.AndroidX.Media3.DataSource
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 2
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x68, i8 u0x58, i8 u0x46, i8 u0xe4, i8 u0xdd, i8 u0xa5, i8 u0xc3, i8 u0x4a, i8 u0x8c, i8 u0xf9, i8 u0x0d, i8 u0xac, i8 u0x05, i8 u0x1d, i8 u0x19, i8 u0xb4 ], ; module_uuid: e4465868-a5dd-4ac3-8cf9-0dac051d19b4
		i32 6, ; uint32_t entry_count
		i32 4, ; uint32_t duplicate_count
		ptr @module3_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module3_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.3_assembly_name, ; assembly_name: Xamarin.AndroidX.Media3.Decoder
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 3
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x71, i8 u0xe7, i8 u0x89, i8 u0x18, i8 u0xaf, i8 u0x8e, i8 u0xef, i8 u0x47, i8 u0x91, i8 u0xa1, i8 u0xdb, i8 u0x53, i8 u0x8f, i8 u0x3f, i8 u0xc6, i8 u0x74 ], ; module_uuid: 1889e771-8eaf-47ef-91a1-db538f3fc674
		i32 25, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module4_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.4_assembly_name, ; assembly_name: TaoLive.Phone
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 4
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x74, i8 u0x75, i8 u0x4e, i8 u0x7d, i8 u0xb5, i8 u0x00, i8 u0x9d, i8 u0x4c, i8 u0xb7, i8 u0xa2, i8 u0xde, i8 u0xb2, i8 u0xbd, i8 u0xb6, i8 u0x81, i8 u0xec ], ; module_uuid: 7d4e7574-00b5-4c9d-b7a2-deb2bdb681ec
		i32 1, ; uint32_t entry_count
		i32 1, ; uint32_t duplicate_count
		ptr @module5_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module5_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.5_assembly_name, ; assembly_name: Xamarin.Google.Guava.ListenableFuture
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 5
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x7a, i8 u0xd7, i8 u0x43, i8 u0x48, i8 u0x09, i8 u0xbd, i8 u0x4f, i8 u0x48, i8 u0xae, i8 u0x9b, i8 u0x2e, i8 u0x45, i8 u0x4d, i8 u0x61, i8 u0xca, i8 u0x40 ], ; module_uuid: 4843d77a-bd09-484f-ae9b-2e454d61ca40
		i32 2, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module6_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.6_assembly_name, ; assembly_name: TaoAi
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 6
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x98, i8 u0xdc, i8 u0x90, i8 u0x83, i8 u0x18, i8 u0x36, i8 u0x8a, i8 u0x49, i8 u0x8a, i8 u0xdd, i8 u0x35, i8 u0xd1, i8 u0xa1, i8 u0xcf, i8 u0xe9, i8 u0x1b ], ; module_uuid: 8390dc98-3618-498a-8add-35d1a1cfe91b
		i32 8, ; uint32_t entry_count
		i32 5, ; uint32_t duplicate_count
		ptr @module7_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module7_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.7_assembly_name, ; assembly_name: Xamarin.Google.Guava
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 7
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x9b, i8 u0xe7, i8 u0x8b, i8 u0x73, i8 u0x80, i8 u0x65, i8 u0xad, i8 u0x4c, i8 u0x9f, i8 u0x45, i8 u0x5b, i8 u0x54, i8 u0x87, i8 u0xe0, i8 u0x98, i8 u0x95 ], ; module_uuid: 738be79b-6580-4cad-9f45-5b5487e09895
		i32 394, ; uint32_t entry_count
		i32 159, ; uint32_t duplicate_count
		ptr @module8_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module8_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.8_assembly_name, ; assembly_name: Mono.Android
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 8
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xbf, i8 u0xb9, i8 u0x67, i8 u0x64, i8 u0x81, i8 u0xfd, i8 u0x37, i8 u0x4f, i8 u0x84, i8 u0x90, i8 u0xc3, i8 u0x23, i8 u0x30, i8 u0xbb, i8 u0x0a, i8 u0x28 ], ; module_uuid: 6467b9bf-fd81-4f37-8490-c32330bb0a28
		i32 10, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module9_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.9_assembly_name, ; assembly_name: TaoLive.Kernel.Android
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 9
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xd1, i8 u0xbf, i8 u0x7b, i8 u0x9d, i8 u0x1e, i8 u0x97, i8 u0xd3, i8 u0x40, i8 u0x81, i8 u0xbd, i8 u0xfd, i8 u0xf3, i8 u0xe6, i8 u0x3a, i8 u0xe3, i8 u0x28 ], ; module_uuid: 9d7bbfd1-971e-40d3-81bd-fdf3e63ae328
		i32 1, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module10_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.10_assembly_name, ; assembly_name: TaoAura.Video
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 10
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xd9, i8 u0x0e, i8 u0x9f, i8 u0xc7, i8 u0x8c, i8 u0xab, i8 u0xb2, i8 u0x4c, i8 u0xa0, i8 u0x7a, i8 u0xd8, i8 u0xc3, i8 u0x60, i8 u0x7e, i8 u0x83, i8 u0xa9 ], ; module_uuid: c79f0ed9-ab8c-4cb2-a07a-d8c3607e83a9
		i32 81, ; uint32_t entry_count
		i32 16, ; uint32_t duplicate_count
		ptr @module11_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module11_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.11_assembly_name, ; assembly_name: Xamarin.AndroidX.Media3.Common
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 11
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xf9, i8 u0xdd, i8 u0x04, i8 u0x4b, i8 u0x8b, i8 u0xc9, i8 u0xfa, i8 u0x4c, i8 u0x99, i8 u0x38, i8 u0xca, i8 u0x82, i8 u0x4c, i8 u0x62, i8 u0x05, i8 u0x9f ], ; module_uuid: 4b04ddf9-c98b-4cfa-9938-ca824c62059f
		i32 15, ; uint32_t entry_count
		i32 10, ; uint32_t duplicate_count
		ptr @module12_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module12_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.12_assembly_name, ; assembly_name: Xamarin.AndroidX.Media3.Extractor
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	} ; 12
], align 8

; Java types name hashes
@map_java_hashes = dso_local local_unnamed_addr constant [702 x i64] [
	i64 u0x0033d6116abae0c8, ; 0 => crc64b53a6f6c1e1300c1/MainActivity_SortDragTouchListener
	i64 u0x00dc93999daef2c7, ; 1 => android/opengl/GLES20
	i64 u0x013d70f30586d278, ; 2 => javax/net/ssl/KeyManagerFactory
	i64 u0x01beb04ccd88502c, ; 3 => java/util/ListIterator
	i64 u0x01cd624f1e38cc9f, ; 4 => java/lang/Byte
	i64 u0x02fa9e9fbdae4453, ; 5 => androidx/media3/exoplayer/source/MediaSource
	i64 u0x0304e457b1d15194, ; 6 => android/view/ViewGroup$MarginLayoutParams
	i64 u0x03cc98b851d4262c, ; 7 => javax/net/ssl/SSLContext
	i64 u0x041aa4da751eea19, ; 8 => android/text/style/CharacterStyle
	i64 u0x043fe0b8a9505a15, ; 9 => androidx/media3/datasource/StatsDataSource
	i64 u0x04a9190501fc149a, ; 10 => java/lang/reflect/AccessibleObject
	i64 u0x0577cfd0edc0d47c, ; 11 => android/view/View$OnFocusChangeListener
	i64 u0x064398dcdfbb50f1, ; 12 => androidx/media3/exoplayer/ExoPlayer$Builder
	i64 u0x0659c464b2333455, ; 13 => androidx/media3/exoplayer/drm/DrmSessionManager
	i64 u0x0676e31a6afcc3b0, ; 14 => androidx/media3/exoplayer/image/ImageDecoder$Factory
	i64 u0x06f84afe4273c430, ; 15 => java/net/InetSocketAddress
	i64 u0x072d23fdb11fd871, ; 16 => androidx/media3/exoplayer/DefaultLoadControl$Builder
	i64 u0x08394b4c787c1bf1, ; 17 => androidx/media3/common/PlaybackParameters
	i64 u0x083e83bb2321dd50, ; 18 => java/util/Random
	i64 u0x0905c939c5c353ad, ; 19 => android/media/MediaCodec$CryptoInfo
	i64 u0x09470e9f9ec79397, ; 20 => androidx/media3/common/DataReader
	i64 u0x0951205f5030ed75, ; 21 => androidx/media3/common/MediaItem$LiveConfiguration$Builder
	i64 u0x09f386b034c10e2a, ; 22 => java/util/function/IntFunction
	i64 u0x0a364502506e12a9, ; 23 => android/os/CancellationSignal
	i64 u0x0ab77b7a4f03d9cf, ; 24 => android/widget/Adapter
	i64 u0x0ae9a45d3876fa01, ; 25 => androidx/media3/common/Timeline$Window
	i64 u0x0afd27aa8152045b, ; 26 => androidx/media3/exoplayer/trackselection/TrackSelection
	i64 u0x0b1275018a8a8218, ; 27 => androidx/media3/exoplayer/mediacodec/MediaCodecAdapter$OnBufferAvailableListener
	i64 u0x0b1cf40caaf78243, ; 28 => com/google/common/collect/ImmutableMap$Builder
	i64 u0x0b1da699fb29019a, ; 29 => android/os/BaseBundle
	i64 u0x0b95dc6056abf25b, ; 30 => android/widget/FrameLayout
	i64 u0x0c0a7525da1b8186, ; 31 => android/view/TextureView$SurfaceTextureListener
	i64 u0x0c44130caa233945, ; 32 => mono/android/runtime/JavaObject
	i64 u0x0c6bd98168627900, ; 33 => android/text/InputFilter
	i64 u0x0ceb7682c7071d6a, ; 34 => com/google/common/collect/ImmutableCollection$Builder
	i64 u0x0d5ab387b9b5e20f, ; 35 => androidx/media3/common/audio/AudioProcessor
	i64 u0x0d60fa8ae40e8335, ; 36 => androidx/media3/common/AdPlaybackState
	i64 u0x0d9335f0988cd796, ; 37 => java/util/HashMap
	i64 u0x0de59e8e7a0af0d1, ; 38 => androidx/media3/exoplayer/PlayerMessage
	i64 u0x0e0fb2f0d05d637f, ; 39 => android/opengl/EGLDisplay
	i64 u0x0ec3cd3f9f5973bd, ; 40 => android/graphics/drawable/GradientDrawable$Orientation
	i64 u0x0f48dbcb2008d3fe, ; 41 => androidx/media3/exoplayer/mediacodec/LoudnessCodecController
	i64 u0x0f76e24fc1b42556, ; 42 => android/text/SpannableStringInternal
	i64 u0x0fbd1a2d794a9718, ; 43 => android/widget/ListAdapter
	i64 u0x0ffb0fcab001e5f9, ; 44 => com/google/common/collect/ImmutableSet$Builder
	i64 u0x102731205d6f1f1c, ; 45 => android/graphics/Path
	i64 u0x106be7c89662702e, ; 46 => java/net/Proxy$Type
	i64 u0x107b4c2c21d9edc5, ; 47 => android/os/PersistableBundle
	i64 u0x10cc64dc53558d33, ; 48 => android/content/ComponentName
	i64 u0x10e015905ca8bd0f, ; 49 => java/security/cert/Certificate
	i64 u0x10e1dea8929df694, ; 50 => android/graphics/drawable/DrawableContainer
	i64 u0x110217f9f8accd72, ; 51 => android/view/WindowInsetsController
	i64 u0x116532ec07ee0771, ; 52 => java/security/spec/KeySpec
	i64 u0x1180f07c8e6b509c, ; 53 => android/graphics/drawable/GradientDrawable
	i64 u0x11ea3ec2f9841e81, ; 54 => android/view/View$OnLayoutChangeListener
	i64 u0x126fd2f9b666ff17, ; 55 => android/text/style/MetricAffectingSpan
	i64 u0x13638dc71e26c29f, ; 56 => android/graphics/Paint$Align
	i64 u0x13e5902d3b855db6, ; 57 => javax/net/ssl/TrustManagerFactory
	i64 u0x14455f817419fbcc, ; 58 => crc64b53a6f6c1e1300c1/MainActivity_FlowLayout
	i64 u0x146bc084e372794d, ; 59 => android/media/MediaPlayer$OnInfoListener
	i64 u0x14ac6cfb08e4e50c, ; 60 => androidx/media3/extractor/ExtractorOutput
	i64 u0x1515f733d822542a, ; 61 => androidx/media3/extractor/PositionHolder
	i64 u0x15771589264f32c6, ; 62 => java/util/List
	i64 u0x15f8e430e38a29c5, ; 63 => androidx/media3/datasource/BaseDataSource
	i64 u0x1667a4d6ac87c56f, ; 64 => android/os/Handler$Callback
	i64 u0x167be582da7ac6ee, ; 65 => android/view/WindowInsetsController$OnControllableInsetsChangedListener
	i64 u0x17009b77da5ea197, ; 66 => androidx/media3/common/AudioAttributes$AudioAttributesV21
	i64 u0x1709693bced8b619, ; 67 => android/view/animation/Animation
	i64 u0x17533cf0ed5c90b2, ; 68 => androidx/media3/common/util/ParsableBitArray
	i64 u0x1759b71b41bc5f1b, ; 69 => android/content/pm/PackageItemInfo
	i64 u0x1786d279d508dd51, ; 70 => java/nio/FloatBuffer
	i64 u0x17aa38519ad92db2, ; 71 => javax/net/ssl/SSLEngine
	i64 u0x17cf76dbdde2e271, ; 72 => androidx/media3/exoplayer/upstream/CmcdConfiguration$Factory
	i64 u0x18cf457cebcdd8b2, ; 73 => androidx/media3/common/util/Clock
	i64 u0x18d44836ee582261, ; 74 => crc64b53a6f6c1e1300c1/MainActivity_SortDragGesture
	i64 u0x194b32fbae047fc7, ; 75 => net/dot/jni/internal/JavaProxyObject
	i64 u0x1950fac852291891, ; 76 => android/view/WindowInsetsAnimationControlListener
	i64 u0x19ba973e8eaa1e76, ; 77 => crc64b53a6f6c1e1300c1/MainActivity_ListTopInsetReinset
	i64 u0x19d574433f230d26, ; 78 => android/media/AudioDeviceInfo
	i64 u0x1c123737ef8a7675, ; 79 => android/app/ActivityManager
	i64 u0x1d60408a60a9f775, ; 80 => androidx/media3/exoplayer/mediacodec/MediaCodecAdapter$Configuration
	i64 u0x1e04bf19f9c14045, ; 81 => android/util/AttributeSet
	i64 u0x1e39642ca41ee809, ; 82 => androidx/media3/exoplayer/source/ShuffleOrder
	i64 u0x1e549855226528a2, ; 83 => java/io/InterruptedIOException
	i64 u0x1e69018626ef9ffb, ; 84 => android/os/Handler
	i64 u0x1e957b3efd87ae08, ; 85 => android/content/res/ColorStateList
	i64 u0x1eef7492beaf81e2, ; 86 => android/os/IInterface
	i64 u0x1f60d95e7953fe94, ; 87 => android/media/AudioManager
	i64 u0x1fd45c34f2daf07c, ; 88 => androidx/media3/common/util/HandlerWrapper$Message
	i64 u0x1fe6d4c31f9a7383, ; 89 => android/net/NetworkCapabilities
	i64 u0x1fed72a807a05b10, ; 90 => androidx/media3/exoplayer/ExoPlayer$AudioOffloadListener
	i64 u0x2082dd2d9d9ad447, ; 91 => androidx/media3/exoplayer/drm/DrmSessionManager$DrmSessionReference
	i64 u0x208c2e59c4c6d758, ; 92 => java/util/function/ToIntFunction
	i64 u0x20c60d9d7d4c5026, ; 93 => android/provider/Settings$System
	i64 u0x21117a3923951d37, ; 94 => crc64928605a5ef146bd8/ExoPlayerKernel_AudioGateProcessor
	i64 u0x211719e0e41e966a, ; 95 => android/graphics/drawable/StateListDrawable
	i64 u0x214361f602c747bd, ; 96 => crc64b53a6f6c1e1300c1/MainActivity_PhoneGestureListener
	i64 u0x214b14c505219421, ; 97 => androidx/media3/common/MediaItem$AdsConfiguration
	i64 u0x21b381333982058e, ; 98 => javax/net/SocketFactory
	i64 u0x21dfb045f6cd06ad, ; 99 => crc64b53a6f6c1e1300c1/MainActivity_TextureHook
	i64 u0x21ed6ab980ad3404, ; 100 => androidx/media3/exoplayer/audio/AudioOutputProvider$Listener
	i64 u0x21ef1f3e0677e48d, ; 101 => androidx/media3/extractor/Extractor
	i64 u0x22147ddace31d268, ; 102 => androidx/media3/exoplayer/RendererCapabilities
	i64 u0x22436d73eb9797a7, ; 103 => android/content/IntentFilter
	i64 u0x225c20a45cb91cd7, ; 104 => java/lang/Error
	i64 u0x228edb5145b4bbc1, ; 105 => android/view/InputEvent
	i64 u0x23806711dfe30fce, ; 106 => androidx/media3/common/Player
	i64 u0x239dab047b24e9f8, ; 107 => androidx/media3/common/DrmInitData$SchemeData
	i64 u0x23df3229982dc418, ; 108 => androidx/media3/common/util/ThrowingRunnable
	i64 u0x242b6f4f965ac8b4, ; 109 => androidx/media3/exoplayer/source/MediaLoadData
	i64 u0x24d34cdbf04208f8, ; 110 => android/window/InputTransferToken
	i64 u0x25d48cdd9a47992c, ; 111 => androidx/media3/decoder/CryptoInfo
	i64 u0x264c763f15fe80ab, ; 112 => androidx/media3/exoplayer/source/TrackGroupArray
	i64 u0x2727222d320fa72e, ; 113 => androidx/media3/exoplayer/audio/AudioOutputProvider$FormatSupport$Builder
	i64 u0x2777410561a51abb, ; 114 => androidx/media3/decoder/Decoder$Callback
	i64 u0x27fdbdd146df145a, ; 115 => androidx/media3/common/Player$Events
	i64 u0x28cad0b9244cc1b5, ; 116 => android/widget/ListView
	i64 u0x2a0ee545d5a848d5, ; 117 => androidx/media3/common/AdViewProvider
	i64 u0x2a15272bf231e341, ; 118 => android/widget/EditText
	i64 u0x2aaf5b4c01855a83, ; 119 => androidx/media3/common/MediaItem$ClippingConfiguration$Builder
	i64 u0x2b8583abe71259a6, ; 120 => androidx/media3/exoplayer/source/ads/AdsMediaSource
	i64 u0x2bc834f5a397b096, ; 121 => androidx/media3/extractor/SniffFailure
	i64 u0x2bcca4a8219ac237, ; 122 => javax/security/cert/X509Certificate
	i64 u0x2bd1ad3b5c2d27f0, ; 123 => android/graphics/BlendMode
	i64 u0x2c0c9dbeeb804874, ; 124 => android/widget/AdapterView
	i64 u0x2c1524acc374c254, ; 125 => androidx/media3/common/audio/AudioProcessor$AudioFormat
	i64 u0x2cb5c1ae88a8ba87, ; 126 => androidx/media3/exoplayer/mediacodec/LoudnessCodecController$LoudnessParameterUpdateListener
	i64 u0x2cf8d24c3d21e911, ; 127 => android/text/TextPaint
	i64 u0x2da89edd74ce3d5e, ; 128 => androidx/media3/extractor/text/Subtitle
	i64 u0x2e45349ff8dfe083, ; 129 => android/app/ActivityManager$MemoryInfo
	i64 u0x2e993a0feeabd465, ; 130 => androidx/media3/extractor/SeekMap
	i64 u0x2f34663c27e21652, ; 131 => androidx/media3/common/PlaybackException
	i64 u0x2ff9fb2c70f4f954, ; 132 => java/lang/SecurityException
	i64 u0x2ffa5ec3d4ca69f1, ; 133 => androidx/media3/exoplayer/source/ads/AdsMediaSource$AdLoadException
	i64 u0x3027c4dff269f550, ; 134 => androidx/media3/exoplayer/drm/DrmSessionManagerProvider
	i64 u0x3068b2cc16f39dc1, ; 135 => android/view/ContextMenu$ContextMenuInfo
	i64 u0x321c29cf8c6f7a93, ; 136 => android/content/res/Resources
	i64 u0x32d6a1d6ee9f6d5a, ; 137 => android/content/Intent
	i64 u0x32d94f74aa3d2613, ; 138 => androidx/media3/exoplayer/drm/KeyRequestInfo
	i64 u0x32e9b956c200241a, ; 139 => android/net/NetworkRequest
	i64 u0x332031975eda7654, ; 140 => java/lang/Boolean
	i64 u0x332e678eef1fd7a9, ; 141 => androidx/media3/common/TrackGroup
	i64 u0x33446dc637a16331, ; 142 => android/view/Menu
	i64 u0x33886795bd036f10, ; 143 => android/text/method/MovementMethod
	i64 u0x33cfd0a6159193b3, ; 144 => androidx/media3/common/MediaItem$ClippingProperties
	i64 u0x3436cf09b45d055e, ; 145 => java/security/Principal
	i64 u0x355a1234992cc397, ; 146 => java/util/function/Supplier
	i64 u0x35697c2b3d0ff37c, ; 147 => androidx/media3/exoplayer/audio/AudioOutput$Listener
	i64 u0x357ee684aae60da4, ; 148 => crc64b53a6f6c1e1300c1/MainActivity_MaxHeightScrollView
	i64 u0x358fcbc21e1cf763, ; 149 => xamarin/android/net/ServerCertificateCustomValidator_AlwaysAcceptingHostnameVerifier
	i64 u0x35e989807a64bcd9, ; 150 => java/lang/IllegalStateException
	i64 u0x3611feb7c92af67a, ; 151 => android/content/SharedPreferences$Editor
	i64 u0x3627acf718d61f2c, ; 152 => androidx/media3/common/AuxEffectInfo
	i64 u0x364960603c07db62, ; 153 => crc64b53a6f6c1e1300c1/MainActivity_TabSwipeGesture
	i64 u0x3670776e5d21c29a, ; 154 => androidx/media3/common/MediaItem$RequestMetadata$Builder
	i64 u0x3690c8ddd0de1650, ; 155 => android/util/Pair
	i64 u0x36fcbd5ee8e671fa, ; 156 => crc64928605a5ef146bd8/MediaPlayerKernel_InfoListener
	i64 u0x37c2fcd9c2a64538, ; 157 => androidx/media3/common/text/Cue$Builder
	i64 u0x382d7ec8e9159c1e, ; 158 => androidx/media3/common/Timeline$Period
	i64 u0x3895e97f3a6424d0, ; 159 => androidx/media3/common/MediaItem$LocalConfiguration
	i64 u0x39b9936d894fb279, ; 160 => androidx/media3/common/text/Cue
	i64 u0x39d9fa1734e4417c, ; 161 => crc64de3e662c59a81309/TaoAiAudioProcessor
	i64 u0x39f1c81500ddb55b, ; 162 => [F
	i64 u0x3a1d66163b4d9664, ; 163 => android/media/MediaCodec$BufferInfo
	i64 u0x3a57b897b48a0e4a, ; 164 => android/net/Network
	i64 u0x3a7b60f2af2c027d, ; 165 => androidx/media3/exoplayer/DecoderReuseEvaluation
	i64 u0x3ad7de9d5f9a79c1, ; 166 => mono/androidx/media3/datasource/TransferListenerImplementor
	i64 u0x3cb43278cd9db359, ; 167 => androidx/media3/common/Player$Commands$Builder
	i64 u0x3d02bac831370908, ; 168 => android/view/DisplayCutout
	i64 u0x3db53723e5421d9e, ; 169 => androidx/media3/exoplayer/video/VideoFrameMetadataListener
	i64 u0x3ed3766cae83ca45, ; 170 => crc64928605a5ef146bd8/ExoPlayerKernel_AuraRenderersFactory
	i64 u0x3f97d8ee32f8b25b, ; 171 => android/view/ViewParent
	i64 u0x406e54c64b3bee74, ; 172 => android/runtime/JavaProxyThrowable
	i64 u0x409386be93f96a25, ; 173 => android/app/PictureInPictureParams
	i64 u0x40b96fc75df9616d, ; 174 => android/view/GestureDetector$OnGestureListener
	i64 u0x40c05cff47992547, ; 175 => android/view/ViewGroup
	i64 u0x410b8867f8d7004d, ; 176 => androidx/media3/exoplayer/trackselection/ExoTrackSelection
	i64 u0x414e9331a3640876, ; 177 => androidx/media3/exoplayer/SeekParameters
	i64 u0x4166c538780e0ae3, ; 178 => android/view/RoundedCorner
	i64 u0x41ac0ab939dc266a, ; 179 => android/view/MenuItem$OnActionExpandListener
	i64 u0x41bebe9788d0065d, ; 180 => java/util/concurrent/Future
	i64 u0x41d091ef7039ab94, ; 181 => java/net/URLConnection
	i64 u0x4200205fa9e99af3, ; 182 => android/view/View$OnLongClickListener
	i64 u0x4209344bc1b095c1, ; 183 => java/net/ProtocolException
	i64 u0x42e91d1f598314ca, ; 184 => android/database/DataSetObserver
	i64 u0x446356db1fcfa859, ; 185 => java/util/Map$Entry
	i64 u0x44a4965670edb8d9, ; 186 => java/util/function/BinaryOperator
	i64 u0x44c3fee037b44d38, ; 187 => androidx/media3/exoplayer/upstream/Allocator$AllocationNode
	i64 u0x45461b89d0074576, ; 188 => androidx/media3/common/Format$Builder
	i64 u0x45e22fe78680c395, ; 189 => android/view/animation/BaseInterpolator
	i64 u0x46eb2cee557f0998, ; 190 => androidx/media3/common/MediaMetadata
	i64 u0x473c45f34e08815a, ; 191 => android/opengl/EGLObjectHandle
	i64 u0x4768ffd64bb01691, ; 192 => android/view/WindowInsets$Type
	i64 u0x479c72db79cf48e2, ; 193 => androidx/media3/exoplayer/mediacodec/MediaCodecSelector
	i64 u0x486c935782816bbb, ; 194 => crc64b53a6f6c1e1300c1/MainActivity_TabSwipeTouchListener
	i64 u0x48ec9995522d72dc, ; 195 => androidx/media3/exoplayer/upstream/CmcdConfiguration
	i64 u0x4930daf7c10ff422, ; 196 => android/app/Notification$Builder
	i64 u0x49f9e1dbcb76149f, ; 197 => androidx/media3/common/TrackSelectionParameters$Builder
	i64 u0x4a39213a97fe1b2f, ; 198 => java/net/ConnectException
	i64 u0x4a684bbb79f94c92, ; 199 => java/util/UUID
	i64 u0x4ac5c336c72a1532, ; 200 => androidx/media3/exoplayer/trackselection/TrackSelector$InvalidationListener
	i64 u0x4b9890541bbe42b9, ; 201 => android/text/SpannableStringBuilder
	i64 u0x4bc38181888d0dbd, ; 202 => android/media/MediaCodec
	i64 u0x4bc5ffd3c93fb4c6, ; 203 => androidx/media3/common/TrackSelectionParameters
	i64 u0x4bcfc66d21e70920, ; 204 => android/opengl/EGLSurface
	i64 u0x4d66395764c2646f, ; 205 => java/lang/reflect/Executable
	i64 u0x4da4ac13d373d9d4, ; 206 => android/view/SurfaceHolder$Callback
	i64 u0x4f858ea9c9162f43, ; 207 => android/os/IBinder
	i64 u0x4f9ad430b1a97fe6, ; 208 => android/widget/ScrollView
	i64 u0x4fa0d981f22ddbd5, ; 209 => androidx/media3/common/FlagSet
	i64 u0x4fded5af3e078d42, ; 210 => androidx/media3/exoplayer/source/ads/AdsLoader
	i64 u0x505b1379ff157a72, ; 211 => android/view/Surface
	i64 u0x50e36679db205509, ; 212 => crc64928605a5ef146bd8/MediaPlayerKernel_PreparedListener
	i64 u0x51475f49a68207d8, ; 213 => androidx/media3/exoplayer/audio/DefaultAudioSink
	i64 u0x516bd5763f07d608, ; 214 => android/net/Uri
	i64 u0x5181b129b1a25949, ; 215 => java/lang/Class
	i64 u0x51cee6815370b9e1, ; 216 => androidx/media3/common/MediaItem$RequestMetadata
	i64 u0x5238ad63b58da994, ; 217 => java/lang/ClassCastException
	i64 u0x526ebd4eef5ea66d, ; 218 => android/media/MediaPlayer$OnErrorListener
	i64 u0x529da4201fa0d461, ; 219 => net/dot/jni/internal/JavaProxyThrowable
	i64 u0x529e559bd64e4c22, ; 220 => javax/net/ssl/HttpsURLConnection
	i64 u0x5338fc32332c7b76, ; 221 => androidx/media3/exoplayer/analytics/AnalyticsCollector
	i64 u0x53ead18b9df3fcb2, ; 222 => android/os/IBinder$FrozenStateChangeCallback
	i64 u0x543ee7a3edd80785, ; 223 => android/app/Notification
	i64 u0x54682fea427511a9, ; 224 => com/google/common/collect/ImmutableList
	i64 u0x54c5d3387059fe2c, ; 225 => mono/android/view/View_OnClickListenerImplementor
	i64 u0x54e75191bbca79dd, ; 226 => java/nio/ByteBuffer
	i64 u0x551ac881eb4466c0, ; 227 => java/lang/Number
	i64 u0x558b9ecbcea8a090, ; 228 => com/taolive/phone/PipActionReceiver
	i64 u0x560a92597b121e00, ; 229 => [C
	i64 u0x56365290d5a06704, ; 230 => java/lang/LinkageError
	i64 u0x5681ede87251094b, ; 231 => android/graphics/Point
	i64 u0x5719cb7a45389d03, ; 232 => android/view/accessibility/AccessibilityRecord
	i64 u0x578cde9a6ed73057, ; 233 => android/graphics/ColorFilter
	i64 u0x57e37830b49b24af, ; 234 => android/app/NotificationChannel
	i64 u0x57fe4a40460344db, ; 235 => android/os/Build$VERSION
	i64 u0x58eaa41af58865c7, ; 236 => android/view/GestureDetector
	i64 u0x58f3414ff259c4b8, ; 237 => android/view/WindowManager
	i64 u0x5a00bda34fed9c22, ; 238 => androidx/media3/extractor/TrackOutput$CryptoData
	i64 u0x5a1e0f66702d8c74, ; 239 => androidx/media3/exoplayer/drm/DrmSession
	i64 u0x5a28adf1c6f59ec7, ; 240 => androidx/media3/exoplayer/DefaultLoadControl
	i64 u0x5a6af884fe3c181e, ; 241 => android/os/Bundle
	i64 u0x5ada57ed19188a73, ; 242 => android/media/MediaPlayer
	i64 u0x5af227f45402badb, ; 243 => androidx/media3/common/Format
	i64 u0x5b127b65fd30e55c, ; 244 => com/google/common/util/concurrent/ListenableFuture
	i64 u0x5b905726d9bc975f, ; 245 => android/widget/TextView
	i64 u0x5bfd65ae1a6e6ffc, ; 246 => android/app/Activity
	i64 u0x5bff61abc9367a53, ; 247 => android/graphics/drawable/ColorDrawable
	i64 u0x5c2a60c822a3770a, ; 248 => android/view/Choreographer
	i64 u0x5c9a08d12cd9a5b9, ; 249 => android/view/ActionProvider
	i64 u0x5d7cce851d7bf3f5, ; 250 => android/media/AudioTrack
	i64 u0x5e1c513312ebc1b3, ; 251 => android/view/KeyEvent
	i64 u0x5e38b925960b7be9, ; 252 => android/graphics/Rect
	i64 u0x5e5f24ee94fa9f2f, ; 253 => androidx/media3/exoplayer/mediacodec/MediaCodecInfo
	i64 u0x5f5a9fc3430795a4, ; 254 => android/content/ContextWrapper
	i64 u0x5f7e709faf8646e0, ; 255 => java/lang/Short
	i64 u0x5fe3480810f7fa98, ; 256 => androidx/media3/datasource/DataSource
	i64 u0x604f2c0a4ec7dc6d, ; 257 => androidx/media3/common/MediaItem$SubtitleConfiguration$Builder
	i64 u0x60671d93f827841c, ; 258 => androidx/media3/exoplayer/source/MediaPeriod
	i64 u0x60f7459a8a7539f4, ; 259 => crc64b53a6f6c1e1300c1/MainActivity_HudIconView
	i64 u0x61428f9f249ac534, ; 260 => [Z
	i64 u0x6149cc868c1eff6d, ; 261 => android/view/SurfaceControlInputReceiver
	i64 u0x614cc68df3fe279a, ; 262 => com/google/common/collect/ImmutableCollection
	i64 u0x61c651472dafc2d2, ; 263 => androidx/media3/exoplayer/mediacodec/MediaCodecAdapter$OnFrameRenderedListener
	i64 u0x61e294aa76550052, ; 264 => java/util/Comparator
	i64 u0x6207a21d689e23d8, ; 265 => androidx/media3/exoplayer/trackselection/TrackSelectionArray
	i64 u0x6219335ac57fb821, ; 266 => java/io/Serializable
	i64 u0x62daf35c931c09d6, ; 267 => android/content/BroadcastReceiver
	i64 u0x632306ed61138328, ; 268 => android/widget/FrameLayout$LayoutParams
	i64 u0x63bd71d5901196c2, ; 269 => androidx/media3/common/StreamKey
	i64 u0x644a7d97e8fd18b5, ; 270 => androidx/media3/exoplayer/audio/AudioOutput
	i64 u0x6489c4c28022368a, ; 271 => androidx/media3/exoplayer/source/chunk/MediaChunkIterator
	i64 u0x64eb2952fb14f277, ; 272 => androidx/media3/common/MediaItem
	i64 u0x6586889e8594dad8, ; 273 => android/widget/BaseAdapter
	i64 u0x659c2abe67a29887, ; 274 => java/lang/Iterable
	i64 u0x65f6b14b7e978927, ; 275 => java/io/IOException
	i64 u0x67765cb3732f0b32, ; 276 => android/text/Layout$Alignment
	i64 u0x67a332427b1f7966, ; 277 => androidx/media3/common/AudioAttributes$Builder
	i64 u0x67d192a418faaea7, ; 278 => androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$LoadErrorInfo
	i64 u0x6825299c0d99280a, ; 279 => androidx/media3/exoplayer/analytics/PlayerId
	i64 u0x683b34ba77d878ed, ; 280 => java/util/concurrent/TimeUnit
	i64 u0x683ec3c5964ae14b, ; 281 => android/view/MenuItem$OnMenuItemClickListener
	i64 u0x68ddeff9a72e6fee, ; 282 => androidx/media3/exoplayer/image/ImageDecoder
	i64 u0x68e4fe006ce20569, ; 283 => crc64b53a6f6c1e1300c1/MainActivity_EmptyLinkSpan
	i64 u0x6a282b42044ef6a3, ; 284 => com/taolive/phone/KeepAliveService
	i64 u0x6aa7d9af28b4551f, ; 285 => java/net/SocketTimeoutException
	i64 u0x6b1e88a15fb76776, ; 286 => com/google/common/collect/ImmutableSet
	i64 u0x6b513c549316db3f, ; 287 => mono/android/view/View_OnLongClickListenerImplementor
	i64 u0x6bc8f35a99a4e80b, ; 288 => androidx/media3/exoplayer/video/spherical/CameraMotionListener
	i64 u0x6d5687238e2037cb, ; 289 => android/text/TextUtils
	i64 u0x6e0fb15bd0f04d15, ; 290 => java/lang/StackTraceElement
	i64 u0x6ef4975bdb7af18f, ; 291 => android/view/MotionEvent
	i64 u0x6ef7816e17e24358, ; 292 => android/graphics/Canvas
	i64 u0x6f1689b942105844, ; 293 => androidx/media3/exoplayer/PlayerMessage$Target
	i64 u0x700106d0eaef6253, ; 294 => androidx/media3/exoplayer/video/VideoRendererEventListener
	i64 u0x703efa6e1ccb459a, ; 295 => android/window/TrustedPresentationThresholds
	i64 u0x714152b8b4c7f7d6, ; 296 => java/security/KeyFactory
	i64 u0x714b208e192a592e, ; 297 => androidx/media3/exoplayer/DecoderCounters
	i64 u0x715a86841a0ffdfc, ; 298 => android/graphics/drawable/DrawableWrapper
	i64 u0x71a366471b83c5b5, ; 299 => android/graphics/PorterDuff$Mode
	i64 u0x720cd712e1248c34, ; 300 => java/util/Iterator
	i64 u0x729c6357b86274da, ; 301 => com/google/common/collect/ImmutableMap
	i64 u0x731d258e71c0cf1e, ; 302 => java/lang/Appendable
	i64 u0x733b91fe6ad98558, ; 303 => java/util/SequencedCollection
	i64 u0x73596717b501b881, ; 304 => androidx/media3/decoder/DecoderInputBuffer
	i64 u0x73716b1caf86681d, ; 305 => androidx/media3/exoplayer/audio/AudioSink
	i64 u0x73fc72de87024687, ; 306 => androidx/media3/common/MediaItem$ClippingConfiguration
	i64 u0x74fec31fac75a39b, ; 307 => android/os/Message
	i64 u0x75529b356df7b6a6, ; 308 => androidx/media3/datasource/TransferListener
	i64 u0x75591c18ddf5e52d, ; 309 => mono/android/TypeManager
	i64 u0x7618d20d66679b07, ; 310 => android/view/ActionMode$Callback
	i64 u0x763c2670ea45f55c, ; 311 => android/graphics/drawable/Drawable
	i64 u0x76812e1dd0266464, ; 312 => android/widget/Space
	i64 u0x769f235c86c8319c, ; 313 => androidx/media3/common/audio/AudioProcessor$StreamMetadata
	i64 u0x76cbd2104dd555ed, ; 314 => android/content/Context
	i64 u0x76cdf4e28f731f13, ; 315 => androidx/media3/common/MediaItem$Subtitle
	i64 u0x771d7f310992d805, ; 316 => androidx/media3/common/TrackSelectionParameters$AudioOffloadPreferences$Builder
	i64 u0x781d9fa4fe61421a, ; 317 => androidx/media3/exoplayer/audio/AudioOutputProvider$FormatSupport
	i64 u0x78bd50b8041f8ec3, ; 318 => android/text/style/StyleSpan
	i64 u0x78ddaeb37a6aadb1, ; 319 => androidx/media3/exoplayer/audio/DefaultAudioSink$AudioTrackBufferSizeProvider
	i64 u0x78e3de77156d950a, ; 320 => androidx/media3/exoplayer/FormatHolder
	i64 u0x7930e8f67f41f444, ; 321 => androidx/media3/datasource/DefaultHttpDataSource$Factory
	i64 u0x7a113e3c4f34e47e, ; 322 => androidx/media3/exoplayer/LoadControl
	i64 u0x7b2bc27beb8e39e3, ; 323 => crc64b53a6f6c1e1300c1/MainActivity_BarIconView
	i64 u0x7b3aeb75b65cbd49, ; 324 => java/security/spec/PKCS8EncodedKeySpec
	i64 u0x7b90c42bde036cae, ; 325 => [I
	i64 u0x7b925bdca68a0101, ; 326 => java/util/ArrayList
	i64 u0x7bc72d027e66ad3c, ; 327 => android/view/Display
	i64 u0x7c9178933eb65894, ; 328 => android/opengl/EGLContext
	i64 u0x7c93df30f68cf9a7, ; 329 => javax/security/auth/Subject
	i64 u0x7d1282be62fee357, ; 330 => android/text/Layout
	i64 u0x7df3b1f2d68d053d, ; 331 => androidx/media3/exoplayer/upstream/Allocator
	i64 u0x7e201ad40955df46, ; 332 => android/os/Parcel
	i64 u0x7e23f87df6ff9d2a, ; 333 => mono/android/widget/AdapterView_OnItemLongClickListenerImplementor
	i64 u0x7e9c8acc3bd837bf, ; 334 => androidx/media3/common/ColorInfo
	i64 u0x7edd8322dcefb8ce, ; 335 => java/lang/reflect/Method
	i64 u0x7eec0a095e28e986, ; 336 => androidx/media3/exoplayer/ScrubbingModeParameters$Builder
	i64 u0x7f486b0eaf366c11, ; 337 => android/view/TextureView
	i64 u0x7fc6286783d5249d, ; 338 => java/security/Key
	i64 u0x7fd6b531797aa365, ; 339 => java/net/URL
	i64 u0x80348c0f373ed0ed, ; 340 => androidx/media3/common/TrackSelectionOverride
	i64 u0x80ea1fa52141877a, ; 341 => androidx/media3/exoplayer/CodecParameters$Builder
	i64 u0x811a6571399defdf, ; 342 => android/view/ViewTreeObserver
	i64 u0x8140e7fab50af9a3, ; 343 => androidx/media3/common/ColorInfo$Builder
	i64 u0x8177a2c135c8b6cf, ; 344 => androidx/media3/common/audio/AudioProcessorChain
	i64 u0x823976c4014e2915, ; 345 => androidx/media3/exoplayer/text/TextOutput
	i64 u0x824360861fd72eec, ; 346 => android/media/AudioAttributes
	i64 u0x824a99083b1c9980, ; 347 => androidx/media3/exoplayer/LoadingInfo
	i64 u0x829dad2db0f3acb2, ; 348 => androidx/media3/exoplayer/source/CompositeMediaSource
	i64 u0x82e9b62b3dbcc8ca, ; 349 => android/text/ClipboardManager
	i64 u0x831ac2299215129e, ; 350 => android/text/style/ClickableSpan
	i64 u0x833aefa1fba4c6c1, ; 351 => android/media/MediaPlayer$OnPreparedListener
	i64 u0x83b023293bf67f91, ; 352 => androidx/media3/common/Player$Commands
	i64 u0x84d123dfffb8220d, ; 353 => androidx/media3/common/util/Consumer
	i64 u0x84f94178aab6cc34, ; 354 => java/lang/CharSequence
	i64 u0x852b5457ebdd5c87, ; 355 => android/view/ViewGroup$LayoutParams
	i64 u0x857af70dddbbfd22, ; 356 => xamarin/android/net/ServerCertificateCustomValidator_TrustManager
	i64 u0x85ec68b2c000d758, ; 357 => androidx/media3/exoplayer/RendererCapabilities$Listener
	i64 u0x85f9114964cd1632, ; 358 => xamarin/android/net/ServerCertificateCustomValidator_TrustManager_FakeSSLSession
	i64 u0x8607697aa469a1df, ; 359 => android/view/Display$Mode
	i64 u0x869a67a1709cf409, ; 360 => androidx/media3/exoplayer/audio/AudioOutputProvider$OutputConfig$Builder
	i64 u0x86e2d20cd088700a, ; 361 => androidx/media3/common/Timeline
	i64 u0x877c43ba36542679, ; 362 => androidx/media3/exoplayer/analytics/AnalyticsListener
	i64 u0x888700b03d541d93, ; 363 => java/lang/RuntimeException
	i64 u0x88c00a58f6fcb076, ; 364 => androidx/media3/common/audio/BaseAudioProcessor
	i64 u0x88e5d5f2f75be295, ; 365 => androidx/media3/common/Metadata
	i64 u0x88f7510c649f4a97, ; 366 => java/io/InputStream
	i64 u0x8977b0575e6138b2, ; 367 => androidx/media3/common/Label
	i64 u0x89bb78ecf66b1453, ; 368 => android/view/SurfaceControl
	i64 u0x8a1927818aa18084, ; 369 => javax/net/ssl/KeyManager
	i64 u0x8a3ea3c274e8ce68, ; 370 => java/lang/Character
	i64 u0x8a5e40ae2bfb60ee, ; 371 => javax/net/ssl/X509TrustManager
	i64 u0x8c015130260df8da, ; 372 => android/media/MediaMetadataRetriever
	i64 u0x8c77114d6dcd93fe, ; 373 => java/util/function/Function
	i64 u0x8c9cbedbb1657afd, ; 374 => android/content/pm/ApplicationInfo
	i64 u0x8dd45477b60254b9, ; 375 => androidx/media3/exoplayer/PlaybackLooperProvider
	i64 u0x8dda12fa2e2a1761, ; 376 => androidx/media3/exoplayer/audio/DefaultAudioSink$AudioOffloadSupportProvider
	i64 u0x8e80a8cd4be83f8c, ; 377 => android/view/ActionMode
	i64 u0x8f0cb47bdce20841, ; 378 => android/text/Spanned
	i64 u0x9046b03cb7077f82, ; 379 => androidx/media3/common/util/Size
	i64 u0x9063324987148db7, ; 380 => crc6408f0b57705c448da/AuraVideoPipeline_FrameListener
	i64 u0x90b32fd69c813d1a, ; 381 => androidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder
	i64 u0x90b4aeb45636cd6a, ; 382 => mono/android/runtime/OutputStreamAdapter
	i64 u0x912b555aa0007288, ; 383 => android/view/ViewManager
	i64 u0x918d5892c09695ca, ; 384 => androidx/media3/common/MediaMetadata$Builder
	i64 u0x92188d393e2af2d2, ; 385 => java/lang/Throwable
	i64 u0x92b59c839bc46278, ; 386 => java/lang/Thread
	i64 u0x943a2b2e5130aba3, ; 387 => java/util/function/ToDoubleFunction
	i64 u0x9545af6af58a6120, ; 388 => java/util/Map
	i64 u0x9584fc24c466e188, ; 389 => android/graphics/Paint$Cap
	i64 u0x95da26b357f9d721, ; 390 => androidx/media3/exoplayer/source/SampleStream
	i64 u0x965bfaf1ff1da014, ; 391 => java/lang/ReflectiveOperationException
	i64 u0x965f4b81a6eadfa3, ; 392 => android/media/MediaFormat
	i64 u0x968771977a1951a2, ; 393 => android/text/method/LinkMovementMethod
	i64 u0x96b236c6dfc74824, ; 394 => android/net/ConnectivityManager$NetworkCallback
	i64 u0x97e2e9121179cb48, ; 395 => android/graphics/SurfaceTexture
	i64 u0x980f689001eed0a2, ; 396 => androidx/media3/datasource/DataSpec
	i64 u0x98495d2ba4516cf6, ; 397 => crc64928605a5ef146bd8/MediaPlayerKernel_CompletionListener
	i64 u0x9891c9aaeec8ddcf, ; 398 => com/taolive/phone/BootReceiver
	i64 u0x98ba110c6c57da31, ; 399 => java/lang/Float
	i64 u0x98c586f56c023bec, ; 400 => android/graphics/Bitmap$Config
	i64 u0x99436d5f935363e6, ; 401 => android/opengl/GLES10
	i64 u0x995f02becc4146fe, ; 402 => android/content/ClipData
	i64 u0x99b4bc4a856dc9da, ; 403 => android/content/pm/PackageManager
	i64 u0x99df91bab800c287, ; 404 => mono/android/runtime/InputStreamAdapter
	i64 u0x99f1f38759b3ce7d, ; 405 => java/net/Socket
	i64 u0x9a23c2d41060f81e, ; 406 => java/io/File
	i64 u0x9a55c691985b1ff7, ; 407 => android/os/Parcelable$Creator
	i64 u0x9a68fa465ca8abf9, ; 408 => java/io/FileDescriptor
	i64 u0x9af24cee466776ae, ; 409 => androidx/media3/decoder/Decoder
	i64 u0x9b7d2fee9d945b09, ; 410 => java/util/function/BiConsumer
	i64 u0x9bc48619a61f0e65, ; 411 => androidx/media3/exoplayer/source/MediaSourceEventListener
	i64 u0x9cba68cf67f2313b, ; 412 => androidx/media3/common/Player$PositionInfo
	i64 u0x9d1f43b333e65305, ; 413 => android/text/Spannable
	i64 u0x9d5e39f54f24ca21, ; 414 => androidx/media3/exoplayer/upstream/CmcdConfiguration$RequestConfig
	i64 u0x9d6822c4ff6553bf, ; 415 => androidx/media3/decoder/Buffer
	i64 u0x9d9586a9c48e6fd7, ; 416 => androidx/media3/exoplayer/source/MediaSource$Factory
	i64 u0x9db6accc46c9ce7f, ; 417 => java/util/function/Predicate
	i64 u0x9dbfa302c7baf9ec, ; 418 => android/text/GetChars
	i64 u0x9df9ad380c6ccc1b, ; 419 => androidx/media3/extractor/SeekMap$SeekPoints
	i64 u0x9e10a0b3efa170dc, ; 420 => android/view/ContextThemeWrapper
	i64 u0x9e144a178512d456, ; 421 => android/media/MediaPlayer$OnBufferingUpdateListener
	i64 u0x9e6dc3e8eedaf8a8, ; 422 => java/net/SocketException
	i64 u0x9e8497fc52a96d4d, ; 423 => android/graphics/PorterDuff
	i64 u0x9f6540eddd1aefbd, ; 424 => android/net/ConnectivityManager
	i64 u0x9fa1370a1b1093fa, ; 425 => java/lang/NullPointerException
	i64 u0xa00e7a5937597b01, ; 426 => android/net/http/X509TrustManagerExtensions
	i64 u0xa0420826ea644dec, ; 427 => java/lang/Thread$UncaughtExceptionHandler
	i64 u0xa07cbd8408019386, ; 428 => java/net/Proxy
	i64 u0xa093c3c077f4fad3, ; 429 => androidx/media3/exoplayer/audio/DefaultAudioSink$AudioTrackProvider
	i64 u0xa0d6dd163cf9a125, ; 430 => androidx/media3/exoplayer/LoadControl$Parameters
	i64 u0xa1ca713dac36a165, ; 431 => androidx/media3/exoplayer/upstream/BandwidthMeter
	i64 u0xa1d1fb801c274bfc, ; 432 => androidx/media3/common/MediaItem$DrmConfiguration
	i64 u0xa24d07cd0d5c4f0f, ; 433 => android/animation/TimeInterpolator
	i64 u0xa296ae61e11aeb1a, ; 434 => androidx/media3/exoplayer/source/ExternalLoader
	i64 u0xa336c59dc305bd26, ; 435 => androidx/media3/extractor/text/SubtitleParser
	i64 u0xa34b4db9fa4732cc, ; 436 => android/graphics/drawable/InsetDrawable
	i64 u0xa3606cb2bcff9285, ; 437 => androidx/media3/common/Player$Listener
	i64 u0xa3ae8a9d9c7e44c3, ; 438 => java/util/stream/Collector
	i64 u0xa3d3c9e462460eb7, ; 439 => android/graphics/Paint$Style
	i64 u0xa4cc8b3097166227, ; 440 => android/view/View$OnAttachStateChangeListener
	i64 u0xa588668feb1b05b9, ; 441 => android/view/SurfaceView
	i64 u0xa59db4b8b7dbe046, ; 442 => javax/net/ssl/SSLSession
	i64 u0xa799eacdc7a3c17f, ; 443 => androidx/media3/exoplayer/source/BaseMediaSource
	i64 u0xa84252f3dde621c2, ; 444 => androidx/media3/exoplayer/audio/AudioSink$Listener
	i64 u0xa865adbdd81d9951, ; 445 => java/io/OutputStream
	i64 u0xa86f66387eaee170, ; 446 => android/content/SharedPreferences
	i64 u0xa90c6cf1901ef9b1, ; 447 => androidx/media3/exoplayer/PlayerMessage$Sender
	i64 u0xa95eae500754348a, ; 448 => java/net/SocketAddress
	i64 u0xa9ac09fff726bffd, ; 449 => android/graphics/Paint$Join
	i64 u0xa9b9a322af7927a6, ; 450 => androidx/media3/exoplayer/DefaultRenderersFactory
	i64 u0xa9ce15e4e3a206da, ; 451 => android/text/TextWatcher
	i64 u0xaa1e83a09f2fc981, ; 452 => java/nio/Buffer
	i64 u0xaa75ead031784774, ; 453 => javax/net/ssl/SSLSocketFactory
	i64 u0xaa7b11cdd6000676, ; 454 => android/provider/Settings
	i64 u0xaada277c69028670, ; 455 => android/text/method/BaseMovementMethod
	i64 u0xab25a0d95d444eaf, ; 456 => androidx/media3/common/Rating
	i64 u0xab37ee257442413a, ; 457 => java/nio/ByteOrder
	i64 u0xab5c314d4c56f950, ; 458 => androidx/media3/exoplayer/drm/DrmSession$DrmSessionException
	i64 u0xab9fd6a2347439d4, ; 459 => androidx/media3/common/util/ParsableByteArray
	i64 u0xabc3cd0f40f748aa, ; 460 => java/lang/String
	i64 u0xac7bbd754d805e27, ; 461 => android/graphics/BitmapFactory
	i64 u0xac9902bb0e4c5217, ; 462 => java/lang/IllegalArgumentException
	i64 u0xacaf4fe23af1f72a, ; 463 => [S
	i64 u0xacbf549cdef93bef, ; 464 => java/net/HttpURLConnection
	i64 u0xacd58d8d6c5548b2, ; 465 => java/nio/ShortBuffer
	i64 u0xacecf1c31d72b150, ; 466 => androidx/media3/exoplayer/source/MediaPeriod$Callback
	i64 u0xacf9bb2711a947a7, ; 467 => crc64b53a6f6c1e1300c1/MainActivity_ChannelListAdapter
	i64 u0xada6872f699d2ae8, ; 468 => [J
	i64 u0xaea07816209d11a1, ; 469 => android/telephony/TelephonyManager
	i64 u0xaf66bbae6c107286, ; 470 => java/security/cert/CertificateException
	i64 u0xafdf36ba959fe151, ; 471 => androidx/media3/exoplayer/trackselection/TrackSelectorResult
	i64 u0xb02badeb1c97535c, ; 472 => java/lang/Integer
	i64 u0xb135e2d68c8b7ee6, ; 473 => crc64928605a5ef146bd8/ExoPlayerKernel_Forwarder
	i64 u0xb149f754ead3a1f5, ; 474 => crc64b53a6f6c1e1300c1/MainActivity_LockIconView
	i64 u0xb173addb5bfcaed6, ; 475 => androidx/media3/exoplayer/MediaClock
	i64 u0xb18d71343ca8e96f, ; 476 => java/lang/Exception
	i64 u0xb209d55b71ead22c, ; 477 => android/view/animation/Interpolator
	i64 u0xb25c7b4226da60cc, ; 478 => androidx/media3/exoplayer/ExoPlayer$PreloadConfiguration
	i64 u0xb293ea10ff5d69e9, ; 479 => androidx/media3/decoder/CryptoConfig
	i64 u0xb2c741c25ae37e36, ; 480 => androidx/media3/exoplayer/audio/AudioOutputProvider$FormatConfig
	i64 u0xb35eb6248e9a57b7, ; 481 => androidx/media3/exoplayer/audio/AudioCapabilities
	i64 u0xb378438cc777bbf0, ; 482 => android/view/WindowManager$LayoutParams
	i64 u0xb3c6bac6ce6fafd2, ; 483 => androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions
	i64 u0xb3ea8750328eba6b, ; 484 => android/graphics/RectF
	i64 u0xb413bac86bd01034, ; 485 => crc64b53a6f6c1e1300c1/UncaughtCrashPeer
	i64 u0xb44c711ce591a772, ; 486 => mono/android/view/View_OnTouchListenerImplementor
	i64 u0xb4fc3e21cc054bc7, ; 487 => android/graphics/Paint
	i64 u0xb563fee7d41736ed, ; 488 => androidx/media3/common/MediaItem$Builder
	i64 u0xb56e3efa284790aa, ; 489 => android/view/WindowInsets
	i64 u0xb56e879bb5d599f3, ; 490 => android/window/OnBackInvokedCallback
	i64 u0xb5ac04c19de8aabf, ; 491 => android/widget/AbsListView
	i64 u0xb60a0c71bb9d295a, ; 492 => androidx/media3/exoplayer/Renderer
	i64 u0xb6425fca959ab57e, ; 493 => android/text/TextUtils$TruncateAt
	i64 u0xb69317d4cbae2478, ; 494 => android/content/res/Configuration
	i64 u0xb6c4749da9477c3a, ; 495 => [B
	i64 u0xb74dcc31b04b4493, ; 496 => androidx/media3/extractor/ExtractorsFactory
	i64 u0xb76c67383680b849, ; 497 => androidx/media3/exoplayer/source/LoadEventInfo$Builder
	i64 u0xb77aae9e2e13bfcc, ; 498 => android/app/Service
	i64 u0xb7c66216b01d6e9a, ; 499 => androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection
	i64 u0xb7f5ef7674be33e3, ; 500 => androidx/media3/exoplayer/CodecParametersChangeListener
	i64 u0xb7f60ace3fa0816b, ; 501 => android/view/Window
	i64 u0xb874f7480a30d0eb, ; 502 => androidx/media3/datasource/DataSpec$Builder
	i64 u0xb88ad3fcc79a3a15, ; 503 => crc64b53a6f6c1e1300c1/MainActivity
	i64 u0xb8c6dc400481ff5e, ; 504 => androidx/media3/exoplayer/ExoPlayer
	i64 u0xb8df224d6b778ca3, ; 505 => android/view/View
	i64 u0xb8e2b5e1eedccf76, ; 506 => androidx/media3/exoplayer/audio/AudioOffloadSupport$Builder
	i64 u0xb96cd0af23239ee9, ; 507 => androidx/media3/exoplayer/source/DefaultMediaSourceFactory
	i64 u0xb9e48b25660487c5, ; 508 => javax/net/ssl/TrustManager
	i64 u0xba0eff32005a0a62, ; 509 => androidx/media3/exoplayer/audio/AudioRendererEventListener
	i64 u0xbaf8bc077206bc16, ; 510 => crc64928605a5ef146bd8/MediaPlayerKernel_BufferingListener
	i64 u0xbb3714aed5433d20, ; 511 => androidx/media3/common/TrackSelectionParameters$AudioOffloadPreferences
	i64 u0xbb84ccbe48f6c18b, ; 512 => android/os/Looper
	i64 u0xbbaf4b15fe6e0964, ; 513 => android/text/SpannableString
	i64 u0xbc752200615c82b4, ; 514 => crc64928605a5ef146bd8/ExoPlayerKernel_FrameTickForwarder
	i64 u0xbe06c1d2dd1be0ce, ; 515 => android/media/MediaCodecList
	i64 u0xbe06f6e215da9cc0, ; 516 => androidx/media3/common/PriorityTaskManager
	i64 u0xbe858c9cf8f07b42, ; 517 => com/google/common/collect/ImmutableList$Builder
	i64 u0xbef8008144c823b0, ; 518 => androidx/media3/common/Tracks$Group
	i64 u0xbf230bd07d9d1df7, ; 519 => crc64928605a5ef146bd8/MediaPlayerKernel_ErrorListener
	i64 u0xbf6d427143271cb3, ; 520 => java/lang/Object
	i64 u0xbf9dae2beff68075, ; 521 => android/graphics/Insets
	i64 u0xc00f4c2f11efdcff, ; 522 => java/lang/ClassNotFoundException
	i64 u0xc049c2855c8d6137, ; 523 => androidx/media3/exoplayer/SuitableOutputChecker
	i64 u0xc050ed3c0f20eee0, ; 524 => androidx/media3/exoplayer/upstream/DefaultAllocator
	i64 u0xc06a4eb5cda9bea9, ; 525 => android/media/AudioAttributes$Builder
	i64 u0xc089cbdafa1922cb, ; 526 => androidx/media3/exoplayer/upstream/BandwidthMeter$EventListener
	i64 u0xc11c787ba4c12e3e, ; 527 => androidx/media3/exoplayer/RendererConfiguration
	i64 u0xc19241f7950bb1dc, ; 528 => androidx/media3/exoplayer/analytics/AnalyticsListener$Events
	i64 u0xc1a807325c15cf73, ; 529 => android/graphics/Bitmap
	i64 u0xc1cf81a75286e01a, ; 530 => android/media/MediaCrypto
	i64 u0xc241d5ef6e8ac6cd, ; 531 => androidx/media3/exoplayer/mediacodec/MediaCodecAdapter$Factory
	i64 u0xc288a8550f7ef636, ; 532 => android/view/SubMenu
	i64 u0xc2a8e50a5f08afc6, ; 533 => mono/java/lang/RunnableImplementor
	i64 u0xc2d2916e08f7fcd5, ; 534 => android/view/WindowInsetsAnimationController
	i64 u0xc2f59b0db6e79925, ; 535 => androidx/media3/exoplayer/source/MediaSource$MediaPeriodId
	i64 u0xc385d7ec76ca856d, ; 536 => javax/net/ssl/X509ExtendedTrustManager
	i64 u0xc3c24f871dfe39fc, ; 537 => androidx/media3/common/Metadata$Entry
	i64 u0xc3c6c242cfd40303, ; 538 => androidx/media3/exoplayer/audio/AudioOutputProvider$OutputConfig
	i64 u0xc3eb0cbb47f178b9, ; 539 => java/lang/Enum
	i64 u0xc452ee0901c19a4d, ; 540 => android/graphics/drawable/LayerDrawable
	i64 u0xc49dcd4e8473296d, ; 541 => android/opengl/EGLConfig
	i64 u0xc4a5b86533faca84, ; 542 => android/graphics/SurfaceTexture$OnFrameAvailableListener
	i64 u0xc583fd36f9c4ac80, ; 543 => android/opengl/EGL14
	i64 u0xc6013565781afea8, ; 544 => androidx/media3/exoplayer/analytics/AnalyticsListener$EventTime
	i64 u0xc62a8626699a6eff, ; 545 => androidx/media3/exoplayer/source/chunk/MediaChunk
	i64 u0xc6373e535675298e, ; 546 => android/content/ClipboardManager
	i64 u0xc6392d8c4c473ab0, ; 547 => crc64b53a6f6c1e1300c1/MainActivity_ChannelListAdapter_RowHolder
	i64 u0xc6a64908f989db1f, ; 548 => java/util/Spliterator
	i64 u0xc6dcfddd28ee4b89, ; 549 => mono/android/widget/AdapterView_OnItemClickListenerImplementor
	i64 u0xc7f4eb6d046454cc, ; 550 => android/net/NetworkRequest$Builder
	i64 u0xc8d8b42087dce5be, ; 551 => androidx/media3/exoplayer/source/ads/AdsLoader$Provider
	i64 u0xc9567ee5827c49de, ; 552 => androidx/media3/exoplayer/source/ExternalLoader$LoadRequest
	i64 u0xc9907bd32c160fff, ; 553 => android/util/Log
	i64 u0xc9a0ef7507984024, ; 554 => crc64b53a6f6c1e1300c1/MainActivity_FullscreenIconView
	i64 u0xc9f0b2a1b7594f51, ; 555 => java/util/concurrent/Future$State
	i64 u0xca35caf567cfa745, ; 556 => java/util/Collection
	i64 u0xca385c225e4e7cd1, ; 557 => java/nio/charset/Charset
	i64 u0xca754b77efc8606b, ; 558 => android/app/NotificationManager
	i64 u0xcabf871ef950ad91, ; 559 => android/view/View$OnClickListener
	i64 u0xcb4af9b128fa333f, ; 560 => android/view/SurfaceHolder
	i64 u0xcb4c66459abcaf47, ; 561 => java/util/function/BiFunction
	i64 u0xcc306823503920e9, ; 562 => android/app/Application
	i64 u0xcc3c26b070861b6e, ; 563 => android/view/ViewPropertyAnimator
	i64 u0xcc7ddce4950bd144, ; 564 => androidx/media3/datasource/HttpDataSource$Factory
	i64 u0xcd2826ea6c10615f, ; 565 => androidx/media3/exoplayer/metadata/MetadataOutput
	i64 u0xcdab92a676cb69e2, ; 566 => androidx/media3/exoplayer/upstream/Allocation
	i64 u0xcdb61e962e110ef9, ; 567 => androidx/media3/common/MediaItem$AdsConfiguration$Builder
	i64 u0xcdf4fe3b1db1eeb0, ; 568 => android/view/MenuItem
	i64 u0xce3b78826c33a15b, ; 569 => android/view/View$MeasureSpec
	i64 u0xce4220df2e65ad7c, ; 570 => androidx/media3/exoplayer/SuitableOutputChecker$Callback
	i64 u0xce5e729c5710c7ff, ; 571 => android/media/MediaCodecInfo$CodecCapabilities
	i64 u0xcee1565153a50015, ; 572 => crc64928605a5ef146bd8/ExoPlayerKernel_SegmentLoadForwarder
	i64 u0xcf39baccd58d9870, ; 573 => androidx/media3/common/AdPlaybackState$SkipInfo
	i64 u0xcf4598dee84af51c, ; 574 => androidx/media3/common/text/CueGroup
	i64 u0xcff439665ffdae38, ; 575 => java/security/GeneralSecurityException
	i64 u0xd0733c320aa3ff03, ; 576 => mono/android/view/View_OnLayoutChangeListenerImplementor
	i64 u0xd0e722c3b0bde16f, ; 577 => android/graphics/Typeface
	i64 u0xd10cef77b42cd8bf, ; 578 => androidx/media3/common/AdOverlayInfo
	i64 u0xd1b288a9c7bb8f53, ; 579 => java/lang/Double
	i64 u0xd1bb565fc45586eb, ; 580 => android/app/PendingIntent
	i64 u0xd1c5e40206cc64ab, ; 581 => androidx/media3/exoplayer/LoadingInfo$Builder
	i64 u0xd209f455b02d0c6b, ; 582 => android/media/MediaPlayer$OnCompletionListener
	i64 u0xd28e5517fc5cfdc2, ; 583 => androidx/media3/exoplayer/source/ads/AdsLoader$EventListener
	i64 u0xd2c22a74efd7fe43, ; 584 => androidx/media3/common/DrmInitData
	i64 u0xd2fc750314fd2213, ; 585 => [D
	i64 u0xd30148dd273393e3, ; 586 => androidx/media3/exoplayer/audio/AudioOutputProvider
	i64 u0xd31f101d4b856661, ; 587 => androidx/media3/extractor/text/SubtitleParser$Factory
	i64 u0xd3fca4b0ddad8277, ; 588 => androidx/media3/extractor/text/SubtitleParser$OutputOptions
	i64 u0xd4cb16a69ea2d361, ; 589 => androidx/media3/datasource/DefaultHttpDataSource
	i64 u0xd5489fd21d14bc13, ; 590 => androidx/media3/datasource/DataSource$Factory
	i64 u0xd556926703610687, ; 591 => android/media/MediaCodecInfo$CodecProfileLevel
	i64 u0xd5a28b8fa6d48e71, ; 592 => android/os/Build
	i64 u0xd5abcc99169a337f, ; 593 => android/view/Display$HdrCapabilities
	i64 u0xd758f43330d4e0ad, ; 594 => android/graphics/drawable/Icon
	i64 u0xd7bca846bc82a088, ; 595 => androidx/media3/exoplayer/RenderersFactory
	i64 u0xd7bf0ca2c70de05c, ; 596 => android/util/DisplayMetrics
	i64 u0xd7cdd33f334d627f, ; 597 => android/media/MediaCodecInfo
	i64 u0xd88443e11b25ea33, ; 598 => java/util/function/UnaryOperator
	i64 u0xd8c4be5ac2f4de2a, ; 599 => crc64b53a6f6c1e1300c1/MainActivity_PipLayoutWatcher
	i64 u0xd9a488778f3fb671, ; 600 => androidx/media3/extractor/TrackOutput
	i64 u0xdbb2d0179830a0a6, ; 601 => androidx/media3/common/MediaItem$SubtitleConfiguration
	i64 u0xdbb76cb30e7b6509, ; 602 => android/content/ContentResolver
	i64 u0xdc8c5477e2f268e6, ; 603 => androidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher
	i64 u0xdc8cbcd782c8060c, ; 604 => androidx/media3/exoplayer/image/ImageOutput
	i64 u0xdd1be2cbd6f12f36, ; 605 => crc64b53a6f6c1e1300c1/MainActivity_SwitchView
	i64 u0xdd812f1d4afa427b, ; 606 => java/lang/UnsupportedOperationException
	i64 u0xde36efb42da7cc2d, ; 607 => javax/net/ssl/SSLSessionContext
	i64 u0xde9b5e8488610564, ; 608 => android/view/GestureDetector$SimpleOnGestureListener
	i64 u0xdf4015279dcf3982, ; 609 => com/taolive/kernel/TaoAiJni
	i64 u0xdf57213be15322dd, ; 610 => android/graphics/Paint$FontMetrics
	i64 u0xdf7a8cd0384eaf2c, ; 611 => android/view/animation/DecelerateInterpolator
	i64 u0xdfabd9351f4351a6, ; 612 => [Ljava/lang/Object;
	i64 u0xdfd5ccafba5e6939, ; 613 => androidx/media3/exoplayer/source/chunk/Chunk
	i64 u0xdfe4dcd9368f935e, ; 614 => crc64b53a6f6c1e1300c1/MainActivity_TabIndicatorDrawable
	i64 u0xdfef58a3c722a78d, ; 615 => android/view/ContextMenu
	i64 u0xe024b538ad65ea66, ; 616 => java/util/function/Consumer
	i64 u0xe0446bf91fb0c2dd, ; 617 => java/lang/NoClassDefFoundError
	i64 u0xe084597aeb6014f1, ; 618 => androidx/media3/exoplayer/audio/AudioSink$AudioTrackConfig
	i64 u0xe1237affcd42a0dc, ; 619 => android/app/RemoteAction
	i64 u0xe16a6d5f0e70fc15, ; 620 => androidx/media3/common/MediaItem$LiveConfiguration
	i64 u0xe1b3c5871398eb28, ; 621 => java/nio/channels/FileChannel
	i64 u0xe22bb95540a673ba, ; 622 => android/window/OnBackInvokedDispatcher
	i64 u0xe28cd0a2e6de00c1, ; 623 => java/security/KeyStore
	i64 u0xe28f7119e3bcea05, ; 624 => android/util/Rational
	i64 u0xe3843bf91193455c, ; 625 => android/util/SparseArray
	i64 u0xe38528954b158fff, ; 626 => java/util/concurrent/Executor
	i64 u0xe39829b35e720e04, ; 627 => java/util/function/IntConsumer
	i64 u0xe49a9fb94901f9b6, ; 628 => androidx/media3/exoplayer/CodecParameters
	i64 u0xe4f6c83baa637de1, ; 629 => androidx/media3/exoplayer/source/LoadEventInfo
	i64 u0xe50fb4f0adb1330f, ; 630 => android/widget/ImageView
	i64 u0xe5198b3185c5450a, ; 631 => android/text/NoCopySpan
	i64 u0xe59c130e7d1e4ac3, ; 632 => java/security/SecureRandom
	i64 u0xe5abbaa9de37d34b, ; 633 => net/dot/jni/ManagedPeer
	i64 u0xe66e73e6f14e03d2, ; 634 => android/widget/AdapterView$OnItemLongClickListener
	i64 u0xe69fd761f3982876, ; 635 => androidx/media3/exoplayer/source/SequenceableLoader$Callback
	i64 u0xe79198d17cd61fdd, ; 636 => android/content/pm/PackageInfo
	i64 u0xe7c5168fd08808ad, ; 637 => android/content/res/AssetFileDescriptor
	i64 u0xe8d0c30ab85673ff, ; 638 => android/view/View$OnTouchListener
	i64 u0xe8ea7675ab17537b, ; 639 => androidx/media3/common/VideoSize
	i64 u0xe94dd9d7a0bada9f, ; 640 => android/content/res/AssetManager
	i64 u0xea359ab208dcc9ce, ; 641 => androidx/media3/exoplayer/audio/DefaultAudioSink$Builder
	i64 u0xea429b6c352c1c1a, ; 642 => android/view/animation/TranslateAnimation
	i64 u0xea77581d05ee4142, ; 643 => android/view/ViewTreeObserver$OnGlobalLayoutListener
	i64 u0xeaf6a5430f0b3623, ; 644 => androidx/media3/common/util/HandlerWrapper
	i64 u0xeaf79fd2ac71dd8d, ; 645 => androidx/media3/exoplayer/source/SequenceableLoader
	i64 u0xeb82145dcac4c559, ; 646 => java/lang/Long
	i64 u0xecc664246711fbb4, ; 647 => android/text/method/ScrollingMovementMethod
	i64 u0xecf38943338adb32, ; 648 => java/security/cert/X509Certificate
	i64 u0xed0f4f286212f02f, ; 649 => androidx/media3/exoplayer/ScrubbingModeParameters
	i64 u0xed3bf28f37177c87, ; 650 => android/content/SharedPreferences$OnSharedPreferenceChangeListener
	i64 u0xed49ed70aa9be1b3, ; 651 => java/nio/channels/spi/AbstractInterruptibleChannel
	i64 u0xee58348f4c4ad939, ; 652 => javax/net/ssl/HostnameVerifier
	i64 u0xee6f3d1e7507d907, ; 653 => java/util/Enumeration
	i64 u0xef2f2996a1d369cc, ; 654 => java/io/FileInputStream
	i64 u0xef6af9e9e9537961, ; 655 => androidx/media3/common/AudioAttributes
	i64 u0xef7212ef395f64aa, ; 656 => mono/android/view/View_OnFocusChangeListenerImplementor
	i64 u0xef7cdd3b1474696b, ; 657 => androidx/media3/exoplayer/mediacodec/MediaCodecAdapter
	i64 u0xefd8c7aa4b48418e, ; 658 => android/widget/LinearLayout
	i64 u0xf11f22a6441fcfbc, ; 659 => java/lang/IndexOutOfBoundsException
	i64 u0xf15bb28304fee21c, ; 660 => android/provider/Settings$NameValueTable
	i64 u0xf22cf63aa0d1ef6e, ; 661 => java/util/stream/Collector$Characteristics
	i64 u0xf2952bad3c8f0233, ; 662 => android/text/Editable
	i64 u0xf298604f5a285696, ; 663 => androidx/media3/exoplayer/trackselection/TrackSelector
	i64 u0xf33d12d37fcb9d39, ; 664 => androidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder
	i64 u0xf341340135ff977a, ; 665 => androidx/media3/exoplayer/audio/AudioOffloadSupport
	i64 u0xf38608385d689955, ; 666 => mono/android/runtime/JavaArray
	i64 u0xf3a25a70c82ffc78, ; 667 => crc64b53a6f6c1e1300c1/CellularAssist_CellularWatchCallback
	i64 u0xf3d4ab08aaf25ccb, ; 668 => java/net/UnknownServiceException
	i64 u0xf3d9da552fe9a5a7, ; 669 => mono/android/text/TextWatcherImplementor
	i64 u0xf430e69bc72bf5c0, ; 670 => android/media/metrics/LogSessionId
	i64 u0xf4cdd8075cf457e7, ; 671 => android/app/PictureInPictureParams$Builder
	i64 u0xf5085ea57b8d83a4, ; 672 => android/view/accessibility/AccessibilityEvent
	i64 u0xf54591d16dde07b0, ; 673 => androidx/media3/common/MediaItem$DrmConfiguration$Builder
	i64 u0xf5ab0aa16946826a, ; 674 => androidx/media3/exoplayer/source/MediaSource$MediaSourceCaller
	i64 u0xf5b5b040dcf95861, ; 675 => androidx/media3/extractor/ExtractorInput
	i64 u0xf652408cf9160c75, ; 676 => androidx/media3/common/Effect
	i64 u0xf69be4289311bd6a, ; 677 => androidx/media3/common/DeviceInfo
	i64 u0xf6a84ab2352c2e84, ; 678 => java/util/function/ToLongFunction
	i64 u0xf7768738b1332a04, ; 679 => androidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig
	i64 u0xf7ddcc695f215fd4, ; 680 => mono/androidx/media3/exoplayer/audio/AudioSink_ListenerImplementor
	i64 u0xf802f39215e94c81, ; 681 => androidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher
	i64 u0xf85cbededb432844, ; 682 => java/security/spec/EncodedKeySpec
	i64 u0xf9ad79a231c20217, ; 683 => java/util/AbstractCollection
	i64 u0xfa1baa381b3f9cde, ; 684 => mono/java/lang/Runnable
	i64 u0xfb0541dba11b69d9, ; 685 => android/graphics/Color
	i64 u0xfb451910cd924e38, ; 686 => androidx/media3/exoplayer/drm/DrmSessionEventListener
	i64 u0xfb7b7b8c49bcd78a, ; 687 => androidx/media3/exoplayer/audio/AudioOutputProvider$FormatConfig$Builder
	i64 u0xfb9a51a22eb2843f, ; 688 => javax/security/cert/Certificate
	i64 u0xfbe9bfa5cc50fed6, ; 689 => java/util/HashSet
	i64 u0xfc78a7521cff7b95, ; 690 => androidx/media3/exoplayer/LivePlaybackSpeedControl
	i64 u0xfd2b1a3de667eb51, ; 691 => java/lang/Runnable
	i64 u0xfd32c7b4b775d06c, ; 692 => androidx/media3/common/Tracks
	i64 u0xfd45cc49d3236300, ; 693 => android/os/IBinder$DeathRecipient
	i64 u0xfd830ff8e6ccffed, ; 694 => android/widget/AdapterView$OnItemClickListener
	i64 u0xfd853b4373fcc7f1, ; 695 => android/view/WindowMetrics
	i64 u0xfdb80a97163c2d42, ; 696 => androidx/media3/common/AdPlaybackState$AdGroup
	i64 u0xfdcad28d1bb1e596, ; 697 => androidx/media3/extractor/SeekPoint
	i64 u0xfe07df0b35277433, ; 698 => android/widget/LinearLayout$LayoutParams
	i64 u0xfe1a93aee76753cc, ; 699 => androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy
	i64 u0xfe6b0b2cfdd593b8, ; 700 => android/text/style/ForegroundColorSpan
	i64 u0xfebf2b77f1940e7e ; 701 => java/security/PrivateKey
], align 8

@module0_managed_to_java = internal dso_local constant [14 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000006, ; uint32_t type_token_id
		i32 612; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 385; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 520; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200002d, ; uint32_t type_token_id
		i32 260; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000031, ; uint32_t type_token_id
		i32 495; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000035, ; uint32_t type_token_id
		i32 229; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000039, ; uint32_t type_token_id
		i32 463; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200003d, ; uint32_t type_token_id
		i32 325; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000041, ; uint32_t type_token_id
		i32 468; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000045, ; uint32_t type_token_id
		i32 162; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000049, ; uint32_t type_token_id
		i32 585; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 75; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 219; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000095, ; uint32_t type_token_id
		i32 633; uint32_t java_map_index
	} ; 13
], align 4

@module0_managed_to_java_duplicates = internal dso_local constant [2 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 612; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 612; uint32_t java_map_index
	} ; 1
], align 4

@module1_managed_to_java = internal dso_local constant [136 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000074, ; uint32_t type_token_id
		i32 504; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000075, ; uint32_t type_token_id
		i32 628; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000076, ; uint32_t type_token_id
		i32 341; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000077, ; uint32_t type_token_id
		i32 297; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000078, ; uint32_t type_token_id
		i32 165; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000079, ; uint32_t type_token_id
		i32 240; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200007a, ; uint32_t type_token_id
		i32 16; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200007b, ; uint32_t type_token_id
		i32 450; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200007c, ; uint32_t type_token_id
		i32 320; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200007d, ; uint32_t type_token_id
		i32 500; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x0200007f, ; uint32_t type_token_id
		i32 90; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000081, ; uint32_t type_token_id
		i32 12; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000082, ; uint32_t type_token_id
		i32 478; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000084, ; uint32_t type_token_id
		i32 690; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000086, ; uint32_t type_token_id
		i32 430; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000087, ; uint32_t type_token_id
		i32 322; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000089, ; uint32_t type_token_id
		i32 475; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x0200008b, ; uint32_t type_token_id
		i32 492; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x0200008d, ; uint32_t type_token_id
		i32 357; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x0200008f, ; uint32_t type_token_id
		i32 102; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x02000091, ; uint32_t type_token_id
		i32 595; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x02000093, ; uint32_t type_token_id
		i32 570; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x02000095, ; uint32_t type_token_id
		i32 523; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x02000097, ; uint32_t type_token_id
		i32 347; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x02000098, ; uint32_t type_token_id
		i32 581; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x02000099, ; uint32_t type_token_id
		i32 375; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x0200009a, ; uint32_t type_token_id
		i32 38; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x0200009b, ; uint32_t type_token_id
		i32 447; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x0200009d, ; uint32_t type_token_id
		i32 293; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x0200009f, ; uint32_t type_token_id
		i32 527; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x020000a0, ; uint32_t type_token_id
		i32 649; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x020000a1, ; uint32_t type_token_id
		i32 336; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x020000a2, ; uint32_t type_token_id
		i32 177; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x020000a3, ; uint32_t type_token_id
		i32 566; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 195; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x020000a5, ; uint32_t type_token_id
		i32 72; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x020000a7, ; uint32_t type_token_id
		i32 414; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x020000a9, ; uint32_t type_token_id
		i32 524; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x020000aa, ; uint32_t type_token_id
		i32 187; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x020000ac, ; uint32_t type_token_id
		i32 331; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x020000ae, ; uint32_t type_token_id
		i32 526; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x020000b0, ; uint32_t type_token_id
		i32 431; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x020000b2, ; uint32_t type_token_id
		i32 483; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x020000b3, ; uint32_t type_token_id
		i32 499; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x020000b4, ; uint32_t type_token_id
		i32 278; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x020000b5, ; uint32_t type_token_id
		i32 699; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x020000b7, ; uint32_t type_token_id
		i32 176; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x020000b9, ; uint32_t type_token_id
		i32 26; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x020000bb, ; uint32_t type_token_id
		i32 265; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x020000bc, ; uint32_t type_token_id
		i32 663; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x020000bd, ; uint32_t type_token_id
		i32 200; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x020000c0, ; uint32_t type_token_id
		i32 471; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x020000c1, ; uint32_t type_token_id
		i32 80; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x020000c2, ; uint32_t type_token_id
		i32 531; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x020000c4, ; uint32_t type_token_id
		i32 27; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x020000c6, ; uint32_t type_token_id
		i32 263; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x020000c8, ; uint32_t type_token_id
		i32 657; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x020000ca, ; uint32_t type_token_id
		i32 193; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x020000cc, ; uint32_t type_token_id
		i32 41; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x020000cd, ; uint32_t type_token_id
		i32 126; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x020000cf, ; uint32_t type_token_id
		i32 253; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x020000d0, ; uint32_t type_token_id
		i32 458; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x020000d1, ; uint32_t type_token_id
		i32 239; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x020000d3, ; uint32_t type_token_id
		i32 603; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x020000d4, ; uint32_t type_token_id
		i32 686; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x020000d6, ; uint32_t type_token_id
		i32 91; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x020000d8, ; uint32_t type_token_id
		i32 13; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x020000da, ; uint32_t type_token_id
		i32 134; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x020000dc, ; uint32_t type_token_id
		i32 138; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x020000dd, ; uint32_t type_token_id
		i32 221; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x020000df, ; uint32_t type_token_id
		i32 528; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x020000e0, ; uint32_t type_token_id
		i32 544; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x020000e1, ; uint32_t type_token_id
		i32 362; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x020000e3, ; uint32_t type_token_id
		i32 279; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x020000e4, ; uint32_t type_token_id
		i32 169; uint32_t java_map_index
	}, ; 74
	%struct.TypeMapModuleEntry {
		i32 u0x020000e6, ; uint32_t type_token_id
		i32 294; uint32_t java_map_index
	}, ; 75
	%struct.TypeMapModuleEntry {
		i32 u0x020000e8, ; uint32_t type_token_id
		i32 288; uint32_t java_map_index
	}, ; 76
	%struct.TypeMapModuleEntry {
		i32 u0x020000ea, ; uint32_t type_token_id
		i32 345; uint32_t java_map_index
	}, ; 77
	%struct.TypeMapModuleEntry {
		i32 u0x020000ec, ; uint32_t type_token_id
		i32 443; uint32_t java_map_index
	}, ; 78
	%struct.TypeMapModuleEntry {
		i32 u0x020000ee, ; uint32_t type_token_id
		i32 348; uint32_t java_map_index
	}, ; 79
	%struct.TypeMapModuleEntry {
		i32 u0x020000f0, ; uint32_t type_token_id
		i32 507; uint32_t java_map_index
	}, ; 80
	%struct.TypeMapModuleEntry {
		i32 u0x020000f1, ; uint32_t type_token_id
		i32 552; uint32_t java_map_index
	}, ; 81
	%struct.TypeMapModuleEntry {
		i32 u0x020000f2, ; uint32_t type_token_id
		i32 434; uint32_t java_map_index
	}, ; 82
	%struct.TypeMapModuleEntry {
		i32 u0x020000f4, ; uint32_t type_token_id
		i32 466; uint32_t java_map_index
	}, ; 83
	%struct.TypeMapModuleEntry {
		i32 u0x020000f6, ; uint32_t type_token_id
		i32 258; uint32_t java_map_index
	}, ; 84
	%struct.TypeMapModuleEntry {
		i32 u0x020000f8, ; uint32_t type_token_id
		i32 416; uint32_t java_map_index
	}, ; 85
	%struct.TypeMapModuleEntry {
		i32 u0x020000fa, ; uint32_t type_token_id
		i32 535; uint32_t java_map_index
	}, ; 86
	%struct.TypeMapModuleEntry {
		i32 u0x020000fb, ; uint32_t type_token_id
		i32 674; uint32_t java_map_index
	}, ; 87
	%struct.TypeMapModuleEntry {
		i32 u0x020000fd, ; uint32_t type_token_id
		i32 5; uint32_t java_map_index
	}, ; 88
	%struct.TypeMapModuleEntry {
		i32 u0x020000ff, ; uint32_t type_token_id
		i32 681; uint32_t java_map_index
	}, ; 89
	%struct.TypeMapModuleEntry {
		i32 u0x02000100, ; uint32_t type_token_id
		i32 411; uint32_t java_map_index
	}, ; 90
	%struct.TypeMapModuleEntry {
		i32 u0x02000102, ; uint32_t type_token_id
		i32 390; uint32_t java_map_index
	}, ; 91
	%struct.TypeMapModuleEntry {
		i32 u0x02000104, ; uint32_t type_token_id
		i32 635; uint32_t java_map_index
	}, ; 92
	%struct.TypeMapModuleEntry {
		i32 u0x02000106, ; uint32_t type_token_id
		i32 645; uint32_t java_map_index
	}, ; 93
	%struct.TypeMapModuleEntry {
		i32 u0x02000108, ; uint32_t type_token_id
		i32 82; uint32_t java_map_index
	}, ; 94
	%struct.TypeMapModuleEntry {
		i32 u0x0200010a, ; uint32_t type_token_id
		i32 629; uint32_t java_map_index
	}, ; 95
	%struct.TypeMapModuleEntry {
		i32 u0x0200010b, ; uint32_t type_token_id
		i32 497; uint32_t java_map_index
	}, ; 96
	%struct.TypeMapModuleEntry {
		i32 u0x0200010c, ; uint32_t type_token_id
		i32 109; uint32_t java_map_index
	}, ; 97
	%struct.TypeMapModuleEntry {
		i32 u0x0200010d, ; uint32_t type_token_id
		i32 112; uint32_t java_map_index
	}, ; 98
	%struct.TypeMapModuleEntry {
		i32 u0x0200010e, ; uint32_t type_token_id
		i32 613; uint32_t java_map_index
	}, ; 99
	%struct.TypeMapModuleEntry {
		i32 u0x02000110, ; uint32_t type_token_id
		i32 271; uint32_t java_map_index
	}, ; 100
	%struct.TypeMapModuleEntry {
		i32 u0x02000112, ; uint32_t type_token_id
		i32 545; uint32_t java_map_index
	}, ; 101
	%struct.TypeMapModuleEntry {
		i32 u0x02000114, ; uint32_t type_token_id
		i32 120; uint32_t java_map_index
	}, ; 102
	%struct.TypeMapModuleEntry {
		i32 u0x02000115, ; uint32_t type_token_id
		i32 133; uint32_t java_map_index
	}, ; 103
	%struct.TypeMapModuleEntry {
		i32 u0x02000116, ; uint32_t type_token_id
		i32 583; uint32_t java_map_index
	}, ; 104
	%struct.TypeMapModuleEntry {
		i32 u0x02000118, ; uint32_t type_token_id
		i32 551; uint32_t java_map_index
	}, ; 105
	%struct.TypeMapModuleEntry {
		i32 u0x0200011a, ; uint32_t type_token_id
		i32 210; uint32_t java_map_index
	}, ; 106
	%struct.TypeMapModuleEntry {
		i32 u0x0200011c, ; uint32_t type_token_id
		i32 565; uint32_t java_map_index
	}, ; 107
	%struct.TypeMapModuleEntry {
		i32 u0x0200011e, ; uint32_t type_token_id
		i32 14; uint32_t java_map_index
	}, ; 108
	%struct.TypeMapModuleEntry {
		i32 u0x02000120, ; uint32_t type_token_id
		i32 282; uint32_t java_map_index
	}, ; 109
	%struct.TypeMapModuleEntry {
		i32 u0x02000122, ; uint32_t type_token_id
		i32 604; uint32_t java_map_index
	}, ; 110
	%struct.TypeMapModuleEntry {
		i32 u0x02000124, ; uint32_t type_token_id
		i32 481; uint32_t java_map_index
	}, ; 111
	%struct.TypeMapModuleEntry {
		i32 u0x02000125, ; uint32_t type_token_id
		i32 665; uint32_t java_map_index
	}, ; 112
	%struct.TypeMapModuleEntry {
		i32 u0x02000126, ; uint32_t type_token_id
		i32 506; uint32_t java_map_index
	}, ; 113
	%struct.TypeMapModuleEntry {
		i32 u0x02000127, ; uint32_t type_token_id
		i32 213; uint32_t java_map_index
	}, ; 114
	%struct.TypeMapModuleEntry {
		i32 u0x02000128, ; uint32_t type_token_id
		i32 376; uint32_t java_map_index
	}, ; 115
	%struct.TypeMapModuleEntry {
		i32 u0x0200012a, ; uint32_t type_token_id
		i32 319; uint32_t java_map_index
	}, ; 116
	%struct.TypeMapModuleEntry {
		i32 u0x0200012c, ; uint32_t type_token_id
		i32 429; uint32_t java_map_index
	}, ; 117
	%struct.TypeMapModuleEntry {
		i32 u0x0200012e, ; uint32_t type_token_id
		i32 641; uint32_t java_map_index
	}, ; 118
	%struct.TypeMapModuleEntry {
		i32 u0x0200012f, ; uint32_t type_token_id
		i32 147; uint32_t java_map_index
	}, ; 119
	%struct.TypeMapModuleEntry {
		i32 u0x02000131, ; uint32_t type_token_id
		i32 270; uint32_t java_map_index
	}, ; 120
	%struct.TypeMapModuleEntry {
		i32 u0x02000133, ; uint32_t type_token_id
		i32 480; uint32_t java_map_index
	}, ; 121
	%struct.TypeMapModuleEntry {
		i32 u0x02000134, ; uint32_t type_token_id
		i32 687; uint32_t java_map_index
	}, ; 122
	%struct.TypeMapModuleEntry {
		i32 u0x02000135, ; uint32_t type_token_id
		i32 317; uint32_t java_map_index
	}, ; 123
	%struct.TypeMapModuleEntry {
		i32 u0x02000136, ; uint32_t type_token_id
		i32 113; uint32_t java_map_index
	}, ; 124
	%struct.TypeMapModuleEntry {
		i32 u0x02000137, ; uint32_t type_token_id
		i32 100; uint32_t java_map_index
	}, ; 125
	%struct.TypeMapModuleEntry {
		i32 u0x02000139, ; uint32_t type_token_id
		i32 538; uint32_t java_map_index
	}, ; 126
	%struct.TypeMapModuleEntry {
		i32 u0x0200013a, ; uint32_t type_token_id
		i32 360; uint32_t java_map_index
	}, ; 127
	%struct.TypeMapModuleEntry {
		i32 u0x0200013b, ; uint32_t type_token_id
		i32 586; uint32_t java_map_index
	}, ; 128
	%struct.TypeMapModuleEntry {
		i32 u0x0200013d, ; uint32_t type_token_id
		i32 509; uint32_t java_map_index
	}, ; 129
	%struct.TypeMapModuleEntry {
		i32 u0x0200013f, ; uint32_t type_token_id
		i32 679; uint32_t java_map_index
	}, ; 130
	%struct.TypeMapModuleEntry {
		i32 u0x02000140, ; uint32_t type_token_id
		i32 664; uint32_t java_map_index
	}, ; 131
	%struct.TypeMapModuleEntry {
		i32 u0x02000141, ; uint32_t type_token_id
		i32 618; uint32_t java_map_index
	}, ; 132
	%struct.TypeMapModuleEntry {
		i32 u0x02000142, ; uint32_t type_token_id
		i32 444; uint32_t java_map_index
	}, ; 133
	%struct.TypeMapModuleEntry {
		i32 u0x0200014b, ; uint32_t type_token_id
		i32 680; uint32_t java_map_index
	}, ; 134
	%struct.TypeMapModuleEntry {
		i32 u0x0200014c, ; uint32_t type_token_id
		i32 305; uint32_t java_map_index
	} ; 135
], align 4

@module1_managed_to_java_duplicates = internal dso_local constant [75 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200007e, ; uint32_t type_token_id
		i32 500; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000080, ; uint32_t type_token_id
		i32 90; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000083, ; uint32_t type_token_id
		i32 504; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000085, ; uint32_t type_token_id
		i32 690; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000088, ; uint32_t type_token_id
		i32 322; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 475; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200008c, ; uint32_t type_token_id
		i32 492; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200008e, ; uint32_t type_token_id
		i32 357; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000090, ; uint32_t type_token_id
		i32 102; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000092, ; uint32_t type_token_id
		i32 595; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000094, ; uint32_t type_token_id
		i32 570; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000096, ; uint32_t type_token_id
		i32 523; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200009c, ; uint32_t type_token_id
		i32 447; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x0200009e, ; uint32_t type_token_id
		i32 293; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x020000a6, ; uint32_t type_token_id
		i32 72; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x020000a8, ; uint32_t type_token_id
		i32 414; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x020000ab, ; uint32_t type_token_id
		i32 187; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x020000ad, ; uint32_t type_token_id
		i32 331; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x020000af, ; uint32_t type_token_id
		i32 526; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x020000b1, ; uint32_t type_token_id
		i32 431; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x020000b6, ; uint32_t type_token_id
		i32 699; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x020000b8, ; uint32_t type_token_id
		i32 176; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x020000ba, ; uint32_t type_token_id
		i32 26; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x020000be, ; uint32_t type_token_id
		i32 200; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x020000bf, ; uint32_t type_token_id
		i32 663; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x020000c3, ; uint32_t type_token_id
		i32 531; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x020000c5, ; uint32_t type_token_id
		i32 27; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x020000c7, ; uint32_t type_token_id
		i32 263; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x020000c9, ; uint32_t type_token_id
		i32 657; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x020000cb, ; uint32_t type_token_id
		i32 193; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x020000ce, ; uint32_t type_token_id
		i32 126; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x020000d2, ; uint32_t type_token_id
		i32 239; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x020000d5, ; uint32_t type_token_id
		i32 686; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x020000d7, ; uint32_t type_token_id
		i32 91; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x020000d9, ; uint32_t type_token_id
		i32 13; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x020000db, ; uint32_t type_token_id
		i32 134; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x020000de, ; uint32_t type_token_id
		i32 221; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x020000e2, ; uint32_t type_token_id
		i32 362; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x020000e5, ; uint32_t type_token_id
		i32 169; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x020000e7, ; uint32_t type_token_id
		i32 294; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x020000e9, ; uint32_t type_token_id
		i32 288; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x020000eb, ; uint32_t type_token_id
		i32 345; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x020000ed, ; uint32_t type_token_id
		i32 443; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x020000ef, ; uint32_t type_token_id
		i32 348; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x020000f3, ; uint32_t type_token_id
		i32 434; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x020000f5, ; uint32_t type_token_id
		i32 466; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x020000f7, ; uint32_t type_token_id
		i32 258; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x020000f9, ; uint32_t type_token_id
		i32 416; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x020000fc, ; uint32_t type_token_id
		i32 674; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x020000fe, ; uint32_t type_token_id
		i32 5; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x02000101, ; uint32_t type_token_id
		i32 411; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x02000103, ; uint32_t type_token_id
		i32 390; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x02000105, ; uint32_t type_token_id
		i32 635; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x02000107, ; uint32_t type_token_id
		i32 645; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x02000109, ; uint32_t type_token_id
		i32 82; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x0200010f, ; uint32_t type_token_id
		i32 613; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x02000111, ; uint32_t type_token_id
		i32 271; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x02000113, ; uint32_t type_token_id
		i32 545; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x02000117, ; uint32_t type_token_id
		i32 583; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x02000119, ; uint32_t type_token_id
		i32 551; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x0200011b, ; uint32_t type_token_id
		i32 210; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x0200011d, ; uint32_t type_token_id
		i32 565; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x0200011f, ; uint32_t type_token_id
		i32 14; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x02000121, ; uint32_t type_token_id
		i32 282; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x02000123, ; uint32_t type_token_id
		i32 604; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x02000129, ; uint32_t type_token_id
		i32 376; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x0200012b, ; uint32_t type_token_id
		i32 319; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x0200012d, ; uint32_t type_token_id
		i32 429; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x02000130, ; uint32_t type_token_id
		i32 147; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x02000132, ; uint32_t type_token_id
		i32 270; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x02000138, ; uint32_t type_token_id
		i32 100; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x0200013c, ; uint32_t type_token_id
		i32 586; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x0200013e, ; uint32_t type_token_id
		i32 509; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x02000143, ; uint32_t type_token_id
		i32 444; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x0200014d, ; uint32_t type_token_id
		i32 305; uint32_t java_map_index
	} ; 74
], align 4

@module2_managed_to_java = internal dso_local constant [11 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 63; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000018, ; uint32_t type_token_id
		i32 396; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000019, ; uint32_t type_token_id
		i32 502; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200001a, ; uint32_t type_token_id
		i32 589; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200001b, ; uint32_t type_token_id
		i32 321; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200001c, ; uint32_t type_token_id
		i32 590; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200001e, ; uint32_t type_token_id
		i32 256; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000020, ; uint32_t type_token_id
		i32 564; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000022, ; uint32_t type_token_id
		i32 308; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000028, ; uint32_t type_token_id
		i32 166; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000029, ; uint32_t type_token_id
		i32 9; uint32_t java_map_index
	} ; 10
], align 4

@module2_managed_to_java_duplicates = internal dso_local constant [5 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000017, ; uint32_t type_token_id
		i32 63; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200001d, ; uint32_t type_token_id
		i32 590; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200001f, ; uint32_t type_token_id
		i32 256; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000021, ; uint32_t type_token_id
		i32 564; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000023, ; uint32_t type_token_id
		i32 308; uint32_t java_map_index
	} ; 4
], align 4

@module3_managed_to_java = internal dso_local constant [6 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 415; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 111; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 304; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 479; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 114; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000010, ; uint32_t type_token_id
		i32 409; uint32_t java_map_index
	} ; 5
], align 4

@module3_managed_to_java_duplicates = internal dso_local constant [4 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 415; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 479; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 114; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000011, ; uint32_t type_token_id
		i32 409; uint32_t java_map_index
	} ; 3
], align 4

@module4_managed_to_java = internal dso_local constant [25 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000005, ; uint32_t type_token_id
		i32 398; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 485; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 284; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 503; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000019, ; uint32_t type_token_id
		i32 667; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 99; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200002e, ; uint32_t type_token_id
		i32 74; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200002f, ; uint32_t type_token_id
		i32 0; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000030, ; uint32_t type_token_id
		i32 194; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000031, ; uint32_t type_token_id
		i32 153; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000032, ; uint32_t type_token_id
		i32 77; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000033, ; uint32_t type_token_id
		i32 283; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000035, ; uint32_t type_token_id
		i32 467; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000036, ; uint32_t type_token_id
		i32 599; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000037, ; uint32_t type_token_id
		i32 228; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000038, ; uint32_t type_token_id
		i32 614; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000039, ; uint32_t type_token_id
		i32 58; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 148; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x0200003b, ; uint32_t type_token_id
		i32 605; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 96; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x0200003d, ; uint32_t type_token_id
		i32 259; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x0200003e, ; uint32_t type_token_id
		i32 323; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x0200003f, ; uint32_t type_token_id
		i32 554; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x02000040, ; uint32_t type_token_id
		i32 474; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x02000096, ; uint32_t type_token_id
		i32 547; uint32_t java_map_index
	} ; 24
], align 4

@module5_managed_to_java = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 244; uint32_t java_map_index
	} ; 0
], align 4

@module5_managed_to_java_duplicates = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 244; uint32_t java_map_index
	} ; 0
], align 4

@module6_managed_to_java = internal dso_local constant [2 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000003, ; uint32_t type_token_id
		i32 609; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000004, ; uint32_t type_token_id
		i32 161; uint32_t java_map_index
	} ; 1
], align 4

@module7_managed_to_java = internal dso_local constant [8 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 262; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 34; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 286; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 44; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 224; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000010, ; uint32_t type_token_id
		i32 517; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000011, ; uint32_t type_token_id
		i32 301; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 28; uint32_t java_map_index
	} ; 7
], align 4

@module7_managed_to_java_duplicates = internal dso_local constant [5 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 34; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000013, ; uint32_t type_token_id
		i32 262; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000014, ; uint32_t type_token_id
		i32 224; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 301; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000016, ; uint32_t type_token_id
		i32 286; uint32_t java_map_index
	} ; 4
], align 4

@module8_managed_to_java = internal dso_local constant [394 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x020000a3, ; uint32_t type_token_id
		i32 356; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 358; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x020000a5, ; uint32_t type_token_id
		i32 149; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x020000ab, ; uint32_t type_token_id
		i32 688; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x020000ad, ; uint32_t type_token_id
		i32 122; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x020000af, ; uint32_t type_token_id
		i32 329; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x020000b0, ; uint32_t type_token_id
		i32 98; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x020000b2, ; uint32_t type_token_id
		i32 220; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x020000b4, ; uint32_t type_token_id
		i32 652; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x020000b6, ; uint32_t type_token_id
		i32 369; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x020000b8, ; uint32_t type_token_id
		i32 442; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x020000ba, ; uint32_t type_token_id
		i32 607; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x020000bc, ; uint32_t type_token_id
		i32 508; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x020000be, ; uint32_t type_token_id
		i32 371; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x020000c0, ; uint32_t type_token_id
		i32 2; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x020000c1, ; uint32_t type_token_id
		i32 7; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x020000c2, ; uint32_t type_token_id
		i32 71; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x020000c4, ; uint32_t type_token_id
		i32 453; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x020000c6, ; uint32_t type_token_id
		i32 57; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x020000c7, ; uint32_t type_token_id
		i32 536; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x020000c9, ; uint32_t type_token_id
		i32 110; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x020000ca, ; uint32_t type_token_id
		i32 490; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x020000cc, ; uint32_t type_token_id
		i32 622; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x020000ce, ; uint32_t type_token_id
		i32 295; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x020000cf, ; uint32_t type_token_id
		i32 454; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x020000d0, ; uint32_t type_token_id
		i32 660; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x020000d1, ; uint32_t type_token_id
		i32 93; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x020000d2, ; uint32_t type_token_id
		i32 184; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x020000d4, ; uint32_t type_token_id
		i32 491; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x020000d6, ; uint32_t type_token_id
		i32 124; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x020000d7, ; uint32_t type_token_id
		i32 694; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x020000da, ; uint32_t type_token_id
		i32 549; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x020000db, ; uint32_t type_token_id
		i32 634; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x020000de, ; uint32_t type_token_id
		i32 333; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x020000e5, ; uint32_t type_token_id
		i32 245; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x020000e7, ; uint32_t type_token_id
		i32 273; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x020000e9, ; uint32_t type_token_id
		i32 118; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x020000ea, ; uint32_t type_token_id
		i32 30; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x020000eb, ; uint32_t type_token_id
		i32 268; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x020000ec, ; uint32_t type_token_id
		i32 24; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x020000ee, ; uint32_t type_token_id
		i32 43; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x020000f0, ; uint32_t type_token_id
		i32 630; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x020000f1, ; uint32_t type_token_id
		i32 658; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x020000f2, ; uint32_t type_token_id
		i32 698; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x020000f3, ; uint32_t type_token_id
		i32 116; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x020000f5, ; uint32_t type_token_id
		i32 208; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x020000f6, ; uint32_t type_token_id
		i32 312; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x020000f7, ; uint32_t type_token_id
		i32 553; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x020000f9, ; uint32_t type_token_id
		i32 596; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x020000fb, ; uint32_t type_token_id
		i32 81; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x020000fd, ; uint32_t type_token_id
		i32 155; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x020000fe, ; uint32_t type_token_id
		i32 624; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x020000ff, ; uint32_t type_token_id
		i32 625; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x02000100, ; uint32_t type_token_id
		i32 349; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x02000103, ; uint32_t type_token_id
		i32 669; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x02000105, ; uint32_t type_token_id
		i32 662; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x02000108, ; uint32_t type_token_id
		i32 418; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x0200010b, ; uint32_t type_token_id
		i32 33; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x0200010d, ; uint32_t type_token_id
		i32 631; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x0200010f, ; uint32_t type_token_id
		i32 413; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x02000112, ; uint32_t type_token_id
		i32 378; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x02000115, ; uint32_t type_token_id
		i32 451; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x02000117, ; uint32_t type_token_id
		i32 330; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x02000118, ; uint32_t type_token_id
		i32 276; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x0200011a, ; uint32_t type_token_id
		i32 513; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x0200011c, ; uint32_t type_token_id
		i32 201; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x0200011e, ; uint32_t type_token_id
		i32 42; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x02000121, ; uint32_t type_token_id
		i32 127; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x02000122, ; uint32_t type_token_id
		i32 289; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x02000123, ; uint32_t type_token_id
		i32 493; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x02000124, ; uint32_t type_token_id
		i32 8; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x02000126, ; uint32_t type_token_id
		i32 350; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x02000128, ; uint32_t type_token_id
		i32 700; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x02000129, ; uint32_t type_token_id
		i32 55; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x0200012b, ; uint32_t type_token_id
		i32 318; uint32_t java_map_index
	}, ; 74
	%struct.TypeMapModuleEntry {
		i32 u0x0200012c, ; uint32_t type_token_id
		i32 455; uint32_t java_map_index
	}, ; 75
	%struct.TypeMapModuleEntry {
		i32 u0x0200012d, ; uint32_t type_token_id
		i32 143; uint32_t java_map_index
	}, ; 76
	%struct.TypeMapModuleEntry {
		i32 u0x0200012f, ; uint32_t type_token_id
		i32 393; uint32_t java_map_index
	}, ; 77
	%struct.TypeMapModuleEntry {
		i32 u0x02000130, ; uint32_t type_token_id
		i32 647; uint32_t java_map_index
	}, ; 78
	%struct.TypeMapModuleEntry {
		i32 u0x02000131, ; uint32_t type_token_id
		i32 543; uint32_t java_map_index
	}, ; 79
	%struct.TypeMapModuleEntry {
		i32 u0x02000132, ; uint32_t type_token_id
		i32 541; uint32_t java_map_index
	}, ; 80
	%struct.TypeMapModuleEntry {
		i32 u0x02000133, ; uint32_t type_token_id
		i32 328; uint32_t java_map_index
	}, ; 81
	%struct.TypeMapModuleEntry {
		i32 u0x02000134, ; uint32_t type_token_id
		i32 39; uint32_t java_map_index
	}, ; 82
	%struct.TypeMapModuleEntry {
		i32 u0x02000135, ; uint32_t type_token_id
		i32 191; uint32_t java_map_index
	}, ; 83
	%struct.TypeMapModuleEntry {
		i32 u0x02000137, ; uint32_t type_token_id
		i32 204; uint32_t java_map_index
	}, ; 84
	%struct.TypeMapModuleEntry {
		i32 u0x02000138, ; uint32_t type_token_id
		i32 401; uint32_t java_map_index
	}, ; 85
	%struct.TypeMapModuleEntry {
		i32 u0x02000139, ; uint32_t type_token_id
		i32 1; uint32_t java_map_index
	}, ; 86
	%struct.TypeMapModuleEntry {
		i32 u0x0200013a, ; uint32_t type_token_id
		i32 84; uint32_t java_map_index
	}, ; 87
	%struct.TypeMapModuleEntry {
		i32 u0x0200013b, ; uint32_t type_token_id
		i32 64; uint32_t java_map_index
	}, ; 88
	%struct.TypeMapModuleEntry {
		i32 u0x0200013d, ; uint32_t type_token_id
		i32 307; uint32_t java_map_index
	}, ; 89
	%struct.TypeMapModuleEntry {
		i32 u0x0200013e, ; uint32_t type_token_id
		i32 29; uint32_t java_map_index
	}, ; 90
	%struct.TypeMapModuleEntry {
		i32 u0x0200013f, ; uint32_t type_token_id
		i32 592; uint32_t java_map_index
	}, ; 91
	%struct.TypeMapModuleEntry {
		i32 u0x02000140, ; uint32_t type_token_id
		i32 235; uint32_t java_map_index
	}, ; 92
	%struct.TypeMapModuleEntry {
		i32 u0x02000142, ; uint32_t type_token_id
		i32 241; uint32_t java_map_index
	}, ; 93
	%struct.TypeMapModuleEntry {
		i32 u0x02000143, ; uint32_t type_token_id
		i32 23; uint32_t java_map_index
	}, ; 94
	%struct.TypeMapModuleEntry {
		i32 u0x02000144, ; uint32_t type_token_id
		i32 693; uint32_t java_map_index
	}, ; 95
	%struct.TypeMapModuleEntry {
		i32 u0x02000146, ; uint32_t type_token_id
		i32 207; uint32_t java_map_index
	}, ; 96
	%struct.TypeMapModuleEntry {
		i32 u0x02000147, ; uint32_t type_token_id
		i32 222; uint32_t java_map_index
	}, ; 97
	%struct.TypeMapModuleEntry {
		i32 u0x0200014a, ; uint32_t type_token_id
		i32 86; uint32_t java_map_index
	}, ; 98
	%struct.TypeMapModuleEntry {
		i32 u0x0200014c, ; uint32_t type_token_id
		i32 407; uint32_t java_map_index
	}, ; 99
	%struct.TypeMapModuleEntry {
		i32 u0x0200014e, ; uint32_t type_token_id
		i32 512; uint32_t java_map_index
	}, ; 100
	%struct.TypeMapModuleEntry {
		i32 u0x0200014f, ; uint32_t type_token_id
		i32 332; uint32_t java_map_index
	}, ; 101
	%struct.TypeMapModuleEntry {
		i32 u0x02000151, ; uint32_t type_token_id
		i32 47; uint32_t java_map_index
	}, ; 102
	%struct.TypeMapModuleEntry {
		i32 u0x02000153, ; uint32_t type_token_id
		i32 87; uint32_t java_map_index
	}, ; 103
	%struct.TypeMapModuleEntry {
		i32 u0x02000154, ; uint32_t type_token_id
		i32 250; uint32_t java_map_index
	}, ; 104
	%struct.TypeMapModuleEntry {
		i32 u0x02000155, ; uint32_t type_token_id
		i32 372; uint32_t java_map_index
	}, ; 105
	%struct.TypeMapModuleEntry {
		i32 u0x02000156, ; uint32_t type_token_id
		i32 242; uint32_t java_map_index
	}, ; 106
	%struct.TypeMapModuleEntry {
		i32 u0x02000157, ; uint32_t type_token_id
		i32 421; uint32_t java_map_index
	}, ; 107
	%struct.TypeMapModuleEntry {
		i32 u0x02000159, ; uint32_t type_token_id
		i32 582; uint32_t java_map_index
	}, ; 108
	%struct.TypeMapModuleEntry {
		i32 u0x0200015b, ; uint32_t type_token_id
		i32 218; uint32_t java_map_index
	}, ; 109
	%struct.TypeMapModuleEntry {
		i32 u0x0200015d, ; uint32_t type_token_id
		i32 59; uint32_t java_map_index
	}, ; 110
	%struct.TypeMapModuleEntry {
		i32 u0x0200015f, ; uint32_t type_token_id
		i32 351; uint32_t java_map_index
	}, ; 111
	%struct.TypeMapModuleEntry {
		i32 u0x02000161, ; uint32_t type_token_id
		i32 346; uint32_t java_map_index
	}, ; 112
	%struct.TypeMapModuleEntry {
		i32 u0x02000162, ; uint32_t type_token_id
		i32 525; uint32_t java_map_index
	}, ; 113
	%struct.TypeMapModuleEntry {
		i32 u0x02000164, ; uint32_t type_token_id
		i32 78; uint32_t java_map_index
	}, ; 114
	%struct.TypeMapModuleEntry {
		i32 u0x02000166, ; uint32_t type_token_id
		i32 202; uint32_t java_map_index
	}, ; 115
	%struct.TypeMapModuleEntry {
		i32 u0x02000167, ; uint32_t type_token_id
		i32 163; uint32_t java_map_index
	}, ; 116
	%struct.TypeMapModuleEntry {
		i32 u0x02000168, ; uint32_t type_token_id
		i32 19; uint32_t java_map_index
	}, ; 117
	%struct.TypeMapModuleEntry {
		i32 u0x02000169, ; uint32_t type_token_id
		i32 597; uint32_t java_map_index
	}, ; 118
	%struct.TypeMapModuleEntry {
		i32 u0x0200016a, ; uint32_t type_token_id
		i32 571; uint32_t java_map_index
	}, ; 119
	%struct.TypeMapModuleEntry {
		i32 u0x0200016b, ; uint32_t type_token_id
		i32 591; uint32_t java_map_index
	}, ; 120
	%struct.TypeMapModuleEntry {
		i32 u0x0200016c, ; uint32_t type_token_id
		i32 515; uint32_t java_map_index
	}, ; 121
	%struct.TypeMapModuleEntry {
		i32 u0x0200016e, ; uint32_t type_token_id
		i32 530; uint32_t java_map_index
	}, ; 122
	%struct.TypeMapModuleEntry {
		i32 u0x02000170, ; uint32_t type_token_id
		i32 392; uint32_t java_map_index
	}, ; 123
	%struct.TypeMapModuleEntry {
		i32 u0x02000174, ; uint32_t type_token_id
		i32 670; uint32_t java_map_index
	}, ; 124
	%struct.TypeMapModuleEntry {
		i32 u0x02000175, ; uint32_t type_token_id
		i32 433; uint32_t java_map_index
	}, ; 125
	%struct.TypeMapModuleEntry {
		i32 u0x02000177, ; uint32_t type_token_id
		i32 482; uint32_t java_map_index
	}, ; 126
	%struct.TypeMapModuleEntry {
		i32 u0x02000178, ; uint32_t type_token_id
		i32 505; uint32_t java_map_index
	}, ; 127
	%struct.TypeMapModuleEntry {
		i32 u0x02000179, ; uint32_t type_token_id
		i32 569; uint32_t java_map_index
	}, ; 128
	%struct.TypeMapModuleEntry {
		i32 u0x0200017a, ; uint32_t type_token_id
		i32 440; uint32_t java_map_index
	}, ; 129
	%struct.TypeMapModuleEntry {
		i32 u0x0200017c, ; uint32_t type_token_id
		i32 559; uint32_t java_map_index
	}, ; 130
	%struct.TypeMapModuleEntry {
		i32 u0x0200017e, ; uint32_t type_token_id
		i32 225; uint32_t java_map_index
	}, ; 131
	%struct.TypeMapModuleEntry {
		i32 u0x0200017f, ; uint32_t type_token_id
		i32 11; uint32_t java_map_index
	}, ; 132
	%struct.TypeMapModuleEntry {
		i32 u0x02000182, ; uint32_t type_token_id
		i32 656; uint32_t java_map_index
	}, ; 133
	%struct.TypeMapModuleEntry {
		i32 u0x02000183, ; uint32_t type_token_id
		i32 54; uint32_t java_map_index
	}, ; 134
	%struct.TypeMapModuleEntry {
		i32 u0x02000186, ; uint32_t type_token_id
		i32 576; uint32_t java_map_index
	}, ; 135
	%struct.TypeMapModuleEntry {
		i32 u0x02000187, ; uint32_t type_token_id
		i32 182; uint32_t java_map_index
	}, ; 136
	%struct.TypeMapModuleEntry {
		i32 u0x0200018b, ; uint32_t type_token_id
		i32 287; uint32_t java_map_index
	}, ; 137
	%struct.TypeMapModuleEntry {
		i32 u0x0200018c, ; uint32_t type_token_id
		i32 638; uint32_t java_map_index
	}, ; 138
	%struct.TypeMapModuleEntry {
		i32 u0x0200018f, ; uint32_t type_token_id
		i32 486; uint32_t java_map_index
	}, ; 139
	%struct.TypeMapModuleEntry {
		i32 u0x0200019b, ; uint32_t type_token_id
		i32 251; uint32_t java_map_index
	}, ; 140
	%struct.TypeMapModuleEntry {
		i32 u0x0200019c, ; uint32_t type_token_id
		i32 291; uint32_t java_map_index
	}, ; 141
	%struct.TypeMapModuleEntry {
		i32 u0x0200019d, ; uint32_t type_token_id
		i32 342; uint32_t java_map_index
	}, ; 142
	%struct.TypeMapModuleEntry {
		i32 u0x0200019e, ; uint32_t type_token_id
		i32 643; uint32_t java_map_index
	}, ; 143
	%struct.TypeMapModuleEntry {
		i32 u0x020001a0, ; uint32_t type_token_id
		i32 501; uint32_t java_map_index
	}, ; 144
	%struct.TypeMapModuleEntry {
		i32 u0x020001a1, ; uint32_t type_token_id
		i32 377; uint32_t java_map_index
	}, ; 145
	%struct.TypeMapModuleEntry {
		i32 u0x020001a2, ; uint32_t type_token_id
		i32 310; uint32_t java_map_index
	}, ; 146
	%struct.TypeMapModuleEntry {
		i32 u0x020001a6, ; uint32_t type_token_id
		i32 249; uint32_t java_map_index
	}, ; 147
	%struct.TypeMapModuleEntry {
		i32 u0x020001a8, ; uint32_t type_token_id
		i32 248; uint32_t java_map_index
	}, ; 148
	%struct.TypeMapModuleEntry {
		i32 u0x020001a9, ; uint32_t type_token_id
		i32 420; uint32_t java_map_index
	}, ; 149
	%struct.TypeMapModuleEntry {
		i32 u0x020001aa, ; uint32_t type_token_id
		i32 327; uint32_t java_map_index
	}, ; 150
	%struct.TypeMapModuleEntry {
		i32 u0x020001ab, ; uint32_t type_token_id
		i32 593; uint32_t java_map_index
	}, ; 151
	%struct.TypeMapModuleEntry {
		i32 u0x020001ac, ; uint32_t type_token_id
		i32 359; uint32_t java_map_index
	}, ; 152
	%struct.TypeMapModuleEntry {
		i32 u0x020001ad, ; uint32_t type_token_id
		i32 168; uint32_t java_map_index
	}, ; 153
	%struct.TypeMapModuleEntry {
		i32 u0x020001b0, ; uint32_t type_token_id
		i32 236; uint32_t java_map_index
	}, ; 154
	%struct.TypeMapModuleEntry {
		i32 u0x020001b1, ; uint32_t type_token_id
		i32 174; uint32_t java_map_index
	}, ; 155
	%struct.TypeMapModuleEntry {
		i32 u0x020001b3, ; uint32_t type_token_id
		i32 608; uint32_t java_map_index
	}, ; 156
	%struct.TypeMapModuleEntry {
		i32 u0x020001b6, ; uint32_t type_token_id
		i32 135; uint32_t java_map_index
	}, ; 157
	%struct.TypeMapModuleEntry {
		i32 u0x020001b8, ; uint32_t type_token_id
		i32 615; uint32_t java_map_index
	}, ; 158
	%struct.TypeMapModuleEntry {
		i32 u0x020001ba, ; uint32_t type_token_id
		i32 142; uint32_t java_map_index
	}, ; 159
	%struct.TypeMapModuleEntry {
		i32 u0x020001bc, ; uint32_t type_token_id
		i32 179; uint32_t java_map_index
	}, ; 160
	%struct.TypeMapModuleEntry {
		i32 u0x020001be, ; uint32_t type_token_id
		i32 281; uint32_t java_map_index
	}, ; 161
	%struct.TypeMapModuleEntry {
		i32 u0x020001c0, ; uint32_t type_token_id
		i32 568; uint32_t java_map_index
	}, ; 162
	%struct.TypeMapModuleEntry {
		i32 u0x020001c2, ; uint32_t type_token_id
		i32 105; uint32_t java_map_index
	}, ; 163
	%struct.TypeMapModuleEntry {
		i32 u0x020001c4, ; uint32_t type_token_id
		i32 532; uint32_t java_map_index
	}, ; 164
	%struct.TypeMapModuleEntry {
		i32 u0x020001c6, ; uint32_t type_token_id
		i32 261; uint32_t java_map_index
	}, ; 165
	%struct.TypeMapModuleEntry {
		i32 u0x020001c8, ; uint32_t type_token_id
		i32 206; uint32_t java_map_index
	}, ; 166
	%struct.TypeMapModuleEntry {
		i32 u0x020001ca, ; uint32_t type_token_id
		i32 560; uint32_t java_map_index
	}, ; 167
	%struct.TypeMapModuleEntry {
		i32 u0x020001cc, ; uint32_t type_token_id
		i32 383; uint32_t java_map_index
	}, ; 168
	%struct.TypeMapModuleEntry {
		i32 u0x020001ce, ; uint32_t type_token_id
		i32 171; uint32_t java_map_index
	}, ; 169
	%struct.TypeMapModuleEntry {
		i32 u0x020001d0, ; uint32_t type_token_id
		i32 534; uint32_t java_map_index
	}, ; 170
	%struct.TypeMapModuleEntry {
		i32 u0x020001d2, ; uint32_t type_token_id
		i32 76; uint32_t java_map_index
	}, ; 171
	%struct.TypeMapModuleEntry {
		i32 u0x020001d4, ; uint32_t type_token_id
		i32 51; uint32_t java_map_index
	}, ; 172
	%struct.TypeMapModuleEntry {
		i32 u0x020001d5, ; uint32_t type_token_id
		i32 65; uint32_t java_map_index
	}, ; 173
	%struct.TypeMapModuleEntry {
		i32 u0x020001d8, ; uint32_t type_token_id
		i32 237; uint32_t java_map_index
	}, ; 174
	%struct.TypeMapModuleEntry {
		i32 u0x020001e1, ; uint32_t type_token_id
		i32 178; uint32_t java_map_index
	}, ; 175
	%struct.TypeMapModuleEntry {
		i32 u0x020001e7, ; uint32_t type_token_id
		i32 211; uint32_t java_map_index
	}, ; 176
	%struct.TypeMapModuleEntry {
		i32 u0x020001e8, ; uint32_t type_token_id
		i32 368; uint32_t java_map_index
	}, ; 177
	%struct.TypeMapModuleEntry {
		i32 u0x020001ea, ; uint32_t type_token_id
		i32 441; uint32_t java_map_index
	}, ; 178
	%struct.TypeMapModuleEntry {
		i32 u0x020001ee, ; uint32_t type_token_id
		i32 337; uint32_t java_map_index
	}, ; 179
	%struct.TypeMapModuleEntry {
		i32 u0x020001ef, ; uint32_t type_token_id
		i32 31; uint32_t java_map_index
	}, ; 180
	%struct.TypeMapModuleEntry {
		i32 u0x020001f1, ; uint32_t type_token_id
		i32 175; uint32_t java_map_index
	}, ; 181
	%struct.TypeMapModuleEntry {
		i32 u0x020001f2, ; uint32_t type_token_id
		i32 355; uint32_t java_map_index
	}, ; 182
	%struct.TypeMapModuleEntry {
		i32 u0x020001f3, ; uint32_t type_token_id
		i32 6; uint32_t java_map_index
	}, ; 183
	%struct.TypeMapModuleEntry {
		i32 u0x020001f5, ; uint32_t type_token_id
		i32 563; uint32_t java_map_index
	}, ; 184
	%struct.TypeMapModuleEntry {
		i32 u0x020001f8, ; uint32_t type_token_id
		i32 489; uint32_t java_map_index
	}, ; 185
	%struct.TypeMapModuleEntry {
		i32 u0x020001f9, ; uint32_t type_token_id
		i32 192; uint32_t java_map_index
	}, ; 186
	%struct.TypeMapModuleEntry {
		i32 u0x020001fb, ; uint32_t type_token_id
		i32 695; uint32_t java_map_index
	}, ; 187
	%struct.TypeMapModuleEntry {
		i32 u0x020001fc, ; uint32_t type_token_id
		i32 67; uint32_t java_map_index
	}, ; 188
	%struct.TypeMapModuleEntry {
		i32 u0x020001fe, ; uint32_t type_token_id
		i32 189; uint32_t java_map_index
	}, ; 189
	%struct.TypeMapModuleEntry {
		i32 u0x02000200, ; uint32_t type_token_id
		i32 611; uint32_t java_map_index
	}, ; 190
	%struct.TypeMapModuleEntry {
		i32 u0x02000201, ; uint32_t type_token_id
		i32 477; uint32_t java_map_index
	}, ; 191
	%struct.TypeMapModuleEntry {
		i32 u0x02000203, ; uint32_t type_token_id
		i32 642; uint32_t java_map_index
	}, ; 192
	%struct.TypeMapModuleEntry {
		i32 u0x02000204, ; uint32_t type_token_id
		i32 672; uint32_t java_map_index
	}, ; 193
	%struct.TypeMapModuleEntry {
		i32 u0x02000205, ; uint32_t type_token_id
		i32 232; uint32_t java_map_index
	}, ; 194
	%struct.TypeMapModuleEntry {
		i32 u0x02000208, ; uint32_t type_token_id
		i32 469; uint32_t java_map_index
	}, ; 195
	%struct.TypeMapModuleEntry {
		i32 u0x0200021f, ; uint32_t type_token_id
		i32 404; uint32_t java_map_index
	}, ; 196
	%struct.TypeMapModuleEntry {
		i32 u0x02000222, ; uint32_t type_token_id
		i32 666; uint32_t java_map_index
	}, ; 197
	%struct.TypeMapModuleEntry {
		i32 u0x02000224, ; uint32_t type_token_id
		i32 556; uint32_t java_map_index
	}, ; 198
	%struct.TypeMapModuleEntry {
		i32 u0x02000226, ; uint32_t type_token_id
		i32 37; uint32_t java_map_index
	}, ; 199
	%struct.TypeMapModuleEntry {
		i32 u0x0200022f, ; uint32_t type_token_id
		i32 326; uint32_t java_map_index
	}, ; 200
	%struct.TypeMapModuleEntry {
		i32 u0x02000231, ; uint32_t type_token_id
		i32 32; uint32_t java_map_index
	}, ; 201
	%struct.TypeMapModuleEntry {
		i32 u0x02000232, ; uint32_t type_token_id
		i32 172; uint32_t java_map_index
	}, ; 202
	%struct.TypeMapModuleEntry {
		i32 u0x02000233, ; uint32_t type_token_id
		i32 689; uint32_t java_map_index
	}, ; 203
	%struct.TypeMapModuleEntry {
		i32 u0x0200023f, ; uint32_t type_token_id
		i32 382; uint32_t java_map_index
	}, ; 204
	%struct.TypeMapModuleEntry {
		i32 u0x02000249, ; uint32_t type_token_id
		i32 424; uint32_t java_map_index
	}, ; 205
	%struct.TypeMapModuleEntry {
		i32 u0x0200024a, ; uint32_t type_token_id
		i32 394; uint32_t java_map_index
	}, ; 206
	%struct.TypeMapModuleEntry {
		i32 u0x0200024c, ; uint32_t type_token_id
		i32 164; uint32_t java_map_index
	}, ; 207
	%struct.TypeMapModuleEntry {
		i32 u0x0200024d, ; uint32_t type_token_id
		i32 89; uint32_t java_map_index
	}, ; 208
	%struct.TypeMapModuleEntry {
		i32 u0x0200024e, ; uint32_t type_token_id
		i32 139; uint32_t java_map_index
	}, ; 209
	%struct.TypeMapModuleEntry {
		i32 u0x0200024f, ; uint32_t type_token_id
		i32 550; uint32_t java_map_index
	}, ; 210
	%struct.TypeMapModuleEntry {
		i32 u0x02000251, ; uint32_t type_token_id
		i32 214; uint32_t java_map_index
	}, ; 211
	%struct.TypeMapModuleEntry {
		i32 u0x02000253, ; uint32_t type_token_id
		i32 426; uint32_t java_map_index
	}, ; 212
	%struct.TypeMapModuleEntry {
		i32 u0x02000254, ; uint32_t type_token_id
		i32 529; uint32_t java_map_index
	}, ; 213
	%struct.TypeMapModuleEntry {
		i32 u0x02000255, ; uint32_t type_token_id
		i32 400; uint32_t java_map_index
	}, ; 214
	%struct.TypeMapModuleEntry {
		i32 u0x02000256, ; uint32_t type_token_id
		i32 292; uint32_t java_map_index
	}, ; 215
	%struct.TypeMapModuleEntry {
		i32 u0x02000259, ; uint32_t type_token_id
		i32 461; uint32_t java_map_index
	}, ; 216
	%struct.TypeMapModuleEntry {
		i32 u0x0200025a, ; uint32_t type_token_id
		i32 123; uint32_t java_map_index
	}, ; 217
	%struct.TypeMapModuleEntry {
		i32 u0x0200025b, ; uint32_t type_token_id
		i32 233; uint32_t java_map_index
	}, ; 218
	%struct.TypeMapModuleEntry {
		i32 u0x0200025c, ; uint32_t type_token_id
		i32 685; uint32_t java_map_index
	}, ; 219
	%struct.TypeMapModuleEntry {
		i32 u0x0200025e, ; uint32_t type_token_id
		i32 521; uint32_t java_map_index
	}, ; 220
	%struct.TypeMapModuleEntry {
		i32 u0x0200025f, ; uint32_t type_token_id
		i32 487; uint32_t java_map_index
	}, ; 221
	%struct.TypeMapModuleEntry {
		i32 u0x02000260, ; uint32_t type_token_id
		i32 56; uint32_t java_map_index
	}, ; 222
	%struct.TypeMapModuleEntry {
		i32 u0x02000261, ; uint32_t type_token_id
		i32 389; uint32_t java_map_index
	}, ; 223
	%struct.TypeMapModuleEntry {
		i32 u0x02000262, ; uint32_t type_token_id
		i32 610; uint32_t java_map_index
	}, ; 224
	%struct.TypeMapModuleEntry {
		i32 u0x02000263, ; uint32_t type_token_id
		i32 449; uint32_t java_map_index
	}, ; 225
	%struct.TypeMapModuleEntry {
		i32 u0x02000264, ; uint32_t type_token_id
		i32 439; uint32_t java_map_index
	}, ; 226
	%struct.TypeMapModuleEntry {
		i32 u0x02000266, ; uint32_t type_token_id
		i32 45; uint32_t java_map_index
	}, ; 227
	%struct.TypeMapModuleEntry {
		i32 u0x02000267, ; uint32_t type_token_id
		i32 231; uint32_t java_map_index
	}, ; 228
	%struct.TypeMapModuleEntry {
		i32 u0x02000268, ; uint32_t type_token_id
		i32 423; uint32_t java_map_index
	}, ; 229
	%struct.TypeMapModuleEntry {
		i32 u0x02000269, ; uint32_t type_token_id
		i32 299; uint32_t java_map_index
	}, ; 230
	%struct.TypeMapModuleEntry {
		i32 u0x0200026a, ; uint32_t type_token_id
		i32 252; uint32_t java_map_index
	}, ; 231
	%struct.TypeMapModuleEntry {
		i32 u0x0200026b, ; uint32_t type_token_id
		i32 484; uint32_t java_map_index
	}, ; 232
	%struct.TypeMapModuleEntry {
		i32 u0x0200026c, ; uint32_t type_token_id
		i32 395; uint32_t java_map_index
	}, ; 233
	%struct.TypeMapModuleEntry {
		i32 u0x0200026d, ; uint32_t type_token_id
		i32 542; uint32_t java_map_index
	}, ; 234
	%struct.TypeMapModuleEntry {
		i32 u0x0200026f, ; uint32_t type_token_id
		i32 577; uint32_t java_map_index
	}, ; 235
	%struct.TypeMapModuleEntry {
		i32 u0x02000271, ; uint32_t type_token_id
		i32 311; uint32_t java_map_index
	}, ; 236
	%struct.TypeMapModuleEntry {
		i32 u0x02000272, ; uint32_t type_token_id
		i32 50; uint32_t java_map_index
	}, ; 237
	%struct.TypeMapModuleEntry {
		i32 u0x02000273, ; uint32_t type_token_id
		i32 436; uint32_t java_map_index
	}, ; 238
	%struct.TypeMapModuleEntry {
		i32 u0x02000274, ; uint32_t type_token_id
		i32 540; uint32_t java_map_index
	}, ; 239
	%struct.TypeMapModuleEntry {
		i32 u0x02000275, ; uint32_t type_token_id
		i32 247; uint32_t java_map_index
	}, ; 240
	%struct.TypeMapModuleEntry {
		i32 u0x02000277, ; uint32_t type_token_id
		i32 298; uint32_t java_map_index
	}, ; 241
	%struct.TypeMapModuleEntry {
		i32 u0x02000279, ; uint32_t type_token_id
		i32 53; uint32_t java_map_index
	}, ; 242
	%struct.TypeMapModuleEntry {
		i32 u0x0200027a, ; uint32_t type_token_id
		i32 40; uint32_t java_map_index
	}, ; 243
	%struct.TypeMapModuleEntry {
		i32 u0x0200027b, ; uint32_t type_token_id
		i32 594; uint32_t java_map_index
	}, ; 244
	%struct.TypeMapModuleEntry {
		i32 u0x0200027d, ; uint32_t type_token_id
		i32 95; uint32_t java_map_index
	}, ; 245
	%struct.TypeMapModuleEntry {
		i32 u0x0200027f, ; uint32_t type_token_id
		i32 314; uint32_t java_map_index
	}, ; 246
	%struct.TypeMapModuleEntry {
		i32 u0x02000280, ; uint32_t type_token_id
		i32 137; uint32_t java_map_index
	}, ; 247
	%struct.TypeMapModuleEntry {
		i32 u0x02000282, ; uint32_t type_token_id
		i32 267; uint32_t java_map_index
	}, ; 248
	%struct.TypeMapModuleEntry {
		i32 u0x02000284, ; uint32_t type_token_id
		i32 546; uint32_t java_map_index
	}, ; 249
	%struct.TypeMapModuleEntry {
		i32 u0x02000285, ; uint32_t type_token_id
		i32 402; uint32_t java_map_index
	}, ; 250
	%struct.TypeMapModuleEntry {
		i32 u0x02000286, ; uint32_t type_token_id
		i32 48; uint32_t java_map_index
	}, ; 251
	%struct.TypeMapModuleEntry {
		i32 u0x02000287, ; uint32_t type_token_id
		i32 602; uint32_t java_map_index
	}, ; 252
	%struct.TypeMapModuleEntry {
		i32 u0x0200028a, ; uint32_t type_token_id
		i32 254; uint32_t java_map_index
	}, ; 253
	%struct.TypeMapModuleEntry {
		i32 u0x0200028c, ; uint32_t type_token_id
		i32 103; uint32_t java_map_index
	}, ; 254
	%struct.TypeMapModuleEntry {
		i32 u0x0200028d, ; uint32_t type_token_id
		i32 151; uint32_t java_map_index
	}, ; 255
	%struct.TypeMapModuleEntry {
		i32 u0x0200028f, ; uint32_t type_token_id
		i32 650; uint32_t java_map_index
	}, ; 256
	%struct.TypeMapModuleEntry {
		i32 u0x02000291, ; uint32_t type_token_id
		i32 446; uint32_t java_map_index
	}, ; 257
	%struct.TypeMapModuleEntry {
		i32 u0x02000295, ; uint32_t type_token_id
		i32 637; uint32_t java_map_index
	}, ; 258
	%struct.TypeMapModuleEntry {
		i32 u0x02000296, ; uint32_t type_token_id
		i32 640; uint32_t java_map_index
	}, ; 259
	%struct.TypeMapModuleEntry {
		i32 u0x02000297, ; uint32_t type_token_id
		i32 85; uint32_t java_map_index
	}, ; 260
	%struct.TypeMapModuleEntry {
		i32 u0x02000298, ; uint32_t type_token_id
		i32 494; uint32_t java_map_index
	}, ; 261
	%struct.TypeMapModuleEntry {
		i32 u0x0200029a, ; uint32_t type_token_id
		i32 136; uint32_t java_map_index
	}, ; 262
	%struct.TypeMapModuleEntry {
		i32 u0x0200029b, ; uint32_t type_token_id
		i32 403; uint32_t java_map_index
	}, ; 263
	%struct.TypeMapModuleEntry {
		i32 u0x0200029c, ; uint32_t type_token_id
		i32 374; uint32_t java_map_index
	}, ; 264
	%struct.TypeMapModuleEntry {
		i32 u0x020002a0, ; uint32_t type_token_id
		i32 636; uint32_t java_map_index
	}, ; 265
	%struct.TypeMapModuleEntry {
		i32 u0x020002a2, ; uint32_t type_token_id
		i32 69; uint32_t java_map_index
	}, ; 266
	%struct.TypeMapModuleEntry {
		i32 u0x020002a8, ; uint32_t type_token_id
		i32 246; uint32_t java_map_index
	}, ; 267
	%struct.TypeMapModuleEntry {
		i32 u0x020002a9, ; uint32_t type_token_id
		i32 79; uint32_t java_map_index
	}, ; 268
	%struct.TypeMapModuleEntry {
		i32 u0x020002aa, ; uint32_t type_token_id
		i32 129; uint32_t java_map_index
	}, ; 269
	%struct.TypeMapModuleEntry {
		i32 u0x020002ab, ; uint32_t type_token_id
		i32 562; uint32_t java_map_index
	}, ; 270
	%struct.TypeMapModuleEntry {
		i32 u0x020002ac, ; uint32_t type_token_id
		i32 223; uint32_t java_map_index
	}, ; 271
	%struct.TypeMapModuleEntry {
		i32 u0x020002ad, ; uint32_t type_token_id
		i32 196; uint32_t java_map_index
	}, ; 272
	%struct.TypeMapModuleEntry {
		i32 u0x020002ae, ; uint32_t type_token_id
		i32 558; uint32_t java_map_index
	}, ; 273
	%struct.TypeMapModuleEntry {
		i32 u0x020002b2, ; uint32_t type_token_id
		i32 234; uint32_t java_map_index
	}, ; 274
	%struct.TypeMapModuleEntry {
		i32 u0x020002b4, ; uint32_t type_token_id
		i32 580; uint32_t java_map_index
	}, ; 275
	%struct.TypeMapModuleEntry {
		i32 u0x020002b6, ; uint32_t type_token_id
		i32 173; uint32_t java_map_index
	}, ; 276
	%struct.TypeMapModuleEntry {
		i32 u0x020002b7, ; uint32_t type_token_id
		i32 671; uint32_t java_map_index
	}, ; 277
	%struct.TypeMapModuleEntry {
		i32 u0x020002b8, ; uint32_t type_token_id
		i32 619; uint32_t java_map_index
	}, ; 278
	%struct.TypeMapModuleEntry {
		i32 u0x020002b9, ; uint32_t type_token_id
		i32 498; uint32_t java_map_index
	}, ; 279
	%struct.TypeMapModuleEntry {
		i32 u0x020002bd, ; uint32_t type_token_id
		i32 198; uint32_t java_map_index
	}, ; 280
	%struct.TypeMapModuleEntry {
		i32 u0x020002bf, ; uint32_t type_token_id
		i32 464; uint32_t java_map_index
	}, ; 281
	%struct.TypeMapModuleEntry {
		i32 u0x020002c1, ; uint32_t type_token_id
		i32 15; uint32_t java_map_index
	}, ; 282
	%struct.TypeMapModuleEntry {
		i32 u0x020002c2, ; uint32_t type_token_id
		i32 183; uint32_t java_map_index
	}, ; 283
	%struct.TypeMapModuleEntry {
		i32 u0x020002c3, ; uint32_t type_token_id
		i32 428; uint32_t java_map_index
	}, ; 284
	%struct.TypeMapModuleEntry {
		i32 u0x020002c4, ; uint32_t type_token_id
		i32 46; uint32_t java_map_index
	}, ; 285
	%struct.TypeMapModuleEntry {
		i32 u0x020002c5, ; uint32_t type_token_id
		i32 405; uint32_t java_map_index
	}, ; 286
	%struct.TypeMapModuleEntry {
		i32 u0x020002c6, ; uint32_t type_token_id
		i32 448; uint32_t java_map_index
	}, ; 287
	%struct.TypeMapModuleEntry {
		i32 u0x020002c8, ; uint32_t type_token_id
		i32 422; uint32_t java_map_index
	}, ; 288
	%struct.TypeMapModuleEntry {
		i32 u0x020002c9, ; uint32_t type_token_id
		i32 285; uint32_t java_map_index
	}, ; 289
	%struct.TypeMapModuleEntry {
		i32 u0x020002ca, ; uint32_t type_token_id
		i32 668; uint32_t java_map_index
	}, ; 290
	%struct.TypeMapModuleEntry {
		i32 u0x020002cb, ; uint32_t type_token_id
		i32 339; uint32_t java_map_index
	}, ; 291
	%struct.TypeMapModuleEntry {
		i32 u0x020002cc, ; uint32_t type_token_id
		i32 181; uint32_t java_map_index
	}, ; 292
	%struct.TypeMapModuleEntry {
		i32 u0x020002ce, ; uint32_t type_token_id
		i32 575; uint32_t java_map_index
	}, ; 293
	%struct.TypeMapModuleEntry {
		i32 u0x020002cf, ; uint32_t type_token_id
		i32 338; uint32_t java_map_index
	}, ; 294
	%struct.TypeMapModuleEntry {
		i32 u0x020002d1, ; uint32_t type_token_id
		i32 145; uint32_t java_map_index
	}, ; 295
	%struct.TypeMapModuleEntry {
		i32 u0x020002d3, ; uint32_t type_token_id
		i32 701; uint32_t java_map_index
	}, ; 296
	%struct.TypeMapModuleEntry {
		i32 u0x020002d5, ; uint32_t type_token_id
		i32 296; uint32_t java_map_index
	}, ; 297
	%struct.TypeMapModuleEntry {
		i32 u0x020002d6, ; uint32_t type_token_id
		i32 623; uint32_t java_map_index
	}, ; 298
	%struct.TypeMapModuleEntry {
		i32 u0x020002d7, ; uint32_t type_token_id
		i32 632; uint32_t java_map_index
	}, ; 299
	%struct.TypeMapModuleEntry {
		i32 u0x020002d8, ; uint32_t type_token_id
		i32 682; uint32_t java_map_index
	}, ; 300
	%struct.TypeMapModuleEntry {
		i32 u0x020002da, ; uint32_t type_token_id
		i32 52; uint32_t java_map_index
	}, ; 301
	%struct.TypeMapModuleEntry {
		i32 u0x020002dc, ; uint32_t type_token_id
		i32 324; uint32_t java_map_index
	}, ; 302
	%struct.TypeMapModuleEntry {
		i32 u0x020002dd, ; uint32_t type_token_id
		i32 49; uint32_t java_map_index
	}, ; 303
	%struct.TypeMapModuleEntry {
		i32 u0x020002df, ; uint32_t type_token_id
		i32 470; uint32_t java_map_index
	}, ; 304
	%struct.TypeMapModuleEntry {
		i32 u0x020002e0, ; uint32_t type_token_id
		i32 648; uint32_t java_map_index
	}, ; 305
	%struct.TypeMapModuleEntry {
		i32 u0x020002e2, ; uint32_t type_token_id
		i32 452; uint32_t java_map_index
	}, ; 306
	%struct.TypeMapModuleEntry {
		i32 u0x020002e4, ; uint32_t type_token_id
		i32 226; uint32_t java_map_index
	}, ; 307
	%struct.TypeMapModuleEntry {
		i32 u0x020002e6, ; uint32_t type_token_id
		i32 457; uint32_t java_map_index
	}, ; 308
	%struct.TypeMapModuleEntry {
		i32 u0x020002e7, ; uint32_t type_token_id
		i32 70; uint32_t java_map_index
	}, ; 309
	%struct.TypeMapModuleEntry {
		i32 u0x020002e9, ; uint32_t type_token_id
		i32 465; uint32_t java_map_index
	}, ; 310
	%struct.TypeMapModuleEntry {
		i32 u0x020002eb, ; uint32_t type_token_id
		i32 557; uint32_t java_map_index
	}, ; 311
	%struct.TypeMapModuleEntry {
		i32 u0x020002ed, ; uint32_t type_token_id
		i32 621; uint32_t java_map_index
	}, ; 312
	%struct.TypeMapModuleEntry {
		i32 u0x020002ef, ; uint32_t type_token_id
		i32 651; uint32_t java_map_index
	}, ; 313
	%struct.TypeMapModuleEntry {
		i32 u0x020002f1, ; uint32_t type_token_id
		i32 406; uint32_t java_map_index
	}, ; 314
	%struct.TypeMapModuleEntry {
		i32 u0x020002f2, ; uint32_t type_token_id
		i32 408; uint32_t java_map_index
	}, ; 315
	%struct.TypeMapModuleEntry {
		i32 u0x020002f3, ; uint32_t type_token_id
		i32 654; uint32_t java_map_index
	}, ; 316
	%struct.TypeMapModuleEntry {
		i32 u0x020002f4, ; uint32_t type_token_id
		i32 366; uint32_t java_map_index
	}, ; 317
	%struct.TypeMapModuleEntry {
		i32 u0x020002f6, ; uint32_t type_token_id
		i32 83; uint32_t java_map_index
	}, ; 318
	%struct.TypeMapModuleEntry {
		i32 u0x020002f7, ; uint32_t type_token_id
		i32 275; uint32_t java_map_index
	}, ; 319
	%struct.TypeMapModuleEntry {
		i32 u0x020002f8, ; uint32_t type_token_id
		i32 266; uint32_t java_map_index
	}, ; 320
	%struct.TypeMapModuleEntry {
		i32 u0x020002fa, ; uint32_t type_token_id
		i32 445; uint32_t java_map_index
	}, ; 321
	%struct.TypeMapModuleEntry {
		i32 u0x020002fc, ; uint32_t type_token_id
		i32 62; uint32_t java_map_index
	}, ; 322
	%struct.TypeMapModuleEntry {
		i32 u0x020002fd, ; uint32_t type_token_id
		i32 683; uint32_t java_map_index
	}, ; 323
	%struct.TypeMapModuleEntry {
		i32 u0x02000301, ; uint32_t type_token_id
		i32 264; uint32_t java_map_index
	}, ; 324
	%struct.TypeMapModuleEntry {
		i32 u0x02000303, ; uint32_t type_token_id
		i32 653; uint32_t java_map_index
	}, ; 325
	%struct.TypeMapModuleEntry {
		i32 u0x02000305, ; uint32_t type_token_id
		i32 300; uint32_t java_map_index
	}, ; 326
	%struct.TypeMapModuleEntry {
		i32 u0x02000308, ; uint32_t type_token_id
		i32 3; uint32_t java_map_index
	}, ; 327
	%struct.TypeMapModuleEntry {
		i32 u0x0200030a, ; uint32_t type_token_id
		i32 185; uint32_t java_map_index
	}, ; 328
	%struct.TypeMapModuleEntry {
		i32 u0x0200030c, ; uint32_t type_token_id
		i32 388; uint32_t java_map_index
	}, ; 329
	%struct.TypeMapModuleEntry {
		i32 u0x0200030e, ; uint32_t type_token_id
		i32 303; uint32_t java_map_index
	}, ; 330
	%struct.TypeMapModuleEntry {
		i32 u0x02000310, ; uint32_t type_token_id
		i32 548; uint32_t java_map_index
	}, ; 331
	%struct.TypeMapModuleEntry {
		i32 u0x02000312, ; uint32_t type_token_id
		i32 18; uint32_t java_map_index
	}, ; 332
	%struct.TypeMapModuleEntry {
		i32 u0x02000314, ; uint32_t type_token_id
		i32 199; uint32_t java_map_index
	}, ; 333
	%struct.TypeMapModuleEntry {
		i32 u0x02000315, ; uint32_t type_token_id
		i32 661; uint32_t java_map_index
	}, ; 334
	%struct.TypeMapModuleEntry {
		i32 u0x02000316, ; uint32_t type_token_id
		i32 438; uint32_t java_map_index
	}, ; 335
	%struct.TypeMapModuleEntry {
		i32 u0x02000318, ; uint32_t type_token_id
		i32 410; uint32_t java_map_index
	}, ; 336
	%struct.TypeMapModuleEntry {
		i32 u0x0200031a, ; uint32_t type_token_id
		i32 561; uint32_t java_map_index
	}, ; 337
	%struct.TypeMapModuleEntry {
		i32 u0x0200031c, ; uint32_t type_token_id
		i32 186; uint32_t java_map_index
	}, ; 338
	%struct.TypeMapModuleEntry {
		i32 u0x0200031e, ; uint32_t type_token_id
		i32 616; uint32_t java_map_index
	}, ; 339
	%struct.TypeMapModuleEntry {
		i32 u0x02000320, ; uint32_t type_token_id
		i32 373; uint32_t java_map_index
	}, ; 340
	%struct.TypeMapModuleEntry {
		i32 u0x02000322, ; uint32_t type_token_id
		i32 627; uint32_t java_map_index
	}, ; 341
	%struct.TypeMapModuleEntry {
		i32 u0x02000324, ; uint32_t type_token_id
		i32 22; uint32_t java_map_index
	}, ; 342
	%struct.TypeMapModuleEntry {
		i32 u0x02000326, ; uint32_t type_token_id
		i32 417; uint32_t java_map_index
	}, ; 343
	%struct.TypeMapModuleEntry {
		i32 u0x02000328, ; uint32_t type_token_id
		i32 146; uint32_t java_map_index
	}, ; 344
	%struct.TypeMapModuleEntry {
		i32 u0x0200032a, ; uint32_t type_token_id
		i32 387; uint32_t java_map_index
	}, ; 345
	%struct.TypeMapModuleEntry {
		i32 u0x0200032c, ; uint32_t type_token_id
		i32 92; uint32_t java_map_index
	}, ; 346
	%struct.TypeMapModuleEntry {
		i32 u0x0200032e, ; uint32_t type_token_id
		i32 678; uint32_t java_map_index
	}, ; 347
	%struct.TypeMapModuleEntry {
		i32 u0x02000330, ; uint32_t type_token_id
		i32 598; uint32_t java_map_index
	}, ; 348
	%struct.TypeMapModuleEntry {
		i32 u0x02000332, ; uint32_t type_token_id
		i32 626; uint32_t java_map_index
	}, ; 349
	%struct.TypeMapModuleEntry {
		i32 u0x02000334, ; uint32_t type_token_id
		i32 180; uint32_t java_map_index
	}, ; 350
	%struct.TypeMapModuleEntry {
		i32 u0x02000335, ; uint32_t type_token_id
		i32 555; uint32_t java_map_index
	}, ; 351
	%struct.TypeMapModuleEntry {
		i32 u0x02000337, ; uint32_t type_token_id
		i32 280; uint32_t java_map_index
	}, ; 352
	%struct.TypeMapModuleEntry {
		i32 u0x02000338, ; uint32_t type_token_id
		i32 140; uint32_t java_map_index
	}, ; 353
	%struct.TypeMapModuleEntry {
		i32 u0x02000339, ; uint32_t type_token_id
		i32 4; uint32_t java_map_index
	}, ; 354
	%struct.TypeMapModuleEntry {
		i32 u0x0200033a, ; uint32_t type_token_id
		i32 370; uint32_t java_map_index
	}, ; 355
	%struct.TypeMapModuleEntry {
		i32 u0x0200033b, ; uint32_t type_token_id
		i32 215; uint32_t java_map_index
	}, ; 356
	%struct.TypeMapModuleEntry {
		i32 u0x0200033c, ; uint32_t type_token_id
		i32 522; uint32_t java_map_index
	}, ; 357
	%struct.TypeMapModuleEntry {
		i32 u0x0200033d, ; uint32_t type_token_id
		i32 579; uint32_t java_map_index
	}, ; 358
	%struct.TypeMapModuleEntry {
		i32 u0x0200033e, ; uint32_t type_token_id
		i32 476; uint32_t java_map_index
	}, ; 359
	%struct.TypeMapModuleEntry {
		i32 u0x0200033f, ; uint32_t type_token_id
		i32 399; uint32_t java_map_index
	}, ; 360
	%struct.TypeMapModuleEntry {
		i32 u0x02000340, ; uint32_t type_token_id
		i32 354; uint32_t java_map_index
	}, ; 361
	%struct.TypeMapModuleEntry {
		i32 u0x02000341, ; uint32_t type_token_id
		i32 472; uint32_t java_map_index
	}, ; 362
	%struct.TypeMapModuleEntry {
		i32 u0x02000342, ; uint32_t type_token_id
		i32 646; uint32_t java_map_index
	}, ; 363
	%struct.TypeMapModuleEntry {
		i32 u0x02000343, ; uint32_t type_token_id
		i32 520; uint32_t java_map_index
	}, ; 364
	%struct.TypeMapModuleEntry {
		i32 u0x02000344, ; uint32_t type_token_id
		i32 684; uint32_t java_map_index
	}, ; 365
	%struct.TypeMapModuleEntry {
		i32 u0x02000345, ; uint32_t type_token_id
		i32 363; uint32_t java_map_index
	}, ; 366
	%struct.TypeMapModuleEntry {
		i32 u0x02000346, ; uint32_t type_token_id
		i32 255; uint32_t java_map_index
	}, ; 367
	%struct.TypeMapModuleEntry {
		i32 u0x02000347, ; uint32_t type_token_id
		i32 460; uint32_t java_map_index
	}, ; 368
	%struct.TypeMapModuleEntry {
		i32 u0x02000349, ; uint32_t type_token_id
		i32 386; uint32_t java_map_index
	}, ; 369
	%struct.TypeMapModuleEntry {
		i32 u0x0200034a, ; uint32_t type_token_id
		i32 533; uint32_t java_map_index
	}, ; 370
	%struct.TypeMapModuleEntry {
		i32 u0x0200034b, ; uint32_t type_token_id
		i32 427; uint32_t java_map_index
	}, ; 371
	%struct.TypeMapModuleEntry {
		i32 u0x0200034d, ; uint32_t type_token_id
		i32 385; uint32_t java_map_index
	}, ; 372
	%struct.TypeMapModuleEntry {
		i32 u0x0200034e, ; uint32_t type_token_id
		i32 217; uint32_t java_map_index
	}, ; 373
	%struct.TypeMapModuleEntry {
		i32 u0x0200034f, ; uint32_t type_token_id
		i32 539; uint32_t java_map_index
	}, ; 374
	%struct.TypeMapModuleEntry {
		i32 u0x02000351, ; uint32_t type_token_id
		i32 104; uint32_t java_map_index
	}, ; 375
	%struct.TypeMapModuleEntry {
		i32 u0x02000352, ; uint32_t type_token_id
		i32 302; uint32_t java_map_index
	}, ; 376
	%struct.TypeMapModuleEntry {
		i32 u0x02000356, ; uint32_t type_token_id
		i32 274; uint32_t java_map_index
	}, ; 377
	%struct.TypeMapModuleEntry {
		i32 u0x02000358, ; uint32_t type_token_id
		i32 462; uint32_t java_map_index
	}, ; 378
	%struct.TypeMapModuleEntry {
		i32 u0x02000359, ; uint32_t type_token_id
		i32 150; uint32_t java_map_index
	}, ; 379
	%struct.TypeMapModuleEntry {
		i32 u0x0200035a, ; uint32_t type_token_id
		i32 659; uint32_t java_map_index
	}, ; 380
	%struct.TypeMapModuleEntry {
		i32 u0x0200035b, ; uint32_t type_token_id
		i32 691; uint32_t java_map_index
	}, ; 381
	%struct.TypeMapModuleEntry {
		i32 u0x0200035d, ; uint32_t type_token_id
		i32 230; uint32_t java_map_index
	}, ; 382
	%struct.TypeMapModuleEntry {
		i32 u0x0200035e, ; uint32_t type_token_id
		i32 617; uint32_t java_map_index
	}, ; 383
	%struct.TypeMapModuleEntry {
		i32 u0x0200035f, ; uint32_t type_token_id
		i32 425; uint32_t java_map_index
	}, ; 384
	%struct.TypeMapModuleEntry {
		i32 u0x02000360, ; uint32_t type_token_id
		i32 227; uint32_t java_map_index
	}, ; 385
	%struct.TypeMapModuleEntry {
		i32 u0x02000362, ; uint32_t type_token_id
		i32 391; uint32_t java_map_index
	}, ; 386
	%struct.TypeMapModuleEntry {
		i32 u0x02000363, ; uint32_t type_token_id
		i32 132; uint32_t java_map_index
	}, ; 387
	%struct.TypeMapModuleEntry {
		i32 u0x02000364, ; uint32_t type_token_id
		i32 290; uint32_t java_map_index
	}, ; 388
	%struct.TypeMapModuleEntry {
		i32 u0x02000365, ; uint32_t type_token_id
		i32 606; uint32_t java_map_index
	}, ; 389
	%struct.TypeMapModuleEntry {
		i32 u0x02000366, ; uint32_t type_token_id
		i32 10; uint32_t java_map_index
	}, ; 390
	%struct.TypeMapModuleEntry {
		i32 u0x02000367, ; uint32_t type_token_id
		i32 205; uint32_t java_map_index
	}, ; 391
	%struct.TypeMapModuleEntry {
		i32 u0x02000369, ; uint32_t type_token_id
		i32 335; uint32_t java_map_index
	}, ; 392
	%struct.TypeMapModuleEntry {
		i32 u0x02000379, ; uint32_t type_token_id
		i32 309; uint32_t java_map_index
	} ; 393
], align 4

@module8_managed_to_java_duplicates = internal dso_local constant [159 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x020000ac, ; uint32_t type_token_id
		i32 688; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x020000ae, ; uint32_t type_token_id
		i32 122; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x020000b1, ; uint32_t type_token_id
		i32 98; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x020000b3, ; uint32_t type_token_id
		i32 220; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x020000b5, ; uint32_t type_token_id
		i32 652; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x020000b7, ; uint32_t type_token_id
		i32 369; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x020000b9, ; uint32_t type_token_id
		i32 442; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x020000bb, ; uint32_t type_token_id
		i32 607; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x020000bd, ; uint32_t type_token_id
		i32 508; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x020000bf, ; uint32_t type_token_id
		i32 371; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x020000c3, ; uint32_t type_token_id
		i32 71; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x020000c5, ; uint32_t type_token_id
		i32 453; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x020000c8, ; uint32_t type_token_id
		i32 536; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x020000cb, ; uint32_t type_token_id
		i32 490; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x020000cd, ; uint32_t type_token_id
		i32 622; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x020000d3, ; uint32_t type_token_id
		i32 184; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x020000d5, ; uint32_t type_token_id
		i32 491; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x020000d8, ; uint32_t type_token_id
		i32 694; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x020000dc, ; uint32_t type_token_id
		i32 634; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x020000e4, ; uint32_t type_token_id
		i32 124; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x020000e6, ; uint32_t type_token_id
		i32 124; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x020000e8, ; uint32_t type_token_id
		i32 273; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x020000ed, ; uint32_t type_token_id
		i32 24; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x020000ef, ; uint32_t type_token_id
		i32 43; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x020000fc, ; uint32_t type_token_id
		i32 81; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x02000104, ; uint32_t type_token_id
		i32 349; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x02000106, ; uint32_t type_token_id
		i32 662; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x02000109, ; uint32_t type_token_id
		i32 418; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x0200010c, ; uint32_t type_token_id
		i32 33; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x0200010e, ; uint32_t type_token_id
		i32 631; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x02000110, ; uint32_t type_token_id
		i32 413; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x02000113, ; uint32_t type_token_id
		i32 378; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x02000116, ; uint32_t type_token_id
		i32 451; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x02000119, ; uint32_t type_token_id
		i32 330; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x0200011f, ; uint32_t type_token_id
		i32 42; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x02000125, ; uint32_t type_token_id
		i32 8; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x02000127, ; uint32_t type_token_id
		i32 350; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x0200012a, ; uint32_t type_token_id
		i32 55; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x0200012e, ; uint32_t type_token_id
		i32 143; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x02000136, ; uint32_t type_token_id
		i32 191; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x0200013c, ; uint32_t type_token_id
		i32 64; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x02000145, ; uint32_t type_token_id
		i32 693; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x02000148, ; uint32_t type_token_id
		i32 222; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x02000149, ; uint32_t type_token_id
		i32 207; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x0200014b, ; uint32_t type_token_id
		i32 86; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x0200014d, ; uint32_t type_token_id
		i32 407; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x02000158, ; uint32_t type_token_id
		i32 421; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x0200015a, ; uint32_t type_token_id
		i32 582; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x0200015c, ; uint32_t type_token_id
		i32 218; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x0200015e, ; uint32_t type_token_id
		i32 59; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x02000160, ; uint32_t type_token_id
		i32 351; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x02000176, ; uint32_t type_token_id
		i32 433; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x0200017b, ; uint32_t type_token_id
		i32 440; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x0200017d, ; uint32_t type_token_id
		i32 559; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x02000180, ; uint32_t type_token_id
		i32 11; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x02000184, ; uint32_t type_token_id
		i32 54; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x02000188, ; uint32_t type_token_id
		i32 182; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x0200018d, ; uint32_t type_token_id
		i32 638; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x0200019f, ; uint32_t type_token_id
		i32 643; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x020001a3, ; uint32_t type_token_id
		i32 310; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x020001a4, ; uint32_t type_token_id
		i32 377; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x020001a7, ; uint32_t type_token_id
		i32 249; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x020001b2, ; uint32_t type_token_id
		i32 174; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x020001b7, ; uint32_t type_token_id
		i32 135; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x020001b9, ; uint32_t type_token_id
		i32 615; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x020001bb, ; uint32_t type_token_id
		i32 142; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x020001bd, ; uint32_t type_token_id
		i32 179; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x020001bf, ; uint32_t type_token_id
		i32 281; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x020001c1, ; uint32_t type_token_id
		i32 568; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x020001c3, ; uint32_t type_token_id
		i32 105; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x020001c5, ; uint32_t type_token_id
		i32 532; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x020001c7, ; uint32_t type_token_id
		i32 261; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x020001c9, ; uint32_t type_token_id
		i32 206; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x020001cb, ; uint32_t type_token_id
		i32 560; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x020001cd, ; uint32_t type_token_id
		i32 383; uint32_t java_map_index
	}, ; 74
	%struct.TypeMapModuleEntry {
		i32 u0x020001cf, ; uint32_t type_token_id
		i32 171; uint32_t java_map_index
	}, ; 75
	%struct.TypeMapModuleEntry {
		i32 u0x020001d1, ; uint32_t type_token_id
		i32 534; uint32_t java_map_index
	}, ; 76
	%struct.TypeMapModuleEntry {
		i32 u0x020001d3, ; uint32_t type_token_id
		i32 76; uint32_t java_map_index
	}, ; 77
	%struct.TypeMapModuleEntry {
		i32 u0x020001d6, ; uint32_t type_token_id
		i32 65; uint32_t java_map_index
	}, ; 78
	%struct.TypeMapModuleEntry {
		i32 u0x020001d7, ; uint32_t type_token_id
		i32 51; uint32_t java_map_index
	}, ; 79
	%struct.TypeMapModuleEntry {
		i32 u0x020001d9, ; uint32_t type_token_id
		i32 237; uint32_t java_map_index
	}, ; 80
	%struct.TypeMapModuleEntry {
		i32 u0x020001f0, ; uint32_t type_token_id
		i32 31; uint32_t java_map_index
	}, ; 81
	%struct.TypeMapModuleEntry {
		i32 u0x020001f4, ; uint32_t type_token_id
		i32 175; uint32_t java_map_index
	}, ; 82
	%struct.TypeMapModuleEntry {
		i32 u0x020001f7, ; uint32_t type_token_id
		i32 501; uint32_t java_map_index
	}, ; 83
	%struct.TypeMapModuleEntry {
		i32 u0x020001fd, ; uint32_t type_token_id
		i32 67; uint32_t java_map_index
	}, ; 84
	%struct.TypeMapModuleEntry {
		i32 u0x020001ff, ; uint32_t type_token_id
		i32 189; uint32_t java_map_index
	}, ; 85
	%struct.TypeMapModuleEntry {
		i32 u0x02000202, ; uint32_t type_token_id
		i32 477; uint32_t java_map_index
	}, ; 86
	%struct.TypeMapModuleEntry {
		i32 u0x02000225, ; uint32_t type_token_id
		i32 556; uint32_t java_map_index
	}, ; 87
	%struct.TypeMapModuleEntry {
		i32 u0x0200022b, ; uint32_t type_token_id
		i32 37; uint32_t java_map_index
	}, ; 88
	%struct.TypeMapModuleEntry {
		i32 u0x02000230, ; uint32_t type_token_id
		i32 326; uint32_t java_map_index
	}, ; 89
	%struct.TypeMapModuleEntry {
		i32 u0x02000234, ; uint32_t type_token_id
		i32 689; uint32_t java_map_index
	}, ; 90
	%struct.TypeMapModuleEntry {
		i32 u0x02000252, ; uint32_t type_token_id
		i32 214; uint32_t java_map_index
	}, ; 91
	%struct.TypeMapModuleEntry {
		i32 u0x0200026e, ; uint32_t type_token_id
		i32 542; uint32_t java_map_index
	}, ; 92
	%struct.TypeMapModuleEntry {
		i32 u0x02000276, ; uint32_t type_token_id
		i32 311; uint32_t java_map_index
	}, ; 93
	%struct.TypeMapModuleEntry {
		i32 u0x02000278, ; uint32_t type_token_id
		i32 298; uint32_t java_map_index
	}, ; 94
	%struct.TypeMapModuleEntry {
		i32 u0x02000283, ; uint32_t type_token_id
		i32 267; uint32_t java_map_index
	}, ; 95
	%struct.TypeMapModuleEntry {
		i32 u0x02000288, ; uint32_t type_token_id
		i32 602; uint32_t java_map_index
	}, ; 96
	%struct.TypeMapModuleEntry {
		i32 u0x02000289, ; uint32_t type_token_id
		i32 314; uint32_t java_map_index
	}, ; 97
	%struct.TypeMapModuleEntry {
		i32 u0x0200028e, ; uint32_t type_token_id
		i32 151; uint32_t java_map_index
	}, ; 98
	%struct.TypeMapModuleEntry {
		i32 u0x02000290, ; uint32_t type_token_id
		i32 650; uint32_t java_map_index
	}, ; 99
	%struct.TypeMapModuleEntry {
		i32 u0x02000292, ; uint32_t type_token_id
		i32 446; uint32_t java_map_index
	}, ; 100
	%struct.TypeMapModuleEntry {
		i32 u0x020002a3, ; uint32_t type_token_id
		i32 403; uint32_t java_map_index
	}, ; 101
	%struct.TypeMapModuleEntry {
		i32 u0x020002ba, ; uint32_t type_token_id
		i32 498; uint32_t java_map_index
	}, ; 102
	%struct.TypeMapModuleEntry {
		i32 u0x020002c0, ; uint32_t type_token_id
		i32 464; uint32_t java_map_index
	}, ; 103
	%struct.TypeMapModuleEntry {
		i32 u0x020002c7, ; uint32_t type_token_id
		i32 448; uint32_t java_map_index
	}, ; 104
	%struct.TypeMapModuleEntry {
		i32 u0x020002cd, ; uint32_t type_token_id
		i32 181; uint32_t java_map_index
	}, ; 105
	%struct.TypeMapModuleEntry {
		i32 u0x020002d0, ; uint32_t type_token_id
		i32 338; uint32_t java_map_index
	}, ; 106
	%struct.TypeMapModuleEntry {
		i32 u0x020002d2, ; uint32_t type_token_id
		i32 145; uint32_t java_map_index
	}, ; 107
	%struct.TypeMapModuleEntry {
		i32 u0x020002d4, ; uint32_t type_token_id
		i32 701; uint32_t java_map_index
	}, ; 108
	%struct.TypeMapModuleEntry {
		i32 u0x020002d9, ; uint32_t type_token_id
		i32 682; uint32_t java_map_index
	}, ; 109
	%struct.TypeMapModuleEntry {
		i32 u0x020002db, ; uint32_t type_token_id
		i32 52; uint32_t java_map_index
	}, ; 110
	%struct.TypeMapModuleEntry {
		i32 u0x020002de, ; uint32_t type_token_id
		i32 49; uint32_t java_map_index
	}, ; 111
	%struct.TypeMapModuleEntry {
		i32 u0x020002e1, ; uint32_t type_token_id
		i32 648; uint32_t java_map_index
	}, ; 112
	%struct.TypeMapModuleEntry {
		i32 u0x020002e3, ; uint32_t type_token_id
		i32 452; uint32_t java_map_index
	}, ; 113
	%struct.TypeMapModuleEntry {
		i32 u0x020002e5, ; uint32_t type_token_id
		i32 226; uint32_t java_map_index
	}, ; 114
	%struct.TypeMapModuleEntry {
		i32 u0x020002e8, ; uint32_t type_token_id
		i32 70; uint32_t java_map_index
	}, ; 115
	%struct.TypeMapModuleEntry {
		i32 u0x020002ea, ; uint32_t type_token_id
		i32 465; uint32_t java_map_index
	}, ; 116
	%struct.TypeMapModuleEntry {
		i32 u0x020002ec, ; uint32_t type_token_id
		i32 557; uint32_t java_map_index
	}, ; 117
	%struct.TypeMapModuleEntry {
		i32 u0x020002ee, ; uint32_t type_token_id
		i32 621; uint32_t java_map_index
	}, ; 118
	%struct.TypeMapModuleEntry {
		i32 u0x020002f0, ; uint32_t type_token_id
		i32 651; uint32_t java_map_index
	}, ; 119
	%struct.TypeMapModuleEntry {
		i32 u0x020002f5, ; uint32_t type_token_id
		i32 366; uint32_t java_map_index
	}, ; 120
	%struct.TypeMapModuleEntry {
		i32 u0x020002f9, ; uint32_t type_token_id
		i32 266; uint32_t java_map_index
	}, ; 121
	%struct.TypeMapModuleEntry {
		i32 u0x020002fb, ; uint32_t type_token_id
		i32 445; uint32_t java_map_index
	}, ; 122
	%struct.TypeMapModuleEntry {
		i32 u0x020002fe, ; uint32_t type_token_id
		i32 683; uint32_t java_map_index
	}, ; 123
	%struct.TypeMapModuleEntry {
		i32 u0x020002ff, ; uint32_t type_token_id
		i32 556; uint32_t java_map_index
	}, ; 124
	%struct.TypeMapModuleEntry {
		i32 u0x02000300, ; uint32_t type_token_id
		i32 556; uint32_t java_map_index
	}, ; 125
	%struct.TypeMapModuleEntry {
		i32 u0x02000302, ; uint32_t type_token_id
		i32 264; uint32_t java_map_index
	}, ; 126
	%struct.TypeMapModuleEntry {
		i32 u0x02000304, ; uint32_t type_token_id
		i32 653; uint32_t java_map_index
	}, ; 127
	%struct.TypeMapModuleEntry {
		i32 u0x02000306, ; uint32_t type_token_id
		i32 300; uint32_t java_map_index
	}, ; 128
	%struct.TypeMapModuleEntry {
		i32 u0x02000307, ; uint32_t type_token_id
		i32 62; uint32_t java_map_index
	}, ; 129
	%struct.TypeMapModuleEntry {
		i32 u0x02000309, ; uint32_t type_token_id
		i32 3; uint32_t java_map_index
	}, ; 130
	%struct.TypeMapModuleEntry {
		i32 u0x0200030b, ; uint32_t type_token_id
		i32 185; uint32_t java_map_index
	}, ; 131
	%struct.TypeMapModuleEntry {
		i32 u0x0200030d, ; uint32_t type_token_id
		i32 388; uint32_t java_map_index
	}, ; 132
	%struct.TypeMapModuleEntry {
		i32 u0x0200030f, ; uint32_t type_token_id
		i32 303; uint32_t java_map_index
	}, ; 133
	%struct.TypeMapModuleEntry {
		i32 u0x02000311, ; uint32_t type_token_id
		i32 548; uint32_t java_map_index
	}, ; 134
	%struct.TypeMapModuleEntry {
		i32 u0x02000317, ; uint32_t type_token_id
		i32 438; uint32_t java_map_index
	}, ; 135
	%struct.TypeMapModuleEntry {
		i32 u0x02000319, ; uint32_t type_token_id
		i32 410; uint32_t java_map_index
	}, ; 136
	%struct.TypeMapModuleEntry {
		i32 u0x0200031b, ; uint32_t type_token_id
		i32 561; uint32_t java_map_index
	}, ; 137
	%struct.TypeMapModuleEntry {
		i32 u0x0200031d, ; uint32_t type_token_id
		i32 186; uint32_t java_map_index
	}, ; 138
	%struct.TypeMapModuleEntry {
		i32 u0x0200031f, ; uint32_t type_token_id
		i32 616; uint32_t java_map_index
	}, ; 139
	%struct.TypeMapModuleEntry {
		i32 u0x02000321, ; uint32_t type_token_id
		i32 373; uint32_t java_map_index
	}, ; 140
	%struct.TypeMapModuleEntry {
		i32 u0x02000323, ; uint32_t type_token_id
		i32 627; uint32_t java_map_index
	}, ; 141
	%struct.TypeMapModuleEntry {
		i32 u0x02000325, ; uint32_t type_token_id
		i32 22; uint32_t java_map_index
	}, ; 142
	%struct.TypeMapModuleEntry {
		i32 u0x02000327, ; uint32_t type_token_id
		i32 417; uint32_t java_map_index
	}, ; 143
	%struct.TypeMapModuleEntry {
		i32 u0x02000329, ; uint32_t type_token_id
		i32 146; uint32_t java_map_index
	}, ; 144
	%struct.TypeMapModuleEntry {
		i32 u0x0200032b, ; uint32_t type_token_id
		i32 387; uint32_t java_map_index
	}, ; 145
	%struct.TypeMapModuleEntry {
		i32 u0x0200032d, ; uint32_t type_token_id
		i32 92; uint32_t java_map_index
	}, ; 146
	%struct.TypeMapModuleEntry {
		i32 u0x0200032f, ; uint32_t type_token_id
		i32 678; uint32_t java_map_index
	}, ; 147
	%struct.TypeMapModuleEntry {
		i32 u0x02000331, ; uint32_t type_token_id
		i32 598; uint32_t java_map_index
	}, ; 148
	%struct.TypeMapModuleEntry {
		i32 u0x02000333, ; uint32_t type_token_id
		i32 626; uint32_t java_map_index
	}, ; 149
	%struct.TypeMapModuleEntry {
		i32 u0x02000336, ; uint32_t type_token_id
		i32 180; uint32_t java_map_index
	}, ; 150
	%struct.TypeMapModuleEntry {
		i32 u0x0200034c, ; uint32_t type_token_id
		i32 427; uint32_t java_map_index
	}, ; 151
	%struct.TypeMapModuleEntry {
		i32 u0x02000350, ; uint32_t type_token_id
		i32 539; uint32_t java_map_index
	}, ; 152
	%struct.TypeMapModuleEntry {
		i32 u0x02000353, ; uint32_t type_token_id
		i32 302; uint32_t java_map_index
	}, ; 153
	%struct.TypeMapModuleEntry {
		i32 u0x02000354, ; uint32_t type_token_id
		i32 354; uint32_t java_map_index
	}, ; 154
	%struct.TypeMapModuleEntry {
		i32 u0x02000357, ; uint32_t type_token_id
		i32 274; uint32_t java_map_index
	}, ; 155
	%struct.TypeMapModuleEntry {
		i32 u0x0200035c, ; uint32_t type_token_id
		i32 691; uint32_t java_map_index
	}, ; 156
	%struct.TypeMapModuleEntry {
		i32 u0x02000361, ; uint32_t type_token_id
		i32 227; uint32_t java_map_index
	}, ; 157
	%struct.TypeMapModuleEntry {
		i32 u0x02000368, ; uint32_t type_token_id
		i32 205; uint32_t java_map_index
	} ; 158
], align 4

@module9_managed_to_java = internal dso_local constant [10 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000006, ; uint32_t type_token_id
		i32 170; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000007, ; uint32_t type_token_id
		i32 94; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 473; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 514; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 572; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 212; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000016, ; uint32_t type_token_id
		i32 156; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000017, ; uint32_t type_token_id
		i32 519; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000018, ; uint32_t type_token_id
		i32 510; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000019, ; uint32_t type_token_id
		i32 397; uint32_t java_map_index
	} ; 9
], align 4

@module10_managed_to_java = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 380; uint32_t java_map_index
	} ; 0
], align 4

@module11_managed_to_java = internal dso_local constant [81 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000032, ; uint32_t type_token_id
		i32 578; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000033, ; uint32_t type_token_id
		i32 36; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000034, ; uint32_t type_token_id
		i32 696; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000035, ; uint32_t type_token_id
		i32 573; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000036, ; uint32_t type_token_id
		i32 655; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000037, ; uint32_t type_token_id
		i32 66; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000038, ; uint32_t type_token_id
		i32 277; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000039, ; uint32_t type_token_id
		i32 152; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 334; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200003b, ; uint32_t type_token_id
		i32 343; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 677; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200003d, ; uint32_t type_token_id
		i32 584; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200003e, ; uint32_t type_token_id
		i32 107; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x0200003f, ; uint32_t type_token_id
		i32 209; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000040, ; uint32_t type_token_id
		i32 243; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000041, ; uint32_t type_token_id
		i32 188; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000042, ; uint32_t type_token_id
		i32 117; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x02000044, ; uint32_t type_token_id
		i32 20; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x02000046, ; uint32_t type_token_id
		i32 676; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x02000048, ; uint32_t type_token_id
		i32 352; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x02000049, ; uint32_t type_token_id
		i32 167; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x0200004a, ; uint32_t type_token_id
		i32 115; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 437; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 412; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x0200004e, ; uint32_t type_token_id
		i32 106; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x02000050, ; uint32_t type_token_id
		i32 367; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x02000051, ; uint32_t type_token_id
		i32 272; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x02000052, ; uint32_t type_token_id
		i32 97; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x02000053, ; uint32_t type_token_id
		i32 567; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x02000054, ; uint32_t type_token_id
		i32 488; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x02000055, ; uint32_t type_token_id
		i32 306; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x02000056, ; uint32_t type_token_id
		i32 119; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x02000057, ; uint32_t type_token_id
		i32 144; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x02000058, ; uint32_t type_token_id
		i32 432; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x02000059, ; uint32_t type_token_id
		i32 673; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x0200005a, ; uint32_t type_token_id
		i32 620; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 21; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x0200005c, ; uint32_t type_token_id
		i32 159; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 216; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 154; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x0200005f, ; uint32_t type_token_id
		i32 315; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x02000060, ; uint32_t type_token_id
		i32 601; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x02000061, ; uint32_t type_token_id
		i32 257; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x02000062, ; uint32_t type_token_id
		i32 190; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x02000063, ; uint32_t type_token_id
		i32 384; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x02000064, ; uint32_t type_token_id
		i32 365; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x02000065, ; uint32_t type_token_id
		i32 537; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x02000067, ; uint32_t type_token_id
		i32 131; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x02000068, ; uint32_t type_token_id
		i32 17; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x02000069, ; uint32_t type_token_id
		i32 516; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x0200006a, ; uint32_t type_token_id
		i32 456; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 269; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 361; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 158; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x0200006f, ; uint32_t type_token_id
		i32 25; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x02000071, ; uint32_t type_token_id
		i32 141; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x02000072, ; uint32_t type_token_id
		i32 692; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x02000073, ; uint32_t type_token_id
		i32 518; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x02000074, ; uint32_t type_token_id
		i32 340; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x02000075, ; uint32_t type_token_id
		i32 203; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x02000076, ; uint32_t type_token_id
		i32 511; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x02000077, ; uint32_t type_token_id
		i32 316; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x02000078, ; uint32_t type_token_id
		i32 197; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x02000079, ; uint32_t type_token_id
		i32 639; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x0200007a, ; uint32_t type_token_id
		i32 73; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x0200007c, ; uint32_t type_token_id
		i32 353; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x0200007e, ; uint32_t type_token_id
		i32 88; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x02000080, ; uint32_t type_token_id
		i32 644; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x02000082, ; uint32_t type_token_id
		i32 108; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x02000084, ; uint32_t type_token_id
		i32 68; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x02000085, ; uint32_t type_token_id
		i32 459; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x02000086, ; uint32_t type_token_id
		i32 379; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x02000087, ; uint32_t type_token_id
		i32 160; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x02000088, ; uint32_t type_token_id
		i32 157; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x02000089, ; uint32_t type_token_id
		i32 574; uint32_t java_map_index
	}, ; 74
	%struct.TypeMapModuleEntry {
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 364; uint32_t java_map_index
	}, ; 75
	%struct.TypeMapModuleEntry {
		i32 u0x0200008c, ; uint32_t type_token_id
		i32 125; uint32_t java_map_index
	}, ; 76
	%struct.TypeMapModuleEntry {
		i32 u0x0200008d, ; uint32_t type_token_id
		i32 313; uint32_t java_map_index
	}, ; 77
	%struct.TypeMapModuleEntry {
		i32 u0x0200008e, ; uint32_t type_token_id
		i32 381; uint32_t java_map_index
	}, ; 78
	%struct.TypeMapModuleEntry {
		i32 u0x0200008f, ; uint32_t type_token_id
		i32 35; uint32_t java_map_index
	}, ; 79
	%struct.TypeMapModuleEntry {
		i32 u0x02000091, ; uint32_t type_token_id
		i32 344; uint32_t java_map_index
	} ; 80
], align 4

@module11_managed_to_java_duplicates = internal dso_local constant [16 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000043, ; uint32_t type_token_id
		i32 117; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000045, ; uint32_t type_token_id
		i32 20; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000047, ; uint32_t type_token_id
		i32 676; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 437; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200004f, ; uint32_t type_token_id
		i32 106; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000066, ; uint32_t type_token_id
		i32 537; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200006b, ; uint32_t type_token_id
		i32 456; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000070, ; uint32_t type_token_id
		i32 361; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200007b, ; uint32_t type_token_id
		i32 73; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200007d, ; uint32_t type_token_id
		i32 353; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x0200007f, ; uint32_t type_token_id
		i32 88; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000081, ; uint32_t type_token_id
		i32 644; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000083, ; uint32_t type_token_id
		i32 108; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x0200008b, ; uint32_t type_token_id
		i32 364; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000090, ; uint32_t type_token_id
		i32 35; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000092, ; uint32_t type_token_id
		i32 344; uint32_t java_map_index
	} ; 15
], align 4

@module12_managed_to_java = internal dso_local constant [15 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000023, ; uint32_t type_token_id
		i32 101; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000025, ; uint32_t type_token_id
		i32 675; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000027, ; uint32_t type_token_id
		i32 60; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000029, ; uint32_t type_token_id
		i32 496; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200002b, ; uint32_t type_token_id
		i32 419; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 130; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200002e, ; uint32_t type_token_id
		i32 121; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000030, ; uint32_t type_token_id
		i32 238; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000031, ; uint32_t type_token_id
		i32 600; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000033, ; uint32_t type_token_id
		i32 61; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000034, ; uint32_t type_token_id
		i32 697; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000035, ; uint32_t type_token_id
		i32 128; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000037, ; uint32_t type_token_id
		i32 587; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000039, ; uint32_t type_token_id
		i32 588; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 435; uint32_t java_map_index
	} ; 14
], align 4

@module12_managed_to_java_duplicates = internal dso_local constant [10 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000024, ; uint32_t type_token_id
		i32 101; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000026, ; uint32_t type_token_id
		i32 675; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000028, ; uint32_t type_token_id
		i32 60; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200002a, ; uint32_t type_token_id
		i32 496; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200002d, ; uint32_t type_token_id
		i32 130; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200002f, ; uint32_t type_token_id
		i32 121; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000032, ; uint32_t type_token_id
		i32 600; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000036, ; uint32_t type_token_id
		i32 128; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000038, ; uint32_t type_token_id
		i32 587; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200003b, ; uint32_t type_token_id
		i32 435; uint32_t java_map_index
	} ; 9
], align 4

; Java to managed map
@map_java = dso_local local_unnamed_addr constant [702 x %struct.TypeMapJava] [
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x0200002f, ; uint32_t type_token_id
		i32 566; uint32_t java_name_index
	}, ; 0
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000139, ; uint32_t type_token_id
		i32 86; uint32_t java_name_index
	}, ; 1
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000c0, ; uint32_t type_token_id
		i32 14; uint32_t java_name_index
	}, ; 2
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 327; uint32_t java_name_index
	}, ; 3
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000339, ; uint32_t type_token_id
		i32 354; uint32_t java_name_index
	}, ; 4
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 494; uint32_t java_name_index
	}, ; 5
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001f3, ; uint32_t type_token_id
		i32 183; uint32_t java_name_index
	}, ; 6
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000c1, ; uint32_t type_token_id
		i32 15; uint32_t java_name_index
	}, ; 7
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000124, ; uint32_t type_token_id
		i32 70; uint32_t java_name_index
	}, ; 8
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000029, ; uint32_t type_token_id
		i32 552; uint32_t java_name_index
	}, ; 9
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000366, ; uint32_t type_token_id
		i32 390; uint32_t java_name_index
	}, ; 10
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 132; uint32_t java_name_index
	}, ; 11
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000081, ; uint32_t type_token_id
		i32 417; uint32_t java_name_index
	}, ; 12
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 472; uint32_t java_name_index
	}, ; 13
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 514; uint32_t java_name_index
	}, ; 14
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002c1, ; uint32_t type_token_id
		i32 282; uint32_t java_name_index
	}, ; 15
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200007a, ; uint32_t type_token_id
		i32 412; uint32_t java_name_index
	}, ; 16
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000068, ; uint32_t type_token_id
		i32 654; uint32_t java_name_index
	}, ; 17
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000312, ; uint32_t type_token_id
		i32 332; uint32_t java_name_index
	}, ; 18
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000168, ; uint32_t type_token_id
		i32 117; uint32_t java_name_index
	}, ; 19
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 623; uint32_t java_name_index
	}, ; 20
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 642; uint32_t java_name_index
	}, ; 21
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 342; uint32_t java_name_index
	}, ; 22
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000143, ; uint32_t type_token_id
		i32 94; uint32_t java_name_index
	}, ; 23
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 39; uint32_t java_name_index
	}, ; 24
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200006f, ; uint32_t type_token_id
		i32 660; uint32_t java_name_index
	}, ; 25
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 453; uint32_t java_name_index
	}, ; 26
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 460; uint32_t java_name_index
	}, ; 27
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x02000012, ; uint32_t type_token_id
		i32 594; uint32_t java_name_index
	}, ; 28
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200013e, ; uint32_t type_token_id
		i32 90; uint32_t java_name_index
	}, ; 29
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ea, ; uint32_t type_token_id
		i32 37; uint32_t java_name_index
	}, ; 30
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 180; uint32_t java_name_index
	}, ; 31
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000231, ; uint32_t type_token_id
		i32 201; uint32_t java_name_index
	}, ; 32
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 57; uint32_t java_name_index
	}, ; 33
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 588; uint32_t java_name_index
	}, ; 34
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 685; uint32_t java_name_index
	}, ; 35
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000033, ; uint32_t type_token_id
		i32 607; uint32_t java_name_index
	}, ; 36
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000226, ; uint32_t type_token_id
		i32 199; uint32_t java_name_index
	}, ; 37
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200009a, ; uint32_t type_token_id
		i32 432; uint32_t java_name_index
	}, ; 38
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000134, ; uint32_t type_token_id
		i32 82; uint32_t java_name_index
	}, ; 39
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200027a, ; uint32_t type_token_id
		i32 243; uint32_t java_name_index
	}, ; 40
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000cc, ; uint32_t type_token_id
		i32 464; uint32_t java_name_index
	}, ; 41
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200011e, ; uint32_t type_token_id
		i32 66; uint32_t java_name_index
	}, ; 42
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 40; uint32_t java_name_index
	}, ; 43
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 590; uint32_t java_name_index
	}, ; 44
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000266, ; uint32_t type_token_id
		i32 227; uint32_t java_name_index
	}, ; 45
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002c4, ; uint32_t type_token_id
		i32 285; uint32_t java_name_index
	}, ; 46
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000151, ; uint32_t type_token_id
		i32 102; uint32_t java_name_index
	}, ; 47
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000286, ; uint32_t type_token_id
		i32 251; uint32_t java_name_index
	}, ; 48
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002dd, ; uint32_t type_token_id
		i32 303; uint32_t java_name_index
	}, ; 49
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000272, ; uint32_t type_token_id
		i32 237; uint32_t java_name_index
	}, ; 50
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 172; uint32_t java_name_index
	}, ; 51
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 301; uint32_t java_name_index
	}, ; 52
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000279, ; uint32_t type_token_id
		i32 242; uint32_t java_name_index
	}, ; 53
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 134; uint32_t java_name_index
	}, ; 54
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000129, ; uint32_t type_token_id
		i32 73; uint32_t java_name_index
	}, ; 55
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000260, ; uint32_t type_token_id
		i32 222; uint32_t java_name_index
	}, ; 56
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000c6, ; uint32_t type_token_id
		i32 18; uint32_t java_name_index
	}, ; 57
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000039, ; uint32_t type_token_id
		i32 576; uint32_t java_name_index
	}, ; 58
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 110; uint32_t java_name_index
	}, ; 59
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 689; uint32_t java_name_index
	}, ; 60
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x02000033, ; uint32_t type_token_id
		i32 696; uint32_t java_name_index
	}, ; 61
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 322; uint32_t java_name_index
	}, ; 62
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 542; uint32_t java_name_index
	}, ; 63
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 88; uint32_t java_name_index
	}, ; 64
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 173; uint32_t java_name_index
	}, ; 65
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000037, ; uint32_t type_token_id
		i32 611; uint32_t java_name_index
	}, ; 66
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001fc, ; uint32_t type_token_id
		i32 188; uint32_t java_name_index
	}, ; 67
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000084, ; uint32_t type_token_id
		i32 675; uint32_t java_name_index
	}, ; 68
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002a2, ; uint32_t type_token_id
		i32 266; uint32_t java_name_index
	}, ; 69
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002e7, ; uint32_t type_token_id
		i32 309; uint32_t java_name_index
	}, ; 70
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000c2, ; uint32_t type_token_id
		i32 16; uint32_t java_name_index
	}, ; 71
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 441; uint32_t java_name_index
	}, ; 72
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 670; uint32_t java_name_index
	}, ; 73
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x0200002e, ; uint32_t type_token_id
		i32 565; uint32_t java_name_index
	}, ; 74
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 403; uint32_t java_name_index
	}, ; 75
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 171; uint32_t java_name_index
	}, ; 76
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000032, ; uint32_t type_token_id
		i32 569; uint32_t java_name_index
	}, ; 77
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000164, ; uint32_t type_token_id
		i32 114; uint32_t java_name_index
	}, ; 78
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002a9, ; uint32_t type_token_id
		i32 268; uint32_t java_name_index
	}, ; 79
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000c1, ; uint32_t type_token_id
		i32 458; uint32_t java_name_index
	}, ; 80
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 49; uint32_t java_name_index
	}, ; 81
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 500; uint32_t java_name_index
	}, ; 82
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002f6, ; uint32_t type_token_id
		i32 318; uint32_t java_name_index
	}, ; 83
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200013a, ; uint32_t type_token_id
		i32 87; uint32_t java_name_index
	}, ; 84
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000297, ; uint32_t type_token_id
		i32 260; uint32_t java_name_index
	}, ; 85
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 98; uint32_t java_name_index
	}, ; 86
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000153, ; uint32_t type_token_id
		i32 103; uint32_t java_name_index
	}, ; 87
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 672; uint32_t java_name_index
	}, ; 88
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200024d, ; uint32_t type_token_id
		i32 208; uint32_t java_name_index
	}, ; 89
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 416; uint32_t java_name_index
	}, ; 90
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 471; uint32_t java_name_index
	}, ; 91
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 346; uint32_t java_name_index
	}, ; 92
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000d1, ; uint32_t type_token_id
		i32 26; uint32_t java_name_index
	}, ; 93
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000007, ; uint32_t type_token_id
		i32 596; uint32_t java_name_index
	}, ; 94
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200027d, ; uint32_t type_token_id
		i32 245; uint32_t java_name_index
	}, ; 95
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 579; uint32_t java_name_index
	}, ; 96
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000052, ; uint32_t type_token_id
		i32 633; uint32_t java_name_index
	}, ; 97
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000b0, ; uint32_t type_token_id
		i32 6; uint32_t java_name_index
	}, ; 98
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 564; uint32_t java_name_index
	}, ; 99
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 531; uint32_t java_name_index
	}, ; 100
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 687; uint32_t java_name_index
	}, ; 101
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 425; uint32_t java_name_index
	}, ; 102
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200028c, ; uint32_t type_token_id
		i32 254; uint32_t java_name_index
	}, ; 103
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000351, ; uint32_t type_token_id
		i32 375; uint32_t java_name_index
	}, ; 104
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001c2, ; uint32_t type_token_id
		i32 163; uint32_t java_name_index
	}, ; 105
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 630; uint32_t java_name_index
	}, ; 106
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200003e, ; uint32_t type_token_id
		i32 618; uint32_t java_name_index
	}, ; 107
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 674; uint32_t java_name_index
	}, ; 108
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200010c, ; uint32_t type_token_id
		i32 503; uint32_t java_name_index
	}, ; 109
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000c9, ; uint32_t type_token_id
		i32 20; uint32_t java_name_index
	}, ; 110
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 554; uint32_t java_name_index
	}, ; 111
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200010d, ; uint32_t type_token_id
		i32 504; uint32_t java_name_index
	}, ; 112
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000136, ; uint32_t type_token_id
		i32 530; uint32_t java_name_index
	}, ; 113
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 557; uint32_t java_name_index
	}, ; 114
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200004a, ; uint32_t type_token_id
		i32 627; uint32_t java_name_index
	}, ; 115
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f3, ; uint32_t type_token_id
		i32 44; uint32_t java_name_index
	}, ; 116
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 622; uint32_t java_name_index
	}, ; 117
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000e9, ; uint32_t type_token_id
		i32 36; uint32_t java_name_index
	}, ; 118
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000056, ; uint32_t type_token_id
		i32 637; uint32_t java_name_index
	}, ; 119
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000114, ; uint32_t type_token_id
		i32 508; uint32_t java_name_index
	}, ; 120
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 693; uint32_t java_name_index
	}, ; 121
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ad, ; uint32_t type_token_id
		i32 4; uint32_t java_name_index
	}, ; 122
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200025a, ; uint32_t type_token_id
		i32 217; uint32_t java_name_index
	}, ; 123
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000d6, ; uint32_t type_token_id
		i32 29; uint32_t java_name_index
	}, ; 124
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200008c, ; uint32_t type_token_id
		i32 682; uint32_t java_name_index
	}, ; 125
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 465; uint32_t java_name_index
	}, ; 126
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000121, ; uint32_t type_token_id
		i32 67; uint32_t java_name_index
	}, ; 127
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 698; uint32_t java_name_index
	}, ; 128
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002aa, ; uint32_t type_token_id
		i32 269; uint32_t java_name_index
	}, ; 129
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 692; uint32_t java_name_index
	}, ; 130
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000067, ; uint32_t type_token_id
		i32 653; uint32_t java_name_index
	}, ; 131
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000363, ; uint32_t type_token_id
		i32 387; uint32_t java_name_index
	}, ; 132
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000115, ; uint32_t type_token_id
		i32 509; uint32_t java_name_index
	}, ; 133
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 473; uint32_t java_name_index
	}, ; 134
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 157; uint32_t java_name_index
	}, ; 135
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200029a, ; uint32_t type_token_id
		i32 262; uint32_t java_name_index
	}, ; 136
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000280, ; uint32_t type_token_id
		i32 247; uint32_t java_name_index
	}, ; 137
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000dc, ; uint32_t type_token_id
		i32 474; uint32_t java_name_index
	}, ; 138
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200024e, ; uint32_t type_token_id
		i32 209; uint32_t java_name_index
	}, ; 139
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000338, ; uint32_t type_token_id
		i32 353; uint32_t java_name_index
	}, ; 140
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000071, ; uint32_t type_token_id
		i32 661; uint32_t java_name_index
	}, ; 141
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 159; uint32_t java_name_index
	}, ; 142
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 76; uint32_t java_name_index
	}, ; 143
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000057, ; uint32_t type_token_id
		i32 638; uint32_t java_name_index
	}, ; 144
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 295; uint32_t java_name_index
	}, ; 145
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 344; uint32_t java_name_index
	}, ; 146
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 525; uint32_t java_name_index
	}, ; 147
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 577; uint32_t java_name_index
	}, ; 148
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000a5, ; uint32_t type_token_id
		i32 2; uint32_t java_name_index
	}, ; 149
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000359, ; uint32_t type_token_id
		i32 379; uint32_t java_name_index
	}, ; 150
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 255; uint32_t java_name_index
	}, ; 151
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000039, ; uint32_t type_token_id
		i32 613; uint32_t java_name_index
	}, ; 152
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000031, ; uint32_t type_token_id
		i32 568; uint32_t java_name_index
	}, ; 153
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 645; uint32_t java_name_index
	}, ; 154
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000fd, ; uint32_t type_token_id
		i32 50; uint32_t java_name_index
	}, ; 155
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000016, ; uint32_t type_token_id
		i32 601; uint32_t java_name_index
	}, ; 156
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000088, ; uint32_t type_token_id
		i32 679; uint32_t java_name_index
	}, ; 157
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 659; uint32_t java_name_index
	}, ; 158
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200005c, ; uint32_t type_token_id
		i32 643; uint32_t java_name_index
	}, ; 159
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000087, ; uint32_t type_token_id
		i32 678; uint32_t java_name_index
	}, ; 160
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x02000004, ; uint32_t type_token_id
		i32 586; uint32_t java_name_index
	}, ; 161
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000045, ; uint32_t type_token_id
		i32 401; uint32_t java_name_index
	}, ; 162
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000167, ; uint32_t type_token_id
		i32 116; uint32_t java_name_index
	}, ; 163
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200024c, ; uint32_t type_token_id
		i32 207; uint32_t java_name_index
	}, ; 164
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000078, ; uint32_t type_token_id
		i32 410; uint32_t java_name_index
	}, ; 165
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000028, ; uint32_t type_token_id
		i32 551; uint32_t java_name_index
	}, ; 166
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000049, ; uint32_t type_token_id
		i32 626; uint32_t java_name_index
	}, ; 167
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ad, ; uint32_t type_token_id
		i32 153; uint32_t java_name_index
	}, ; 168
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 480; uint32_t java_name_index
	}, ; 169
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000006, ; uint32_t type_token_id
		i32 595; uint32_t java_name_index
	}, ; 170
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 169; uint32_t java_name_index
	}, ; 171
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000232, ; uint32_t type_token_id
		i32 202; uint32_t java_name_index
	}, ; 172
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002b6, ; uint32_t type_token_id
		i32 276; uint32_t java_name_index
	}, ; 173
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 155; uint32_t java_name_index
	}, ; 174
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001f1, ; uint32_t type_token_id
		i32 181; uint32_t java_name_index
	}, ; 175
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 452; uint32_t java_name_index
	}, ; 176
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000a2, ; uint32_t type_token_id
		i32 438; uint32_t java_name_index
	}, ; 177
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001e1, ; uint32_t type_token_id
		i32 175; uint32_t java_name_index
	}, ; 178
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 160; uint32_t java_name_index
	}, ; 179
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 350; uint32_t java_name_index
	}, ; 180
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002cc, ; uint32_t type_token_id
		i32 292; uint32_t java_name_index
	}, ; 181
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 136; uint32_t java_name_index
	}, ; 182
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002c2, ; uint32_t type_token_id
		i32 283; uint32_t java_name_index
	}, ; 183
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000d2, ; uint32_t type_token_id
		i32 27; uint32_t java_name_index
	}, ; 184
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 328; uint32_t java_name_index
	}, ; 185
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 338; uint32_t java_name_index
	}, ; 186
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 444; uint32_t java_name_index
	}, ; 187
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000041, ; uint32_t type_token_id
		i32 621; uint32_t java_name_index
	}, ; 188
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001fe, ; uint32_t type_token_id
		i32 189; uint32_t java_name_index
	}, ; 189
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000062, ; uint32_t type_token_id
		i32 649; uint32_t java_name_index
	}, ; 190
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000135, ; uint32_t type_token_id
		i32 83; uint32_t java_name_index
	}, ; 191
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001f9, ; uint32_t type_token_id
		i32 186; uint32_t java_name_index
	}, ; 192
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 463; uint32_t java_name_index
	}, ; 193
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000030, ; uint32_t type_token_id
		i32 567; uint32_t java_name_index
	}, ; 194
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 440; uint32_t java_name_index
	}, ; 195
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ad, ; uint32_t type_token_id
		i32 272; uint32_t java_name_index
	}, ; 196
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000078, ; uint32_t type_token_id
		i32 668; uint32_t java_name_index
	}, ; 197
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002bd, ; uint32_t type_token_id
		i32 280; uint32_t java_name_index
	}, ; 198
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000314, ; uint32_t type_token_id
		i32 333; uint32_t java_name_index
	}, ; 199
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 456; uint32_t java_name_index
	}, ; 200
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200011c, ; uint32_t type_token_id
		i32 65; uint32_t java_name_index
	}, ; 201
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000166, ; uint32_t type_token_id
		i32 115; uint32_t java_name_index
	}, ; 202
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000075, ; uint32_t type_token_id
		i32 665; uint32_t java_name_index
	}, ; 203
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000137, ; uint32_t type_token_id
		i32 84; uint32_t java_name_index
	}, ; 204
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000367, ; uint32_t type_token_id
		i32 391; uint32_t java_name_index
	}, ; 205
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 166; uint32_t java_name_index
	}, ; 206
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 96; uint32_t java_name_index
	}, ; 207
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f5, ; uint32_t type_token_id
		i32 45; uint32_t java_name_index
	}, ; 208
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200003f, ; uint32_t type_token_id
		i32 619; uint32_t java_name_index
	}, ; 209
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 512; uint32_t java_name_index
	}, ; 210
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001e7, ; uint32_t type_token_id
		i32 176; uint32_t java_name_index
	}, ; 211
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000015, ; uint32_t type_token_id
		i32 600; uint32_t java_name_index
	}, ; 212
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000127, ; uint32_t type_token_id
		i32 520; uint32_t java_name_index
	}, ; 213
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000251, ; uint32_t type_token_id
		i32 211; uint32_t java_name_index
	}, ; 214
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200033b, ; uint32_t type_token_id
		i32 356; uint32_t java_name_index
	}, ; 215
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 644; uint32_t java_name_index
	}, ; 216
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200034e, ; uint32_t type_token_id
		i32 373; uint32_t java_name_index
	}, ; 217
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 109; uint32_t java_name_index
	}, ; 218
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 404; uint32_t java_name_index
	}, ; 219
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000b2, ; uint32_t type_token_id
		i32 7; uint32_t java_name_index
	}, ; 220
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 475; uint32_t java_name_index
	}, ; 221
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 97; uint32_t java_name_index
	}, ; 222
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ac, ; uint32_t type_token_id
		i32 271; uint32_t java_name_index
	}, ; 223
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 591; uint32_t java_name_index
	}, ; 224
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200017e, ; uint32_t type_token_id
		i32 131; uint32_t java_name_index
	}, ; 225
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002e4, ; uint32_t type_token_id
		i32 307; uint32_t java_name_index
	}, ; 226
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000360, ; uint32_t type_token_id
		i32 385; uint32_t java_name_index
	}, ; 227
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000037, ; uint32_t type_token_id
		i32 574; uint32_t java_name_index
	}, ; 228
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000035, ; uint32_t type_token_id
		i32 397; uint32_t java_name_index
	}, ; 229
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200035d, ; uint32_t type_token_id
		i32 382; uint32_t java_name_index
	}, ; 230
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000267, ; uint32_t type_token_id
		i32 228; uint32_t java_name_index
	}, ; 231
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000205, ; uint32_t type_token_id
		i32 194; uint32_t java_name_index
	}, ; 232
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200025b, ; uint32_t type_token_id
		i32 218; uint32_t java_name_index
	}, ; 233
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002b2, ; uint32_t type_token_id
		i32 274; uint32_t java_name_index
	}, ; 234
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000140, ; uint32_t type_token_id
		i32 92; uint32_t java_name_index
	}, ; 235
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001b0, ; uint32_t type_token_id
		i32 154; uint32_t java_name_index
	}, ; 236
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 174; uint32_t java_name_index
	}, ; 237
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x02000030, ; uint32_t type_token_id
		i32 694; uint32_t java_name_index
	}, ; 238
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 468; uint32_t java_name_index
	}, ; 239
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000079, ; uint32_t type_token_id
		i32 411; uint32_t java_name_index
	}, ; 240
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000142, ; uint32_t type_token_id
		i32 93; uint32_t java_name_index
	}, ; 241
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000156, ; uint32_t type_token_id
		i32 106; uint32_t java_name_index
	}, ; 242
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000040, ; uint32_t type_token_id
		i32 620; uint32_t java_name_index
	}, ; 243
	%struct.TypeMapJava {
		i32 5, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 584; uint32_t java_name_index
	}, ; 244
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000e5, ; uint32_t type_token_id
		i32 34; uint32_t java_name_index
	}, ; 245
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002a8, ; uint32_t type_token_id
		i32 267; uint32_t java_name_index
	}, ; 246
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000275, ; uint32_t type_token_id
		i32 240; uint32_t java_name_index
	}, ; 247
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001a8, ; uint32_t type_token_id
		i32 148; uint32_t java_name_index
	}, ; 248
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001a6, ; uint32_t type_token_id
		i32 147; uint32_t java_name_index
	}, ; 249
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000154, ; uint32_t type_token_id
		i32 104; uint32_t java_name_index
	}, ; 250
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200019b, ; uint32_t type_token_id
		i32 140; uint32_t java_name_index
	}, ; 251
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200026a, ; uint32_t type_token_id
		i32 231; uint32_t java_name_index
	}, ; 252
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000cf, ; uint32_t type_token_id
		i32 466; uint32_t java_name_index
	}, ; 253
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200028a, ; uint32_t type_token_id
		i32 253; uint32_t java_name_index
	}, ; 254
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000346, ; uint32_t type_token_id
		i32 367; uint32_t java_name_index
	}, ; 255
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 548; uint32_t java_name_index
	}, ; 256
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000061, ; uint32_t type_token_id
		i32 648; uint32_t java_name_index
	}, ; 257
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 490; uint32_t java_name_index
	}, ; 258
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x0200003d, ; uint32_t type_token_id
		i32 580; uint32_t java_name_index
	}, ; 259
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x0200002d, ; uint32_t type_token_id
		i32 395; uint32_t java_name_index
	}, ; 260
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 165; uint32_t java_name_index
	}, ; 261
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 587; uint32_t java_name_index
	}, ; 262
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 461; uint32_t java_name_index
	}, ; 263
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 324; uint32_t java_name_index
	}, ; 264
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000bb, ; uint32_t type_token_id
		i32 454; uint32_t java_name_index
	}, ; 265
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 320; uint32_t java_name_index
	}, ; 266
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000282, ; uint32_t type_token_id
		i32 248; uint32_t java_name_index
	}, ; 267
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000eb, ; uint32_t type_token_id
		i32 38; uint32_t java_name_index
	}, ; 268
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 657; uint32_t java_name_index
	}, ; 269
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 526; uint32_t java_name_index
	}, ; 270
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 506; uint32_t java_name_index
	}, ; 271
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000051, ; uint32_t type_token_id
		i32 632; uint32_t java_name_index
	}, ; 272
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000e7, ; uint32_t type_token_id
		i32 35; uint32_t java_name_index
	}, ; 273
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 377; uint32_t java_name_index
	}, ; 274
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002f7, ; uint32_t type_token_id
		i32 319; uint32_t java_name_index
	}, ; 275
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000118, ; uint32_t type_token_id
		i32 63; uint32_t java_name_index
	}, ; 276
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000038, ; uint32_t type_token_id
		i32 612; uint32_t java_name_index
	}, ; 277
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000b4, ; uint32_t type_token_id
		i32 450; uint32_t java_name_index
	}, ; 278
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000e3, ; uint32_t type_token_id
		i32 479; uint32_t java_name_index
	}, ; 279
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000337, ; uint32_t type_token_id
		i32 352; uint32_t java_name_index
	}, ; 280
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 161; uint32_t java_name_index
	}, ; 281
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 515; uint32_t java_name_index
	}, ; 282
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000033, ; uint32_t type_token_id
		i32 570; uint32_t java_name_index
	}, ; 283
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 562; uint32_t java_name_index
	}, ; 284
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002c9, ; uint32_t type_token_id
		i32 289; uint32_t java_name_index
	}, ; 285
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 589; uint32_t java_name_index
	}, ; 286
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200018b, ; uint32_t type_token_id
		i32 137; uint32_t java_name_index
	}, ; 287
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 482; uint32_t java_name_index
	}, ; 288
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000122, ; uint32_t type_token_id
		i32 68; uint32_t java_name_index
	}, ; 289
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000364, ; uint32_t type_token_id
		i32 388; uint32_t java_name_index
	}, ; 290
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200019c, ; uint32_t type_token_id
		i32 141; uint32_t java_name_index
	}, ; 291
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000256, ; uint32_t type_token_id
		i32 215; uint32_t java_name_index
	}, ; 292
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 434; uint32_t java_name_index
	}, ; 293
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 481; uint32_t java_name_index
	}, ; 294
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ce, ; uint32_t type_token_id
		i32 23; uint32_t java_name_index
	}, ; 295
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002d5, ; uint32_t type_token_id
		i32 297; uint32_t java_name_index
	}, ; 296
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000077, ; uint32_t type_token_id
		i32 409; uint32_t java_name_index
	}, ; 297
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000277, ; uint32_t type_token_id
		i32 241; uint32_t java_name_index
	}, ; 298
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000269, ; uint32_t type_token_id
		i32 230; uint32_t java_name_index
	}, ; 299
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 326; uint32_t java_name_index
	}, ; 300
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x02000011, ; uint32_t type_token_id
		i32 593; uint32_t java_name_index
	}, ; 301
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 376; uint32_t java_name_index
	}, ; 302
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 330; uint32_t java_name_index
	}, ; 303
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 555; uint32_t java_name_index
	}, ; 304
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 541; uint32_t java_name_index
	}, ; 305
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000055, ; uint32_t type_token_id
		i32 636; uint32_t java_name_index
	}, ; 306
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200013d, ; uint32_t type_token_id
		i32 89; uint32_t java_name_index
	}, ; 307
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 550; uint32_t java_name_index
	}, ; 308
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000379, ; uint32_t type_token_id
		i32 393; uint32_t java_name_index
	}, ; 309
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 146; uint32_t java_name_index
	}, ; 310
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000271, ; uint32_t type_token_id
		i32 236; uint32_t java_name_index
	}, ; 311
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f6, ; uint32_t type_token_id
		i32 46; uint32_t java_name_index
	}, ; 312
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200008d, ; uint32_t type_token_id
		i32 683; uint32_t java_name_index
	}, ; 313
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200027f, ; uint32_t type_token_id
		i32 246; uint32_t java_name_index
	}, ; 314
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200005f, ; uint32_t type_token_id
		i32 646; uint32_t java_name_index
	}, ; 315
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000077, ; uint32_t type_token_id
		i32 667; uint32_t java_name_index
	}, ; 316
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000135, ; uint32_t type_token_id
		i32 529; uint32_t java_name_index
	}, ; 317
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200012b, ; uint32_t type_token_id
		i32 74; uint32_t java_name_index
	}, ; 318
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 522; uint32_t java_name_index
	}, ; 319
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200007c, ; uint32_t type_token_id
		i32 414; uint32_t java_name_index
	}, ; 320
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x0200001b, ; uint32_t type_token_id
		i32 546; uint32_t java_name_index
	}, ; 321
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 421; uint32_t java_name_index
	}, ; 322
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x0200003e, ; uint32_t type_token_id
		i32 581; uint32_t java_name_index
	}, ; 323
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002dc, ; uint32_t type_token_id
		i32 302; uint32_t java_name_index
	}, ; 324
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x0200003d, ; uint32_t type_token_id
		i32 399; uint32_t java_name_index
	}, ; 325
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200022f, ; uint32_t type_token_id
		i32 200; uint32_t java_name_index
	}, ; 326
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001aa, ; uint32_t type_token_id
		i32 150; uint32_t java_name_index
	}, ; 327
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000133, ; uint32_t type_token_id
		i32 81; uint32_t java_name_index
	}, ; 328
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000af, ; uint32_t type_token_id
		i32 5; uint32_t java_name_index
	}, ; 329
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000117, ; uint32_t type_token_id
		i32 62; uint32_t java_name_index
	}, ; 330
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 445; uint32_t java_name_index
	}, ; 331
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200014f, ; uint32_t type_token_id
		i32 101; uint32_t java_name_index
	}, ; 332
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000de, ; uint32_t type_token_id
		i32 33; uint32_t java_name_index
	}, ; 333
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 614; uint32_t java_name_index
	}, ; 334
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000369, ; uint32_t type_token_id
		i32 392; uint32_t java_name_index
	}, ; 335
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000a1, ; uint32_t type_token_id
		i32 437; uint32_t java_name_index
	}, ; 336
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ee, ; uint32_t type_token_id
		i32 179; uint32_t java_name_index
	}, ; 337
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 294; uint32_t java_name_index
	}, ; 338
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002cb, ; uint32_t type_token_id
		i32 291; uint32_t java_name_index
	}, ; 339
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000074, ; uint32_t type_token_id
		i32 664; uint32_t java_name_index
	}, ; 340
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000076, ; uint32_t type_token_id
		i32 408; uint32_t java_name_index
	}, ; 341
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200019d, ; uint32_t type_token_id
		i32 142; uint32_t java_name_index
	}, ; 342
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200003b, ; uint32_t type_token_id
		i32 615; uint32_t java_name_index
	}, ; 343
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 686; uint32_t java_name_index
	}, ; 344
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 483; uint32_t java_name_index
	}, ; 345
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000161, ; uint32_t type_token_id
		i32 112; uint32_t java_name_index
	}, ; 346
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000097, ; uint32_t type_token_id
		i32 429; uint32_t java_name_index
	}, ; 347
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000ee, ; uint32_t type_token_id
		i32 485; uint32_t java_name_index
	}, ; 348
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000100, ; uint32_t type_token_id
		i32 53; uint32_t java_name_index
	}, ; 349
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000126, ; uint32_t type_token_id
		i32 71; uint32_t java_name_index
	}, ; 350
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 111; uint32_t java_name_index
	}, ; 351
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000048, ; uint32_t type_token_id
		i32 625; uint32_t java_name_index
	}, ; 352
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 671; uint32_t java_name_index
	}, ; 353
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 361; uint32_t java_name_index
	}, ; 354
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001f2, ; uint32_t type_token_id
		i32 182; uint32_t java_name_index
	}, ; 355
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000a3, ; uint32_t type_token_id
		i32 0; uint32_t java_name_index
	}, ; 356
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 424; uint32_t java_name_index
	}, ; 357
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 1; uint32_t java_name_index
	}, ; 358
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ac, ; uint32_t type_token_id
		i32 152; uint32_t java_name_index
	}, ; 359
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200013a, ; uint32_t type_token_id
		i32 533; uint32_t java_name_index
	}, ; 360
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 658; uint32_t java_name_index
	}, ; 361
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 478; uint32_t java_name_index
	}, ; 362
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000345, ; uint32_t type_token_id
		i32 366; uint32_t java_name_index
	}, ; 363
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 681; uint32_t java_name_index
	}, ; 364
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000064, ; uint32_t type_token_id
		i32 651; uint32_t java_name_index
	}, ; 365
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002f4, ; uint32_t type_token_id
		i32 317; uint32_t java_name_index
	}, ; 366
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000050, ; uint32_t type_token_id
		i32 631; uint32_t java_name_index
	}, ; 367
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001e8, ; uint32_t type_token_id
		i32 177; uint32_t java_name_index
	}, ; 368
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 9; uint32_t java_name_index
	}, ; 369
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200033a, ; uint32_t type_token_id
		i32 355; uint32_t java_name_index
	}, ; 370
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 13; uint32_t java_name_index
	}, ; 371
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000155, ; uint32_t type_token_id
		i32 105; uint32_t java_name_index
	}, ; 372
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 340; uint32_t java_name_index
	}, ; 373
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200029c, ; uint32_t type_token_id
		i32 264; uint32_t java_name_index
	}, ; 374
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000099, ; uint32_t type_token_id
		i32 431; uint32_t java_name_index
	}, ; 375
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 521; uint32_t java_name_index
	}, ; 376
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001a1, ; uint32_t type_token_id
		i32 145; uint32_t java_name_index
	}, ; 377
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 60; uint32_t java_name_index
	}, ; 378
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000086, ; uint32_t type_token_id
		i32 677; uint32_t java_name_index
	}, ; 379
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x02000015, ; uint32_t type_token_id
		i32 605; uint32_t java_name_index
	}, ; 380
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200008e, ; uint32_t type_token_id
		i32 684; uint32_t java_name_index
	}, ; 381
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200023f, ; uint32_t type_token_id
		i32 204; uint32_t java_name_index
	}, ; 382
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 168; uint32_t java_name_index
	}, ; 383
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000063, ; uint32_t type_token_id
		i32 650; uint32_t java_name_index
	}, ; 384
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200034d, ; uint32_t type_token_id
		i32 372; uint32_t java_name_index
	}, ; 385
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000349, ; uint32_t type_token_id
		i32 369; uint32_t java_name_index
	}, ; 386
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 345; uint32_t java_name_index
	}, ; 387
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 329; uint32_t java_name_index
	}, ; 388
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000261, ; uint32_t type_token_id
		i32 223; uint32_t java_name_index
	}, ; 389
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 497; uint32_t java_name_index
	}, ; 390
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000362, ; uint32_t type_token_id
		i32 386; uint32_t java_name_index
	}, ; 391
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000170, ; uint32_t type_token_id
		i32 123; uint32_t java_name_index
	}, ; 392
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200012f, ; uint32_t type_token_id
		i32 77; uint32_t java_name_index
	}, ; 393
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200024a, ; uint32_t type_token_id
		i32 206; uint32_t java_name_index
	}, ; 394
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200026c, ; uint32_t type_token_id
		i32 233; uint32_t java_name_index
	}, ; 395
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000018, ; uint32_t type_token_id
		i32 543; uint32_t java_name_index
	}, ; 396
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000019, ; uint32_t type_token_id
		i32 604; uint32_t java_name_index
	}, ; 397
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000005, ; uint32_t type_token_id
		i32 559; uint32_t java_name_index
	}, ; 398
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200033f, ; uint32_t type_token_id
		i32 360; uint32_t java_name_index
	}, ; 399
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000255, ; uint32_t type_token_id
		i32 214; uint32_t java_name_index
	}, ; 400
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000138, ; uint32_t type_token_id
		i32 85; uint32_t java_name_index
	}, ; 401
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000285, ; uint32_t type_token_id
		i32 250; uint32_t java_name_index
	}, ; 402
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200029b, ; uint32_t type_token_id
		i32 263; uint32_t java_name_index
	}, ; 403
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200021f, ; uint32_t type_token_id
		i32 196; uint32_t java_name_index
	}, ; 404
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002c5, ; uint32_t type_token_id
		i32 286; uint32_t java_name_index
	}, ; 405
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002f1, ; uint32_t type_token_id
		i32 314; uint32_t java_name_index
	}, ; 406
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 99; uint32_t java_name_index
	}, ; 407
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002f2, ; uint32_t type_token_id
		i32 315; uint32_t java_name_index
	}, ; 408
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 558; uint32_t java_name_index
	}, ; 409
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 336; uint32_t java_name_index
	}, ; 410
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 496; uint32_t java_name_index
	}, ; 411
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 629; uint32_t java_name_index
	}, ; 412
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 59; uint32_t java_name_index
	}, ; 413
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 442; uint32_t java_name_index
	}, ; 414
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000008, ; uint32_t type_token_id
		i32 553; uint32_t java_name_index
	}, ; 415
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 491; uint32_t java_name_index
	}, ; 416
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 343; uint32_t java_name_index
	}, ; 417
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 56; uint32_t java_name_index
	}, ; 418
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x0200002b, ; uint32_t type_token_id
		i32 691; uint32_t java_name_index
	}, ; 419
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001a9, ; uint32_t type_token_id
		i32 149; uint32_t java_name_index
	}, ; 420
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 107; uint32_t java_name_index
	}, ; 421
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002c8, ; uint32_t type_token_id
		i32 288; uint32_t java_name_index
	}, ; 422
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000268, ; uint32_t type_token_id
		i32 229; uint32_t java_name_index
	}, ; 423
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000249, ; uint32_t type_token_id
		i32 205; uint32_t java_name_index
	}, ; 424
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200035f, ; uint32_t type_token_id
		i32 384; uint32_t java_name_index
	}, ; 425
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000253, ; uint32_t type_token_id
		i32 212; uint32_t java_name_index
	}, ; 426
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 371; uint32_t java_name_index
	}, ; 427
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002c3, ; uint32_t type_token_id
		i32 284; uint32_t java_name_index
	}, ; 428
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 523; uint32_t java_name_index
	}, ; 429
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000086, ; uint32_t type_token_id
		i32 420; uint32_t java_name_index
	}, ; 430
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 447; uint32_t java_name_index
	}, ; 431
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000058, ; uint32_t type_token_id
		i32 639; uint32_t java_name_index
	}, ; 432
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 125; uint32_t java_name_index
	}, ; 433
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 488; uint32_t java_name_index
	}, ; 434
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 701; uint32_t java_name_index
	}, ; 435
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000273, ; uint32_t type_token_id
		i32 238; uint32_t java_name_index
	}, ; 436
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 628; uint32_t java_name_index
	}, ; 437
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 335; uint32_t java_name_index
	}, ; 438
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000264, ; uint32_t type_token_id
		i32 226; uint32_t java_name_index
	}, ; 439
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 129; uint32_t java_name_index
	}, ; 440
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ea, ; uint32_t type_token_id
		i32 178; uint32_t java_name_index
	}, ; 441
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 10; uint32_t java_name_index
	}, ; 442
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000ec, ; uint32_t type_token_id
		i32 484; uint32_t java_name_index
	}, ; 443
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 539; uint32_t java_name_index
	}, ; 444
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002fa, ; uint32_t type_token_id
		i32 321; uint32_t java_name_index
	}, ; 445
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 257; uint32_t java_name_index
	}, ; 446
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 433; uint32_t java_name_index
	}, ; 447
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002c6, ; uint32_t type_token_id
		i32 287; uint32_t java_name_index
	}, ; 448
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000263, ; uint32_t type_token_id
		i32 225; uint32_t java_name_index
	}, ; 449
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200007b, ; uint32_t type_token_id
		i32 413; uint32_t java_name_index
	}, ; 450
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 61; uint32_t java_name_index
	}, ; 451
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002e2, ; uint32_t type_token_id
		i32 306; uint32_t java_name_index
	}, ; 452
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000c4, ; uint32_t type_token_id
		i32 17; uint32_t java_name_index
	}, ; 453
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000cf, ; uint32_t type_token_id
		i32 24; uint32_t java_name_index
	}, ; 454
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200012c, ; uint32_t type_token_id
		i32 75; uint32_t java_name_index
	}, ; 455
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200006a, ; uint32_t type_token_id
		i32 656; uint32_t java_name_index
	}, ; 456
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002e6, ; uint32_t type_token_id
		i32 308; uint32_t java_name_index
	}, ; 457
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000d0, ; uint32_t type_token_id
		i32 467; uint32_t java_name_index
	}, ; 458
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000085, ; uint32_t type_token_id
		i32 676; uint32_t java_name_index
	}, ; 459
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000347, ; uint32_t type_token_id
		i32 368; uint32_t java_name_index
	}, ; 460
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000259, ; uint32_t type_token_id
		i32 216; uint32_t java_name_index
	}, ; 461
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000358, ; uint32_t type_token_id
		i32 378; uint32_t java_name_index
	}, ; 462
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000039, ; uint32_t type_token_id
		i32 398; uint32_t java_name_index
	}, ; 463
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002bf, ; uint32_t type_token_id
		i32 281; uint32_t java_name_index
	}, ; 464
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002e9, ; uint32_t type_token_id
		i32 310; uint32_t java_name_index
	}, ; 465
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 489; uint32_t java_name_index
	}, ; 466
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000035, ; uint32_t type_token_id
		i32 571; uint32_t java_name_index
	}, ; 467
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000041, ; uint32_t type_token_id
		i32 400; uint32_t java_name_index
	}, ; 468
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000208, ; uint32_t type_token_id
		i32 195; uint32_t java_name_index
	}, ; 469
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002df, ; uint32_t type_token_id
		i32 304; uint32_t java_name_index
	}, ; 470
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000c0, ; uint32_t type_token_id
		i32 457; uint32_t java_name_index
	}, ; 471
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000341, ; uint32_t type_token_id
		i32 362; uint32_t java_name_index
	}, ; 472
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000008, ; uint32_t type_token_id
		i32 597; uint32_t java_name_index
	}, ; 473
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000040, ; uint32_t type_token_id
		i32 583; uint32_t java_name_index
	}, ; 474
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 422; uint32_t java_name_index
	}, ; 475
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200033e, ; uint32_t type_token_id
		i32 359; uint32_t java_name_index
	}, ; 476
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 191; uint32_t java_name_index
	}, ; 477
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000082, ; uint32_t type_token_id
		i32 418; uint32_t java_name_index
	}, ; 478
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 556; uint32_t java_name_index
	}, ; 479
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000133, ; uint32_t type_token_id
		i32 527; uint32_t java_name_index
	}, ; 480
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000124, ; uint32_t type_token_id
		i32 517; uint32_t java_name_index
	}, ; 481
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000177, ; uint32_t type_token_id
		i32 126; uint32_t java_name_index
	}, ; 482
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000b2, ; uint32_t type_token_id
		i32 448; uint32_t java_name_index
	}, ; 483
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200026b, ; uint32_t type_token_id
		i32 232; uint32_t java_name_index
	}, ; 484
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000009, ; uint32_t type_token_id
		i32 561; uint32_t java_name_index
	}, ; 485
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200018f, ; uint32_t type_token_id
		i32 139; uint32_t java_name_index
	}, ; 486
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200025f, ; uint32_t type_token_id
		i32 221; uint32_t java_name_index
	}, ; 487
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000054, ; uint32_t type_token_id
		i32 635; uint32_t java_name_index
	}, ; 488
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001f8, ; uint32_t type_token_id
		i32 185; uint32_t java_name_index
	}, ; 489
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 21; uint32_t java_name_index
	}, ; 490
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000d4, ; uint32_t type_token_id
		i32 28; uint32_t java_name_index
	}, ; 491
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 423; uint32_t java_name_index
	}, ; 492
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000123, ; uint32_t type_token_id
		i32 69; uint32_t java_name_index
	}, ; 493
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000298, ; uint32_t type_token_id
		i32 261; uint32_t java_name_index
	}, ; 494
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000031, ; uint32_t type_token_id
		i32 396; uint32_t java_name_index
	}, ; 495
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 690; uint32_t java_name_index
	}, ; 496
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200010b, ; uint32_t type_token_id
		i32 502; uint32_t java_name_index
	}, ; 497
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002b9, ; uint32_t type_token_id
		i32 279; uint32_t java_name_index
	}, ; 498
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000b3, ; uint32_t type_token_id
		i32 449; uint32_t java_name_index
	}, ; 499
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 415; uint32_t java_name_index
	}, ; 500
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001a0, ; uint32_t type_token_id
		i32 144; uint32_t java_name_index
	}, ; 501
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000019, ; uint32_t type_token_id
		i32 544; uint32_t java_name_index
	}, ; 502
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 563; uint32_t java_name_index
	}, ; 503
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000074, ; uint32_t type_token_id
		i32 406; uint32_t java_name_index
	}, ; 504
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000178, ; uint32_t type_token_id
		i32 127; uint32_t java_name_index
	}, ; 505
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000126, ; uint32_t type_token_id
		i32 519; uint32_t java_name_index
	}, ; 506
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000f0, ; uint32_t type_token_id
		i32 486; uint32_t java_name_index
	}, ; 507
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 12; uint32_t java_name_index
	}, ; 508
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 535; uint32_t java_name_index
	}, ; 509
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000018, ; uint32_t type_token_id
		i32 603; uint32_t java_name_index
	}, ; 510
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000076, ; uint32_t type_token_id
		i32 666; uint32_t java_name_index
	}, ; 511
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200014e, ; uint32_t type_token_id
		i32 100; uint32_t java_name_index
	}, ; 512
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200011a, ; uint32_t type_token_id
		i32 64; uint32_t java_name_index
	}, ; 513
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000009, ; uint32_t type_token_id
		i32 598; uint32_t java_name_index
	}, ; 514
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200016c, ; uint32_t type_token_id
		i32 121; uint32_t java_name_index
	}, ; 515
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000069, ; uint32_t type_token_id
		i32 655; uint32_t java_name_index
	}, ; 516
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x02000010, ; uint32_t type_token_id
		i32 592; uint32_t java_name_index
	}, ; 517
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000073, ; uint32_t type_token_id
		i32 663; uint32_t java_name_index
	}, ; 518
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000017, ; uint32_t type_token_id
		i32 602; uint32_t java_name_index
	}, ; 519
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000343, ; uint32_t type_token_id
		i32 364; uint32_t java_name_index
	}, ; 520
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200025e, ; uint32_t type_token_id
		i32 220; uint32_t java_name_index
	}, ; 521
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200033c, ; uint32_t type_token_id
		i32 357; uint32_t java_name_index
	}, ; 522
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 428; uint32_t java_name_index
	}, ; 523
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000a9, ; uint32_t type_token_id
		i32 443; uint32_t java_name_index
	}, ; 524
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000162, ; uint32_t type_token_id
		i32 113; uint32_t java_name_index
	}, ; 525
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 446; uint32_t java_name_index
	}, ; 526
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200009f, ; uint32_t type_token_id
		i32 435; uint32_t java_name_index
	}, ; 527
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000df, ; uint32_t type_token_id
		i32 476; uint32_t java_name_index
	}, ; 528
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000254, ; uint32_t type_token_id
		i32 213; uint32_t java_name_index
	}, ; 529
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200016e, ; uint32_t type_token_id
		i32 122; uint32_t java_name_index
	}, ; 530
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 459; uint32_t java_name_index
	}, ; 531
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 164; uint32_t java_name_index
	}, ; 532
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200034a, ; uint32_t type_token_id
		i32 370; uint32_t java_name_index
	}, ; 533
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 170; uint32_t java_name_index
	}, ; 534
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000fa, ; uint32_t type_token_id
		i32 492; uint32_t java_name_index
	}, ; 535
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000c7, ; uint32_t type_token_id
		i32 19; uint32_t java_name_index
	}, ; 536
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 652; uint32_t java_name_index
	}, ; 537
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000139, ; uint32_t type_token_id
		i32 532; uint32_t java_name_index
	}, ; 538
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200034f, ; uint32_t type_token_id
		i32 374; uint32_t java_name_index
	}, ; 539
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000274, ; uint32_t type_token_id
		i32 239; uint32_t java_name_index
	}, ; 540
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000132, ; uint32_t type_token_id
		i32 80; uint32_t java_name_index
	}, ; 541
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 234; uint32_t java_name_index
	}, ; 542
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000131, ; uint32_t type_token_id
		i32 79; uint32_t java_name_index
	}, ; 543
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000e0, ; uint32_t type_token_id
		i32 477; uint32_t java_name_index
	}, ; 544
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000112, ; uint32_t type_token_id
		i32 507; uint32_t java_name_index
	}, ; 545
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000284, ; uint32_t type_token_id
		i32 249; uint32_t java_name_index
	}, ; 546
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000096, ; uint32_t type_token_id
		i32 572; uint32_t java_name_index
	}, ; 547
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 331; uint32_t java_name_index
	}, ; 548
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000da, ; uint32_t type_token_id
		i32 31; uint32_t java_name_index
	}, ; 549
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200024f, ; uint32_t type_token_id
		i32 210; uint32_t java_name_index
	}, ; 550
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 511; uint32_t java_name_index
	}, ; 551
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000f1, ; uint32_t type_token_id
		i32 487; uint32_t java_name_index
	}, ; 552
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f7, ; uint32_t type_token_id
		i32 47; uint32_t java_name_index
	}, ; 553
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x0200003f, ; uint32_t type_token_id
		i32 582; uint32_t java_name_index
	}, ; 554
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000335, ; uint32_t type_token_id
		i32 351; uint32_t java_name_index
	}, ; 555
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000224, ; uint32_t type_token_id
		i32 198; uint32_t java_name_index
	}, ; 556
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002eb, ; uint32_t type_token_id
		i32 311; uint32_t java_name_index
	}, ; 557
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ae, ; uint32_t type_token_id
		i32 273; uint32_t java_name_index
	}, ; 558
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 130; uint32_t java_name_index
	}, ; 559
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 167; uint32_t java_name_index
	}, ; 560
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 337; uint32_t java_name_index
	}, ; 561
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ab, ; uint32_t type_token_id
		i32 270; uint32_t java_name_index
	}, ; 562
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001f5, ; uint32_t type_token_id
		i32 184; uint32_t java_name_index
	}, ; 563
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 549; uint32_t java_name_index
	}, ; 564
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 513; uint32_t java_name_index
	}, ; 565
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000a3, ; uint32_t type_token_id
		i32 439; uint32_t java_name_index
	}, ; 566
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000053, ; uint32_t type_token_id
		i32 634; uint32_t java_name_index
	}, ; 567
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 162; uint32_t java_name_index
	}, ; 568
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000179, ; uint32_t type_token_id
		i32 128; uint32_t java_name_index
	}, ; 569
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 427; uint32_t java_name_index
	}, ; 570
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200016a, ; uint32_t type_token_id
		i32 119; uint32_t java_name_index
	}, ; 571
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 599; uint32_t java_name_index
	}, ; 572
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000035, ; uint32_t type_token_id
		i32 609; uint32_t java_name_index
	}, ; 573
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000089, ; uint32_t type_token_id
		i32 680; uint32_t java_name_index
	}, ; 574
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ce, ; uint32_t type_token_id
		i32 293; uint32_t java_name_index
	}, ; 575
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000186, ; uint32_t type_token_id
		i32 135; uint32_t java_name_index
	}, ; 576
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200026f, ; uint32_t type_token_id
		i32 235; uint32_t java_name_index
	}, ; 577
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000032, ; uint32_t type_token_id
		i32 606; uint32_t java_name_index
	}, ; 578
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200033d, ; uint32_t type_token_id
		i32 358; uint32_t java_name_index
	}, ; 579
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002b4, ; uint32_t type_token_id
		i32 275; uint32_t java_name_index
	}, ; 580
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000098, ; uint32_t type_token_id
		i32 430; uint32_t java_name_index
	}, ; 581
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 108; uint32_t java_name_index
	}, ; 582
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 510; uint32_t java_name_index
	}, ; 583
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200003d, ; uint32_t type_token_id
		i32 617; uint32_t java_name_index
	}, ; 584
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000049, ; uint32_t type_token_id
		i32 402; uint32_t java_name_index
	}, ; 585
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 534; uint32_t java_name_index
	}, ; 586
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 699; uint32_t java_name_index
	}, ; 587
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x02000039, ; uint32_t type_token_id
		i32 700; uint32_t java_name_index
	}, ; 588
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x0200001a, ; uint32_t type_token_id
		i32 545; uint32_t java_name_index
	}, ; 589
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 547; uint32_t java_name_index
	}, ; 590
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200016b, ; uint32_t type_token_id
		i32 120; uint32_t java_name_index
	}, ; 591
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200013f, ; uint32_t type_token_id
		i32 91; uint32_t java_name_index
	}, ; 592
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ab, ; uint32_t type_token_id
		i32 151; uint32_t java_name_index
	}, ; 593
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200027b, ; uint32_t type_token_id
		i32 244; uint32_t java_name_index
	}, ; 594
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 426; uint32_t java_name_index
	}, ; 595
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f9, ; uint32_t type_token_id
		i32 48; uint32_t java_name_index
	}, ; 596
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000169, ; uint32_t type_token_id
		i32 118; uint32_t java_name_index
	}, ; 597
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 348; uint32_t java_name_index
	}, ; 598
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000036, ; uint32_t type_token_id
		i32 573; uint32_t java_name_index
	}, ; 599
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 695; uint32_t java_name_index
	}, ; 600
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000060, ; uint32_t type_token_id
		i32 647; uint32_t java_name_index
	}, ; 601
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000287, ; uint32_t type_token_id
		i32 252; uint32_t java_name_index
	}, ; 602
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000d3, ; uint32_t type_token_id
		i32 469; uint32_t java_name_index
	}, ; 603
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 516; uint32_t java_name_index
	}, ; 604
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x0200003b, ; uint32_t type_token_id
		i32 578; uint32_t java_name_index
	}, ; 605
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000365, ; uint32_t type_token_id
		i32 389; uint32_t java_name_index
	}, ; 606
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 11; uint32_t java_name_index
	}, ; 607
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001b3, ; uint32_t type_token_id
		i32 156; uint32_t java_name_index
	}, ; 608
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x02000003, ; uint32_t type_token_id
		i32 585; uint32_t java_name_index
	}, ; 609
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000262, ; uint32_t type_token_id
		i32 224; uint32_t java_name_index
	}, ; 610
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000200, ; uint32_t type_token_id
		i32 190; uint32_t java_name_index
	}, ; 611
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 394; uint32_t java_name_index
	}, ; 612
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200010e, ; uint32_t type_token_id
		i32 505; uint32_t java_name_index
	}, ; 613
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000038, ; uint32_t type_token_id
		i32 575; uint32_t java_name_index
	}, ; 614
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 158; uint32_t java_name_index
	}, ; 615
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 339; uint32_t java_name_index
	}, ; 616
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200035e, ; uint32_t type_token_id
		i32 383; uint32_t java_name_index
	}, ; 617
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000141, ; uint32_t type_token_id
		i32 538; uint32_t java_name_index
	}, ; 618
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002b8, ; uint32_t type_token_id
		i32 278; uint32_t java_name_index
	}, ; 619
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200005a, ; uint32_t type_token_id
		i32 641; uint32_t java_name_index
	}, ; 620
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ed, ; uint32_t type_token_id
		i32 312; uint32_t java_name_index
	}, ; 621
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 22; uint32_t java_name_index
	}, ; 622
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002d6, ; uint32_t type_token_id
		i32 298; uint32_t java_name_index
	}, ; 623
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000fe, ; uint32_t type_token_id
		i32 51; uint32_t java_name_index
	}, ; 624
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ff, ; uint32_t type_token_id
		i32 52; uint32_t java_name_index
	}, ; 625
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 349; uint32_t java_name_index
	}, ; 626
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 341; uint32_t java_name_index
	}, ; 627
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000075, ; uint32_t type_token_id
		i32 407; uint32_t java_name_index
	}, ; 628
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200010a, ; uint32_t type_token_id
		i32 501; uint32_t java_name_index
	}, ; 629
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f0, ; uint32_t type_token_id
		i32 41; uint32_t java_name_index
	}, ; 630
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 58; uint32_t java_name_index
	}, ; 631
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002d7, ; uint32_t type_token_id
		i32 299; uint32_t java_name_index
	}, ; 632
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000095, ; uint32_t type_token_id
		i32 405; uint32_t java_name_index
	}, ; 633
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 32; uint32_t java_name_index
	}, ; 634
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 498; uint32_t java_name_index
	}, ; 635
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002a0, ; uint32_t type_token_id
		i32 265; uint32_t java_name_index
	}, ; 636
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000295, ; uint32_t type_token_id
		i32 258; uint32_t java_name_index
	}, ; 637
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 138; uint32_t java_name_index
	}, ; 638
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000079, ; uint32_t type_token_id
		i32 669; uint32_t java_name_index
	}, ; 639
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000296, ; uint32_t type_token_id
		i32 259; uint32_t java_name_index
	}, ; 640
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200012e, ; uint32_t type_token_id
		i32 524; uint32_t java_name_index
	}, ; 641
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000203, ; uint32_t type_token_id
		i32 192; uint32_t java_name_index
	}, ; 642
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 143; uint32_t java_name_index
	}, ; 643
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 673; uint32_t java_name_index
	}, ; 644
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 499; uint32_t java_name_index
	}, ; 645
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000342, ; uint32_t type_token_id
		i32 363; uint32_t java_name_index
	}, ; 646
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000130, ; uint32_t type_token_id
		i32 78; uint32_t java_name_index
	}, ; 647
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002e0, ; uint32_t type_token_id
		i32 305; uint32_t java_name_index
	}, ; 648
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000a0, ; uint32_t type_token_id
		i32 436; uint32_t java_name_index
	}, ; 649
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 256; uint32_t java_name_index
	}, ; 650
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ef, ; uint32_t type_token_id
		i32 313; uint32_t java_name_index
	}, ; 651
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 8; uint32_t java_name_index
	}, ; 652
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 325; uint32_t java_name_index
	}, ; 653
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002f3, ; uint32_t type_token_id
		i32 316; uint32_t java_name_index
	}, ; 654
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000036, ; uint32_t type_token_id
		i32 610; uint32_t java_name_index
	}, ; 655
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000182, ; uint32_t type_token_id
		i32 133; uint32_t java_name_index
	}, ; 656
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 462; uint32_t java_name_index
	}, ; 657
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f1, ; uint32_t type_token_id
		i32 42; uint32_t java_name_index
	}, ; 658
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200035a, ; uint32_t type_token_id
		i32 380; uint32_t java_name_index
	}, ; 659
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000d0, ; uint32_t type_token_id
		i32 25; uint32_t java_name_index
	}, ; 660
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000315, ; uint32_t type_token_id
		i32 334; uint32_t java_name_index
	}, ; 661
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 55; uint32_t java_name_index
	}, ; 662
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000bc, ; uint32_t type_token_id
		i32 455; uint32_t java_name_index
	}, ; 663
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000140, ; uint32_t type_token_id
		i32 537; uint32_t java_name_index
	}, ; 664
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000125, ; uint32_t type_token_id
		i32 518; uint32_t java_name_index
	}, ; 665
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 197; uint32_t java_name_index
	}, ; 666
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000019, ; uint32_t type_token_id
		i32 560; uint32_t java_name_index
	}, ; 667
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ca, ; uint32_t type_token_id
		i32 290; uint32_t java_name_index
	}, ; 668
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000103, ; uint32_t type_token_id
		i32 54; uint32_t java_name_index
	}, ; 669
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000174, ; uint32_t type_token_id
		i32 124; uint32_t java_name_index
	}, ; 670
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002b7, ; uint32_t type_token_id
		i32 277; uint32_t java_name_index
	}, ; 671
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000204, ; uint32_t type_token_id
		i32 193; uint32_t java_name_index
	}, ; 672
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000059, ; uint32_t type_token_id
		i32 640; uint32_t java_name_index
	}, ; 673
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 493; uint32_t java_name_index
	}, ; 674
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 688; uint32_t java_name_index
	}, ; 675
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 624; uint32_t java_name_index
	}, ; 676
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 616; uint32_t java_name_index
	}, ; 677
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 347; uint32_t java_name_index
	}, ; 678
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200013f, ; uint32_t type_token_id
		i32 536; uint32_t java_name_index
	}, ; 679
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200014b, ; uint32_t type_token_id
		i32 540; uint32_t java_name_index
	}, ; 680
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x020000ff, ; uint32_t type_token_id
		i32 495; uint32_t java_name_index
	}, ; 681
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002d8, ; uint32_t type_token_id
		i32 300; uint32_t java_name_index
	}, ; 682
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002fd, ; uint32_t type_token_id
		i32 323; uint32_t java_name_index
	}, ; 683
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000344, ; uint32_t type_token_id
		i32 365; uint32_t java_name_index
	}, ; 684
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200025c, ; uint32_t type_token_id
		i32 219; uint32_t java_name_index
	}, ; 685
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 470; uint32_t java_name_index
	}, ; 686
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000134, ; uint32_t type_token_id
		i32 528; uint32_t java_name_index
	}, ; 687
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ab, ; uint32_t type_token_id
		i32 3; uint32_t java_name_index
	}, ; 688
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000233, ; uint32_t type_token_id
		i32 203; uint32_t java_name_index
	}, ; 689
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 419; uint32_t java_name_index
	}, ; 690
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 381; uint32_t java_name_index
	}, ; 691
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000072, ; uint32_t type_token_id
		i32 662; uint32_t java_name_index
	}, ; 692
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 95; uint32_t java_name_index
	}, ; 693
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 30; uint32_t java_name_index
	}, ; 694
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001fb, ; uint32_t type_token_id
		i32 187; uint32_t java_name_index
	}, ; 695
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000034, ; uint32_t type_token_id
		i32 608; uint32_t java_name_index
	}, ; 696
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x02000034, ; uint32_t type_token_id
		i32 697; uint32_t java_name_index
	}, ; 697
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f2, ; uint32_t type_token_id
		i32 43; uint32_t java_name_index
	}, ; 698
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 451; uint32_t java_name_index
	}, ; 699
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000128, ; uint32_t type_token_id
		i32 72; uint32_t java_name_index
	}, ; 700
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 296; uint32_t java_name_index
	} ; 701
], align 4

; Java type names
@java_type_names = dso_local local_unnamed_addr constant [702 x ptr] [
	ptr @.tmr.0, ; 0 ('xamarin/android/net/ServerCertificateCustomValidator_TrustManager')
	ptr @.tmr.1, ; 1 ('xamarin/android/net/ServerCertificateCustomValidator_TrustManager_FakeSSLSession')
	ptr @.tmr.2, ; 2 ('xamarin/android/net/ServerCertificateCustomValidator_AlwaysAcceptingHostnameVerifier')
	ptr @.tmr.3, ; 3 ('javax/security/cert/Certificate')
	ptr @.tmr.4, ; 4 ('javax/security/cert/X509Certificate')
	ptr @.tmr.5, ; 5 ('javax/security/auth/Subject')
	ptr @.tmr.6, ; 6 ('javax/net/SocketFactory')
	ptr @.tmr.7, ; 7 ('javax/net/ssl/HttpsURLConnection')
	ptr @.tmr.8, ; 8 ('javax/net/ssl/HostnameVerifier')
	ptr @.tmr.9, ; 9 ('javax/net/ssl/KeyManager')
	ptr @.tmr.10, ; 10 ('javax/net/ssl/SSLSession')
	ptr @.tmr.11, ; 11 ('javax/net/ssl/SSLSessionContext')
	ptr @.tmr.12, ; 12 ('javax/net/ssl/TrustManager')
	ptr @.tmr.13, ; 13 ('javax/net/ssl/X509TrustManager')
	ptr @.tmr.14, ; 14 ('javax/net/ssl/KeyManagerFactory')
	ptr @.tmr.15, ; 15 ('javax/net/ssl/SSLContext')
	ptr @.tmr.16, ; 16 ('javax/net/ssl/SSLEngine')
	ptr @.tmr.17, ; 17 ('javax/net/ssl/SSLSocketFactory')
	ptr @.tmr.18, ; 18 ('javax/net/ssl/TrustManagerFactory')
	ptr @.tmr.19, ; 19 ('javax/net/ssl/X509ExtendedTrustManager')
	ptr @.tmr.20, ; 20 ('android/window/InputTransferToken')
	ptr @.tmr.21, ; 21 ('android/window/OnBackInvokedCallback')
	ptr @.tmr.22, ; 22 ('android/window/OnBackInvokedDispatcher')
	ptr @.tmr.23, ; 23 ('android/window/TrustedPresentationThresholds')
	ptr @.tmr.24, ; 24 ('android/provider/Settings')
	ptr @.tmr.25, ; 25 ('android/provider/Settings$NameValueTable')
	ptr @.tmr.26, ; 26 ('android/provider/Settings$System')
	ptr @.tmr.27, ; 27 ('android/database/DataSetObserver')
	ptr @.tmr.28, ; 28 ('android/widget/AbsListView')
	ptr @.tmr.29, ; 29 ('android/widget/AdapterView')
	ptr @.tmr.30, ; 30 ('android/widget/AdapterView$OnItemClickListener')
	ptr @.tmr.31, ; 31 ('mono/android/widget/AdapterView_OnItemClickListenerImplementor')
	ptr @.tmr.32, ; 32 ('android/widget/AdapterView$OnItemLongClickListener')
	ptr @.tmr.33, ; 33 ('mono/android/widget/AdapterView_OnItemLongClickListenerImplementor')
	ptr @.tmr.34, ; 34 ('android/widget/TextView')
	ptr @.tmr.35, ; 35 ('android/widget/BaseAdapter')
	ptr @.tmr.36, ; 36 ('android/widget/EditText')
	ptr @.tmr.37, ; 37 ('android/widget/FrameLayout')
	ptr @.tmr.38, ; 38 ('android/widget/FrameLayout$LayoutParams')
	ptr @.tmr.39, ; 39 ('android/widget/Adapter')
	ptr @.tmr.40, ; 40 ('android/widget/ListAdapter')
	ptr @.tmr.41, ; 41 ('android/widget/ImageView')
	ptr @.tmr.42, ; 42 ('android/widget/LinearLayout')
	ptr @.tmr.43, ; 43 ('android/widget/LinearLayout$LayoutParams')
	ptr @.tmr.44, ; 44 ('android/widget/ListView')
	ptr @.tmr.45, ; 45 ('android/widget/ScrollView')
	ptr @.tmr.46, ; 46 ('android/widget/Space')
	ptr @.tmr.47, ; 47 ('android/util/Log')
	ptr @.tmr.48, ; 48 ('android/util/DisplayMetrics')
	ptr @.tmr.49, ; 49 ('android/util/AttributeSet')
	ptr @.tmr.50, ; 50 ('android/util/Pair')
	ptr @.tmr.51, ; 51 ('android/util/Rational')
	ptr @.tmr.52, ; 52 ('android/util/SparseArray')
	ptr @.tmr.53, ; 53 ('android/text/ClipboardManager')
	ptr @.tmr.54, ; 54 ('mono/android/text/TextWatcherImplementor')
	ptr @.tmr.55, ; 55 ('android/text/Editable')
	ptr @.tmr.56, ; 56 ('android/text/GetChars')
	ptr @.tmr.57, ; 57 ('android/text/InputFilter')
	ptr @.tmr.58, ; 58 ('android/text/NoCopySpan')
	ptr @.tmr.59, ; 59 ('android/text/Spannable')
	ptr @.tmr.60, ; 60 ('android/text/Spanned')
	ptr @.tmr.61, ; 61 ('android/text/TextWatcher')
	ptr @.tmr.62, ; 62 ('android/text/Layout')
	ptr @.tmr.63, ; 63 ('android/text/Layout$Alignment')
	ptr @.tmr.64, ; 64 ('android/text/SpannableString')
	ptr @.tmr.65, ; 65 ('android/text/SpannableStringBuilder')
	ptr @.tmr.66, ; 66 ('android/text/SpannableStringInternal')
	ptr @.tmr.67, ; 67 ('android/text/TextPaint')
	ptr @.tmr.68, ; 68 ('android/text/TextUtils')
	ptr @.tmr.69, ; 69 ('android/text/TextUtils$TruncateAt')
	ptr @.tmr.70, ; 70 ('android/text/style/CharacterStyle')
	ptr @.tmr.71, ; 71 ('android/text/style/ClickableSpan')
	ptr @.tmr.72, ; 72 ('android/text/style/ForegroundColorSpan')
	ptr @.tmr.73, ; 73 ('android/text/style/MetricAffectingSpan')
	ptr @.tmr.74, ; 74 ('android/text/style/StyleSpan')
	ptr @.tmr.75, ; 75 ('android/text/method/BaseMovementMethod')
	ptr @.tmr.76, ; 76 ('android/text/method/MovementMethod')
	ptr @.tmr.77, ; 77 ('android/text/method/LinkMovementMethod')
	ptr @.tmr.78, ; 78 ('android/text/method/ScrollingMovementMethod')
	ptr @.tmr.79, ; 79 ('android/opengl/EGL14')
	ptr @.tmr.80, ; 80 ('android/opengl/EGLConfig')
	ptr @.tmr.81, ; 81 ('android/opengl/EGLContext')
	ptr @.tmr.82, ; 82 ('android/opengl/EGLDisplay')
	ptr @.tmr.83, ; 83 ('android/opengl/EGLObjectHandle')
	ptr @.tmr.84, ; 84 ('android/opengl/EGLSurface')
	ptr @.tmr.85, ; 85 ('android/opengl/GLES10')
	ptr @.tmr.86, ; 86 ('android/opengl/GLES20')
	ptr @.tmr.87, ; 87 ('android/os/Handler')
	ptr @.tmr.88, ; 88 ('android/os/Handler$Callback')
	ptr @.tmr.89, ; 89 ('android/os/Message')
	ptr @.tmr.90, ; 90 ('android/os/BaseBundle')
	ptr @.tmr.91, ; 91 ('android/os/Build')
	ptr @.tmr.92, ; 92 ('android/os/Build$VERSION')
	ptr @.tmr.93, ; 93 ('android/os/Bundle')
	ptr @.tmr.94, ; 94 ('android/os/CancellationSignal')
	ptr @.tmr.95, ; 95 ('android/os/IBinder$DeathRecipient')
	ptr @.tmr.96, ; 96 ('android/os/IBinder')
	ptr @.tmr.97, ; 97 ('android/os/IBinder$FrozenStateChangeCallback')
	ptr @.tmr.98, ; 98 ('android/os/IInterface')
	ptr @.tmr.99, ; 99 ('android/os/Parcelable$Creator')
	ptr @.tmr.100, ; 100 ('android/os/Looper')
	ptr @.tmr.101, ; 101 ('android/os/Parcel')
	ptr @.tmr.102, ; 102 ('android/os/PersistableBundle')
	ptr @.tmr.103, ; 103 ('android/media/AudioManager')
	ptr @.tmr.104, ; 104 ('android/media/AudioTrack')
	ptr @.tmr.105, ; 105 ('android/media/MediaMetadataRetriever')
	ptr @.tmr.106, ; 106 ('android/media/MediaPlayer')
	ptr @.tmr.107, ; 107 ('android/media/MediaPlayer$OnBufferingUpdateListener')
	ptr @.tmr.108, ; 108 ('android/media/MediaPlayer$OnCompletionListener')
	ptr @.tmr.109, ; 109 ('android/media/MediaPlayer$OnErrorListener')
	ptr @.tmr.110, ; 110 ('android/media/MediaPlayer$OnInfoListener')
	ptr @.tmr.111, ; 111 ('android/media/MediaPlayer$OnPreparedListener')
	ptr @.tmr.112, ; 112 ('android/media/AudioAttributes')
	ptr @.tmr.113, ; 113 ('android/media/AudioAttributes$Builder')
	ptr @.tmr.114, ; 114 ('android/media/AudioDeviceInfo')
	ptr @.tmr.115, ; 115 ('android/media/MediaCodec')
	ptr @.tmr.116, ; 116 ('android/media/MediaCodec$BufferInfo')
	ptr @.tmr.117, ; 117 ('android/media/MediaCodec$CryptoInfo')
	ptr @.tmr.118, ; 118 ('android/media/MediaCodecInfo')
	ptr @.tmr.119, ; 119 ('android/media/MediaCodecInfo$CodecCapabilities')
	ptr @.tmr.120, ; 120 ('android/media/MediaCodecInfo$CodecProfileLevel')
	ptr @.tmr.121, ; 121 ('android/media/MediaCodecList')
	ptr @.tmr.122, ; 122 ('android/media/MediaCrypto')
	ptr @.tmr.123, ; 123 ('android/media/MediaFormat')
	ptr @.tmr.124, ; 124 ('android/media/metrics/LogSessionId')
	ptr @.tmr.125, ; 125 ('android/animation/TimeInterpolator')
	ptr @.tmr.126, ; 126 ('android/view/WindowManager$LayoutParams')
	ptr @.tmr.127, ; 127 ('android/view/View')
	ptr @.tmr.128, ; 128 ('android/view/View$MeasureSpec')
	ptr @.tmr.129, ; 129 ('android/view/View$OnAttachStateChangeListener')
	ptr @.tmr.130, ; 130 ('android/view/View$OnClickListener')
	ptr @.tmr.131, ; 131 ('mono/android/view/View_OnClickListenerImplementor')
	ptr @.tmr.132, ; 132 ('android/view/View$OnFocusChangeListener')
	ptr @.tmr.133, ; 133 ('mono/android/view/View_OnFocusChangeListenerImplementor')
	ptr @.tmr.134, ; 134 ('android/view/View$OnLayoutChangeListener')
	ptr @.tmr.135, ; 135 ('mono/android/view/View_OnLayoutChangeListenerImplementor')
	ptr @.tmr.136, ; 136 ('android/view/View$OnLongClickListener')
	ptr @.tmr.137, ; 137 ('mono/android/view/View_OnLongClickListenerImplementor')
	ptr @.tmr.138, ; 138 ('android/view/View$OnTouchListener')
	ptr @.tmr.139, ; 139 ('mono/android/view/View_OnTouchListenerImplementor')
	ptr @.tmr.140, ; 140 ('android/view/KeyEvent')
	ptr @.tmr.141, ; 141 ('android/view/MotionEvent')
	ptr @.tmr.142, ; 142 ('android/view/ViewTreeObserver')
	ptr @.tmr.143, ; 143 ('android/view/ViewTreeObserver$OnGlobalLayoutListener')
	ptr @.tmr.144, ; 144 ('android/view/Window')
	ptr @.tmr.145, ; 145 ('android/view/ActionMode')
	ptr @.tmr.146, ; 146 ('android/view/ActionMode$Callback')
	ptr @.tmr.147, ; 147 ('android/view/ActionProvider')
	ptr @.tmr.148, ; 148 ('android/view/Choreographer')
	ptr @.tmr.149, ; 149 ('android/view/ContextThemeWrapper')
	ptr @.tmr.150, ; 150 ('android/view/Display')
	ptr @.tmr.151, ; 151 ('android/view/Display$HdrCapabilities')
	ptr @.tmr.152, ; 152 ('android/view/Display$Mode')
	ptr @.tmr.153, ; 153 ('android/view/DisplayCutout')
	ptr @.tmr.154, ; 154 ('android/view/GestureDetector')
	ptr @.tmr.155, ; 155 ('android/view/GestureDetector$OnGestureListener')
	ptr @.tmr.156, ; 156 ('android/view/GestureDetector$SimpleOnGestureListener')
	ptr @.tmr.157, ; 157 ('android/view/ContextMenu$ContextMenuInfo')
	ptr @.tmr.158, ; 158 ('android/view/ContextMenu')
	ptr @.tmr.159, ; 159 ('android/view/Menu')
	ptr @.tmr.160, ; 160 ('android/view/MenuItem$OnActionExpandListener')
	ptr @.tmr.161, ; 161 ('android/view/MenuItem$OnMenuItemClickListener')
	ptr @.tmr.162, ; 162 ('android/view/MenuItem')
	ptr @.tmr.163, ; 163 ('android/view/InputEvent')
	ptr @.tmr.164, ; 164 ('android/view/SubMenu')
	ptr @.tmr.165, ; 165 ('android/view/SurfaceControlInputReceiver')
	ptr @.tmr.166, ; 166 ('android/view/SurfaceHolder$Callback')
	ptr @.tmr.167, ; 167 ('android/view/SurfaceHolder')
	ptr @.tmr.168, ; 168 ('android/view/ViewManager')
	ptr @.tmr.169, ; 169 ('android/view/ViewParent')
	ptr @.tmr.170, ; 170 ('android/view/WindowInsetsAnimationController')
	ptr @.tmr.171, ; 171 ('android/view/WindowInsetsAnimationControlListener')
	ptr @.tmr.172, ; 172 ('android/view/WindowInsetsController')
	ptr @.tmr.173, ; 173 ('android/view/WindowInsetsController$OnControllableInsetsChangedListener')
	ptr @.tmr.174, ; 174 ('android/view/WindowManager')
	ptr @.tmr.175, ; 175 ('android/view/RoundedCorner')
	ptr @.tmr.176, ; 176 ('android/view/Surface')
	ptr @.tmr.177, ; 177 ('android/view/SurfaceControl')
	ptr @.tmr.178, ; 178 ('android/view/SurfaceView')
	ptr @.tmr.179, ; 179 ('android/view/TextureView')
	ptr @.tmr.180, ; 180 ('android/view/TextureView$SurfaceTextureListener')
	ptr @.tmr.181, ; 181 ('android/view/ViewGroup')
	ptr @.tmr.182, ; 182 ('android/view/ViewGroup$LayoutParams')
	ptr @.tmr.183, ; 183 ('android/view/ViewGroup$MarginLayoutParams')
	ptr @.tmr.184, ; 184 ('android/view/ViewPropertyAnimator')
	ptr @.tmr.185, ; 185 ('android/view/WindowInsets')
	ptr @.tmr.186, ; 186 ('android/view/WindowInsets$Type')
	ptr @.tmr.187, ; 187 ('android/view/WindowMetrics')
	ptr @.tmr.188, ; 188 ('android/view/animation/Animation')
	ptr @.tmr.189, ; 189 ('android/view/animation/BaseInterpolator')
	ptr @.tmr.190, ; 190 ('android/view/animation/DecelerateInterpolator')
	ptr @.tmr.191, ; 191 ('android/view/animation/Interpolator')
	ptr @.tmr.192, ; 192 ('android/view/animation/TranslateAnimation')
	ptr @.tmr.193, ; 193 ('android/view/accessibility/AccessibilityEvent')
	ptr @.tmr.194, ; 194 ('android/view/accessibility/AccessibilityRecord')
	ptr @.tmr.195, ; 195 ('android/telephony/TelephonyManager')
	ptr @.tmr.196, ; 196 ('mono/android/runtime/InputStreamAdapter')
	ptr @.tmr.197, ; 197 ('mono/android/runtime/JavaArray')
	ptr @.tmr.198, ; 198 ('java/util/Collection')
	ptr @.tmr.199, ; 199 ('java/util/HashMap')
	ptr @.tmr.200, ; 200 ('java/util/ArrayList')
	ptr @.tmr.201, ; 201 ('mono/android/runtime/JavaObject')
	ptr @.tmr.202, ; 202 ('android/runtime/JavaProxyThrowable')
	ptr @.tmr.203, ; 203 ('java/util/HashSet')
	ptr @.tmr.204, ; 204 ('mono/android/runtime/OutputStreamAdapter')
	ptr @.tmr.205, ; 205 ('android/net/ConnectivityManager')
	ptr @.tmr.206, ; 206 ('android/net/ConnectivityManager$NetworkCallback')
	ptr @.tmr.207, ; 207 ('android/net/Network')
	ptr @.tmr.208, ; 208 ('android/net/NetworkCapabilities')
	ptr @.tmr.209, ; 209 ('android/net/NetworkRequest')
	ptr @.tmr.210, ; 210 ('android/net/NetworkRequest$Builder')
	ptr @.tmr.211, ; 211 ('android/net/Uri')
	ptr @.tmr.212, ; 212 ('android/net/http/X509TrustManagerExtensions')
	ptr @.tmr.213, ; 213 ('android/graphics/Bitmap')
	ptr @.tmr.214, ; 214 ('android/graphics/Bitmap$Config')
	ptr @.tmr.215, ; 215 ('android/graphics/Canvas')
	ptr @.tmr.216, ; 216 ('android/graphics/BitmapFactory')
	ptr @.tmr.217, ; 217 ('android/graphics/BlendMode')
	ptr @.tmr.218, ; 218 ('android/graphics/ColorFilter')
	ptr @.tmr.219, ; 219 ('android/graphics/Color')
	ptr @.tmr.220, ; 220 ('android/graphics/Insets')
	ptr @.tmr.221, ; 221 ('android/graphics/Paint')
	ptr @.tmr.222, ; 222 ('android/graphics/Paint$Align')
	ptr @.tmr.223, ; 223 ('android/graphics/Paint$Cap')
	ptr @.tmr.224, ; 224 ('android/graphics/Paint$FontMetrics')
	ptr @.tmr.225, ; 225 ('android/graphics/Paint$Join')
	ptr @.tmr.226, ; 226 ('android/graphics/Paint$Style')
	ptr @.tmr.227, ; 227 ('android/graphics/Path')
	ptr @.tmr.228, ; 228 ('android/graphics/Point')
	ptr @.tmr.229, ; 229 ('android/graphics/PorterDuff')
	ptr @.tmr.230, ; 230 ('android/graphics/PorterDuff$Mode')
	ptr @.tmr.231, ; 231 ('android/graphics/Rect')
	ptr @.tmr.232, ; 232 ('android/graphics/RectF')
	ptr @.tmr.233, ; 233 ('android/graphics/SurfaceTexture')
	ptr @.tmr.234, ; 234 ('android/graphics/SurfaceTexture$OnFrameAvailableListener')
	ptr @.tmr.235, ; 235 ('android/graphics/Typeface')
	ptr @.tmr.236, ; 236 ('android/graphics/drawable/Drawable')
	ptr @.tmr.237, ; 237 ('android/graphics/drawable/DrawableContainer')
	ptr @.tmr.238, ; 238 ('android/graphics/drawable/InsetDrawable')
	ptr @.tmr.239, ; 239 ('android/graphics/drawable/LayerDrawable')
	ptr @.tmr.240, ; 240 ('android/graphics/drawable/ColorDrawable')
	ptr @.tmr.241, ; 241 ('android/graphics/drawable/DrawableWrapper')
	ptr @.tmr.242, ; 242 ('android/graphics/drawable/GradientDrawable')
	ptr @.tmr.243, ; 243 ('android/graphics/drawable/GradientDrawable$Orientation')
	ptr @.tmr.244, ; 244 ('android/graphics/drawable/Icon')
	ptr @.tmr.245, ; 245 ('android/graphics/drawable/StateListDrawable')
	ptr @.tmr.246, ; 246 ('android/content/Context')
	ptr @.tmr.247, ; 247 ('android/content/Intent')
	ptr @.tmr.248, ; 248 ('android/content/BroadcastReceiver')
	ptr @.tmr.249, ; 249 ('android/content/ClipboardManager')
	ptr @.tmr.250, ; 250 ('android/content/ClipData')
	ptr @.tmr.251, ; 251 ('android/content/ComponentName')
	ptr @.tmr.252, ; 252 ('android/content/ContentResolver')
	ptr @.tmr.253, ; 253 ('android/content/ContextWrapper')
	ptr @.tmr.254, ; 254 ('android/content/IntentFilter')
	ptr @.tmr.255, ; 255 ('android/content/SharedPreferences$Editor')
	ptr @.tmr.256, ; 256 ('android/content/SharedPreferences$OnSharedPreferenceChangeListener')
	ptr @.tmr.257, ; 257 ('android/content/SharedPreferences')
	ptr @.tmr.258, ; 258 ('android/content/res/AssetFileDescriptor')
	ptr @.tmr.259, ; 259 ('android/content/res/AssetManager')
	ptr @.tmr.260, ; 260 ('android/content/res/ColorStateList')
	ptr @.tmr.261, ; 261 ('android/content/res/Configuration')
	ptr @.tmr.262, ; 262 ('android/content/res/Resources')
	ptr @.tmr.263, ; 263 ('android/content/pm/PackageManager')
	ptr @.tmr.264, ; 264 ('android/content/pm/ApplicationInfo')
	ptr @.tmr.265, ; 265 ('android/content/pm/PackageInfo')
	ptr @.tmr.266, ; 266 ('android/content/pm/PackageItemInfo')
	ptr @.tmr.267, ; 267 ('android/app/Activity')
	ptr @.tmr.268, ; 268 ('android/app/ActivityManager')
	ptr @.tmr.269, ; 269 ('android/app/ActivityManager$MemoryInfo')
	ptr @.tmr.270, ; 270 ('android/app/Application')
	ptr @.tmr.271, ; 271 ('android/app/Notification')
	ptr @.tmr.272, ; 272 ('android/app/Notification$Builder')
	ptr @.tmr.273, ; 273 ('android/app/NotificationManager')
	ptr @.tmr.274, ; 274 ('android/app/NotificationChannel')
	ptr @.tmr.275, ; 275 ('android/app/PendingIntent')
	ptr @.tmr.276, ; 276 ('android/app/PictureInPictureParams')
	ptr @.tmr.277, ; 277 ('android/app/PictureInPictureParams$Builder')
	ptr @.tmr.278, ; 278 ('android/app/RemoteAction')
	ptr @.tmr.279, ; 279 ('android/app/Service')
	ptr @.tmr.280, ; 280 ('java/net/ConnectException')
	ptr @.tmr.281, ; 281 ('java/net/HttpURLConnection')
	ptr @.tmr.282, ; 282 ('java/net/InetSocketAddress')
	ptr @.tmr.283, ; 283 ('java/net/ProtocolException')
	ptr @.tmr.284, ; 284 ('java/net/Proxy')
	ptr @.tmr.285, ; 285 ('java/net/Proxy$Type')
	ptr @.tmr.286, ; 286 ('java/net/Socket')
	ptr @.tmr.287, ; 287 ('java/net/SocketAddress')
	ptr @.tmr.288, ; 288 ('java/net/SocketException')
	ptr @.tmr.289, ; 289 ('java/net/SocketTimeoutException')
	ptr @.tmr.290, ; 290 ('java/net/UnknownServiceException')
	ptr @.tmr.291, ; 291 ('java/net/URL')
	ptr @.tmr.292, ; 292 ('java/net/URLConnection')
	ptr @.tmr.293, ; 293 ('java/security/GeneralSecurityException')
	ptr @.tmr.294, ; 294 ('java/security/Key')
	ptr @.tmr.295, ; 295 ('java/security/Principal')
	ptr @.tmr.296, ; 296 ('java/security/PrivateKey')
	ptr @.tmr.297, ; 297 ('java/security/KeyFactory')
	ptr @.tmr.298, ; 298 ('java/security/KeyStore')
	ptr @.tmr.299, ; 299 ('java/security/SecureRandom')
	ptr @.tmr.300, ; 300 ('java/security/spec/EncodedKeySpec')
	ptr @.tmr.301, ; 301 ('java/security/spec/KeySpec')
	ptr @.tmr.302, ; 302 ('java/security/spec/PKCS8EncodedKeySpec')
	ptr @.tmr.303, ; 303 ('java/security/cert/Certificate')
	ptr @.tmr.304, ; 304 ('java/security/cert/CertificateException')
	ptr @.tmr.305, ; 305 ('java/security/cert/X509Certificate')
	ptr @.tmr.306, ; 306 ('java/nio/Buffer')
	ptr @.tmr.307, ; 307 ('java/nio/ByteBuffer')
	ptr @.tmr.308, ; 308 ('java/nio/ByteOrder')
	ptr @.tmr.309, ; 309 ('java/nio/FloatBuffer')
	ptr @.tmr.310, ; 310 ('java/nio/ShortBuffer')
	ptr @.tmr.311, ; 311 ('java/nio/charset/Charset')
	ptr @.tmr.312, ; 312 ('java/nio/channels/FileChannel')
	ptr @.tmr.313, ; 313 ('java/nio/channels/spi/AbstractInterruptibleChannel')
	ptr @.tmr.314, ; 314 ('java/io/File')
	ptr @.tmr.315, ; 315 ('java/io/FileDescriptor')
	ptr @.tmr.316, ; 316 ('java/io/FileInputStream')
	ptr @.tmr.317, ; 317 ('java/io/InputStream')
	ptr @.tmr.318, ; 318 ('java/io/InterruptedIOException')
	ptr @.tmr.319, ; 319 ('java/io/IOException')
	ptr @.tmr.320, ; 320 ('java/io/Serializable')
	ptr @.tmr.321, ; 321 ('java/io/OutputStream')
	ptr @.tmr.322, ; 322 ('java/util/List')
	ptr @.tmr.323, ; 323 ('java/util/AbstractCollection')
	ptr @.tmr.324, ; 324 ('java/util/Comparator')
	ptr @.tmr.325, ; 325 ('java/util/Enumeration')
	ptr @.tmr.326, ; 326 ('java/util/Iterator')
	ptr @.tmr.327, ; 327 ('java/util/ListIterator')
	ptr @.tmr.328, ; 328 ('java/util/Map$Entry')
	ptr @.tmr.329, ; 329 ('java/util/Map')
	ptr @.tmr.330, ; 330 ('java/util/SequencedCollection')
	ptr @.tmr.331, ; 331 ('java/util/Spliterator')
	ptr @.tmr.332, ; 332 ('java/util/Random')
	ptr @.tmr.333, ; 333 ('java/util/UUID')
	ptr @.tmr.334, ; 334 ('java/util/stream/Collector$Characteristics')
	ptr @.tmr.335, ; 335 ('java/util/stream/Collector')
	ptr @.tmr.336, ; 336 ('java/util/function/BiConsumer')
	ptr @.tmr.337, ; 337 ('java/util/function/BiFunction')
	ptr @.tmr.338, ; 338 ('java/util/function/BinaryOperator')
	ptr @.tmr.339, ; 339 ('java/util/function/Consumer')
	ptr @.tmr.340, ; 340 ('java/util/function/Function')
	ptr @.tmr.341, ; 341 ('java/util/function/IntConsumer')
	ptr @.tmr.342, ; 342 ('java/util/function/IntFunction')
	ptr @.tmr.343, ; 343 ('java/util/function/Predicate')
	ptr @.tmr.344, ; 344 ('java/util/function/Supplier')
	ptr @.tmr.345, ; 345 ('java/util/function/ToDoubleFunction')
	ptr @.tmr.346, ; 346 ('java/util/function/ToIntFunction')
	ptr @.tmr.347, ; 347 ('java/util/function/ToLongFunction')
	ptr @.tmr.348, ; 348 ('java/util/function/UnaryOperator')
	ptr @.tmr.349, ; 349 ('java/util/concurrent/Executor')
	ptr @.tmr.350, ; 350 ('java/util/concurrent/Future')
	ptr @.tmr.351, ; 351 ('java/util/concurrent/Future$State')
	ptr @.tmr.352, ; 352 ('java/util/concurrent/TimeUnit')
	ptr @.tmr.353, ; 353 ('java/lang/Boolean')
	ptr @.tmr.354, ; 354 ('java/lang/Byte')
	ptr @.tmr.355, ; 355 ('java/lang/Character')
	ptr @.tmr.356, ; 356 ('java/lang/Class')
	ptr @.tmr.357, ; 357 ('java/lang/ClassNotFoundException')
	ptr @.tmr.358, ; 358 ('java/lang/Double')
	ptr @.tmr.359, ; 359 ('java/lang/Exception')
	ptr @.tmr.360, ; 360 ('java/lang/Float')
	ptr @.tmr.361, ; 361 ('java/lang/CharSequence')
	ptr @.tmr.362, ; 362 ('java/lang/Integer')
	ptr @.tmr.363, ; 363 ('java/lang/Long')
	ptr @.tmr.364, ; 364 ('java/lang/Object')
	ptr @.tmr.365, ; 365 ('mono/java/lang/Runnable')
	ptr @.tmr.366, ; 366 ('java/lang/RuntimeException')
	ptr @.tmr.367, ; 367 ('java/lang/Short')
	ptr @.tmr.368, ; 368 ('java/lang/String')
	ptr @.tmr.369, ; 369 ('java/lang/Thread')
	ptr @.tmr.370, ; 370 ('mono/java/lang/RunnableImplementor')
	ptr @.tmr.371, ; 371 ('java/lang/Thread$UncaughtExceptionHandler')
	ptr @.tmr.372, ; 372 ('java/lang/Throwable')
	ptr @.tmr.373, ; 373 ('java/lang/ClassCastException')
	ptr @.tmr.374, ; 374 ('java/lang/Enum')
	ptr @.tmr.375, ; 375 ('java/lang/Error')
	ptr @.tmr.376, ; 376 ('java/lang/Appendable')
	ptr @.tmr.377, ; 377 ('java/lang/Iterable')
	ptr @.tmr.378, ; 378 ('java/lang/IllegalArgumentException')
	ptr @.tmr.379, ; 379 ('java/lang/IllegalStateException')
	ptr @.tmr.380, ; 380 ('java/lang/IndexOutOfBoundsException')
	ptr @.tmr.381, ; 381 ('java/lang/Runnable')
	ptr @.tmr.382, ; 382 ('java/lang/LinkageError')
	ptr @.tmr.383, ; 383 ('java/lang/NoClassDefFoundError')
	ptr @.tmr.384, ; 384 ('java/lang/NullPointerException')
	ptr @.tmr.385, ; 385 ('java/lang/Number')
	ptr @.tmr.386, ; 386 ('java/lang/ReflectiveOperationException')
	ptr @.tmr.387, ; 387 ('java/lang/SecurityException')
	ptr @.tmr.388, ; 388 ('java/lang/StackTraceElement')
	ptr @.tmr.389, ; 389 ('java/lang/UnsupportedOperationException')
	ptr @.tmr.390, ; 390 ('java/lang/reflect/AccessibleObject')
	ptr @.tmr.391, ; 391 ('java/lang/reflect/Executable')
	ptr @.tmr.392, ; 392 ('java/lang/reflect/Method')
	ptr @.tmr.393, ; 393 ('mono/android/TypeManager')
	ptr @.tmr.394, ; 394 ('[Ljava/lang/Object;')
	ptr @.tmr.395, ; 395 ('[Z')
	ptr @.tmr.396, ; 396 ('[B')
	ptr @.tmr.397, ; 397 ('[C')
	ptr @.tmr.398, ; 398 ('[S')
	ptr @.tmr.399, ; 399 ('[I')
	ptr @.tmr.400, ; 400 ('[J')
	ptr @.tmr.401, ; 401 ('[F')
	ptr @.tmr.402, ; 402 ('[D')
	ptr @.tmr.403, ; 403 ('net/dot/jni/internal/JavaProxyObject')
	ptr @.tmr.404, ; 404 ('net/dot/jni/internal/JavaProxyThrowable')
	ptr @.tmr.405, ; 405 ('net/dot/jni/ManagedPeer')
	ptr @.tmr.406, ; 406 ('androidx/media3/exoplayer/ExoPlayer')
	ptr @.tmr.407, ; 407 ('androidx/media3/exoplayer/CodecParameters')
	ptr @.tmr.408, ; 408 ('androidx/media3/exoplayer/CodecParameters$Builder')
	ptr @.tmr.409, ; 409 ('androidx/media3/exoplayer/DecoderCounters')
	ptr @.tmr.410, ; 410 ('androidx/media3/exoplayer/DecoderReuseEvaluation')
	ptr @.tmr.411, ; 411 ('androidx/media3/exoplayer/DefaultLoadControl')
	ptr @.tmr.412, ; 412 ('androidx/media3/exoplayer/DefaultLoadControl$Builder')
	ptr @.tmr.413, ; 413 ('androidx/media3/exoplayer/DefaultRenderersFactory')
	ptr @.tmr.414, ; 414 ('androidx/media3/exoplayer/FormatHolder')
	ptr @.tmr.415, ; 415 ('androidx/media3/exoplayer/CodecParametersChangeListener')
	ptr @.tmr.416, ; 416 ('androidx/media3/exoplayer/ExoPlayer$AudioOffloadListener')
	ptr @.tmr.417, ; 417 ('androidx/media3/exoplayer/ExoPlayer$Builder')
	ptr @.tmr.418, ; 418 ('androidx/media3/exoplayer/ExoPlayer$PreloadConfiguration')
	ptr @.tmr.419, ; 419 ('androidx/media3/exoplayer/LivePlaybackSpeedControl')
	ptr @.tmr.420, ; 420 ('androidx/media3/exoplayer/LoadControl$Parameters')
	ptr @.tmr.421, ; 421 ('androidx/media3/exoplayer/LoadControl')
	ptr @.tmr.422, ; 422 ('androidx/media3/exoplayer/MediaClock')
	ptr @.tmr.423, ; 423 ('androidx/media3/exoplayer/Renderer')
	ptr @.tmr.424, ; 424 ('androidx/media3/exoplayer/RendererCapabilities$Listener')
	ptr @.tmr.425, ; 425 ('androidx/media3/exoplayer/RendererCapabilities')
	ptr @.tmr.426, ; 426 ('androidx/media3/exoplayer/RenderersFactory')
	ptr @.tmr.427, ; 427 ('androidx/media3/exoplayer/SuitableOutputChecker$Callback')
	ptr @.tmr.428, ; 428 ('androidx/media3/exoplayer/SuitableOutputChecker')
	ptr @.tmr.429, ; 429 ('androidx/media3/exoplayer/LoadingInfo')
	ptr @.tmr.430, ; 430 ('androidx/media3/exoplayer/LoadingInfo$Builder')
	ptr @.tmr.431, ; 431 ('androidx/media3/exoplayer/PlaybackLooperProvider')
	ptr @.tmr.432, ; 432 ('androidx/media3/exoplayer/PlayerMessage')
	ptr @.tmr.433, ; 433 ('androidx/media3/exoplayer/PlayerMessage$Sender')
	ptr @.tmr.434, ; 434 ('androidx/media3/exoplayer/PlayerMessage$Target')
	ptr @.tmr.435, ; 435 ('androidx/media3/exoplayer/RendererConfiguration')
	ptr @.tmr.436, ; 436 ('androidx/media3/exoplayer/ScrubbingModeParameters')
	ptr @.tmr.437, ; 437 ('androidx/media3/exoplayer/ScrubbingModeParameters$Builder')
	ptr @.tmr.438, ; 438 ('androidx/media3/exoplayer/SeekParameters')
	ptr @.tmr.439, ; 439 ('androidx/media3/exoplayer/upstream/Allocation')
	ptr @.tmr.440, ; 440 ('androidx/media3/exoplayer/upstream/CmcdConfiguration')
	ptr @.tmr.441, ; 441 ('androidx/media3/exoplayer/upstream/CmcdConfiguration$Factory')
	ptr @.tmr.442, ; 442 ('androidx/media3/exoplayer/upstream/CmcdConfiguration$RequestConfig')
	ptr @.tmr.443, ; 443 ('androidx/media3/exoplayer/upstream/DefaultAllocator')
	ptr @.tmr.444, ; 444 ('androidx/media3/exoplayer/upstream/Allocator$AllocationNode')
	ptr @.tmr.445, ; 445 ('androidx/media3/exoplayer/upstream/Allocator')
	ptr @.tmr.446, ; 446 ('androidx/media3/exoplayer/upstream/BandwidthMeter$EventListener')
	ptr @.tmr.447, ; 447 ('androidx/media3/exoplayer/upstream/BandwidthMeter')
	ptr @.tmr.448, ; 448 ('androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions')
	ptr @.tmr.449, ; 449 ('androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection')
	ptr @.tmr.450, ; 450 ('androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$LoadErrorInfo')
	ptr @.tmr.451, ; 451 ('androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy')
	ptr @.tmr.452, ; 452 ('androidx/media3/exoplayer/trackselection/ExoTrackSelection')
	ptr @.tmr.453, ; 453 ('androidx/media3/exoplayer/trackselection/TrackSelection')
	ptr @.tmr.454, ; 454 ('androidx/media3/exoplayer/trackselection/TrackSelectionArray')
	ptr @.tmr.455, ; 455 ('androidx/media3/exoplayer/trackselection/TrackSelector')
	ptr @.tmr.456, ; 456 ('androidx/media3/exoplayer/trackselection/TrackSelector$InvalidationListener')
	ptr @.tmr.457, ; 457 ('androidx/media3/exoplayer/trackselection/TrackSelectorResult')
	ptr @.tmr.458, ; 458 ('androidx/media3/exoplayer/mediacodec/MediaCodecAdapter$Configuration')
	ptr @.tmr.459, ; 459 ('androidx/media3/exoplayer/mediacodec/MediaCodecAdapter$Factory')
	ptr @.tmr.460, ; 460 ('androidx/media3/exoplayer/mediacodec/MediaCodecAdapter$OnBufferAvailableListener')
	ptr @.tmr.461, ; 461 ('androidx/media3/exoplayer/mediacodec/MediaCodecAdapter$OnFrameRenderedListener')
	ptr @.tmr.462, ; 462 ('androidx/media3/exoplayer/mediacodec/MediaCodecAdapter')
	ptr @.tmr.463, ; 463 ('androidx/media3/exoplayer/mediacodec/MediaCodecSelector')
	ptr @.tmr.464, ; 464 ('androidx/media3/exoplayer/mediacodec/LoudnessCodecController')
	ptr @.tmr.465, ; 465 ('androidx/media3/exoplayer/mediacodec/LoudnessCodecController$LoudnessParameterUpdateListener')
	ptr @.tmr.466, ; 466 ('androidx/media3/exoplayer/mediacodec/MediaCodecInfo')
	ptr @.tmr.467, ; 467 ('androidx/media3/exoplayer/drm/DrmSession$DrmSessionException')
	ptr @.tmr.468, ; 468 ('androidx/media3/exoplayer/drm/DrmSession')
	ptr @.tmr.469, ; 469 ('androidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher')
	ptr @.tmr.470, ; 470 ('androidx/media3/exoplayer/drm/DrmSessionEventListener')
	ptr @.tmr.471, ; 471 ('androidx/media3/exoplayer/drm/DrmSessionManager$DrmSessionReference')
	ptr @.tmr.472, ; 472 ('androidx/media3/exoplayer/drm/DrmSessionManager')
	ptr @.tmr.473, ; 473 ('androidx/media3/exoplayer/drm/DrmSessionManagerProvider')
	ptr @.tmr.474, ; 474 ('androidx/media3/exoplayer/drm/KeyRequestInfo')
	ptr @.tmr.475, ; 475 ('androidx/media3/exoplayer/analytics/AnalyticsCollector')
	ptr @.tmr.476, ; 476 ('androidx/media3/exoplayer/analytics/AnalyticsListener$Events')
	ptr @.tmr.477, ; 477 ('androidx/media3/exoplayer/analytics/AnalyticsListener$EventTime')
	ptr @.tmr.478, ; 478 ('androidx/media3/exoplayer/analytics/AnalyticsListener')
	ptr @.tmr.479, ; 479 ('androidx/media3/exoplayer/analytics/PlayerId')
	ptr @.tmr.480, ; 480 ('androidx/media3/exoplayer/video/VideoFrameMetadataListener')
	ptr @.tmr.481, ; 481 ('androidx/media3/exoplayer/video/VideoRendererEventListener')
	ptr @.tmr.482, ; 482 ('androidx/media3/exoplayer/video/spherical/CameraMotionListener')
	ptr @.tmr.483, ; 483 ('androidx/media3/exoplayer/text/TextOutput')
	ptr @.tmr.484, ; 484 ('androidx/media3/exoplayer/source/BaseMediaSource')
	ptr @.tmr.485, ; 485 ('androidx/media3/exoplayer/source/CompositeMediaSource')
	ptr @.tmr.486, ; 486 ('androidx/media3/exoplayer/source/DefaultMediaSourceFactory')
	ptr @.tmr.487, ; 487 ('androidx/media3/exoplayer/source/ExternalLoader$LoadRequest')
	ptr @.tmr.488, ; 488 ('androidx/media3/exoplayer/source/ExternalLoader')
	ptr @.tmr.489, ; 489 ('androidx/media3/exoplayer/source/MediaPeriod$Callback')
	ptr @.tmr.490, ; 490 ('androidx/media3/exoplayer/source/MediaPeriod')
	ptr @.tmr.491, ; 491 ('androidx/media3/exoplayer/source/MediaSource$Factory')
	ptr @.tmr.492, ; 492 ('androidx/media3/exoplayer/source/MediaSource$MediaPeriodId')
	ptr @.tmr.493, ; 493 ('androidx/media3/exoplayer/source/MediaSource$MediaSourceCaller')
	ptr @.tmr.494, ; 494 ('androidx/media3/exoplayer/source/MediaSource')
	ptr @.tmr.495, ; 495 ('androidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher')
	ptr @.tmr.496, ; 496 ('androidx/media3/exoplayer/source/MediaSourceEventListener')
	ptr @.tmr.497, ; 497 ('androidx/media3/exoplayer/source/SampleStream')
	ptr @.tmr.498, ; 498 ('androidx/media3/exoplayer/source/SequenceableLoader$Callback')
	ptr @.tmr.499, ; 499 ('androidx/media3/exoplayer/source/SequenceableLoader')
	ptr @.tmr.500, ; 500 ('androidx/media3/exoplayer/source/ShuffleOrder')
	ptr @.tmr.501, ; 501 ('androidx/media3/exoplayer/source/LoadEventInfo')
	ptr @.tmr.502, ; 502 ('androidx/media3/exoplayer/source/LoadEventInfo$Builder')
	ptr @.tmr.503, ; 503 ('androidx/media3/exoplayer/source/MediaLoadData')
	ptr @.tmr.504, ; 504 ('androidx/media3/exoplayer/source/TrackGroupArray')
	ptr @.tmr.505, ; 505 ('androidx/media3/exoplayer/source/chunk/Chunk')
	ptr @.tmr.506, ; 506 ('androidx/media3/exoplayer/source/chunk/MediaChunkIterator')
	ptr @.tmr.507, ; 507 ('androidx/media3/exoplayer/source/chunk/MediaChunk')
	ptr @.tmr.508, ; 508 ('androidx/media3/exoplayer/source/ads/AdsMediaSource')
	ptr @.tmr.509, ; 509 ('androidx/media3/exoplayer/source/ads/AdsMediaSource$AdLoadException')
	ptr @.tmr.510, ; 510 ('androidx/media3/exoplayer/source/ads/AdsLoader$EventListener')
	ptr @.tmr.511, ; 511 ('androidx/media3/exoplayer/source/ads/AdsLoader$Provider')
	ptr @.tmr.512, ; 512 ('androidx/media3/exoplayer/source/ads/AdsLoader')
	ptr @.tmr.513, ; 513 ('androidx/media3/exoplayer/metadata/MetadataOutput')
	ptr @.tmr.514, ; 514 ('androidx/media3/exoplayer/image/ImageDecoder$Factory')
	ptr @.tmr.515, ; 515 ('androidx/media3/exoplayer/image/ImageDecoder')
	ptr @.tmr.516, ; 516 ('androidx/media3/exoplayer/image/ImageOutput')
	ptr @.tmr.517, ; 517 ('androidx/media3/exoplayer/audio/AudioCapabilities')
	ptr @.tmr.518, ; 518 ('androidx/media3/exoplayer/audio/AudioOffloadSupport')
	ptr @.tmr.519, ; 519 ('androidx/media3/exoplayer/audio/AudioOffloadSupport$Builder')
	ptr @.tmr.520, ; 520 ('androidx/media3/exoplayer/audio/DefaultAudioSink')
	ptr @.tmr.521, ; 521 ('androidx/media3/exoplayer/audio/DefaultAudioSink$AudioOffloadSupportProvider')
	ptr @.tmr.522, ; 522 ('androidx/media3/exoplayer/audio/DefaultAudioSink$AudioTrackBufferSizeProvider')
	ptr @.tmr.523, ; 523 ('androidx/media3/exoplayer/audio/DefaultAudioSink$AudioTrackProvider')
	ptr @.tmr.524, ; 524 ('androidx/media3/exoplayer/audio/DefaultAudioSink$Builder')
	ptr @.tmr.525, ; 525 ('androidx/media3/exoplayer/audio/AudioOutput$Listener')
	ptr @.tmr.526, ; 526 ('androidx/media3/exoplayer/audio/AudioOutput')
	ptr @.tmr.527, ; 527 ('androidx/media3/exoplayer/audio/AudioOutputProvider$FormatConfig')
	ptr @.tmr.528, ; 528 ('androidx/media3/exoplayer/audio/AudioOutputProvider$FormatConfig$Builder')
	ptr @.tmr.529, ; 529 ('androidx/media3/exoplayer/audio/AudioOutputProvider$FormatSupport')
	ptr @.tmr.530, ; 530 ('androidx/media3/exoplayer/audio/AudioOutputProvider$FormatSupport$Builder')
	ptr @.tmr.531, ; 531 ('androidx/media3/exoplayer/audio/AudioOutputProvider$Listener')
	ptr @.tmr.532, ; 532 ('androidx/media3/exoplayer/audio/AudioOutputProvider$OutputConfig')
	ptr @.tmr.533, ; 533 ('androidx/media3/exoplayer/audio/AudioOutputProvider$OutputConfig$Builder')
	ptr @.tmr.534, ; 534 ('androidx/media3/exoplayer/audio/AudioOutputProvider')
	ptr @.tmr.535, ; 535 ('androidx/media3/exoplayer/audio/AudioRendererEventListener')
	ptr @.tmr.536, ; 536 ('androidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig')
	ptr @.tmr.537, ; 537 ('androidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder')
	ptr @.tmr.538, ; 538 ('androidx/media3/exoplayer/audio/AudioSink$AudioTrackConfig')
	ptr @.tmr.539, ; 539 ('androidx/media3/exoplayer/audio/AudioSink$Listener')
	ptr @.tmr.540, ; 540 ('mono/androidx/media3/exoplayer/audio/AudioSink_ListenerImplementor')
	ptr @.tmr.541, ; 541 ('androidx/media3/exoplayer/audio/AudioSink')
	ptr @.tmr.542, ; 542 ('androidx/media3/datasource/BaseDataSource')
	ptr @.tmr.543, ; 543 ('androidx/media3/datasource/DataSpec')
	ptr @.tmr.544, ; 544 ('androidx/media3/datasource/DataSpec$Builder')
	ptr @.tmr.545, ; 545 ('androidx/media3/datasource/DefaultHttpDataSource')
	ptr @.tmr.546, ; 546 ('androidx/media3/datasource/DefaultHttpDataSource$Factory')
	ptr @.tmr.547, ; 547 ('androidx/media3/datasource/DataSource$Factory')
	ptr @.tmr.548, ; 548 ('androidx/media3/datasource/DataSource')
	ptr @.tmr.549, ; 549 ('androidx/media3/datasource/HttpDataSource$Factory')
	ptr @.tmr.550, ; 550 ('androidx/media3/datasource/TransferListener')
	ptr @.tmr.551, ; 551 ('mono/androidx/media3/datasource/TransferListenerImplementor')
	ptr @.tmr.552, ; 552 ('androidx/media3/datasource/StatsDataSource')
	ptr @.tmr.553, ; 553 ('androidx/media3/decoder/Buffer')
	ptr @.tmr.554, ; 554 ('androidx/media3/decoder/CryptoInfo')
	ptr @.tmr.555, ; 555 ('androidx/media3/decoder/DecoderInputBuffer')
	ptr @.tmr.556, ; 556 ('androidx/media3/decoder/CryptoConfig')
	ptr @.tmr.557, ; 557 ('androidx/media3/decoder/Decoder$Callback')
	ptr @.tmr.558, ; 558 ('androidx/media3/decoder/Decoder')
	ptr @.tmr.559, ; 559 ('com/taolive/phone/BootReceiver')
	ptr @.tmr.560, ; 560 ('crc64b53a6f6c1e1300c1/CellularAssist_CellularWatchCallback')
	ptr @.tmr.561, ; 561 ('crc64b53a6f6c1e1300c1/UncaughtCrashPeer')
	ptr @.tmr.562, ; 562 ('com/taolive/phone/KeepAliveService')
	ptr @.tmr.563, ; 563 ('crc64b53a6f6c1e1300c1/MainActivity')
	ptr @.tmr.564, ; 564 ('crc64b53a6f6c1e1300c1/MainActivity_TextureHook')
	ptr @.tmr.565, ; 565 ('crc64b53a6f6c1e1300c1/MainActivity_SortDragGesture')
	ptr @.tmr.566, ; 566 ('crc64b53a6f6c1e1300c1/MainActivity_SortDragTouchListener')
	ptr @.tmr.567, ; 567 ('crc64b53a6f6c1e1300c1/MainActivity_TabSwipeTouchListener')
	ptr @.tmr.568, ; 568 ('crc64b53a6f6c1e1300c1/MainActivity_TabSwipeGesture')
	ptr @.tmr.569, ; 569 ('crc64b53a6f6c1e1300c1/MainActivity_ListTopInsetReinset')
	ptr @.tmr.570, ; 570 ('crc64b53a6f6c1e1300c1/MainActivity_EmptyLinkSpan')
	ptr @.tmr.571, ; 571 ('crc64b53a6f6c1e1300c1/MainActivity_ChannelListAdapter')
	ptr @.tmr.572, ; 572 ('crc64b53a6f6c1e1300c1/MainActivity_ChannelListAdapter_RowHolder')
	ptr @.tmr.573, ; 573 ('crc64b53a6f6c1e1300c1/MainActivity_PipLayoutWatcher')
	ptr @.tmr.574, ; 574 ('com/taolive/phone/PipActionReceiver')
	ptr @.tmr.575, ; 575 ('crc64b53a6f6c1e1300c1/MainActivity_TabIndicatorDrawable')
	ptr @.tmr.576, ; 576 ('crc64b53a6f6c1e1300c1/MainActivity_FlowLayout')
	ptr @.tmr.577, ; 577 ('crc64b53a6f6c1e1300c1/MainActivity_MaxHeightScrollView')
	ptr @.tmr.578, ; 578 ('crc64b53a6f6c1e1300c1/MainActivity_SwitchView')
	ptr @.tmr.579, ; 579 ('crc64b53a6f6c1e1300c1/MainActivity_PhoneGestureListener')
	ptr @.tmr.580, ; 580 ('crc64b53a6f6c1e1300c1/MainActivity_HudIconView')
	ptr @.tmr.581, ; 581 ('crc64b53a6f6c1e1300c1/MainActivity_BarIconView')
	ptr @.tmr.582, ; 582 ('crc64b53a6f6c1e1300c1/MainActivity_FullscreenIconView')
	ptr @.tmr.583, ; 583 ('crc64b53a6f6c1e1300c1/MainActivity_LockIconView')
	ptr @.tmr.584, ; 584 ('com/google/common/util/concurrent/ListenableFuture')
	ptr @.tmr.585, ; 585 ('com/taolive/kernel/TaoAiJni')
	ptr @.tmr.586, ; 586 ('crc64de3e662c59a81309/TaoAiAudioProcessor')
	ptr @.tmr.587, ; 587 ('com/google/common/collect/ImmutableCollection')
	ptr @.tmr.588, ; 588 ('com/google/common/collect/ImmutableCollection$Builder')
	ptr @.tmr.589, ; 589 ('com/google/common/collect/ImmutableSet')
	ptr @.tmr.590, ; 590 ('com/google/common/collect/ImmutableSet$Builder')
	ptr @.tmr.591, ; 591 ('com/google/common/collect/ImmutableList')
	ptr @.tmr.592, ; 592 ('com/google/common/collect/ImmutableList$Builder')
	ptr @.tmr.593, ; 593 ('com/google/common/collect/ImmutableMap')
	ptr @.tmr.594, ; 594 ('com/google/common/collect/ImmutableMap$Builder')
	ptr @.tmr.595, ; 595 ('crc64928605a5ef146bd8/ExoPlayerKernel_AuraRenderersFactory')
	ptr @.tmr.596, ; 596 ('crc64928605a5ef146bd8/ExoPlayerKernel_AudioGateProcessor')
	ptr @.tmr.597, ; 597 ('crc64928605a5ef146bd8/ExoPlayerKernel_Forwarder')
	ptr @.tmr.598, ; 598 ('crc64928605a5ef146bd8/ExoPlayerKernel_FrameTickForwarder')
	ptr @.tmr.599, ; 599 ('crc64928605a5ef146bd8/ExoPlayerKernel_SegmentLoadForwarder')
	ptr @.tmr.600, ; 600 ('crc64928605a5ef146bd8/MediaPlayerKernel_PreparedListener')
	ptr @.tmr.601, ; 601 ('crc64928605a5ef146bd8/MediaPlayerKernel_InfoListener')
	ptr @.tmr.602, ; 602 ('crc64928605a5ef146bd8/MediaPlayerKernel_ErrorListener')
	ptr @.tmr.603, ; 603 ('crc64928605a5ef146bd8/MediaPlayerKernel_BufferingListener')
	ptr @.tmr.604, ; 604 ('crc64928605a5ef146bd8/MediaPlayerKernel_CompletionListener')
	ptr @.tmr.605, ; 605 ('crc6408f0b57705c448da/AuraVideoPipeline_FrameListener')
	ptr @.tmr.606, ; 606 ('androidx/media3/common/AdOverlayInfo')
	ptr @.tmr.607, ; 607 ('androidx/media3/common/AdPlaybackState')
	ptr @.tmr.608, ; 608 ('androidx/media3/common/AdPlaybackState$AdGroup')
	ptr @.tmr.609, ; 609 ('androidx/media3/common/AdPlaybackState$SkipInfo')
	ptr @.tmr.610, ; 610 ('androidx/media3/common/AudioAttributes')
	ptr @.tmr.611, ; 611 ('androidx/media3/common/AudioAttributes$AudioAttributesV21')
	ptr @.tmr.612, ; 612 ('androidx/media3/common/AudioAttributes$Builder')
	ptr @.tmr.613, ; 613 ('androidx/media3/common/AuxEffectInfo')
	ptr @.tmr.614, ; 614 ('androidx/media3/common/ColorInfo')
	ptr @.tmr.615, ; 615 ('androidx/media3/common/ColorInfo$Builder')
	ptr @.tmr.616, ; 616 ('androidx/media3/common/DeviceInfo')
	ptr @.tmr.617, ; 617 ('androidx/media3/common/DrmInitData')
	ptr @.tmr.618, ; 618 ('androidx/media3/common/DrmInitData$SchemeData')
	ptr @.tmr.619, ; 619 ('androidx/media3/common/FlagSet')
	ptr @.tmr.620, ; 620 ('androidx/media3/common/Format')
	ptr @.tmr.621, ; 621 ('androidx/media3/common/Format$Builder')
	ptr @.tmr.622, ; 622 ('androidx/media3/common/AdViewProvider')
	ptr @.tmr.623, ; 623 ('androidx/media3/common/DataReader')
	ptr @.tmr.624, ; 624 ('androidx/media3/common/Effect')
	ptr @.tmr.625, ; 625 ('androidx/media3/common/Player$Commands')
	ptr @.tmr.626, ; 626 ('androidx/media3/common/Player$Commands$Builder')
	ptr @.tmr.627, ; 627 ('androidx/media3/common/Player$Events')
	ptr @.tmr.628, ; 628 ('androidx/media3/common/Player$Listener')
	ptr @.tmr.629, ; 629 ('androidx/media3/common/Player$PositionInfo')
	ptr @.tmr.630, ; 630 ('androidx/media3/common/Player')
	ptr @.tmr.631, ; 631 ('androidx/media3/common/Label')
	ptr @.tmr.632, ; 632 ('androidx/media3/common/MediaItem')
	ptr @.tmr.633, ; 633 ('androidx/media3/common/MediaItem$AdsConfiguration')
	ptr @.tmr.634, ; 634 ('androidx/media3/common/MediaItem$AdsConfiguration$Builder')
	ptr @.tmr.635, ; 635 ('androidx/media3/common/MediaItem$Builder')
	ptr @.tmr.636, ; 636 ('androidx/media3/common/MediaItem$ClippingConfiguration')
	ptr @.tmr.637, ; 637 ('androidx/media3/common/MediaItem$ClippingConfiguration$Builder')
	ptr @.tmr.638, ; 638 ('androidx/media3/common/MediaItem$ClippingProperties')
	ptr @.tmr.639, ; 639 ('androidx/media3/common/MediaItem$DrmConfiguration')
	ptr @.tmr.640, ; 640 ('androidx/media3/common/MediaItem$DrmConfiguration$Builder')
	ptr @.tmr.641, ; 641 ('androidx/media3/common/MediaItem$LiveConfiguration')
	ptr @.tmr.642, ; 642 ('androidx/media3/common/MediaItem$LiveConfiguration$Builder')
	ptr @.tmr.643, ; 643 ('androidx/media3/common/MediaItem$LocalConfiguration')
	ptr @.tmr.644, ; 644 ('androidx/media3/common/MediaItem$RequestMetadata')
	ptr @.tmr.645, ; 645 ('androidx/media3/common/MediaItem$RequestMetadata$Builder')
	ptr @.tmr.646, ; 646 ('androidx/media3/common/MediaItem$Subtitle')
	ptr @.tmr.647, ; 647 ('androidx/media3/common/MediaItem$SubtitleConfiguration')
	ptr @.tmr.648, ; 648 ('androidx/media3/common/MediaItem$SubtitleConfiguration$Builder')
	ptr @.tmr.649, ; 649 ('androidx/media3/common/MediaMetadata')
	ptr @.tmr.650, ; 650 ('androidx/media3/common/MediaMetadata$Builder')
	ptr @.tmr.651, ; 651 ('androidx/media3/common/Metadata')
	ptr @.tmr.652, ; 652 ('androidx/media3/common/Metadata$Entry')
	ptr @.tmr.653, ; 653 ('androidx/media3/common/PlaybackException')
	ptr @.tmr.654, ; 654 ('androidx/media3/common/PlaybackParameters')
	ptr @.tmr.655, ; 655 ('androidx/media3/common/PriorityTaskManager')
	ptr @.tmr.656, ; 656 ('androidx/media3/common/Rating')
	ptr @.tmr.657, ; 657 ('androidx/media3/common/StreamKey')
	ptr @.tmr.658, ; 658 ('androidx/media3/common/Timeline')
	ptr @.tmr.659, ; 659 ('androidx/media3/common/Timeline$Period')
	ptr @.tmr.660, ; 660 ('androidx/media3/common/Timeline$Window')
	ptr @.tmr.661, ; 661 ('androidx/media3/common/TrackGroup')
	ptr @.tmr.662, ; 662 ('androidx/media3/common/Tracks')
	ptr @.tmr.663, ; 663 ('androidx/media3/common/Tracks$Group')
	ptr @.tmr.664, ; 664 ('androidx/media3/common/TrackSelectionOverride')
	ptr @.tmr.665, ; 665 ('androidx/media3/common/TrackSelectionParameters')
	ptr @.tmr.666, ; 666 ('androidx/media3/common/TrackSelectionParameters$AudioOffloadPreferences')
	ptr @.tmr.667, ; 667 ('androidx/media3/common/TrackSelectionParameters$AudioOffloadPreferences$Builder')
	ptr @.tmr.668, ; 668 ('androidx/media3/common/TrackSelectionParameters$Builder')
	ptr @.tmr.669, ; 669 ('androidx/media3/common/VideoSize')
	ptr @.tmr.670, ; 670 ('androidx/media3/common/util/Clock')
	ptr @.tmr.671, ; 671 ('androidx/media3/common/util/Consumer')
	ptr @.tmr.672, ; 672 ('androidx/media3/common/util/HandlerWrapper$Message')
	ptr @.tmr.673, ; 673 ('androidx/media3/common/util/HandlerWrapper')
	ptr @.tmr.674, ; 674 ('androidx/media3/common/util/ThrowingRunnable')
	ptr @.tmr.675, ; 675 ('androidx/media3/common/util/ParsableBitArray')
	ptr @.tmr.676, ; 676 ('androidx/media3/common/util/ParsableByteArray')
	ptr @.tmr.677, ; 677 ('androidx/media3/common/util/Size')
	ptr @.tmr.678, ; 678 ('androidx/media3/common/text/Cue')
	ptr @.tmr.679, ; 679 ('androidx/media3/common/text/Cue$Builder')
	ptr @.tmr.680, ; 680 ('androidx/media3/common/text/CueGroup')
	ptr @.tmr.681, ; 681 ('androidx/media3/common/audio/BaseAudioProcessor')
	ptr @.tmr.682, ; 682 ('androidx/media3/common/audio/AudioProcessor$AudioFormat')
	ptr @.tmr.683, ; 683 ('androidx/media3/common/audio/AudioProcessor$StreamMetadata')
	ptr @.tmr.684, ; 684 ('androidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder')
	ptr @.tmr.685, ; 685 ('androidx/media3/common/audio/AudioProcessor')
	ptr @.tmr.686, ; 686 ('androidx/media3/common/audio/AudioProcessorChain')
	ptr @.tmr.687, ; 687 ('androidx/media3/extractor/Extractor')
	ptr @.tmr.688, ; 688 ('androidx/media3/extractor/ExtractorInput')
	ptr @.tmr.689, ; 689 ('androidx/media3/extractor/ExtractorOutput')
	ptr @.tmr.690, ; 690 ('androidx/media3/extractor/ExtractorsFactory')
	ptr @.tmr.691, ; 691 ('androidx/media3/extractor/SeekMap$SeekPoints')
	ptr @.tmr.692, ; 692 ('androidx/media3/extractor/SeekMap')
	ptr @.tmr.693, ; 693 ('androidx/media3/extractor/SniffFailure')
	ptr @.tmr.694, ; 694 ('androidx/media3/extractor/TrackOutput$CryptoData')
	ptr @.tmr.695, ; 695 ('androidx/media3/extractor/TrackOutput')
	ptr @.tmr.696, ; 696 ('androidx/media3/extractor/PositionHolder')
	ptr @.tmr.697, ; 697 ('androidx/media3/extractor/SeekPoint')
	ptr @.tmr.698, ; 698 ('androidx/media3/extractor/text/Subtitle')
	ptr @.tmr.699, ; 699 ('androidx/media3/extractor/text/SubtitleParser$Factory')
	ptr @.tmr.700, ; 700 ('androidx/media3/extractor/text/SubtitleParser$OutputOptions')
	ptr @.tmr.701 ; 701 ('androidx/media3/extractor/text/SubtitleParser')
], align 8

; Strings
@.tmr.0 = private unnamed_addr constant [66 x i8] c"xamarin/android/net/ServerCertificateCustomValidator_TrustManager\00", align 1
@.tmr.1 = private unnamed_addr constant [81 x i8] c"xamarin/android/net/ServerCertificateCustomValidator_TrustManager_FakeSSLSession\00", align 1
@.tmr.2 = private unnamed_addr constant [85 x i8] c"xamarin/android/net/ServerCertificateCustomValidator_AlwaysAcceptingHostnameVerifier\00", align 1
@.tmr.3 = private unnamed_addr constant [32 x i8] c"javax/security/cert/Certificate\00", align 1
@.tmr.4 = private unnamed_addr constant [36 x i8] c"javax/security/cert/X509Certificate\00", align 1
@.tmr.5 = private unnamed_addr constant [28 x i8] c"javax/security/auth/Subject\00", align 1
@.tmr.6 = private unnamed_addr constant [24 x i8] c"javax/net/SocketFactory\00", align 1
@.tmr.7 = private unnamed_addr constant [33 x i8] c"javax/net/ssl/HttpsURLConnection\00", align 1
@.tmr.8 = private unnamed_addr constant [31 x i8] c"javax/net/ssl/HostnameVerifier\00", align 1
@.tmr.9 = private unnamed_addr constant [25 x i8] c"javax/net/ssl/KeyManager\00", align 1
@.tmr.10 = private unnamed_addr constant [25 x i8] c"javax/net/ssl/SSLSession\00", align 1
@.tmr.11 = private unnamed_addr constant [32 x i8] c"javax/net/ssl/SSLSessionContext\00", align 1
@.tmr.12 = private unnamed_addr constant [27 x i8] c"javax/net/ssl/TrustManager\00", align 1
@.tmr.13 = private unnamed_addr constant [31 x i8] c"javax/net/ssl/X509TrustManager\00", align 1
@.tmr.14 = private unnamed_addr constant [32 x i8] c"javax/net/ssl/KeyManagerFactory\00", align 1
@.tmr.15 = private unnamed_addr constant [25 x i8] c"javax/net/ssl/SSLContext\00", align 1
@.tmr.16 = private unnamed_addr constant [24 x i8] c"javax/net/ssl/SSLEngine\00", align 1
@.tmr.17 = private unnamed_addr constant [31 x i8] c"javax/net/ssl/SSLSocketFactory\00", align 1
@.tmr.18 = private unnamed_addr constant [34 x i8] c"javax/net/ssl/TrustManagerFactory\00", align 1
@.tmr.19 = private unnamed_addr constant [39 x i8] c"javax/net/ssl/X509ExtendedTrustManager\00", align 1
@.tmr.20 = private unnamed_addr constant [34 x i8] c"android/window/InputTransferToken\00", align 1
@.tmr.21 = private unnamed_addr constant [37 x i8] c"android/window/OnBackInvokedCallback\00", align 1
@.tmr.22 = private unnamed_addr constant [39 x i8] c"android/window/OnBackInvokedDispatcher\00", align 1
@.tmr.23 = private unnamed_addr constant [45 x i8] c"android/window/TrustedPresentationThresholds\00", align 1
@.tmr.24 = private unnamed_addr constant [26 x i8] c"android/provider/Settings\00", align 1
@.tmr.25 = private unnamed_addr constant [41 x i8] c"android/provider/Settings$NameValueTable\00", align 1
@.tmr.26 = private unnamed_addr constant [33 x i8] c"android/provider/Settings$System\00", align 1
@.tmr.27 = private unnamed_addr constant [33 x i8] c"android/database/DataSetObserver\00", align 1
@.tmr.28 = private unnamed_addr constant [27 x i8] c"android/widget/AbsListView\00", align 1
@.tmr.29 = private unnamed_addr constant [27 x i8] c"android/widget/AdapterView\00", align 1
@.tmr.30 = private unnamed_addr constant [47 x i8] c"android/widget/AdapterView$OnItemClickListener\00", align 1
@.tmr.31 = private unnamed_addr constant [63 x i8] c"mono/android/widget/AdapterView_OnItemClickListenerImplementor\00", align 1
@.tmr.32 = private unnamed_addr constant [51 x i8] c"android/widget/AdapterView$OnItemLongClickListener\00", align 1
@.tmr.33 = private unnamed_addr constant [67 x i8] c"mono/android/widget/AdapterView_OnItemLongClickListenerImplementor\00", align 1
@.tmr.34 = private unnamed_addr constant [24 x i8] c"android/widget/TextView\00", align 1
@.tmr.35 = private unnamed_addr constant [27 x i8] c"android/widget/BaseAdapter\00", align 1
@.tmr.36 = private unnamed_addr constant [24 x i8] c"android/widget/EditText\00", align 1
@.tmr.37 = private unnamed_addr constant [27 x i8] c"android/widget/FrameLayout\00", align 1
@.tmr.38 = private unnamed_addr constant [40 x i8] c"android/widget/FrameLayout$LayoutParams\00", align 1
@.tmr.39 = private unnamed_addr constant [23 x i8] c"android/widget/Adapter\00", align 1
@.tmr.40 = private unnamed_addr constant [27 x i8] c"android/widget/ListAdapter\00", align 1
@.tmr.41 = private unnamed_addr constant [25 x i8] c"android/widget/ImageView\00", align 1
@.tmr.42 = private unnamed_addr constant [28 x i8] c"android/widget/LinearLayout\00", align 1
@.tmr.43 = private unnamed_addr constant [41 x i8] c"android/widget/LinearLayout$LayoutParams\00", align 1
@.tmr.44 = private unnamed_addr constant [24 x i8] c"android/widget/ListView\00", align 1
@.tmr.45 = private unnamed_addr constant [26 x i8] c"android/widget/ScrollView\00", align 1
@.tmr.46 = private unnamed_addr constant [21 x i8] c"android/widget/Space\00", align 1
@.tmr.47 = private unnamed_addr constant [17 x i8] c"android/util/Log\00", align 1
@.tmr.48 = private unnamed_addr constant [28 x i8] c"android/util/DisplayMetrics\00", align 1
@.tmr.49 = private unnamed_addr constant [26 x i8] c"android/util/AttributeSet\00", align 1
@.tmr.50 = private unnamed_addr constant [18 x i8] c"android/util/Pair\00", align 1
@.tmr.51 = private unnamed_addr constant [22 x i8] c"android/util/Rational\00", align 1
@.tmr.52 = private unnamed_addr constant [25 x i8] c"android/util/SparseArray\00", align 1
@.tmr.53 = private unnamed_addr constant [30 x i8] c"android/text/ClipboardManager\00", align 1
@.tmr.54 = private unnamed_addr constant [41 x i8] c"mono/android/text/TextWatcherImplementor\00", align 1
@.tmr.55 = private unnamed_addr constant [22 x i8] c"android/text/Editable\00", align 1
@.tmr.56 = private unnamed_addr constant [22 x i8] c"android/text/GetChars\00", align 1
@.tmr.57 = private unnamed_addr constant [25 x i8] c"android/text/InputFilter\00", align 1
@.tmr.58 = private unnamed_addr constant [24 x i8] c"android/text/NoCopySpan\00", align 1
@.tmr.59 = private unnamed_addr constant [23 x i8] c"android/text/Spannable\00", align 1
@.tmr.60 = private unnamed_addr constant [21 x i8] c"android/text/Spanned\00", align 1
@.tmr.61 = private unnamed_addr constant [25 x i8] c"android/text/TextWatcher\00", align 1
@.tmr.62 = private unnamed_addr constant [20 x i8] c"android/text/Layout\00", align 1
@.tmr.63 = private unnamed_addr constant [30 x i8] c"android/text/Layout$Alignment\00", align 1
@.tmr.64 = private unnamed_addr constant [29 x i8] c"android/text/SpannableString\00", align 1
@.tmr.65 = private unnamed_addr constant [36 x i8] c"android/text/SpannableStringBuilder\00", align 1
@.tmr.66 = private unnamed_addr constant [37 x i8] c"android/text/SpannableStringInternal\00", align 1
@.tmr.67 = private unnamed_addr constant [23 x i8] c"android/text/TextPaint\00", align 1
@.tmr.68 = private unnamed_addr constant [23 x i8] c"android/text/TextUtils\00", align 1
@.tmr.69 = private unnamed_addr constant [34 x i8] c"android/text/TextUtils$TruncateAt\00", align 1
@.tmr.70 = private unnamed_addr constant [34 x i8] c"android/text/style/CharacterStyle\00", align 1
@.tmr.71 = private unnamed_addr constant [33 x i8] c"android/text/style/ClickableSpan\00", align 1
@.tmr.72 = private unnamed_addr constant [39 x i8] c"android/text/style/ForegroundColorSpan\00", align 1
@.tmr.73 = private unnamed_addr constant [39 x i8] c"android/text/style/MetricAffectingSpan\00", align 1
@.tmr.74 = private unnamed_addr constant [29 x i8] c"android/text/style/StyleSpan\00", align 1
@.tmr.75 = private unnamed_addr constant [39 x i8] c"android/text/method/BaseMovementMethod\00", align 1
@.tmr.76 = private unnamed_addr constant [35 x i8] c"android/text/method/MovementMethod\00", align 1
@.tmr.77 = private unnamed_addr constant [39 x i8] c"android/text/method/LinkMovementMethod\00", align 1
@.tmr.78 = private unnamed_addr constant [44 x i8] c"android/text/method/ScrollingMovementMethod\00", align 1
@.tmr.79 = private unnamed_addr constant [21 x i8] c"android/opengl/EGL14\00", align 1
@.tmr.80 = private unnamed_addr constant [25 x i8] c"android/opengl/EGLConfig\00", align 1
@.tmr.81 = private unnamed_addr constant [26 x i8] c"android/opengl/EGLContext\00", align 1
@.tmr.82 = private unnamed_addr constant [26 x i8] c"android/opengl/EGLDisplay\00", align 1
@.tmr.83 = private unnamed_addr constant [31 x i8] c"android/opengl/EGLObjectHandle\00", align 1
@.tmr.84 = private unnamed_addr constant [26 x i8] c"android/opengl/EGLSurface\00", align 1
@.tmr.85 = private unnamed_addr constant [22 x i8] c"android/opengl/GLES10\00", align 1
@.tmr.86 = private unnamed_addr constant [22 x i8] c"android/opengl/GLES20\00", align 1
@.tmr.87 = private unnamed_addr constant [19 x i8] c"android/os/Handler\00", align 1
@.tmr.88 = private unnamed_addr constant [28 x i8] c"android/os/Handler$Callback\00", align 1
@.tmr.89 = private unnamed_addr constant [19 x i8] c"android/os/Message\00", align 1
@.tmr.90 = private unnamed_addr constant [22 x i8] c"android/os/BaseBundle\00", align 1
@.tmr.91 = private unnamed_addr constant [17 x i8] c"android/os/Build\00", align 1
@.tmr.92 = private unnamed_addr constant [25 x i8] c"android/os/Build$VERSION\00", align 1
@.tmr.93 = private unnamed_addr constant [18 x i8] c"android/os/Bundle\00", align 1
@.tmr.94 = private unnamed_addr constant [30 x i8] c"android/os/CancellationSignal\00", align 1
@.tmr.95 = private unnamed_addr constant [34 x i8] c"android/os/IBinder$DeathRecipient\00", align 1
@.tmr.96 = private unnamed_addr constant [19 x i8] c"android/os/IBinder\00", align 1
@.tmr.97 = private unnamed_addr constant [45 x i8] c"android/os/IBinder$FrozenStateChangeCallback\00", align 1
@.tmr.98 = private unnamed_addr constant [22 x i8] c"android/os/IInterface\00", align 1
@.tmr.99 = private unnamed_addr constant [30 x i8] c"android/os/Parcelable$Creator\00", align 1
@.tmr.100 = private unnamed_addr constant [18 x i8] c"android/os/Looper\00", align 1
@.tmr.101 = private unnamed_addr constant [18 x i8] c"android/os/Parcel\00", align 1
@.tmr.102 = private unnamed_addr constant [29 x i8] c"android/os/PersistableBundle\00", align 1
@.tmr.103 = private unnamed_addr constant [27 x i8] c"android/media/AudioManager\00", align 1
@.tmr.104 = private unnamed_addr constant [25 x i8] c"android/media/AudioTrack\00", align 1
@.tmr.105 = private unnamed_addr constant [37 x i8] c"android/media/MediaMetadataRetriever\00", align 1
@.tmr.106 = private unnamed_addr constant [26 x i8] c"android/media/MediaPlayer\00", align 1
@.tmr.107 = private unnamed_addr constant [52 x i8] c"android/media/MediaPlayer$OnBufferingUpdateListener\00", align 1
@.tmr.108 = private unnamed_addr constant [47 x i8] c"android/media/MediaPlayer$OnCompletionListener\00", align 1
@.tmr.109 = private unnamed_addr constant [42 x i8] c"android/media/MediaPlayer$OnErrorListener\00", align 1
@.tmr.110 = private unnamed_addr constant [41 x i8] c"android/media/MediaPlayer$OnInfoListener\00", align 1
@.tmr.111 = private unnamed_addr constant [45 x i8] c"android/media/MediaPlayer$OnPreparedListener\00", align 1
@.tmr.112 = private unnamed_addr constant [30 x i8] c"android/media/AudioAttributes\00", align 1
@.tmr.113 = private unnamed_addr constant [38 x i8] c"android/media/AudioAttributes$Builder\00", align 1
@.tmr.114 = private unnamed_addr constant [30 x i8] c"android/media/AudioDeviceInfo\00", align 1
@.tmr.115 = private unnamed_addr constant [25 x i8] c"android/media/MediaCodec\00", align 1
@.tmr.116 = private unnamed_addr constant [36 x i8] c"android/media/MediaCodec$BufferInfo\00", align 1
@.tmr.117 = private unnamed_addr constant [36 x i8] c"android/media/MediaCodec$CryptoInfo\00", align 1
@.tmr.118 = private unnamed_addr constant [29 x i8] c"android/media/MediaCodecInfo\00", align 1
@.tmr.119 = private unnamed_addr constant [47 x i8] c"android/media/MediaCodecInfo$CodecCapabilities\00", align 1
@.tmr.120 = private unnamed_addr constant [47 x i8] c"android/media/MediaCodecInfo$CodecProfileLevel\00", align 1
@.tmr.121 = private unnamed_addr constant [29 x i8] c"android/media/MediaCodecList\00", align 1
@.tmr.122 = private unnamed_addr constant [26 x i8] c"android/media/MediaCrypto\00", align 1
@.tmr.123 = private unnamed_addr constant [26 x i8] c"android/media/MediaFormat\00", align 1
@.tmr.124 = private unnamed_addr constant [35 x i8] c"android/media/metrics/LogSessionId\00", align 1
@.tmr.125 = private unnamed_addr constant [35 x i8] c"android/animation/TimeInterpolator\00", align 1
@.tmr.126 = private unnamed_addr constant [40 x i8] c"android/view/WindowManager$LayoutParams\00", align 1
@.tmr.127 = private unnamed_addr constant [18 x i8] c"android/view/View\00", align 1
@.tmr.128 = private unnamed_addr constant [30 x i8] c"android/view/View$MeasureSpec\00", align 1
@.tmr.129 = private unnamed_addr constant [46 x i8] c"android/view/View$OnAttachStateChangeListener\00", align 1
@.tmr.130 = private unnamed_addr constant [34 x i8] c"android/view/View$OnClickListener\00", align 1
@.tmr.131 = private unnamed_addr constant [50 x i8] c"mono/android/view/View_OnClickListenerImplementor\00", align 1
@.tmr.132 = private unnamed_addr constant [40 x i8] c"android/view/View$OnFocusChangeListener\00", align 1
@.tmr.133 = private unnamed_addr constant [56 x i8] c"mono/android/view/View_OnFocusChangeListenerImplementor\00", align 1
@.tmr.134 = private unnamed_addr constant [41 x i8] c"android/view/View$OnLayoutChangeListener\00", align 1
@.tmr.135 = private unnamed_addr constant [57 x i8] c"mono/android/view/View_OnLayoutChangeListenerImplementor\00", align 1
@.tmr.136 = private unnamed_addr constant [38 x i8] c"android/view/View$OnLongClickListener\00", align 1
@.tmr.137 = private unnamed_addr constant [54 x i8] c"mono/android/view/View_OnLongClickListenerImplementor\00", align 1
@.tmr.138 = private unnamed_addr constant [34 x i8] c"android/view/View$OnTouchListener\00", align 1
@.tmr.139 = private unnamed_addr constant [50 x i8] c"mono/android/view/View_OnTouchListenerImplementor\00", align 1
@.tmr.140 = private unnamed_addr constant [22 x i8] c"android/view/KeyEvent\00", align 1
@.tmr.141 = private unnamed_addr constant [25 x i8] c"android/view/MotionEvent\00", align 1
@.tmr.142 = private unnamed_addr constant [30 x i8] c"android/view/ViewTreeObserver\00", align 1
@.tmr.143 = private unnamed_addr constant [53 x i8] c"android/view/ViewTreeObserver$OnGlobalLayoutListener\00", align 1
@.tmr.144 = private unnamed_addr constant [20 x i8] c"android/view/Window\00", align 1
@.tmr.145 = private unnamed_addr constant [24 x i8] c"android/view/ActionMode\00", align 1
@.tmr.146 = private unnamed_addr constant [33 x i8] c"android/view/ActionMode$Callback\00", align 1
@.tmr.147 = private unnamed_addr constant [28 x i8] c"android/view/ActionProvider\00", align 1
@.tmr.148 = private unnamed_addr constant [27 x i8] c"android/view/Choreographer\00", align 1
@.tmr.149 = private unnamed_addr constant [33 x i8] c"android/view/ContextThemeWrapper\00", align 1
@.tmr.150 = private unnamed_addr constant [21 x i8] c"android/view/Display\00", align 1
@.tmr.151 = private unnamed_addr constant [37 x i8] c"android/view/Display$HdrCapabilities\00", align 1
@.tmr.152 = private unnamed_addr constant [26 x i8] c"android/view/Display$Mode\00", align 1
@.tmr.153 = private unnamed_addr constant [27 x i8] c"android/view/DisplayCutout\00", align 1
@.tmr.154 = private unnamed_addr constant [29 x i8] c"android/view/GestureDetector\00", align 1
@.tmr.155 = private unnamed_addr constant [47 x i8] c"android/view/GestureDetector$OnGestureListener\00", align 1
@.tmr.156 = private unnamed_addr constant [53 x i8] c"android/view/GestureDetector$SimpleOnGestureListener\00", align 1
@.tmr.157 = private unnamed_addr constant [41 x i8] c"android/view/ContextMenu$ContextMenuInfo\00", align 1
@.tmr.158 = private unnamed_addr constant [25 x i8] c"android/view/ContextMenu\00", align 1
@.tmr.159 = private unnamed_addr constant [18 x i8] c"android/view/Menu\00", align 1
@.tmr.160 = private unnamed_addr constant [45 x i8] c"android/view/MenuItem$OnActionExpandListener\00", align 1
@.tmr.161 = private unnamed_addr constant [46 x i8] c"android/view/MenuItem$OnMenuItemClickListener\00", align 1
@.tmr.162 = private unnamed_addr constant [22 x i8] c"android/view/MenuItem\00", align 1
@.tmr.163 = private unnamed_addr constant [24 x i8] c"android/view/InputEvent\00", align 1
@.tmr.164 = private unnamed_addr constant [21 x i8] c"android/view/SubMenu\00", align 1
@.tmr.165 = private unnamed_addr constant [41 x i8] c"android/view/SurfaceControlInputReceiver\00", align 1
@.tmr.166 = private unnamed_addr constant [36 x i8] c"android/view/SurfaceHolder$Callback\00", align 1
@.tmr.167 = private unnamed_addr constant [27 x i8] c"android/view/SurfaceHolder\00", align 1
@.tmr.168 = private unnamed_addr constant [25 x i8] c"android/view/ViewManager\00", align 1
@.tmr.169 = private unnamed_addr constant [24 x i8] c"android/view/ViewParent\00", align 1
@.tmr.170 = private unnamed_addr constant [45 x i8] c"android/view/WindowInsetsAnimationController\00", align 1
@.tmr.171 = private unnamed_addr constant [50 x i8] c"android/view/WindowInsetsAnimationControlListener\00", align 1
@.tmr.172 = private unnamed_addr constant [36 x i8] c"android/view/WindowInsetsController\00", align 1
@.tmr.173 = private unnamed_addr constant [72 x i8] c"android/view/WindowInsetsController$OnControllableInsetsChangedListener\00", align 1
@.tmr.174 = private unnamed_addr constant [27 x i8] c"android/view/WindowManager\00", align 1
@.tmr.175 = private unnamed_addr constant [27 x i8] c"android/view/RoundedCorner\00", align 1
@.tmr.176 = private unnamed_addr constant [21 x i8] c"android/view/Surface\00", align 1
@.tmr.177 = private unnamed_addr constant [28 x i8] c"android/view/SurfaceControl\00", align 1
@.tmr.178 = private unnamed_addr constant [25 x i8] c"android/view/SurfaceView\00", align 1
@.tmr.179 = private unnamed_addr constant [25 x i8] c"android/view/TextureView\00", align 1
@.tmr.180 = private unnamed_addr constant [48 x i8] c"android/view/TextureView$SurfaceTextureListener\00", align 1
@.tmr.181 = private unnamed_addr constant [23 x i8] c"android/view/ViewGroup\00", align 1
@.tmr.182 = private unnamed_addr constant [36 x i8] c"android/view/ViewGroup$LayoutParams\00", align 1
@.tmr.183 = private unnamed_addr constant [42 x i8] c"android/view/ViewGroup$MarginLayoutParams\00", align 1
@.tmr.184 = private unnamed_addr constant [34 x i8] c"android/view/ViewPropertyAnimator\00", align 1
@.tmr.185 = private unnamed_addr constant [26 x i8] c"android/view/WindowInsets\00", align 1
@.tmr.186 = private unnamed_addr constant [31 x i8] c"android/view/WindowInsets$Type\00", align 1
@.tmr.187 = private unnamed_addr constant [27 x i8] c"android/view/WindowMetrics\00", align 1
@.tmr.188 = private unnamed_addr constant [33 x i8] c"android/view/animation/Animation\00", align 1
@.tmr.189 = private unnamed_addr constant [40 x i8] c"android/view/animation/BaseInterpolator\00", align 1
@.tmr.190 = private unnamed_addr constant [46 x i8] c"android/view/animation/DecelerateInterpolator\00", align 1
@.tmr.191 = private unnamed_addr constant [36 x i8] c"android/view/animation/Interpolator\00", align 1
@.tmr.192 = private unnamed_addr constant [42 x i8] c"android/view/animation/TranslateAnimation\00", align 1
@.tmr.193 = private unnamed_addr constant [46 x i8] c"android/view/accessibility/AccessibilityEvent\00", align 1
@.tmr.194 = private unnamed_addr constant [47 x i8] c"android/view/accessibility/AccessibilityRecord\00", align 1
@.tmr.195 = private unnamed_addr constant [35 x i8] c"android/telephony/TelephonyManager\00", align 1
@.tmr.196 = private unnamed_addr constant [40 x i8] c"mono/android/runtime/InputStreamAdapter\00", align 1
@.tmr.197 = private unnamed_addr constant [31 x i8] c"mono/android/runtime/JavaArray\00", align 1
@.tmr.198 = private unnamed_addr constant [21 x i8] c"java/util/Collection\00", align 1
@.tmr.199 = private unnamed_addr constant [18 x i8] c"java/util/HashMap\00", align 1
@.tmr.200 = private unnamed_addr constant [20 x i8] c"java/util/ArrayList\00", align 1
@.tmr.201 = private unnamed_addr constant [32 x i8] c"mono/android/runtime/JavaObject\00", align 1
@.tmr.202 = private unnamed_addr constant [35 x i8] c"android/runtime/JavaProxyThrowable\00", align 1
@.tmr.203 = private unnamed_addr constant [18 x i8] c"java/util/HashSet\00", align 1
@.tmr.204 = private unnamed_addr constant [41 x i8] c"mono/android/runtime/OutputStreamAdapter\00", align 1
@.tmr.205 = private unnamed_addr constant [32 x i8] c"android/net/ConnectivityManager\00", align 1
@.tmr.206 = private unnamed_addr constant [48 x i8] c"android/net/ConnectivityManager$NetworkCallback\00", align 1
@.tmr.207 = private unnamed_addr constant [20 x i8] c"android/net/Network\00", align 1
@.tmr.208 = private unnamed_addr constant [32 x i8] c"android/net/NetworkCapabilities\00", align 1
@.tmr.209 = private unnamed_addr constant [27 x i8] c"android/net/NetworkRequest\00", align 1
@.tmr.210 = private unnamed_addr constant [35 x i8] c"android/net/NetworkRequest$Builder\00", align 1
@.tmr.211 = private unnamed_addr constant [16 x i8] c"android/net/Uri\00", align 1
@.tmr.212 = private unnamed_addr constant [44 x i8] c"android/net/http/X509TrustManagerExtensions\00", align 1
@.tmr.213 = private unnamed_addr constant [24 x i8] c"android/graphics/Bitmap\00", align 1
@.tmr.214 = private unnamed_addr constant [31 x i8] c"android/graphics/Bitmap$Config\00", align 1
@.tmr.215 = private unnamed_addr constant [24 x i8] c"android/graphics/Canvas\00", align 1
@.tmr.216 = private unnamed_addr constant [31 x i8] c"android/graphics/BitmapFactory\00", align 1
@.tmr.217 = private unnamed_addr constant [27 x i8] c"android/graphics/BlendMode\00", align 1
@.tmr.218 = private unnamed_addr constant [29 x i8] c"android/graphics/ColorFilter\00", align 1
@.tmr.219 = private unnamed_addr constant [23 x i8] c"android/graphics/Color\00", align 1
@.tmr.220 = private unnamed_addr constant [24 x i8] c"android/graphics/Insets\00", align 1
@.tmr.221 = private unnamed_addr constant [23 x i8] c"android/graphics/Paint\00", align 1
@.tmr.222 = private unnamed_addr constant [29 x i8] c"android/graphics/Paint$Align\00", align 1
@.tmr.223 = private unnamed_addr constant [27 x i8] c"android/graphics/Paint$Cap\00", align 1
@.tmr.224 = private unnamed_addr constant [35 x i8] c"android/graphics/Paint$FontMetrics\00", align 1
@.tmr.225 = private unnamed_addr constant [28 x i8] c"android/graphics/Paint$Join\00", align 1
@.tmr.226 = private unnamed_addr constant [29 x i8] c"android/graphics/Paint$Style\00", align 1
@.tmr.227 = private unnamed_addr constant [22 x i8] c"android/graphics/Path\00", align 1
@.tmr.228 = private unnamed_addr constant [23 x i8] c"android/graphics/Point\00", align 1
@.tmr.229 = private unnamed_addr constant [28 x i8] c"android/graphics/PorterDuff\00", align 1
@.tmr.230 = private unnamed_addr constant [33 x i8] c"android/graphics/PorterDuff$Mode\00", align 1
@.tmr.231 = private unnamed_addr constant [22 x i8] c"android/graphics/Rect\00", align 1
@.tmr.232 = private unnamed_addr constant [23 x i8] c"android/graphics/RectF\00", align 1
@.tmr.233 = private unnamed_addr constant [32 x i8] c"android/graphics/SurfaceTexture\00", align 1
@.tmr.234 = private unnamed_addr constant [57 x i8] c"android/graphics/SurfaceTexture$OnFrameAvailableListener\00", align 1
@.tmr.235 = private unnamed_addr constant [26 x i8] c"android/graphics/Typeface\00", align 1
@.tmr.236 = private unnamed_addr constant [35 x i8] c"android/graphics/drawable/Drawable\00", align 1
@.tmr.237 = private unnamed_addr constant [44 x i8] c"android/graphics/drawable/DrawableContainer\00", align 1
@.tmr.238 = private unnamed_addr constant [40 x i8] c"android/graphics/drawable/InsetDrawable\00", align 1
@.tmr.239 = private unnamed_addr constant [40 x i8] c"android/graphics/drawable/LayerDrawable\00", align 1
@.tmr.240 = private unnamed_addr constant [40 x i8] c"android/graphics/drawable/ColorDrawable\00", align 1
@.tmr.241 = private unnamed_addr constant [42 x i8] c"android/graphics/drawable/DrawableWrapper\00", align 1
@.tmr.242 = private unnamed_addr constant [43 x i8] c"android/graphics/drawable/GradientDrawable\00", align 1
@.tmr.243 = private unnamed_addr constant [55 x i8] c"android/graphics/drawable/GradientDrawable$Orientation\00", align 1
@.tmr.244 = private unnamed_addr constant [31 x i8] c"android/graphics/drawable/Icon\00", align 1
@.tmr.245 = private unnamed_addr constant [44 x i8] c"android/graphics/drawable/StateListDrawable\00", align 1
@.tmr.246 = private unnamed_addr constant [24 x i8] c"android/content/Context\00", align 1
@.tmr.247 = private unnamed_addr constant [23 x i8] c"android/content/Intent\00", align 1
@.tmr.248 = private unnamed_addr constant [34 x i8] c"android/content/BroadcastReceiver\00", align 1
@.tmr.249 = private unnamed_addr constant [33 x i8] c"android/content/ClipboardManager\00", align 1
@.tmr.250 = private unnamed_addr constant [25 x i8] c"android/content/ClipData\00", align 1
@.tmr.251 = private unnamed_addr constant [30 x i8] c"android/content/ComponentName\00", align 1
@.tmr.252 = private unnamed_addr constant [32 x i8] c"android/content/ContentResolver\00", align 1
@.tmr.253 = private unnamed_addr constant [31 x i8] c"android/content/ContextWrapper\00", align 1
@.tmr.254 = private unnamed_addr constant [29 x i8] c"android/content/IntentFilter\00", align 1
@.tmr.255 = private unnamed_addr constant [41 x i8] c"android/content/SharedPreferences$Editor\00", align 1
@.tmr.256 = private unnamed_addr constant [67 x i8] c"android/content/SharedPreferences$OnSharedPreferenceChangeListener\00", align 1
@.tmr.257 = private unnamed_addr constant [34 x i8] c"android/content/SharedPreferences\00", align 1
@.tmr.258 = private unnamed_addr constant [40 x i8] c"android/content/res/AssetFileDescriptor\00", align 1
@.tmr.259 = private unnamed_addr constant [33 x i8] c"android/content/res/AssetManager\00", align 1
@.tmr.260 = private unnamed_addr constant [35 x i8] c"android/content/res/ColorStateList\00", align 1
@.tmr.261 = private unnamed_addr constant [34 x i8] c"android/content/res/Configuration\00", align 1
@.tmr.262 = private unnamed_addr constant [30 x i8] c"android/content/res/Resources\00", align 1
@.tmr.263 = private unnamed_addr constant [34 x i8] c"android/content/pm/PackageManager\00", align 1
@.tmr.264 = private unnamed_addr constant [35 x i8] c"android/content/pm/ApplicationInfo\00", align 1
@.tmr.265 = private unnamed_addr constant [31 x i8] c"android/content/pm/PackageInfo\00", align 1
@.tmr.266 = private unnamed_addr constant [35 x i8] c"android/content/pm/PackageItemInfo\00", align 1
@.tmr.267 = private unnamed_addr constant [21 x i8] c"android/app/Activity\00", align 1
@.tmr.268 = private unnamed_addr constant [28 x i8] c"android/app/ActivityManager\00", align 1
@.tmr.269 = private unnamed_addr constant [39 x i8] c"android/app/ActivityManager$MemoryInfo\00", align 1
@.tmr.270 = private unnamed_addr constant [24 x i8] c"android/app/Application\00", align 1
@.tmr.271 = private unnamed_addr constant [25 x i8] c"android/app/Notification\00", align 1
@.tmr.272 = private unnamed_addr constant [33 x i8] c"android/app/Notification$Builder\00", align 1
@.tmr.273 = private unnamed_addr constant [32 x i8] c"android/app/NotificationManager\00", align 1
@.tmr.274 = private unnamed_addr constant [32 x i8] c"android/app/NotificationChannel\00", align 1
@.tmr.275 = private unnamed_addr constant [26 x i8] c"android/app/PendingIntent\00", align 1
@.tmr.276 = private unnamed_addr constant [35 x i8] c"android/app/PictureInPictureParams\00", align 1
@.tmr.277 = private unnamed_addr constant [43 x i8] c"android/app/PictureInPictureParams$Builder\00", align 1
@.tmr.278 = private unnamed_addr constant [25 x i8] c"android/app/RemoteAction\00", align 1
@.tmr.279 = private unnamed_addr constant [20 x i8] c"android/app/Service\00", align 1
@.tmr.280 = private unnamed_addr constant [26 x i8] c"java/net/ConnectException\00", align 1
@.tmr.281 = private unnamed_addr constant [27 x i8] c"java/net/HttpURLConnection\00", align 1
@.tmr.282 = private unnamed_addr constant [27 x i8] c"java/net/InetSocketAddress\00", align 1
@.tmr.283 = private unnamed_addr constant [27 x i8] c"java/net/ProtocolException\00", align 1
@.tmr.284 = private unnamed_addr constant [15 x i8] c"java/net/Proxy\00", align 1
@.tmr.285 = private unnamed_addr constant [20 x i8] c"java/net/Proxy$Type\00", align 1
@.tmr.286 = private unnamed_addr constant [16 x i8] c"java/net/Socket\00", align 1
@.tmr.287 = private unnamed_addr constant [23 x i8] c"java/net/SocketAddress\00", align 1
@.tmr.288 = private unnamed_addr constant [25 x i8] c"java/net/SocketException\00", align 1
@.tmr.289 = private unnamed_addr constant [32 x i8] c"java/net/SocketTimeoutException\00", align 1
@.tmr.290 = private unnamed_addr constant [33 x i8] c"java/net/UnknownServiceException\00", align 1
@.tmr.291 = private unnamed_addr constant [13 x i8] c"java/net/URL\00", align 1
@.tmr.292 = private unnamed_addr constant [23 x i8] c"java/net/URLConnection\00", align 1
@.tmr.293 = private unnamed_addr constant [39 x i8] c"java/security/GeneralSecurityException\00", align 1
@.tmr.294 = private unnamed_addr constant [18 x i8] c"java/security/Key\00", align 1
@.tmr.295 = private unnamed_addr constant [24 x i8] c"java/security/Principal\00", align 1
@.tmr.296 = private unnamed_addr constant [25 x i8] c"java/security/PrivateKey\00", align 1
@.tmr.297 = private unnamed_addr constant [25 x i8] c"java/security/KeyFactory\00", align 1
@.tmr.298 = private unnamed_addr constant [23 x i8] c"java/security/KeyStore\00", align 1
@.tmr.299 = private unnamed_addr constant [27 x i8] c"java/security/SecureRandom\00", align 1
@.tmr.300 = private unnamed_addr constant [34 x i8] c"java/security/spec/EncodedKeySpec\00", align 1
@.tmr.301 = private unnamed_addr constant [27 x i8] c"java/security/spec/KeySpec\00", align 1
@.tmr.302 = private unnamed_addr constant [39 x i8] c"java/security/spec/PKCS8EncodedKeySpec\00", align 1
@.tmr.303 = private unnamed_addr constant [31 x i8] c"java/security/cert/Certificate\00", align 1
@.tmr.304 = private unnamed_addr constant [40 x i8] c"java/security/cert/CertificateException\00", align 1
@.tmr.305 = private unnamed_addr constant [35 x i8] c"java/security/cert/X509Certificate\00", align 1
@.tmr.306 = private unnamed_addr constant [16 x i8] c"java/nio/Buffer\00", align 1
@.tmr.307 = private unnamed_addr constant [20 x i8] c"java/nio/ByteBuffer\00", align 1
@.tmr.308 = private unnamed_addr constant [19 x i8] c"java/nio/ByteOrder\00", align 1
@.tmr.309 = private unnamed_addr constant [21 x i8] c"java/nio/FloatBuffer\00", align 1
@.tmr.310 = private unnamed_addr constant [21 x i8] c"java/nio/ShortBuffer\00", align 1
@.tmr.311 = private unnamed_addr constant [25 x i8] c"java/nio/charset/Charset\00", align 1
@.tmr.312 = private unnamed_addr constant [30 x i8] c"java/nio/channels/FileChannel\00", align 1
@.tmr.313 = private unnamed_addr constant [51 x i8] c"java/nio/channels/spi/AbstractInterruptibleChannel\00", align 1
@.tmr.314 = private unnamed_addr constant [13 x i8] c"java/io/File\00", align 1
@.tmr.315 = private unnamed_addr constant [23 x i8] c"java/io/FileDescriptor\00", align 1
@.tmr.316 = private unnamed_addr constant [24 x i8] c"java/io/FileInputStream\00", align 1
@.tmr.317 = private unnamed_addr constant [20 x i8] c"java/io/InputStream\00", align 1
@.tmr.318 = private unnamed_addr constant [31 x i8] c"java/io/InterruptedIOException\00", align 1
@.tmr.319 = private unnamed_addr constant [20 x i8] c"java/io/IOException\00", align 1
@.tmr.320 = private unnamed_addr constant [21 x i8] c"java/io/Serializable\00", align 1
@.tmr.321 = private unnamed_addr constant [21 x i8] c"java/io/OutputStream\00", align 1
@.tmr.322 = private unnamed_addr constant [15 x i8] c"java/util/List\00", align 1
@.tmr.323 = private unnamed_addr constant [29 x i8] c"java/util/AbstractCollection\00", align 1
@.tmr.324 = private unnamed_addr constant [21 x i8] c"java/util/Comparator\00", align 1
@.tmr.325 = private unnamed_addr constant [22 x i8] c"java/util/Enumeration\00", align 1
@.tmr.326 = private unnamed_addr constant [19 x i8] c"java/util/Iterator\00", align 1
@.tmr.327 = private unnamed_addr constant [23 x i8] c"java/util/ListIterator\00", align 1
@.tmr.328 = private unnamed_addr constant [20 x i8] c"java/util/Map$Entry\00", align 1
@.tmr.329 = private unnamed_addr constant [14 x i8] c"java/util/Map\00", align 1
@.tmr.330 = private unnamed_addr constant [30 x i8] c"java/util/SequencedCollection\00", align 1
@.tmr.331 = private unnamed_addr constant [22 x i8] c"java/util/Spliterator\00", align 1
@.tmr.332 = private unnamed_addr constant [17 x i8] c"java/util/Random\00", align 1
@.tmr.333 = private unnamed_addr constant [15 x i8] c"java/util/UUID\00", align 1
@.tmr.334 = private unnamed_addr constant [43 x i8] c"java/util/stream/Collector$Characteristics\00", align 1
@.tmr.335 = private unnamed_addr constant [27 x i8] c"java/util/stream/Collector\00", align 1
@.tmr.336 = private unnamed_addr constant [30 x i8] c"java/util/function/BiConsumer\00", align 1
@.tmr.337 = private unnamed_addr constant [30 x i8] c"java/util/function/BiFunction\00", align 1
@.tmr.338 = private unnamed_addr constant [34 x i8] c"java/util/function/BinaryOperator\00", align 1
@.tmr.339 = private unnamed_addr constant [28 x i8] c"java/util/function/Consumer\00", align 1
@.tmr.340 = private unnamed_addr constant [28 x i8] c"java/util/function/Function\00", align 1
@.tmr.341 = private unnamed_addr constant [31 x i8] c"java/util/function/IntConsumer\00", align 1
@.tmr.342 = private unnamed_addr constant [31 x i8] c"java/util/function/IntFunction\00", align 1
@.tmr.343 = private unnamed_addr constant [29 x i8] c"java/util/function/Predicate\00", align 1
@.tmr.344 = private unnamed_addr constant [28 x i8] c"java/util/function/Supplier\00", align 1
@.tmr.345 = private unnamed_addr constant [36 x i8] c"java/util/function/ToDoubleFunction\00", align 1
@.tmr.346 = private unnamed_addr constant [33 x i8] c"java/util/function/ToIntFunction\00", align 1
@.tmr.347 = private unnamed_addr constant [34 x i8] c"java/util/function/ToLongFunction\00", align 1
@.tmr.348 = private unnamed_addr constant [33 x i8] c"java/util/function/UnaryOperator\00", align 1
@.tmr.349 = private unnamed_addr constant [30 x i8] c"java/util/concurrent/Executor\00", align 1
@.tmr.350 = private unnamed_addr constant [28 x i8] c"java/util/concurrent/Future\00", align 1
@.tmr.351 = private unnamed_addr constant [34 x i8] c"java/util/concurrent/Future$State\00", align 1
@.tmr.352 = private unnamed_addr constant [30 x i8] c"java/util/concurrent/TimeUnit\00", align 1
@.tmr.353 = private unnamed_addr constant [18 x i8] c"java/lang/Boolean\00", align 1
@.tmr.354 = private unnamed_addr constant [15 x i8] c"java/lang/Byte\00", align 1
@.tmr.355 = private unnamed_addr constant [20 x i8] c"java/lang/Character\00", align 1
@.tmr.356 = private unnamed_addr constant [16 x i8] c"java/lang/Class\00", align 1
@.tmr.357 = private unnamed_addr constant [33 x i8] c"java/lang/ClassNotFoundException\00", align 1
@.tmr.358 = private unnamed_addr constant [17 x i8] c"java/lang/Double\00", align 1
@.tmr.359 = private unnamed_addr constant [20 x i8] c"java/lang/Exception\00", align 1
@.tmr.360 = private unnamed_addr constant [16 x i8] c"java/lang/Float\00", align 1
@.tmr.361 = private unnamed_addr constant [23 x i8] c"java/lang/CharSequence\00", align 1
@.tmr.362 = private unnamed_addr constant [18 x i8] c"java/lang/Integer\00", align 1
@.tmr.363 = private unnamed_addr constant [15 x i8] c"java/lang/Long\00", align 1
@.tmr.364 = private unnamed_addr constant [17 x i8] c"java/lang/Object\00", align 1
@.tmr.365 = private unnamed_addr constant [24 x i8] c"mono/java/lang/Runnable\00", align 1
@.tmr.366 = private unnamed_addr constant [27 x i8] c"java/lang/RuntimeException\00", align 1
@.tmr.367 = private unnamed_addr constant [16 x i8] c"java/lang/Short\00", align 1
@.tmr.368 = private unnamed_addr constant [17 x i8] c"java/lang/String\00", align 1
@.tmr.369 = private unnamed_addr constant [17 x i8] c"java/lang/Thread\00", align 1
@.tmr.370 = private unnamed_addr constant [35 x i8] c"mono/java/lang/RunnableImplementor\00", align 1
@.tmr.371 = private unnamed_addr constant [42 x i8] c"java/lang/Thread$UncaughtExceptionHandler\00", align 1
@.tmr.372 = private unnamed_addr constant [20 x i8] c"java/lang/Throwable\00", align 1
@.tmr.373 = private unnamed_addr constant [29 x i8] c"java/lang/ClassCastException\00", align 1
@.tmr.374 = private unnamed_addr constant [15 x i8] c"java/lang/Enum\00", align 1
@.tmr.375 = private unnamed_addr constant [16 x i8] c"java/lang/Error\00", align 1
@.tmr.376 = private unnamed_addr constant [21 x i8] c"java/lang/Appendable\00", align 1
@.tmr.377 = private unnamed_addr constant [19 x i8] c"java/lang/Iterable\00", align 1
@.tmr.378 = private unnamed_addr constant [35 x i8] c"java/lang/IllegalArgumentException\00", align 1
@.tmr.379 = private unnamed_addr constant [32 x i8] c"java/lang/IllegalStateException\00", align 1
@.tmr.380 = private unnamed_addr constant [36 x i8] c"java/lang/IndexOutOfBoundsException\00", align 1
@.tmr.381 = private unnamed_addr constant [19 x i8] c"java/lang/Runnable\00", align 1
@.tmr.382 = private unnamed_addr constant [23 x i8] c"java/lang/LinkageError\00", align 1
@.tmr.383 = private unnamed_addr constant [31 x i8] c"java/lang/NoClassDefFoundError\00", align 1
@.tmr.384 = private unnamed_addr constant [31 x i8] c"java/lang/NullPointerException\00", align 1
@.tmr.385 = private unnamed_addr constant [17 x i8] c"java/lang/Number\00", align 1
@.tmr.386 = private unnamed_addr constant [39 x i8] c"java/lang/ReflectiveOperationException\00", align 1
@.tmr.387 = private unnamed_addr constant [28 x i8] c"java/lang/SecurityException\00", align 1
@.tmr.388 = private unnamed_addr constant [28 x i8] c"java/lang/StackTraceElement\00", align 1
@.tmr.389 = private unnamed_addr constant [40 x i8] c"java/lang/UnsupportedOperationException\00", align 1
@.tmr.390 = private unnamed_addr constant [35 x i8] c"java/lang/reflect/AccessibleObject\00", align 1
@.tmr.391 = private unnamed_addr constant [29 x i8] c"java/lang/reflect/Executable\00", align 1
@.tmr.392 = private unnamed_addr constant [25 x i8] c"java/lang/reflect/Method\00", align 1
@.tmr.393 = private unnamed_addr constant [25 x i8] c"mono/android/TypeManager\00", align 1
@.tmr.394 = private unnamed_addr constant [20 x i8] c"[Ljava/lang/Object;\00", align 1
@.tmr.395 = private unnamed_addr constant [3 x i8] c"[Z\00", align 1
@.tmr.396 = private unnamed_addr constant [3 x i8] c"[B\00", align 1
@.tmr.397 = private unnamed_addr constant [3 x i8] c"[C\00", align 1
@.tmr.398 = private unnamed_addr constant [3 x i8] c"[S\00", align 1
@.tmr.399 = private unnamed_addr constant [3 x i8] c"[I\00", align 1
@.tmr.400 = private unnamed_addr constant [3 x i8] c"[J\00", align 1
@.tmr.401 = private unnamed_addr constant [3 x i8] c"[F\00", align 1
@.tmr.402 = private unnamed_addr constant [3 x i8] c"[D\00", align 1
@.tmr.403 = private unnamed_addr constant [37 x i8] c"net/dot/jni/internal/JavaProxyObject\00", align 1
@.tmr.404 = private unnamed_addr constant [40 x i8] c"net/dot/jni/internal/JavaProxyThrowable\00", align 1
@.tmr.405 = private unnamed_addr constant [24 x i8] c"net/dot/jni/ManagedPeer\00", align 1
@.tmr.406 = private unnamed_addr constant [36 x i8] c"androidx/media3/exoplayer/ExoPlayer\00", align 1
@.tmr.407 = private unnamed_addr constant [42 x i8] c"androidx/media3/exoplayer/CodecParameters\00", align 1
@.tmr.408 = private unnamed_addr constant [50 x i8] c"androidx/media3/exoplayer/CodecParameters$Builder\00", align 1
@.tmr.409 = private unnamed_addr constant [42 x i8] c"androidx/media3/exoplayer/DecoderCounters\00", align 1
@.tmr.410 = private unnamed_addr constant [49 x i8] c"androidx/media3/exoplayer/DecoderReuseEvaluation\00", align 1
@.tmr.411 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/DefaultLoadControl\00", align 1
@.tmr.412 = private unnamed_addr constant [53 x i8] c"androidx/media3/exoplayer/DefaultLoadControl$Builder\00", align 1
@.tmr.413 = private unnamed_addr constant [50 x i8] c"androidx/media3/exoplayer/DefaultRenderersFactory\00", align 1
@.tmr.414 = private unnamed_addr constant [39 x i8] c"androidx/media3/exoplayer/FormatHolder\00", align 1
@.tmr.415 = private unnamed_addr constant [56 x i8] c"androidx/media3/exoplayer/CodecParametersChangeListener\00", align 1
@.tmr.416 = private unnamed_addr constant [57 x i8] c"androidx/media3/exoplayer/ExoPlayer$AudioOffloadListener\00", align 1
@.tmr.417 = private unnamed_addr constant [44 x i8] c"androidx/media3/exoplayer/ExoPlayer$Builder\00", align 1
@.tmr.418 = private unnamed_addr constant [57 x i8] c"androidx/media3/exoplayer/ExoPlayer$PreloadConfiguration\00", align 1
@.tmr.419 = private unnamed_addr constant [51 x i8] c"androidx/media3/exoplayer/LivePlaybackSpeedControl\00", align 1
@.tmr.420 = private unnamed_addr constant [49 x i8] c"androidx/media3/exoplayer/LoadControl$Parameters\00", align 1
@.tmr.421 = private unnamed_addr constant [38 x i8] c"androidx/media3/exoplayer/LoadControl\00", align 1
@.tmr.422 = private unnamed_addr constant [37 x i8] c"androidx/media3/exoplayer/MediaClock\00", align 1
@.tmr.423 = private unnamed_addr constant [35 x i8] c"androidx/media3/exoplayer/Renderer\00", align 1
@.tmr.424 = private unnamed_addr constant [56 x i8] c"androidx/media3/exoplayer/RendererCapabilities$Listener\00", align 1
@.tmr.425 = private unnamed_addr constant [47 x i8] c"androidx/media3/exoplayer/RendererCapabilities\00", align 1
@.tmr.426 = private unnamed_addr constant [43 x i8] c"androidx/media3/exoplayer/RenderersFactory\00", align 1
@.tmr.427 = private unnamed_addr constant [57 x i8] c"androidx/media3/exoplayer/SuitableOutputChecker$Callback\00", align 1
@.tmr.428 = private unnamed_addr constant [48 x i8] c"androidx/media3/exoplayer/SuitableOutputChecker\00", align 1
@.tmr.429 = private unnamed_addr constant [38 x i8] c"androidx/media3/exoplayer/LoadingInfo\00", align 1
@.tmr.430 = private unnamed_addr constant [46 x i8] c"androidx/media3/exoplayer/LoadingInfo$Builder\00", align 1
@.tmr.431 = private unnamed_addr constant [49 x i8] c"androidx/media3/exoplayer/PlaybackLooperProvider\00", align 1
@.tmr.432 = private unnamed_addr constant [40 x i8] c"androidx/media3/exoplayer/PlayerMessage\00", align 1
@.tmr.433 = private unnamed_addr constant [47 x i8] c"androidx/media3/exoplayer/PlayerMessage$Sender\00", align 1
@.tmr.434 = private unnamed_addr constant [47 x i8] c"androidx/media3/exoplayer/PlayerMessage$Target\00", align 1
@.tmr.435 = private unnamed_addr constant [48 x i8] c"androidx/media3/exoplayer/RendererConfiguration\00", align 1
@.tmr.436 = private unnamed_addr constant [50 x i8] c"androidx/media3/exoplayer/ScrubbingModeParameters\00", align 1
@.tmr.437 = private unnamed_addr constant [58 x i8] c"androidx/media3/exoplayer/ScrubbingModeParameters$Builder\00", align 1
@.tmr.438 = private unnamed_addr constant [41 x i8] c"androidx/media3/exoplayer/SeekParameters\00", align 1
@.tmr.439 = private unnamed_addr constant [46 x i8] c"androidx/media3/exoplayer/upstream/Allocation\00", align 1
@.tmr.440 = private unnamed_addr constant [53 x i8] c"androidx/media3/exoplayer/upstream/CmcdConfiguration\00", align 1
@.tmr.441 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/upstream/CmcdConfiguration$Factory\00", align 1
@.tmr.442 = private unnamed_addr constant [67 x i8] c"androidx/media3/exoplayer/upstream/CmcdConfiguration$RequestConfig\00", align 1
@.tmr.443 = private unnamed_addr constant [52 x i8] c"androidx/media3/exoplayer/upstream/DefaultAllocator\00", align 1
@.tmr.444 = private unnamed_addr constant [60 x i8] c"androidx/media3/exoplayer/upstream/Allocator$AllocationNode\00", align 1
@.tmr.445 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/upstream/Allocator\00", align 1
@.tmr.446 = private unnamed_addr constant [64 x i8] c"androidx/media3/exoplayer/upstream/BandwidthMeter$EventListener\00", align 1
@.tmr.447 = private unnamed_addr constant [50 x i8] c"androidx/media3/exoplayer/upstream/BandwidthMeter\00", align 1
@.tmr.448 = private unnamed_addr constant [75 x i8] c"androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions\00", align 1
@.tmr.449 = private unnamed_addr constant [77 x i8] c"androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection\00", align 1
@.tmr.450 = private unnamed_addr constant [73 x i8] c"androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$LoadErrorInfo\00", align 1
@.tmr.451 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy\00", align 1
@.tmr.452 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/trackselection/ExoTrackSelection\00", align 1
@.tmr.453 = private unnamed_addr constant [56 x i8] c"androidx/media3/exoplayer/trackselection/TrackSelection\00", align 1
@.tmr.454 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/trackselection/TrackSelectionArray\00", align 1
@.tmr.455 = private unnamed_addr constant [55 x i8] c"androidx/media3/exoplayer/trackselection/TrackSelector\00", align 1
@.tmr.456 = private unnamed_addr constant [76 x i8] c"androidx/media3/exoplayer/trackselection/TrackSelector$InvalidationListener\00", align 1
@.tmr.457 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/trackselection/TrackSelectorResult\00", align 1
@.tmr.458 = private unnamed_addr constant [69 x i8] c"androidx/media3/exoplayer/mediacodec/MediaCodecAdapter$Configuration\00", align 1
@.tmr.459 = private unnamed_addr constant [63 x i8] c"androidx/media3/exoplayer/mediacodec/MediaCodecAdapter$Factory\00", align 1
@.tmr.460 = private unnamed_addr constant [81 x i8] c"androidx/media3/exoplayer/mediacodec/MediaCodecAdapter$OnBufferAvailableListener\00", align 1
@.tmr.461 = private unnamed_addr constant [79 x i8] c"androidx/media3/exoplayer/mediacodec/MediaCodecAdapter$OnFrameRenderedListener\00", align 1
@.tmr.462 = private unnamed_addr constant [55 x i8] c"androidx/media3/exoplayer/mediacodec/MediaCodecAdapter\00", align 1
@.tmr.463 = private unnamed_addr constant [56 x i8] c"androidx/media3/exoplayer/mediacodec/MediaCodecSelector\00", align 1
@.tmr.464 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/mediacodec/LoudnessCodecController\00", align 1
@.tmr.465 = private unnamed_addr constant [93 x i8] c"androidx/media3/exoplayer/mediacodec/LoudnessCodecController$LoudnessParameterUpdateListener\00", align 1
@.tmr.466 = private unnamed_addr constant [52 x i8] c"androidx/media3/exoplayer/mediacodec/MediaCodecInfo\00", align 1
@.tmr.467 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/drm/DrmSession$DrmSessionException\00", align 1
@.tmr.468 = private unnamed_addr constant [41 x i8] c"androidx/media3/exoplayer/drm/DrmSession\00", align 1
@.tmr.469 = private unnamed_addr constant [70 x i8] c"androidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher\00", align 1
@.tmr.470 = private unnamed_addr constant [54 x i8] c"androidx/media3/exoplayer/drm/DrmSessionEventListener\00", align 1
@.tmr.471 = private unnamed_addr constant [68 x i8] c"androidx/media3/exoplayer/drm/DrmSessionManager$DrmSessionReference\00", align 1
@.tmr.472 = private unnamed_addr constant [48 x i8] c"androidx/media3/exoplayer/drm/DrmSessionManager\00", align 1
@.tmr.473 = private unnamed_addr constant [56 x i8] c"androidx/media3/exoplayer/drm/DrmSessionManagerProvider\00", align 1
@.tmr.474 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/drm/KeyRequestInfo\00", align 1
@.tmr.475 = private unnamed_addr constant [55 x i8] c"androidx/media3/exoplayer/analytics/AnalyticsCollector\00", align 1
@.tmr.476 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/analytics/AnalyticsListener$Events\00", align 1
@.tmr.477 = private unnamed_addr constant [64 x i8] c"androidx/media3/exoplayer/analytics/AnalyticsListener$EventTime\00", align 1
@.tmr.478 = private unnamed_addr constant [54 x i8] c"androidx/media3/exoplayer/analytics/AnalyticsListener\00", align 1
@.tmr.479 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/analytics/PlayerId\00", align 1
@.tmr.480 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/video/VideoFrameMetadataListener\00", align 1
@.tmr.481 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/video/VideoRendererEventListener\00", align 1
@.tmr.482 = private unnamed_addr constant [63 x i8] c"androidx/media3/exoplayer/video/spherical/CameraMotionListener\00", align 1
@.tmr.483 = private unnamed_addr constant [42 x i8] c"androidx/media3/exoplayer/text/TextOutput\00", align 1
@.tmr.484 = private unnamed_addr constant [49 x i8] c"androidx/media3/exoplayer/source/BaseMediaSource\00", align 1
@.tmr.485 = private unnamed_addr constant [54 x i8] c"androidx/media3/exoplayer/source/CompositeMediaSource\00", align 1
@.tmr.486 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/source/DefaultMediaSourceFactory\00", align 1
@.tmr.487 = private unnamed_addr constant [60 x i8] c"androidx/media3/exoplayer/source/ExternalLoader$LoadRequest\00", align 1
@.tmr.488 = private unnamed_addr constant [48 x i8] c"androidx/media3/exoplayer/source/ExternalLoader\00", align 1
@.tmr.489 = private unnamed_addr constant [54 x i8] c"androidx/media3/exoplayer/source/MediaPeriod$Callback\00", align 1
@.tmr.490 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/source/MediaPeriod\00", align 1
@.tmr.491 = private unnamed_addr constant [53 x i8] c"androidx/media3/exoplayer/source/MediaSource$Factory\00", align 1
@.tmr.492 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/source/MediaSource$MediaPeriodId\00", align 1
@.tmr.493 = private unnamed_addr constant [63 x i8] c"androidx/media3/exoplayer/source/MediaSource$MediaSourceCaller\00", align 1
@.tmr.494 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/source/MediaSource\00", align 1
@.tmr.495 = private unnamed_addr constant [74 x i8] c"androidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher\00", align 1
@.tmr.496 = private unnamed_addr constant [58 x i8] c"androidx/media3/exoplayer/source/MediaSourceEventListener\00", align 1
@.tmr.497 = private unnamed_addr constant [46 x i8] c"androidx/media3/exoplayer/source/SampleStream\00", align 1
@.tmr.498 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/source/SequenceableLoader$Callback\00", align 1
@.tmr.499 = private unnamed_addr constant [52 x i8] c"androidx/media3/exoplayer/source/SequenceableLoader\00", align 1
@.tmr.500 = private unnamed_addr constant [46 x i8] c"androidx/media3/exoplayer/source/ShuffleOrder\00", align 1
@.tmr.501 = private unnamed_addr constant [47 x i8] c"androidx/media3/exoplayer/source/LoadEventInfo\00", align 1
@.tmr.502 = private unnamed_addr constant [55 x i8] c"androidx/media3/exoplayer/source/LoadEventInfo$Builder\00", align 1
@.tmr.503 = private unnamed_addr constant [47 x i8] c"androidx/media3/exoplayer/source/MediaLoadData\00", align 1
@.tmr.504 = private unnamed_addr constant [49 x i8] c"androidx/media3/exoplayer/source/TrackGroupArray\00", align 1
@.tmr.505 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/source/chunk/Chunk\00", align 1
@.tmr.506 = private unnamed_addr constant [58 x i8] c"androidx/media3/exoplayer/source/chunk/MediaChunkIterator\00", align 1
@.tmr.507 = private unnamed_addr constant [50 x i8] c"androidx/media3/exoplayer/source/chunk/MediaChunk\00", align 1
@.tmr.508 = private unnamed_addr constant [52 x i8] c"androidx/media3/exoplayer/source/ads/AdsMediaSource\00", align 1
@.tmr.509 = private unnamed_addr constant [68 x i8] c"androidx/media3/exoplayer/source/ads/AdsMediaSource$AdLoadException\00", align 1
@.tmr.510 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/source/ads/AdsLoader$EventListener\00", align 1
@.tmr.511 = private unnamed_addr constant [56 x i8] c"androidx/media3/exoplayer/source/ads/AdsLoader$Provider\00", align 1
@.tmr.512 = private unnamed_addr constant [47 x i8] c"androidx/media3/exoplayer/source/ads/AdsLoader\00", align 1
@.tmr.513 = private unnamed_addr constant [50 x i8] c"androidx/media3/exoplayer/metadata/MetadataOutput\00", align 1
@.tmr.514 = private unnamed_addr constant [53 x i8] c"androidx/media3/exoplayer/image/ImageDecoder$Factory\00", align 1
@.tmr.515 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/image/ImageDecoder\00", align 1
@.tmr.516 = private unnamed_addr constant [44 x i8] c"androidx/media3/exoplayer/image/ImageOutput\00", align 1
@.tmr.517 = private unnamed_addr constant [50 x i8] c"androidx/media3/exoplayer/audio/AudioCapabilities\00", align 1
@.tmr.518 = private unnamed_addr constant [52 x i8] c"androidx/media3/exoplayer/audio/AudioOffloadSupport\00", align 1
@.tmr.519 = private unnamed_addr constant [60 x i8] c"androidx/media3/exoplayer/audio/AudioOffloadSupport$Builder\00", align 1
@.tmr.520 = private unnamed_addr constant [49 x i8] c"androidx/media3/exoplayer/audio/DefaultAudioSink\00", align 1
@.tmr.521 = private unnamed_addr constant [77 x i8] c"androidx/media3/exoplayer/audio/DefaultAudioSink$AudioOffloadSupportProvider\00", align 1
@.tmr.522 = private unnamed_addr constant [78 x i8] c"androidx/media3/exoplayer/audio/DefaultAudioSink$AudioTrackBufferSizeProvider\00", align 1
@.tmr.523 = private unnamed_addr constant [68 x i8] c"androidx/media3/exoplayer/audio/DefaultAudioSink$AudioTrackProvider\00", align 1
@.tmr.524 = private unnamed_addr constant [57 x i8] c"androidx/media3/exoplayer/audio/DefaultAudioSink$Builder\00", align 1
@.tmr.525 = private unnamed_addr constant [53 x i8] c"androidx/media3/exoplayer/audio/AudioOutput$Listener\00", align 1
@.tmr.526 = private unnamed_addr constant [44 x i8] c"androidx/media3/exoplayer/audio/AudioOutput\00", align 1
@.tmr.527 = private unnamed_addr constant [65 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$FormatConfig\00", align 1
@.tmr.528 = private unnamed_addr constant [73 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$FormatConfig$Builder\00", align 1
@.tmr.529 = private unnamed_addr constant [66 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$FormatSupport\00", align 1
@.tmr.530 = private unnamed_addr constant [74 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$FormatSupport$Builder\00", align 1
@.tmr.531 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$Listener\00", align 1
@.tmr.532 = private unnamed_addr constant [65 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$OutputConfig\00", align 1
@.tmr.533 = private unnamed_addr constant [73 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$OutputConfig$Builder\00", align 1
@.tmr.534 = private unnamed_addr constant [52 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider\00", align 1
@.tmr.535 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/audio/AudioRendererEventListener\00", align 1
@.tmr.536 = private unnamed_addr constant [58 x i8] c"androidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig\00", align 1
@.tmr.537 = private unnamed_addr constant [66 x i8] c"androidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder\00", align 1
@.tmr.538 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/audio/AudioSink$AudioTrackConfig\00", align 1
@.tmr.539 = private unnamed_addr constant [51 x i8] c"androidx/media3/exoplayer/audio/AudioSink$Listener\00", align 1
@.tmr.540 = private unnamed_addr constant [67 x i8] c"mono/androidx/media3/exoplayer/audio/AudioSink_ListenerImplementor\00", align 1
@.tmr.541 = private unnamed_addr constant [42 x i8] c"androidx/media3/exoplayer/audio/AudioSink\00", align 1
@.tmr.542 = private unnamed_addr constant [42 x i8] c"androidx/media3/datasource/BaseDataSource\00", align 1
@.tmr.543 = private unnamed_addr constant [36 x i8] c"androidx/media3/datasource/DataSpec\00", align 1
@.tmr.544 = private unnamed_addr constant [44 x i8] c"androidx/media3/datasource/DataSpec$Builder\00", align 1
@.tmr.545 = private unnamed_addr constant [49 x i8] c"androidx/media3/datasource/DefaultHttpDataSource\00", align 1
@.tmr.546 = private unnamed_addr constant [57 x i8] c"androidx/media3/datasource/DefaultHttpDataSource$Factory\00", align 1
@.tmr.547 = private unnamed_addr constant [46 x i8] c"androidx/media3/datasource/DataSource$Factory\00", align 1
@.tmr.548 = private unnamed_addr constant [38 x i8] c"androidx/media3/datasource/DataSource\00", align 1
@.tmr.549 = private unnamed_addr constant [50 x i8] c"androidx/media3/datasource/HttpDataSource$Factory\00", align 1
@.tmr.550 = private unnamed_addr constant [44 x i8] c"androidx/media3/datasource/TransferListener\00", align 1
@.tmr.551 = private unnamed_addr constant [60 x i8] c"mono/androidx/media3/datasource/TransferListenerImplementor\00", align 1
@.tmr.552 = private unnamed_addr constant [43 x i8] c"androidx/media3/datasource/StatsDataSource\00", align 1
@.tmr.553 = private unnamed_addr constant [31 x i8] c"androidx/media3/decoder/Buffer\00", align 1
@.tmr.554 = private unnamed_addr constant [35 x i8] c"androidx/media3/decoder/CryptoInfo\00", align 1
@.tmr.555 = private unnamed_addr constant [43 x i8] c"androidx/media3/decoder/DecoderInputBuffer\00", align 1
@.tmr.556 = private unnamed_addr constant [37 x i8] c"androidx/media3/decoder/CryptoConfig\00", align 1
@.tmr.557 = private unnamed_addr constant [41 x i8] c"androidx/media3/decoder/Decoder$Callback\00", align 1
@.tmr.558 = private unnamed_addr constant [32 x i8] c"androidx/media3/decoder/Decoder\00", align 1
@.tmr.559 = private unnamed_addr constant [31 x i8] c"com/taolive/phone/BootReceiver\00", align 1
@.tmr.560 = private unnamed_addr constant [59 x i8] c"crc64b53a6f6c1e1300c1/CellularAssist_CellularWatchCallback\00", align 1
@.tmr.561 = private unnamed_addr constant [40 x i8] c"crc64b53a6f6c1e1300c1/UncaughtCrashPeer\00", align 1
@.tmr.562 = private unnamed_addr constant [35 x i8] c"com/taolive/phone/KeepAliveService\00", align 1
@.tmr.563 = private unnamed_addr constant [35 x i8] c"crc64b53a6f6c1e1300c1/MainActivity\00", align 1
@.tmr.564 = private unnamed_addr constant [47 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_TextureHook\00", align 1
@.tmr.565 = private unnamed_addr constant [51 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_SortDragGesture\00", align 1
@.tmr.566 = private unnamed_addr constant [57 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_SortDragTouchListener\00", align 1
@.tmr.567 = private unnamed_addr constant [57 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_TabSwipeTouchListener\00", align 1
@.tmr.568 = private unnamed_addr constant [51 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_TabSwipeGesture\00", align 1
@.tmr.569 = private unnamed_addr constant [55 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_ListTopInsetReinset\00", align 1
@.tmr.570 = private unnamed_addr constant [49 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_EmptyLinkSpan\00", align 1
@.tmr.571 = private unnamed_addr constant [54 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_ChannelListAdapter\00", align 1
@.tmr.572 = private unnamed_addr constant [64 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_ChannelListAdapter_RowHolder\00", align 1
@.tmr.573 = private unnamed_addr constant [52 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_PipLayoutWatcher\00", align 1
@.tmr.574 = private unnamed_addr constant [36 x i8] c"com/taolive/phone/PipActionReceiver\00", align 1
@.tmr.575 = private unnamed_addr constant [56 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_TabIndicatorDrawable\00", align 1
@.tmr.576 = private unnamed_addr constant [46 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_FlowLayout\00", align 1
@.tmr.577 = private unnamed_addr constant [55 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_MaxHeightScrollView\00", align 1
@.tmr.578 = private unnamed_addr constant [46 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_SwitchView\00", align 1
@.tmr.579 = private unnamed_addr constant [56 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_PhoneGestureListener\00", align 1
@.tmr.580 = private unnamed_addr constant [47 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_HudIconView\00", align 1
@.tmr.581 = private unnamed_addr constant [47 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_BarIconView\00", align 1
@.tmr.582 = private unnamed_addr constant [54 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_FullscreenIconView\00", align 1
@.tmr.583 = private unnamed_addr constant [48 x i8] c"crc64b53a6f6c1e1300c1/MainActivity_LockIconView\00", align 1
@.tmr.584 = private unnamed_addr constant [51 x i8] c"com/google/common/util/concurrent/ListenableFuture\00", align 1
@.tmr.585 = private unnamed_addr constant [28 x i8] c"com/taolive/kernel/TaoAiJni\00", align 1
@.tmr.586 = private unnamed_addr constant [42 x i8] c"crc64de3e662c59a81309/TaoAiAudioProcessor\00", align 1
@.tmr.587 = private unnamed_addr constant [46 x i8] c"com/google/common/collect/ImmutableCollection\00", align 1
@.tmr.588 = private unnamed_addr constant [54 x i8] c"com/google/common/collect/ImmutableCollection$Builder\00", align 1
@.tmr.589 = private unnamed_addr constant [39 x i8] c"com/google/common/collect/ImmutableSet\00", align 1
@.tmr.590 = private unnamed_addr constant [47 x i8] c"com/google/common/collect/ImmutableSet$Builder\00", align 1
@.tmr.591 = private unnamed_addr constant [40 x i8] c"com/google/common/collect/ImmutableList\00", align 1
@.tmr.592 = private unnamed_addr constant [48 x i8] c"com/google/common/collect/ImmutableList$Builder\00", align 1
@.tmr.593 = private unnamed_addr constant [39 x i8] c"com/google/common/collect/ImmutableMap\00", align 1
@.tmr.594 = private unnamed_addr constant [47 x i8] c"com/google/common/collect/ImmutableMap$Builder\00", align 1
@.tmr.595 = private unnamed_addr constant [59 x i8] c"crc64928605a5ef146bd8/ExoPlayerKernel_AuraRenderersFactory\00", align 1
@.tmr.596 = private unnamed_addr constant [57 x i8] c"crc64928605a5ef146bd8/ExoPlayerKernel_AudioGateProcessor\00", align 1
@.tmr.597 = private unnamed_addr constant [48 x i8] c"crc64928605a5ef146bd8/ExoPlayerKernel_Forwarder\00", align 1
@.tmr.598 = private unnamed_addr constant [57 x i8] c"crc64928605a5ef146bd8/ExoPlayerKernel_FrameTickForwarder\00", align 1
@.tmr.599 = private unnamed_addr constant [59 x i8] c"crc64928605a5ef146bd8/ExoPlayerKernel_SegmentLoadForwarder\00", align 1
@.tmr.600 = private unnamed_addr constant [57 x i8] c"crc64928605a5ef146bd8/MediaPlayerKernel_PreparedListener\00", align 1
@.tmr.601 = private unnamed_addr constant [53 x i8] c"crc64928605a5ef146bd8/MediaPlayerKernel_InfoListener\00", align 1
@.tmr.602 = private unnamed_addr constant [54 x i8] c"crc64928605a5ef146bd8/MediaPlayerKernel_ErrorListener\00", align 1
@.tmr.603 = private unnamed_addr constant [58 x i8] c"crc64928605a5ef146bd8/MediaPlayerKernel_BufferingListener\00", align 1
@.tmr.604 = private unnamed_addr constant [59 x i8] c"crc64928605a5ef146bd8/MediaPlayerKernel_CompletionListener\00", align 1
@.tmr.605 = private unnamed_addr constant [54 x i8] c"crc6408f0b57705c448da/AuraVideoPipeline_FrameListener\00", align 1
@.tmr.606 = private unnamed_addr constant [37 x i8] c"androidx/media3/common/AdOverlayInfo\00", align 1
@.tmr.607 = private unnamed_addr constant [39 x i8] c"androidx/media3/common/AdPlaybackState\00", align 1
@.tmr.608 = private unnamed_addr constant [47 x i8] c"androidx/media3/common/AdPlaybackState$AdGroup\00", align 1
@.tmr.609 = private unnamed_addr constant [48 x i8] c"androidx/media3/common/AdPlaybackState$SkipInfo\00", align 1
@.tmr.610 = private unnamed_addr constant [39 x i8] c"androidx/media3/common/AudioAttributes\00", align 1
@.tmr.611 = private unnamed_addr constant [58 x i8] c"androidx/media3/common/AudioAttributes$AudioAttributesV21\00", align 1
@.tmr.612 = private unnamed_addr constant [47 x i8] c"androidx/media3/common/AudioAttributes$Builder\00", align 1
@.tmr.613 = private unnamed_addr constant [37 x i8] c"androidx/media3/common/AuxEffectInfo\00", align 1
@.tmr.614 = private unnamed_addr constant [33 x i8] c"androidx/media3/common/ColorInfo\00", align 1
@.tmr.615 = private unnamed_addr constant [41 x i8] c"androidx/media3/common/ColorInfo$Builder\00", align 1
@.tmr.616 = private unnamed_addr constant [34 x i8] c"androidx/media3/common/DeviceInfo\00", align 1
@.tmr.617 = private unnamed_addr constant [35 x i8] c"androidx/media3/common/DrmInitData\00", align 1
@.tmr.618 = private unnamed_addr constant [46 x i8] c"androidx/media3/common/DrmInitData$SchemeData\00", align 1
@.tmr.619 = private unnamed_addr constant [31 x i8] c"androidx/media3/common/FlagSet\00", align 1
@.tmr.620 = private unnamed_addr constant [30 x i8] c"androidx/media3/common/Format\00", align 1
@.tmr.621 = private unnamed_addr constant [38 x i8] c"androidx/media3/common/Format$Builder\00", align 1
@.tmr.622 = private unnamed_addr constant [38 x i8] c"androidx/media3/common/AdViewProvider\00", align 1
@.tmr.623 = private unnamed_addr constant [34 x i8] c"androidx/media3/common/DataReader\00", align 1
@.tmr.624 = private unnamed_addr constant [30 x i8] c"androidx/media3/common/Effect\00", align 1
@.tmr.625 = private unnamed_addr constant [39 x i8] c"androidx/media3/common/Player$Commands\00", align 1
@.tmr.626 = private unnamed_addr constant [47 x i8] c"androidx/media3/common/Player$Commands$Builder\00", align 1
@.tmr.627 = private unnamed_addr constant [37 x i8] c"androidx/media3/common/Player$Events\00", align 1
@.tmr.628 = private unnamed_addr constant [39 x i8] c"androidx/media3/common/Player$Listener\00", align 1
@.tmr.629 = private unnamed_addr constant [43 x i8] c"androidx/media3/common/Player$PositionInfo\00", align 1
@.tmr.630 = private unnamed_addr constant [30 x i8] c"androidx/media3/common/Player\00", align 1
@.tmr.631 = private unnamed_addr constant [29 x i8] c"androidx/media3/common/Label\00", align 1
@.tmr.632 = private unnamed_addr constant [33 x i8] c"androidx/media3/common/MediaItem\00", align 1
@.tmr.633 = private unnamed_addr constant [50 x i8] c"androidx/media3/common/MediaItem$AdsConfiguration\00", align 1
@.tmr.634 = private unnamed_addr constant [58 x i8] c"androidx/media3/common/MediaItem$AdsConfiguration$Builder\00", align 1
@.tmr.635 = private unnamed_addr constant [41 x i8] c"androidx/media3/common/MediaItem$Builder\00", align 1
@.tmr.636 = private unnamed_addr constant [55 x i8] c"androidx/media3/common/MediaItem$ClippingConfiguration\00", align 1
@.tmr.637 = private unnamed_addr constant [63 x i8] c"androidx/media3/common/MediaItem$ClippingConfiguration$Builder\00", align 1
@.tmr.638 = private unnamed_addr constant [52 x i8] c"androidx/media3/common/MediaItem$ClippingProperties\00", align 1
@.tmr.639 = private unnamed_addr constant [50 x i8] c"androidx/media3/common/MediaItem$DrmConfiguration\00", align 1
@.tmr.640 = private unnamed_addr constant [58 x i8] c"androidx/media3/common/MediaItem$DrmConfiguration$Builder\00", align 1
@.tmr.641 = private unnamed_addr constant [51 x i8] c"androidx/media3/common/MediaItem$LiveConfiguration\00", align 1
@.tmr.642 = private unnamed_addr constant [59 x i8] c"androidx/media3/common/MediaItem$LiveConfiguration$Builder\00", align 1
@.tmr.643 = private unnamed_addr constant [52 x i8] c"androidx/media3/common/MediaItem$LocalConfiguration\00", align 1
@.tmr.644 = private unnamed_addr constant [49 x i8] c"androidx/media3/common/MediaItem$RequestMetadata\00", align 1
@.tmr.645 = private unnamed_addr constant [57 x i8] c"androidx/media3/common/MediaItem$RequestMetadata$Builder\00", align 1
@.tmr.646 = private unnamed_addr constant [42 x i8] c"androidx/media3/common/MediaItem$Subtitle\00", align 1
@.tmr.647 = private unnamed_addr constant [55 x i8] c"androidx/media3/common/MediaItem$SubtitleConfiguration\00", align 1
@.tmr.648 = private unnamed_addr constant [63 x i8] c"androidx/media3/common/MediaItem$SubtitleConfiguration$Builder\00", align 1
@.tmr.649 = private unnamed_addr constant [37 x i8] c"androidx/media3/common/MediaMetadata\00", align 1
@.tmr.650 = private unnamed_addr constant [45 x i8] c"androidx/media3/common/MediaMetadata$Builder\00", align 1
@.tmr.651 = private unnamed_addr constant [32 x i8] c"androidx/media3/common/Metadata\00", align 1
@.tmr.652 = private unnamed_addr constant [38 x i8] c"androidx/media3/common/Metadata$Entry\00", align 1
@.tmr.653 = private unnamed_addr constant [41 x i8] c"androidx/media3/common/PlaybackException\00", align 1
@.tmr.654 = private unnamed_addr constant [42 x i8] c"androidx/media3/common/PlaybackParameters\00", align 1
@.tmr.655 = private unnamed_addr constant [43 x i8] c"androidx/media3/common/PriorityTaskManager\00", align 1
@.tmr.656 = private unnamed_addr constant [30 x i8] c"androidx/media3/common/Rating\00", align 1
@.tmr.657 = private unnamed_addr constant [33 x i8] c"androidx/media3/common/StreamKey\00", align 1
@.tmr.658 = private unnamed_addr constant [32 x i8] c"androidx/media3/common/Timeline\00", align 1
@.tmr.659 = private unnamed_addr constant [39 x i8] c"androidx/media3/common/Timeline$Period\00", align 1
@.tmr.660 = private unnamed_addr constant [39 x i8] c"androidx/media3/common/Timeline$Window\00", align 1
@.tmr.661 = private unnamed_addr constant [34 x i8] c"androidx/media3/common/TrackGroup\00", align 1
@.tmr.662 = private unnamed_addr constant [30 x i8] c"androidx/media3/common/Tracks\00", align 1
@.tmr.663 = private unnamed_addr constant [36 x i8] c"androidx/media3/common/Tracks$Group\00", align 1
@.tmr.664 = private unnamed_addr constant [46 x i8] c"androidx/media3/common/TrackSelectionOverride\00", align 1
@.tmr.665 = private unnamed_addr constant [48 x i8] c"androidx/media3/common/TrackSelectionParameters\00", align 1
@.tmr.666 = private unnamed_addr constant [72 x i8] c"androidx/media3/common/TrackSelectionParameters$AudioOffloadPreferences\00", align 1
@.tmr.667 = private unnamed_addr constant [80 x i8] c"androidx/media3/common/TrackSelectionParameters$AudioOffloadPreferences$Builder\00", align 1
@.tmr.668 = private unnamed_addr constant [56 x i8] c"androidx/media3/common/TrackSelectionParameters$Builder\00", align 1
@.tmr.669 = private unnamed_addr constant [33 x i8] c"androidx/media3/common/VideoSize\00", align 1
@.tmr.670 = private unnamed_addr constant [34 x i8] c"androidx/media3/common/util/Clock\00", align 1
@.tmr.671 = private unnamed_addr constant [37 x i8] c"androidx/media3/common/util/Consumer\00", align 1
@.tmr.672 = private unnamed_addr constant [51 x i8] c"androidx/media3/common/util/HandlerWrapper$Message\00", align 1
@.tmr.673 = private unnamed_addr constant [43 x i8] c"androidx/media3/common/util/HandlerWrapper\00", align 1
@.tmr.674 = private unnamed_addr constant [45 x i8] c"androidx/media3/common/util/ThrowingRunnable\00", align 1
@.tmr.675 = private unnamed_addr constant [45 x i8] c"androidx/media3/common/util/ParsableBitArray\00", align 1
@.tmr.676 = private unnamed_addr constant [46 x i8] c"androidx/media3/common/util/ParsableByteArray\00", align 1
@.tmr.677 = private unnamed_addr constant [33 x i8] c"androidx/media3/common/util/Size\00", align 1
@.tmr.678 = private unnamed_addr constant [32 x i8] c"androidx/media3/common/text/Cue\00", align 1
@.tmr.679 = private unnamed_addr constant [40 x i8] c"androidx/media3/common/text/Cue$Builder\00", align 1
@.tmr.680 = private unnamed_addr constant [37 x i8] c"androidx/media3/common/text/CueGroup\00", align 1
@.tmr.681 = private unnamed_addr constant [48 x i8] c"androidx/media3/common/audio/BaseAudioProcessor\00", align 1
@.tmr.682 = private unnamed_addr constant [56 x i8] c"androidx/media3/common/audio/AudioProcessor$AudioFormat\00", align 1
@.tmr.683 = private unnamed_addr constant [59 x i8] c"androidx/media3/common/audio/AudioProcessor$StreamMetadata\00", align 1
@.tmr.684 = private unnamed_addr constant [67 x i8] c"androidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder\00", align 1
@.tmr.685 = private unnamed_addr constant [44 x i8] c"androidx/media3/common/audio/AudioProcessor\00", align 1
@.tmr.686 = private unnamed_addr constant [49 x i8] c"androidx/media3/common/audio/AudioProcessorChain\00", align 1
@.tmr.687 = private unnamed_addr constant [36 x i8] c"androidx/media3/extractor/Extractor\00", align 1
@.tmr.688 = private unnamed_addr constant [41 x i8] c"androidx/media3/extractor/ExtractorInput\00", align 1
@.tmr.689 = private unnamed_addr constant [42 x i8] c"androidx/media3/extractor/ExtractorOutput\00", align 1
@.tmr.690 = private unnamed_addr constant [44 x i8] c"androidx/media3/extractor/ExtractorsFactory\00", align 1
@.tmr.691 = private unnamed_addr constant [45 x i8] c"androidx/media3/extractor/SeekMap$SeekPoints\00", align 1
@.tmr.692 = private unnamed_addr constant [34 x i8] c"androidx/media3/extractor/SeekMap\00", align 1
@.tmr.693 = private unnamed_addr constant [39 x i8] c"androidx/media3/extractor/SniffFailure\00", align 1
@.tmr.694 = private unnamed_addr constant [49 x i8] c"androidx/media3/extractor/TrackOutput$CryptoData\00", align 1
@.tmr.695 = private unnamed_addr constant [38 x i8] c"androidx/media3/extractor/TrackOutput\00", align 1
@.tmr.696 = private unnamed_addr constant [41 x i8] c"androidx/media3/extractor/PositionHolder\00", align 1
@.tmr.697 = private unnamed_addr constant [36 x i8] c"androidx/media3/extractor/SeekPoint\00", align 1
@.tmr.698 = private unnamed_addr constant [40 x i8] c"androidx/media3/extractor/text/Subtitle\00", align 1
@.tmr.699 = private unnamed_addr constant [54 x i8] c"androidx/media3/extractor/text/SubtitleParser$Factory\00", align 1
@.tmr.700 = private unnamed_addr constant [60 x i8] c"androidx/media3/extractor/text/SubtitleParser$OutputOptions\00", align 1
@.tmr.701 = private unnamed_addr constant [46 x i8] c"androidx/media3/extractor/text/SubtitleParser\00", align 1

;TypeMapModule
@.TypeMapModule.0_assembly_name = private unnamed_addr constant [13 x i8] c"Java.Interop\00", align 1
@.TypeMapModule.1_assembly_name = private unnamed_addr constant [34 x i8] c"Xamarin.AndroidX.Media3.ExoPlayer\00", align 1
@.TypeMapModule.2_assembly_name = private unnamed_addr constant [35 x i8] c"Xamarin.AndroidX.Media3.DataSource\00", align 1
@.TypeMapModule.3_assembly_name = private unnamed_addr constant [32 x i8] c"Xamarin.AndroidX.Media3.Decoder\00", align 1
@.TypeMapModule.4_assembly_name = private unnamed_addr constant [14 x i8] c"TaoLive.Phone\00", align 1
@.TypeMapModule.5_assembly_name = private unnamed_addr constant [38 x i8] c"Xamarin.Google.Guava.ListenableFuture\00", align 1
@.TypeMapModule.6_assembly_name = private unnamed_addr constant [6 x i8] c"TaoAi\00", align 1
@.TypeMapModule.7_assembly_name = private unnamed_addr constant [21 x i8] c"Xamarin.Google.Guava\00", align 1
@.TypeMapModule.8_assembly_name = private unnamed_addr constant [13 x i8] c"Mono.Android\00", align 1
@.TypeMapModule.9_assembly_name = private unnamed_addr constant [23 x i8] c"TaoLive.Kernel.Android\00", align 1
@.TypeMapModule.10_assembly_name = private unnamed_addr constant [14 x i8] c"TaoAura.Video\00", align 1
@.TypeMapModule.11_assembly_name = private unnamed_addr constant [31 x i8] c"Xamarin.AndroidX.Media3.Common\00", align 1
@.TypeMapModule.12_assembly_name = private unnamed_addr constant [34 x i8] c"Xamarin.AndroidX.Media3.Extractor\00", align 1

; Metadata
!llvm.module.flags = !{!0, !1, !7, !8, !9, !10}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!".NET for Android remotes/origin/release/10.0.1xx @ db080b91dbe7947a69005a203ea98d9bb207ad04"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"branch-target-enforcement", i32 0}
!8 = !{i32 1, !"sign-return-address", i32 0}
!9 = !{i32 1, !"sign-return-address-all", i32 0}
!10 = !{i32 1, !"sign-return-address-with-bkey", i32 0}
