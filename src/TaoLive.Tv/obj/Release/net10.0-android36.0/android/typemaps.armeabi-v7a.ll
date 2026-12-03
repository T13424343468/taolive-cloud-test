; ModuleID = 'typemaps.armeabi-v7a.ll'
source_filename = "typemaps.armeabi-v7a.ll"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-android21"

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

@map_module_count = dso_local local_unnamed_addr constant i32 11, align 4

@java_type_count = dso_local local_unnamed_addr constant i32 535, align 4

; Managed modules map
@map_modules = dso_local local_unnamed_addr global [11 x %struct.TypeMapModule] [
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x15, i8 u0x39, i8 u0x05, i8 u0xec, i8 u0xec, i8 u0xe8, i8 u0x33, i8 u0x45, i8 u0xb0, i8 u0x7d, i8 u0x58, i8 u0x10, i8 u0xe6, i8 u0x8b, i8 u0x0a, i8 u0x90 ], ; module_uuid: ec053915-e8ec-4533-b07d-5810e68b0a90
		i32 11, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module0_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.0_assembly_name, ; assembly_name: TaoLive.Tv
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 0
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x19, i8 u0xb3, i8 u0xac, i8 u0xd3, i8 u0x49, i8 u0xff, i8 u0x58, i8 u0x46, i8 u0x9f, i8 u0xf1, i8 u0x6c, i8 u0x14, i8 u0xb1, i8 u0x41, i8 u0xac, i8 u0x14 ], ; module_uuid: d3acb319-ff49-4658-9ff1-6c14b141ac14
		i32 74, ; uint32_t entry_count
		i32 12, ; uint32_t duplicate_count
		ptr @module1_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module1_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.1_assembly_name, ; assembly_name: Xamarin.AndroidX.Media3.Common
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
		[16 x i8] [ i8 u0x55, i8 u0x92, i8 u0x4d, i8 u0x65, i8 u0x41, i8 u0xd2, i8 u0xbe, i8 u0x44, i8 u0xa1, i8 u0xfa, i8 u0xde, i8 u0x34, i8 u0xaf, i8 u0x02, i8 u0x12, i8 u0xea ], ; module_uuid: 654d9255-d241-44be-a1fa-de34af0212ea
		i32 280, ; uint32_t entry_count
		i32 125, ; uint32_t duplicate_count
		ptr @module3_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module3_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.3_assembly_name, ; assembly_name: Mono.Android
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 3
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x61, i8 u0xa9, i8 u0x30, i8 u0x65, i8 u0x5e, i8 u0x16, i8 u0xab, i8 u0x43, i8 u0xa8, i8 u0x76, i8 u0xea, i8 u0xd2, i8 u0x75, i8 u0x54, i8 u0x89, i8 u0xb8 ], ; module_uuid: 6530a961-165e-43ab-a876-ead2755489b8
		i32 8, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module4_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.4_assembly_name, ; assembly_name: TaoLive.Kernel.Android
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
		[16 x i8] [ i8 u0x98, i8 u0xdc, i8 u0x90, i8 u0x83, i8 u0x18, i8 u0x36, i8 u0x8a, i8 u0x49, i8 u0x8a, i8 u0xdd, i8 u0x35, i8 u0xd1, i8 u0xa1, i8 u0xcf, i8 u0xe9, i8 u0x1b ], ; module_uuid: 8390dc98-3618-498a-8add-35d1a1cfe91b
		i32 8, ; uint32_t entry_count
		i32 5, ; uint32_t duplicate_count
		ptr @module6_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module6_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.6_assembly_name, ; assembly_name: Xamarin.Google.Guava
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 6
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x9b, i8 u0x50, i8 u0x34, i8 u0xa3, i8 u0x79, i8 u0x5c, i8 u0x9d, i8 u0x48, i8 u0x80, i8 u0x56, i8 u0xb8, i8 u0x23, i8 u0xeb, i8 u0xd3, i8 u0xef, i8 u0x9e ], ; module_uuid: a334509b-5c79-489d-8056-b823ebd3ef9e
		i32 14, ; uint32_t entry_count
		i32 2, ; uint32_t duplicate_count
		ptr @module7_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module7_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.7_assembly_name, ; assembly_name: Java.Interop
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 7
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xba, i8 u0xb0, i8 u0x4e, i8 u0x5b, i8 u0x0e, i8 u0xc2, i8 u0x28, i8 u0x4a, i8 u0xb2, i8 u0x62, i8 u0xcf, i8 u0x40, i8 u0xbc, i8 u0x79, i8 u0x56, i8 u0x08 ], ; module_uuid: 5b4eb0ba-c20e-4a28-b262-cf40bc795608
		i32 111, ; uint32_t entry_count
		i32 62, ; uint32_t duplicate_count
		ptr @module8_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module8_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.8_assembly_name, ; assembly_name: Xamarin.AndroidX.Media3.ExoPlayer
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 8
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xc0, i8 u0x49, i8 u0xc9, i8 u0xd4, i8 u0x22, i8 u0xe2, i8 u0x1b, i8 u0x49, i8 u0xb3, i8 u0xec, i8 u0xb8, i8 u0xe7, i8 u0x1e, i8 u0xa0, i8 u0xd6, i8 u0x48 ], ; module_uuid: d4c949c0-e222-491b-b3ec-b8e71ea0d648
		i32 4, ; uint32_t entry_count
		i32 2, ; uint32_t duplicate_count
		ptr @module9_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module9_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.9_assembly_name, ; assembly_name: Xamarin.AndroidX.Media3.Decoder
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 9
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xf9, i8 u0xdd, i8 u0x04, i8 u0x4b, i8 u0x8b, i8 u0xc9, i8 u0xfa, i8 u0x4c, i8 u0x99, i8 u0x38, i8 u0xca, i8 u0x82, i8 u0x4c, i8 u0x62, i8 u0x05, i8 u0x9f ], ; module_uuid: 4b04ddf9-c98b-4cfa-9938-ca824c62059f
		i32 15, ; uint32_t entry_count
		i32 10, ; uint32_t duplicate_count
		ptr @module10_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module10_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.10_assembly_name, ; assembly_name: Xamarin.AndroidX.Media3.Extractor
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	} ; 10
], align 4

