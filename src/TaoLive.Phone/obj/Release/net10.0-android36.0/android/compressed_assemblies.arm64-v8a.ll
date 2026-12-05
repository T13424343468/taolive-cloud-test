; ModuleID = 'compressed_assemblies.arm64-v8a.ll'
source_filename = "compressed_assemblies.arm64-v8a.ll"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128"
target triple = "aarch64-unknown-linux-android21"

%struct.CompressedAssemblyDescriptor = type {
	i32, ; uint32_t uncompressed_file_size
	i1, ; bool loaded
	i32 ; uint32_t buffer_offset
}

@compressed_assembly_count = dso_local local_unnamed_addr constant i32 105, align 4

@compressed_assembly_descriptors = dso_local local_unnamed_addr global [105 x %struct.CompressedAssemblyDescriptor] [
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
		i32 579072, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 339488; uint32_t buffer_offset
	}, ; 8: Xamarin.AndroidX.Media3.Common
	%struct.CompressedAssemblyDescriptor {
		i32 59904, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 918560; uint32_t buffer_offset
	}, ; 9: Xamarin.AndroidX.Media3.DataSource
	%struct.CompressedAssemblyDescriptor {
		i32 27136, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 978464; uint32_t buffer_offset
	}, ; 10: Xamarin.AndroidX.Media3.Decoder
	%struct.CompressedAssemblyDescriptor {
		i32 1069568, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 1005600; uint32_t buffer_offset
	}, ; 11: Xamarin.AndroidX.Media3.ExoPlayer
	%struct.CompressedAssemblyDescriptor {
		i32 74240, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2075168; uint32_t buffer_offset
	}, ; 12: Xamarin.AndroidX.Media3.Extractor
	%struct.CompressedAssemblyDescriptor {
		i32 87552, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2149408; uint32_t buffer_offset
	}, ; 13: Xamarin.Google.Guava
	%struct.CompressedAssemblyDescriptor {
		i32 22944, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2236960; uint32_t buffer_offset
	}, ; 14: Xamarin.Google.Guava.ListenableFuture
	%struct.CompressedAssemblyDescriptor {
		i32 57344, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2259904; uint32_t buffer_offset
	}, ; 15: TaoAi.Core
	%struct.CompressedAssemblyDescriptor {
		i32 17920, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2317248; uint32_t buffer_offset
	}, ; 16: TaoAi
	%struct.CompressedAssemblyDescriptor {
		i32 62976, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2335168; uint32_t buffer_offset
	}, ; 17: TaoAura.Video
	%struct.CompressedAssemblyDescriptor {
		i32 461312, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2398144; uint32_t buffer_offset
	}, ; 18: TaoLive.App
	%struct.CompressedAssemblyDescriptor {
		i32 48640, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2859456; uint32_t buffer_offset
	}, ; 19: TaoLive.Contracts
	%struct.CompressedAssemblyDescriptor {
		i32 113664, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 2908096; uint32_t buffer_offset
	}, ; 20: TaoLive.Data
	%struct.CompressedAssemblyDescriptor {
		i32 33792, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3021760; uint32_t buffer_offset
	}, ; 21: TaoLive.Kernel.Android
	%struct.CompressedAssemblyDescriptor {
		i32 14848, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3055552; uint32_t buffer_offset
	}, ; 22: TaoLive.Playback
	%struct.CompressedAssemblyDescriptor {
		i32 18432, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3070400; uint32_t buffer_offset
	}, ; 23: TaoLive.Players
	%struct.CompressedAssemblyDescriptor {
		i32 87040, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3088832; uint32_t buffer_offset
	}, ; 24: TaoLive.Services
	%struct.CompressedAssemblyDescriptor {
		i32 135680, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3175872; uint32_t buffer_offset
	}, ; 25: TaoLive.Session
	%struct.CompressedAssemblyDescriptor {
		i32 144384, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3311552; uint32_t buffer_offset
	}, ; 26: TaoLive.Shim
	%struct.CompressedAssemblyDescriptor {
		i32 271360, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3455936; uint32_t buffer_offset
	}, ; 27: TaoLive.Phone
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3727296; uint32_t buffer_offset
	}, ; 28: Microsoft.Win32.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 88872, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3732416; uint32_t buffer_offset
	}, ; 29: System.Collections.Concurrent
	%struct.CompressedAssemblyDescriptor {
		i32 18432, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3821288; uint32_t buffer_offset
	}, ; 30: System.Collections.Immutable
	%struct.CompressedAssemblyDescriptor {
		i32 47912, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3839720; uint32_t buffer_offset
	}, ; 31: System.Collections.NonGeneric
	%struct.CompressedAssemblyDescriptor {
		i32 47952, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3887632; uint32_t buffer_offset
	}, ; 32: System.Collections.Specialized
	%struct.CompressedAssemblyDescriptor {
		i32 112936, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 3935584; uint32_t buffer_offset
	}, ; 33: System.Collections
	%struct.CompressedAssemblyDescriptor {
		i32 20480, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4048520; uint32_t buffer_offset
	}, ; 34: System.ComponentModel.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 316712, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4069000; uint32_t buffer_offset
	}, ; 35: System.ComponentModel.TypeConverter
	%struct.CompressedAssemblyDescriptor {
		i32 5632, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4385712; uint32_t buffer_offset
	}, ; 36: System.ComponentModel
	%struct.CompressedAssemblyDescriptor {
		i32 12288, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4391344; uint32_t buffer_offset
	}, ; 37: System.Console
	%struct.CompressedAssemblyDescriptor {
		i32 562176, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4403632; uint32_t buffer_offset
	}, ; 38: System.Data.Common
	%struct.CompressedAssemblyDescriptor {
		i32 202576, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 4965808; uint32_t buffer_offset
	}, ; 39: System.Diagnostics.DiagnosticSource
	%struct.CompressedAssemblyDescriptor {
		i32 15360, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5168384; uint32_t buffer_offset
	}, ; 40: System.Diagnostics.FileVersionInfo
	%struct.CompressedAssemblyDescriptor {
		i32 129360, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5183744; uint32_t buffer_offset
	}, ; 41: System.Diagnostics.Process
	%struct.CompressedAssemblyDescriptor {
		i32 10240, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5313104; uint32_t buffer_offset
	}, ; 42: System.Diagnostics.TraceSource
	%struct.CompressedAssemblyDescriptor {
		i32 5632, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5323344; uint32_t buffer_offset
	}, ; 43: System.Diagnostics.Tracing
	%struct.CompressedAssemblyDescriptor {
		i32 40960, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5328976; uint32_t buffer_offset
	}, ; 44: System.Drawing.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5369936; uint32_t buffer_offset
	}, ; 45: System.Drawing
	%struct.CompressedAssemblyDescriptor {
		i32 66048, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5375056; uint32_t buffer_offset
	}, ; 46: System.Formats.Asn1
	%struct.CompressedAssemblyDescriptor {
		i32 22016, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5441104; uint32_t buffer_offset
	}, ; 47: System.IO.Compression.Brotli
	%struct.CompressedAssemblyDescriptor {
		i32 33280, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5463120; uint32_t buffer_offset
	}, ; 48: System.IO.Compression
	%struct.CompressedAssemblyDescriptor {
		i32 51496, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5496400; uint32_t buffer_offset
	}, ; 49: System.IO.FileSystem.DriveInfo
	%struct.CompressedAssemblyDescriptor {
		i32 26112, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5547896; uint32_t buffer_offset
	}, ; 50: System.IO.MemoryMappedFiles
	%struct.CompressedAssemblyDescriptor {
		i32 9728, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5574008; uint32_t buffer_offset
	}, ; 51: System.IO.Pipelines
	%struct.CompressedAssemblyDescriptor {
		i32 22528, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5583736; uint32_t buffer_offset
	}, ; 52: System.IO.Pipes
	%struct.CompressedAssemblyDescriptor {
		i32 354816, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5606264; uint32_t buffer_offset
	}, ; 53: System.Linq.Expressions
	%struct.CompressedAssemblyDescriptor {
		i32 201000, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 5961080; uint32_t buffer_offset
	}, ; 54: System.Linq
	%struct.CompressedAssemblyDescriptor {
		i32 18944, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6162080; uint32_t buffer_offset
	}, ; 55: System.Memory
	%struct.CompressedAssemblyDescriptor {
		i32 681256, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6181024; uint32_t buffer_offset
	}, ; 56: System.Net.Http
	%struct.CompressedAssemblyDescriptor {
		i32 132904, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6862280; uint32_t buffer_offset
	}, ; 57: System.Net.HttpListener
	%struct.CompressedAssemblyDescriptor {
		i32 52560, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 6995184; uint32_t buffer_offset
	}, ; 58: System.Net.NameResolution
	%struct.CompressedAssemblyDescriptor {
		i32 26624, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7047744; uint32_t buffer_offset
	}, ; 59: System.Net.NetworkInformation
	%struct.CompressedAssemblyDescriptor {
		i32 108840, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7074368; uint32_t buffer_offset
	}, ; 60: System.Net.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 120832, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7183208; uint32_t buffer_offset
	}, ; 61: System.Net.Quic
	%struct.CompressedAssemblyDescriptor {
		i32 161576, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7304040; uint32_t buffer_offset
	}, ; 62: System.Net.Requests
	%struct.CompressedAssemblyDescriptor {
		i32 255784, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7465616; uint32_t buffer_offset
	}, ; 63: System.Net.Security
	%struct.CompressedAssemblyDescriptor {
		i32 115712, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7721400; uint32_t buffer_offset
	}, ; 64: System.Net.Sockets
	%struct.CompressedAssemblyDescriptor {
		i32 16896, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7837112; uint32_t buffer_offset
	}, ; 65: System.Net.WebHeaderCollection
	%struct.CompressedAssemblyDescriptor {
		i32 23336, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7854008; uint32_t buffer_offset
	}, ; 66: System.Net.WebProxy
	%struct.CompressedAssemblyDescriptor {
		i32 51712, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7877344; uint32_t buffer_offset
	}, ; 67: System.Net.WebSockets
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7929056; uint32_t buffer_offset
	}, ; 68: System.Numerics.Vectors
	%struct.CompressedAssemblyDescriptor {
		i32 7168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7934176; uint32_t buffer_offset
	}, ; 69: System.ObjectModel
	%struct.CompressedAssemblyDescriptor {
		i32 105768, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 7941344; uint32_t buffer_offset
	}, ; 70: System.Private.Uri
	%struct.CompressedAssemblyDescriptor {
		i32 153896, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 8047112; uint32_t buffer_offset
	}, ; 71: System.Private.Xml.Linq
	%struct.CompressedAssemblyDescriptor {
		i32 1721856, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 8201008; uint32_t buffer_offset
	}, ; 72: System.Private.Xml
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9922864; uint32_t buffer_offset
	}, ; 73: System.Reflection.Emit.ILGeneration
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9927984; uint32_t buffer_offset
	}, ; 74: System.Reflection.Emit.Lightweight
	%struct.CompressedAssemblyDescriptor {
		i32 103424, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 9933104; uint32_t buffer_offset
	}, ; 75: System.Reflection.Metadata
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10036528; uint32_t buffer_offset
	}, ; 76: System.Reflection.Primitives
	%struct.CompressedAssemblyDescriptor {
		i32 7168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10041648; uint32_t buffer_offset
	}, ; 77: System.Resources.Writer
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10048816; uint32_t buffer_offset
	}, ; 78: System.Runtime.InteropServices.RuntimeInformation
	%struct.CompressedAssemblyDescriptor {
		i32 9728, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10053936; uint32_t buffer_offset
	}, ; 79: System.Runtime.InteropServices
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10063664; uint32_t buffer_offset
	}, ; 80: System.Runtime.Intrinsics
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10068784; uint32_t buffer_offset
	}, ; 81: System.Runtime.Loader
	%struct.CompressedAssemblyDescriptor {
		i32 145192, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10073904; uint32_t buffer_offset
	}, ; 82: System.Runtime.Numerics
	%struct.CompressedAssemblyDescriptor {
		i32 7168, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10219096; uint32_t buffer_offset
	}, ; 83: System.Runtime.Serialization.Formatters
	%struct.CompressedAssemblyDescriptor {
		i32 20992, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10226264; uint32_t buffer_offset
	}, ; 84: System.Runtime
	%struct.CompressedAssemblyDescriptor {
		i32 55120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10247256; uint32_t buffer_offset
	}, ; 85: System.Security.Claims
	%struct.CompressedAssemblyDescriptor {
		i32 853288, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 10302376; uint32_t buffer_offset
	}, ; 86: System.Security.Cryptography
	%struct.CompressedAssemblyDescriptor {
		i32 9216, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11155664; uint32_t buffer_offset
	}, ; 87: System.Security.Principal.Windows
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11164880; uint32_t buffer_offset
	}, ; 88: System.Text.Encoding.Extensions
	%struct.CompressedAssemblyDescriptor {
		i32 65872, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11170000; uint32_t buffer_offset
	}, ; 89: System.Text.Encodings.Web
	%struct.CompressedAssemblyDescriptor {
		i32 649000, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11235872; uint32_t buffer_offset
	}, ; 90: System.Text.Json
	%struct.CompressedAssemblyDescriptor {
		i32 384848, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 11884872; uint32_t buffer_offset
	}, ; 91: System.Text.RegularExpressions
	%struct.CompressedAssemblyDescriptor {
		i32 66344, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 12269720; uint32_t buffer_offset
	}, ; 92: System.Threading.Channels
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 12336064; uint32_t buffer_offset
	}, ; 93: System.Threading.Thread
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 12341184; uint32_t buffer_offset
	}, ; 94: System.Threading.ThreadPool
	%struct.CompressedAssemblyDescriptor {
		i32 12800, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 12346304; uint32_t buffer_offset
	}, ; 95: System.Threading
	%struct.CompressedAssemblyDescriptor {
		i32 4608, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 12359104; uint32_t buffer_offset
	}, ; 96: System.Xml.Linq
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 12363712; uint32_t buffer_offset
	}, ; 97: System.Xml.ReaderWriter
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 12368832; uint32_t buffer_offset
	}, ; 98: System.Xml.XDocument
	%struct.CompressedAssemblyDescriptor {
		i32 5120, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 12373952; uint32_t buffer_offset
	}, ; 99: System
	%struct.CompressedAssemblyDescriptor {
		i32 6656, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 12379072; uint32_t buffer_offset
	}, ; 100: netstandard
	%struct.CompressedAssemblyDescriptor {
		i32 2415616, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 12385728; uint32_t buffer_offset
	}, ; 101: System.Private.CoreLib
	%struct.CompressedAssemblyDescriptor {
		i32 171520, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 14801344; uint32_t buffer_offset
	}, ; 102: Java.Interop
	%struct.CompressedAssemblyDescriptor {
		i32 22328, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 14972864; uint32_t buffer_offset
	}, ; 103: Mono.Android.Runtime
	%struct.CompressedAssemblyDescriptor {
		i32 1558528, ; uint32_t uncompressed_file_size
		i1 false, ; bool loaded
		i32 14995192; uint32_t buffer_offset
	} ; 104: Mono.Android
], align 4

@uncompressed_assemblies_data_size = dso_local local_unnamed_addr constant i32 16553720, align 4

@uncompressed_assemblies_data_buffer = dso_local local_unnamed_addr global [16553720 x i8] zeroinitializer, align 1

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
