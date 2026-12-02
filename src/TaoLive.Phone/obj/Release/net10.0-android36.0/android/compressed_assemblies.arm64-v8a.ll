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
		i32 83456, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2045376; uint32_t buffer_offset
	}, ; 15: TaoLive.App
	%struct.CompressedAssemblyDescriptor {
		i32 45568, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2128832; uint32_t buffer_offset
	}, ; 16: TaoLive.Contracts
	%struct.CompressedAssemblyDescriptor {
		i32 103424, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2174400; uint32_t buffer_offset
	}, ; 17: TaoLive.Data
	%struct.CompressedAssemblyDescriptor {
		i32 18944, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2277824; uint32_t buffer_offset
	}, ; 18: TaoLive.Kernel.Android
	%struct.CompressedAssemblyDescriptor {
		i32 12288, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2296768; uint32_t buffer_offset
	}, ; 19: TaoLive.Playback
	%struct.CompressedAssemblyDescriptor {
		i32 18432, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2309056; uint32_t buffer_offset
	}, ; 20: TaoLive.Players
	%struct.CompressedAssemblyDescriptor {
		i32 71168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2327488; uint32_t buffer_offset
	}, ; 21: TaoLive.Services
	%struct.CompressedAssemblyDescriptor {
		i32 44032, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2398656; uint32_t buffer_offset
	}, ; 22: TaoLive.Session
	%struct.CompressedAssemblyDescriptor {
		i32 138752, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2442688; uint32_t buffer_offset
	}, ; 23: TaoLive.Shim
	%struct.CompressedAssemblyDescriptor {
		i32 204800, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2581440; uint32_t buffer_offset
	}, ; 24: TaoLive.Phone
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2786240; uint32_t buffer_offset
	}, ; 25: Microsoft.Win32.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 88872, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2791360; uint32_t buffer_offset
	}, ; 26: System.Collections.Concurrent
	%struct.CompressedAssemblyDescriptor {
		i32 18432, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2880232; uint32_t buffer_offset
	}, ; 27: System.Collections.Immutable
	%struct.CompressedAssemblyDescriptor {
		i32 47912, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2898664; uint32_t buffer_offset
	}, ; 28: System.Collections.NonGeneric
	%struct.CompressedAssemblyDescriptor {
		i32 47952, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2946576; uint32_t buffer_offset
	}, ; 29: System.Collections.Specialized
	%struct.CompressedAssemblyDescriptor {
		i32 112936, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2994528; uint32_t buffer_offset
	}, ; 30: System.Collections
	%struct.CompressedAssemblyDescriptor {
		i32 20480, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3107464; uint32_t buffer_offset
	}, ; 31: System.ComponentModel.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 316712, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3127944; uint32_t buffer_offset
	}, ; 32: System.ComponentModel.TypeConverter
	%struct.CompressedAssemblyDescriptor {
		i32 5632, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3444656; uint32_t buffer_offset
	}, ; 33: System.ComponentModel
	%struct.CompressedAssemblyDescriptor {
		i32 12288, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3450288; uint32_t buffer_offset
	}, ; 34: System.Console
	%struct.CompressedAssemblyDescriptor {
		i32 562176, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3462576; uint32_t buffer_offset
	}, ; 35: System.Data.Common
	%struct.CompressedAssemblyDescriptor {
		i32 202576, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4024752; uint32_t buffer_offset
	}, ; 36: System.Diagnostics.DiagnosticSource
	%struct.CompressedAssemblyDescriptor {
		i32 15360, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4227328; uint32_t buffer_offset
	}, ; 37: System.Diagnostics.FileVersionInfo
	%struct.CompressedAssemblyDescriptor {
		i32 129360, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4242688; uint32_t buffer_offset
	}, ; 38: System.Diagnostics.Process
	%struct.CompressedAssemblyDescriptor {
		i32 10240, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4372048; uint32_t buffer_offset
	}, ; 39: System.Diagnostics.TraceSource
	%struct.CompressedAssemblyDescriptor {
		i32 5632, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4382288; uint32_t buffer_offset
	}, ; 40: System.Diagnostics.Tracing
	%struct.CompressedAssemblyDescriptor {
		i32 40960, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4387920; uint32_t buffer_offset
	}, ; 41: System.Drawing.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4428880; uint32_t buffer_offset
	}, ; 42: System.Drawing
	%struct.CompressedAssemblyDescriptor {
		i32 66048, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4434000; uint32_t buffer_offset
	}, ; 43: System.Formats.Asn1
	%struct.CompressedAssemblyDescriptor {
		i32 22016, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4500048; uint32_t buffer_offset
	}, ; 44: System.IO.Compression.Brotli
	%struct.CompressedAssemblyDescriptor {
		i32 33280, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4522064; uint32_t buffer_offset
	}, ; 45: System.IO.Compression
	%struct.CompressedAssemblyDescriptor {
		i32 51496, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4555344; uint32_t buffer_offset
	}, ; 46: System.IO.FileSystem.DriveInfo
	%struct.CompressedAssemblyDescriptor {
		i32 26112, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4606840; uint32_t buffer_offset
	}, ; 47: System.IO.MemoryMappedFiles
	%struct.CompressedAssemblyDescriptor {
		i32 9728, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4632952; uint32_t buffer_offset
	}, ; 48: System.IO.Pipelines
	%struct.CompressedAssemblyDescriptor {
		i32 22528, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4642680; uint32_t buffer_offset
	}, ; 49: System.IO.Pipes
	%struct.CompressedAssemblyDescriptor {
		i32 354816, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4665208; uint32_t buffer_offset
	}, ; 50: System.Linq.Expressions
	%struct.CompressedAssemblyDescriptor {
		i32 201000, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5020024; uint32_t buffer_offset
	}, ; 51: System.Linq
	%struct.CompressedAssemblyDescriptor {
		i32 18944, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5221024; uint32_t buffer_offset
	}, ; 52: System.Memory
	%struct.CompressedAssemblyDescriptor {
		i32 681256, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5239968; uint32_t buffer_offset
	}, ; 53: System.Net.Http
	%struct.CompressedAssemblyDescriptor {
		i32 132904, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5921224; uint32_t buffer_offset
	}, ; 54: System.Net.HttpListener
	%struct.CompressedAssemblyDescriptor {
		i32 52560, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6054128; uint32_t buffer_offset
	}, ; 55: System.Net.NameResolution
	%struct.CompressedAssemblyDescriptor {
		i32 26624, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6106688; uint32_t buffer_offset
	}, ; 56: System.Net.NetworkInformation
	%struct.CompressedAssemblyDescriptor {
		i32 108840, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6133312; uint32_t buffer_offset
	}, ; 57: System.Net.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 120832, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6242152; uint32_t buffer_offset
	}, ; 58: System.Net.Quic
	%struct.CompressedAssemblyDescriptor {
		i32 161576, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6362984; uint32_t buffer_offset
	}, ; 59: System.Net.Requests
	%struct.CompressedAssemblyDescriptor {
		i32 255784, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6524560; uint32_t buffer_offset
	}, ; 60: System.Net.Security
	%struct.CompressedAssemblyDescriptor {
		i32 114176, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6780344; uint32_t buffer_offset
	}, ; 61: System.Net.Sockets
	%struct.CompressedAssemblyDescriptor {
		i32 16896, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6894520; uint32_t buffer_offset
	}, ; 62: System.Net.WebHeaderCollection
	%struct.CompressedAssemblyDescriptor {
		i32 23336, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6911416; uint32_t buffer_offset
	}, ; 63: System.Net.WebProxy
	%struct.CompressedAssemblyDescriptor {
		i32 51712, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6934752; uint32_t buffer_offset
	}, ; 64: System.Net.WebSockets
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6986464; uint32_t buffer_offset
	}, ; 65: System.Numerics.Vectors
	%struct.CompressedAssemblyDescriptor {
		i32 7168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6991584; uint32_t buffer_offset
	}, ; 66: System.ObjectModel
	%struct.CompressedAssemblyDescriptor {
		i32 105768, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6998752; uint32_t buffer_offset
	}, ; 67: System.Private.Uri
	%struct.CompressedAssemblyDescriptor {
		i32 153896, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7104520; uint32_t buffer_offset
	}, ; 68: System.Private.Xml.Linq
	%struct.CompressedAssemblyDescriptor {
		i32 1721856, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7258416; uint32_t buffer_offset
	}, ; 69: System.Private.Xml
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 8980272; uint32_t buffer_offset
	}, ; 70: System.Reflection.Emit.ILGeneration
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 8985392; uint32_t buffer_offset
	}, ; 71: System.Reflection.Emit.Lightweight
	%struct.CompressedAssemblyDescriptor {
		i32 103424, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 8990512; uint32_t buffer_offset
	}, ; 72: System.Reflection.Metadata
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9093936; uint32_t buffer_offset
	}, ; 73: System.Reflection.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 7168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9099056; uint32_t buffer_offset
	}, ; 74: System.Resources.Writer
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9106224; uint32_t buffer_offset
	}, ; 75: System.Runtime.InteropServices.RuntimeInformation
	%struct.CompressedAssemblyDescriptor {
		i32 9728, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9111344; uint32_t buffer_offset
	}, ; 76: System.Runtime.InteropServices
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9121072; uint32_t buffer_offset
	}, ; 77: System.Runtime.Intrinsics
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9126192; uint32_t buffer_offset
	}, ; 78: System.Runtime.Loader
	%struct.CompressedAssemblyDescriptor {
		i32 145192, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9131312; uint32_t buffer_offset
	}, ; 79: System.Runtime.Numerics
	%struct.CompressedAssemblyDescriptor {
		i32 7168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9276504; uint32_t buffer_offset
	}, ; 80: System.Runtime.Serialization.Formatters
	%struct.CompressedAssemblyDescriptor {
		i32 20992, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9283672; uint32_t buffer_offset
	}, ; 81: System.Runtime
	%struct.CompressedAssemblyDescriptor {
		i32 55120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9304664; uint32_t buffer_offset
	}, ; 82: System.Security.Claims
	%struct.CompressedAssemblyDescriptor {
		i32 853288, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9359784; uint32_t buffer_offset
	}, ; 83: System.Security.Cryptography
	%struct.CompressedAssemblyDescriptor {
		i32 9216, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10213072; uint32_t buffer_offset
	}, ; 84: System.Security.Principal.Windows
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10222288; uint32_t buffer_offset
	}, ; 85: System.Text.Encoding.Extensions
	%struct.CompressedAssemblyDescriptor {
		i32 65872, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10227408; uint32_t buffer_offset
	}, ; 86: System.Text.Encodings.Web
	%struct.CompressedAssemblyDescriptor {
		i32 649000, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10293280; uint32_t buffer_offset
	}, ; 87: System.Text.Json
	%struct.CompressedAssemblyDescriptor {
		i32 384848, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10942280; uint32_t buffer_offset
	}, ; 88: System.Text.RegularExpressions
	%struct.CompressedAssemblyDescriptor {
		i32 66344, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11327128; uint32_t buffer_offset
	}, ; 89: System.Threading.Channels
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11393472; uint32_t buffer_offset
	}, ; 90: System.Threading.Thread
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11398592; uint32_t buffer_offset
	}, ; 91: System.Threading.ThreadPool
	%struct.CompressedAssemblyDescriptor {
		i32 12800, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11403712; uint32_t buffer_offset
	}, ; 92: System.Threading
	%struct.CompressedAssemblyDescriptor {
		i32 4608, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11416512; uint32_t buffer_offset
	}, ; 93: System.Xml.Linq
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11421120; uint32_t buffer_offset
	}, ; 94: System.Xml.ReaderWriter
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11426240; uint32_t buffer_offset
	}, ; 95: System.Xml.XDocument
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11431360; uint32_t buffer_offset
	}, ; 96: System
	%struct.CompressedAssemblyDescriptor {
		i32 6656, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11436480; uint32_t buffer_offset
	}, ; 97: netstandard
	%struct.CompressedAssemblyDescriptor {
		i32 2411520, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11443136; uint32_t buffer_offset
	}, ; 98: System.Private.CoreLib
	%struct.CompressedAssemblyDescriptor {
		i32 171008, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 13854656; uint32_t buffer_offset
	}, ; 99: Java.Interop
	%struct.CompressedAssemblyDescriptor {
		i32 22328, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 14025664; uint32_t buffer_offset
	}, ; 100: Mono.Android.Runtime
	%struct.CompressedAssemblyDescriptor {
		i32 1460736, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 14047992; uint32_t buffer_offset
	} ; 101: Mono.Android
], align 4

@uncompressed_assemblies_data_size = dso_local local_unnamed_addr constant i32 15508728, align 4

@uncompressed_assemblies_data_buffer = dso_local local_unnamed_addr global [15508728 x i8] zeroinitializer, align 1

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