; Java types name hashes
@map_java_hashes = dso_local local_unnamed_addr constant [535 x i32] [
	i32 u0x00990ee9, ; 0 => androidx/media3/common/StreamKey
	i32 u0x00bc506a, ; 1 => java/lang/Object
	i32 u0x01c47bce, ; 2 => android/widget/ListAdapter
	i32 u0x01e97a1e, ; 3 => java/security/cert/Certificate
	i32 u0x046d7780, ; 4 => android/view/ViewGroup
	i32 u0x04c6b735, ; 5 => androidx/media3/exoplayer/source/CompositeMediaSource
	i32 u0x050fb95c, ; 6 => androidx/media3/exoplayer/ScrubbingModeParameters
	i32 u0x0578a59a, ; 7 => androidx/media3/common/MediaItem$Builder
	i32 u0x0582330d, ; 8 => androidx/media3/exoplayer/upstream/BandwidthMeter$EventListener
	i32 u0x05b02372, ; 9 => androidx/media3/exoplayer/drm/DrmSessionManager$DrmSessionReference
	i32 u0x0611c756, ; 10 => androidx/media3/common/MediaItem$ClippingConfiguration$Builder
	i32 u0x06ccc57c, ; 11 => crc64498e9bc45e39a552/MainActivity_FlowLayout
	i32 u0x06e147bf, ; 12 => net/dot/jni/ManagedPeer
	i32 u0x070b0c81, ; 13 => androidx/media3/common/FlagSet
	i32 u0x0717724f, ; 14 => android/util/DisplayMetrics
	i32 u0x07f18ef3, ; 15 => androidx/media3/common/DrmInitData$SchemeData
	i32 u0x08203be3, ; 16 => java/util/function/Supplier
	i32 u0x083c5433, ; 17 => javax/net/ssl/SSLSessionContext
	i32 u0x084d3fe5, ; 18 => android/view/KeyEvent
	i32 u0x087f8947, ; 19 => androidx/media3/common/AdPlaybackState
	i32 u0x08b214f7, ; 20 => java/util/List
	i32 u0x09a61718, ; 21 => androidx/media3/decoder/CryptoInfo
	i32 u0x09c15d71, ; 22 => androidx/media3/common/Rating
	i32 u0x0a8831f3, ; 23 => java/lang/IllegalArgumentException
	i32 u0x0aa158cb, ; 24 => android/window/OnBackInvokedCallback
	i32 u0x0c2fa744, ; 25 => androidx/media3/exoplayer/source/SequenceableLoader$Callback
	i32 u0x0c92ff5a, ; 26 => [Ljava/lang/Object;
	i32 u0x0f52f1a6, ; 27 => java/lang/ReflectiveOperationException
	i32 u0x0ffc1d3e, ; 28 => androidx/media3/exoplayer/drm/DrmSessionEventListener
	i32 u0x100ba9c7, ; 29 => javax/security/cert/X509Certificate
	i32 u0x10262356, ; 30 => androidx/media3/exoplayer/drm/DrmSession
	i32 u0x106e0c6c, ; 31 => androidx/media3/common/Player$Events
	i32 u0x1079b5f8, ; 32 => java/security/spec/EncodedKeySpec
	i32 u0x10abc779, ; 33 => android/content/SharedPreferences$Editor
	i32 u0x10c1a907, ; 34 => java/util/function/Function
	i32 u0x124d2e7b, ; 35 => android/view/MenuItem$OnActionExpandListener
	i32 u0x12b1e74c, ; 36 => androidx/media3/common/Metadata$Entry
	i32 u0x12bf4d73, ; 37 => androidx/media3/datasource/TransferListener
	i32 u0x155ae8e9, ; 38 => android/text/style/CharacterStyle
	i32 u0x15d8dfc9, ; 39 => android/view/ViewGroup$LayoutParams
	i32 u0x15f16189, ; 40 => [D
	i32 u0x15f1ac5f, ; 41 => androidx/media3/extractor/Extractor
	i32 u0x171f7ff1, ; 42 => androidx/media3/exoplayer/SuitableOutputChecker$Callback
	i32 u0x17725ef2, ; 43 => mono/java/lang/RunnableImplementor
	i32 u0x18823391, ; 44 => androidx/media3/common/text/CueGroup
	i32 u0x189a6365, ; 45 => java/lang/Long
	i32 u0x18feeb05, ; 46 => java/util/Iterator
	i32 u0x19100f08, ; 47 => java/net/ConnectException
	i32 u0x197e73ae, ; 48 => androidx/media3/exoplayer/audio/AudioOutputProvider$FormatConfig$Builder
	i32 u0x19f598ab, ; 49 => androidx/media3/exoplayer/source/SampleStream
	i32 u0x1a220f6c, ; 50 => androidx/media3/exoplayer/ExoPlayer$AudioOffloadListener
	i32 u0x1a676424, ; 51 => androidx/media3/exoplayer/image/ImageOutput
	i32 u0x1a6b349b, ; 52 => java/lang/LinkageError
	i32 u0x1b123b26, ; 53 => androidx/media3/exoplayer/trackselection/TrackSelection
	i32 u0x1bd724a0, ; 54 => androidx/media3/common/DrmInitData
	i32 u0x1d3e444f, ; 55 => java/util/concurrent/TimeUnit
	i32 u0x1de7d866, ; 56 => android/view/ViewGroup$MarginLayoutParams
	i32 u0x1e5c743b, ; 57 => androidx/media3/common/MediaItem$AdsConfiguration$Builder
	i32 u0x1ed12fb6, ; 58 => android/view/ViewParent
	i32 u0x1edafe2e, ; 59 => android/os/Parcel
	i32 u0x1ee72584, ; 60 => java/util/function/BiConsumer
	i32 u0x1f99cb5d, ; 61 => androidx/media3/common/MediaItem
	i32 u0x1fa9731c, ; 62 => mono/android/runtime/OutputStreamAdapter
	i32 u0x1facdfd1, ; 63 => androidx/media3/exoplayer/LivePlaybackSpeedControl
	i32 u0x1feb86f7, ; 64 => androidx/media3/extractor/ExtractorsFactory
	i32 u0x2103ec5f, ; 65 => android/graphics/drawable/ColorDrawable
	i32 u0x2109685b, ; 66 => java/util/function/UnaryOperator
	i32 u0x21709a11, ; 67 => [S
	i32 u0x2178b045, ; 68 => java/util/stream/Collector$Characteristics
	i32 u0x21d47815, ; 69 => android/view/TextureView$SurfaceTextureListener
	i32 u0x21e20b74, ; 70 => android/content/DialogInterface$OnDismissListener
	i32 u0x225dc318, ; 71 => androidx/media3/exoplayer/upstream/Allocator
	i32 u0x2277006c, ; 72 => androidx/media3/common/util/ParsableBitArray
	i32 u0x22a2d798, ; 73 => java/nio/channels/FileChannel
	i32 u0x22b4298b, ; 74 => androidx/media3/datasource/DataSpec
	i32 u0x22d2aa9f, ; 75 => java/lang/IllegalStateException
	i32 u0x233014cf, ; 76 => [B
	i32 u0x23464fac, ; 77 => android/os/Bundle
	i32 u0x23e6e7ee, ; 78 => java/security/spec/PKCS8EncodedKeySpec
	i32 u0x242020ac, ; 79 => java/io/Serializable
	i32 u0x24b51bb1, ; 80 => java/util/stream/Collector
	i32 u0x24e61bfb, ; 81 => java/net/URL
	i32 u0x25283f54, ; 82 => androidx/media3/extractor/text/Subtitle
	i32 u0x26016980, ; 83 => androidx/media3/common/PlaybackParameters
	i32 u0x266e15fe, ; 84 => androidx/media3/exoplayer/DecoderCounters
	i32 u0x272ff3a8, ; 85 => androidx/media3/exoplayer/ExoPlayer$PreloadConfiguration
	i32 u0x27958ffb, ; 86 => crc64928605a5ef146bd8/MediaPlayerKernel_InfoListener
	i32 u0x28344408, ; 87 => androidx/media3/exoplayer/audio/AudioOutput$Listener
	i32 u0x287f2f5c, ; 88 => java/util/function/BiFunction
	i32 u0x28b540d5, ; 89 => androidx/media3/common/MediaItem$Subtitle
	i32 u0x28d6fc37, ; 90 => androidx/media3/exoplayer/drm/DrmSessionManager
	i32 u0x294d1f6f, ; 91 => java/util/ArrayList
	i32 u0x298b235f, ; 92 => androidx/media3/common/Label
	i32 u0x29da15f0, ; 93 => android/graphics/drawable/GradientDrawable$Orientation
	i32 u0x2afb5d49, ; 94 => androidx/media3/exoplayer/audio/AudioOutputProvider$OutputConfig
	i32 u0x2c75633c, ; 95 => androidx/media3/extractor/SeekMap$SeekPoints
	i32 u0x2cf2d8b1, ; 96 => androidx/media3/datasource/DefaultHttpDataSource
	i32 u0x2d8563e4, ; 97 => xamarin/android/net/ServerCertificateCustomValidator_TrustManager
	i32 u0x2dd64fa5, ; 98 => androidx/media3/exoplayer/RendererCapabilities$Listener
	i32 u0x2e841628, ; 99 => java/lang/CharSequence
	i32 u0x2ec00314, ; 100 => androidx/media3/common/TrackSelectionOverride
	i32 u0x2ed903fe, ; 101 => androidx/media3/exoplayer/source/MediaLoadData
	i32 u0x2f523ac2, ; 102 => java/lang/Integer
	i32 u0x2fc8e331, ; 103 => androidx/media3/exoplayer/CodecParametersChangeListener
	i32 u0x2fe70825, ; 104 => androidx/media3/common/DataReader
	i32 u0x3016caa7, ; 105 => java/lang/Thread
	i32 u0x3095018e, ; 106 => android/media/AudioAttributes$Builder
	i32 u0x310fb70c, ; 107 => androidx/media3/common/MediaItem$LiveConfiguration$Builder
	i32 u0x31fd4970, ; 108 => java/lang/NullPointerException
	i32 u0x331bc629, ; 109 => android/content/res/AssetManager
	i32 u0x34408f1d, ; 110 => javax/net/ssl/TrustManager
	i32 u0x34c36fc5, ; 111 => android/content/ContentResolver
	i32 u0x34cefb21, ; 112 => crc64928605a5ef146bd8/MediaPlayerKernel_CompletionListener
	i32 u0x353fa59a, ; 113 => java/lang/Short
	i32 u0x355cb8c0, ; 114 => androidx/media3/exoplayer/video/VideoFrameMetadataListener
	i32 u0x35629da8, ; 115 => android/media/MediaPlayer$OnBufferingUpdateListener
	i32 u0x36648649, ; 116 => androidx/media3/common/Tracks
	i32 u0x3727d6cf, ; 117 => java/nio/ByteBuffer
	i32 u0x38b53f42, ; 118 => android/app/ActivityManager
	i32 u0x38e01422, ; 119 => androidx/media3/common/Timeline$Window
	i32 u0x397c0588, ; 120 => androidx/media3/common/MediaMetadata
	i32 u0x39815ca6, ; 121 => android/text/TextUtils
	i32 u0x3b56c35d, ; 122 => java/util/Map$Entry
	i32 u0x3c177e5d, ; 123 => android/media/metrics/LogSessionId
	i32 u0x3c238b9c, ; 124 => android/graphics/Color
	i32 u0x3c4bcddd, ; 125 => androidx/media3/extractor/SeekPoint
	i32 u0x3c669fb3, ; 126 => androidx/media3/decoder/DecoderInputBuffer
	i32 u0x3d2f4240, ; 127 => java/net/SocketAddress
	i32 u0x3d3ce86e, ; 128 => java/util/AbstractCollection
	i32 u0x3d3ecbec, ; 129 => net/dot/jni/internal/JavaProxyObject
	i32 u0x3d6f597a, ; 130 => android/database/DataSetObserver
	i32 u0x3d91ae55, ; 131 => java/util/UUID
	i32 u0x3dbfff89, ; 132 => android/content/res/Resources
	i32 u0x3e1909de, ; 133 => androidx/media3/common/MediaItem$LiveConfiguration
	i32 u0x3f56c3e0, ; 134 => androidx/media3/common/MediaItem$AdsConfiguration
	i32 u0x403a2039, ; 135 => androidx/media3/exoplayer/analytics/PlayerId
	i32 u0x403b5100, ; 136 => java/util/function/Consumer
	i32 u0x4104ff61, ; 137 => xamarin/android/net/ServerCertificateCustomValidator_TrustManager_FakeSSLSession
	i32 u0x41066ac4, ; 138 => javax/net/ssl/KeyManagerFactory
	i32 u0x417aebeb, ; 139 => android/media/MediaCodecInfo$CodecCapabilities
	i32 u0x41aca669, ; 140 => mono/android/view/View_OnFocusChangeListenerImplementor
	i32 u0x41b7ac8c, ; 141 => android/provider/Settings$NameValueTable
	i32 u0x41b8a68b, ; 142 => android/text/Layout$Alignment
	i32 u0x4411b6b5, ; 143 => java/util/Enumeration
	i32 u0x4612c890, ; 144 => java/lang/ClassNotFoundException
	i32 u0x466abd22, ; 145 => androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection
	i32 u0x46a5d765, ; 146 => android/view/SubMenu
	i32 u0x4746c815, ; 147 => android/net/Network
	i32 u0x474af08a, ; 148 => android/provider/Settings$System
	i32 u0x479a4795, ; 149 => androidx/media3/decoder/CryptoConfig
	i32 u0x47c7627c, ; 150 => androidx/media3/exoplayer/audio/AudioOutputProvider$OutputConfig$Builder
	i32 u0x4923b010, ; 151 => javax/security/cert/Certificate
	i32 u0x4aa71d1a, ; 152 => androidx/media3/exoplayer/upstream/BandwidthMeter
	i32 u0x4b2c0168, ; 153 => androidx/media3/exoplayer/PlayerMessage$Sender
	i32 u0x4bbb3aaa, ; 154 => java/net/SocketTimeoutException
	i32 u0x4bbe5589, ; 155 => androidx/media3/common/MediaMetadata$Builder
	i32 u0x4c021df5, ; 156 => androidx/media3/exoplayer/source/ads/AdsMediaSource$AdLoadException
	i32 u0x4cc187ac, ; 157 => android/net/NetworkRequest
	i32 u0x4d094cac, ; 158 => androidx/media3/common/MediaItem$SubtitleConfiguration
	i32 u0x4d64d6f9, ; 159 => java/lang/Throwable
	i32 u0x4ee6065b, ; 160 => javax/net/ssl/SSLContext
	i32 u0x4f930ccf, ; 161 => crc64498e9bc45e39a552/MainActivity_ChannelListAdapter
	i32 u0x4f93fcd4, ; 162 => java/util/Collection
	i32 u0x4fe34896, ; 163 => androidx/media3/extractor/TrackOutput
	i32 u0x4feb8225, ; 164 => android/media/MediaPlayer$OnCompletionListener
	i32 u0x50dcf18c, ; 165 => androidx/media3/exoplayer/PlayerMessage
	i32 u0x50ffcdb4, ; 166 => androidx/media3/common/text/Cue$Builder
	i32 u0x515c8cc3, ; 167 => androidx/media3/common/Tracks$Group
	i32 u0x515df598, ; 168 => android/view/animation/TranslateAnimation
	i32 u0x516a5ecb, ; 169 => crc64498e9bc45e39a552/MainActivity_DismissActionPeer
	i32 u0x51907546, ; 170 => java/lang/ClassCastException
	i32 u0x51b625d8, ; 171 => android/graphics/PorterDuff$Mode
	i32 u0x51c1ab16, ; 172 => com/google/common/collect/ImmutableMap
	i32 u0x51dff242, ; 173 => javax/net/ssl/KeyManager
	i32 u0x525382cd, ; 174 => android/os/Handler$Callback
	i32 u0x52667dd6, ; 175 => androidx/media3/exoplayer/upstream/DefaultAllocator
	i32 u0x527741c7, ; 176 => android/os/Message
	i32 u0x52a83d46, ; 177 => android/content/ComponentName
	i32 u0x53f0b9fc, ; 178 => androidx/media3/common/AdPlaybackState$AdGroup
	i32 u0x5410e4c6, ; 179 => androidx/media3/exoplayer/trackselection/TrackSelector
	i32 u0x5479e84b, ; 180 => androidx/media3/exoplayer/audio/AudioRendererEventListener
	i32 u0x54eea400, ; 181 => androidx/media3/common/AuxEffectInfo
	i32 u0x54fbd6e1, ; 182 => java/lang/SecurityException
	i32 u0x551e4b18, ; 183 => java/net/HttpURLConnection
	i32 u0x55619ddf, ; 184 => androidx/media3/exoplayer/source/ExternalLoader
	i32 u0x55dd2837, ; 185 => androidx/media3/common/Format$Builder
	i32 u0x55f87ea2, ; 186 => java/util/function/Predicate
	i32 u0x562723d5, ; 187 => androidx/media3/exoplayer/CodecParameters$Builder
	i32 u0x56442f9e, ; 188 => android/widget/LinearLayout$LayoutParams
	i32 u0x56e0f077, ; 189 => android/text/SpannableStringInternal
	i32 u0x57f522af, ; 190 => java/util/HashMap
	i32 u0x57fe728e, ; 191 => javax/security/auth/Subject
	i32 u0x581124fa, ; 192 => android/net/NetworkRequest$Builder
	i32 u0x58c968b2, ; 193 => java/nio/channels/spi/AbstractInterruptibleChannel
	i32 u0x58fa8e39, ; 194 => java/util/concurrent/Executor
	i32 u0x59b1d78f, ; 195 => androidx/media3/common/Effect
	i32 u0x5aae13d9, ; 196 => androidx/media3/exoplayer/source/MediaSourceEventListener
	i32 u0x5aeca5f1, ; 197 => java/security/PrivateKey
	i32 u0x5c10ee2c, ; 198 => java/io/File
	i32 u0x5d588b71, ; 199 => java/util/Comparator
	i32 u0x5dcecc9b, ; 200 => android/app/AlertDialog
	i32 u0x5e07230e, ; 201 => androidx/media3/exoplayer/video/VideoRendererEventListener
	i32 u0x5e0df903, ; 202 => androidx/media3/common/util/HandlerWrapper$Message
	i32 u0x5e956e3c, ; 203 => android/os/Handler
	i32 u0x5f714560, ; 204 => androidx/media3/common/MediaItem$RequestMetadata$Builder
	i32 u0x60cb4a41, ; 205 => androidx/media3/extractor/ExtractorOutput
	i32 u0x614a53f2, ; 206 => androidx/media3/common/TrackSelectionParameters$AudioOffloadPreferences
	i32 u0x61a146b7, ; 207 => java/security/Principal
	i32 u0x622147f6, ; 208 => android/view/View
	i32 u0x62545cb7, ; 209 => java/lang/RuntimeException
	i32 u0x62c5df0e, ; 210 => java/lang/IndexOutOfBoundsException
	i32 u0x6312e2f6, ; 211 => androidx/media3/common/Metadata
	i32 u0x634c39c2, ; 212 => crc64928605a5ef146bd8/MediaPlayerKernel_BufferingListener
	i32 u0x63b4a2ee, ; 213 => androidx/media3/exoplayer/source/ads/AdsLoader
	i32 u0x642f84c3, ; 214 => java/lang/Byte
	i32 u0x654d1ec9, ; 215 => mono/androidx/media3/datasource/TransferListenerImplementor
	i32 u0x657c4ce9, ; 216 => crc64498e9bc45e39a552/WifiAssist_WatchCallback
	i32 u0x660ea915, ; 217 => androidx/media3/exoplayer/source/MediaSource$Factory
	i32 u0x666aa4c6, ; 218 => java/lang/Character
	i32 u0x671d050f, ; 219 => androidx/media3/extractor/TrackOutput$CryptoData
	i32 u0x6772e35e, ; 220 => java/util/ListIterator
	i32 u0x6782665b, ; 221 => android/media/MediaFormat
	i32 u0x6783030b, ; 222 => androidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher
	i32 u0x67c2b7a7, ; 223 => android/widget/FrameLayout
	i32 u0x689f8691, ; 224 => java/util/Random
	i32 u0x68b8500d, ; 225 => android/text/Layout
	i32 u0x68d070f5, ; 226 => android/os/BaseBundle
	i32 u0x68da4321, ; 227 => androidx/media3/exoplayer/drm/DrmSessionManagerProvider
	i32 u0x69a95714, ; 228 => android/graphics/Point
	i32 u0x69d1c518, ; 229 => android/content/res/ColorStateList
	i32 u0x6a1bd0c1, ; 230 => java/util/SequencedCollection
	i32 u0x6a3e465d, ; 231 => androidx/media3/exoplayer/analytics/AnalyticsListener$Events
	i32 u0x6ab4d8d7, ; 232 => android/text/Spanned
	i32 u0x6ad94f32, ; 233 => java/util/Map
	i32 u0x6ae3275f, ; 234 => com/google/common/collect/ImmutableCollection
	i32 u0x6bb7ffbf, ; 235 => android/view/View$OnClickListener
	i32 u0x6bd3c8bd, ; 236 => xamarin/android/net/ServerCertificateCustomValidator_AlwaysAcceptingHostnameVerifier
	i32 u0x6c578b03, ; 237 => android/net/ConnectivityManager$NetworkCallback
	i32 u0x6cc9ee5b, ; 238 => androidx/media3/common/TrackSelectionParameters
	i32 u0x6e3449b0, ; 239 => androidx/media3/exoplayer/source/BaseMediaSource
	i32 u0x6e5f2b64, ; 240 => java/lang/Runnable
	i32 u0x6ece3e1d, ; 241 => android/widget/LinearLayout
	i32 u0x6f5e19df, ; 242 => net/dot/jni/internal/JavaProxyThrowable
	i32 u0x6fa9ef1d, ; 243 => com/google/common/collect/ImmutableSet
	i32 u0x700b31dc, ; 244 => androidx/media3/exoplayer/analytics/AnalyticsCollector
	i32 u0x70364382, ; 245 => androidx/media3/extractor/PositionHolder
	i32 u0x7160065f, ; 246 => androidx/media3/exoplayer/LoadingInfo$Builder
	i32 u0x718714c5, ; 247 => android/text/style/ForegroundColorSpan
	i32 u0x73e1105c, ; 248 => java/io/OutputStream
	i32 u0x74f3ac63, ; 249 => android/content/BroadcastReceiver
	i32 u0x75bf9318, ; 250 => androidx/media3/exoplayer/source/MediaSource
	i32 u0x765ee0ac, ; 251 => android/app/Activity
	i32 u0x767c0d39, ; 252 => java/lang/Boolean
	i32 u0x76a65018, ; 253 => android/widget/AdapterView$OnItemClickListener
	i32 u0x772ee9d8, ; 254 => android/graphics/drawable/GradientDrawable
	i32 u0x77b0a344, ; 255 => android/content/Intent
	i32 u0x781647f7, ; 256 => android/view/accessibility/AccessibilityRecord
	i32 u0x78481e5e, ; 257 => androidx/media3/common/AudioAttributes$AudioAttributesV21
	i32 u0x78cbc3b9, ; 258 => android/widget/FrameLayout$LayoutParams
	i32 u0x78dd82d8, ; 259 => android/view/ContextThemeWrapper
	i32 u0x791579f7, ; 260 => android/widget/AdapterView
	i32 u0x7921aa41, ; 261 => androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$LoadErrorInfo
	i32 u0x795d8af5, ; 262 => com/google/common/collect/ImmutableList$Builder
	i32 u0x7963618e, ; 263 => android/content/DialogInterface
	i32 u0x79b99494, ; 264 => com/google/common/collect/ImmutableList
	i32 u0x79c62bf1, ; 265 => android/os/Parcelable$Creator
	i32 u0x7a2e5259, ; 266 => androidx/media3/exoplayer/metadata/MetadataOutput
	i32 u0x7a3f2e65, ; 267 => java/util/function/ToLongFunction
	i32 u0x7a48b9ef, ; 268 => androidx/media3/exoplayer/ScrubbingModeParameters$Builder
	i32 u0x7b05ec59, ; 269 => android/view/animation/Animation
	i32 u0x7b462ab3, ; 270 => androidx/media3/exoplayer/upstream/CmcdConfiguration$RequestConfig
	i32 u0x7b888f4c, ; 271 => androidx/media3/common/PriorityTaskManager
	i32 u0x7b949de0, ; 272 => android/app/AlertDialog$Builder
	i32 u0x7bb2ea1a, ; 273 => androidx/media3/extractor/text/SubtitleParser$Factory
	i32 u0x7bff2bcd, ; 274 => java/lang/Thread$UncaughtExceptionHandler
	i32 u0x7c04bc64, ; 275 => java/security/SecureRandom
	i32 u0x7c0ba999, ; 276 => androidx/media3/exoplayer/analytics/AnalyticsListener
	i32 u0x7db799a2, ; 277 => androidx/media3/exoplayer/source/MediaPeriod$Callback
	i32 u0x7f0a3adf, ; 278 => androidx/media3/exoplayer/source/MediaSource$MediaPeriodId
	i32 u0x7f438640, ; 279 => androidx/media3/datasource/DataSource
	i32 u0x80601f5f, ; 280 => androidx/media3/exoplayer/PlayerMessage$Target
	i32 u0x80bba9bf, ; 281 => crc64928605a5ef146bd8/ExoPlayerKernel_FrameTickForwarder
	i32 u0x814f71b8, ; 282 => android/app/ActivityManager$MemoryInfo
	i32 u0x82333f29, ; 283 => androidx/media3/exoplayer/upstream/CmcdConfiguration$Factory
	i32 u0x828c7aaa, ; 284 => java/security/Key
	i32 u0x8482434b, ; 285 => javax/net/ssl/SSLEngine
	i32 u0x8485a6e6, ; 286 => androidx/media3/datasource/BaseDataSource
	i32 u0x86383d4a, ; 287 => androidx/media3/exoplayer/trackselection/ExoTrackSelection
	i32 u0x873fa2a1, ; 288 => java/net/UnknownServiceException
	i32 u0x875b8bea, ; 289 => java/net/Proxy$Type
	i32 u0x876fc6a7, ; 290 => androidx/media3/common/Player
	i32 u0x882d17e1, ; 291 => android/app/Application
	i32 u0x883f6777, ; 292 => androidx/media3/exoplayer/LoadControl$Parameters
	i32 u0x88c85493, ; 293 => androidx/media3/common/AudioAttributes
	i32 u0x890ff770, ; 294 => [J
	i32 u0x894aeebf, ; 295 => androidx/media3/common/MediaItem$DrmConfiguration$Builder
	i32 u0x8a9efa0c, ; 296 => java/lang/Iterable
	i32 u0x8bea7a70, ; 297 => android/net/ConnectivityManager
	i32 u0x8c04b5f8, ; 298 => android/media/MediaCodecList
	i32 u0x8c8ae1a3, ; 299 => com/google/common/collect/ImmutableCollection$Builder
	i32 u0x8cb92f38, ; 300 => android/media/MediaCodec
	i32 u0x8ce3a5d6, ; 301 => java/lang/Enum
	i32 u0x8ecc3a71, ; 302 => android/view/View$OnLayoutChangeListener
	i32 u0x8fbb1ca5, ; 303 => java/lang/UnsupportedOperationException
	i32 u0x9018f3c5, ; 304 => androidx/media3/exoplayer/LoadControl
	i32 u0x91a3eaf3, ; 305 => java/net/SocketException
	i32 u0x9287d060, ; 306 => androidx/media3/exoplayer/FormatHolder
	i32 u0x929e25ee, ; 307 => com/google/common/collect/ImmutableMap$Builder
	i32 u0x9313713b, ; 308 => android/window/OnBackInvokedDispatcher
	i32 u0x9408ab75, ; 309 => androidx/media3/common/MediaItem$LocalConfiguration
	i32 u0x95226af1, ; 310 => androidx/media3/exoplayer/DecoderReuseEvaluation
	i32 u0x95264976, ; 311 => mono/android/view/View_OnLongClickListenerImplementor
	i32 u0x95ba229f, ; 312 => androidx/media3/exoplayer/SeekParameters
	i32 u0x965666e5, ; 313 => androidx/media3/exoplayer/source/MediaPeriod
	i32 u0x96f82d4f, ; 314 => android/content/SharedPreferences$OnSharedPreferenceChangeListener
	i32 u0x97807eec, ; 315 => android/view/ContextMenu$ContextMenuInfo
	i32 u0x983a46b3, ; 316 => [I
	i32 u0x98421351, ; 317 => androidx/media3/exoplayer/upstream/Allocation
	i32 u0x984a5080, ; 318 => android/view/View$OnLongClickListener
	i32 u0x987a2d5e, ; 319 => java/io/FileInputStream
	i32 u0x98b48738, ; 320 => java/security/cert/X509Certificate
	i32 u0x99ef1110, ; 321 => androidx/media3/datasource/StatsDataSource
	i32 u0x9a54417f, ; 322 => androidx/media3/exoplayer/MediaClock
	i32 u0x9aa0facc, ; 323 => android/widget/BaseAdapter
	i32 u0x9b3565f2, ; 324 => androidx/media3/exoplayer/trackselection/TrackSelectorResult
	i32 u0x9ca1b50a, ; 325 => [F
	i32 u0x9ca85dca, ; 326 => android/content/DialogInterface$OnCancelListener
	i32 u0x9cecceaf, ; 327 => androidx/media3/exoplayer/source/SequenceableLoader
	i32 u0x9d2fdb8f, ; 328 => android/content/pm/PackageManager
	i32 u0x9d7610df, ; 329 => java/security/GeneralSecurityException
	i32 u0x9e3b164d, ; 330 => java/io/InterruptedIOException
	i32 u0x9ebf0e07, ; 331 => mono/java/lang/Runnable
	i32 u0x9ed79303, ; 332 => javax/net/ssl/HostnameVerifier
	i32 u0x9f2f192c, ; 333 => androidx/media3/common/TrackGroup
	i32 u0x9fd00367, ; 334 => android/widget/Adapter
	i32 u0xa0343f64, ; 335 => android/widget/TextView
	i32 u0xa07cd682, ; 336 => android/util/Log
	i32 u0xa2384ed3, ; 337 => android/graphics/drawable/Drawable
	i32 u0xa2a0d782, ; 338 => crc64498e9bc45e39a552/MainActivity_MaxHeightScrollView
	i32 u0xa2d12ed5, ; 339 => android/view/View$MeasureSpec
	i32 u0xa30c5ea6, ; 340 => java/net/Socket
	i32 u0xa325d53c, ; 341 => androidx/media3/extractor/ExtractorInput
	i32 u0xa4416377, ; 342 => android/text/Spannable
	i32 u0xa4ab3847, ; 343 => java/lang/Float
	i32 u0xa537c29d, ; 344 => android/graphics/drawable/LayerDrawable
	i32 u0xa5be5ace, ; 345 => androidx/media3/common/MediaItem$RequestMetadata
	i32 u0xa7104fe1, ; 346 => androidx/media3/exoplayer/source/ads/AdsLoader$Provider
	i32 u0xa7d2e3c3, ; 347 => android/os/Build
	i32 u0xa9113937, ; 348 => android/widget/ScrollView
	i32 u0xa91a2949, ; 349 => androidx/media3/extractor/text/SubtitleParser$OutputOptions
	i32 u0xa92cc5c9, ; 350 => androidx/media3/common/Player$Commands$Builder
	i32 u0xa9b77937, ; 351 => java/util/function/BinaryOperator
	i32 u0xa9e1e5e2, ; 352 => java/util/function/IntFunction
	i32 u0xaa6f8a99, ; 353 => androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy
	i32 u0xaa714f7e, ; 354 => java/util/Spliterator
	i32 u0xaacfa697, ; 355 => androidx/media3/common/Player$Listener
	i32 u0xaae19488, ; 356 => android/view/ActionMode
	i32 u0xab40258f, ; 357 => android/content/pm/PackageInfo
	i32 u0xab580b31, ; 358 => java/lang/StackTraceElement
	i32 u0xacac8905, ; 359 => crc64498e9bc45e39a552/UncaughtCrashPeer
	i32 u0xacdb3354, ; 360 => androidx/media3/exoplayer/audio/AudioOutputProvider
	i32 u0xad31bc3e, ; 361 => androidx/media3/exoplayer/trackselection/TrackSelector$InvalidationListener
	i32 u0xade06031, ; 362 => android/view/SurfaceHolder
	i32 u0xae34b971, ; 363 => android/graphics/BlendMode
	i32 u0xaed01dcc, ; 364 => android/view/InputEvent
	i32 u0xaeddab28, ; 365 => android/util/AttributeSet
	i32 u0xaf1785dd, ; 366 => androidx/media3/common/TrackSelectionParameters$Builder
	i32 u0xaf6773fc, ; 367 => java/lang/Exception
	i32 u0xaf862ea3, ; 368 => android/widget/ListView
	i32 u0xb01d8c98, ; 369 => androidx/media3/exoplayer/text/TextOutput
	i32 u0xb110146f, ; 370 => androidx/media3/exoplayer/ExoPlayer$Builder
	i32 u0xb1397a43, ; 371 => androidx/media3/exoplayer/source/TrackGroupArray
	i32 u0xb1a6fc2a, ; 372 => mono/android/runtime/JavaArray
	i32 u0xb1d7f461, ; 373 => mono/android/TypeManager
	i32 u0xb2bbe82d, ; 374 => androidx/media3/common/PlaybackException
	i32 u0xb33f935c, ; 375 => java/security/cert/CertificateException
	i32 u0xb37d2108, ; 376 => android/view/Surface
	i32 u0xb4355675, ; 377 => android/text/SpannableString
	i32 u0xb455be45, ; 378 => androidx/media3/datasource/DataSpec$Builder
	i32 u0xb4bbbc1b, ; 379 => [C
	i32 u0xb501f8a0, ; 380 => androidx/media3/exoplayer/audio/AudioOutputProvider$Listener
	i32 u0xb5d81b6b, ; 381 => androidx/media3/exoplayer/LoadingInfo
	i32 u0xb6b7edfd, ; 382 => androidx/media3/common/Player$PositionInfo
	i32 u0xb6c5ca67, ; 383 => androidx/media3/exoplayer/audio/AudioOutputProvider$FormatSupport
	i32 u0xb7220b27, ; 384 => java/util/concurrent/Future
	i32 u0xb72cb7a1, ; 385 => androidx/media3/exoplayer/trackselection/TrackSelectionArray
	i32 u0xb7ad9255, ; 386 => androidx/media3/common/text/Cue
	i32 u0xb7c06eb6, ; 387 => android/util/Pair
	i32 u0xb89f7360, ; 388 => androidx/media3/common/AdViewProvider
	i32 u0xb8d68193, ; 389 => androidx/media3/exoplayer/source/DefaultMediaSourceFactory
	i32 u0xb8f60268, ; 390 => androidx/media3/extractor/text/SubtitleParser
	i32 u0xbae1c2dc, ; 391 => androidx/media3/common/VideoSize
	i32 u0xbb394499, ; 392 => androidx/media3/common/MediaItem$SubtitleConfiguration$Builder
	i32 u0xbb567bda, ; 393 => androidx/media3/common/MediaItem$DrmConfiguration
	i32 u0xbb80bd15, ; 394 => androidx/media3/exoplayer/RenderersFactory
	i32 u0xbc7b78c0, ; 395 => androidx/media3/common/AudioAttributes$Builder
	i32 u0xbce7e224, ; 396 => androidx/media3/common/Timeline
	i32 u0xbce8ff4a, ; 397 => android/media/MediaCodecInfo
	i32 u0xbd1cbfff, ; 398 => androidx/media3/exoplayer/RendererConfiguration
	i32 u0xbd620a0d, ; 399 => android/media/MediaPlayer$OnErrorListener
	i32 u0xbd749600, ; 400 => crc64928605a5ef146bd8/ExoPlayerKernel_Forwarder
	i32 u0xbda35f57, ; 401 => androidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher
	i32 u0xbdbcdc8f, ; 402 => android/view/ActionMode$Callback
	i32 u0xbdfd82fb, ; 403 => androidx/media3/exoplayer/upstream/Allocator$AllocationNode
	i32 u0xbeba5d61, ; 404 => androidx/media3/common/ColorInfo$Builder
	i32 u0xc1d66b13, ; 405 => androidx/media3/exoplayer/SuitableOutputChecker
	i32 u0xc2f8d665, ; 406 => mono/android/view/View_OnLayoutChangeListenerImplementor
	i32 u0xc315b5f5, ; 407 => androidx/media3/exoplayer/audio/AudioOutputProvider$FormatSupport$Builder
	i32 u0xc33b26af, ; 408 => androidx/media3/exoplayer/CodecParameters
	i32 u0xc39e36a2, ; 409 => android/view/MenuItem
	i32 u0xc4bfd570, ; 410 => javax/net/ssl/SSLSession
	i32 u0xc5df2394, ; 411 => java/net/Proxy
	i32 u0xc91580aa, ; 412 => androidx/media3/common/ColorInfo
	i32 u0xc96826ee, ; 413 => androidx/media3/exoplayer/RendererCapabilities
	i32 u0xc97099a8, ; 414 => androidx/media3/exoplayer/source/chunk/MediaChunkIterator
	i32 u0xc99f0872, ; 415 => crc64498e9bc45e39a552/MainActivity_ChannelListAdapter_RowHolder
	i32 u0xc9cd0dea, ; 416 => androidx/media3/common/util/HandlerWrapper
	i32 u0xc9fc6f20, ; 417 => android/view/View$OnFocusChangeListener
	i32 u0xcad0ba90, ; 418 => android/graphics/SurfaceTexture
	i32 u0xcb379d37, ; 419 => javax/net/ssl/HttpsURLConnection
	i32 u0xcc0df96f, ; 420 => java/lang/Number
	i32 u0xcc7ee4cc, ; 421 => android/content/SharedPreferences
	i32 u0xccb9d9aa, ; 422 => androidx/media3/common/util/Consumer
	i32 u0xcd76c517, ; 423 => androidx/media3/common/Timeline$Period
	i32 u0xcf4e69ca, ; 424 => crc64928605a5ef146bd8/MediaPlayerKernel_ErrorListener
	i32 u0xcfdc0f10, ; 425 => android/net/http/X509TrustManagerExtensions
	i32 u0xd101e06e, ; 426 => crc64498e9bc45e39a552/MainActivity
	i32 u0xd19a8821, ; 427 => androidx/media3/exoplayer/source/chunk/Chunk
	i32 u0xd1a88afe, ; 428 => crc64928605a5ef146bd8/MediaPlayerKernel_PreparedListener
	i32 u0xd1cde4e5, ; 429 => java/net/URLConnection
	i32 u0xd2448b2d, ; 430 => androidx/media3/exoplayer/audio/AudioOutput
	i32 u0xd29bd2e2, ; 431 => crc64928605a5ef146bd8/ExoPlayerKernel_SegmentLoadForwarder
	i32 u0xd331e0fe, ; 432 => androidx/media3/exoplayer/analytics/AnalyticsListener$EventTime
	i32 u0xd38bbf1c, ; 433 => android/provider/Settings
	i32 u0xd410d357, ; 434 => java/util/concurrent/Future$State
	i32 u0xd4466abe, ; 435 => androidx/media3/exoplayer/source/ads/AdsMediaSource
	i32 u0xd52920d3, ; 436 => android/runtime/JavaProxyThrowable
	i32 u0xd5a2b13c, ; 437 => androidx/media3/exoplayer/source/ShuffleOrder
	i32 u0xd608ef74, ; 438 => com/google/common/util/concurrent/ListenableFuture
	i32 u0xd6399fd6, ; 439 => android/media/AudioDeviceInfo
	i32 u0xd66fd9dd, ; 440 => android/widget/AbsListView
	i32 u0xd74bb158, ; 441 => androidx/media3/exoplayer/source/chunk/MediaChunk
	i32 u0xd77e7848, ; 442 => androidx/media3/common/util/Size
	i32 u0xd7c5fed1, ; 443 => java/util/function/ToIntFunction
	i32 u0xd7dc2f12, ; 444 => crc64498e9bc45e39a552/MainActivity_DialogActionPeer
	i32 u0xd8075d13, ; 445 => androidx/media3/common/MediaItem$ClippingProperties
	i32 u0xd861c014, ; 446 => android/media/MediaPlayer
	i32 u0xd8dcdf12, ; 447 => androidx/media3/common/util/Clock
	i32 u0xd95b8f0b, ; 448 => androidx/media3/exoplayer/DefaultLoadControl
	i32 u0xda0e47ca, ; 449 => androidx/media3/exoplayer/source/ExternalLoader$LoadRequest
	i32 u0xda867062, ; 450 => java/lang/String
	i32 u0xdab17055, ; 451 => java/net/InetSocketAddress
	i32 u0xdaf44ffb, ; 452 => android/view/accessibility/AccessibilityEvent
	i32 u0xdb8b0f9a, ; 453 => mono/android/runtime/JavaObject
	i32 u0xdb9674ba, ; 454 => android/view/ActionProvider
	i32 u0xdbfcc25b, ; 455 => androidx/media3/exoplayer/drm/KeyRequestInfo
	i32 u0xdc94e6fe, ; 456 => androidx/media3/exoplayer/drm/DrmSession$DrmSessionException
	i32 u0xdcab8f7d, ; 457 => java/lang/Double
	i32 u0xdcdbcf5b, ; 458 => android/media/MediaCodec$CryptoInfo
	i32 u0xdcf5dd55, ; 459 => androidx/media3/exoplayer/source/LoadEventInfo
	i32 u0xdd0a13a2, ; 460 => androidx/media3/extractor/SniffFailure
	i32 u0xdd7b8a2d, ; 461 => android/os/Build$VERSION
	i32 u0xdde616ce, ; 462 => javax/net/SocketFactory
	i32 u0xde20a2a0, ; 463 => java/net/ProtocolException
	i32 u0xde771879, ; 464 => androidx/media3/common/AdPlaybackState$SkipInfo
	i32 u0xdf5aa299, ; 465 => android/media/MediaPlayer$OnInfoListener
	i32 u0xdf85e11c, ; 466 => androidx/media3/datasource/DefaultHttpDataSource$Factory
	i32 u0xdf9adb33, ; 467 => androidx/media3/datasource/DataSource$Factory
	i32 u0xdfbd20f2, ; 468 => androidx/media3/common/TrackSelectionParameters$AudioOffloadPreferences$Builder
	i32 u0xdfc09edf, ; 469 => androidx/media3/exoplayer/audio/AudioOutputProvider$FormatConfig
	i32 u0xe01bf9a2, ; 470 => android/graphics/Bitmap
	i32 u0xe057d7d6, ; 471 => android/view/Window
	i32 u0xe09a8496, ; 472 => com/google/common/collect/ImmutableSet$Builder
	i32 u0xe1e589fd, ; 473 => javax/net/ssl/X509ExtendedTrustManager
	i32 u0xe1f6cebd, ; 474 => java/security/spec/KeySpec
	i32 u0xe24d3d36, ; 475 => androidx/media3/common/AdOverlayInfo
	i32 u0xe3228249, ; 476 => com/taolive/tv/BootReceiver
	i32 u0xe3b23e2b, ; 477 => androidx/media3/exoplayer/video/spherical/CameraMotionListener
	i32 u0xe3ca0040, ; 478 => androidx/media3/datasource/HttpDataSource$Factory
	i32 u0xe3e4c8e2, ; 479 => android/net/Uri
	i32 u0xe4f2cce6, ; 480 => androidx/media3/exoplayer/PlaybackLooperProvider
	i32 u0xe5129771, ; 481 => androidx/media3/common/DeviceInfo
	i32 u0xe5193060, ; 482 => androidx/media3/exoplayer/source/LoadEventInfo$Builder
	i32 u0xe54b86f9, ; 483 => javax/net/ssl/X509TrustManager
	i32 u0xe68c36af, ; 484 => androidx/media3/exoplayer/Renderer
	i32 u0xe6ed734d, ; 485 => crc64498e9bc45e39a552/MainActivity_TextureHook
	i32 u0xe72d0add, ; 486 => androidx/media3/exoplayer/upstream/CmcdConfiguration
	i32 u0xe76b5314, ; 487 => java/lang/Class
	i32 u0xe7755ea4, ; 488 => androidx/media3/exoplayer/audio/AudioSink$AudioTrackConfig
	i32 u0xe83ca42e, ; 489 => android/widget/ImageView
	i32 u0xe87a4841, ; 490 => android/graphics/Typeface
	i32 u0xe87e252b, ; 491 => java/io/InputStream
	i32 u0xe9334697, ; 492 => java/security/KeyStore
	i32 u0xe9a2c576, ; 493 => android/view/ContextMenu
	i32 u0xea708f4b, ; 494 => android/graphics/Rect
	i32 u0xea9dd963, ; 495 => androidx/media3/common/Player$Commands
	i32 u0xeca128e8, ; 496 => mono/android/runtime/InputStreamAdapter
	i32 u0xecedb4bd, ; 497 => javax/net/ssl/SSLSocketFactory
	i32 u0xee05559f, ; 498 => android/content/ContextWrapper
	i32 u0xee250f69, ; 499 => android/graphics/Canvas
	i32 u0xee5d2309, ; 500 => [Z
	i32 u0xee7616ee, ; 501 => androidx/media3/exoplayer/source/MediaSource$MediaSourceCaller
	i32 u0xefa10a0f, ; 502 => java/lang/Error
	i32 u0xefde60ef, ; 503 => androidx/media3/extractor/SeekMap
	i32 u0xf03f31cc, ; 504 => android/app/Dialog
	i32 u0xf09829c8, ; 505 => androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions
	i32 u0xf18125ef, ; 506 => android/content/Context
	i32 u0xf1cbf0e8, ; 507 => java/lang/NoClassDefFoundError
	i32 u0xf1d37976, ; 508 => android/media/MediaPlayer$OnPreparedListener
	i32 u0xf25e2260, ; 509 => android/util/SparseArray
	i32 u0xf37de54d, ; 510 => android/view/SurfaceView
	i32 u0xf3c0315d, ; 511 => java/nio/Buffer
	i32 u0xf3cc306b, ; 512 => androidx/media3/exoplayer/ExoPlayer
	i32 u0xf44428b7, ; 513 => mono/android/view/View_OnClickListenerImplementor
	i32 u0xf4a27a51, ; 514 => android/text/TextUtils$TruncateAt
	i32 u0xf570a2f1, ; 515 => android/view/SurfaceHolder$Callback
	i32 u0xf57f1b6c, ; 516 => androidx/media3/common/MediaItem$ClippingConfiguration
	i32 u0xf58117fa, ; 517 => android/os/Looper
	i32 u0xf60116c5, ; 518 => mono/android/widget/AdapterView_OnItemClickListenerImplementor
	i32 u0xf639ab34, ; 519 => java/security/KeyFactory
	i32 u0xf6d436d4, ; 520 => android/view/TextureView
	i32 u0xf74684cd, ; 521 => javax/net/ssl/TrustManagerFactory
	i32 u0xf7d32035, ; 522 => java/io/IOException
	i32 u0xf81fb997, ; 523 => androidx/media3/decoder/Buffer
	i32 u0xfaeeaa4c, ; 524 => androidx/media3/exoplayer/source/ads/AdsLoader$EventListener
	i32 u0xfc49ff4f, ; 525 => java/util/HashSet
	i32 u0xfc5a6ef5, ; 526 => androidx/media3/common/Format
	i32 u0xfc916214, ; 527 => android/view/MenuItem$OnMenuItemClickListener
	i32 u0xfcc7c072, ; 528 => androidx/media3/exoplayer/DefaultLoadControl$Builder
	i32 u0xfd3fb630, ; 529 => android/view/Menu
	i32 u0xfdf8e515, ; 530 => java/util/function/ToDoubleFunction
	i32 u0xfe732058, ; 531 => java/nio/charset/Charset
	i32 u0xfe943b89, ; 532 => android/graphics/PorterDuff
	i32 u0xfee073e4, ; 533 => android/media/AudioAttributes
	i32 u0xff401a89 ; 534 => androidx/media3/common/util/ParsableByteArray
], align 4

@module0_managed_to_java = internal dso_local constant [11 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000003, ; uint32_t type_token_id
		i32 476; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000006, ; uint32_t type_token_id
		i32 359; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 426; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000010, ; uint32_t type_token_id
		i32 485; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 444; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000013, ; uint32_t type_token_id
		i32 169; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 161; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000016, ; uint32_t type_token_id
		i32 11; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000017, ; uint32_t type_token_id
		i32 338; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 216; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 415; uint32_t java_map_index
	} ; 10
], align 4

@module1_managed_to_java = internal dso_local constant [74 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000031, ; uint32_t type_token_id
		i32 475; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000032, ; uint32_t type_token_id
		i32 19; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000033, ; uint32_t type_token_id
		i32 178; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000034, ; uint32_t type_token_id
		i32 464; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000035, ; uint32_t type_token_id
		i32 293; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000036, ; uint32_t type_token_id
		i32 257; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000037, ; uint32_t type_token_id
		i32 395; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000038, ; uint32_t type_token_id
		i32 181; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000039, ; uint32_t type_token_id
		i32 412; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 404; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x0200003b, ; uint32_t type_token_id
		i32 481; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 54; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200003d, ; uint32_t type_token_id
		i32 15; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x0200003e, ; uint32_t type_token_id
		i32 13; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x0200003f, ; uint32_t type_token_id
		i32 526; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000040, ; uint32_t type_token_id
		i32 185; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000041, ; uint32_t type_token_id
		i32 388; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x02000043, ; uint32_t type_token_id
		i32 104; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x02000045, ; uint32_t type_token_id
		i32 195; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x02000047, ; uint32_t type_token_id
		i32 495; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x02000048, ; uint32_t type_token_id
		i32 350; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x02000049, ; uint32_t type_token_id
		i32 31; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x0200004a, ; uint32_t type_token_id
		i32 355; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 382; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 290; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x0200004f, ; uint32_t type_token_id
		i32 92; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x02000050, ; uint32_t type_token_id
		i32 61; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x02000051, ; uint32_t type_token_id
		i32 134; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x02000052, ; uint32_t type_token_id
		i32 57; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x02000053, ; uint32_t type_token_id
		i32 7; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x02000054, ; uint32_t type_token_id
		i32 516; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x02000055, ; uint32_t type_token_id
		i32 10; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x02000056, ; uint32_t type_token_id
		i32 445; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x02000057, ; uint32_t type_token_id
		i32 393; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x02000058, ; uint32_t type_token_id
		i32 295; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x02000059, ; uint32_t type_token_id
		i32 133; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x0200005a, ; uint32_t type_token_id
		i32 107; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 309; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x0200005c, ; uint32_t type_token_id
		i32 345; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 204; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 89; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x0200005f, ; uint32_t type_token_id
		i32 158; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x02000060, ; uint32_t type_token_id
		i32 392; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x02000061, ; uint32_t type_token_id
		i32 120; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x02000062, ; uint32_t type_token_id
		i32 155; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x02000063, ; uint32_t type_token_id
		i32 211; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x02000064, ; uint32_t type_token_id
		i32 36; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x02000066, ; uint32_t type_token_id
		i32 374; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x02000067, ; uint32_t type_token_id
		i32 83; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x02000068, ; uint32_t type_token_id
		i32 271; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x02000069, ; uint32_t type_token_id
		i32 22; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x0200006b, ; uint32_t type_token_id
		i32 0; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 396; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 423; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 119; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x02000070, ; uint32_t type_token_id
		i32 333; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x02000071, ; uint32_t type_token_id
		i32 116; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x02000072, ; uint32_t type_token_id
		i32 167; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x02000073, ; uint32_t type_token_id
		i32 100; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x02000074, ; uint32_t type_token_id
		i32 238; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x02000075, ; uint32_t type_token_id
		i32 206; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x02000076, ; uint32_t type_token_id
		i32 468; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x02000077, ; uint32_t type_token_id
		i32 366; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x02000078, ; uint32_t type_token_id
		i32 391; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x02000079, ; uint32_t type_token_id
		i32 447; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x0200007b, ; uint32_t type_token_id
		i32 422; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x0200007d, ; uint32_t type_token_id
		i32 202; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x0200007f, ; uint32_t type_token_id
		i32 416; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x02000081, ; uint32_t type_token_id
		i32 72; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x02000082, ; uint32_t type_token_id
		i32 534; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x02000083, ; uint32_t type_token_id
		i32 442; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x02000084, ; uint32_t type_token_id
		i32 386; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x02000085, ; uint32_t type_token_id
		i32 166; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x02000086, ; uint32_t type_token_id
		i32 44; uint32_t java_map_index
	} ; 73
], align 4

@module1_managed_to_java_duplicates = internal dso_local constant [12 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000042, ; uint32_t type_token_id
		i32 388; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000044, ; uint32_t type_token_id
		i32 104; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000046, ; uint32_t type_token_id
		i32 195; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 355; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200004e, ; uint32_t type_token_id
		i32 290; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000065, ; uint32_t type_token_id
		i32 36; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200006a, ; uint32_t type_token_id
		i32 22; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200006f, ; uint32_t type_token_id
		i32 396; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200007a, ; uint32_t type_token_id
		i32 447; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200007c, ; uint32_t type_token_id
		i32 422; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x0200007e, ; uint32_t type_token_id
		i32 202; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000080, ; uint32_t type_token_id
		i32 416; uint32_t java_map_index
	} ; 11
], align 4

@module2_managed_to_java = internal dso_local constant [11 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 286; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000018, ; uint32_t type_token_id
		i32 74; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000019, ; uint32_t type_token_id
		i32 378; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200001a, ; uint32_t type_token_id
		i32 96; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200001b, ; uint32_t type_token_id
		i32 466; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200001c, ; uint32_t type_token_id
		i32 467; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200001e, ; uint32_t type_token_id
		i32 279; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000020, ; uint32_t type_token_id
		i32 478; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000022, ; uint32_t type_token_id
		i32 37; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000028, ; uint32_t type_token_id
		i32 215; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000029, ; uint32_t type_token_id
		i32 321; uint32_t java_map_index
	} ; 10
], align 4

@module2_managed_to_java_duplicates = internal dso_local constant [5 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000017, ; uint32_t type_token_id
		i32 286; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200001d, ; uint32_t type_token_id
		i32 467; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200001f, ; uint32_t type_token_id
		i32 279; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000021, ; uint32_t type_token_id
		i32 478; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000023, ; uint32_t type_token_id
		i32 37; uint32_t java_map_index
	} ; 4
], align 4

@module3_managed_to_java = internal dso_local constant [280 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000087, ; uint32_t type_token_id
		i32 97; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000088, ; uint32_t type_token_id
		i32 137; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000089, ; uint32_t type_token_id
		i32 236; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200008f, ; uint32_t type_token_id
		i32 151; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000091, ; uint32_t type_token_id
		i32 29; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000093, ; uint32_t type_token_id
		i32 191; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000094, ; uint32_t type_token_id
		i32 462; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000096, ; uint32_t type_token_id
		i32 419; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000098, ; uint32_t type_token_id
		i32 332; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200009a, ; uint32_t type_token_id
		i32 173; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x0200009c, ; uint32_t type_token_id
		i32 410; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200009e, ; uint32_t type_token_id
		i32 17; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x020000a0, ; uint32_t type_token_id
		i32 110; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x020000a2, ; uint32_t type_token_id
		i32 483; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 138; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x020000a5, ; uint32_t type_token_id
		i32 160; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x020000a6, ; uint32_t type_token_id
		i32 285; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x020000a8, ; uint32_t type_token_id
		i32 497; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x020000aa, ; uint32_t type_token_id
		i32 521; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x020000ab, ; uint32_t type_token_id
		i32 473; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x020000ad, ; uint32_t type_token_id
		i32 24; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x020000af, ; uint32_t type_token_id
		i32 308; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x020000b1, ; uint32_t type_token_id
		i32 433; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x020000b2, ; uint32_t type_token_id
		i32 141; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x020000b3, ; uint32_t type_token_id
		i32 148; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x020000b4, ; uint32_t type_token_id
		i32 130; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x020000b6, ; uint32_t type_token_id
		i32 440; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x020000b8, ; uint32_t type_token_id
		i32 260; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x020000b9, ; uint32_t type_token_id
		i32 253; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x020000bc, ; uint32_t type_token_id
		i32 518; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x020000c1, ; uint32_t type_token_id
		i32 335; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x020000c3, ; uint32_t type_token_id
		i32 323; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x020000c5, ; uint32_t type_token_id
		i32 223; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x020000c6, ; uint32_t type_token_id
		i32 258; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x020000c7, ; uint32_t type_token_id
		i32 334; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x020000c9, ; uint32_t type_token_id
		i32 2; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x020000cb, ; uint32_t type_token_id
		i32 489; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x020000cc, ; uint32_t type_token_id
		i32 241; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x020000cd, ; uint32_t type_token_id
		i32 188; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x020000ce, ; uint32_t type_token_id
		i32 368; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x020000d0, ; uint32_t type_token_id
		i32 348; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x020000d1, ; uint32_t type_token_id
		i32 336; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x020000d2, ; uint32_t type_token_id
		i32 14; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x020000d3, ; uint32_t type_token_id
		i32 365; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x020000d5, ; uint32_t type_token_id
		i32 387; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x020000d6, ; uint32_t type_token_id
		i32 509; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x020000d7, ; uint32_t type_token_id
		i32 342; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x020000da, ; uint32_t type_token_id
		i32 232; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x020000dd, ; uint32_t type_token_id
		i32 225; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x020000de, ; uint32_t type_token_id
		i32 142; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x020000e0, ; uint32_t type_token_id
		i32 377; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x020000e2, ; uint32_t type_token_id
		i32 189; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x020000e5, ; uint32_t type_token_id
		i32 121; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x020000e6, ; uint32_t type_token_id
		i32 514; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x020000e7, ; uint32_t type_token_id
		i32 38; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x020000e9, ; uint32_t type_token_id
		i32 247; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x020000ea, ; uint32_t type_token_id
		i32 203; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x020000eb, ; uint32_t type_token_id
		i32 174; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x020000ed, ; uint32_t type_token_id
		i32 176; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x020000ee, ; uint32_t type_token_id
		i32 226; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x020000ef, ; uint32_t type_token_id
		i32 347; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x020000f0, ; uint32_t type_token_id
		i32 461; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x020000f2, ; uint32_t type_token_id
		i32 77; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x020000f3, ; uint32_t type_token_id
		i32 265; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x020000f5, ; uint32_t type_token_id
		i32 517; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x020000f6, ; uint32_t type_token_id
		i32 59; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x020000f8, ; uint32_t type_token_id
		i32 446; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x020000f9, ; uint32_t type_token_id
		i32 115; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x020000fb, ; uint32_t type_token_id
		i32 164; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x020000fd, ; uint32_t type_token_id
		i32 399; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x020000ff, ; uint32_t type_token_id
		i32 465; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x02000101, ; uint32_t type_token_id
		i32 508; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x02000103, ; uint32_t type_token_id
		i32 533; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x02000104, ; uint32_t type_token_id
		i32 106; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x02000106, ; uint32_t type_token_id
		i32 439; uint32_t java_map_index
	}, ; 74
	%struct.TypeMapModuleEntry {
		i32 u0x02000108, ; uint32_t type_token_id
		i32 300; uint32_t java_map_index
	}, ; 75
	%struct.TypeMapModuleEntry {
		i32 u0x02000109, ; uint32_t type_token_id
		i32 458; uint32_t java_map_index
	}, ; 76
	%struct.TypeMapModuleEntry {
		i32 u0x0200010a, ; uint32_t type_token_id
		i32 397; uint32_t java_map_index
	}, ; 77
	%struct.TypeMapModuleEntry {
		i32 u0x0200010b, ; uint32_t type_token_id
		i32 139; uint32_t java_map_index
	}, ; 78
	%struct.TypeMapModuleEntry {
		i32 u0x0200010c, ; uint32_t type_token_id
		i32 298; uint32_t java_map_index
	}, ; 79
	%struct.TypeMapModuleEntry {
		i32 u0x0200010f, ; uint32_t type_token_id
		i32 221; uint32_t java_map_index
	}, ; 80
	%struct.TypeMapModuleEntry {
		i32 u0x02000111, ; uint32_t type_token_id
		i32 123; uint32_t java_map_index
	}, ; 81
	%struct.TypeMapModuleEntry {
		i32 u0x02000112, ; uint32_t type_token_id
		i32 208; uint32_t java_map_index
	}, ; 82
	%struct.TypeMapModuleEntry {
		i32 u0x02000113, ; uint32_t type_token_id
		i32 339; uint32_t java_map_index
	}, ; 83
	%struct.TypeMapModuleEntry {
		i32 u0x02000114, ; uint32_t type_token_id
		i32 235; uint32_t java_map_index
	}, ; 84
	%struct.TypeMapModuleEntry {
		i32 u0x02000116, ; uint32_t type_token_id
		i32 513; uint32_t java_map_index
	}, ; 85
	%struct.TypeMapModuleEntry {
		i32 u0x02000117, ; uint32_t type_token_id
		i32 417; uint32_t java_map_index
	}, ; 86
	%struct.TypeMapModuleEntry {
		i32 u0x0200011a, ; uint32_t type_token_id
		i32 140; uint32_t java_map_index
	}, ; 87
	%struct.TypeMapModuleEntry {
		i32 u0x0200011b, ; uint32_t type_token_id
		i32 302; uint32_t java_map_index
	}, ; 88
	%struct.TypeMapModuleEntry {
		i32 u0x0200011e, ; uint32_t type_token_id
		i32 406; uint32_t java_map_index
	}, ; 89
	%struct.TypeMapModuleEntry {
		i32 u0x0200011f, ; uint32_t type_token_id
		i32 318; uint32_t java_map_index
	}, ; 90
	%struct.TypeMapModuleEntry {
		i32 u0x02000123, ; uint32_t type_token_id
		i32 311; uint32_t java_map_index
	}, ; 91
	%struct.TypeMapModuleEntry {
		i32 u0x0200012d, ; uint32_t type_token_id
		i32 18; uint32_t java_map_index
	}, ; 92
	%struct.TypeMapModuleEntry {
		i32 u0x0200012e, ; uint32_t type_token_id
		i32 471; uint32_t java_map_index
	}, ; 93
	%struct.TypeMapModuleEntry {
		i32 u0x0200012f, ; uint32_t type_token_id
		i32 356; uint32_t java_map_index
	}, ; 94
	%struct.TypeMapModuleEntry {
		i32 u0x02000130, ; uint32_t type_token_id
		i32 402; uint32_t java_map_index
	}, ; 95
	%struct.TypeMapModuleEntry {
		i32 u0x02000134, ; uint32_t type_token_id
		i32 454; uint32_t java_map_index
	}, ; 96
	%struct.TypeMapModuleEntry {
		i32 u0x02000136, ; uint32_t type_token_id
		i32 259; uint32_t java_map_index
	}, ; 97
	%struct.TypeMapModuleEntry {
		i32 u0x02000139, ; uint32_t type_token_id
		i32 315; uint32_t java_map_index
	}, ; 98
	%struct.TypeMapModuleEntry {
		i32 u0x0200013b, ; uint32_t type_token_id
		i32 493; uint32_t java_map_index
	}, ; 99
	%struct.TypeMapModuleEntry {
		i32 u0x0200013d, ; uint32_t type_token_id
		i32 529; uint32_t java_map_index
	}, ; 100
	%struct.TypeMapModuleEntry {
		i32 u0x0200013f, ; uint32_t type_token_id
		i32 35; uint32_t java_map_index
	}, ; 101
	%struct.TypeMapModuleEntry {
		i32 u0x02000141, ; uint32_t type_token_id
		i32 527; uint32_t java_map_index
	}, ; 102
	%struct.TypeMapModuleEntry {
		i32 u0x02000143, ; uint32_t type_token_id
		i32 409; uint32_t java_map_index
	}, ; 103
	%struct.TypeMapModuleEntry {
		i32 u0x02000145, ; uint32_t type_token_id
		i32 364; uint32_t java_map_index
	}, ; 104
	%struct.TypeMapModuleEntry {
		i32 u0x02000147, ; uint32_t type_token_id
		i32 146; uint32_t java_map_index
	}, ; 105
	%struct.TypeMapModuleEntry {
		i32 u0x02000149, ; uint32_t type_token_id
		i32 515; uint32_t java_map_index
	}, ; 106
	%struct.TypeMapModuleEntry {
		i32 u0x0200014b, ; uint32_t type_token_id
		i32 362; uint32_t java_map_index
	}, ; 107
	%struct.TypeMapModuleEntry {
		i32 u0x0200014d, ; uint32_t type_token_id
		i32 58; uint32_t java_map_index
	}, ; 108
	%struct.TypeMapModuleEntry {
		i32 u0x02000156, ; uint32_t type_token_id
		i32 376; uint32_t java_map_index
	}, ; 109
	%struct.TypeMapModuleEntry {
		i32 u0x02000158, ; uint32_t type_token_id
		i32 510; uint32_t java_map_index
	}, ; 110
	%struct.TypeMapModuleEntry {
		i32 u0x0200015b, ; uint32_t type_token_id
		i32 520; uint32_t java_map_index
	}, ; 111
	%struct.TypeMapModuleEntry {
		i32 u0x0200015c, ; uint32_t type_token_id
		i32 69; uint32_t java_map_index
	}, ; 112
	%struct.TypeMapModuleEntry {
		i32 u0x0200015e, ; uint32_t type_token_id
		i32 4; uint32_t java_map_index
	}, ; 113
	%struct.TypeMapModuleEntry {
		i32 u0x0200015f, ; uint32_t type_token_id
		i32 39; uint32_t java_map_index
	}, ; 114
	%struct.TypeMapModuleEntry {
		i32 u0x02000160, ; uint32_t type_token_id
		i32 56; uint32_t java_map_index
	}, ; 115
	%struct.TypeMapModuleEntry {
		i32 u0x02000165, ; uint32_t type_token_id
		i32 269; uint32_t java_map_index
	}, ; 116
	%struct.TypeMapModuleEntry {
		i32 u0x02000167, ; uint32_t type_token_id
		i32 168; uint32_t java_map_index
	}, ; 117
	%struct.TypeMapModuleEntry {
		i32 u0x02000168, ; uint32_t type_token_id
		i32 452; uint32_t java_map_index
	}, ; 118
	%struct.TypeMapModuleEntry {
		i32 u0x02000169, ; uint32_t type_token_id
		i32 256; uint32_t java_map_index
	}, ; 119
	%struct.TypeMapModuleEntry {
		i32 u0x02000181, ; uint32_t type_token_id
		i32 496; uint32_t java_map_index
	}, ; 120
	%struct.TypeMapModuleEntry {
		i32 u0x02000184, ; uint32_t type_token_id
		i32 372; uint32_t java_map_index
	}, ; 121
	%struct.TypeMapModuleEntry {
		i32 u0x02000186, ; uint32_t type_token_id
		i32 162; uint32_t java_map_index
	}, ; 122
	%struct.TypeMapModuleEntry {
		i32 u0x02000188, ; uint32_t type_token_id
		i32 190; uint32_t java_map_index
	}, ; 123
	%struct.TypeMapModuleEntry {
		i32 u0x02000191, ; uint32_t type_token_id
		i32 91; uint32_t java_map_index
	}, ; 124
	%struct.TypeMapModuleEntry {
		i32 u0x02000193, ; uint32_t type_token_id
		i32 453; uint32_t java_map_index
	}, ; 125
	%struct.TypeMapModuleEntry {
		i32 u0x02000194, ; uint32_t type_token_id
		i32 436; uint32_t java_map_index
	}, ; 126
	%struct.TypeMapModuleEntry {
		i32 u0x02000195, ; uint32_t type_token_id
		i32 525; uint32_t java_map_index
	}, ; 127
	%struct.TypeMapModuleEntry {
		i32 u0x020001a1, ; uint32_t type_token_id
		i32 62; uint32_t java_map_index
	}, ; 128
	%struct.TypeMapModuleEntry {
		i32 u0x020001ab, ; uint32_t type_token_id
		i32 297; uint32_t java_map_index
	}, ; 129
	%struct.TypeMapModuleEntry {
		i32 u0x020001ac, ; uint32_t type_token_id
		i32 237; uint32_t java_map_index
	}, ; 130
	%struct.TypeMapModuleEntry {
		i32 u0x020001ae, ; uint32_t type_token_id
		i32 147; uint32_t java_map_index
	}, ; 131
	%struct.TypeMapModuleEntry {
		i32 u0x020001af, ; uint32_t type_token_id
		i32 157; uint32_t java_map_index
	}, ; 132
	%struct.TypeMapModuleEntry {
		i32 u0x020001b0, ; uint32_t type_token_id
		i32 192; uint32_t java_map_index
	}, ; 133
	%struct.TypeMapModuleEntry {
		i32 u0x020001b2, ; uint32_t type_token_id
		i32 479; uint32_t java_map_index
	}, ; 134
	%struct.TypeMapModuleEntry {
		i32 u0x020001b4, ; uint32_t type_token_id
		i32 425; uint32_t java_map_index
	}, ; 135
	%struct.TypeMapModuleEntry {
		i32 u0x020001b5, ; uint32_t type_token_id
		i32 470; uint32_t java_map_index
	}, ; 136
	%struct.TypeMapModuleEntry {
		i32 u0x020001b6, ; uint32_t type_token_id
		i32 499; uint32_t java_map_index
	}, ; 137
	%struct.TypeMapModuleEntry {
		i32 u0x020001b9, ; uint32_t type_token_id
		i32 363; uint32_t java_map_index
	}, ; 138
	%struct.TypeMapModuleEntry {
		i32 u0x020001ba, ; uint32_t type_token_id
		i32 124; uint32_t java_map_index
	}, ; 139
	%struct.TypeMapModuleEntry {
		i32 u0x020001bc, ; uint32_t type_token_id
		i32 228; uint32_t java_map_index
	}, ; 140
	%struct.TypeMapModuleEntry {
		i32 u0x020001bd, ; uint32_t type_token_id
		i32 532; uint32_t java_map_index
	}, ; 141
	%struct.TypeMapModuleEntry {
		i32 u0x020001be, ; uint32_t type_token_id
		i32 171; uint32_t java_map_index
	}, ; 142
	%struct.TypeMapModuleEntry {
		i32 u0x020001bf, ; uint32_t type_token_id
		i32 494; uint32_t java_map_index
	}, ; 143
	%struct.TypeMapModuleEntry {
		i32 u0x020001c0, ; uint32_t type_token_id
		i32 418; uint32_t java_map_index
	}, ; 144
	%struct.TypeMapModuleEntry {
		i32 u0x020001c1, ; uint32_t type_token_id
		i32 490; uint32_t java_map_index
	}, ; 145
	%struct.TypeMapModuleEntry {
		i32 u0x020001c2, ; uint32_t type_token_id
		i32 337; uint32_t java_map_index
	}, ; 146
	%struct.TypeMapModuleEntry {
		i32 u0x020001c3, ; uint32_t type_token_id
		i32 344; uint32_t java_map_index
	}, ; 147
	%struct.TypeMapModuleEntry {
		i32 u0x020001c4, ; uint32_t type_token_id
		i32 65; uint32_t java_map_index
	}, ; 148
	%struct.TypeMapModuleEntry {
		i32 u0x020001c6, ; uint32_t type_token_id
		i32 254; uint32_t java_map_index
	}, ; 149
	%struct.TypeMapModuleEntry {
		i32 u0x020001c7, ; uint32_t type_token_id
		i32 93; uint32_t java_map_index
	}, ; 150
	%struct.TypeMapModuleEntry {
		i32 u0x020001ca, ; uint32_t type_token_id
		i32 506; uint32_t java_map_index
	}, ; 151
	%struct.TypeMapModuleEntry {
		i32 u0x020001cb, ; uint32_t type_token_id
		i32 255; uint32_t java_map_index
	}, ; 152
	%struct.TypeMapModuleEntry {
		i32 u0x020001cd, ; uint32_t type_token_id
		i32 249; uint32_t java_map_index
	}, ; 153
	%struct.TypeMapModuleEntry {
		i32 u0x020001cf, ; uint32_t type_token_id
		i32 177; uint32_t java_map_index
	}, ; 154
	%struct.TypeMapModuleEntry {
		i32 u0x020001d0, ; uint32_t type_token_id
		i32 111; uint32_t java_map_index
	}, ; 155
	%struct.TypeMapModuleEntry {
		i32 u0x020001d3, ; uint32_t type_token_id
		i32 498; uint32_t java_map_index
	}, ; 156
	%struct.TypeMapModuleEntry {
		i32 u0x020001d5, ; uint32_t type_token_id
		i32 326; uint32_t java_map_index
	}, ; 157
	%struct.TypeMapModuleEntry {
		i32 u0x020001d7, ; uint32_t type_token_id
		i32 70; uint32_t java_map_index
	}, ; 158
	%struct.TypeMapModuleEntry {
		i32 u0x020001d9, ; uint32_t type_token_id
		i32 263; uint32_t java_map_index
	}, ; 159
	%struct.TypeMapModuleEntry {
		i32 u0x020001db, ; uint32_t type_token_id
		i32 33; uint32_t java_map_index
	}, ; 160
	%struct.TypeMapModuleEntry {
		i32 u0x020001dd, ; uint32_t type_token_id
		i32 314; uint32_t java_map_index
	}, ; 161
	%struct.TypeMapModuleEntry {
		i32 u0x020001df, ; uint32_t type_token_id
		i32 421; uint32_t java_map_index
	}, ; 162
	%struct.TypeMapModuleEntry {
		i32 u0x020001e2, ; uint32_t type_token_id
		i32 109; uint32_t java_map_index
	}, ; 163
	%struct.TypeMapModuleEntry {
		i32 u0x020001e3, ; uint32_t type_token_id
		i32 229; uint32_t java_map_index
	}, ; 164
	%struct.TypeMapModuleEntry {
		i32 u0x020001e4, ; uint32_t type_token_id
		i32 132; uint32_t java_map_index
	}, ; 165
	%struct.TypeMapModuleEntry {
		i32 u0x020001e5, ; uint32_t type_token_id
		i32 328; uint32_t java_map_index
	}, ; 166
	%struct.TypeMapModuleEntry {
		i32 u0x020001e8, ; uint32_t type_token_id
		i32 357; uint32_t java_map_index
	}, ; 167
	%struct.TypeMapModuleEntry {
		i32 u0x020001ee, ; uint32_t type_token_id
		i32 251; uint32_t java_map_index
	}, ; 168
	%struct.TypeMapModuleEntry {
		i32 u0x020001ef, ; uint32_t type_token_id
		i32 118; uint32_t java_map_index
	}, ; 169
	%struct.TypeMapModuleEntry {
		i32 u0x020001f0, ; uint32_t type_token_id
		i32 282; uint32_t java_map_index
	}, ; 170
	%struct.TypeMapModuleEntry {
		i32 u0x020001f1, ; uint32_t type_token_id
		i32 200; uint32_t java_map_index
	}, ; 171
	%struct.TypeMapModuleEntry {
		i32 u0x020001f2, ; uint32_t type_token_id
		i32 272; uint32_t java_map_index
	}, ; 172
	%struct.TypeMapModuleEntry {
		i32 u0x020001f3, ; uint32_t type_token_id
		i32 291; uint32_t java_map_index
	}, ; 173
	%struct.TypeMapModuleEntry {
		i32 u0x020001f4, ; uint32_t type_token_id
		i32 504; uint32_t java_map_index
	}, ; 174
	%struct.TypeMapModuleEntry {
		i32 u0x020001f8, ; uint32_t type_token_id
		i32 47; uint32_t java_map_index
	}, ; 175
	%struct.TypeMapModuleEntry {
		i32 u0x020001fa, ; uint32_t type_token_id
		i32 183; uint32_t java_map_index
	}, ; 176
	%struct.TypeMapModuleEntry {
		i32 u0x020001fc, ; uint32_t type_token_id
		i32 451; uint32_t java_map_index
	}, ; 177
	%struct.TypeMapModuleEntry {
		i32 u0x020001fd, ; uint32_t type_token_id
		i32 463; uint32_t java_map_index
	}, ; 178
	%struct.TypeMapModuleEntry {
		i32 u0x020001fe, ; uint32_t type_token_id
		i32 411; uint32_t java_map_index
	}, ; 179
	%struct.TypeMapModuleEntry {
		i32 u0x020001ff, ; uint32_t type_token_id
		i32 289; uint32_t java_map_index
	}, ; 180
	%struct.TypeMapModuleEntry {
		i32 u0x02000200, ; uint32_t type_token_id
		i32 340; uint32_t java_map_index
	}, ; 181
	%struct.TypeMapModuleEntry {
		i32 u0x02000201, ; uint32_t type_token_id
		i32 127; uint32_t java_map_index
	}, ; 182
	%struct.TypeMapModuleEntry {
		i32 u0x02000203, ; uint32_t type_token_id
		i32 305; uint32_t java_map_index
	}, ; 183
	%struct.TypeMapModuleEntry {
		i32 u0x02000204, ; uint32_t type_token_id
		i32 154; uint32_t java_map_index
	}, ; 184
	%struct.TypeMapModuleEntry {
		i32 u0x02000205, ; uint32_t type_token_id
		i32 288; uint32_t java_map_index
	}, ; 185
	%struct.TypeMapModuleEntry {
		i32 u0x02000206, ; uint32_t type_token_id
		i32 81; uint32_t java_map_index
	}, ; 186
	%struct.TypeMapModuleEntry {
		i32 u0x02000207, ; uint32_t type_token_id
		i32 429; uint32_t java_map_index
	}, ; 187
	%struct.TypeMapModuleEntry {
		i32 u0x02000209, ; uint32_t type_token_id
		i32 329; uint32_t java_map_index
	}, ; 188
	%struct.TypeMapModuleEntry {
		i32 u0x0200020a, ; uint32_t type_token_id
		i32 284; uint32_t java_map_index
	}, ; 189
	%struct.TypeMapModuleEntry {
		i32 u0x0200020c, ; uint32_t type_token_id
		i32 207; uint32_t java_map_index
	}, ; 190
	%struct.TypeMapModuleEntry {
		i32 u0x0200020e, ; uint32_t type_token_id
		i32 197; uint32_t java_map_index
	}, ; 191
	%struct.TypeMapModuleEntry {
		i32 u0x02000210, ; uint32_t type_token_id
		i32 519; uint32_t java_map_index
	}, ; 192
	%struct.TypeMapModuleEntry {
		i32 u0x02000211, ; uint32_t type_token_id
		i32 492; uint32_t java_map_index
	}, ; 193
	%struct.TypeMapModuleEntry {
		i32 u0x02000212, ; uint32_t type_token_id
		i32 275; uint32_t java_map_index
	}, ; 194
	%struct.TypeMapModuleEntry {
		i32 u0x02000213, ; uint32_t type_token_id
		i32 32; uint32_t java_map_index
	}, ; 195
	%struct.TypeMapModuleEntry {
		i32 u0x02000215, ; uint32_t type_token_id
		i32 474; uint32_t java_map_index
	}, ; 196
	%struct.TypeMapModuleEntry {
		i32 u0x02000217, ; uint32_t type_token_id
		i32 78; uint32_t java_map_index
	}, ; 197
	%struct.TypeMapModuleEntry {
		i32 u0x02000218, ; uint32_t type_token_id
		i32 3; uint32_t java_map_index
	}, ; 198
	%struct.TypeMapModuleEntry {
		i32 u0x0200021a, ; uint32_t type_token_id
		i32 375; uint32_t java_map_index
	}, ; 199
	%struct.TypeMapModuleEntry {
		i32 u0x0200021b, ; uint32_t type_token_id
		i32 320; uint32_t java_map_index
	}, ; 200
	%struct.TypeMapModuleEntry {
		i32 u0x0200021d, ; uint32_t type_token_id
		i32 511; uint32_t java_map_index
	}, ; 201
	%struct.TypeMapModuleEntry {
		i32 u0x0200021f, ; uint32_t type_token_id
		i32 117; uint32_t java_map_index
	}, ; 202
	%struct.TypeMapModuleEntry {
		i32 u0x02000221, ; uint32_t type_token_id
		i32 531; uint32_t java_map_index
	}, ; 203
	%struct.TypeMapModuleEntry {
		i32 u0x02000223, ; uint32_t type_token_id
		i32 73; uint32_t java_map_index
	}, ; 204
	%struct.TypeMapModuleEntry {
		i32 u0x02000225, ; uint32_t type_token_id
		i32 193; uint32_t java_map_index
	}, ; 205
	%struct.TypeMapModuleEntry {
		i32 u0x02000227, ; uint32_t type_token_id
		i32 198; uint32_t java_map_index
	}, ; 206
	%struct.TypeMapModuleEntry {
		i32 u0x02000228, ; uint32_t type_token_id
		i32 319; uint32_t java_map_index
	}, ; 207
	%struct.TypeMapModuleEntry {
		i32 u0x02000229, ; uint32_t type_token_id
		i32 491; uint32_t java_map_index
	}, ; 208
	%struct.TypeMapModuleEntry {
		i32 u0x0200022b, ; uint32_t type_token_id
		i32 330; uint32_t java_map_index
	}, ; 209
	%struct.TypeMapModuleEntry {
		i32 u0x0200022c, ; uint32_t type_token_id
		i32 522; uint32_t java_map_index
	}, ; 210
	%struct.TypeMapModuleEntry {
		i32 u0x0200022d, ; uint32_t type_token_id
		i32 79; uint32_t java_map_index
	}, ; 211
	%struct.TypeMapModuleEntry {
		i32 u0x0200022f, ; uint32_t type_token_id
		i32 248; uint32_t java_map_index
	}, ; 212
	%struct.TypeMapModuleEntry {
		i32 u0x02000231, ; uint32_t type_token_id
		i32 20; uint32_t java_map_index
	}, ; 213
	%struct.TypeMapModuleEntry {
		i32 u0x02000232, ; uint32_t type_token_id
		i32 128; uint32_t java_map_index
	}, ; 214
	%struct.TypeMapModuleEntry {
		i32 u0x02000236, ; uint32_t type_token_id
		i32 199; uint32_t java_map_index
	}, ; 215
	%struct.TypeMapModuleEntry {
		i32 u0x02000238, ; uint32_t type_token_id
		i32 143; uint32_t java_map_index
	}, ; 216
	%struct.TypeMapModuleEntry {
		i32 u0x0200023a, ; uint32_t type_token_id
		i32 46; uint32_t java_map_index
	}, ; 217
	%struct.TypeMapModuleEntry {
		i32 u0x0200023d, ; uint32_t type_token_id
		i32 220; uint32_t java_map_index
	}, ; 218
	%struct.TypeMapModuleEntry {
		i32 u0x0200023f, ; uint32_t type_token_id
		i32 122; uint32_t java_map_index
	}, ; 219
	%struct.TypeMapModuleEntry {
		i32 u0x02000241, ; uint32_t type_token_id
		i32 233; uint32_t java_map_index
	}, ; 220
	%struct.TypeMapModuleEntry {
		i32 u0x02000243, ; uint32_t type_token_id
		i32 230; uint32_t java_map_index
	}, ; 221
	%struct.TypeMapModuleEntry {
		i32 u0x02000245, ; uint32_t type_token_id
		i32 354; uint32_t java_map_index
	}, ; 222
	%struct.TypeMapModuleEntry {
		i32 u0x02000247, ; uint32_t type_token_id
		i32 224; uint32_t java_map_index
	}, ; 223
	%struct.TypeMapModuleEntry {
		i32 u0x02000249, ; uint32_t type_token_id
		i32 131; uint32_t java_map_index
	}, ; 224
	%struct.TypeMapModuleEntry {
		i32 u0x0200024a, ; uint32_t type_token_id
		i32 68; uint32_t java_map_index
	}, ; 225
	%struct.TypeMapModuleEntry {
		i32 u0x0200024b, ; uint32_t type_token_id
		i32 80; uint32_t java_map_index
	}, ; 226
	%struct.TypeMapModuleEntry {
		i32 u0x0200024d, ; uint32_t type_token_id
		i32 60; uint32_t java_map_index
	}, ; 227
	%struct.TypeMapModuleEntry {
		i32 u0x0200024f, ; uint32_t type_token_id
		i32 88; uint32_t java_map_index
	}, ; 228
	%struct.TypeMapModuleEntry {
		i32 u0x02000251, ; uint32_t type_token_id
		i32 351; uint32_t java_map_index
	}, ; 229
	%struct.TypeMapModuleEntry {
		i32 u0x02000253, ; uint32_t type_token_id
		i32 136; uint32_t java_map_index
	}, ; 230
	%struct.TypeMapModuleEntry {
		i32 u0x02000255, ; uint32_t type_token_id
		i32 34; uint32_t java_map_index
	}, ; 231
	%struct.TypeMapModuleEntry {
		i32 u0x02000257, ; uint32_t type_token_id
		i32 352; uint32_t java_map_index
	}, ; 232
	%struct.TypeMapModuleEntry {
		i32 u0x02000259, ; uint32_t type_token_id
		i32 186; uint32_t java_map_index
	}, ; 233
	%struct.TypeMapModuleEntry {
		i32 u0x0200025b, ; uint32_t type_token_id
		i32 16; uint32_t java_map_index
	}, ; 234
	%struct.TypeMapModuleEntry {
		i32 u0x0200025d, ; uint32_t type_token_id
		i32 530; uint32_t java_map_index
	}, ; 235
	%struct.TypeMapModuleEntry {
		i32 u0x0200025f, ; uint32_t type_token_id
		i32 443; uint32_t java_map_index
	}, ; 236
	%struct.TypeMapModuleEntry {
		i32 u0x02000261, ; uint32_t type_token_id
		i32 267; uint32_t java_map_index
	}, ; 237
	%struct.TypeMapModuleEntry {
		i32 u0x02000263, ; uint32_t type_token_id
		i32 66; uint32_t java_map_index
	}, ; 238
	%struct.TypeMapModuleEntry {
		i32 u0x02000265, ; uint32_t type_token_id
		i32 194; uint32_t java_map_index
	}, ; 239
	%struct.TypeMapModuleEntry {
		i32 u0x02000267, ; uint32_t type_token_id
		i32 384; uint32_t java_map_index
	}, ; 240
	%struct.TypeMapModuleEntry {
		i32 u0x02000268, ; uint32_t type_token_id
		i32 434; uint32_t java_map_index
	}, ; 241
	%struct.TypeMapModuleEntry {
		i32 u0x0200026a, ; uint32_t type_token_id
		i32 55; uint32_t java_map_index
	}, ; 242
	%struct.TypeMapModuleEntry {
		i32 u0x0200026b, ; uint32_t type_token_id
		i32 252; uint32_t java_map_index
	}, ; 243
	%struct.TypeMapModuleEntry {
		i32 u0x0200026c, ; uint32_t type_token_id
		i32 214; uint32_t java_map_index
	}, ; 244
	%struct.TypeMapModuleEntry {
		i32 u0x0200026d, ; uint32_t type_token_id
		i32 218; uint32_t java_map_index
	}, ; 245
	%struct.TypeMapModuleEntry {
		i32 u0x0200026e, ; uint32_t type_token_id
		i32 487; uint32_t java_map_index
	}, ; 246
	%struct.TypeMapModuleEntry {
		i32 u0x0200026f, ; uint32_t type_token_id
		i32 144; uint32_t java_map_index
	}, ; 247
	%struct.TypeMapModuleEntry {
		i32 u0x02000270, ; uint32_t type_token_id
		i32 457; uint32_t java_map_index
	}, ; 248
	%struct.TypeMapModuleEntry {
		i32 u0x02000271, ; uint32_t type_token_id
		i32 367; uint32_t java_map_index
	}, ; 249
	%struct.TypeMapModuleEntry {
		i32 u0x02000272, ; uint32_t type_token_id
		i32 343; uint32_t java_map_index
	}, ; 250
	%struct.TypeMapModuleEntry {
		i32 u0x02000273, ; uint32_t type_token_id
		i32 99; uint32_t java_map_index
	}, ; 251
	%struct.TypeMapModuleEntry {
		i32 u0x02000274, ; uint32_t type_token_id
		i32 102; uint32_t java_map_index
	}, ; 252
	%struct.TypeMapModuleEntry {
		i32 u0x02000275, ; uint32_t type_token_id
		i32 45; uint32_t java_map_index
	}, ; 253
	%struct.TypeMapModuleEntry {
		i32 u0x02000276, ; uint32_t type_token_id
		i32 1; uint32_t java_map_index
	}, ; 254
	%struct.TypeMapModuleEntry {
		i32 u0x02000277, ; uint32_t type_token_id
		i32 331; uint32_t java_map_index
	}, ; 255
	%struct.TypeMapModuleEntry {
		i32 u0x02000278, ; uint32_t type_token_id
		i32 209; uint32_t java_map_index
	}, ; 256
	%struct.TypeMapModuleEntry {
		i32 u0x02000279, ; uint32_t type_token_id
		i32 113; uint32_t java_map_index
	}, ; 257
	%struct.TypeMapModuleEntry {
		i32 u0x0200027a, ; uint32_t type_token_id
		i32 450; uint32_t java_map_index
	}, ; 258
	%struct.TypeMapModuleEntry {
		i32 u0x0200027c, ; uint32_t type_token_id
		i32 105; uint32_t java_map_index
	}, ; 259
	%struct.TypeMapModuleEntry {
		i32 u0x0200027d, ; uint32_t type_token_id
		i32 43; uint32_t java_map_index
	}, ; 260
	%struct.TypeMapModuleEntry {
		i32 u0x0200027e, ; uint32_t type_token_id
		i32 274; uint32_t java_map_index
	}, ; 261
	%struct.TypeMapModuleEntry {
		i32 u0x02000280, ; uint32_t type_token_id
		i32 159; uint32_t java_map_index
	}, ; 262
	%struct.TypeMapModuleEntry {
		i32 u0x02000281, ; uint32_t type_token_id
		i32 170; uint32_t java_map_index
	}, ; 263
	%struct.TypeMapModuleEntry {
		i32 u0x02000282, ; uint32_t type_token_id
		i32 301; uint32_t java_map_index
	}, ; 264
	%struct.TypeMapModuleEntry {
		i32 u0x02000284, ; uint32_t type_token_id
		i32 502; uint32_t java_map_index
	}, ; 265
	%struct.TypeMapModuleEntry {
		i32 u0x02000287, ; uint32_t type_token_id
		i32 296; uint32_t java_map_index
	}, ; 266
	%struct.TypeMapModuleEntry {
		i32 u0x02000289, ; uint32_t type_token_id
		i32 23; uint32_t java_map_index
	}, ; 267
	%struct.TypeMapModuleEntry {
		i32 u0x0200028a, ; uint32_t type_token_id
		i32 75; uint32_t java_map_index
	}, ; 268
	%struct.TypeMapModuleEntry {
		i32 u0x0200028b, ; uint32_t type_token_id
		i32 210; uint32_t java_map_index
	}, ; 269
	%struct.TypeMapModuleEntry {
		i32 u0x0200028c, ; uint32_t type_token_id
		i32 240; uint32_t java_map_index
	}, ; 270
	%struct.TypeMapModuleEntry {
		i32 u0x0200028e, ; uint32_t type_token_id
		i32 52; uint32_t java_map_index
	}, ; 271
	%struct.TypeMapModuleEntry {
		i32 u0x0200028f, ; uint32_t type_token_id
		i32 507; uint32_t java_map_index
	}, ; 272
	%struct.TypeMapModuleEntry {
		i32 u0x02000290, ; uint32_t type_token_id
		i32 108; uint32_t java_map_index
	}, ; 273
	%struct.TypeMapModuleEntry {
		i32 u0x02000291, ; uint32_t type_token_id
		i32 420; uint32_t java_map_index
	}, ; 274
	%struct.TypeMapModuleEntry {
		i32 u0x02000293, ; uint32_t type_token_id
		i32 27; uint32_t java_map_index
	}, ; 275
	%struct.TypeMapModuleEntry {
		i32 u0x02000294, ; uint32_t type_token_id
		i32 182; uint32_t java_map_index
	}, ; 276
	%struct.TypeMapModuleEntry {
		i32 u0x02000295, ; uint32_t type_token_id
		i32 358; uint32_t java_map_index
	}, ; 277
	%struct.TypeMapModuleEntry {
		i32 u0x02000296, ; uint32_t type_token_id
		i32 303; uint32_t java_map_index
	}, ; 278
	%struct.TypeMapModuleEntry {
		i32 u0x020002a6, ; uint32_t type_token_id
		i32 373; uint32_t java_map_index
	} ; 279
], align 4

@module3_managed_to_java_duplicates = internal dso_local constant [125 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000090, ; uint32_t type_token_id
		i32 151; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000092, ; uint32_t type_token_id
		i32 29; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000095, ; uint32_t type_token_id
		i32 462; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000097, ; uint32_t type_token_id
		i32 419; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000099, ; uint32_t type_token_id
		i32 332; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200009b, ; uint32_t type_token_id
		i32 173; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200009d, ; uint32_t type_token_id
		i32 410; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200009f, ; uint32_t type_token_id
		i32 17; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x020000a1, ; uint32_t type_token_id
		i32 110; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x020000a3, ; uint32_t type_token_id
		i32 483; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x020000a7, ; uint32_t type_token_id
		i32 285; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x020000a9, ; uint32_t type_token_id
		i32 497; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x020000ac, ; uint32_t type_token_id
		i32 473; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x020000ae, ; uint32_t type_token_id
		i32 24; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x020000b0, ; uint32_t type_token_id
		i32 308; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x020000b5, ; uint32_t type_token_id
		i32 130; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x020000b7, ; uint32_t type_token_id
		i32 440; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x020000ba, ; uint32_t type_token_id
		i32 253; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x020000c0, ; uint32_t type_token_id
		i32 260; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x020000c2, ; uint32_t type_token_id
		i32 260; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x020000c4, ; uint32_t type_token_id
		i32 323; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x020000c8, ; uint32_t type_token_id
		i32 334; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x020000ca, ; uint32_t type_token_id
		i32 2; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x020000d4, ; uint32_t type_token_id
		i32 365; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x020000d8, ; uint32_t type_token_id
		i32 342; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x020000db, ; uint32_t type_token_id
		i32 232; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x020000df, ; uint32_t type_token_id
		i32 225; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x020000e3, ; uint32_t type_token_id
		i32 189; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x020000e8, ; uint32_t type_token_id
		i32 38; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x020000ec, ; uint32_t type_token_id
		i32 174; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x020000f4, ; uint32_t type_token_id
		i32 265; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x020000fa, ; uint32_t type_token_id
		i32 115; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x020000fc, ; uint32_t type_token_id
		i32 164; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x020000fe, ; uint32_t type_token_id
		i32 399; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x02000100, ; uint32_t type_token_id
		i32 465; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x02000102, ; uint32_t type_token_id
		i32 508; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x02000115, ; uint32_t type_token_id
		i32 235; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x02000118, ; uint32_t type_token_id
		i32 417; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x0200011c, ; uint32_t type_token_id
		i32 302; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x02000120, ; uint32_t type_token_id
		i32 318; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x02000131, ; uint32_t type_token_id
		i32 402; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x02000132, ; uint32_t type_token_id
		i32 356; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x02000135, ; uint32_t type_token_id
		i32 454; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x0200013a, ; uint32_t type_token_id
		i32 315; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x0200013c, ; uint32_t type_token_id
		i32 493; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x0200013e, ; uint32_t type_token_id
		i32 529; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x02000140, ; uint32_t type_token_id
		i32 35; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x02000142, ; uint32_t type_token_id
		i32 527; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x02000144, ; uint32_t type_token_id
		i32 409; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x02000146, ; uint32_t type_token_id
		i32 364; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x02000148, ; uint32_t type_token_id
		i32 146; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x0200014a, ; uint32_t type_token_id
		i32 515; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x0200014c, ; uint32_t type_token_id
		i32 362; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x0200014e, ; uint32_t type_token_id
		i32 58; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x0200015d, ; uint32_t type_token_id
		i32 69; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x02000161, ; uint32_t type_token_id
		i32 4; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x02000163, ; uint32_t type_token_id
		i32 471; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x02000166, ; uint32_t type_token_id
		i32 269; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x02000187, ; uint32_t type_token_id
		i32 162; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x0200018d, ; uint32_t type_token_id
		i32 190; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x02000192, ; uint32_t type_token_id
		i32 91; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x02000196, ; uint32_t type_token_id
		i32 525; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x020001b3, ; uint32_t type_token_id
		i32 479; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x020001c5, ; uint32_t type_token_id
		i32 337; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x020001ce, ; uint32_t type_token_id
		i32 249; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x020001d1, ; uint32_t type_token_id
		i32 111; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x020001d2, ; uint32_t type_token_id
		i32 506; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x020001d6, ; uint32_t type_token_id
		i32 326; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x020001d8, ; uint32_t type_token_id
		i32 70; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x020001da, ; uint32_t type_token_id
		i32 263; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x020001dc, ; uint32_t type_token_id
		i32 33; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x020001de, ; uint32_t type_token_id
		i32 314; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x020001e0, ; uint32_t type_token_id
		i32 421; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x020001ea, ; uint32_t type_token_id
		i32 328; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x020001fb, ; uint32_t type_token_id
		i32 183; uint32_t java_map_index
	}, ; 74
	%struct.TypeMapModuleEntry {
		i32 u0x02000202, ; uint32_t type_token_id
		i32 127; uint32_t java_map_index
	}, ; 75
	%struct.TypeMapModuleEntry {
		i32 u0x02000208, ; uint32_t type_token_id
		i32 429; uint32_t java_map_index
	}, ; 76
	%struct.TypeMapModuleEntry {
		i32 u0x0200020b, ; uint32_t type_token_id
		i32 284; uint32_t java_map_index
	}, ; 77
	%struct.TypeMapModuleEntry {
		i32 u0x0200020d, ; uint32_t type_token_id
		i32 207; uint32_t java_map_index
	}, ; 78
	%struct.TypeMapModuleEntry {
		i32 u0x0200020f, ; uint32_t type_token_id
		i32 197; uint32_t java_map_index
	}, ; 79
	%struct.TypeMapModuleEntry {
		i32 u0x02000214, ; uint32_t type_token_id
		i32 32; uint32_t java_map_index
	}, ; 80
	%struct.TypeMapModuleEntry {
		i32 u0x02000216, ; uint32_t type_token_id
		i32 474; uint32_t java_map_index
	}, ; 81
	%struct.TypeMapModuleEntry {
		i32 u0x02000219, ; uint32_t type_token_id
		i32 3; uint32_t java_map_index
	}, ; 82
	%struct.TypeMapModuleEntry {
		i32 u0x0200021c, ; uint32_t type_token_id
		i32 320; uint32_t java_map_index
	}, ; 83
	%struct.TypeMapModuleEntry {
		i32 u0x0200021e, ; uint32_t type_token_id
		i32 511; uint32_t java_map_index
	}, ; 84
	%struct.TypeMapModuleEntry {
		i32 u0x02000220, ; uint32_t type_token_id
		i32 117; uint32_t java_map_index
	}, ; 85
	%struct.TypeMapModuleEntry {
		i32 u0x02000222, ; uint32_t type_token_id
		i32 531; uint32_t java_map_index
	}, ; 86
	%struct.TypeMapModuleEntry {
		i32 u0x02000224, ; uint32_t type_token_id
		i32 73; uint32_t java_map_index
	}, ; 87
	%struct.TypeMapModuleEntry {
		i32 u0x02000226, ; uint32_t type_token_id
		i32 193; uint32_t java_map_index
	}, ; 88
	%struct.TypeMapModuleEntry {
		i32 u0x0200022a, ; uint32_t type_token_id
		i32 491; uint32_t java_map_index
	}, ; 89
	%struct.TypeMapModuleEntry {
		i32 u0x0200022e, ; uint32_t type_token_id
		i32 79; uint32_t java_map_index
	}, ; 90
	%struct.TypeMapModuleEntry {
		i32 u0x02000230, ; uint32_t type_token_id
		i32 248; uint32_t java_map_index
	}, ; 91
	%struct.TypeMapModuleEntry {
		i32 u0x02000233, ; uint32_t type_token_id
		i32 128; uint32_t java_map_index
	}, ; 92
	%struct.TypeMapModuleEntry {
		i32 u0x02000234, ; uint32_t type_token_id
		i32 162; uint32_t java_map_index
	}, ; 93
	%struct.TypeMapModuleEntry {
		i32 u0x02000235, ; uint32_t type_token_id
		i32 162; uint32_t java_map_index
	}, ; 94
	%struct.TypeMapModuleEntry {
		i32 u0x02000237, ; uint32_t type_token_id
		i32 199; uint32_t java_map_index
	}, ; 95
	%struct.TypeMapModuleEntry {
		i32 u0x02000239, ; uint32_t type_token_id
		i32 143; uint32_t java_map_index
	}, ; 96
	%struct.TypeMapModuleEntry {
		i32 u0x0200023b, ; uint32_t type_token_id
		i32 46; uint32_t java_map_index
	}, ; 97
	%struct.TypeMapModuleEntry {
		i32 u0x0200023c, ; uint32_t type_token_id
		i32 20; uint32_t java_map_index
	}, ; 98
	%struct.TypeMapModuleEntry {
		i32 u0x0200023e, ; uint32_t type_token_id
		i32 220; uint32_t java_map_index
	}, ; 99
	%struct.TypeMapModuleEntry {
		i32 u0x02000240, ; uint32_t type_token_id
		i32 122; uint32_t java_map_index
	}, ; 100
	%struct.TypeMapModuleEntry {
		i32 u0x02000242, ; uint32_t type_token_id
		i32 233; uint32_t java_map_index
	}, ; 101
	%struct.TypeMapModuleEntry {
		i32 u0x02000244, ; uint32_t type_token_id
		i32 230; uint32_t java_map_index
	}, ; 102
	%struct.TypeMapModuleEntry {
		i32 u0x02000246, ; uint32_t type_token_id
		i32 354; uint32_t java_map_index
	}, ; 103
	%struct.TypeMapModuleEntry {
		i32 u0x0200024c, ; uint32_t type_token_id
		i32 80; uint32_t java_map_index
	}, ; 104
	%struct.TypeMapModuleEntry {
		i32 u0x0200024e, ; uint32_t type_token_id
		i32 60; uint32_t java_map_index
	}, ; 105
	%struct.TypeMapModuleEntry {
		i32 u0x02000250, ; uint32_t type_token_id
		i32 88; uint32_t java_map_index
	}, ; 106
	%struct.TypeMapModuleEntry {
		i32 u0x02000252, ; uint32_t type_token_id
		i32 351; uint32_t java_map_index
	}, ; 107
	%struct.TypeMapModuleEntry {
		i32 u0x02000254, ; uint32_t type_token_id
		i32 136; uint32_t java_map_index
	}, ; 108
	%struct.TypeMapModuleEntry {
		i32 u0x02000256, ; uint32_t type_token_id
		i32 34; uint32_t java_map_index
	}, ; 109
	%struct.TypeMapModuleEntry {
		i32 u0x02000258, ; uint32_t type_token_id
		i32 352; uint32_t java_map_index
	}, ; 110
	%struct.TypeMapModuleEntry {
		i32 u0x0200025a, ; uint32_t type_token_id
		i32 186; uint32_t java_map_index
	}, ; 111
	%struct.TypeMapModuleEntry {
		i32 u0x0200025c, ; uint32_t type_token_id
		i32 16; uint32_t java_map_index
	}, ; 112
	%struct.TypeMapModuleEntry {
		i32 u0x0200025e, ; uint32_t type_token_id
		i32 530; uint32_t java_map_index
	}, ; 113
	%struct.TypeMapModuleEntry {
		i32 u0x02000260, ; uint32_t type_token_id
		i32 443; uint32_t java_map_index
	}, ; 114
	%struct.TypeMapModuleEntry {
		i32 u0x02000262, ; uint32_t type_token_id
		i32 267; uint32_t java_map_index
	}, ; 115
	%struct.TypeMapModuleEntry {
		i32 u0x02000264, ; uint32_t type_token_id
		i32 66; uint32_t java_map_index
	}, ; 116
	%struct.TypeMapModuleEntry {
		i32 u0x02000266, ; uint32_t type_token_id
		i32 194; uint32_t java_map_index
	}, ; 117
	%struct.TypeMapModuleEntry {
		i32 u0x02000269, ; uint32_t type_token_id
		i32 384; uint32_t java_map_index
	}, ; 118
	%struct.TypeMapModuleEntry {
		i32 u0x0200027f, ; uint32_t type_token_id
		i32 274; uint32_t java_map_index
	}, ; 119
	%struct.TypeMapModuleEntry {
		i32 u0x02000283, ; uint32_t type_token_id
		i32 301; uint32_t java_map_index
	}, ; 120
	%struct.TypeMapModuleEntry {
		i32 u0x02000285, ; uint32_t type_token_id
		i32 99; uint32_t java_map_index
	}, ; 121
	%struct.TypeMapModuleEntry {
		i32 u0x02000288, ; uint32_t type_token_id
		i32 296; uint32_t java_map_index
	}, ; 122
	%struct.TypeMapModuleEntry {
		i32 u0x0200028d, ; uint32_t type_token_id
		i32 240; uint32_t java_map_index
	}, ; 123
	%struct.TypeMapModuleEntry {
		i32 u0x02000292, ; uint32_t type_token_id
		i32 420; uint32_t java_map_index
	} ; 124
], align 4

@module4_managed_to_java = internal dso_local constant [8 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000005, ; uint32_t type_token_id
		i32 400; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000006, ; uint32_t type_token_id
		i32 281; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000007, ; uint32_t type_token_id
		i32 431; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000011, ; uint32_t type_token_id
		i32 428; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 86; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000013, ; uint32_t type_token_id
		i32 424; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000014, ; uint32_t type_token_id
		i32 212; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 112; uint32_t java_map_index
	} ; 7
], align 4

@module5_managed_to_java = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 438; uint32_t java_map_index
	} ; 0
], align 4

