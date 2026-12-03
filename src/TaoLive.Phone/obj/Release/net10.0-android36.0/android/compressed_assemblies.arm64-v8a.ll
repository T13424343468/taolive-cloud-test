; ModuleID = 'compressed_assemblies.arm64-v8a.ll'
source_filename = "compressed_assemblies.arm64-v8a.ll"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128"
target triple = "aarch64-unknown-linux-android21"

%struct.CompressedAssemblyDescriptor = type {
	i32, ; uint32_t uncompressed_file_size
	i1, ; bool loaded
	i32 ; uint32_t buffer_offset
}

@compressed_assembly_count = dso_local local_unnamed_addr constant i32 102, align 4

@compressed_assembly_descriptors = dso_local local_unnamed_addr global [102 x %struct.CompressedAssemblyDescriptor] [
	%struct.CompressedAssemblyDescriptor {
		i32 2560, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 0; uint32_t buffer_offset
	}, ; 0: _Microsoft.Android.Resource.Designer
	%struct.CompressedAssemblyDescriptor {
		i32 177696, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2560; uint32_t buffer_offset
	}, ; 1: Microsoft.Data.Sqlite
	%struct.CompressedAssemblyDescriptor {
		i32 45568, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 180256; uint32_t buffer_offset
	}, ; 2: Microsoft.Extensions.DependencyInjection
	%struct.CompressedAssemblyDescriptor {
		i32 14848, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 225824; uint32_t buffer_offset
	}, ; 3: Microsoft.Extensions.DependencyInjection.Abstractions
	%struct.CompressedAssemblyDescriptor {
		i32 5632, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 240672; uint32_t buffer_offset
	}, ; 4: SQLitePCLRaw.batteries_v2
	%struct.CompressedAssemblyDescriptor {
		i32 51200, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 246304; uint32_t buffer_offset
	}, ; 5: SQLitePCLRaw.core
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 297504; uint32_t buffer_offset
	}, ; 6: SQLitePCLRaw.lib.e_sqlite3.android
	%struct.CompressedAssemblyDescriptor {
		i32 36864, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 302624; uint32_t buffer_offset
	}, ; 7: SQLitePCLRaw.provider.e_sqlite3
	%struct.CompressedAssemblyDescriptor {
		i32 538112, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 339488; uint32_t buffer_offset
	}, ; 8: Xamarin.AndroidX.Media3.Common
	%struct.CompressedAssemblyDescriptor {
		i32 59904, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 877600; uint32_t buffer_offset
	}, ; 9: Xamarin.AndroidX.Media3.DataSource
	%struct.CompressedAssemblyDescriptor {
		i32 18432, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 937504; uint32_t buffer_offset
	}, ; 10: Xamarin.AndroidX.Media3.Decoder
	%struct.CompressedAssemblyDescriptor {
		i32 904704, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 955936; uint32_t buffer_offset
	}, ; 11: Xamarin.AndroidX.Media3.ExoPlayer
	%struct.CompressedAssemblyDescriptor {
		i32 74240, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 1860640; uint32_t buffer_offset
	}, ; 12: Xamarin.AndroidX.Media3.Extractor
	%struct.CompressedAssemblyDescriptor {
		i32 87552, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 1934880; uint32_t buffer_offset
	}, ; 13: Xamarin.Google.Guava
	%struct.CompressedAssemblyDescriptor {
		i32 22944, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2022432; uint32_t buffer_offset
	}, ; 14: Xamarin.Google.Guava.ListenableFuture
	%struct.CompressedAssemblyDescriptor {
		i32 258048, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2045376; uint32_t buffer_offset
	}, ; 15: TaoLive.App
	%struct.CompressedAssemblyDescriptor {
		i32 47104, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2303424; uint32_t buffer_offset
	}, ; 16: TaoLive.Contracts
	%struct.CompressedAssemblyDescriptor {
		i32 112128, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2350528; uint32_t buffer_offset
	}, ; 17: TaoLive.Data
	%struct.CompressedAssemblyDescriptor {
		i32 23552, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2462656; uint32_t buffer_offset
	}, ; 18: TaoLive.Kernel.Android
	%struct.CompressedAssemblyDescriptor {
		i32 14848, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2486208; uint32_t buffer_offset
	}, ; 19: TaoLive.Playback
	%struct.CompressedAssemblyDescriptor {
		i32 18432, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2501056; uint32_t buffer_offset
	}, ; 20: TaoLive.Players
	%struct.CompressedAssemblyDescriptor {
		i32 78848, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2519488; uint32_t buffer_offset
	}, ; 21: TaoLive.Services
	%struct.CompressedAssemblyDescriptor {
		i32 118272, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2598336; uint32_t buffer_offset
	}, ; 22: TaoLive.Session
	%struct.CompressedAssemblyDescriptor {
		i32 138752, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2716608; uint32_t buffer_offset
	}, ; 23: TaoLive.Shim
	%struct.CompressedAssemblyDescriptor {
		i32 232448, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2855360; uint32_t buffer_offset
	}, ; 24: TaoLive.Phone
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3087808; uint32_t buffer_offset
	}, ; 25: Microsoft.Win32.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 88872, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3092928; uint32_t buffer_offset
	}, ; 26: System.Collections.Concurrent
	%struct.CompressedAssemblyDescriptor {
		i32 18432, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3181800; uint32_t buffer_offset
	}, ; 27: System.Collections.Immutable
	%struct.CompressedAssemblyDescriptor {
		i32 47912, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3200232; uint32_t buffer_offset
	}, ; 28: System.Collections.NonGeneric
	%struct.CompressedAssemblyDescriptor {
		i32 47952, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3248144; uint32_t buffer_offset
	}, ; 29: System.Collections.Specialized
	%struct.CompressedAssemblyDescriptor {
		i32 112936, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3296096; uint32_t buffer_offset
	}, ; 30: System.Collections
	%struct.CompressedAssemblyDescriptor {
		i32 20480, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3409032; uint32_t buffer_offset
	}, ; 31: System.ComponentModel.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 316712, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3429512; uint32_t buffer_offset
	}, ; 32: System.ComponentModel.TypeConverter
	%struct.CompressedAssemblyDescriptor {
		i32 5632, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3746224; uint32_t buffer_offset
	}, ; 33: System.ComponentModel
	%struct.CompressedAssemblyDescriptor {
		i32 12288, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3751856; uint32_t buffer_offset
	}, ; 34: System.Console
	%struct.CompressedAssemblyDescriptor {
		i32 562176, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3764144; uint32_t buffer_offset
	}, ; 35: System.Data.Common
	%struct.CompressedAssemblyDescriptor {
		i32 202576, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4326320; uint32_t buffer_offset
	}, ; 36: System.Diagnostics.DiagnosticSource
	%struct.CompressedAssemblyDescriptor {
		i32 15360, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4528896; uint32_t buffer_offset
	}, ; 37: System.Diagnostics.FileVersionInfo
	%struct.CompressedAssemblyDescriptor {
		i32 129360, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4544256; uint32_t buffer_offset
	}, ; 38: System.Diagnostics.Process
	%struct.CompressedAssemblyDescriptor {
		i32 10240, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4673616; uint32_t buffer_offset
	}, ; 39: System.Diagnostics.TraceSource
	%struct.CompressedAssemblyDescriptor {
		i32 5632, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4683856; uint32_t buffer_offset
	}, ; 40: System.Diagnostics.Tracing
	%struct.CompressedAssemblyDescriptor {
		i32 40960, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4689488; uint32_t buffer_offset
	}, ; 41: System.Drawing.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4730448; uint32_t buffer_offset
	}, ; 42: System.Drawing
	%struct.CompressedAssemblyDescriptor {
		i32 66048, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4735568; uint32_t buffer_offset
	}, ; 43: System.Formats.Asn1
	%struct.CompressedAssemblyDescriptor {
		i32 22016, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4801616; uint32_t buffer_offset
	}, ; 44: System.IO.Compression.Brotli
	%struct.CompressedAssemblyDescriptor {
		i32 33280, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4823632; uint32_t buffer_offset
	}, ; 45: System.IO.Compression
	%struct.CompressedAssemblyDescriptor {
		i32 51496, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4856912; uint32_t buffer_offset
	}, ; 46: System.IO.FileSystem.DriveInfo
	%struct.CompressedAssemblyDescriptor {
		i32 26112, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4908408; uint32_t buffer_offset
	}, ; 47: System.IO.MemoryMappedFiles
	%struct.CompressedAssemblyDescriptor {
		i32 9728, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4934520; uint32_t buffer_offset
	}, ; 48: System.IO.Pipelines
	%struct.CompressedAssemblyDescriptor {
		i32 22528, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4944248; uint32_t buffer_offset
	}, ; 49: System.IO.Pipes
	%struct.CompressedAssemblyDescriptor {
		i32 354816, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4966776; uint32_t buffer_offset
	}, ; 50: System.Linq.Expressions
	%struct.CompressedAssemblyDescriptor {
		i32 201000, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5321592; uint32_t buffer_offset
	}, ; 51: System.Linq
	%struct.CompressedAssemblyDescriptor {
		i32 18944, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5522592; uint32_t buffer_offset
	}, ; 52: System.Memory
	%struct.CompressedAssemblyDescriptor {
		i32 681256, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5541536; uint32_t buffer_offset
	}, ; 53: System.Net.Http
	%struct.CompressedAssemblyDescriptor {
		i32 132904, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6222792; uint32_t buffer_offset
	}, ; 54: System.Net.HttpListener
	%struct.CompressedAssemblyDescriptor {
		i32 52560, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6355696; uint32_t buffer_offset
	}, ; 55: System.Net.NameResolution
	%struct.CompressedAssemblyDescriptor {
		i32 26624, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6408256; uint32_t buffer_offset
	}, ; 56: System.Net.NetworkInformation
	%struct.CompressedAssemblyDescriptor {
		i32 108840, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6434880; uint32_t buffer_offset
	}, ; 57: System.Net.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 120832, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6543720; uint32_t buffer_offset
	}, ; 58: System.Net.Quic
	%struct.CompressedAssemblyDescriptor {
		i32 161576, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6664552; uint32_t buffer_offset
	}, ; 59: System.Net.Requests
	%struct.CompressedAssemblyDescriptor {
		i32 255784, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6826128; uint32_t buffer_offset
	}, ; 60: System.Net.Security
	%struct.CompressedAssemblyDescriptor {
		i32 115712, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7081912; uint32_t buffer_offset
	}, ; 61: System.Net.Sockets
	%struct.CompressedAssemblyDescriptor {
		i32 16896, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7197624; uint32_t buffer_offset
	}, ; 62: System.Net.WebHeaderCollection
	%struct.CompressedAssemblyDescriptor {
		i32 23336, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7214520; uint32_t buffer_offset
	}, ; 63: System.Net.WebProxy
	%struct.CompressedAssemblyDescriptor {
		i32 51712, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7237856; uint32_t buffer_offset
	}, ; 64: System.Net.WebSockets
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7289568; uint32_t buffer_offset
	}, ; 65: System.Numerics.Vectors
	%struct.CompressedAssemblyDescriptor {
		i32 7168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7294688; uint32_t buffer_offset
	}, ; 66: System.ObjectModel
	%struct.CompressedAssemblyDescriptor {
		i32 105768, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7301856; uint32_t buffer_offset
	}, ; 67: System.Private.Uri
	%struct.CompressedAssemblyDescriptor {
		i32 153896, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7407624; uint32_t buffer_offset
	}, ; 68: System.Private.Xml.Linq
	%struct.CompressedAssemblyDescriptor {
		i32 1721856, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7561520; uint32_t buffer_offset
	}, ; 69: System.Private.Xml
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9283376; uint32_t buffer_offset
	}, ; 70: System.Reflection.Emit.ILGeneration
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9288496; uint32_t buffer_offset
	}, ; 71: System.Reflection.Emit.Lightweight
	%struct.CompressedAssemblyDescriptor {
		i32 103424, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9293616; uint32_t buffer_offset
	}, ; 72: System.Reflection.Metadata
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9397040; uint32_t buffer_offset
	}, ; 73: System.Reflection.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 7168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9402160; uint32_t buffer_offset
	}, ; 74: System.Resources.Writer
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9409328; uint32_t buffer_offset
	}, ; 75: System.Runtime.InteropServices.RuntimeInformation
	%struct.CompressedAssemblyDescriptor {
		i32 9728, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9414448; uint32_t buffer_offset
	}, ; 76: System.Runtime.InteropServices
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9424176; uint32_t buffer_offset
	}, ; 77: System.Runtime.Intrinsics
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9429296; uint32_t buffer_offset
	}, ; 78: System.Runtime.Loader
	%struct.CompressedAssemblyDescriptor {
		i32 145192, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9434416; uint32_t buffer_offset
	}, ; 79: System.Runtime.Numerics
	%struct.CompressedAssemblyDescriptor {
		i32 7168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9579608; uint32_t buffer_offset
	}, ; 80: System.Runtime.Serialization.Formatters
	%struct.CompressedAssemblyDescriptor {
		i32 20992, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9586776; uint32_t buffer_offset
	}, ; 81: System.Runtime
	%struct.CompressedAssemblyDescriptor {
		i32 55120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9607768; uint32_t buffer_offset
	}, ; 82: System.Security.Claims
	%struct.CompressedAssemblyDescriptor {
		i32 853288, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9662888; uint32_t buffer_offset
	}, ; 83: System.Security.Cryptography
	%struct.CompressedAssemblyDescriptor {
		i32 9216, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10516176; uint32_t buffer_offset
	}, ; 84: System.Security.Principal.Windows
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10525392; uint32_t buffer_offset
	}, ; 85: System.Text.Encoding.Extensions
	%struct.CompressedAssemblyDescriptor {
		i32 65872, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10530512; uint32_t buffer_offset
	}, ; 86: System.Text.Encodings.Web
	%struct.CompressedAssemblyDescriptor {
		i32 649000, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10596384; uint32_t buffer_offset
	}, ; 87: System.Text.Json
	%struct.CompressedAssemblyDescriptor {
		i32 384848, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11245384; uint32_t buffer_offset
	}, ; 88: System.Text.RegularExpressions
	%struct.CompressedAssemblyDescriptor {
		i32 66344, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11630232; uint32_t buffer_offset
	}, ; 89: System.Threading.Channels
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11696576; uint32_t buffer_offset
	}, ; 90: System.Threading.Thread
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11701696; uint32_t buffer_offset
	}, ; 91: System.Threading.ThreadPool
	%struct.CompressedAssemblyDescriptor {
		i32 12800, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11706816; uint32_t buffer_offset
	}, ; 92: System.Threading
	%struct.CompressedAssemblyDescriptor {
		i32 4608, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11719616; uint32_t buffer_offset
	}, ; 93: System.Xml.Linq
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11724224; uint32_t buffer_offset
	}, ; 94: System.Xml.ReaderWriter
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11729344; uint32_t buffer_offset
	}, ; 95: System.Xml.XDocument
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11734464; uint32_t buffer_offset
	}, ; 96: System
	%struct.CompressedAssemblyDescriptor {
		i32 6656, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11739584; uint32_t buffer_offset
	}, ; 97: netstandard
	%struct.CompressedAssemblyDescriptor {
		i32 2413568, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11746240; uint32_t buffer_offset
	}, ; 98: System.Private.CoreLib
	%struct.CompressedAssemblyDescriptor {
		i32 171008, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 14159808; uint32_t buffer_offset
	}, ; 99: Java.Interop
	%struct.CompressedAssemblyDescriptor {
		i32 22328, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 14330816; uint32_t buffer_offset
	}, ; 100: Mono.Android.Runtime
	%struct.CompressedAssemblyDescriptor {
		i32 1497088, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 14353144; uint32_t buffer_offset
	} ; 101: Mono.Android
], align 4

@uncompressed_assemblies_data_size = dso_local local_unnamed_addr constant i32 15850232, align 4

@uncompressed_assemblies_data_buffer = dso_local local_unnamed_addr global [15850232 x i8] zeroinitializer, align 1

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
