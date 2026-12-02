; ModuleID = 'compressed_assemblies.armeabi-v7a.ll'
source_filename = "compressed_assemblies.armeabi-v7a.ll"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-android21"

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
		i32 84992, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2045376; uint32_t buffer_offset
	}, ; 15: TaoLive.App
	%struct.CompressedAssemblyDescriptor {
		i32 45568, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2130368; uint32_t buffer_offset
	}, ; 16: TaoLive.Contracts
	%struct.CompressedAssemblyDescriptor {
		i32 103424, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2175936; uint32_t buffer_offset
	}, ; 17: TaoLive.Data
	%struct.CompressedAssemblyDescriptor {
		i32 18944, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2279360; uint32_t buffer_offset
	}, ; 18: TaoLive.Kernel.Android
	%struct.CompressedAssemblyDescriptor {
		i32 12288, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2298304; uint32_t buffer_offset
	}, ; 19: TaoLive.Playback
	%struct.CompressedAssemblyDescriptor {
		i32 18432, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2310592; uint32_t buffer_offset
	}, ; 20: TaoLive.Players
	%struct.CompressedAssemblyDescriptor {
		i32 71168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2329024; uint32_t buffer_offset
	}, ; 21: TaoLive.Services
	%struct.CompressedAssemblyDescriptor {
		i32 45568, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2400192; uint32_t buffer_offset
	}, ; 22: TaoLive.Session
	%struct.CompressedAssemblyDescriptor {
		i32 138752, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2445760; uint32_t buffer_offset
	}, ; 23: TaoLive.Shim
	%struct.CompressedAssemblyDescriptor {
		i32 135680, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2584512; uint32_t buffer_offset
	}, ; 24: TaoLive.Tv
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2720192; uint32_t buffer_offset
	}, ; 25: Microsoft.Win32.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 88912, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2725312; uint32_t buffer_offset
	}, ; 26: System.Collections.Concurrent
	%struct.CompressedAssemblyDescriptor {
		i32 18432, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2814224; uint32_t buffer_offset
	}, ; 27: System.Collections.Immutable
	%struct.CompressedAssemblyDescriptor {
		i32 47912, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2832656; uint32_t buffer_offset
	}, ; 28: System.Collections.NonGeneric
	%struct.CompressedAssemblyDescriptor {
		i32 47952, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2880568; uint32_t buffer_offset
	}, ; 29: System.Collections.Specialized
	%struct.CompressedAssemblyDescriptor {
		i32 112936, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2928520; uint32_t buffer_offset
	}, ; 30: System.Collections
	%struct.CompressedAssemblyDescriptor {
		i32 20480, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3041456; uint32_t buffer_offset
	}, ; 31: System.ComponentModel.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 316752, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3061936; uint32_t buffer_offset
	}, ; 32: System.ComponentModel.TypeConverter
	%struct.CompressedAssemblyDescriptor {
		i32 5632, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3378688; uint32_t buffer_offset
	}, ; 33: System.ComponentModel
	%struct.CompressedAssemblyDescriptor {
		i32 12288, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3384320; uint32_t buffer_offset
	}, ; 34: System.Console
	%struct.CompressedAssemblyDescriptor {
		i32 562176, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3396608; uint32_t buffer_offset
	}, ; 35: System.Data.Common
	%struct.CompressedAssemblyDescriptor {
		i32 202576, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3958784; uint32_t buffer_offset
	}, ; 36: System.Diagnostics.DiagnosticSource
	%struct.CompressedAssemblyDescriptor {
		i32 15360, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4161360; uint32_t buffer_offset
	}, ; 37: System.Diagnostics.FileVersionInfo
	%struct.CompressedAssemblyDescriptor {
		i32 129320, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4176720; uint32_t buffer_offset
	}, ; 38: System.Diagnostics.Process
	%struct.CompressedAssemblyDescriptor {
		i32 10240, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4306040; uint32_t buffer_offset
	}, ; 39: System.Diagnostics.TraceSource
	%struct.CompressedAssemblyDescriptor {
		i32 5632, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4316280; uint32_t buffer_offset
	}, ; 40: System.Diagnostics.Tracing
	%struct.CompressedAssemblyDescriptor {
		i32 40960, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4321912; uint32_t buffer_offset
	}, ; 41: System.Drawing.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4362872; uint32_t buffer_offset
	}, ; 42: System.Drawing
	%struct.CompressedAssemblyDescriptor {
		i32 66048, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4367992; uint32_t buffer_offset
	}, ; 43: System.Formats.Asn1
	%struct.CompressedAssemblyDescriptor {
		i32 22016, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4434040; uint32_t buffer_offset
	}, ; 44: System.IO.Compression.Brotli
	%struct.CompressedAssemblyDescriptor {
		i32 33280, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4456056; uint32_t buffer_offset
	}, ; 45: System.IO.Compression
	%struct.CompressedAssemblyDescriptor {
		i32 51496, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4489336; uint32_t buffer_offset
	}, ; 46: System.IO.FileSystem.DriveInfo
	%struct.CompressedAssemblyDescriptor {
		i32 26112, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4540832; uint32_t buffer_offset
	}, ; 47: System.IO.MemoryMappedFiles
	%struct.CompressedAssemblyDescriptor {
		i32 9728, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4566944; uint32_t buffer_offset
	}, ; 48: System.IO.Pipelines
	%struct.CompressedAssemblyDescriptor {
		i32 22528, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4576672; uint32_t buffer_offset
	}, ; 49: System.IO.Pipes
	%struct.CompressedAssemblyDescriptor {
		i32 354816, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4599200; uint32_t buffer_offset
	}, ; 50: System.Linq.Expressions
	%struct.CompressedAssemblyDescriptor {
		i32 201000, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4954016; uint32_t buffer_offset
	}, ; 51: System.Linq
	%struct.CompressedAssemblyDescriptor {
		i32 18944, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5155016; uint32_t buffer_offset
	}, ; 52: System.Memory
	%struct.CompressedAssemblyDescriptor {
		i32 681256, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5173960; uint32_t buffer_offset
	}, ; 53: System.Net.Http
	%struct.CompressedAssemblyDescriptor {
		i32 132904, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5855216; uint32_t buffer_offset
	}, ; 54: System.Net.HttpListener
	%struct.CompressedAssemblyDescriptor {
		i32 52560, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5988120; uint32_t buffer_offset
	}, ; 55: System.Net.NameResolution
	%struct.CompressedAssemblyDescriptor {
		i32 26624, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6040680; uint32_t buffer_offset
	}, ; 56: System.Net.NetworkInformation
	%struct.CompressedAssemblyDescriptor {
		i32 108840, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6067304; uint32_t buffer_offset
	}, ; 57: System.Net.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 120832, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6176144; uint32_t buffer_offset
	}, ; 58: System.Net.Quic
	%struct.CompressedAssemblyDescriptor {
		i32 161576, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6296976; uint32_t buffer_offset
	}, ; 59: System.Net.Requests
	%struct.CompressedAssemblyDescriptor {
		i32 255784, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6458552; uint32_t buffer_offset
	}, ; 60: System.Net.Security
	%struct.CompressedAssemblyDescriptor {
		i32 114176, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6714336; uint32_t buffer_offset
	}, ; 61: System.Net.Sockets
	%struct.CompressedAssemblyDescriptor {
		i32 16896, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6828512; uint32_t buffer_offset
	}, ; 62: System.Net.WebHeaderCollection
	%struct.CompressedAssemblyDescriptor {
		i32 23376, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6845408; uint32_t buffer_offset
	}, ; 63: System.Net.WebProxy
	%struct.CompressedAssemblyDescriptor {
		i32 51712, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6868784; uint32_t buffer_offset
	}, ; 64: System.Net.WebSockets
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6920496; uint32_t buffer_offset
	}, ; 65: System.Numerics.Vectors
	%struct.CompressedAssemblyDescriptor {
		i32 7168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6925616; uint32_t buffer_offset
	}, ; 66: System.ObjectModel
	%struct.CompressedAssemblyDescriptor {
		i32 105768, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6932784; uint32_t buffer_offset
	}, ; 67: System.Private.Uri
	%struct.CompressedAssemblyDescriptor {
		i32 153896, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7038552; uint32_t buffer_offset
	}, ; 68: System.Private.Xml.Linq
	%struct.CompressedAssemblyDescriptor {
		i32 1721856, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7192448; uint32_t buffer_offset
	}, ; 69: System.Private.Xml
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 8914304; uint32_t buffer_offset
	}, ; 70: System.Reflection.Emit.ILGeneration
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 8919424; uint32_t buffer_offset
	}, ; 71: System.Reflection.Emit.Lightweight
	%struct.CompressedAssemblyDescriptor {
		i32 103424, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 8924544; uint32_t buffer_offset
	}, ; 72: System.Reflection.Metadata
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9027968; uint32_t buffer_offset
	}, ; 73: System.Reflection.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 7168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9033088; uint32_t buffer_offset
	}, ; 74: System.Resources.Writer
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9040256; uint32_t buffer_offset
	}, ; 75: System.Runtime.InteropServices.RuntimeInformation
	%struct.CompressedAssemblyDescriptor {
		i32 9728, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9045376; uint32_t buffer_offset
	}, ; 76: System.Runtime.InteropServices
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9055104; uint32_t buffer_offset
	}, ; 77: System.Runtime.Intrinsics
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9060224; uint32_t buffer_offset
	}, ; 78: System.Runtime.Loader
	%struct.CompressedAssemblyDescriptor {
		i32 145232, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9065344; uint32_t buffer_offset
	}, ; 79: System.Runtime.Numerics
	%struct.CompressedAssemblyDescriptor {
		i32 7168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9210576; uint32_t buffer_offset
	}, ; 80: System.Runtime.Serialization.Formatters
	%struct.CompressedAssemblyDescriptor {
		i32 20992, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9217744; uint32_t buffer_offset
	}, ; 81: System.Runtime
	%struct.CompressedAssemblyDescriptor {
		i32 55120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9238736; uint32_t buffer_offset
	}, ; 82: System.Security.Claims
	%struct.CompressedAssemblyDescriptor {
		i32 853288, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9293856; uint32_t buffer_offset
	}, ; 83: System.Security.Cryptography
	%struct.CompressedAssemblyDescriptor {
		i32 9216, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10147144; uint32_t buffer_offset
	}, ; 84: System.Security.Principal.Windows
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10156360; uint32_t buffer_offset
	}, ; 85: System.Text.Encoding.Extensions
	%struct.CompressedAssemblyDescriptor {
		i32 65872, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10161480; uint32_t buffer_offset
	}, ; 86: System.Text.Encodings.Web
	%struct.CompressedAssemblyDescriptor {
		i32 649000, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10227352; uint32_t buffer_offset
	}, ; 87: System.Text.Json
	%struct.CompressedAssemblyDescriptor {
		i32 384848, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10876352; uint32_t buffer_offset
	}, ; 88: System.Text.RegularExpressions
	%struct.CompressedAssemblyDescriptor {
		i32 66344, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11261200; uint32_t buffer_offset
	}, ; 89: System.Threading.Channels
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11327544; uint32_t buffer_offset
	}, ; 90: System.Threading.Thread
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11332664; uint32_t buffer_offset
	}, ; 91: System.Threading.ThreadPool
	%struct.CompressedAssemblyDescriptor {
		i32 12800, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11337784; uint32_t buffer_offset
	}, ; 92: System.Threading
	%struct.CompressedAssemblyDescriptor {
		i32 4608, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11350584; uint32_t buffer_offset
	}, ; 93: System.Xml.Linq
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11355192; uint32_t buffer_offset
	}, ; 94: System.Xml.ReaderWriter
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11360312; uint32_t buffer_offset
	}, ; 95: System.Xml.XDocument
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11365432; uint32_t buffer_offset
	}, ; 96: System
	%struct.CompressedAssemblyDescriptor {
		i32 6656, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11370552; uint32_t buffer_offset
	}, ; 97: netstandard
	%struct.CompressedAssemblyDescriptor {
		i32 2366464, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11377208; uint32_t buffer_offset
	}, ; 98: System.Private.CoreLib
	%struct.CompressedAssemblyDescriptor {
		i32 169984, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 13743672; uint32_t buffer_offset
	}, ; 99: Java.Interop
	%struct.CompressedAssemblyDescriptor {
		i32 22328, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 13913656; uint32_t buffer_offset
	}, ; 100: Mono.Android.Runtime
	%struct.CompressedAssemblyDescriptor {
		i32 1131008, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 13935984; uint32_t buffer_offset
	} ; 101: Mono.Android
], align 4

@uncompressed_assemblies_data_size = dso_local local_unnamed_addr constant i32 15066992, align 4

@uncompressed_assemblies_data_buffer = dso_local local_unnamed_addr global [15066992 x i8] zeroinitializer, align 1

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