@module5_managed_to_java_duplicates = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 438; uint32_t java_map_index
	} ; 0
], align 4

@module6_managed_to_java = internal dso_local constant [8 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 234; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 299; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 243; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 472; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 264; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000010, ; uint32_t type_token_id
		i32 262; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000011, ; uint32_t type_token_id
		i32 172; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 307; uint32_t java_map_index
	} ; 7
], align 4

@module6_managed_to_java_duplicates = internal dso_local constant [5 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 299; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000013, ; uint32_t type_token_id
		i32 234; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000014, ; uint32_t type_token_id
		i32 264; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 172; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000016, ; uint32_t type_token_id
		i32 243; uint32_t java_map_index
	} ; 4
], align 4

@module7_managed_to_java = internal dso_local constant [14 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000006, ; uint32_t type_token_id
		i32 26; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 159; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 1; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 500; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000030, ; uint32_t type_token_id
		i32 76; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000034, ; uint32_t type_token_id
		i32 379; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000038, ; uint32_t type_token_id
		i32 67; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 316; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000040, ; uint32_t type_token_id
		i32 294; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000044, ; uint32_t type_token_id
		i32 325; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000048, ; uint32_t type_token_id
		i32 40; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 129; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 242; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000094, ; uint32_t type_token_id
		i32 12; uint32_t java_map_index
	} ; 13
], align 4

@module7_managed_to_java_duplicates = internal dso_local constant [2 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 26; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 26; uint32_t java_map_index
	} ; 1
], align 4

@module8_managed_to_java = internal dso_local constant [111 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000066, ; uint32_t type_token_id
		i32 512; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000067, ; uint32_t type_token_id
		i32 408; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000068, ; uint32_t type_token_id
		i32 187; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000069, ; uint32_t type_token_id
		i32 84; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200006a, ; uint32_t type_token_id
		i32 310; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200006b, ; uint32_t type_token_id
		i32 448; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 528; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 306; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 103; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000070, ; uint32_t type_token_id
		i32 50; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000072, ; uint32_t type_token_id
		i32 370; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000073, ; uint32_t type_token_id
		i32 85; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000075, ; uint32_t type_token_id
		i32 63; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000077, ; uint32_t type_token_id
		i32 292; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000078, ; uint32_t type_token_id
		i32 304; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x0200007a, ; uint32_t type_token_id
		i32 322; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x0200007c, ; uint32_t type_token_id
		i32 484; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x0200007e, ; uint32_t type_token_id
		i32 98; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x02000080, ; uint32_t type_token_id
		i32 413; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x02000082, ; uint32_t type_token_id
		i32 394; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x02000084, ; uint32_t type_token_id
		i32 42; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x02000086, ; uint32_t type_token_id
		i32 405; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x02000088, ; uint32_t type_token_id
		i32 381; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x02000089, ; uint32_t type_token_id
		i32 246; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 480; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x0200008b, ; uint32_t type_token_id
		i32 165; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x0200008c, ; uint32_t type_token_id
		i32 153; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x0200008e, ; uint32_t type_token_id
		i32 280; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x02000090, ; uint32_t type_token_id
		i32 398; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x02000091, ; uint32_t type_token_id
		i32 6; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x02000092, ; uint32_t type_token_id
		i32 268; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x02000093, ; uint32_t type_token_id
		i32 312; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x02000094, ; uint32_t type_token_id
		i32 317; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x02000095, ; uint32_t type_token_id
		i32 486; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x02000096, ; uint32_t type_token_id
		i32 283; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x02000098, ; uint32_t type_token_id
		i32 270; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x0200009a, ; uint32_t type_token_id
		i32 175; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x0200009b, ; uint32_t type_token_id
		i32 403; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x0200009d, ; uint32_t type_token_id
		i32 71; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x0200009f, ; uint32_t type_token_id
		i32 8; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x020000a1, ; uint32_t type_token_id
		i32 152; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x020000a3, ; uint32_t type_token_id
		i32 505; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 145; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x020000a5, ; uint32_t type_token_id
		i32 261; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x020000a6, ; uint32_t type_token_id
		i32 353; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x020000a8, ; uint32_t type_token_id
		i32 287; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x020000aa, ; uint32_t type_token_id
		i32 53; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x020000ac, ; uint32_t type_token_id
		i32 385; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x020000ad, ; uint32_t type_token_id
		i32 179; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x020000ae, ; uint32_t type_token_id
		i32 361; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x020000b1, ; uint32_t type_token_id
		i32 324; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x020000b2, ; uint32_t type_token_id
		i32 456; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x020000b3, ; uint32_t type_token_id
		i32 30; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x020000b5, ; uint32_t type_token_id
		i32 401; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x020000b6, ; uint32_t type_token_id
		i32 28; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x020000b8, ; uint32_t type_token_id
		i32 9; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x020000ba, ; uint32_t type_token_id
		i32 90; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x020000bc, ; uint32_t type_token_id
		i32 227; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x020000be, ; uint32_t type_token_id
		i32 455; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x020000bf, ; uint32_t type_token_id
		i32 244; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x020000c1, ; uint32_t type_token_id
		i32 231; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x020000c2, ; uint32_t type_token_id
		i32 432; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x020000c3, ; uint32_t type_token_id
		i32 276; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x020000c5, ; uint32_t type_token_id
		i32 135; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x020000c6, ; uint32_t type_token_id
		i32 114; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x020000c8, ; uint32_t type_token_id
		i32 201; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x020000ca, ; uint32_t type_token_id
		i32 477; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x020000cc, ; uint32_t type_token_id
		i32 369; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x020000ce, ; uint32_t type_token_id
		i32 239; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x020000d0, ; uint32_t type_token_id
		i32 5; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x020000d2, ; uint32_t type_token_id
		i32 389; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x020000d3, ; uint32_t type_token_id
		i32 449; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x020000d4, ; uint32_t type_token_id
		i32 184; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x020000d6, ; uint32_t type_token_id
		i32 277; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x020000d8, ; uint32_t type_token_id
		i32 313; uint32_t java_map_index
	}, ; 74
	%struct.TypeMapModuleEntry {
		i32 u0x020000da, ; uint32_t type_token_id
		i32 217; uint32_t java_map_index
	}, ; 75
	%struct.TypeMapModuleEntry {
		i32 u0x020000dc, ; uint32_t type_token_id
		i32 278; uint32_t java_map_index
	}, ; 76
	%struct.TypeMapModuleEntry {
		i32 u0x020000dd, ; uint32_t type_token_id
		i32 501; uint32_t java_map_index
	}, ; 77
	%struct.TypeMapModuleEntry {
		i32 u0x020000df, ; uint32_t type_token_id
		i32 250; uint32_t java_map_index
	}, ; 78
	%struct.TypeMapModuleEntry {
		i32 u0x020000e1, ; uint32_t type_token_id
		i32 222; uint32_t java_map_index
	}, ; 79
	%struct.TypeMapModuleEntry {
		i32 u0x020000e2, ; uint32_t type_token_id
		i32 196; uint32_t java_map_index
	}, ; 80
	%struct.TypeMapModuleEntry {
		i32 u0x020000e4, ; uint32_t type_token_id
		i32 49; uint32_t java_map_index
	}, ; 81
	%struct.TypeMapModuleEntry {
		i32 u0x020000e6, ; uint32_t type_token_id
		i32 25; uint32_t java_map_index
	}, ; 82
	%struct.TypeMapModuleEntry {
		i32 u0x020000e8, ; uint32_t type_token_id
		i32 327; uint32_t java_map_index
	}, ; 83
	%struct.TypeMapModuleEntry {
		i32 u0x020000ea, ; uint32_t type_token_id
		i32 437; uint32_t java_map_index
	}, ; 84
	%struct.TypeMapModuleEntry {
		i32 u0x020000ec, ; uint32_t type_token_id
		i32 459; uint32_t java_map_index
	}, ; 85
	%struct.TypeMapModuleEntry {
		i32 u0x020000ed, ; uint32_t type_token_id
		i32 482; uint32_t java_map_index
	}, ; 86
	%struct.TypeMapModuleEntry {
		i32 u0x020000ee, ; uint32_t type_token_id
		i32 101; uint32_t java_map_index
	}, ; 87
	%struct.TypeMapModuleEntry {
		i32 u0x020000ef, ; uint32_t type_token_id
		i32 371; uint32_t java_map_index
	}, ; 88
	%struct.TypeMapModuleEntry {
		i32 u0x020000f0, ; uint32_t type_token_id
		i32 427; uint32_t java_map_index
	}, ; 89
	%struct.TypeMapModuleEntry {
		i32 u0x020000f2, ; uint32_t type_token_id
		i32 414; uint32_t java_map_index
	}, ; 90
	%struct.TypeMapModuleEntry {
		i32 u0x020000f4, ; uint32_t type_token_id
		i32 441; uint32_t java_map_index
	}, ; 91
	%struct.TypeMapModuleEntry {
		i32 u0x020000f6, ; uint32_t type_token_id
		i32 435; uint32_t java_map_index
	}, ; 92
	%struct.TypeMapModuleEntry {
		i32 u0x020000f7, ; uint32_t type_token_id
		i32 156; uint32_t java_map_index
	}, ; 93
	%struct.TypeMapModuleEntry {
		i32 u0x020000f8, ; uint32_t type_token_id
		i32 524; uint32_t java_map_index
	}, ; 94
	%struct.TypeMapModuleEntry {
		i32 u0x020000fa, ; uint32_t type_token_id
		i32 346; uint32_t java_map_index
	}, ; 95
	%struct.TypeMapModuleEntry {
		i32 u0x020000fc, ; uint32_t type_token_id
		i32 213; uint32_t java_map_index
	}, ; 96
	%struct.TypeMapModuleEntry {
		i32 u0x020000fe, ; uint32_t type_token_id
		i32 266; uint32_t java_map_index
	}, ; 97
	%struct.TypeMapModuleEntry {
		i32 u0x02000100, ; uint32_t type_token_id
		i32 51; uint32_t java_map_index
	}, ; 98
	%struct.TypeMapModuleEntry {
		i32 u0x02000102, ; uint32_t type_token_id
		i32 87; uint32_t java_map_index
	}, ; 99
	%struct.TypeMapModuleEntry {
		i32 u0x02000104, ; uint32_t type_token_id
		i32 430; uint32_t java_map_index
	}, ; 100
	%struct.TypeMapModuleEntry {
		i32 u0x02000106, ; uint32_t type_token_id
		i32 469; uint32_t java_map_index
	}, ; 101
	%struct.TypeMapModuleEntry {
		i32 u0x02000107, ; uint32_t type_token_id
		i32 48; uint32_t java_map_index
	}, ; 102
	%struct.TypeMapModuleEntry {
		i32 u0x02000108, ; uint32_t type_token_id
		i32 383; uint32_t java_map_index
	}, ; 103
	%struct.TypeMapModuleEntry {
		i32 u0x02000109, ; uint32_t type_token_id
		i32 407; uint32_t java_map_index
	}, ; 104
	%struct.TypeMapModuleEntry {
		i32 u0x0200010a, ; uint32_t type_token_id
		i32 380; uint32_t java_map_index
	}, ; 105
	%struct.TypeMapModuleEntry {
		i32 u0x0200010c, ; uint32_t type_token_id
		i32 94; uint32_t java_map_index
	}, ; 106
	%struct.TypeMapModuleEntry {
		i32 u0x0200010d, ; uint32_t type_token_id
		i32 150; uint32_t java_map_index
	}, ; 107
	%struct.TypeMapModuleEntry {
		i32 u0x0200010e, ; uint32_t type_token_id
		i32 360; uint32_t java_map_index
	}, ; 108
	%struct.TypeMapModuleEntry {
		i32 u0x02000110, ; uint32_t type_token_id
		i32 180; uint32_t java_map_index
	}, ; 109
	%struct.TypeMapModuleEntry {
		i32 u0x02000112, ; uint32_t type_token_id
		i32 488; uint32_t java_map_index
	} ; 110
], align 4

@module8_managed_to_java_duplicates = internal dso_local constant [62 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200006f, ; uint32_t type_token_id
		i32 103; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000071, ; uint32_t type_token_id
		i32 50; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000074, ; uint32_t type_token_id
		i32 512; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000076, ; uint32_t type_token_id
		i32 63; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000079, ; uint32_t type_token_id
		i32 304; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200007b, ; uint32_t type_token_id
		i32 322; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200007d, ; uint32_t type_token_id
		i32 484; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200007f, ; uint32_t type_token_id
		i32 98; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000081, ; uint32_t type_token_id
		i32 413; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000083, ; uint32_t type_token_id
		i32 394; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000085, ; uint32_t type_token_id
		i32 42; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000087, ; uint32_t type_token_id
		i32 405; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200008d, ; uint32_t type_token_id
		i32 153; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x0200008f, ; uint32_t type_token_id
		i32 280; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000097, ; uint32_t type_token_id
		i32 283; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000099, ; uint32_t type_token_id
		i32 270; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x0200009c, ; uint32_t type_token_id
		i32 403; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x0200009e, ; uint32_t type_token_id
		i32 71; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x020000a0, ; uint32_t type_token_id
		i32 8; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x020000a2, ; uint32_t type_token_id
		i32 152; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x020000a7, ; uint32_t type_token_id
		i32 353; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x020000a9, ; uint32_t type_token_id
		i32 287; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x020000ab, ; uint32_t type_token_id
		i32 53; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x020000af, ; uint32_t type_token_id
		i32 361; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x020000b0, ; uint32_t type_token_id
		i32 179; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x020000b4, ; uint32_t type_token_id
		i32 30; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x020000b7, ; uint32_t type_token_id
		i32 28; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x020000b9, ; uint32_t type_token_id
		i32 9; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x020000bb, ; uint32_t type_token_id
		i32 90; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x020000bd, ; uint32_t type_token_id
		i32 227; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x020000c0, ; uint32_t type_token_id
		i32 244; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x020000c4, ; uint32_t type_token_id
		i32 276; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x020000c7, ; uint32_t type_token_id
		i32 114; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x020000c9, ; uint32_t type_token_id
		i32 201; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x020000cb, ; uint32_t type_token_id
		i32 477; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x020000cd, ; uint32_t type_token_id
		i32 369; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x020000cf, ; uint32_t type_token_id
		i32 239; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x020000d1, ; uint32_t type_token_id
		i32 5; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x020000d5, ; uint32_t type_token_id
		i32 184; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x020000d7, ; uint32_t type_token_id
		i32 277; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x020000d9, ; uint32_t type_token_id
		i32 313; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x020000db, ; uint32_t type_token_id
		i32 217; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x020000de, ; uint32_t type_token_id
		i32 501; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x020000e0, ; uint32_t type_token_id
		i32 250; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x020000e3, ; uint32_t type_token_id
		i32 196; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x020000e5, ; uint32_t type_token_id
		i32 49; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x020000e7, ; uint32_t type_token_id
		i32 25; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x020000e9, ; uint32_t type_token_id
		i32 327; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x020000eb, ; uint32_t type_token_id
		i32 437; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x020000f1, ; uint32_t type_token_id
		i32 427; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x020000f3, ; uint32_t type_token_id
		i32 414; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x020000f5, ; uint32_t type_token_id
		i32 441; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x020000f9, ; uint32_t type_token_id
		i32 524; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x020000fb, ; uint32_t type_token_id
		i32 346; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x020000fd, ; uint32_t type_token_id
		i32 213; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x020000ff, ; uint32_t type_token_id
		i32 266; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x02000101, ; uint32_t type_token_id
		i32 51; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x02000103, ; uint32_t type_token_id
		i32 87; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x02000105, ; uint32_t type_token_id
		i32 430; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x0200010b, ; uint32_t type_token_id
		i32 380; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x0200010f, ; uint32_t type_token_id
		i32 360; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x02000111, ; uint32_t type_token_id
		i32 180; uint32_t java_map_index
	} ; 61
], align 4

@module9_managed_to_java = internal dso_local constant [4 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000004, ; uint32_t type_token_id
		i32 523; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000006, ; uint32_t type_token_id
		i32 21; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000007, ; uint32_t type_token_id
		i32 126; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 149; uint32_t java_map_index
	} ; 3
], align 4

@module9_managed_to_java_duplicates = internal dso_local constant [2 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000005, ; uint32_t type_token_id
		i32 523; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 149; uint32_t java_map_index
	} ; 1
], align 4

@module10_managed_to_java = internal dso_local constant [15 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000023, ; uint32_t type_token_id
		i32 41; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000025, ; uint32_t type_token_id
		i32 341; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000027, ; uint32_t type_token_id
		i32 205; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000029, ; uint32_t type_token_id
		i32 64; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200002b, ; uint32_t type_token_id
		i32 95; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 503; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200002e, ; uint32_t type_token_id
		i32 460; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000030, ; uint32_t type_token_id
		i32 219; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000031, ; uint32_t type_token_id
		i32 163; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000033, ; uint32_t type_token_id
		i32 245; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000034, ; uint32_t type_token_id
		i32 125; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000035, ; uint32_t type_token_id
		i32 82; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000037, ; uint32_t type_token_id
		i32 273; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000039, ; uint32_t type_token_id
		i32 349; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 390; uint32_t java_map_index
	} ; 14
], align 4

@module10_managed_to_java_duplicates = internal dso_local constant [10 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000024, ; uint32_t type_token_id
		i32 41; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000026, ; uint32_t type_token_id
		i32 341; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000028, ; uint32_t type_token_id
		i32 205; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200002a, ; uint32_t type_token_id
		i32 64; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200002d, ; uint32_t type_token_id
		i32 503; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200002f, ; uint32_t type_token_id
		i32 460; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000032, ; uint32_t type_token_id
		i32 163; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000036, ; uint32_t type_token_id
		i32 82; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000038, ; uint32_t type_token_id
		i32 273; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200003b, ; uint32_t type_token_id
		i32 390; uint32_t java_map_index
	} ; 9
], align 4

; Java to managed map
@map_java = dso_local local_unnamed_addr constant [535 x %struct.TypeMapJava] [
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200006b, ; uint32_t type_token_id
		i32 342; uint32_t java_name_index
	}, ; 0
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000276, ; uint32_t type_token_id
		i32 254; uint32_t java_name_index
	}, ; 1
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 35; uint32_t java_name_index
	}, ; 2
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000218, ; uint32_t type_token_id
		i32 198; uint32_t java_name_index
	}, ; 3
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200015e, ; uint32_t type_token_id
		i32 113; uint32_t java_name_index
	}, ; 4
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000d0, ; uint32_t type_token_id
		i32 474; uint32_t java_name_index
	}, ; 5
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000091, ; uint32_t type_token_id
		i32 434; uint32_t java_name_index
	}, ; 6
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000053, ; uint32_t type_token_id
		i32 320; uint32_t java_name_index
	}, ; 7
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 444; uint32_t java_name_index
	}, ; 8
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 460; uint32_t java_name_index
	}, ; 9
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000055, ; uint32_t type_token_id
		i32 322; uint32_t java_name_index
	}, ; 10
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000016, ; uint32_t type_token_id
		i32 288; uint32_t java_name_index
	}, ; 11
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x02000094, ; uint32_t type_token_id
		i32 404; uint32_t java_name_index
	}, ; 12
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200003e, ; uint32_t type_token_id
		i32 304; uint32_t java_name_index
	}, ; 13
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000d2, ; uint32_t type_token_id
		i32 42; uint32_t java_name_index
	}, ; 14
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200003d, ; uint32_t type_token_id
		i32 303; uint32_t java_name_index
	}, ; 15
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 234; uint32_t java_name_index
	}, ; 16
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 11; uint32_t java_name_index
	}, ; 17
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200012d, ; uint32_t type_token_id
		i32 92; uint32_t java_name_index
	}, ; 18
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000032, ; uint32_t type_token_id
		i32 292; uint32_t java_name_index
	}, ; 19
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 213; uint32_t java_name_index
	}, ; 20
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000006, ; uint32_t type_token_id
		i32 517; uint32_t java_name_index
	}, ; 21
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000069, ; uint32_t type_token_id
		i32 341; uint32_t java_name_index
	}, ; 22
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000289, ; uint32_t type_token_id
		i32 267; uint32_t java_name_index
	}, ; 23
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 20; uint32_t java_name_index
	}, ; 24
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 487; uint32_t java_name_index
	}, ; 25
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 393; uint32_t java_name_index
	}, ; 26
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000293, ; uint32_t type_token_id
		i32 275; uint32_t java_name_index
	}, ; 27
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 459; uint32_t java_name_index
	}, ; 28
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000091, ; uint32_t type_token_id
		i32 4; uint32_t java_name_index
	}, ; 29
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 457; uint32_t java_name_index
	}, ; 30
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000049, ; uint32_t type_token_id
		i32 312; uint32_t java_name_index
	}, ; 31
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000213, ; uint32_t type_token_id
		i32 195; uint32_t java_name_index
	}, ; 32
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 160; uint32_t java_name_index
	}, ; 33
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 231; uint32_t java_name_index
	}, ; 34
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 101; uint32_t java_name_index
	}, ; 35
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 337; uint32_t java_name_index
	}, ; 36
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 373; uint32_t java_name_index
	}, ; 37
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000e7, ; uint32_t type_token_id
		i32 54; uint32_t java_name_index
	}, ; 38
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200015f, ; uint32_t type_token_id
		i32 114; uint32_t java_name_index
	}, ; 39
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x02000048, ; uint32_t type_token_id
		i32 401; uint32_t java_name_index
	}, ; 40
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 520; uint32_t java_name_index
	}, ; 41
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 425; uint32_t java_name_index
	}, ; 42
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200027d, ; uint32_t type_token_id
		i32 260; uint32_t java_name_index
	}, ; 43
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000086, ; uint32_t type_token_id
		i32 364; uint32_t java_name_index
	}, ; 44
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000275, ; uint32_t type_token_id
		i32 253; uint32_t java_name_index
	}, ; 45
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 217; uint32_t java_name_index
	}, ; 46
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001f8, ; uint32_t type_token_id
		i32 175; uint32_t java_name_index
	}, ; 47
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000107, ; uint32_t type_token_id
		i32 507; uint32_t java_name_index
	}, ; 48
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 486; uint32_t java_name_index
	}, ; 49
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 414; uint32_t java_name_index
	}, ; 50
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 503; uint32_t java_name_index
	}, ; 51
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200028e, ; uint32_t type_token_id
		i32 271; uint32_t java_name_index
	}, ; 52
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 451; uint32_t java_name_index
	}, ; 53
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 302; uint32_t java_name_index
	}, ; 54
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200026a, ; uint32_t type_token_id
		i32 242; uint32_t java_name_index
	}, ; 55
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000160, ; uint32_t type_token_id
		i32 115; uint32_t java_name_index
	}, ; 56
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000052, ; uint32_t type_token_id
		i32 319; uint32_t java_name_index
	}, ; 57
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 108; uint32_t java_name_index
	}, ; 58
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000f6, ; uint32_t type_token_id
		i32 65; uint32_t java_name_index
	}, ; 59
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 227; uint32_t java_name_index
	}, ; 60
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000050, ; uint32_t type_token_id
		i32 317; uint32_t java_name_index
	}, ; 61
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001a1, ; uint32_t type_token_id
		i32 128; uint32_t java_name_index
	}, ; 62
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 417; uint32_t java_name_index
	}, ; 63
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 523; uint32_t java_name_index
	}, ; 64
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001c4, ; uint32_t type_token_id
		i32 148; uint32_t java_name_index
	}, ; 65
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 238; uint32_t java_name_index
	}, ; 66
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x02000038, ; uint32_t type_token_id
		i32 397; uint32_t java_name_index
	}, ; 67
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200024a, ; uint32_t type_token_id
		i32 225; uint32_t java_name_index
	}, ; 68
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 112; uint32_t java_name_index
	}, ; 69
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 158; uint32_t java_name_index
	}, ; 70
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 443; uint32_t java_name_index
	}, ; 71
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000081, ; uint32_t type_token_id
		i32 359; uint32_t java_name_index
	}, ; 72
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000223, ; uint32_t type_token_id
		i32 204; uint32_t java_name_index
	}, ; 73
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000018, ; uint32_t type_token_id
		i32 366; uint32_t java_name_index
	}, ; 74
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200028a, ; uint32_t type_token_id
		i32 268; uint32_t java_name_index
	}, ; 75
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x02000030, ; uint32_t type_token_id
		i32 395; uint32_t java_name_index
	}, ; 76
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000f2, ; uint32_t type_token_id
		i32 62; uint32_t java_name_index
	}, ; 77
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000217, ; uint32_t type_token_id
		i32 197; uint32_t java_name_index
	}, ; 78
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 211; uint32_t java_name_index
	}, ; 79
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 226; uint32_t java_name_index
	}, ; 80
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000206, ; uint32_t type_token_id
		i32 186; uint32_t java_name_index
	}, ; 81
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 531; uint32_t java_name_index
	}, ; 82
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000067, ; uint32_t type_token_id
		i32 339; uint32_t java_name_index
	}, ; 83
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000069, ; uint32_t type_token_id
		i32 408; uint32_t java_name_index
	}, ; 84
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000073, ; uint32_t type_token_id
		i32 416; uint32_t java_name_index
	}, ; 85
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000012, ; uint32_t type_token_id
		i32 380; uint32_t java_name_index
	}, ; 86
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 504; uint32_t java_name_index
	}, ; 87
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 228; uint32_t java_name_index
	}, ; 88
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 331; uint32_t java_name_index
	}, ; 89
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 461; uint32_t java_name_index
	}, ; 90
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000191, ; uint32_t type_token_id
		i32 124; uint32_t java_name_index
	}, ; 91
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200004f, ; uint32_t type_token_id
		i32 316; uint32_t java_name_index
	}, ; 92
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001c7, ; uint32_t type_token_id
		i32 150; uint32_t java_name_index
	}, ; 93
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200010c, ; uint32_t type_token_id
		i32 511; uint32_t java_name_index
	}, ; 94
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x0200002b, ; uint32_t type_token_id
		i32 524; uint32_t java_name_index
	}, ; 95
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x0200001a, ; uint32_t type_token_id
		i32 368; uint32_t java_name_index
	}, ; 96
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000087, ; uint32_t type_token_id
		i32 0; uint32_t java_name_index
	}, ; 97
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 422; uint32_t java_name_index
	}, ; 98
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 251; uint32_t java_name_index
	}, ; 99
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000073, ; uint32_t type_token_id
		i32 349; uint32_t java_name_index
	}, ; 100
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ee, ; uint32_t type_token_id
		i32 492; uint32_t java_name_index
	}, ; 101
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000274, ; uint32_t type_token_id
		i32 252; uint32_t java_name_index
	}, ; 102
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 413; uint32_t java_name_index
	}, ; 103
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 308; uint32_t java_name_index
	}, ; 104
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200027c, ; uint32_t type_token_id
		i32 259; uint32_t java_name_index
	}, ; 105
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000104, ; uint32_t type_token_id
		i32 73; uint32_t java_name_index
	}, ; 106
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200005a, ; uint32_t type_token_id
		i32 327; uint32_t java_name_index
	}, ; 107
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000290, ; uint32_t type_token_id
		i32 273; uint32_t java_name_index
	}, ; 108
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001e2, ; uint32_t type_token_id
		i32 163; uint32_t java_name_index
	}, ; 109
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 12; uint32_t java_name_index
	}, ; 110
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001d0, ; uint32_t type_token_id
		i32 155; uint32_t java_name_index
	}, ; 111
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000015, ; uint32_t type_token_id
		i32 383; uint32_t java_name_index
	}, ; 112
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000279, ; uint32_t type_token_id
		i32 257; uint32_t java_name_index
	}, ; 113
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 469; uint32_t java_name_index
	}, ; 114
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 67; uint32_t java_name_index
	}, ; 115
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000071, ; uint32_t type_token_id
		i32 347; uint32_t java_name_index
	}, ; 116
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200021f, ; uint32_t type_token_id
		i32 202; uint32_t java_name_index
	}, ; 117
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001ef, ; uint32_t type_token_id
		i32 169; uint32_t java_name_index
	}, ; 118
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 345; uint32_t java_name_index
	}, ; 119
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000061, ; uint32_t type_token_id
		i32 334; uint32_t java_name_index
	}, ; 120
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000e5, ; uint32_t type_token_id
		i32 52; uint32_t java_name_index
	}, ; 121
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 219; uint32_t java_name_index
	}, ; 122
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000111, ; uint32_t type_token_id
		i32 81; uint32_t java_name_index
	}, ; 123
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001ba, ; uint32_t type_token_id
		i32 139; uint32_t java_name_index
	}, ; 124
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x02000034, ; uint32_t type_token_id
		i32 530; uint32_t java_name_index
	}, ; 125
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000007, ; uint32_t type_token_id
		i32 518; uint32_t java_name_index
	}, ; 126
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000201, ; uint32_t type_token_id
		i32 182; uint32_t java_name_index
	}, ; 127
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000232, ; uint32_t type_token_id
		i32 214; uint32_t java_name_index
	}, ; 128
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 402; uint32_t java_name_index
	}, ; 129
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000b4, ; uint32_t type_token_id
		i32 25; uint32_t java_name_index
	}, ; 130
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000249, ; uint32_t type_token_id
		i32 224; uint32_t java_name_index
	}, ; 131
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001e4, ; uint32_t type_token_id
		i32 165; uint32_t java_name_index
	}, ; 132
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000059, ; uint32_t type_token_id
		i32 326; uint32_t java_name_index
	}, ; 133
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000051, ; uint32_t type_token_id
		i32 318; uint32_t java_name_index
	}, ; 134
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000c5, ; uint32_t type_token_id
		i32 468; uint32_t java_name_index
	}, ; 135
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 230; uint32_t java_name_index
	}, ; 136
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000088, ; uint32_t type_token_id
		i32 1; uint32_t java_name_index
	}, ; 137
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 14; uint32_t java_name_index
	}, ; 138
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200010b, ; uint32_t type_token_id
		i32 78; uint32_t java_name_index
	}, ; 139
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200011a, ; uint32_t type_token_id
		i32 87; uint32_t java_name_index
	}, ; 140
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000b2, ; uint32_t type_token_id
		i32 23; uint32_t java_name_index
	}, ; 141
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000de, ; uint32_t type_token_id
		i32 49; uint32_t java_name_index
	}, ; 142
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 216; uint32_t java_name_index
	}, ; 143
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200026f, ; uint32_t type_token_id
		i32 247; uint32_t java_name_index
	}, ; 144
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 447; uint32_t java_name_index
	}, ; 145
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 105; uint32_t java_name_index
	}, ; 146
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001ae, ; uint32_t type_token_id
		i32 131; uint32_t java_name_index
	}, ; 147
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000b3, ; uint32_t type_token_id
		i32 24; uint32_t java_name_index
	}, ; 148
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 519; uint32_t java_name_index
	}, ; 149
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200010d, ; uint32_t type_token_id
		i32 512; uint32_t java_name_index
	}, ; 150
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200008f, ; uint32_t type_token_id
		i32 3; uint32_t java_name_index
	}, ; 151
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 445; uint32_t java_name_index
	}, ; 152
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 431; uint32_t java_name_index
	}, ; 153
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000204, ; uint32_t type_token_id
		i32 184; uint32_t java_name_index
	}, ; 154
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000062, ; uint32_t type_token_id
		i32 335; uint32_t java_name_index
	}, ; 155
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f7, ; uint32_t type_token_id
		i32 498; uint32_t java_name_index
	}, ; 156
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001af, ; uint32_t type_token_id
		i32 132; uint32_t java_name_index
	}, ; 157
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200005f, ; uint32_t type_token_id
		i32 332; uint32_t java_name_index
	}, ; 158
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000280, ; uint32_t type_token_id
		i32 262; uint32_t java_name_index
	}, ; 159
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000a5, ; uint32_t type_token_id
		i32 15; uint32_t java_name_index
	}, ; 160
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000015, ; uint32_t type_token_id
		i32 286; uint32_t java_name_index
	}, ; 161
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000186, ; uint32_t type_token_id
		i32 122; uint32_t java_name_index
	}, ; 162
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 528; uint32_t java_name_index
	}, ; 163
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 68; uint32_t java_name_index
	}, ; 164
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200008b, ; uint32_t type_token_id
		i32 430; uint32_t java_name_index
	}, ; 165
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000085, ; uint32_t type_token_id
		i32 363; uint32_t java_name_index
	}, ; 166
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000072, ; uint32_t type_token_id
		i32 348; uint32_t java_name_index
	}, ; 167
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000167, ; uint32_t type_token_id
		i32 117; uint32_t java_name_index
	}, ; 168
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000013, ; uint32_t type_token_id
		i32 285; uint32_t java_name_index
	}, ; 169
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000281, ; uint32_t type_token_id
		i32 263; uint32_t java_name_index
	}, ; 170
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001be, ; uint32_t type_token_id
		i32 142; uint32_t java_name_index
	}, ; 171
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x02000011, ; uint32_t type_token_id
		i32 391; uint32_t java_name_index
	}, ; 172
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 9; uint32_t java_name_index
	}, ; 173
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 57; uint32_t java_name_index
	}, ; 174
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200009a, ; uint32_t type_token_id
		i32 441; uint32_t java_name_index
	}, ; 175
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000ed, ; uint32_t type_token_id
		i32 58; uint32_t java_name_index
	}, ; 176
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001cf, ; uint32_t type_token_id
		i32 154; uint32_t java_name_index
	}, ; 177
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000033, ; uint32_t type_token_id
		i32 293; uint32_t java_name_index
	}, ; 178
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ad, ; uint32_t type_token_id
		i32 453; uint32_t java_name_index
	}, ; 179
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 514; uint32_t java_name_index
	}, ; 180
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000038, ; uint32_t type_token_id
		i32 298; uint32_t java_name_index
	}, ; 181
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000294, ; uint32_t type_token_id
		i32 276; uint32_t java_name_index
	}, ; 182
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001fa, ; uint32_t type_token_id
		i32 176; uint32_t java_name_index
	}, ; 183
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 477; uint32_t java_name_index
	}, ; 184
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000040, ; uint32_t type_token_id
		i32 306; uint32_t java_name_index
	}, ; 185
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 233; uint32_t java_name_index
	}, ; 186
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000068, ; uint32_t type_token_id
		i32 407; uint32_t java_name_index
	}, ; 187
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000cd, ; uint32_t type_token_id
		i32 38; uint32_t java_name_index
	}, ; 188
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000e2, ; uint32_t type_token_id
		i32 51; uint32_t java_name_index
	}, ; 189
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000188, ; uint32_t type_token_id
		i32 123; uint32_t java_name_index
	}, ; 190
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000093, ; uint32_t type_token_id
		i32 5; uint32_t java_name_index
	}, ; 191
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001b0, ; uint32_t type_token_id
		i32 133; uint32_t java_name_index
	}, ; 192
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000225, ; uint32_t type_token_id
		i32 205; uint32_t java_name_index
	}, ; 193
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 239; uint32_t java_name_index
	}, ; 194
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 309; uint32_t java_name_index
	}, ; 195
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 485; uint32_t java_name_index
	}, ; 196
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 191; uint32_t java_name_index
	}, ; 197
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000227, ; uint32_t type_token_id
		i32 206; uint32_t java_name_index
	}, ; 198
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 215; uint32_t java_name_index
	}, ; 199
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001f1, ; uint32_t type_token_id
		i32 171; uint32_t java_name_index
	}, ; 200
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 470; uint32_t java_name_index
	}, ; 201
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 357; uint32_t java_name_index
	}, ; 202
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000ea, ; uint32_t type_token_id
		i32 56; uint32_t java_name_index
	}, ; 203
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 330; uint32_t java_name_index
	}, ; 204
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 522; uint32_t java_name_index
	}, ; 205
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000075, ; uint32_t type_token_id
		i32 351; uint32_t java_name_index
	}, ; 206
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 190; uint32_t java_name_index
	}, ; 207
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000112, ; uint32_t type_token_id
		i32 82; uint32_t java_name_index
	}, ; 208
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000278, ; uint32_t type_token_id
		i32 256; uint32_t java_name_index
	}, ; 209
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200028b, ; uint32_t type_token_id
		i32 269; uint32_t java_name_index
	}, ; 210
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000063, ; uint32_t type_token_id
		i32 336; uint32_t java_name_index
	}, ; 211
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000014, ; uint32_t type_token_id
		i32 382; uint32_t java_name_index
	}, ; 212
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 501; uint32_t java_name_index
	}, ; 213
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200026c, ; uint32_t type_token_id
		i32 244; uint32_t java_name_index
	}, ; 214
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000028, ; uint32_t type_token_id
		i32 374; uint32_t java_name_index
	}, ; 215
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 290; uint32_t java_name_index
	}, ; 216
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 480; uint32_t java_name_index
	}, ; 217
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200026d, ; uint32_t type_token_id
		i32 245; uint32_t java_name_index
	}, ; 218
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x02000030, ; uint32_t type_token_id
		i32 527; uint32_t java_name_index
	}, ; 219
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 218; uint32_t java_name_index
	}, ; 220
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200010f, ; uint32_t type_token_id
		i32 80; uint32_t java_name_index
	}, ; 221
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000e1, ; uint32_t type_token_id
		i32 484; uint32_t java_name_index
	}, ; 222
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000c5, ; uint32_t type_token_id
		i32 32; uint32_t java_name_index
	}, ; 223
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000247, ; uint32_t type_token_id
		i32 223; uint32_t java_name_index
	}, ; 224
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000dd, ; uint32_t type_token_id
		i32 48; uint32_t java_name_index
	}, ; 225
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000ee, ; uint32_t type_token_id
		i32 59; uint32_t java_name_index
	}, ; 226
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 462; uint32_t java_name_index
	}, ; 227
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001bc, ; uint32_t type_token_id
		i32 140; uint32_t java_name_index
	}, ; 228
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001e3, ; uint32_t type_token_id
		i32 164; uint32_t java_name_index
	}, ; 229
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 221; uint32_t java_name_index
	}, ; 230
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000c1, ; uint32_t type_token_id
		i32 465; uint32_t java_name_index
	}, ; 231
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 47; uint32_t java_name_index
	}, ; 232
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 220; uint32_t java_name_index
	}, ; 233
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 385; uint32_t java_name_index
	}, ; 234
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 84; uint32_t java_name_index
	}, ; 235
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000089, ; uint32_t type_token_id
		i32 2; uint32_t java_name_index
	}, ; 236
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001ac, ; uint32_t type_token_id
		i32 130; uint32_t java_name_index
	}, ; 237
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000074, ; uint32_t type_token_id
		i32 350; uint32_t java_name_index
	}, ; 238
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ce, ; uint32_t type_token_id
		i32 473; uint32_t java_name_index
	}, ; 239
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 270; uint32_t java_name_index
	}, ; 240
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000cc, ; uint32_t type_token_id
		i32 37; uint32_t java_name_index
	}, ; 241
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 403; uint32_t java_name_index
	}, ; 242
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 387; uint32_t java_name_index
	}, ; 243
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 464; uint32_t java_name_index
	}, ; 244
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x02000033, ; uint32_t type_token_id
		i32 529; uint32_t java_name_index
	}, ; 245
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000089, ; uint32_t type_token_id
		i32 428; uint32_t java_name_index
	}, ; 246
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000e9, ; uint32_t type_token_id
		i32 55; uint32_t java_name_index
	}, ; 247
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200022f, ; uint32_t type_token_id
		i32 212; uint32_t java_name_index
	}, ; 248
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001cd, ; uint32_t type_token_id
		i32 153; uint32_t java_name_index
	}, ; 249
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 483; uint32_t java_name_index
	}, ; 250
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001ee, ; uint32_t type_token_id
		i32 168; uint32_t java_name_index
	}, ; 251
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200026b, ; uint32_t type_token_id
		i32 243; uint32_t java_name_index
	}, ; 252
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 28; uint32_t java_name_index
	}, ; 253
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001c6, ; uint32_t type_token_id
		i32 149; uint32_t java_name_index
	}, ; 254
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001cb, ; uint32_t type_token_id
		i32 152; uint32_t java_name_index
	}, ; 255
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000169, ; uint32_t type_token_id
		i32 119; uint32_t java_name_index
	}, ; 256
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000036, ; uint32_t type_token_id
		i32 296; uint32_t java_name_index
	}, ; 257
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000c6, ; uint32_t type_token_id
		i32 33; uint32_t java_name_index
	}, ; 258
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000136, ; uint32_t type_token_id
		i32 97; uint32_t java_name_index
	}, ; 259
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000b8, ; uint32_t type_token_id
		i32 27; uint32_t java_name_index
	}, ; 260
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000a5, ; uint32_t type_token_id
		i32 448; uint32_t java_name_index
	}, ; 261
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x02000010, ; uint32_t type_token_id
		i32 390; uint32_t java_name_index
	}, ; 262
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 159; uint32_t java_name_index
	}, ; 263
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 389; uint32_t java_name_index
	}, ; 264
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 63; uint32_t java_name_index
	}, ; 265
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 502; uint32_t java_name_index
	}, ; 266
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 237; uint32_t java_name_index
	}, ; 267
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000092, ; uint32_t type_token_id
		i32 435; uint32_t java_name_index
	}, ; 268
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000165, ; uint32_t type_token_id
		i32 116; uint32_t java_name_index
	}, ; 269
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 440; uint32_t java_name_index
	}, ; 270
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000068, ; uint32_t type_token_id
		i32 340; uint32_t java_name_index
	}, ; 271
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001f2, ; uint32_t type_token_id
		i32 172; uint32_t java_name_index
	}, ; 272
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 532; uint32_t java_name_index
	}, ; 273
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 261; uint32_t java_name_index
	}, ; 274
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000212, ; uint32_t type_token_id
		i32 194; uint32_t java_name_index
	}, ; 275
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 467; uint32_t java_name_index
	}, ; 276
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 478; uint32_t java_name_index
	}, ; 277
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000dc, ; uint32_t type_token_id
		i32 481; uint32_t java_name_index
	}, ; 278
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 371; uint32_t java_name_index
	}, ; 279
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 432; uint32_t java_name_index
	}, ; 280
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000006, ; uint32_t type_token_id
		i32 377; uint32_t java_name_index
	}, ; 281
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001f0, ; uint32_t type_token_id
		i32 170; uint32_t java_name_index
	}, ; 282
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 439; uint32_t java_name_index
	}, ; 283
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 189; uint32_t java_name_index
	}, ; 284
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000a6, ; uint32_t type_token_id
		i32 16; uint32_t java_name_index
	}, ; 285
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 365; uint32_t java_name_index
	}, ; 286
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 450; uint32_t java_name_index
	}, ; 287
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000205, ; uint32_t type_token_id
		i32 185; uint32_t java_name_index
	}, ; 288
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001ff, ; uint32_t type_token_id
		i32 180; uint32_t java_name_index
	}, ; 289
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 315; uint32_t java_name_index
	}, ; 290
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001f3, ; uint32_t type_token_id
		i32 173; uint32_t java_name_index
	}, ; 291
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000077, ; uint32_t type_token_id
		i32 418; uint32_t java_name_index
	}, ; 292
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000035, ; uint32_t type_token_id
		i32 295; uint32_t java_name_index
	}, ; 293
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x02000040, ; uint32_t type_token_id
		i32 399; uint32_t java_name_index
	}, ; 294
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000058, ; uint32_t type_token_id
		i32 325; uint32_t java_name_index
	}, ; 295
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 266; uint32_t java_name_index
	}, ; 296
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001ab, ; uint32_t type_token_id
		i32 129; uint32_t java_name_index
	}, ; 297
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200010c, ; uint32_t type_token_id
		i32 79; uint32_t java_name_index
	}, ; 298
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 386; uint32_t java_name_index
	}, ; 299
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000108, ; uint32_t type_token_id
		i32 75; uint32_t java_name_index
	}, ; 300
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000282, ; uint32_t type_token_id
		i32 264; uint32_t java_name_index
	}, ; 301
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 88; uint32_t java_name_index
	}, ; 302
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000296, ; uint32_t type_token_id
		i32 278; uint32_t java_name_index
	}, ; 303
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 419; uint32_t java_name_index
	}, ; 304
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000203, ; uint32_t type_token_id
		i32 183; uint32_t java_name_index
	}, ; 305
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 412; uint32_t java_name_index
	}, ; 306
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x02000012, ; uint32_t type_token_id
		i32 392; uint32_t java_name_index
	}, ; 307
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 21; uint32_t java_name_index
	}, ; 308
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 328; uint32_t java_name_index
	}, ; 309
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200006a, ; uint32_t type_token_id
		i32 409; uint32_t java_name_index
	}, ; 310
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000123, ; uint32_t type_token_id
		i32 91; uint32_t java_name_index
	}, ; 311
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000093, ; uint32_t type_token_id
		i32 436; uint32_t java_name_index
	}, ; 312
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 479; uint32_t java_name_index
	}, ; 313
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 161; uint32_t java_name_index
	}, ; 314
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 98; uint32_t java_name_index
	}, ; 315
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 398; uint32_t java_name_index
	}, ; 316
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000094, ; uint32_t type_token_id
		i32 437; uint32_t java_name_index
	}, ; 317
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 90; uint32_t java_name_index
	}, ; 318
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000228, ; uint32_t type_token_id
		i32 207; uint32_t java_name_index
	}, ; 319
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200021b, ; uint32_t type_token_id
		i32 200; uint32_t java_name_index
	}, ; 320
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000029, ; uint32_t type_token_id
		i32 375; uint32_t java_name_index
	}, ; 321
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 420; uint32_t java_name_index
	}, ; 322
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000c3, ; uint32_t type_token_id
		i32 31; uint32_t java_name_index
	}, ; 323
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000b1, ; uint32_t type_token_id
		i32 455; uint32_t java_name_index
	}, ; 324
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x02000044, ; uint32_t type_token_id
		i32 400; uint32_t java_name_index
	}, ; 325
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 157; uint32_t java_name_index
	}, ; 326
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 488; uint32_t java_name_index
	}, ; 327
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001e5, ; uint32_t type_token_id
		i32 166; uint32_t java_name_index
	}, ; 328
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000209, ; uint32_t type_token_id
		i32 188; uint32_t java_name_index
	}, ; 329
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200022b, ; uint32_t type_token_id
		i32 209; uint32_t java_name_index
	}, ; 330
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000277, ; uint32_t type_token_id
		i32 255; uint32_t java_name_index
	}, ; 331
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 8; uint32_t java_name_index
	}, ; 332
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000070, ; uint32_t type_token_id
		i32 346; uint32_t java_name_index
	}, ; 333
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 34; uint32_t java_name_index
	}, ; 334
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000c1, ; uint32_t type_token_id
		i32 30; uint32_t java_name_index
	}, ; 335
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000d1, ; uint32_t type_token_id
		i32 41; uint32_t java_name_index
	}, ; 336
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001c2, ; uint32_t type_token_id
		i32 146; uint32_t java_name_index
	}, ; 337
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000017, ; uint32_t type_token_id
		i32 289; uint32_t java_name_index
	}, ; 338
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000113, ; uint32_t type_token_id
		i32 83; uint32_t java_name_index
	}, ; 339
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000200, ; uint32_t type_token_id
		i32 181; uint32_t java_name_index
	}, ; 340
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 521; uint32_t java_name_index
	}, ; 341
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 46; uint32_t java_name_index
	}, ; 342
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000272, ; uint32_t type_token_id
		i32 250; uint32_t java_name_index
	}, ; 343
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001c3, ; uint32_t type_token_id
		i32 147; uint32_t java_name_index
	}, ; 344
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200005c, ; uint32_t type_token_id
		i32 329; uint32_t java_name_index
	}, ; 345
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 500; uint32_t java_name_index
	}, ; 346
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000ef, ; uint32_t type_token_id
		i32 60; uint32_t java_name_index
	}, ; 347
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000d0, ; uint32_t type_token_id
		i32 40; uint32_t java_name_index
	}, ; 348
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x02000039, ; uint32_t type_token_id
		i32 533; uint32_t java_name_index
	}, ; 349
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000048, ; uint32_t type_token_id
		i32 311; uint32_t java_name_index
	}, ; 350
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 229; uint32_t java_name_index
	}, ; 351
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 232; uint32_t java_name_index
	}, ; 352
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 449; uint32_t java_name_index
	}, ; 353
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 222; uint32_t java_name_index
	}, ; 354
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 313; uint32_t java_name_index
	}, ; 355
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200012f, ; uint32_t type_token_id
		i32 94; uint32_t java_name_index
	}, ; 356
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001e8, ; uint32_t type_token_id
		i32 167; uint32_t java_name_index
	}, ; 357
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000295, ; uint32_t type_token_id
		i32 277; uint32_t java_name_index
	}, ; 358
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000006, ; uint32_t type_token_id
		i32 281; uint32_t java_name_index
	}, ; 359
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 513; uint32_t java_name_index
	}, ; 360
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 454; uint32_t java_name_index
	}, ; 361
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 107; uint32_t java_name_index
	}, ; 362
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001b9, ; uint32_t type_token_id
		i32 138; uint32_t java_name_index
	}, ; 363
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000145, ; uint32_t type_token_id
		i32 104; uint32_t java_name_index
	}, ; 364
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 43; uint32_t java_name_index
	}, ; 365
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000077, ; uint32_t type_token_id
		i32 353; uint32_t java_name_index
	}, ; 366
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000271, ; uint32_t type_token_id
		i32 249; uint32_t java_name_index
	}, ; 367
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000ce, ; uint32_t type_token_id
		i32 39; uint32_t java_name_index
	}, ; 368
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 472; uint32_t java_name_index
	}, ; 369
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000072, ; uint32_t type_token_id
		i32 415; uint32_t java_name_index
	}, ; 370
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ef, ; uint32_t type_token_id
		i32 493; uint32_t java_name_index
	}, ; 371
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 121; uint32_t java_name_index
	}, ; 372
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020002a6, ; uint32_t type_token_id
		i32 279; uint32_t java_name_index
	}, ; 373
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000066, ; uint32_t type_token_id
		i32 338; uint32_t java_name_index
	}, ; 374
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200021a, ; uint32_t type_token_id
		i32 199; uint32_t java_name_index
	}, ; 375
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000156, ; uint32_t type_token_id
		i32 109; uint32_t java_name_index
	}, ; 376
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000e0, ; uint32_t type_token_id
		i32 50; uint32_t java_name_index
	}, ; 377
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000019, ; uint32_t type_token_id
		i32 367; uint32_t java_name_index
	}, ; 378
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x02000034, ; uint32_t type_token_id
		i32 396; uint32_t java_name_index
	}, ; 379
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 510; uint32_t java_name_index
	}, ; 380
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000088, ; uint32_t type_token_id
		i32 427; uint32_t java_name_index
	}, ; 381
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 314; uint32_t java_name_index
	}, ; 382
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000108, ; uint32_t type_token_id
		i32 508; uint32_t java_name_index
	}, ; 383
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 240; uint32_t java_name_index
	}, ; 384
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ac, ; uint32_t type_token_id
		i32 452; uint32_t java_name_index
	}, ; 385
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000084, ; uint32_t type_token_id
		i32 362; uint32_t java_name_index
	}, ; 386
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000d5, ; uint32_t type_token_id
		i32 44; uint32_t java_name_index
	}, ; 387
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 307; uint32_t java_name_index
	}, ; 388
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000d2, ; uint32_t type_token_id
		i32 475; uint32_t java_name_index
	}, ; 389
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 534; uint32_t java_name_index
	}, ; 390
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000078, ; uint32_t type_token_id
		i32 354; uint32_t java_name_index
	}, ; 391
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000060, ; uint32_t type_token_id
		i32 333; uint32_t java_name_index
	}, ; 392
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000057, ; uint32_t type_token_id
		i32 324; uint32_t java_name_index
	}, ; 393
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 424; uint32_t java_name_index
	}, ; 394
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000037, ; uint32_t type_token_id
		i32 297; uint32_t java_name_index
	}, ; 395
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 343; uint32_t java_name_index
	}, ; 396
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200010a, ; uint32_t type_token_id
		i32 77; uint32_t java_name_index
	}, ; 397
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000090, ; uint32_t type_token_id
		i32 433; uint32_t java_name_index
	}, ; 398
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 69; uint32_t java_name_index
	}, ; 399
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000005, ; uint32_t type_token_id
		i32 376; uint32_t java_name_index
	}, ; 400
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000b5, ; uint32_t type_token_id
		i32 458; uint32_t java_name_index
	}, ; 401
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 95; uint32_t java_name_index
	}, ; 402
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 442; uint32_t java_name_index
	}, ; 403
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 300; uint32_t java_name_index
	}, ; 404
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 426; uint32_t java_name_index
	}, ; 405
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200011e, ; uint32_t type_token_id
		i32 89; uint32_t java_name_index
	}, ; 406
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000109, ; uint32_t type_token_id
		i32 509; uint32_t java_name_index
	}, ; 407
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000067, ; uint32_t type_token_id
		i32 406; uint32_t java_name_index
	}, ; 408
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 103; uint32_t java_name_index
	}, ; 409
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 10; uint32_t java_name_index
	}, ; 410
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001fe, ; uint32_t type_token_id
		i32 179; uint32_t java_name_index
	}, ; 411
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000039, ; uint32_t type_token_id
		i32 299; uint32_t java_name_index
	}, ; 412
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 423; uint32_t java_name_index
	}, ; 413
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 495; uint32_t java_name_index
	}, ; 414
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 287; uint32_t java_name_index
	}, ; 415
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 358; uint32_t java_name_index
	}, ; 416
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 86; uint32_t java_name_index
	}, ; 417
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001c0, ; uint32_t type_token_id
		i32 144; uint32_t java_name_index
	}, ; 418
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000096, ; uint32_t type_token_id
		i32 7; uint32_t java_name_index
	}, ; 419
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000291, ; uint32_t type_token_id
		i32 274; uint32_t java_name_index
	}, ; 420
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 162; uint32_t java_name_index
	}, ; 421
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 356; uint32_t java_name_index
	}, ; 422
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 344; uint32_t java_name_index
	}, ; 423
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000013, ; uint32_t type_token_id
		i32 381; uint32_t java_name_index
	}, ; 424
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001b4, ; uint32_t type_token_id
		i32 135; uint32_t java_name_index
	}, ; 425
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000009, ; uint32_t type_token_id
		i32 282; uint32_t java_name_index
	}, ; 426
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f0, ; uint32_t type_token_id
		i32 494; uint32_t java_name_index
	}, ; 427
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000011, ; uint32_t type_token_id
		i32 379; uint32_t java_name_index
	}, ; 428
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000207, ; uint32_t type_token_id
		i32 187; uint32_t java_name_index
	}, ; 429
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 505; uint32_t java_name_index
	}, ; 430
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000007, ; uint32_t type_token_id
		i32 378; uint32_t java_name_index
	}, ; 431
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000c2, ; uint32_t type_token_id
		i32 466; uint32_t java_name_index
	}, ; 432
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000b1, ; uint32_t type_token_id
		i32 22; uint32_t java_name_index
	}, ; 433
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000268, ; uint32_t type_token_id
		i32 241; uint32_t java_name_index
	}, ; 434
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f6, ; uint32_t type_token_id
		i32 497; uint32_t java_name_index
	}, ; 435
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000194, ; uint32_t type_token_id
		i32 126; uint32_t java_name_index
	}, ; 436
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 489; uint32_t java_name_index
	}, ; 437
	%struct.TypeMapJava {
		i32 5, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 384; uint32_t java_name_index
	}, ; 438
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000106, ; uint32_t type_token_id
		i32 74; uint32_t java_name_index
	}, ; 439
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000b6, ; uint32_t type_token_id
		i32 26; uint32_t java_name_index
	}, ; 440
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f4, ; uint32_t type_token_id
		i32 496; uint32_t java_name_index
	}, ; 441
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000083, ; uint32_t type_token_id
		i32 361; uint32_t java_name_index
	}, ; 442
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 236; uint32_t java_name_index
	}, ; 443
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000012, ; uint32_t type_token_id
		i32 284; uint32_t java_name_index
	}, ; 444
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000056, ; uint32_t type_token_id
		i32 323; uint32_t java_name_index
	}, ; 445
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000f8, ; uint32_t type_token_id
		i32 66; uint32_t java_name_index
	}, ; 446
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 355; uint32_t java_name_index
	}, ; 447
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200006b, ; uint32_t type_token_id
		i32 410; uint32_t java_name_index
	}, ; 448
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000d3, ; uint32_t type_token_id
		i32 476; uint32_t java_name_index
	}, ; 449
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200027a, ; uint32_t type_token_id
		i32 258; uint32_t java_name_index
	}, ; 450
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001fc, ; uint32_t type_token_id
		i32 177; uint32_t java_name_index
	}, ; 451
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000168, ; uint32_t type_token_id
		i32 118; uint32_t java_name_index
	}, ; 452
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000193, ; uint32_t type_token_id
		i32 125; uint32_t java_name_index
	}, ; 453
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000134, ; uint32_t type_token_id
		i32 96; uint32_t java_name_index
	}, ; 454
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000be, ; uint32_t type_token_id
		i32 463; uint32_t java_name_index
	}, ; 455
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000b2, ; uint32_t type_token_id
		i32 456; uint32_t java_name_index
	}, ; 456
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000270, ; uint32_t type_token_id
		i32 248; uint32_t java_name_index
	}, ; 457
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000109, ; uint32_t type_token_id
		i32 76; uint32_t java_name_index
	}, ; 458
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ec, ; uint32_t type_token_id
		i32 490; uint32_t java_name_index
	}, ; 459
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 526; uint32_t java_name_index
	}, ; 460
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000f0, ; uint32_t type_token_id
		i32 61; uint32_t java_name_index
	}, ; 461
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000094, ; uint32_t type_token_id
		i32 6; uint32_t java_name_index
	}, ; 462
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001fd, ; uint32_t type_token_id
		i32 178; uint32_t java_name_index
	}, ; 463
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000034, ; uint32_t type_token_id
		i32 294; uint32_t java_name_index
	}, ; 464
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 70; uint32_t java_name_index
	}, ; 465
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x0200001b, ; uint32_t type_token_id
		i32 369; uint32_t java_name_index
	}, ; 466
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 370; uint32_t java_name_index
	}, ; 467
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000076, ; uint32_t type_token_id
		i32 352; uint32_t java_name_index
	}, ; 468
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000106, ; uint32_t type_token_id
		i32 506; uint32_t java_name_index
	}, ; 469
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001b5, ; uint32_t type_token_id
		i32 136; uint32_t java_name_index
	}, ; 470
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200012e, ; uint32_t type_token_id
		i32 93; uint32_t java_name_index
	}, ; 471
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 388; uint32_t java_name_index
	}, ; 472
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000ab, ; uint32_t type_token_id
		i32 19; uint32_t java_name_index
	}, ; 473
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 196; uint32_t java_name_index
	}, ; 474
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000031, ; uint32_t type_token_id
		i32 291; uint32_t java_name_index
	}, ; 475
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000003, ; uint32_t type_token_id
		i32 280; uint32_t java_name_index
	}, ; 476
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 471; uint32_t java_name_index
	}, ; 477
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 372; uint32_t java_name_index
	}, ; 478
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001b2, ; uint32_t type_token_id
		i32 134; uint32_t java_name_index
	}, ; 479
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 429; uint32_t java_name_index
	}, ; 480
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200003b, ; uint32_t type_token_id
		i32 301; uint32_t java_name_index
	}, ; 481
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ed, ; uint32_t type_token_id
		i32 491; uint32_t java_name_index
	}, ; 482
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 13; uint32_t java_name_index
	}, ; 483
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 421; uint32_t java_name_index
	}, ; 484
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000010, ; uint32_t type_token_id
		i32 283; uint32_t java_name_index
	}, ; 485
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000095, ; uint32_t type_token_id
		i32 438; uint32_t java_name_index
	}, ; 486
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200026e, ; uint32_t type_token_id
		i32 246; uint32_t java_name_index
	}, ; 487
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000112, ; uint32_t type_token_id
		i32 515; uint32_t java_name_index
	}, ; 488
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000cb, ; uint32_t type_token_id
		i32 36; uint32_t java_name_index
	}, ; 489
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001c1, ; uint32_t type_token_id
		i32 145; uint32_t java_name_index
	}, ; 490
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000229, ; uint32_t type_token_id
		i32 208; uint32_t java_name_index
	}, ; 491
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000211, ; uint32_t type_token_id
		i32 193; uint32_t java_name_index
	}, ; 492
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 99; uint32_t java_name_index
	}, ; 493
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001bf, ; uint32_t type_token_id
		i32 143; uint32_t java_name_index
	}, ; 494
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000047, ; uint32_t type_token_id
		i32 310; uint32_t java_name_index
	}, ; 495
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000181, ; uint32_t type_token_id
		i32 120; uint32_t java_name_index
	}, ; 496
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000a8, ; uint32_t type_token_id
		i32 17; uint32_t java_name_index
	}, ; 497
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001d3, ; uint32_t type_token_id
		i32 156; uint32_t java_name_index
	}, ; 498
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001b6, ; uint32_t type_token_id
		i32 137; uint32_t java_name_index
	}, ; 499
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 394; uint32_t java_name_index
	}, ; 500
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 482; uint32_t java_name_index
	}, ; 501
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000284, ; uint32_t type_token_id
		i32 265; uint32_t java_name_index
	}, ; 502
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 525; uint32_t java_name_index
	}, ; 503
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001f4, ; uint32_t type_token_id
		i32 174; uint32_t java_name_index
	}, ; 504
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000a3, ; uint32_t type_token_id
		i32 446; uint32_t java_name_index
	}, ; 505
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001ca, ; uint32_t type_token_id
		i32 151; uint32_t java_name_index
	}, ; 506
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200028f, ; uint32_t type_token_id
		i32 272; uint32_t java_name_index
	}, ; 507
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 71; uint32_t java_name_index
	}, ; 508
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000d6, ; uint32_t type_token_id
		i32 45; uint32_t java_name_index
	}, ; 509
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000158, ; uint32_t type_token_id
		i32 110; uint32_t java_name_index
	}, ; 510
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200021d, ; uint32_t type_token_id
		i32 201; uint32_t java_name_index
	}, ; 511
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000066, ; uint32_t type_token_id
		i32 405; uint32_t java_name_index
	}, ; 512
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000116, ; uint32_t type_token_id
		i32 85; uint32_t java_name_index
	}, ; 513
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000e6, ; uint32_t type_token_id
		i32 53; uint32_t java_name_index
	}, ; 514
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 106; uint32_t java_name_index
	}, ; 515
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000054, ; uint32_t type_token_id
		i32 321; uint32_t java_name_index
	}, ; 516
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000f5, ; uint32_t type_token_id
		i32 64; uint32_t java_name_index
	}, ; 517
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000bc, ; uint32_t type_token_id
		i32 29; uint32_t java_name_index
	}, ; 518
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000210, ; uint32_t type_token_id
		i32 192; uint32_t java_name_index
	}, ; 519
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200015b, ; uint32_t type_token_id
		i32 111; uint32_t java_name_index
	}, ; 520
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020000aa, ; uint32_t type_token_id
		i32 18; uint32_t java_name_index
	}, ; 521
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200022c, ; uint32_t type_token_id
		i32 210; uint32_t java_name_index
	}, ; 522
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000004, ; uint32_t type_token_id
		i32 516; uint32_t java_name_index
	}, ; 523
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 499; uint32_t java_name_index
	}, ; 524
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000195, ; uint32_t type_token_id
		i32 127; uint32_t java_name_index
	}, ; 525
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x0200003f, ; uint32_t type_token_id
		i32 305; uint32_t java_name_index
	}, ; 526
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 102; uint32_t java_name_index
	}, ; 527
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 411; uint32_t java_name_index
	}, ; 528
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 100; uint32_t java_name_index
	}, ; 529
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 235; uint32_t java_name_index
	}, ; 530
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000221, ; uint32_t type_token_id
		i32 203; uint32_t java_name_index
	}, ; 531
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x020001bd, ; uint32_t type_token_id
		i32 141; uint32_t java_name_index
	}, ; 532
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000103, ; uint32_t type_token_id
		i32 72; uint32_t java_name_index
	}, ; 533
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000082, ; uint32_t type_token_id
		i32 360; uint32_t java_name_index
	} ; 534
], align 4

; Java type names
@java_type_names = dso_local local_unnamed_addr constant [535 x ptr] [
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
	ptr @.tmr.20, ; 20 ('android/window/OnBackInvokedCallback')
	ptr @.tmr.21, ; 21 ('android/window/OnBackInvokedDispatcher')
	ptr @.tmr.22, ; 22 ('android/provider/Settings')
	ptr @.tmr.23, ; 23 ('android/provider/Settings$NameValueTable')
	ptr @.tmr.24, ; 24 ('android/provider/Settings$System')
	ptr @.tmr.25, ; 25 ('android/database/DataSetObserver')
	ptr @.tmr.26, ; 26 ('android/widget/AbsListView')
	ptr @.tmr.27, ; 27 ('android/widget/AdapterView')
	ptr @.tmr.28, ; 28 ('android/widget/AdapterView$OnItemClickListener')
	ptr @.tmr.29, ; 29 ('mono/android/widget/AdapterView_OnItemClickListenerImplementor')
	ptr @.tmr.30, ; 30 ('android/widget/TextView')
	ptr @.tmr.31, ; 31 ('android/widget/BaseAdapter')
	ptr @.tmr.32, ; 32 ('android/widget/FrameLayout')
	ptr @.tmr.33, ; 33 ('android/widget/FrameLayout$LayoutParams')
	ptr @.tmr.34, ; 34 ('android/widget/Adapter')
	ptr @.tmr.35, ; 35 ('android/widget/ListAdapter')
	ptr @.tmr.36, ; 36 ('android/widget/ImageView')
	ptr @.tmr.37, ; 37 ('android/widget/LinearLayout')
	ptr @.tmr.38, ; 38 ('android/widget/LinearLayout$LayoutParams')
	ptr @.tmr.39, ; 39 ('android/widget/ListView')
	ptr @.tmr.40, ; 40 ('android/widget/ScrollView')
	ptr @.tmr.41, ; 41 ('android/util/Log')
	ptr @.tmr.42, ; 42 ('android/util/DisplayMetrics')
	ptr @.tmr.43, ; 43 ('android/util/AttributeSet')
	ptr @.tmr.44, ; 44 ('android/util/Pair')
	ptr @.tmr.45, ; 45 ('android/util/SparseArray')
	ptr @.tmr.46, ; 46 ('android/text/Spannable')
	ptr @.tmr.47, ; 47 ('android/text/Spanned')
	ptr @.tmr.48, ; 48 ('android/text/Layout')
	ptr @.tmr.49, ; 49 ('android/text/Layout$Alignment')
	ptr @.tmr.50, ; 50 ('android/text/SpannableString')
	ptr @.tmr.51, ; 51 ('android/text/SpannableStringInternal')
	ptr @.tmr.52, ; 52 ('android/text/TextUtils')
	ptr @.tmr.53, ; 53 ('android/text/TextUtils$TruncateAt')
	ptr @.tmr.54, ; 54 ('android/text/style/CharacterStyle')
	ptr @.tmr.55, ; 55 ('android/text/style/ForegroundColorSpan')
	ptr @.tmr.56, ; 56 ('android/os/Handler')
	ptr @.tmr.57, ; 57 ('android/os/Handler$Callback')
	ptr @.tmr.58, ; 58 ('android/os/Message')
	ptr @.tmr.59, ; 59 ('android/os/BaseBundle')
	ptr @.tmr.60, ; 60 ('android/os/Build')
	ptr @.tmr.61, ; 61 ('android/os/Build$VERSION')
	ptr @.tmr.62, ; 62 ('android/os/Bundle')
	ptr @.tmr.63, ; 63 ('android/os/Parcelable$Creator')
	ptr @.tmr.64, ; 64 ('android/os/Looper')
	ptr @.tmr.65, ; 65 ('android/os/Parcel')
	ptr @.tmr.66, ; 66 ('android/media/MediaPlayer')
	ptr @.tmr.67, ; 67 ('android/media/MediaPlayer$OnBufferingUpdateListener')
	ptr @.tmr.68, ; 68 ('android/media/MediaPlayer$OnCompletionListener')
	ptr @.tmr.69, ; 69 ('android/media/MediaPlayer$OnErrorListener')
	ptr @.tmr.70, ; 70 ('android/media/MediaPlayer$OnInfoListener')
	ptr @.tmr.71, ; 71 ('android/media/MediaPlayer$OnPreparedListener')
	ptr @.tmr.72, ; 72 ('android/media/AudioAttributes')
	ptr @.tmr.73, ; 73 ('android/media/AudioAttributes$Builder')
	ptr @.tmr.74, ; 74 ('android/media/AudioDeviceInfo')
	ptr @.tmr.75, ; 75 ('android/media/MediaCodec')
	ptr @.tmr.76, ; 76 ('android/media/MediaCodec$CryptoInfo')
	ptr @.tmr.77, ; 77 ('android/media/MediaCodecInfo')
	ptr @.tmr.78, ; 78 ('android/media/MediaCodecInfo$CodecCapabilities')
	ptr @.tmr.79, ; 79 ('android/media/MediaCodecList')
	ptr @.tmr.80, ; 80 ('android/media/MediaFormat')
	ptr @.tmr.81, ; 81 ('android/media/metrics/LogSessionId')
	ptr @.tmr.82, ; 82 ('android/view/View')
	ptr @.tmr.83, ; 83 ('android/view/View$MeasureSpec')
	ptr @.tmr.84, ; 84 ('android/view/View$OnClickListener')
	ptr @.tmr.85, ; 85 ('mono/android/view/View_OnClickListenerImplementor')
	ptr @.tmr.86, ; 86 ('android/view/View$OnFocusChangeListener')
	ptr @.tmr.87, ; 87 ('mono/android/view/View_OnFocusChangeListenerImplementor')
	ptr @.tmr.88, ; 88 ('android/view/View$OnLayoutChangeListener')
	ptr @.tmr.89, ; 89 ('mono/android/view/View_OnLayoutChangeListenerImplementor')
	ptr @.tmr.90, ; 90 ('android/view/View$OnLongClickListener')
	ptr @.tmr.91, ; 91 ('mono/android/view/View_OnLongClickListenerImplementor')
	ptr @.tmr.92, ; 92 ('android/view/KeyEvent')
	ptr @.tmr.93, ; 93 ('android/view/Window')
	ptr @.tmr.94, ; 94 ('android/view/ActionMode')
	ptr @.tmr.95, ; 95 ('android/view/ActionMode$Callback')
	ptr @.tmr.96, ; 96 ('android/view/ActionProvider')
	ptr @.tmr.97, ; 97 ('android/view/ContextThemeWrapper')
	ptr @.tmr.98, ; 98 ('android/view/ContextMenu$ContextMenuInfo')
	ptr @.tmr.99, ; 99 ('android/view/ContextMenu')
	ptr @.tmr.100, ; 100 ('android/view/Menu')
	ptr @.tmr.101, ; 101 ('android/view/MenuItem$OnActionExpandListener')
	ptr @.tmr.102, ; 102 ('android/view/MenuItem$OnMenuItemClickListener')
	ptr @.tmr.103, ; 103 ('android/view/MenuItem')
	ptr @.tmr.104, ; 104 ('android/view/InputEvent')
	ptr @.tmr.105, ; 105 ('android/view/SubMenu')
	ptr @.tmr.106, ; 106 ('android/view/SurfaceHolder$Callback')
	ptr @.tmr.107, ; 107 ('android/view/SurfaceHolder')
	ptr @.tmr.108, ; 108 ('android/view/ViewParent')
	ptr @.tmr.109, ; 109 ('android/view/Surface')
	ptr @.tmr.110, ; 110 ('android/view/SurfaceView')
	ptr @.tmr.111, ; 111 ('android/view/TextureView')
	ptr @.tmr.112, ; 112 ('android/view/TextureView$SurfaceTextureListener')
	ptr @.tmr.113, ; 113 ('android/view/ViewGroup')
	ptr @.tmr.114, ; 114 ('android/view/ViewGroup$LayoutParams')
	ptr @.tmr.115, ; 115 ('android/view/ViewGroup$MarginLayoutParams')
	ptr @.tmr.116, ; 116 ('android/view/animation/Animation')
	ptr @.tmr.117, ; 117 ('android/view/animation/TranslateAnimation')
	ptr @.tmr.118, ; 118 ('android/view/accessibility/AccessibilityEvent')
	ptr @.tmr.119, ; 119 ('android/view/accessibility/AccessibilityRecord')
	ptr @.tmr.120, ; 120 ('mono/android/runtime/InputStreamAdapter')
	ptr @.tmr.121, ; 121 ('mono/android/runtime/JavaArray')
	ptr @.tmr.122, ; 122 ('java/util/Collection')
	ptr @.tmr.123, ; 123 ('java/util/HashMap')
	ptr @.tmr.124, ; 124 ('java/util/ArrayList')
	ptr @.tmr.125, ; 125 ('mono/android/runtime/JavaObject')
	ptr @.tmr.126, ; 126 ('android/runtime/JavaProxyThrowable')
	ptr @.tmr.127, ; 127 ('java/util/HashSet')
	ptr @.tmr.128, ; 128 ('mono/android/runtime/OutputStreamAdapter')
	ptr @.tmr.129, ; 129 ('android/net/ConnectivityManager')
	ptr @.tmr.130, ; 130 ('android/net/ConnectivityManager$NetworkCallback')
	ptr @.tmr.131, ; 131 ('android/net/Network')
	ptr @.tmr.132, ; 132 ('android/net/NetworkRequest')
	ptr @.tmr.133, ; 133 ('android/net/NetworkRequest$Builder')
	ptr @.tmr.134, ; 134 ('android/net/Uri')
	ptr @.tmr.135, ; 135 ('android/net/http/X509TrustManagerExtensions')
	ptr @.tmr.136, ; 136 ('android/graphics/Bitmap')
	ptr @.tmr.137, ; 137 ('android/graphics/Canvas')
	ptr @.tmr.138, ; 138 ('android/graphics/BlendMode')
	ptr @.tmr.139, ; 139 ('android/graphics/Color')
	ptr @.tmr.140, ; 140 ('android/graphics/Point')
	ptr @.tmr.141, ; 141 ('android/graphics/PorterDuff')
	ptr @.tmr.142, ; 142 ('android/graphics/PorterDuff$Mode')
	ptr @.tmr.143, ; 143 ('android/graphics/Rect')
	ptr @.tmr.144, ; 144 ('android/graphics/SurfaceTexture')
	ptr @.tmr.145, ; 145 ('android/graphics/Typeface')
	ptr @.tmr.146, ; 146 ('android/graphics/drawable/Drawable')
	ptr @.tmr.147, ; 147 ('android/graphics/drawable/LayerDrawable')
	ptr @.tmr.148, ; 148 ('android/graphics/drawable/ColorDrawable')
	ptr @.tmr.149, ; 149 ('android/graphics/drawable/GradientDrawable')
	ptr @.tmr.150, ; 150 ('android/graphics/drawable/GradientDrawable$Orientation')
	ptr @.tmr.151, ; 151 ('android/content/Context')
	ptr @.tmr.152, ; 152 ('android/content/Intent')
	ptr @.tmr.153, ; 153 ('android/content/BroadcastReceiver')
	ptr @.tmr.154, ; 154 ('android/content/ComponentName')
	ptr @.tmr.155, ; 155 ('android/content/ContentResolver')
	ptr @.tmr.156, ; 156 ('android/content/ContextWrapper')
	ptr @.tmr.157, ; 157 ('android/content/DialogInterface$OnCancelListener')
	ptr @.tmr.158, ; 158 ('android/content/DialogInterface$OnDismissListener')
	ptr @.tmr.159, ; 159 ('android/content/DialogInterface')
	ptr @.tmr.160, ; 160 ('android/content/SharedPreferences$Editor')
	ptr @.tmr.161, ; 161 ('android/content/SharedPreferences$OnSharedPreferenceChangeListener')
	ptr @.tmr.162, ; 162 ('android/content/SharedPreferences')
	ptr @.tmr.163, ; 163 ('android/content/res/AssetManager')
	ptr @.tmr.164, ; 164 ('android/content/res/ColorStateList')
	ptr @.tmr.165, ; 165 ('android/content/res/Resources')
	ptr @.tmr.166, ; 166 ('android/content/pm/PackageManager')
	ptr @.tmr.167, ; 167 ('android/content/pm/PackageInfo')
	ptr @.tmr.168, ; 168 ('android/app/Activity')
	ptr @.tmr.169, ; 169 ('android/app/ActivityManager')
	ptr @.tmr.170, ; 170 ('android/app/ActivityManager$MemoryInfo')
	ptr @.tmr.171, ; 171 ('android/app/AlertDialog')
	ptr @.tmr.172, ; 172 ('android/app/AlertDialog$Builder')
	ptr @.tmr.173, ; 173 ('android/app/Application')
	ptr @.tmr.174, ; 174 ('android/app/Dialog')
	ptr @.tmr.175, ; 175 ('java/net/ConnectException')
	ptr @.tmr.176, ; 176 ('java/net/HttpURLConnection')
	ptr @.tmr.177, ; 177 ('java/net/InetSocketAddress')
	ptr @.tmr.178, ; 178 ('java/net/ProtocolException')
	ptr @.tmr.179, ; 179 ('java/net/Proxy')
	ptr @.tmr.180, ; 180 ('java/net/Proxy$Type')
	ptr @.tmr.181, ; 181 ('java/net/Socket')
	ptr @.tmr.182, ; 182 ('java/net/SocketAddress')
	ptr @.tmr.183, ; 183 ('java/net/SocketException')
	ptr @.tmr.184, ; 184 ('java/net/SocketTimeoutException')
	ptr @.tmr.185, ; 185 ('java/net/UnknownServiceException')
	ptr @.tmr.186, ; 186 ('java/net/URL')
	ptr @.tmr.187, ; 187 ('java/net/URLConnection')
	ptr @.tmr.188, ; 188 ('java/security/GeneralSecurityException')
	ptr @.tmr.189, ; 189 ('java/security/Key')
	ptr @.tmr.190, ; 190 ('java/security/Principal')
	ptr @.tmr.191, ; 191 ('java/security/PrivateKey')
	ptr @.tmr.192, ; 192 ('java/security/KeyFactory')
	ptr @.tmr.193, ; 193 ('java/security/KeyStore')
	ptr @.tmr.194, ; 194 ('java/security/SecureRandom')
	ptr @.tmr.195, ; 195 ('java/security/spec/EncodedKeySpec')
	ptr @.tmr.196, ; 196 ('java/security/spec/KeySpec')
	ptr @.tmr.197, ; 197 ('java/security/spec/PKCS8EncodedKeySpec')
	ptr @.tmr.198, ; 198 ('java/security/cert/Certificate')
	ptr @.tmr.199, ; 199 ('java/security/cert/CertificateException')
	ptr @.tmr.200, ; 200 ('java/security/cert/X509Certificate')
	ptr @.tmr.201, ; 201 ('java/nio/Buffer')
	ptr @.tmr.202, ; 202 ('java/nio/ByteBuffer')
	ptr @.tmr.203, ; 203 ('java/nio/charset/Charset')
	ptr @.tmr.204, ; 204 ('java/nio/channels/FileChannel')
	ptr @.tmr.205, ; 205 ('java/nio/channels/spi/AbstractInterruptibleChannel')
	ptr @.tmr.206, ; 206 ('java/io/File')
	ptr @.tmr.207, ; 207 ('java/io/FileInputStream')
	ptr @.tmr.208, ; 208 ('java/io/InputStream')
	ptr @.tmr.209, ; 209 ('java/io/InterruptedIOException')
	ptr @.tmr.210, ; 210 ('java/io/IOException')
	ptr @.tmr.211, ; 211 ('java/io/Serializable')
	ptr @.tmr.212, ; 212 ('java/io/OutputStream')
	ptr @.tmr.213, ; 213 ('java/util/List')
	ptr @.tmr.214, ; 214 ('java/util/AbstractCollection')
	ptr @.tmr.215, ; 215 ('java/util/Comparator')
	ptr @.tmr.216, ; 216 ('java/util/Enumeration')
	ptr @.tmr.217, ; 217 ('java/util/Iterator')
	ptr @.tmr.218, ; 218 ('java/util/ListIterator')
	ptr @.tmr.219, ; 219 ('java/util/Map$Entry')
	ptr @.tmr.220, ; 220 ('java/util/Map')
	ptr @.tmr.221, ; 221 ('java/util/SequencedCollection')
	ptr @.tmr.222, ; 222 ('java/util/Spliterator')
	ptr @.tmr.223, ; 223 ('java/util/Random')
	ptr @.tmr.224, ; 224 ('java/util/UUID')
	ptr @.tmr.225, ; 225 ('java/util/stream/Collector$Characteristics')
	ptr @.tmr.226, ; 226 ('java/util/stream/Collector')
	ptr @.tmr.227, ; 227 ('java/util/function/BiConsumer')
	ptr @.tmr.228, ; 228 ('java/util/function/BiFunction')
	ptr @.tmr.229, ; 229 ('java/util/function/BinaryOperator')
	ptr @.tmr.230, ; 230 ('java/util/function/Consumer')
	ptr @.tmr.231, ; 231 ('java/util/function/Function')
	ptr @.tmr.232, ; 232 ('java/util/function/IntFunction')
	ptr @.tmr.233, ; 233 ('java/util/function/Predicate')
	ptr @.tmr.234, ; 234 ('java/util/function/Supplier')
	ptr @.tmr.235, ; 235 ('java/util/function/ToDoubleFunction')
	ptr @.tmr.236, ; 236 ('java/util/function/ToIntFunction')
	ptr @.tmr.237, ; 237 ('java/util/function/ToLongFunction')
	ptr @.tmr.238, ; 238 ('java/util/function/UnaryOperator')
	ptr @.tmr.239, ; 239 ('java/util/concurrent/Executor')
	ptr @.tmr.240, ; 240 ('java/util/concurrent/Future')
	ptr @.tmr.241, ; 241 ('java/util/concurrent/Future$State')
	ptr @.tmr.242, ; 242 ('java/util/concurrent/TimeUnit')
	ptr @.tmr.243, ; 243 ('java/lang/Boolean')
	ptr @.tmr.244, ; 244 ('java/lang/Byte')
	ptr @.tmr.245, ; 245 ('java/lang/Character')
	ptr @.tmr.246, ; 246 ('java/lang/Class')
	ptr @.tmr.247, ; 247 ('java/lang/ClassNotFoundException')
	ptr @.tmr.248, ; 248 ('java/lang/Double')
	ptr @.tmr.249, ; 249 ('java/lang/Exception')
	ptr @.tmr.250, ; 250 ('java/lang/Float')
	ptr @.tmr.251, ; 251 ('java/lang/CharSequence')
	ptr @.tmr.252, ; 252 ('java/lang/Integer')
	ptr @.tmr.253, ; 253 ('java/lang/Long')
	ptr @.tmr.254, ; 254 ('java/lang/Object')
	ptr @.tmr.255, ; 255 ('mono/java/lang/Runnable')
	ptr @.tmr.256, ; 256 ('java/lang/RuntimeException')
	ptr @.tmr.257, ; 257 ('java/lang/Short')
	ptr @.tmr.258, ; 258 ('java/lang/String')
	ptr @.tmr.259, ; 259 ('java/lang/Thread')
	ptr @.tmr.260, ; 260 ('mono/java/lang/RunnableImplementor')
	ptr @.tmr.261, ; 261 ('java/lang/Thread$UncaughtExceptionHandler')
	ptr @.tmr.262, ; 262 ('java/lang/Throwable')
	ptr @.tmr.263, ; 263 ('java/lang/ClassCastException')
	ptr @.tmr.264, ; 264 ('java/lang/Enum')
	ptr @.tmr.265, ; 265 ('java/lang/Error')
	ptr @.tmr.266, ; 266 ('java/lang/Iterable')
	ptr @.tmr.267, ; 267 ('java/lang/IllegalArgumentException')
	ptr @.tmr.268, ; 268 ('java/lang/IllegalStateException')
	ptr @.tmr.269, ; 269 ('java/lang/IndexOutOfBoundsException')
	ptr @.tmr.270, ; 270 ('java/lang/Runnable')
	ptr @.tmr.271, ; 271 ('java/lang/LinkageError')
	ptr @.tmr.272, ; 272 ('java/lang/NoClassDefFoundError')
	ptr @.tmr.273, ; 273 ('java/lang/NullPointerException')
	ptr @.tmr.274, ; 274 ('java/lang/Number')
	ptr @.tmr.275, ; 275 ('java/lang/ReflectiveOperationException')
	ptr @.tmr.276, ; 276 ('java/lang/SecurityException')
	ptr @.tmr.277, ; 277 ('java/lang/StackTraceElement')
	ptr @.tmr.278, ; 278 ('java/lang/UnsupportedOperationException')
	ptr @.tmr.279, ; 279 ('mono/android/TypeManager')
	ptr @.tmr.280, ; 280 ('com/taolive/tv/BootReceiver')
	ptr @.tmr.281, ; 281 ('crc64498e9bc45e39a552/UncaughtCrashPeer')
	ptr @.tmr.282, ; 282 ('crc64498e9bc45e39a552/MainActivity')
	ptr @.tmr.283, ; 283 ('crc64498e9bc45e39a552/MainActivity_TextureHook')
	ptr @.tmr.284, ; 284 ('crc64498e9bc45e39a552/MainActivity_DialogActionPeer')
	ptr @.tmr.285, ; 285 ('crc64498e9bc45e39a552/MainActivity_DismissActionPeer')
	ptr @.tmr.286, ; 286 ('crc64498e9bc45e39a552/MainActivity_ChannelListAdapter')
	ptr @.tmr.287, ; 287 ('crc64498e9bc45e39a552/MainActivity_ChannelListAdapter_RowHolder')
	ptr @.tmr.288, ; 288 ('crc64498e9bc45e39a552/MainActivity_FlowLayout')
	ptr @.tmr.289, ; 289 ('crc64498e9bc45e39a552/MainActivity_MaxHeightScrollView')
	ptr @.tmr.290, ; 290 ('crc64498e9bc45e39a552/WifiAssist_WatchCallback')
	ptr @.tmr.291, ; 291 ('androidx/media3/common/AdOverlayInfo')
	ptr @.tmr.292, ; 292 ('androidx/media3/common/AdPlaybackState')
	ptr @.tmr.293, ; 293 ('androidx/media3/common/AdPlaybackState$AdGroup')
	ptr @.tmr.294, ; 294 ('androidx/media3/common/AdPlaybackState$SkipInfo')
	ptr @.tmr.295, ; 295 ('androidx/media3/common/AudioAttributes')
	ptr @.tmr.296, ; 296 ('androidx/media3/common/AudioAttributes$AudioAttributesV21')
	ptr @.tmr.297, ; 297 ('androidx/media3/common/AudioAttributes$Builder')
	ptr @.tmr.298, ; 298 ('androidx/media3/common/AuxEffectInfo')
	ptr @.tmr.299, ; 299 ('androidx/media3/common/ColorInfo')
	ptr @.tmr.300, ; 300 ('androidx/media3/common/ColorInfo$Builder')
	ptr @.tmr.301, ; 301 ('androidx/media3/common/DeviceInfo')
	ptr @.tmr.302, ; 302 ('androidx/media3/common/DrmInitData')
	ptr @.tmr.303, ; 303 ('androidx/media3/common/DrmInitData$SchemeData')
	ptr @.tmr.304, ; 304 ('androidx/media3/common/FlagSet')
	ptr @.tmr.305, ; 305 ('androidx/media3/common/Format')
	ptr @.tmr.306, ; 306 ('androidx/media3/common/Format$Builder')
	ptr @.tmr.307, ; 307 ('androidx/media3/common/AdViewProvider')
	ptr @.tmr.308, ; 308 ('androidx/media3/common/DataReader')
	ptr @.tmr.309, ; 309 ('androidx/media3/common/Effect')
	ptr @.tmr.310, ; 310 ('androidx/media3/common/Player$Commands')
	ptr @.tmr.311, ; 311 ('androidx/media3/common/Player$Commands$Builder')
	ptr @.tmr.312, ; 312 ('androidx/media3/common/Player$Events')
	ptr @.tmr.313, ; 313 ('androidx/media3/common/Player$Listener')
	ptr @.tmr.314, ; 314 ('androidx/media3/common/Player$PositionInfo')
	ptr @.tmr.315, ; 315 ('androidx/media3/common/Player')
	ptr @.tmr.316, ; 316 ('androidx/media3/common/Label')
	ptr @.tmr.317, ; 317 ('androidx/media3/common/MediaItem')
	ptr @.tmr.318, ; 318 ('androidx/media3/common/MediaItem$AdsConfiguration')
	ptr @.tmr.319, ; 319 ('androidx/media3/common/MediaItem$AdsConfiguration$Builder')
	ptr @.tmr.320, ; 320 ('androidx/media3/common/MediaItem$Builder')
	ptr @.tmr.321, ; 321 ('androidx/media3/common/MediaItem$ClippingConfiguration')
	ptr @.tmr.322, ; 322 ('androidx/media3/common/MediaItem$ClippingConfiguration$Builder')
	ptr @.tmr.323, ; 323 ('androidx/media3/common/MediaItem$ClippingProperties')
	ptr @.tmr.324, ; 324 ('androidx/media3/common/MediaItem$DrmConfiguration')
	ptr @.tmr.325, ; 325 ('androidx/media3/common/MediaItem$DrmConfiguration$Builder')
	ptr @.tmr.326, ; 326 ('androidx/media3/common/MediaItem$LiveConfiguration')
	ptr @.tmr.327, ; 327 ('androidx/media3/common/MediaItem$LiveConfiguration$Builder')
	ptr @.tmr.328, ; 328 ('androidx/media3/common/MediaItem$LocalConfiguration')
	ptr @.tmr.329, ; 329 ('androidx/media3/common/MediaItem$RequestMetadata')
	ptr @.tmr.330, ; 330 ('androidx/media3/common/MediaItem$RequestMetadata$Builder')
	ptr @.tmr.331, ; 331 ('androidx/media3/common/MediaItem$Subtitle')
	ptr @.tmr.332, ; 332 ('androidx/media3/common/MediaItem$SubtitleConfiguration')
	ptr @.tmr.333, ; 333 ('androidx/media3/common/MediaItem$SubtitleConfiguration$Builder')
	ptr @.tmr.334, ; 334 ('androidx/media3/common/MediaMetadata')
	ptr @.tmr.335, ; 335 ('androidx/media3/common/MediaMetadata$Builder')
	ptr @.tmr.336, ; 336 ('androidx/media3/common/Metadata')
	ptr @.tmr.337, ; 337 ('androidx/media3/common/Metadata$Entry')
	ptr @.tmr.338, ; 338 ('androidx/media3/common/PlaybackException')
	ptr @.tmr.339, ; 339 ('androidx/media3/common/PlaybackParameters')
	ptr @.tmr.340, ; 340 ('androidx/media3/common/PriorityTaskManager')
	ptr @.tmr.341, ; 341 ('androidx/media3/common/Rating')
	ptr @.tmr.342, ; 342 ('androidx/media3/common/StreamKey')
	ptr @.tmr.343, ; 343 ('androidx/media3/common/Timeline')
	ptr @.tmr.344, ; 344 ('androidx/media3/common/Timeline$Period')
	ptr @.tmr.345, ; 345 ('androidx/media3/common/Timeline$Window')
	ptr @.tmr.346, ; 346 ('androidx/media3/common/TrackGroup')
	ptr @.tmr.347, ; 347 ('androidx/media3/common/Tracks')
	ptr @.tmr.348, ; 348 ('androidx/media3/common/Tracks$Group')
	ptr @.tmr.349, ; 349 ('androidx/media3/common/TrackSelectionOverride')
	ptr @.tmr.350, ; 350 ('androidx/media3/common/TrackSelectionParameters')
	ptr @.tmr.351, ; 351 ('androidx/media3/common/TrackSelectionParameters$AudioOffloadPreferences')
	ptr @.tmr.352, ; 352 ('androidx/media3/common/TrackSelectionParameters$AudioOffloadPreferences$Builder')
	ptr @.tmr.353, ; 353 ('androidx/media3/common/TrackSelectionParameters$Builder')
	ptr @.tmr.354, ; 354 ('androidx/media3/common/VideoSize')
	ptr @.tmr.355, ; 355 ('androidx/media3/common/util/Clock')
	ptr @.tmr.356, ; 356 ('androidx/media3/common/util/Consumer')
	ptr @.tmr.357, ; 357 ('androidx/media3/common/util/HandlerWrapper$Message')
	ptr @.tmr.358, ; 358 ('androidx/media3/common/util/HandlerWrapper')
	ptr @.tmr.359, ; 359 ('androidx/media3/common/util/ParsableBitArray')
	ptr @.tmr.360, ; 360 ('androidx/media3/common/util/ParsableByteArray')
	ptr @.tmr.361, ; 361 ('androidx/media3/common/util/Size')
	ptr @.tmr.362, ; 362 ('androidx/media3/common/text/Cue')
	ptr @.tmr.363, ; 363 ('androidx/media3/common/text/Cue$Builder')
	ptr @.tmr.364, ; 364 ('androidx/media3/common/text/CueGroup')
	ptr @.tmr.365, ; 365 ('androidx/media3/datasource/BaseDataSource')
	ptr @.tmr.366, ; 366 ('androidx/media3/datasource/DataSpec')
	ptr @.tmr.367, ; 367 ('androidx/media3/datasource/DataSpec$Builder')
	ptr @.tmr.368, ; 368 ('androidx/media3/datasource/DefaultHttpDataSource')
	ptr @.tmr.369, ; 369 ('androidx/media3/datasource/DefaultHttpDataSource$Factory')
	ptr @.tmr.370, ; 370 ('androidx/media3/datasource/DataSource$Factory')
	ptr @.tmr.371, ; 371 ('androidx/media3/datasource/DataSource')
	ptr @.tmr.372, ; 372 ('androidx/media3/datasource/HttpDataSource$Factory')
	ptr @.tmr.373, ; 373 ('androidx/media3/datasource/TransferListener')
	ptr @.tmr.374, ; 374 ('mono/androidx/media3/datasource/TransferListenerImplementor')
	ptr @.tmr.375, ; 375 ('androidx/media3/datasource/StatsDataSource')
	ptr @.tmr.376, ; 376 ('crc64928605a5ef146bd8/ExoPlayerKernel_Forwarder')
	ptr @.tmr.377, ; 377 ('crc64928605a5ef146bd8/ExoPlayerKernel_FrameTickForwarder')
	ptr @.tmr.378, ; 378 ('crc64928605a5ef146bd8/ExoPlayerKernel_SegmentLoadForwarder')
	ptr @.tmr.379, ; 379 ('crc64928605a5ef146bd8/MediaPlayerKernel_PreparedListener')
	ptr @.tmr.380, ; 380 ('crc64928605a5ef146bd8/MediaPlayerKernel_InfoListener')
	ptr @.tmr.381, ; 381 ('crc64928605a5ef146bd8/MediaPlayerKernel_ErrorListener')
	ptr @.tmr.382, ; 382 ('crc64928605a5ef146bd8/MediaPlayerKernel_BufferingListener')
	ptr @.tmr.383, ; 383 ('crc64928605a5ef146bd8/MediaPlayerKernel_CompletionListener')
	ptr @.tmr.384, ; 384 ('com/google/common/util/concurrent/ListenableFuture')
	ptr @.tmr.385, ; 385 ('com/google/common/collect/ImmutableCollection')
	ptr @.tmr.386, ; 386 ('com/google/common/collect/ImmutableCollection$Builder')
	ptr @.tmr.387, ; 387 ('com/google/common/collect/ImmutableSet')
	ptr @.tmr.388, ; 388 ('com/google/common/collect/ImmutableSet$Builder')
	ptr @.tmr.389, ; 389 ('com/google/common/collect/ImmutableList')
	ptr @.tmr.390, ; 390 ('com/google/common/collect/ImmutableList$Builder')
	ptr @.tmr.391, ; 391 ('com/google/common/collect/ImmutableMap')
	ptr @.tmr.392, ; 392 ('com/google/common/collect/ImmutableMap$Builder')
	ptr @.tmr.393, ; 393 ('[Ljava/lang/Object;')
	ptr @.tmr.394, ; 394 ('[Z')
	ptr @.tmr.395, ; 395 ('[B')
	ptr @.tmr.396, ; 396 ('[C')
	ptr @.tmr.397, ; 397 ('[S')
	ptr @.tmr.398, ; 398 ('[I')
	ptr @.tmr.399, ; 399 ('[J')
	ptr @.tmr.400, ; 400 ('[F')
	ptr @.tmr.401, ; 401 ('[D')
	ptr @.tmr.402, ; 402 ('net/dot/jni/internal/JavaProxyObject')
	ptr @.tmr.403, ; 403 ('net/dot/jni/internal/JavaProxyThrowable')
	ptr @.tmr.404, ; 404 ('net/dot/jni/ManagedPeer')
	ptr @.tmr.405, ; 405 ('androidx/media3/exoplayer/ExoPlayer')
	ptr @.tmr.406, ; 406 ('androidx/media3/exoplayer/CodecParameters')
	ptr @.tmr.407, ; 407 ('androidx/media3/exoplayer/CodecParameters$Builder')
	ptr @.tmr.408, ; 408 ('androidx/media3/exoplayer/DecoderCounters')
	ptr @.tmr.409, ; 409 ('androidx/media3/exoplayer/DecoderReuseEvaluation')
	ptr @.tmr.410, ; 410 ('androidx/media3/exoplayer/DefaultLoadControl')
	ptr @.tmr.411, ; 411 ('androidx/media3/exoplayer/DefaultLoadControl$Builder')
	ptr @.tmr.412, ; 412 ('androidx/media3/exoplayer/FormatHolder')
	ptr @.tmr.413, ; 413 ('androidx/media3/exoplayer/CodecParametersChangeListener')
	ptr @.tmr.414, ; 414 ('androidx/media3/exoplayer/ExoPlayer$AudioOffloadListener')
	ptr @.tmr.415, ; 415 ('androidx/media3/exoplayer/ExoPlayer$Builder')
	ptr @.tmr.416, ; 416 ('androidx/media3/exoplayer/ExoPlayer$PreloadConfiguration')
	ptr @.tmr.417, ; 417 ('androidx/media3/exoplayer/LivePlaybackSpeedControl')
	ptr @.tmr.418, ; 418 ('androidx/media3/exoplayer/LoadControl$Parameters')
	ptr @.tmr.419, ; 419 ('androidx/media3/exoplayer/LoadControl')
	ptr @.tmr.420, ; 420 ('androidx/media3/exoplayer/MediaClock')
	ptr @.tmr.421, ; 421 ('androidx/media3/exoplayer/Renderer')
	ptr @.tmr.422, ; 422 ('androidx/media3/exoplayer/RendererCapabilities$Listener')
	ptr @.tmr.423, ; 423 ('androidx/media3/exoplayer/RendererCapabilities')
	ptr @.tmr.424, ; 424 ('androidx/media3/exoplayer/RenderersFactory')
	ptr @.tmr.425, ; 425 ('androidx/media3/exoplayer/SuitableOutputChecker$Callback')
	ptr @.tmr.426, ; 426 ('androidx/media3/exoplayer/SuitableOutputChecker')
	ptr @.tmr.427, ; 427 ('androidx/media3/exoplayer/LoadingInfo')
	ptr @.tmr.428, ; 428 ('androidx/media3/exoplayer/LoadingInfo$Builder')
	ptr @.tmr.429, ; 429 ('androidx/media3/exoplayer/PlaybackLooperProvider')
	ptr @.tmr.430, ; 430 ('androidx/media3/exoplayer/PlayerMessage')
	ptr @.tmr.431, ; 431 ('androidx/media3/exoplayer/PlayerMessage$Sender')
	ptr @.tmr.432, ; 432 ('androidx/media3/exoplayer/PlayerMessage$Target')
	ptr @.tmr.433, ; 433 ('androidx/media3/exoplayer/RendererConfiguration')
	ptr @.tmr.434, ; 434 ('androidx/media3/exoplayer/ScrubbingModeParameters')
	ptr @.tmr.435, ; 435 ('androidx/media3/exoplayer/ScrubbingModeParameters$Builder')
	ptr @.tmr.436, ; 436 ('androidx/media3/exoplayer/SeekParameters')
	ptr @.tmr.437, ; 437 ('androidx/media3/exoplayer/upstream/Allocation')
	ptr @.tmr.438, ; 438 ('androidx/media3/exoplayer/upstream/CmcdConfiguration')
	ptr @.tmr.439, ; 439 ('androidx/media3/exoplayer/upstream/CmcdConfiguration$Factory')
	ptr @.tmr.440, ; 440 ('androidx/media3/exoplayer/upstream/CmcdConfiguration$RequestConfig')
	ptr @.tmr.441, ; 441 ('androidx/media3/exoplayer/upstream/DefaultAllocator')
	ptr @.tmr.442, ; 442 ('androidx/media3/exoplayer/upstream/Allocator$AllocationNode')
	ptr @.tmr.443, ; 443 ('androidx/media3/exoplayer/upstream/Allocator')
	ptr @.tmr.444, ; 444 ('androidx/media3/exoplayer/upstream/BandwidthMeter$EventListener')
	ptr @.tmr.445, ; 445 ('androidx/media3/exoplayer/upstream/BandwidthMeter')
	ptr @.tmr.446, ; 446 ('androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions')
	ptr @.tmr.447, ; 447 ('androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection')
	ptr @.tmr.448, ; 448 ('androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$LoadErrorInfo')
	ptr @.tmr.449, ; 449 ('androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy')
	ptr @.tmr.450, ; 450 ('androidx/media3/exoplayer/trackselection/ExoTrackSelection')
	ptr @.tmr.451, ; 451 ('androidx/media3/exoplayer/trackselection/TrackSelection')
	ptr @.tmr.452, ; 452 ('androidx/media3/exoplayer/trackselection/TrackSelectionArray')
	ptr @.tmr.453, ; 453 ('androidx/media3/exoplayer/trackselection/TrackSelector')
	ptr @.tmr.454, ; 454 ('androidx/media3/exoplayer/trackselection/TrackSelector$InvalidationListener')
	ptr @.tmr.455, ; 455 ('androidx/media3/exoplayer/trackselection/TrackSelectorResult')
	ptr @.tmr.456, ; 456 ('androidx/media3/exoplayer/drm/DrmSession$DrmSessionException')
	ptr @.tmr.457, ; 457 ('androidx/media3/exoplayer/drm/DrmSession')
	ptr @.tmr.458, ; 458 ('androidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher')
	ptr @.tmr.459, ; 459 ('androidx/media3/exoplayer/drm/DrmSessionEventListener')
	ptr @.tmr.460, ; 460 ('androidx/media3/exoplayer/drm/DrmSessionManager$DrmSessionReference')
	ptr @.tmr.461, ; 461 ('androidx/media3/exoplayer/drm/DrmSessionManager')
	ptr @.tmr.462, ; 462 ('androidx/media3/exoplayer/drm/DrmSessionManagerProvider')
	ptr @.tmr.463, ; 463 ('androidx/media3/exoplayer/drm/KeyRequestInfo')
	ptr @.tmr.464, ; 464 ('androidx/media3/exoplayer/analytics/AnalyticsCollector')
	ptr @.tmr.465, ; 465 ('androidx/media3/exoplayer/analytics/AnalyticsListener$Events')
	ptr @.tmr.466, ; 466 ('androidx/media3/exoplayer/analytics/AnalyticsListener$EventTime')
	ptr @.tmr.467, ; 467 ('androidx/media3/exoplayer/analytics/AnalyticsListener')
	ptr @.tmr.468, ; 468 ('androidx/media3/exoplayer/analytics/PlayerId')
	ptr @.tmr.469, ; 469 ('androidx/media3/exoplayer/video/VideoFrameMetadataListener')
	ptr @.tmr.470, ; 470 ('androidx/media3/exoplayer/video/VideoRendererEventListener')
	ptr @.tmr.471, ; 471 ('androidx/media3/exoplayer/video/spherical/CameraMotionListener')
	ptr @.tmr.472, ; 472 ('androidx/media3/exoplayer/text/TextOutput')
	ptr @.tmr.473, ; 473 ('androidx/media3/exoplayer/source/BaseMediaSource')
	ptr @.tmr.474, ; 474 ('androidx/media3/exoplayer/source/CompositeMediaSource')
	ptr @.tmr.475, ; 475 ('androidx/media3/exoplayer/source/DefaultMediaSourceFactory')
	ptr @.tmr.476, ; 476 ('androidx/media3/exoplayer/source/ExternalLoader$LoadRequest')
	ptr @.tmr.477, ; 477 ('androidx/media3/exoplayer/source/ExternalLoader')
	ptr @.tmr.478, ; 478 ('androidx/media3/exoplayer/source/MediaPeriod$Callback')
	ptr @.tmr.479, ; 479 ('androidx/media3/exoplayer/source/MediaPeriod')
	ptr @.tmr.480, ; 480 ('androidx/media3/exoplayer/source/MediaSource$Factory')
	ptr @.tmr.481, ; 481 ('androidx/media3/exoplayer/source/MediaSource$MediaPeriodId')
	ptr @.tmr.482, ; 482 ('androidx/media3/exoplayer/source/MediaSource$MediaSourceCaller')
	ptr @.tmr.483, ; 483 ('androidx/media3/exoplayer/source/MediaSource')
	ptr @.tmr.484, ; 484 ('androidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher')
	ptr @.tmr.485, ; 485 ('androidx/media3/exoplayer/source/MediaSourceEventListener')
	ptr @.tmr.486, ; 486 ('androidx/media3/exoplayer/source/SampleStream')
	ptr @.tmr.487, ; 487 ('androidx/media3/exoplayer/source/SequenceableLoader$Callback')
	ptr @.tmr.488, ; 488 ('androidx/media3/exoplayer/source/SequenceableLoader')
	ptr @.tmr.489, ; 489 ('androidx/media3/exoplayer/source/ShuffleOrder')
	ptr @.tmr.490, ; 490 ('androidx/media3/exoplayer/source/LoadEventInfo')
	ptr @.tmr.491, ; 491 ('androidx/media3/exoplayer/source/LoadEventInfo$Builder')
	ptr @.tmr.492, ; 492 ('androidx/media3/exoplayer/source/MediaLoadData')
	ptr @.tmr.493, ; 493 ('androidx/media3/exoplayer/source/TrackGroupArray')
	ptr @.tmr.494, ; 494 ('androidx/media3/exoplayer/source/chunk/Chunk')
	ptr @.tmr.495, ; 495 ('androidx/media3/exoplayer/source/chunk/MediaChunkIterator')
	ptr @.tmr.496, ; 496 ('androidx/media3/exoplayer/source/chunk/MediaChunk')
	ptr @.tmr.497, ; 497 ('androidx/media3/exoplayer/source/ads/AdsMediaSource')
	ptr @.tmr.498, ; 498 ('androidx/media3/exoplayer/source/ads/AdsMediaSource$AdLoadException')
	ptr @.tmr.499, ; 499 ('androidx/media3/exoplayer/source/ads/AdsLoader$EventListener')
	ptr @.tmr.500, ; 500 ('androidx/media3/exoplayer/source/ads/AdsLoader$Provider')
	ptr @.tmr.501, ; 501 ('androidx/media3/exoplayer/source/ads/AdsLoader')
	ptr @.tmr.502, ; 502 ('androidx/media3/exoplayer/metadata/MetadataOutput')
	ptr @.tmr.503, ; 503 ('androidx/media3/exoplayer/image/ImageOutput')
	ptr @.tmr.504, ; 504 ('androidx/media3/exoplayer/audio/AudioOutput$Listener')
	ptr @.tmr.505, ; 505 ('androidx/media3/exoplayer/audio/AudioOutput')
	ptr @.tmr.506, ; 506 ('androidx/media3/exoplayer/audio/AudioOutputProvider$FormatConfig')
	ptr @.tmr.507, ; 507 ('androidx/media3/exoplayer/audio/AudioOutputProvider$FormatConfig$Builder')
	ptr @.tmr.508, ; 508 ('androidx/media3/exoplayer/audio/AudioOutputProvider$FormatSupport')
	ptr @.tmr.509, ; 509 ('androidx/media3/exoplayer/audio/AudioOutputProvider$FormatSupport$Builder')
	ptr @.tmr.510, ; 510 ('androidx/media3/exoplayer/audio/AudioOutputProvider$Listener')
	ptr @.tmr.511, ; 511 ('androidx/media3/exoplayer/audio/AudioOutputProvider$OutputConfig')
	ptr @.tmr.512, ; 512 ('androidx/media3/exoplayer/audio/AudioOutputProvider$OutputConfig$Builder')
	ptr @.tmr.513, ; 513 ('androidx/media3/exoplayer/audio/AudioOutputProvider')
	ptr @.tmr.514, ; 514 ('androidx/media3/exoplayer/audio/AudioRendererEventListener')
	ptr @.tmr.515, ; 515 ('androidx/media3/exoplayer/audio/AudioSink$AudioTrackConfig')
	ptr @.tmr.516, ; 516 ('androidx/media3/decoder/Buffer')
	ptr @.tmr.517, ; 517 ('androidx/media3/decoder/CryptoInfo')
	ptr @.tmr.518, ; 518 ('androidx/media3/decoder/DecoderInputBuffer')
	ptr @.tmr.519, ; 519 ('androidx/media3/decoder/CryptoConfig')
	ptr @.tmr.520, ; 520 ('androidx/media3/extractor/Extractor')
	ptr @.tmr.521, ; 521 ('androidx/media3/extractor/ExtractorInput')
	ptr @.tmr.522, ; 522 ('androidx/media3/extractor/ExtractorOutput')
	ptr @.tmr.523, ; 523 ('androidx/media3/extractor/ExtractorsFactory')
	ptr @.tmr.524, ; 524 ('androidx/media3/extractor/SeekMap$SeekPoints')
	ptr @.tmr.525, ; 525 ('androidx/media3/extractor/SeekMap')
	ptr @.tmr.526, ; 526 ('androidx/media3/extractor/SniffFailure')
	ptr @.tmr.527, ; 527 ('androidx/media3/extractor/TrackOutput$CryptoData')
	ptr @.tmr.528, ; 528 ('androidx/media3/extractor/TrackOutput')
	ptr @.tmr.529, ; 529 ('androidx/media3/extractor/PositionHolder')
	ptr @.tmr.530, ; 530 ('androidx/media3/extractor/SeekPoint')
	ptr @.tmr.531, ; 531 ('androidx/media3/extractor/text/Subtitle')
	ptr @.tmr.532, ; 532 ('androidx/media3/extractor/text/SubtitleParser$Factory')
	ptr @.tmr.533, ; 533 ('androidx/media3/extractor/text/SubtitleParser$OutputOptions')
	ptr @.tmr.534 ; 534 ('androidx/media3/extractor/text/SubtitleParser')
], align 4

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
@.tmr.20 = private unnamed_addr constant [37 x i8] c"android/window/OnBackInvokedCallback\00", align 1
@.tmr.21 = private unnamed_addr constant [39 x i8] c"android/window/OnBackInvokedDispatcher\00", align 1
@.tmr.22 = private unnamed_addr constant [26 x i8] c"android/provider/Settings\00", align 1
@.tmr.23 = private unnamed_addr constant [41 x i8] c"android/provider/Settings$NameValueTable\00", align 1
@.tmr.24 = private unnamed_addr constant [33 x i8] c"android/provider/Settings$System\00", align 1
@.tmr.25 = private unnamed_addr constant [33 x i8] c"android/database/DataSetObserver\00", align 1
@.tmr.26 = private unnamed_addr constant [27 x i8] c"android/widget/AbsListView\00", align 1
@.tmr.27 = private unnamed_addr constant [27 x i8] c"android/widget/AdapterView\00", align 1
@.tmr.28 = private unnamed_addr constant [47 x i8] c"android/widget/AdapterView$OnItemClickListener\00", align 1
@.tmr.29 = private unnamed_addr constant [63 x i8] c"mono/android/widget/AdapterView_OnItemClickListenerImplementor\00", align 1
@.tmr.30 = private unnamed_addr constant [24 x i8] c"android/widget/TextView\00", align 1
@.tmr.31 = private unnamed_addr constant [27 x i8] c"android/widget/BaseAdapter\00", align 1
@.tmr.32 = private unnamed_addr constant [27 x i8] c"android/widget/FrameLayout\00", align 1
@.tmr.33 = private unnamed_addr constant [40 x i8] c"android/widget/FrameLayout$LayoutParams\00", align 1
@.tmr.34 = private unnamed_addr constant [23 x i8] c"android/widget/Adapter\00", align 1
@.tmr.35 = private unnamed_addr constant [27 x i8] c"android/widget/ListAdapter\00", align 1
@.tmr.36 = private unnamed_addr constant [25 x i8] c"android/widget/ImageView\00", align 1
@.tmr.37 = private unnamed_addr constant [28 x i8] c"android/widget/LinearLayout\00", align 1
@.tmr.38 = private unnamed_addr constant [41 x i8] c"android/widget/LinearLayout$LayoutParams\00", align 1
@.tmr.39 = private unnamed_addr constant [24 x i8] c"android/widget/ListView\00", align 1
@.tmr.40 = private unnamed_addr constant [26 x i8] c"android/widget/ScrollView\00", align 1
@.tmr.41 = private unnamed_addr constant [17 x i8] c"android/util/Log\00", align 1
@.tmr.42 = private unnamed_addr constant [28 x i8] c"android/util/DisplayMetrics\00", align 1
@.tmr.43 = private unnamed_addr constant [26 x i8] c"android/util/AttributeSet\00", align 1
@.tmr.44 = private unnamed_addr constant [18 x i8] c"android/util/Pair\00", align 1
@.tmr.45 = private unnamed_addr constant [25 x i8] c"android/util/SparseArray\00", align 1
@.tmr.46 = private unnamed_addr constant [23 x i8] c"android/text/Spannable\00", align 1
@.tmr.47 = private unnamed_addr constant [21 x i8] c"android/text/Spanned\00", align 1
@.tmr.48 = private unnamed_addr constant [20 x i8] c"android/text/Layout\00", align 1
@.tmr.49 = private unnamed_addr constant [30 x i8] c"android/text/Layout$Alignment\00", align 1
@.tmr.50 = private unnamed_addr constant [29 x i8] c"android/text/SpannableString\00", align 1
@.tmr.51 = private unnamed_addr constant [37 x i8] c"android/text/SpannableStringInternal\00", align 1
@.tmr.52 = private unnamed_addr constant [23 x i8] c"android/text/TextUtils\00", align 1
@.tmr.53 = private unnamed_addr constant [34 x i8] c"android/text/TextUtils$TruncateAt\00", align 1
@.tmr.54 = private unnamed_addr constant [34 x i8] c"android/text/style/CharacterStyle\00", align 1
@.tmr.55 = private unnamed_addr constant [39 x i8] c"android/text/style/ForegroundColorSpan\00", align 1
@.tmr.56 = private unnamed_addr constant [19 x i8] c"android/os/Handler\00", align 1
@.tmr.57 = private unnamed_addr constant [28 x i8] c"android/os/Handler$Callback\00", align 1
@.tmr.58 = private unnamed_addr constant [19 x i8] c"android/os/Message\00", align 1
@.tmr.59 = private unnamed_addr constant [22 x i8] c"android/os/BaseBundle\00", align 1
@.tmr.60 = private unnamed_addr constant [17 x i8] c"android/os/Build\00", align 1
@.tmr.61 = private unnamed_addr constant [25 x i8] c"android/os/Build$VERSION\00", align 1
@.tmr.62 = private unnamed_addr constant [18 x i8] c"android/os/Bundle\00", align 1
@.tmr.63 = private unnamed_addr constant [30 x i8] c"android/os/Parcelable$Creator\00", align 1
@.tmr.64 = private unnamed_addr constant [18 x i8] c"android/os/Looper\00", align 1
@.tmr.65 = private unnamed_addr constant [18 x i8] c"android/os/Parcel\00", align 1
@.tmr.66 = private unnamed_addr constant [26 x i8] c"android/media/MediaPlayer\00", align 1
@.tmr.67 = private unnamed_addr constant [52 x i8] c"android/media/MediaPlayer$OnBufferingUpdateListener\00", align 1
@.tmr.68 = private unnamed_addr constant [47 x i8] c"android/media/MediaPlayer$OnCompletionListener\00", align 1
@.tmr.69 = private unnamed_addr constant [42 x i8] c"android/media/MediaPlayer$OnErrorListener\00", align 1
@.tmr.70 = private unnamed_addr constant [41 x i8] c"android/media/MediaPlayer$OnInfoListener\00", align 1
@.tmr.71 = private unnamed_addr constant [45 x i8] c"android/media/MediaPlayer$OnPreparedListener\00", align 1
@.tmr.72 = private unnamed_addr constant [30 x i8] c"android/media/AudioAttributes\00", align 1
@.tmr.73 = private unnamed_addr constant [38 x i8] c"android/media/AudioAttributes$Builder\00", align 1
@.tmr.74 = private unnamed_addr constant [30 x i8] c"android/media/AudioDeviceInfo\00", align 1
@.tmr.75 = private unnamed_addr constant [25 x i8] c"android/media/MediaCodec\00", align 1
@.tmr.76 = private unnamed_addr constant [36 x i8] c"android/media/MediaCodec$CryptoInfo\00", align 1
@.tmr.77 = private unnamed_addr constant [29 x i8] c"android/media/MediaCodecInfo\00", align 1
@.tmr.78 = private unnamed_addr constant [47 x i8] c"android/media/MediaCodecInfo$CodecCapabilities\00", align 1
@.tmr.79 = private unnamed_addr constant [29 x i8] c"android/media/MediaCodecList\00", align 1
@.tmr.80 = private unnamed_addr constant [26 x i8] c"android/media/MediaFormat\00", align 1
@.tmr.81 = private unnamed_addr constant [35 x i8] c"android/media/metrics/LogSessionId\00", align 1
@.tmr.82 = private unnamed_addr constant [18 x i8] c"android/view/View\00", align 1
@.tmr.83 = private unnamed_addr constant [30 x i8] c"android/view/View$MeasureSpec\00", align 1
@.tmr.84 = private unnamed_addr constant [34 x i8] c"android/view/View$OnClickListener\00", align 1
@.tmr.85 = private unnamed_addr constant [50 x i8] c"mono/android/view/View_OnClickListenerImplementor\00", align 1
@.tmr.86 = private unnamed_addr constant [40 x i8] c"android/view/View$OnFocusChangeListener\00", align 1
@.tmr.87 = private unnamed_addr constant [56 x i8] c"mono/android/view/View_OnFocusChangeListenerImplementor\00", align 1
@.tmr.88 = private unnamed_addr constant [41 x i8] c"android/view/View$OnLayoutChangeListener\00", align 1
@.tmr.89 = private unnamed_addr constant [57 x i8] c"mono/android/view/View_OnLayoutChangeListenerImplementor\00", align 1
@.tmr.90 = private unnamed_addr constant [38 x i8] c"android/view/View$OnLongClickListener\00", align 1
@.tmr.91 = private unnamed_addr constant [54 x i8] c"mono/android/view/View_OnLongClickListenerImplementor\00", align 1
@.tmr.92 = private unnamed_addr constant [22 x i8] c"android/view/KeyEvent\00", align 1
@.tmr.93 = private unnamed_addr constant [20 x i8] c"android/view/Window\00", align 1
@.tmr.94 = private unnamed_addr constant [24 x i8] c"android/view/ActionMode\00", align 1
@.tmr.95 = private unnamed_addr constant [33 x i8] c"android/view/ActionMode$Callback\00", align 1
@.tmr.96 = private unnamed_addr constant [28 x i8] c"android/view/ActionProvider\00", align 1
@.tmr.97 = private unnamed_addr constant [33 x i8] c"android/view/ContextThemeWrapper\00", align 1
@.tmr.98 = private unnamed_addr constant [41 x i8] c"android/view/ContextMenu$ContextMenuInfo\00", align 1
@.tmr.99 = private unnamed_addr constant [25 x i8] c"android/view/ContextMenu\00", align 1
@.tmr.100 = private unnamed_addr constant [18 x i8] c"android/view/Menu\00", align 1
@.tmr.101 = private unnamed_addr constant [45 x i8] c"android/view/MenuItem$OnActionExpandListener\00", align 1
@.tmr.102 = private unnamed_addr constant [46 x i8] c"android/view/MenuItem$OnMenuItemClickListener\00", align 1
@.tmr.103 = private unnamed_addr constant [22 x i8] c"android/view/MenuItem\00", align 1
@.tmr.104 = private unnamed_addr constant [24 x i8] c"android/view/InputEvent\00", align 1
@.tmr.105 = private unnamed_addr constant [21 x i8] c"android/view/SubMenu\00", align 1
@.tmr.106 = private unnamed_addr constant [36 x i8] c"android/view/SurfaceHolder$Callback\00", align 1
@.tmr.107 = private unnamed_addr constant [27 x i8] c"android/view/SurfaceHolder\00", align 1
@.tmr.108 = private unnamed_addr constant [24 x i8] c"android/view/ViewParent\00", align 1
@.tmr.109 = private unnamed_addr constant [21 x i8] c"android/view/Surface\00", align 1
@.tmr.110 = private unnamed_addr constant [25 x i8] c"android/view/SurfaceView\00", align 1
@.tmr.111 = private unnamed_addr constant [25 x i8] c"android/view/TextureView\00", align 1
@.tmr.112 = private unnamed_addr constant [48 x i8] c"android/view/TextureView$SurfaceTextureListener\00", align 1
@.tmr.113 = private unnamed_addr constant [23 x i8] c"android/view/ViewGroup\00", align 1
@.tmr.114 = private unnamed_addr constant [36 x i8] c"android/view/ViewGroup$LayoutParams\00", align 1
@.tmr.115 = private unnamed_addr constant [42 x i8] c"android/view/ViewGroup$MarginLayoutParams\00", align 1
@.tmr.116 = private unnamed_addr constant [33 x i8] c"android/view/animation/Animation\00", align 1
@.tmr.117 = private unnamed_addr constant [42 x i8] c"android/view/animation/TranslateAnimation\00", align 1
@.tmr.118 = private unnamed_addr constant [46 x i8] c"android/view/accessibility/AccessibilityEvent\00", align 1
@.tmr.119 = private unnamed_addr constant [47 x i8] c"android/view/accessibility/AccessibilityRecord\00", align 1
@.tmr.120 = private unnamed_addr constant [40 x i8] c"mono/android/runtime/InputStreamAdapter\00", align 1
@.tmr.121 = private unnamed_addr constant [31 x i8] c"mono/android/runtime/JavaArray\00", align 1
@.tmr.122 = private unnamed_addr constant [21 x i8] c"java/util/Collection\00", align 1
@.tmr.123 = private unnamed_addr constant [18 x i8] c"java/util/HashMap\00", align 1
@.tmr.124 = private unnamed_addr constant [20 x i8] c"java/util/ArrayList\00", align 1
@.tmr.125 = private unnamed_addr constant [32 x i8] c"mono/android/runtime/JavaObject\00", align 1
@.tmr.126 = private unnamed_addr constant [35 x i8] c"android/runtime/JavaProxyThrowable\00", align 1
@.tmr.127 = private unnamed_addr constant [18 x i8] c"java/util/HashSet\00", align 1
@.tmr.128 = private unnamed_addr constant [41 x i8] c"mono/android/runtime/OutputStreamAdapter\00", align 1
@.tmr.129 = private unnamed_addr constant [32 x i8] c"android/net/ConnectivityManager\00", align 1
@.tmr.130 = private unnamed_addr constant [48 x i8] c"android/net/ConnectivityManager$NetworkCallback\00", align 1
@.tmr.131 = private unnamed_addr constant [20 x i8] c"android/net/Network\00", align 1
@.tmr.132 = private unnamed_addr constant [27 x i8] c"android/net/NetworkRequest\00", align 1
@.tmr.133 = private unnamed_addr constant [35 x i8] c"android/net/NetworkRequest$Builder\00", align 1
@.tmr.134 = private unnamed_addr constant [16 x i8] c"android/net/Uri\00", align 1
@.tmr.135 = private unnamed_addr constant [44 x i8] c"android/net/http/X509TrustManagerExtensions\00", align 1
@.tmr.136 = private unnamed_addr constant [24 x i8] c"android/graphics/Bitmap\00", align 1
@.tmr.137 = private unnamed_addr constant [24 x i8] c"android/graphics/Canvas\00", align 1
@.tmr.138 = private unnamed_addr constant [27 x i8] c"android/graphics/BlendMode\00", align 1
@.tmr.139 = private unnamed_addr constant [23 x i8] c"android/graphics/Color\00", align 1
@.tmr.140 = private unnamed_addr constant [23 x i8] c"android/graphics/Point\00", align 1
@.tmr.141 = private unnamed_addr constant [28 x i8] c"android/graphics/PorterDuff\00", align 1
@.tmr.142 = private unnamed_addr constant [33 x i8] c"android/graphics/PorterDuff$Mode\00", align 1
@.tmr.143 = private unnamed_addr constant [22 x i8] c"android/graphics/Rect\00", align 1
@.tmr.144 = private unnamed_addr constant [32 x i8] c"android/graphics/SurfaceTexture\00", align 1
@.tmr.145 = private unnamed_addr constant [26 x i8] c"android/graphics/Typeface\00", align 1
@.tmr.146 = private unnamed_addr constant [35 x i8] c"android/graphics/drawable/Drawable\00", align 1
@.tmr.147 = private unnamed_addr constant [40 x i8] c"android/graphics/drawable/LayerDrawable\00", align 1
@.tmr.148 = private unnamed_addr constant [40 x i8] c"android/graphics/drawable/ColorDrawable\00", align 1
@.tmr.149 = private unnamed_addr constant [43 x i8] c"android/graphics/drawable/GradientDrawable\00", align 1
@.tmr.150 = private unnamed_addr constant [55 x i8] c"android/graphics/drawable/GradientDrawable$Orientation\00", align 1
@.tmr.151 = private unnamed_addr constant [24 x i8] c"android/content/Context\00", align 1
@.tmr.152 = private unnamed_addr constant [23 x i8] c"android/content/Intent\00", align 1
@.tmr.153 = private unnamed_addr constant [34 x i8] c"android/content/BroadcastReceiver\00", align 1
@.tmr.154 = private unnamed_addr constant [30 x i8] c"android/content/ComponentName\00", align 1
@.tmr.155 = private unnamed_addr constant [32 x i8] c"android/content/ContentResolver\00", align 1
@.tmr.156 = private unnamed_addr constant [31 x i8] c"android/content/ContextWrapper\00", align 1
@.tmr.157 = private unnamed_addr constant [49 x i8] c"android/content/DialogInterface$OnCancelListener\00", align 1
@.tmr.158 = private unnamed_addr constant [50 x i8] c"android/content/DialogInterface$OnDismissListener\00", align 1
@.tmr.159 = private unnamed_addr constant [32 x i8] c"android/content/DialogInterface\00", align 1
@.tmr.160 = private unnamed_addr constant [41 x i8] c"android/content/SharedPreferences$Editor\00", align 1
@.tmr.161 = private unnamed_addr constant [67 x i8] c"android/content/SharedPreferences$OnSharedPreferenceChangeListener\00", align 1
@.tmr.162 = private unnamed_addr constant [34 x i8] c"android/content/SharedPreferences\00", align 1
@.tmr.163 = private unnamed_addr constant [33 x i8] c"android/content/res/AssetManager\00", align 1
@.tmr.164 = private unnamed_addr constant [35 x i8] c"android/content/res/ColorStateList\00", align 1
@.tmr.165 = private unnamed_addr constant [30 x i8] c"android/content/res/Resources\00", align 1
@.tmr.166 = private unnamed_addr constant [34 x i8] c"android/content/pm/PackageManager\00", align 1
@.tmr.167 = private unnamed_addr constant [31 x i8] c"android/content/pm/PackageInfo\00", align 1
@.tmr.168 = private unnamed_addr constant [21 x i8] c"android/app/Activity\00", align 1
@.tmr.169 = private unnamed_addr constant [28 x i8] c"android/app/ActivityManager\00", align 1
@.tmr.170 = private unnamed_addr constant [39 x i8] c"android/app/ActivityManager$MemoryInfo\00", align 1
@.tmr.171 = private unnamed_addr constant [24 x i8] c"android/app/AlertDialog\00", align 1
@.tmr.172 = private unnamed_addr constant [32 x i8] c"android/app/AlertDialog$Builder\00", align 1
@.tmr.173 = private unnamed_addr constant [24 x i8] c"android/app/Application\00", align 1
@.tmr.174 = private unnamed_addr constant [19 x i8] c"android/app/Dialog\00", align 1
@.tmr.175 = private unnamed_addr constant [26 x i8] c"java/net/ConnectException\00", align 1
@.tmr.176 = private unnamed_addr constant [27 x i8] c"java/net/HttpURLConnection\00", align 1
@.tmr.177 = private unnamed_addr constant [27 x i8] c"java/net/InetSocketAddress\00", align 1
@.tmr.178 = private unnamed_addr constant [27 x i8] c"java/net/ProtocolException\00", align 1
@.tmr.179 = private unnamed_addr constant [15 x i8] c"java/net/Proxy\00", align 1
@.tmr.180 = private unnamed_addr constant [20 x i8] c"java/net/Proxy$Type\00", align 1
@.tmr.181 = private unnamed_addr constant [16 x i8] c"java/net/Socket\00", align 1
@.tmr.182 = private unnamed_addr constant [23 x i8] c"java/net/SocketAddress\00", align 1
@.tmr.183 = private unnamed_addr constant [25 x i8] c"java/net/SocketException\00", align 1
@.tmr.184 = private unnamed_addr constant [32 x i8] c"java/net/SocketTimeoutException\00", align 1
@.tmr.185 = private unnamed_addr constant [33 x i8] c"java/net/UnknownServiceException\00", align 1
@.tmr.186 = private unnamed_addr constant [13 x i8] c"java/net/URL\00", align 1
@.tmr.187 = private unnamed_addr constant [23 x i8] c"java/net/URLConnection\00", align 1
@.tmr.188 = private unnamed_addr constant [39 x i8] c"java/security/GeneralSecurityException\00", align 1
@.tmr.189 = private unnamed_addr constant [18 x i8] c"java/security/Key\00", align 1
@.tmr.190 = private unnamed_addr constant [24 x i8] c"java/security/Principal\00", align 1
@.tmr.191 = private unnamed_addr constant [25 x i8] c"java/security/PrivateKey\00", align 1
@.tmr.192 = private unnamed_addr constant [25 x i8] c"java/security/KeyFactory\00", align 1
@.tmr.193 = private unnamed_addr constant [23 x i8] c"java/security/KeyStore\00", align 1
@.tmr.194 = private unnamed_addr constant [27 x i8] c"java/security/SecureRandom\00", align 1
@.tmr.195 = private unnamed_addr constant [34 x i8] c"java/security/spec/EncodedKeySpec\00", align 1
@.tmr.196 = private unnamed_addr constant [27 x i8] c"java/security/spec/KeySpec\00", align 1
@.tmr.197 = private unnamed_addr constant [39 x i8] c"java/security/spec/PKCS8EncodedKeySpec\00", align 1
@.tmr.198 = private unnamed_addr constant [31 x i8] c"java/security/cert/Certificate\00", align 1
@.tmr.199 = private unnamed_addr constant [40 x i8] c"java/security/cert/CertificateException\00", align 1
@.tmr.200 = private unnamed_addr constant [35 x i8] c"java/security/cert/X509Certificate\00", align 1
@.tmr.201 = private unnamed_addr constant [16 x i8] c"java/nio/Buffer\00", align 1
@.tmr.202 = private unnamed_addr constant [20 x i8] c"java/nio/ByteBuffer\00", align 1
@.tmr.203 = private unnamed_addr constant [25 x i8] c"java/nio/charset/Charset\00", align 1
@.tmr.204 = private unnamed_addr constant [30 x i8] c"java/nio/channels/FileChannel\00", align 1
@.tmr.205 = private unnamed_addr constant [51 x i8] c"java/nio/channels/spi/AbstractInterruptibleChannel\00", align 1
@.tmr.206 = private unnamed_addr constant [13 x i8] c"java/io/File\00", align 1
@.tmr.207 = private unnamed_addr constant [24 x i8] c"java/io/FileInputStream\00", align 1
@.tmr.208 = private unnamed_addr constant [20 x i8] c"java/io/InputStream\00", align 1
@.tmr.209 = private unnamed_addr constant [31 x i8] c"java/io/InterruptedIOException\00", align 1
@.tmr.210 = private unnamed_addr constant [20 x i8] c"java/io/IOException\00", align 1
@.tmr.211 = private unnamed_addr constant [21 x i8] c"java/io/Serializable\00", align 1
@.tmr.212 = private unnamed_addr constant [21 x i8] c"java/io/OutputStream\00", align 1
@.tmr.213 = private unnamed_addr constant [15 x i8] c"java/util/List\00", align 1
@.tmr.214 = private unnamed_addr constant [29 x i8] c"java/util/AbstractCollection\00", align 1
@.tmr.215 = private unnamed_addr constant [21 x i8] c"java/util/Comparator\00", align 1
@.tmr.216 = private unnamed_addr constant [22 x i8] c"java/util/Enumeration\00", align 1
@.tmr.217 = private unnamed_addr constant [19 x i8] c"java/util/Iterator\00", align 1
@.tmr.218 = private unnamed_addr constant [23 x i8] c"java/util/ListIterator\00", align 1
@.tmr.219 = private unnamed_addr constant [20 x i8] c"java/util/Map$Entry\00", align 1
@.tmr.220 = private unnamed_addr constant [14 x i8] c"java/util/Map\00", align 1
@.tmr.221 = private unnamed_addr constant [30 x i8] c"java/util/SequencedCollection\00", align 1
@.tmr.222 = private unnamed_addr constant [22 x i8] c"java/util/Spliterator\00", align 1
@.tmr.223 = private unnamed_addr constant [17 x i8] c"java/util/Random\00", align 1
@.tmr.224 = private unnamed_addr constant [15 x i8] c"java/util/UUID\00", align 1
@.tmr.225 = private unnamed_addr constant [43 x i8] c"java/util/stream/Collector$Characteristics\00", align 1
@.tmr.226 = private unnamed_addr constant [27 x i8] c"java/util/stream/Collector\00", align 1
@.tmr.227 = private unnamed_addr constant [30 x i8] c"java/util/function/BiConsumer\00", align 1
@.tmr.228 = private unnamed_addr constant [30 x i8] c"java/util/function/BiFunction\00", align 1
@.tmr.229 = private unnamed_addr constant [34 x i8] c"java/util/function/BinaryOperator\00", align 1
@.tmr.230 = private unnamed_addr constant [28 x i8] c"java/util/function/Consumer\00", align 1
@.tmr.231 = private unnamed_addr constant [28 x i8] c"java/util/function/Function\00", align 1
@.tmr.232 = private unnamed_addr constant [31 x i8] c"java/util/function/IntFunction\00", align 1
@.tmr.233 = private unnamed_addr constant [29 x i8] c"java/util/function/Predicate\00", align 1
@.tmr.234 = private unnamed_addr constant [28 x i8] c"java/util/function/Supplier\00", align 1
@.tmr.235 = private unnamed_addr constant [36 x i8] c"java/util/function/ToDoubleFunction\00", align 1
@.tmr.236 = private unnamed_addr constant [33 x i8] c"java/util/function/ToIntFunction\00", align 1
@.tmr.237 = private unnamed_addr constant [34 x i8] c"java/util/function/ToLongFunction\00", align 1
@.tmr.238 = private unnamed_addr constant [33 x i8] c"java/util/function/UnaryOperator\00", align 1
@.tmr.239 = private unnamed_addr constant [30 x i8] c"java/util/concurrent/Executor\00", align 1
@.tmr.240 = private unnamed_addr constant [28 x i8] c"java/util/concurrent/Future\00", align 1
@.tmr.241 = private unnamed_addr constant [34 x i8] c"java/util/concurrent/Future$State\00", align 1
@.tmr.242 = private unnamed_addr constant [30 x i8] c"java/util/concurrent/TimeUnit\00", align 1
@.tmr.243 = private unnamed_addr constant [18 x i8] c"java/lang/Boolean\00", align 1
@.tmr.244 = private unnamed_addr constant [15 x i8] c"java/lang/Byte\00", align 1
@.tmr.245 = private unnamed_addr constant [20 x i8] c"java/lang/Character\00", align 1
@.tmr.246 = private unnamed_addr constant [16 x i8] c"java/lang/Class\00", align 1
@.tmr.247 = private unnamed_addr constant [33 x i8] c"java/lang/ClassNotFoundException\00", align 1
@.tmr.248 = private unnamed_addr constant [17 x i8] c"java/lang/Double\00", align 1
@.tmr.249 = private unnamed_addr constant [20 x i8] c"java/lang/Exception\00", align 1
@.tmr.250 = private unnamed_addr constant [16 x i8] c"java/lang/Float\00", align 1
@.tmr.251 = private unnamed_addr constant [23 x i8] c"java/lang/CharSequence\00", align 1
@.tmr.252 = private unnamed_addr constant [18 x i8] c"java/lang/Integer\00", align 1
@.tmr.253 = private unnamed_addr constant [15 x i8] c"java/lang/Long\00", align 1
@.tmr.254 = private unnamed_addr constant [17 x i8] c"java/lang/Object\00", align 1
@.tmr.255 = private unnamed_addr constant [24 x i8] c"mono/java/lang/Runnable\00", align 1
@.tmr.256 = private unnamed_addr constant [27 x i8] c"java/lang/RuntimeException\00", align 1
@.tmr.257 = private unnamed_addr constant [16 x i8] c"java/lang/Short\00", align 1
@.tmr.258 = private unnamed_addr constant [17 x i8] c"java/lang/String\00", align 1
@.tmr.259 = private unnamed_addr constant [17 x i8] c"java/lang/Thread\00", align 1
@.tmr.260 = private unnamed_addr constant [35 x i8] c"mono/java/lang/RunnableImplementor\00", align 1
@.tmr.261 = private unnamed_addr constant [42 x i8] c"java/lang/Thread$UncaughtExceptionHandler\00", align 1
@.tmr.262 = private unnamed_addr constant [20 x i8] c"java/lang/Throwable\00", align 1
@.tmr.263 = private unnamed_addr constant [29 x i8] c"java/lang/ClassCastException\00", align 1
@.tmr.264 = private unnamed_addr constant [15 x i8] c"java/lang/Enum\00", align 1
@.tmr.265 = private unnamed_addr constant [16 x i8] c"java/lang/Error\00", align 1
@.tmr.266 = private unnamed_addr constant [19 x i8] c"java/lang/Iterable\00", align 1
@.tmr.267 = private unnamed_addr constant [35 x i8] c"java/lang/IllegalArgumentException\00", align 1
@.tmr.268 = private unnamed_addr constant [32 x i8] c"java/lang/IllegalStateException\00", align 1
@.tmr.269 = private unnamed_addr constant [36 x i8] c"java/lang/IndexOutOfBoundsException\00", align 1
@.tmr.270 = private unnamed_addr constant [19 x i8] c"java/lang/Runnable\00", align 1
@.tmr.271 = private unnamed_addr constant [23 x i8] c"java/lang/LinkageError\00", align 1
@.tmr.272 = private unnamed_addr constant [31 x i8] c"java/lang/NoClassDefFoundError\00", align 1
@.tmr.273 = private unnamed_addr constant [31 x i8] c"java/lang/NullPointerException\00", align 1
@.tmr.274 = private unnamed_addr constant [17 x i8] c"java/lang/Number\00", align 1
@.tmr.275 = private unnamed_addr constant [39 x i8] c"java/lang/ReflectiveOperationException\00", align 1
@.tmr.276 = private unnamed_addr constant [28 x i8] c"java/lang/SecurityException\00", align 1
@.tmr.277 = private unnamed_addr constant [28 x i8] c"java/lang/StackTraceElement\00", align 1
@.tmr.278 = private unnamed_addr constant [40 x i8] c"java/lang/UnsupportedOperationException\00", align 1
@.tmr.279 = private unnamed_addr constant [25 x i8] c"mono/android/TypeManager\00", align 1
@.tmr.280 = private unnamed_addr constant [28 x i8] c"com/taolive/tv/BootReceiver\00", align 1
@.tmr.281 = private unnamed_addr constant [40 x i8] c"crc64498e9bc45e39a552/UncaughtCrashPeer\00", align 1
@.tmr.282 = private unnamed_addr constant [35 x i8] c"crc64498e9bc45e39a552/MainActivity\00", align 1
@.tmr.283 = private unnamed_addr constant [47 x i8] c"crc64498e9bc45e39a552/MainActivity_TextureHook\00", align 1
@.tmr.284 = private unnamed_addr constant [52 x i8] c"crc64498e9bc45e39a552/MainActivity_DialogActionPeer\00", align 1
@.tmr.285 = private unnamed_addr constant [53 x i8] c"crc64498e9bc45e39a552/MainActivity_DismissActionPeer\00", align 1
@.tmr.286 = private unnamed_addr constant [54 x i8] c"crc64498e9bc45e39a552/MainActivity_ChannelListAdapter\00", align 1
@.tmr.287 = private unnamed_addr constant [64 x i8] c"crc64498e9bc45e39a552/MainActivity_ChannelListAdapter_RowHolder\00", align 1
@.tmr.288 = private unnamed_addr constant [46 x i8] c"crc64498e9bc45e39a552/MainActivity_FlowLayout\00", align 1
@.tmr.289 = private unnamed_addr constant [55 x i8] c"crc64498e9bc45e39a552/MainActivity_MaxHeightScrollView\00", align 1
@.tmr.290 = private unnamed_addr constant [47 x i8] c"crc64498e9bc45e39a552/WifiAssist_WatchCallback\00", align 1
@.tmr.291 = private unnamed_addr constant [37 x i8] c"androidx/media3/common/AdOverlayInfo\00", align 1
@.tmr.292 = private unnamed_addr constant [39 x i8] c"androidx/media3/common/AdPlaybackState\00", align 1
@.tmr.293 = private unnamed_addr constant [47 x i8] c"androidx/media3/common/AdPlaybackState$AdGroup\00", align 1
@.tmr.294 = private unnamed_addr constant [48 x i8] c"androidx/media3/common/AdPlaybackState$SkipInfo\00", align 1
@.tmr.295 = private unnamed_addr constant [39 x i8] c"androidx/media3/common/AudioAttributes\00", align 1
@.tmr.296 = private unnamed_addr constant [58 x i8] c"androidx/media3/common/AudioAttributes$AudioAttributesV21\00", align 1
@.tmr.297 = private unnamed_addr constant [47 x i8] c"androidx/media3/common/AudioAttributes$Builder\00", align 1
@.tmr.298 = private unnamed_addr constant [37 x i8] c"androidx/media3/common/AuxEffectInfo\00", align 1
@.tmr.299 = private unnamed_addr constant [33 x i8] c"androidx/media3/common/ColorInfo\00", align 1
@.tmr.300 = private unnamed_addr constant [41 x i8] c"androidx/media3/common/ColorInfo$Builder\00", align 1
@.tmr.301 = private unnamed_addr constant [34 x i8] c"androidx/media3/common/DeviceInfo\00", align 1
@.tmr.302 = private unnamed_addr constant [35 x i8] c"androidx/media3/common/DrmInitData\00", align 1
@.tmr.303 = private unnamed_addr constant [46 x i8] c"androidx/media3/common/DrmInitData$SchemeData\00", align 1
@.tmr.304 = private unnamed_addr constant [31 x i8] c"androidx/media3/common/FlagSet\00", align 1
@.tmr.305 = private unnamed_addr constant [30 x i8] c"androidx/media3/common/Format\00", align 1
@.tmr.306 = private unnamed_addr constant [38 x i8] c"androidx/media3/common/Format$Builder\00", align 1
@.tmr.307 = private unnamed_addr constant [38 x i8] c"androidx/media3/common/AdViewProvider\00", align 1
@.tmr.308 = private unnamed_addr constant [34 x i8] c"androidx/media3/common/DataReader\00", align 1
@.tmr.309 = private unnamed_addr constant [30 x i8] c"androidx/media3/common/Effect\00", align 1
@.tmr.310 = private unnamed_addr constant [39 x i8] c"androidx/media3/common/Player$Commands\00", align 1
@.tmr.311 = private unnamed_addr constant [47 x i8] c"androidx/media3/common/Player$Commands$Builder\00", align 1
@.tmr.312 = private unnamed_addr constant [37 x i8] c"androidx/media3/common/Player$Events\00", align 1
@.tmr.313 = private unnamed_addr constant [39 x i8] c"androidx/media3/common/Player$Listener\00", align 1
@.tmr.314 = private unnamed_addr constant [43 x i8] c"androidx/media3/common/Player$PositionInfo\00", align 1
@.tmr.315 = private unnamed_addr constant [30 x i8] c"androidx/media3/common/Player\00", align 1
@.tmr.316 = private unnamed_addr constant [29 x i8] c"androidx/media3/common/Label\00", align 1
@.tmr.317 = private unnamed_addr constant [33 x i8] c"androidx/media3/common/MediaItem\00", align 1
@.tmr.318 = private unnamed_addr constant [50 x i8] c"androidx/media3/common/MediaItem$AdsConfiguration\00", align 1
@.tmr.319 = private unnamed_addr constant [58 x i8] c"androidx/media3/common/MediaItem$AdsConfiguration$Builder\00", align 1
@.tmr.320 = private unnamed_addr constant [41 x i8] c"androidx/media3/common/MediaItem$Builder\00", align 1
@.tmr.321 = private unnamed_addr constant [55 x i8] c"androidx/media3/common/MediaItem$ClippingConfiguration\00", align 1
@.tmr.322 = private unnamed_addr constant [63 x i8] c"androidx/media3/common/MediaItem$ClippingConfiguration$Builder\00", align 1
@.tmr.323 = private unnamed_addr constant [52 x i8] c"androidx/media3/common/MediaItem$ClippingProperties\00", align 1
@.tmr.324 = private unnamed_addr constant [50 x i8] c"androidx/media3/common/MediaItem$DrmConfiguration\00", align 1
@.tmr.325 = private unnamed_addr constant [58 x i8] c"androidx/media3/common/MediaItem$DrmConfiguration$Builder\00", align 1
@.tmr.326 = private unnamed_addr constant [51 x i8] c"androidx/media3/common/MediaItem$LiveConfiguration\00", align 1
@.tmr.327 = private unnamed_addr constant [59 x i8] c"androidx/media3/common/MediaItem$LiveConfiguration$Builder\00", align 1
@.tmr.328 = private unnamed_addr constant [52 x i8] c"androidx/media3/common/MediaItem$LocalConfiguration\00", align 1
@.tmr.329 = private unnamed_addr constant [49 x i8] c"androidx/media3/common/MediaItem$RequestMetadata\00", align 1
@.tmr.330 = private unnamed_addr constant [57 x i8] c"androidx/media3/common/MediaItem$RequestMetadata$Builder\00", align 1
@.tmr.331 = private unnamed_addr constant [42 x i8] c"androidx/media3/common/MediaItem$Subtitle\00", align 1
@.tmr.332 = private unnamed_addr constant [55 x i8] c"androidx/media3/common/MediaItem$SubtitleConfiguration\00", align 1
@.tmr.333 = private unnamed_addr constant [63 x i8] c"androidx/media3/common/MediaItem$SubtitleConfiguration$Builder\00", align 1
@.tmr.334 = private unnamed_addr constant [37 x i8] c"androidx/media3/common/MediaMetadata\00", align 1
@.tmr.335 = private unnamed_addr constant [45 x i8] c"androidx/media3/common/MediaMetadata$Builder\00", align 1
@.tmr.336 = private unnamed_addr constant [32 x i8] c"androidx/media3/common/Metadata\00", align 1
@.tmr.337 = private unnamed_addr constant [38 x i8] c"androidx/media3/common/Metadata$Entry\00", align 1
@.tmr.338 = private unnamed_addr constant [41 x i8] c"androidx/media3/common/PlaybackException\00", align 1
@.tmr.339 = private unnamed_addr constant [42 x i8] c"androidx/media3/common/PlaybackParameters\00", align 1
@.tmr.340 = private unnamed_addr constant [43 x i8] c"androidx/media3/common/PriorityTaskManager\00", align 1
@.tmr.341 = private unnamed_addr constant [30 x i8] c"androidx/media3/common/Rating\00", align 1
@.tmr.342 = private unnamed_addr constant [33 x i8] c"androidx/media3/common/StreamKey\00", align 1
@.tmr.343 = private unnamed_addr constant [32 x i8] c"androidx/media3/common/Timeline\00", align 1
@.tmr.344 = private unnamed_addr constant [39 x i8] c"androidx/media3/common/Timeline$Period\00", align 1
@.tmr.345 = private unnamed_addr constant [39 x i8] c"androidx/media3/common/Timeline$Window\00", align 1
@.tmr.346 = private unnamed_addr constant [34 x i8] c"androidx/media3/common/TrackGroup\00", align 1
@.tmr.347 = private unnamed_addr constant [30 x i8] c"androidx/media3/common/Tracks\00", align 1
@.tmr.348 = private unnamed_addr constant [36 x i8] c"androidx/media3/common/Tracks$Group\00", align 1
@.tmr.349 = private unnamed_addr constant [46 x i8] c"androidx/media3/common/TrackSelectionOverride\00", align 1
@.tmr.350 = private unnamed_addr constant [48 x i8] c"androidx/media3/common/TrackSelectionParameters\00", align 1
@.tmr.351 = private unnamed_addr constant [72 x i8] c"androidx/media3/common/TrackSelectionParameters$AudioOffloadPreferences\00", align 1
@.tmr.352 = private unnamed_addr constant [80 x i8] c"androidx/media3/common/TrackSelectionParameters$AudioOffloadPreferences$Builder\00", align 1
@.tmr.353 = private unnamed_addr constant [56 x i8] c"androidx/media3/common/TrackSelectionParameters$Builder\00", align 1
@.tmr.354 = private unnamed_addr constant [33 x i8] c"androidx/media3/common/VideoSize\00", align 1
@.tmr.355 = private unnamed_addr constant [34 x i8] c"androidx/media3/common/util/Clock\00", align 1
@.tmr.356 = private unnamed_addr constant [37 x i8] c"androidx/media3/common/util/Consumer\00", align 1
@.tmr.357 = private unnamed_addr constant [51 x i8] c"androidx/media3/common/util/HandlerWrapper$Message\00", align 1
@.tmr.358 = private unnamed_addr constant [43 x i8] c"androidx/media3/common/util/HandlerWrapper\00", align 1
@.tmr.359 = private unnamed_addr constant [45 x i8] c"androidx/media3/common/util/ParsableBitArray\00", align 1
@.tmr.360 = private unnamed_addr constant [46 x i8] c"androidx/media3/common/util/ParsableByteArray\00", align 1
@.tmr.361 = private unnamed_addr constant [33 x i8] c"androidx/media3/common/util/Size\00", align 1
@.tmr.362 = private unnamed_addr constant [32 x i8] c"androidx/media3/common/text/Cue\00", align 1
@.tmr.363 = private unnamed_addr constant [40 x i8] c"androidx/media3/common/text/Cue$Builder\00", align 1
@.tmr.364 = private unnamed_addr constant [37 x i8] c"androidx/media3/common/text/CueGroup\00", align 1
@.tmr.365 = private unnamed_addr constant [42 x i8] c"androidx/media3/datasource/BaseDataSource\00", align 1
@.tmr.366 = private unnamed_addr constant [36 x i8] c"androidx/media3/datasource/DataSpec\00", align 1
@.tmr.367 = private unnamed_addr constant [44 x i8] c"androidx/media3/datasource/DataSpec$Builder\00", align 1
@.tmr.368 = private unnamed_addr constant [49 x i8] c"androidx/media3/datasource/DefaultHttpDataSource\00", align 1
@.tmr.369 = private unnamed_addr constant [57 x i8] c"androidx/media3/datasource/DefaultHttpDataSource$Factory\00", align 1
@.tmr.370 = private unnamed_addr constant [46 x i8] c"androidx/media3/datasource/DataSource$Factory\00", align 1
@.tmr.371 = private unnamed_addr constant [38 x i8] c"androidx/media3/datasource/DataSource\00", align 1
@.tmr.372 = private unnamed_addr constant [50 x i8] c"androidx/media3/datasource/HttpDataSource$Factory\00", align 1
@.tmr.373 = private unnamed_addr constant [44 x i8] c"androidx/media3/datasource/TransferListener\00", align 1
@.tmr.374 = private unnamed_addr constant [60 x i8] c"mono/androidx/media3/datasource/TransferListenerImplementor\00", align 1
@.tmr.375 = private unnamed_addr constant [43 x i8] c"androidx/media3/datasource/StatsDataSource\00", align 1
@.tmr.376 = private unnamed_addr constant [48 x i8] c"crc64928605a5ef146bd8/ExoPlayerKernel_Forwarder\00", align 1
@.tmr.377 = private unnamed_addr constant [57 x i8] c"crc64928605a5ef146bd8/ExoPlayerKernel_FrameTickForwarder\00", align 1
@.tmr.378 = private unnamed_addr constant [59 x i8] c"crc64928605a5ef146bd8/ExoPlayerKernel_SegmentLoadForwarder\00", align 1
@.tmr.379 = private unnamed_addr constant [57 x i8] c"crc64928605a5ef146bd8/MediaPlayerKernel_PreparedListener\00", align 1
@.tmr.380 = private unnamed_addr constant [53 x i8] c"crc64928605a5ef146bd8/MediaPlayerKernel_InfoListener\00", align 1
@.tmr.381 = private unnamed_addr constant [54 x i8] c"crc64928605a5ef146bd8/MediaPlayerKernel_ErrorListener\00", align 1
@.tmr.382 = private unnamed_addr constant [58 x i8] c"crc64928605a5ef146bd8/MediaPlayerKernel_BufferingListener\00", align 1
@.tmr.383 = private unnamed_addr constant [59 x i8] c"crc64928605a5ef146bd8/MediaPlayerKernel_CompletionListener\00", align 1
@.tmr.384 = private unnamed_addr constant [51 x i8] c"com/google/common/util/concurrent/ListenableFuture\00", align 1
@.tmr.385 = private unnamed_addr constant [46 x i8] c"com/google/common/collect/ImmutableCollection\00", align 1
@.tmr.386 = private unnamed_addr constant [54 x i8] c"com/google/common/collect/ImmutableCollection$Builder\00", align 1
@.tmr.387 = private unnamed_addr constant [39 x i8] c"com/google/common/collect/ImmutableSet\00", align 1
@.tmr.388 = private unnamed_addr constant [47 x i8] c"com/google/common/collect/ImmutableSet$Builder\00", align 1
@.tmr.389 = private unnamed_addr constant [40 x i8] c"com/google/common/collect/ImmutableList\00", align 1
@.tmr.390 = private unnamed_addr constant [48 x i8] c"com/google/common/collect/ImmutableList$Builder\00", align 1
@.tmr.391 = private unnamed_addr constant [39 x i8] c"com/google/common/collect/ImmutableMap\00", align 1
@.tmr.392 = private unnamed_addr constant [47 x i8] c"com/google/common/collect/ImmutableMap$Builder\00", align 1
@.tmr.393 = private unnamed_addr constant [20 x i8] c"[Ljava/lang/Object;\00", align 1
@.tmr.394 = private unnamed_addr constant [3 x i8] c"[Z\00", align 1
@.tmr.395 = private unnamed_addr constant [3 x i8] c"[B\00", align 1
@.tmr.396 = private unnamed_addr constant [3 x i8] c"[C\00", align 1
@.tmr.397 = private unnamed_addr constant [3 x i8] c"[S\00", align 1
@.tmr.398 = private unnamed_addr constant [3 x i8] c"[I\00", align 1
@.tmr.399 = private unnamed_addr constant [3 x i8] c"[J\00", align 1
@.tmr.400 = private unnamed_addr constant [3 x i8] c"[F\00", align 1
@.tmr.401 = private unnamed_addr constant [3 x i8] c"[D\00", align 1
@.tmr.402 = private unnamed_addr constant [37 x i8] c"net/dot/jni/internal/JavaProxyObject\00", align 1
@.tmr.403 = private unnamed_addr constant [40 x i8] c"net/dot/jni/internal/JavaProxyThrowable\00", align 1
@.tmr.404 = private unnamed_addr constant [24 x i8] c"net/dot/jni/ManagedPeer\00", align 1
@.tmr.405 = private unnamed_addr constant [36 x i8] c"androidx/media3/exoplayer/ExoPlayer\00", align 1
@.tmr.406 = private unnamed_addr constant [42 x i8] c"androidx/media3/exoplayer/CodecParameters\00", align 1
@.tmr.407 = private unnamed_addr constant [50 x i8] c"androidx/media3/exoplayer/CodecParameters$Builder\00", align 1
@.tmr.408 = private unnamed_addr constant [42 x i8] c"androidx/media3/exoplayer/DecoderCounters\00", align 1
@.tmr.409 = private unnamed_addr constant [49 x i8] c"androidx/media3/exoplayer/DecoderReuseEvaluation\00", align 1
@.tmr.410 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/DefaultLoadControl\00", align 1
@.tmr.411 = private unnamed_addr constant [53 x i8] c"androidx/media3/exoplayer/DefaultLoadControl$Builder\00", align 1
@.tmr.412 = private unnamed_addr constant [39 x i8] c"androidx/media3/exoplayer/FormatHolder\00", align 1
@.tmr.413 = private unnamed_addr constant [56 x i8] c"androidx/media3/exoplayer/CodecParametersChangeListener\00", align 1
@.tmr.414 = private unnamed_addr constant [57 x i8] c"androidx/media3/exoplayer/ExoPlayer$AudioOffloadListener\00", align 1
@.tmr.415 = private unnamed_addr constant [44 x i8] c"androidx/media3/exoplayer/ExoPlayer$Builder\00", align 1
@.tmr.416 = private unnamed_addr constant [57 x i8] c"androidx/media3/exoplayer/ExoPlayer$PreloadConfiguration\00", align 1
@.tmr.417 = private unnamed_addr constant [51 x i8] c"androidx/media3/exoplayer/LivePlaybackSpeedControl\00", align 1
@.tmr.418 = private unnamed_addr constant [49 x i8] c"androidx/media3/exoplayer/LoadControl$Parameters\00", align 1
@.tmr.419 = private unnamed_addr constant [38 x i8] c"androidx/media3/exoplayer/LoadControl\00", align 1
@.tmr.420 = private unnamed_addr constant [37 x i8] c"androidx/media3/exoplayer/MediaClock\00", align 1
@.tmr.421 = private unnamed_addr constant [35 x i8] c"androidx/media3/exoplayer/Renderer\00", align 1
@.tmr.422 = private unnamed_addr constant [56 x i8] c"androidx/media3/exoplayer/RendererCapabilities$Listener\00", align 1
@.tmr.423 = private unnamed_addr constant [47 x i8] c"androidx/media3/exoplayer/RendererCapabilities\00", align 1
@.tmr.424 = private unnamed_addr constant [43 x i8] c"androidx/media3/exoplayer/RenderersFactory\00", align 1
@.tmr.425 = private unnamed_addr constant [57 x i8] c"androidx/media3/exoplayer/SuitableOutputChecker$Callback\00", align 1
@.tmr.426 = private unnamed_addr constant [48 x i8] c"androidx/media3/exoplayer/SuitableOutputChecker\00", align 1
@.tmr.427 = private unnamed_addr constant [38 x i8] c"androidx/media3/exoplayer/LoadingInfo\00", align 1
@.tmr.428 = private unnamed_addr constant [46 x i8] c"androidx/media3/exoplayer/LoadingInfo$Builder\00", align 1
@.tmr.429 = private unnamed_addr constant [49 x i8] c"androidx/media3/exoplayer/PlaybackLooperProvider\00", align 1
@.tmr.430 = private unnamed_addr constant [40 x i8] c"androidx/media3/exoplayer/PlayerMessage\00", align 1
@.tmr.431 = private unnamed_addr constant [47 x i8] c"androidx/media3/exoplayer/PlayerMessage$Sender\00", align 1
@.tmr.432 = private unnamed_addr constant [47 x i8] c"androidx/media3/exoplayer/PlayerMessage$Target\00", align 1
@.tmr.433 = private unnamed_addr constant [48 x i8] c"androidx/media3/exoplayer/RendererConfiguration\00", align 1
@.tmr.434 = private unnamed_addr constant [50 x i8] c"androidx/media3/exoplayer/ScrubbingModeParameters\00", align 1
@.tmr.435 = private unnamed_addr constant [58 x i8] c"androidx/media3/exoplayer/ScrubbingModeParameters$Builder\00", align 1
@.tmr.436 = private unnamed_addr constant [41 x i8] c"androidx/media3/exoplayer/SeekParameters\00", align 1
@.tmr.437 = private unnamed_addr constant [46 x i8] c"androidx/media3/exoplayer/upstream/Allocation\00", align 1
@.tmr.438 = private unnamed_addr constant [53 x i8] c"androidx/media3/exoplayer/upstream/CmcdConfiguration\00", align 1
@.tmr.439 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/upstream/CmcdConfiguration$Factory\00", align 1
@.tmr.440 = private unnamed_addr constant [67 x i8] c"androidx/media3/exoplayer/upstream/CmcdConfiguration$RequestConfig\00", align 1
@.tmr.441 = private unnamed_addr constant [52 x i8] c"androidx/media3/exoplayer/upstream/DefaultAllocator\00", align 1
@.tmr.442 = private unnamed_addr constant [60 x i8] c"androidx/media3/exoplayer/upstream/Allocator$AllocationNode\00", align 1
@.tmr.443 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/upstream/Allocator\00", align 1
@.tmr.444 = private unnamed_addr constant [64 x i8] c"androidx/media3/exoplayer/upstream/BandwidthMeter$EventListener\00", align 1
@.tmr.445 = private unnamed_addr constant [50 x i8] c"androidx/media3/exoplayer/upstream/BandwidthMeter\00", align 1
@.tmr.446 = private unnamed_addr constant [75 x i8] c"androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions\00", align 1
@.tmr.447 = private unnamed_addr constant [77 x i8] c"androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection\00", align 1
@.tmr.448 = private unnamed_addr constant [73 x i8] c"androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$LoadErrorInfo\00", align 1
@.tmr.449 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy\00", align 1
@.tmr.450 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/trackselection/ExoTrackSelection\00", align 1
@.tmr.451 = private unnamed_addr constant [56 x i8] c"androidx/media3/exoplayer/trackselection/TrackSelection\00", align 1
@.tmr.452 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/trackselection/TrackSelectionArray\00", align 1
@.tmr.453 = private unnamed_addr constant [55 x i8] c"androidx/media3/exoplayer/trackselection/TrackSelector\00", align 1
@.tmr.454 = private unnamed_addr constant [76 x i8] c"androidx/media3/exoplayer/trackselection/TrackSelector$InvalidationListener\00", align 1
@.tmr.455 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/trackselection/TrackSelectorResult\00", align 1
@.tmr.456 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/drm/DrmSession$DrmSessionException\00", align 1
@.tmr.457 = private unnamed_addr constant [41 x i8] c"androidx/media3/exoplayer/drm/DrmSession\00", align 1
@.tmr.458 = private unnamed_addr constant [70 x i8] c"androidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher\00", align 1
@.tmr.459 = private unnamed_addr constant [54 x i8] c"androidx/media3/exoplayer/drm/DrmSessionEventListener\00", align 1
@.tmr.460 = private unnamed_addr constant [68 x i8] c"androidx/media3/exoplayer/drm/DrmSessionManager$DrmSessionReference\00", align 1
@.tmr.461 = private unnamed_addr constant [48 x i8] c"androidx/media3/exoplayer/drm/DrmSessionManager\00", align 1
@.tmr.462 = private unnamed_addr constant [56 x i8] c"androidx/media3/exoplayer/drm/DrmSessionManagerProvider\00", align 1
@.tmr.463 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/drm/KeyRequestInfo\00", align 1
@.tmr.464 = private unnamed_addr constant [55 x i8] c"androidx/media3/exoplayer/analytics/AnalyticsCollector\00", align 1
@.tmr.465 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/analytics/AnalyticsListener$Events\00", align 1
@.tmr.466 = private unnamed_addr constant [64 x i8] c"androidx/media3/exoplayer/analytics/AnalyticsListener$EventTime\00", align 1
@.tmr.467 = private unnamed_addr constant [54 x i8] c"androidx/media3/exoplayer/analytics/AnalyticsListener\00", align 1
@.tmr.468 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/analytics/PlayerId\00", align 1
@.tmr.469 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/video/VideoFrameMetadataListener\00", align 1
@.tmr.470 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/video/VideoRendererEventListener\00", align 1
@.tmr.471 = private unnamed_addr constant [63 x i8] c"androidx/media3/exoplayer/video/spherical/CameraMotionListener\00", align 1
@.tmr.472 = private unnamed_addr constant [42 x i8] c"androidx/media3/exoplayer/text/TextOutput\00", align 1
@.tmr.473 = private unnamed_addr constant [49 x i8] c"androidx/media3/exoplayer/source/BaseMediaSource\00", align 1
@.tmr.474 = private unnamed_addr constant [54 x i8] c"androidx/media3/exoplayer/source/CompositeMediaSource\00", align 1
@.tmr.475 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/source/DefaultMediaSourceFactory\00", align 1
@.tmr.476 = private unnamed_addr constant [60 x i8] c"androidx/media3/exoplayer/source/ExternalLoader$LoadRequest\00", align 1
@.tmr.477 = private unnamed_addr constant [48 x i8] c"androidx/media3/exoplayer/source/ExternalLoader\00", align 1
@.tmr.478 = private unnamed_addr constant [54 x i8] c"androidx/media3/exoplayer/source/MediaPeriod$Callback\00", align 1
@.tmr.479 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/source/MediaPeriod\00", align 1
@.tmr.480 = private unnamed_addr constant [53 x i8] c"androidx/media3/exoplayer/source/MediaSource$Factory\00", align 1
@.tmr.481 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/source/MediaSource$MediaPeriodId\00", align 1
@.tmr.482 = private unnamed_addr constant [63 x i8] c"androidx/media3/exoplayer/source/MediaSource$MediaSourceCaller\00", align 1
@.tmr.483 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/source/MediaSource\00", align 1
@.tmr.484 = private unnamed_addr constant [74 x i8] c"androidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher\00", align 1
@.tmr.485 = private unnamed_addr constant [58 x i8] c"androidx/media3/exoplayer/source/MediaSourceEventListener\00", align 1
@.tmr.486 = private unnamed_addr constant [46 x i8] c"androidx/media3/exoplayer/source/SampleStream\00", align 1
@.tmr.487 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/source/SequenceableLoader$Callback\00", align 1
@.tmr.488 = private unnamed_addr constant [52 x i8] c"androidx/media3/exoplayer/source/SequenceableLoader\00", align 1
@.tmr.489 = private unnamed_addr constant [46 x i8] c"androidx/media3/exoplayer/source/ShuffleOrder\00", align 1
@.tmr.490 = private unnamed_addr constant [47 x i8] c"androidx/media3/exoplayer/source/LoadEventInfo\00", align 1
@.tmr.491 = private unnamed_addr constant [55 x i8] c"androidx/media3/exoplayer/source/LoadEventInfo$Builder\00", align 1
@.tmr.492 = private unnamed_addr constant [47 x i8] c"androidx/media3/exoplayer/source/MediaLoadData\00", align 1
@.tmr.493 = private unnamed_addr constant [49 x i8] c"androidx/media3/exoplayer/source/TrackGroupArray\00", align 1
@.tmr.494 = private unnamed_addr constant [45 x i8] c"androidx/media3/exoplayer/source/chunk/Chunk\00", align 1
@.tmr.495 = private unnamed_addr constant [58 x i8] c"androidx/media3/exoplayer/source/chunk/MediaChunkIterator\00", align 1
@.tmr.496 = private unnamed_addr constant [50 x i8] c"androidx/media3/exoplayer/source/chunk/MediaChunk\00", align 1
@.tmr.497 = private unnamed_addr constant [52 x i8] c"androidx/media3/exoplayer/source/ads/AdsMediaSource\00", align 1
@.tmr.498 = private unnamed_addr constant [68 x i8] c"androidx/media3/exoplayer/source/ads/AdsMediaSource$AdLoadException\00", align 1
@.tmr.499 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/source/ads/AdsLoader$EventListener\00", align 1
@.tmr.500 = private unnamed_addr constant [56 x i8] c"androidx/media3/exoplayer/source/ads/AdsLoader$Provider\00", align 1
@.tmr.501 = private unnamed_addr constant [47 x i8] c"androidx/media3/exoplayer/source/ads/AdsLoader\00", align 1
@.tmr.502 = private unnamed_addr constant [50 x i8] c"androidx/media3/exoplayer/metadata/MetadataOutput\00", align 1
@.tmr.503 = private unnamed_addr constant [44 x i8] c"androidx/media3/exoplayer/image/ImageOutput\00", align 1
@.tmr.504 = private unnamed_addr constant [53 x i8] c"androidx/media3/exoplayer/audio/AudioOutput$Listener\00", align 1
@.tmr.505 = private unnamed_addr constant [44 x i8] c"androidx/media3/exoplayer/audio/AudioOutput\00", align 1
@.tmr.506 = private unnamed_addr constant [65 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$FormatConfig\00", align 1
@.tmr.507 = private unnamed_addr constant [73 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$FormatConfig$Builder\00", align 1
@.tmr.508 = private unnamed_addr constant [66 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$FormatSupport\00", align 1
@.tmr.509 = private unnamed_addr constant [74 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$FormatSupport$Builder\00", align 1
@.tmr.510 = private unnamed_addr constant [61 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$Listener\00", align 1
@.tmr.511 = private unnamed_addr constant [65 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$OutputConfig\00", align 1
@.tmr.512 = private unnamed_addr constant [73 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider$OutputConfig$Builder\00", align 1
@.tmr.513 = private unnamed_addr constant [52 x i8] c"androidx/media3/exoplayer/audio/AudioOutputProvider\00", align 1
@.tmr.514 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/audio/AudioRendererEventListener\00", align 1
@.tmr.515 = private unnamed_addr constant [59 x i8] c"androidx/media3/exoplayer/audio/AudioSink$AudioTrackConfig\00", align 1
@.tmr.516 = private unnamed_addr constant [31 x i8] c"androidx/media3/decoder/Buffer\00", align 1
@.tmr.517 = private unnamed_addr constant [35 x i8] c"androidx/media3/decoder/CryptoInfo\00", align 1
@.tmr.518 = private unnamed_addr constant [43 x i8] c"androidx/media3/decoder/DecoderInputBuffer\00", align 1
@.tmr.519 = private unnamed_addr constant [37 x i8] c"androidx/media3/decoder/CryptoConfig\00", align 1
@.tmr.520 = private unnamed_addr constant [36 x i8] c"androidx/media3/extractor/Extractor\00", align 1
@.tmr.521 = private unnamed_addr constant [41 x i8] c"androidx/media3/extractor/ExtractorInput\00", align 1
@.tmr.522 = private unnamed_addr constant [42 x i8] c"androidx/media3/extractor/ExtractorOutput\00", align 1
@.tmr.523 = private unnamed_addr constant [44 x i8] c"androidx/media3/extractor/ExtractorsFactory\00", align 1
@.tmr.524 = private unnamed_addr constant [45 x i8] c"androidx/media3/extractor/SeekMap$SeekPoints\00", align 1
@.tmr.525 = private unnamed_addr constant [34 x i8] c"androidx/media3/extractor/SeekMap\00", align 1
@.tmr.526 = private unnamed_addr constant [39 x i8] c"androidx/media3/extractor/SniffFailure\00", align 1
@.tmr.527 = private unnamed_addr constant [49 x i8] c"androidx/media3/extractor/TrackOutput$CryptoData\00", align 1
@.tmr.528 = private unnamed_addr constant [38 x i8] c"androidx/media3/extractor/TrackOutput\00", align 1
@.tmr.529 = private unnamed_addr constant [41 x i8] c"androidx/media3/extractor/PositionHolder\00", align 1
@.tmr.530 = private unnamed_addr constant [36 x i8] c"androidx/media3/extractor/SeekPoint\00", align 1
@.tmr.531 = private unnamed_addr constant [40 x i8] c"androidx/media3/extractor/text/Subtitle\00", align 1
@.tmr.532 = private unnamed_addr constant [54 x i8] c"androidx/media3/extractor/text/SubtitleParser$Factory\00", align 1
@.tmr.533 = private unnamed_addr constant [60 x i8] c"androidx/media3/extractor/text/SubtitleParser$OutputOptions\00", align 1
@.tmr.534 = private unnamed_addr constant [46 x i8] c"androidx/media3/extractor/text/SubtitleParser\00", align 1

;TypeMapModule
@.TypeMapModule.0_assembly_name = private unnamed_addr constant [11 x i8] c"TaoLive.Tv\00", align 1
@.TypeMapModule.1_assembly_name = private unnamed_addr constant [31 x i8] c"Xamarin.AndroidX.Media3.Common\00", align 1
@.TypeMapModule.2_assembly_name = private unnamed_addr constant [35 x i8] c"Xamarin.AndroidX.Media3.DataSource\00", align 1
@.TypeMapModule.3_assembly_name = private unnamed_addr constant [13 x i8] c"Mono.Android\00", align 1
@.TypeMapModule.4_assembly_name = private unnamed_addr constant [23 x i8] c"TaoLive.Kernel.Android\00", align 1
@.TypeMapModule.5_assembly_name = private unnamed_addr constant [38 x i8] c"Xamarin.Google.Guava.ListenableFuture\00", align 1
@.TypeMapModule.6_assembly_name = private unnamed_addr constant [21 x i8] c"Xamarin.Google.Guava\00", align 1
@.TypeMapModule.7_assembly_name = private unnamed_addr constant [13 x i8] c"Java.Interop\00", align 1
@.TypeMapModule.8_assembly_name = private unnamed_addr constant [34 x i8] c"Xamarin.AndroidX.Media3.ExoPlayer\00", align 1
@.TypeMapModule.9_assembly_name = private unnamed_addr constant [32 x i8] c"Xamarin.AndroidX.Media3.Decoder\00", align 1
@.TypeMapModule.10_assembly_name = private unnamed_addr constant [34 x i8] c"Xamarin.AndroidX.Media3.Extractor\00", align 1

; Metadata
!llvm.module.flags = !{!0, !1, !7}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!".NET for Android remotes/origin/release/10.0.1xx @ db080b91dbe7947a69005a203ea98d9bb207ad04"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"min_enum_size", i32 4}
