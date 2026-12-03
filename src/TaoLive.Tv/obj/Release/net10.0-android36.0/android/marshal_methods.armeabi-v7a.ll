; ModuleID = 'marshal_methods.armeabi-v7a.ll'
source_filename = "marshal_methods.armeabi-v7a.ll"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [102 x ptr] zeroinitializer, align 4

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [306 x i32] [
	i32 u0x0027eb9e, ; 0: System.Net.NetworkInformation.dll => 56
	i32 u0x00345a11, ; 1: lib_System.Net.Requests.dll.so => 59
	i32 u0x009b21bb, ; 2: System.Net.NameResolution.dll => 55
	i32 u0x00efe298, ; 3: System.Runtime.Intrinsics.dll => 77
	i32 u0x0119bc86, ; 4: lib_Microsoft.Extensions.DependencyInjection.Abstractions.dll.so => 3
	i32 u0x01aa4d71, ; 5: TaoLive.Kernel.Android => 18
	i32 u0x0211b5dc, ; 6: Xamarin.Google.Guava.ListenableFuture.dll => 14
	i32 u0x02139ac3, ; 7: System.IO.FileSystem.DriveInfo => 46
	i32 u0x025a8054, ; 8: System.Net.WebSockets.dll => 64
	i32 u0x028aa24d, ; 9: System.Threading.Thread => 90
	i32 u0x02d3d52d, ; 10: TaoLive.Services => 21
	i32 u0x048d6599, ; 11: TaoLive.Contracts.dll => 16
	i32 u0x056606a6, ; 12: lib_System.Collections.NonGeneric.dll.so => 28
	i32 u0x06e4e181, ; 13: lib_Xamarin.Google.Guava.ListenableFuture.dll.so => 14
	i32 u0x06ffddbc, ; 14: System.Runtime.InteropServices => 76
	i32 u0x074aea82, ; 15: System.Threading.Channels.dll => 89
	i32 u0x077fad6c, ; 16: lib_TaoLive.Playback.dll.so => 19
	i32 u0x0881c32f, ; 17: System.Net.WebHeaderCollection => 62
	i32 u0x0c38ff48, ; 18: System.ComponentModel => 33
	i32 u0x0eb2f8c5, ; 19: System.Reflection.Emit.Lightweight => 71
	i32 u0x136bf828, ; 20: lib_System.Runtime.dll.so => 81
	i32 u0x14afd810, ; 21: SQLitePCLRaw.lib.e_sqlite3.android.dll => 6
	i32 u0x15e184df, ; 22: lib_System.Runtime.Loader.dll.so => 78
	i32 u0x15ebe147, ; 23: System.IO.Pipes => 49
	i32 u0x16a510e1, ; 24: System.Threading.Thread.dll => 90
	i32 u0x16fe439a, ; 25: System.Memory.dll => 52
	i32 u0x1766c1f7, ; 26: System.Threading.ThreadPool.dll => 91
	i32 u0x17969339, ; 27: _Microsoft.Android.Resource.Designer => 0
	i32 u0x1a61054f, ; 28: System.Collections => 30
	i32 u0x1b5932ea, ; 29: lib_Mono.Android.Runtime.dll.so => 100
	i32 u0x1bc6ffe7, ; 30: lib_Java.Interop.dll.so => 99
	i32 u0x1bff388e, ; 31: System.dll => 96
	i32 u0x1c78d08a, ; 32: lib_System.Private.Uri.dll.so => 67
	i32 u0x1dbae811, ; 33: System.ObjectModel => 66
	i32 u0x2397454a, ; 34: lib_System.Collections.Specialized.dll.so => 29
	i32 u0x2459aaf0, ; 35: lib_System.Net.Sockets.dll.so => 61
	i32 u0x27787397, ; 36: System.Text.Encodings.Web.dll => 86
	i32 u0x27b53050, ; 37: lib_System.Data.Common.dll.so => 35
	i32 u0x2814a96c, ; 38: System.Collections.Concurrent => 26
	i32 u0x28bdabca, ; 39: System.Net.Security => 60
	i32 u0x28ecc4dd, ; 40: Xamarin.AndroidX.Media3.Common => 8
	i32 u0x29293ff5, ; 41: System.Xml.Linq.dll => 93
	i32 u0x2b15ed29, ; 42: System.Runtime.Loader.dll => 78
	i32 u0x2ca248c0, ; 43: SQLitePCLRaw.batteries_v2 => 4
	i32 u0x2d445acd, ; 44: System.Net.Requests => 59
	i32 u0x2d745423, ; 45: System.IO.Pipes.dll => 49
	i32 u0x2dfd1dfe, ; 46: TaoLive.Tv.dll => 24
	i32 u0x2e394f87, ; 47: System.IO.Compression => 45
	i32 u0x2f8ac1c8, ; 48: lib_TaoLive.Session.dll.so => 22
	i32 u0x2ff6fb9f, ; 49: System.Data.Common => 35
	i32 u0x30a0e95c, ; 50: lib_System.Threading.Thread.dll.so => 90
	i32 u0x311247b5, ; 51: System.Private.Uri.dll => 67
	i32 u0x317d5b75, ; 52: System.IO.Compression.Brotli => 44
	i32 u0x31b69d60, ; 53: System.Net.Quic => 58
	i32 u0x34a66c56, ; 54: lib_System.IO.Pipes.dll.so => 49
	i32 u0x351454c7, ; 55: lib_SQLitePCLRaw.lib.e_sqlite3.android.dll.so => 6
	i32 u0x35e25008, ; 56: System.ComponentModel.Primitives.dll => 31
	i32 u0x364e69a3, ; 57: System.IO.MemoryMappedFiles.dll => 47
	i32 u0x369fd50c, ; 58: lib_TaoLive.Tv.dll.so => 24
	i32 u0x3703cbbc, ; 59: lib_Xamarin.Google.Guava.dll.so => 13
	i32 u0x3751ef41, ; 60: Xamarin.Google.Guava.ListenableFuture => 14
	i32 u0x3a20ecf3, ; 61: System.Diagnostics.Tracing => 40
	i32 u0x3a2aaa1d, ; 62: System.Xml.XDocument => 95
	i32 u0x3b2c715c, ; 63: System.Collections.dll => 30
	i32 u0x3cbffa41, ; 64: System.Drawing => 42
	i32 u0x3d548d92, ; 65: Microsoft.Extensions.DependencyInjection.Abstractions => 3
	i32 u0x3dc84a49, ; 66: System.Drawing.Primitives.dll => 41
	i32 u0x3e444eb4, ; 67: System.Linq.Expressions.dll => 50
	i32 u0x3ebd41f6, ; 68: lib_System.Collections.dll.so => 30
	i32 u0x408b17f4, ; 69: System.ComponentModel.TypeConverter => 32
	i32 u0x41761b2c, ; 70: System => 96
	i32 u0x42be2972, ; 71: lib_System.Text.Encodings.Web.dll.so => 86
	i32 u0x444e5c8e, ; 72: lib_System.ComponentModel.TypeConverter.dll.so => 32
	i32 u0x44549c93, ; 73: lib_System.Net.WebProxy.dll.so => 63
	i32 u0x4474042c, ; 74: lib_System.Numerics.Vectors.dll.so => 65
	i32 u0x44845810, ; 75: lib_System.Net.Http.dll.so => 53
	i32 u0x45e83d29, ; 76: TaoLive.Shim => 23
	i32 u0x47a87de7, ; 77: lib_System.Resources.Writer.dll.so => 74
	i32 u0x480a69ad, ; 78: System.Diagnostics.Process => 38
	i32 u0x4b1be438, ; 79: Xamarin.AndroidX.Media3.Decoder => 10
	i32 u0x4b556063, ; 80: Xamarin.Google.Guava.dll => 13
	i32 u0x4b863c7a, ; 81: lib_System.Private.Xml.Linq.dll.so => 68
	i32 u0x4d0585a0, ; 82: SQLitePCLRaw.core.dll => 5
	i32 u0x4eed2679, ; 83: System.Linq => 51
	i32 u0x5243ecf8, ; 84: Xamarin.AndroidX.Media3.Common.dll => 8
	i32 u0x533678bd, ; 85: lib_System.Private.CoreLib.dll.so => 98
	i32 u0x53f80ba6, ; 86: System.Runtime.Serialization.Formatters.dll => 80
	i32 u0x54d2f713, ; 87: lib_Xamarin.AndroidX.Media3.Extractor.dll.so => 12
	i32 u0x5518be05, ; 88: lib_TaoLive.Kernel.Android.dll.so => 18
	i32 u0x55d10363, ; 89: System.Net.Quic.dll => 58
	i32 u0x55dfaca3, ; 90: lib_Microsoft.Win32.Primitives.dll.so => 25
	i32 u0x568cd628, ; 91: System.Formats.Asn1.dll => 43
	i32 u0x56e7a7ad, ; 92: System.Net.Security.dll => 60
	i32 u0x5718a9ef, ; 93: System.Collections.Immutable.dll => 27
	i32 u0x57261233, ; 94: System.IO.Compression.dll => 45
	i32 u0x5833866d, ; 95: System.Collections.Immutable => 27
	i32 u0x583e844f, ; 96: System.IO.Compression.Brotli.dll => 44
	i32 u0x58a57897, ; 97: Microsoft.Win32.Primitives => 25
	i32 u0x58d4f4b4, ; 98: Microsoft.Data.Sqlite.dll => 1
	i32 u0x596b5b3a, ; 99: lib_System.Drawing.Primitives.dll.so => 41
	i32 u0x59e205f8, ; 100: Xamarin.AndroidX.Media3.ExoPlayer => 11
	i32 u0x5bf8ca0f, ; 101: System.Text.RegularExpressions.dll => 88
	i32 u0x5e7321d2, ; 102: lib_System.ComponentModel.Primitives.dll.so => 31
	i32 u0x61b9038d, ; 103: System.Net.Http.dll => 53
	i32 u0x61c036ca, ; 104: System.Text.RegularExpressions => 88
	i32 u0x62021776, ; 105: lib_System.IO.Compression.dll.so => 45
	i32 u0x620a8774, ; 106: lib_System.Xml.ReaderWriter.dll.so => 94
	i32 u0x62377f21, ; 107: Xamarin.AndroidX.Media3.Extractor => 12
	i32 u0x62c6282e, ; 108: System.Runtime => 81
	i32 u0x63dee9da, ; 109: System.IO.FileSystem.DriveInfo.dll => 46
	i32 u0x63fca3d0, ; 110: System.Net.Primitives.dll => 57
	i32 u0x640c0103, ; 111: System.Net.WebSockets => 64
	i32 u0x641f3e5a, ; 112: System.Security.Cryptography => 83
	i32 u0x649e8ef3, ; 113: Microsoft.Data.Sqlite => 1
	i32 u0x64d1e4f5, ; 114: System.Reflection.Metadata => 72
	i32 u0x660284a1, ; 115: SQLitePCLRaw.lib.e_sqlite3.android => 6
	i32 u0x66ffb0f8, ; 116: System.Diagnostics.FileVersionInfo.dll => 37
	i32 u0x68139a0d, ; 117: System.IO.Pipelines.dll => 48
	i32 u0x6853a83d, ; 118: Microsoft.Win32.Primitives.dll => 25
	i32 u0x68f61ae4, ; 119: lib_System.Formats.Asn1.dll.so => 43
	i32 u0x69239124, ; 120: System.Diagnostics.TraceSource.dll => 39
	i32 u0x693efa35, ; 121: lib_System.Net.WebHeaderCollection.dll.so => 62
	i32 u0x6a216153, ; 122: Mono.Android.Runtime.dll => 100
	i32 u0x6afaf338, ; 123: lib_System.Threading.dll.so => 92
	i32 u0x6cb4eb1d, ; 124: TaoLive.Shim.dll => 23
	i32 u0x6cbab720, ; 125: System.Text.Encoding.Extensions => 85
	i32 u0x6cc30c8c, ; 126: System.Runtime.Serialization.Formatters => 80
	i32 u0x6ec71a65, ; 127: System.Linq.Expressions => 50
	i32 u0x6f32c616, ; 128: Xamarin.AndroidX.Media3.Decoder.dll => 10
	i32 u0x6f7a29e4, ; 129: System.Reflection.Primitives => 73
	i32 u0x70a66bdd, ; 130: System.Reflection.Metadata.dll => 72
	i32 u0x71dc7c8b, ; 131: System.Collections.NonGeneric.dll => 28
	i32 u0x731dd955, ; 132: lib_Mono.Android.dll.so => 101
	i32 u0x73674b00, ; 133: lib_SQLitePCLRaw.provider.e_sqlite3.dll.so => 7
	i32 u0x739bd4a8, ; 134: System.Private.Xml.Linq => 68
	i32 u0x73fbecbe, ; 135: lib_System.Memory.dll.so => 52
	i32 u0x74a1c5bb, ; 136: System.Resources.Writer => 74
	i32 u0x7608f90a, ; 137: lib_Xamarin.AndroidX.Media3.Common.dll.so => 8
	i32 u0x79eb68ee, ; 138: System.Private.Xml => 69
	i32 u0x7b350579, ; 139: lib__Microsoft.Android.Resource.Designer.dll.so => 0
	i32 u0x7b6f419e, ; 140: System.Diagnostics.TraceSource => 39
	i32 u0x7bf8cdab, ; 141: System.Runtime.dll => 81
	i32 u0x7c51ebd4, ; 142: lib_System.Net.HttpListener.dll.so => 54
	i32 u0x7c9bf920, ; 143: System.Numerics.Vectors => 65
	i32 u0x7d603cde, ; 144: SQLitePCLRaw.provider.e_sqlite3.dll => 7
	i32 u0x7ec9ffe9, ; 145: System.Console => 34
	i32 u0x7fb38cd2, ; 146: System.Collections.Specialized => 29
	i32 u0x802a7166, ; 147: lib_System.Diagnostics.FileVersionInfo.dll.so => 37
	i32 u0x80f2f56e, ; 148: lib_System.Runtime.Serialization.Formatters.dll.so => 80
	i32 u0x816751d8, ; 149: lib_System.Diagnostics.DiagnosticSource.dll.so => 36
	i32 u0x82b6c85e, ; 150: System.ObjectModel.dll => 66
	i32 u0x82bb5429, ; 151: lib_System.Linq.Expressions.dll.so => 50
	i32 u0x82c1cf3e, ; 152: lib_System.Net.Quic.dll.so => 58
	i32 u0x8334206b, ; 153: System.Net.Http => 53
	i32 u0x857e4dd2, ; 154: lib_System.Net.WebSockets.dll.so => 64
	i32 u0x85cf278c, ; 155: TaoLive.App => 15
	i32 u0x881f94da, ; 156: lib_netstandard.dll.so => 97
	i32 u0x88d8bfaa, ; 157: System.Net.Sockets => 61
	i32 u0x88ed6f27, ; 158: lib_SQLitePCLRaw.batteries_v2.dll.so => 4
	i32 u0x896b7878, ; 159: System.Private.CoreLib.dll => 98
	i32 u0x8b53f2ca, ; 160: Xamarin.AndroidX.Media3.Extractor.dll => 12
	i32 u0x8b804dbf, ; 161: System.Runtime.InteropServices.RuntimeInformation.dll => 75
	i32 u0x8c20f140, ; 162: lib_System.Console.dll.so => 34
	i32 u0x8c40e0db, ; 163: System.Net.Primitives => 57
	i32 u0x8d24e767, ; 164: System.Xml.ReaderWriter.dll => 94
	i32 u0x8e114655, ; 165: System.Security.Principal.Windows.dll => 84
	i32 u0x8ebb3438, ; 166: TaoLive.Data => 17
	i32 u0x8f8c64e2, ; 167: lib_System.Private.Xml.dll.so => 69
	i32 u0x90e50509, ; 168: lib_System.Reflection.Primitives.dll.so => 73
	i32 u0x912896e5, ; 169: System.Console.dll => 34
	i32 u0x928c75ca, ; 170: System.Net.Sockets.dll => 61
	i32 u0x92f11675, ; 171: SQLitePCLRaw.batteries_v2.dll => 4
	i32 u0x93554fdc, ; 172: netstandard.dll => 97
	i32 u0x93918882, ; 173: Java.Interop.dll => 99
	i32 u0x9438d78e, ; 174: lib_System.Text.Json.dll.so => 87
	i32 u0x974b89a2, ; 175: System.Reflection.Emit.Lightweight.dll => 71
	i32 u0x9930ee42, ; 176: System.Text.Encodings.Web => 86
	i32 u0x9a1756ac, ; 177: System.Text.Encoding.Extensions.dll => 85
	i32 u0x9a5a3337, ; 178: System.Threading.ThreadPool => 91
	i32 u0x9bfe3a41, ; 179: System.Private.Xml.dll => 69
	i32 u0x9ec4cf01, ; 180: System.Runtime.Loader => 78
	i32 u0x9ecf752a, ; 181: System.Xml.XDocument.dll => 95
	i32 u0x9ee22cc0, ; 182: System.Drawing.Primitives => 41
	i32 u0x9f7ea921, ; 183: lib_System.Runtime.InteropServices.dll.so => 76
	i32 u0x9f8c6f40, ; 184: System.Data.Common.dll => 35
	i32 u0xa0fb56af, ; 185: lib_System.Text.RegularExpressions.dll.so => 88
	i32 u0xa1fd7d9f, ; 186: System.Security.Claims => 82
	i32 u0xa262a30f, ; 187: System.Runtime.Numerics.dll => 79
	i32 u0xa30769e5, ; 188: System.Threading.Channels => 89
	i32 u0xa379f1ff, ; 189: TaoLive.Tv => 24
	i32 u0xa493aa02, ; 190: lib_System.Collections.Concurrent.dll.so => 26
	i32 u0xa5c5753c, ; 191: lib_System.Collections.Immutable.dll.so => 27
	i32 u0xa60da3b0, ; 192: TaoLive.Players.dll => 20
	i32 u0xa6133c7f, ; 193: lib_System.IO.FileSystem.DriveInfo.dll.so => 46
	i32 u0xa668c988, ; 194: lib_System.Net.NameResolution.dll.so => 55
	i32 u0xa81b119f, ; 195: lib_System.Security.Cryptography.dll.so => 83
	i32 u0xace7ba82, ; 196: lib_System.Security.Principal.Windows.dll.so => 84
	i32 u0xacf6fa81, ; 197: TaoLive.Playback.dll => 19
	i32 u0xad6f1e8a, ; 198: System.Private.CoreLib => 98
	i32 u0xadd2a005, ; 199: TaoLive.Contracts => 16
	i32 u0xae037813, ; 200: System.Numerics.Vectors.dll => 65
	i32 u0xafe494ff, ; 201: Xamarin.AndroidX.Media3.DataSource => 9
	i32 u0xb0682092, ; 202: System.ComponentModel.dll => 33
	i32 u0xb073cee0, ; 203: Xamarin.Google.Guava => 13
	i32 u0xb0ed41f3, ; 204: System.Security.Principal.Windows => 84
	i32 u0xb1a434a2, ; 205: lib_System.Xml.Linq.dll.so => 93
	i32 u0xb514b305, ; 206: _Microsoft.Android.Resource.Designer.dll => 0
	i32 u0xb65adef9, ; 207: Mono.Android.Runtime => 100
	i32 u0xb660be12, ; 208: System.ComponentModel.Primitives => 31
	i32 u0xb8c22b7f, ; 209: System.Security.Claims.dll => 82
	i32 u0xb8fd311b, ; 210: System.Formats.Asn1 => 43
	i32 u0xbaa520e7, ; 211: lib_System.ObjectModel.dll.so => 66
	i32 u0xbb95ee37, ; 212: System.Diagnostics.Tracing.dll => 40
	i32 u0xbc4c6465, ; 213: System.Reflection.Primitives.dll => 73
	i32 u0xbc652da7, ; 214: System.IO.MemoryMappedFiles => 47
	i32 u0xbc7cd402, ; 215: lib_TaoLive.Services.dll.so => 21
	i32 u0xbcc610a0, ; 216: lib_System.Reflection.Metadata.dll.so => 72
	i32 u0xbdce8c7a, ; 217: lib_TaoLive.Data.dll.so => 17
	i32 u0xbff2e236, ; 218: System.Threading => 92
	i32 u0xc06bacab, ; 219: TaoLive.Session => 22
	i32 u0xc0dac123, ; 220: lib_Xamarin.AndroidX.Media3.DataSource.dll.so => 9
	i32 u0xc1861a75, ; 221: lib_Xamarin.AndroidX.Media3.Decoder.dll.so => 10
	i32 u0xc3428433, ; 222: lib_System.Reflection.Emit.ILGeneration.dll.so => 70
	i32 u0xc35f7fa4, ; 223: System.Resources.Writer.dll => 74
	i32 u0xc4e76306, ; 224: System.Diagnostics.FileVersionInfo => 37
	i32 u0xc5b097e4, ; 225: System.Net.Requests.dll => 59
	i32 u0xc821fc10, ; 226: lib_System.ComponentModel.dll.so => 33
	i32 u0xc82afec1, ; 227: System.Text.Json => 87
	i32 u0xc849ca45, ; 228: SQLitePCLRaw.core => 5
	i32 u0xc8a662e9, ; 229: Java.Interop => 99
	i32 u0xc8d10307, ; 230: lib_System.Diagnostics.TraceSource.dll.so => 39
	i32 u0xcb5af55c, ; 231: lib_System.Reflection.Emit.Lightweight.dll.so => 71
	i32 u0xcc5af6ee, ; 232: Microsoft.Extensions.DependencyInjection.dll => 2
	i32 u0xcc7d82b4, ; 233: netstandard => 97
	i32 u0xce0a036c, ; 234: Xamarin.AndroidX.Media3.DataSource.dll => 9
	i32 u0xce3fa116, ; 235: lib_System.Diagnostics.Process.dll.so => 38
	i32 u0xcef19b37, ; 236: System.ComponentModel.TypeConverter.dll => 32
	i32 u0xcf3163e6, ; 237: Mono.Android => 101
	i32 u0xcfbaacae, ; 238: System.Text.Json.dll => 87
	i32 u0xd07ba47f, ; 239: TaoLive.Data.dll => 17
	i32 u0xd128d608, ; 240: System.Xml.Linq => 93
	i32 u0xd2ad663d, ; 241: lib_TaoLive.Contracts.dll.so => 16
	i32 u0xd2ff69f1, ; 242: System.Net.HttpListener => 54
	i32 u0xd393dc7b, ; 243: TaoLive.Services.dll => 21
	i32 u0xd4045e1b, ; 244: lib_System.dll.so => 96
	i32 u0xd404ddfe, ; 245: lib_System.Runtime.Intrinsics.dll.so => 77
	i32 u0xd715a361, ; 246: System.Linq.dll => 51
	i32 u0xd7dcb3bd, ; 247: TaoLive.Players => 20
	i32 u0xd804d57a, ; 248: System.Runtime.InteropServices.RuntimeInformation => 75
	i32 u0xd889aee8, ; 249: lib_System.Threading.Channels.dll.so => 89
	i32 u0xda2f27df, ; 250: System.Net.NetworkInformation => 56
	i32 u0xdae8aa5e, ; 251: Mono.Android.dll => 101
	i32 u0xdb10ea49, ; 252: TaoLive.Playback => 19
	i32 u0xdbc30a1e, ; 253: lib_Xamarin.AndroidX.Media3.ExoPlayer.dll.so => 11
	i32 u0xdc96bdf5, ; 254: System.Net.WebProxy.dll => 63
	i32 u0xdd864306, ; 255: System.Runtime.Intrinsics => 77
	i32 u0xde7354ab, ; 256: System.Net.NameResolution => 55
	i32 u0xdf6f3870, ; 257: System.Diagnostics.DiagnosticSource => 36
	i32 u0xdfca27bc, ; 258: SQLitePCLRaw.provider.e_sqlite3 => 7
	i32 u0xdfd65a5d, ; 259: lib_System.Diagnostics.Tracing.dll.so => 40
	i32 u0xe12f62fc, ; 260: lib_System.Threading.ThreadPool.dll.so => 91
	i32 u0xe1a41194, ; 261: lib_System.Xml.XDocument.dll.so => 95
	i32 u0xe1b1f4cc, ; 262: lib_TaoLive.Players.dll.so => 20
	i32 u0xe2098b0b, ; 263: System.Collections.NonGeneric => 28
	i32 u0xe2513246, ; 264: lib_System.Runtime.Numerics.dll.so => 79
	i32 u0xe2a3f2e8, ; 265: System.Collections.Specialized.dll => 29
	i32 u0xe34ee011, ; 266: lib_System.IO.Pipelines.dll.so => 48
	i32 u0xe3748b92, ; 267: lib_TaoLive.App.dll.so => 15
	i32 u0xe3774f52, ; 268: lib_System.IO.MemoryMappedFiles.dll.so => 47
	i32 u0xe3a54a09, ; 269: System.Net.WebProxy => 63
	i32 u0xe3c7860c, ; 270: lib_System.Security.Claims.dll.so => 82
	i32 u0xe3df9d2b, ; 271: System.Security.Cryptography.dll => 83
	i32 u0xe4fab729, ; 272: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 3
	i32 u0xe56ef253, ; 273: System.Runtime.InteropServices.dll => 76
	i32 u0xe6b14171, ; 274: System.Net.HttpListener.dll => 54
	i32 u0xe797fcc1, ; 275: System.Net.WebHeaderCollection.dll => 62
	i32 u0xe7b46f0d, ; 276: lib_Microsoft.Data.Sqlite.dll.so => 1
	i32 u0xe839deed, ; 277: System.Collections.Concurrent.dll => 26
	i32 u0xe8e9ec5a, ; 278: Xamarin.AndroidX.Media3.ExoPlayer.dll => 11
	i32 u0xea213423, ; 279: System.Xml.ReaderWriter => 94
	i32 u0xeb5560c9, ; 280: lib_System.Runtime.InteropServices.RuntimeInformation.dll.so => 75
	i32 u0xebb0254b, ; 281: lib_System.Net.NetworkInformation.dll.so => 56
	i32 u0xed1090ae, ; 282: lib_System.Net.Primitives.dll.so => 57
	i32 u0xedf6669b, ; 283: lib_System.Drawing.dll.so => 42
	i32 u0xee9f991d, ; 284: System.Diagnostics.Process.dll => 38
	i32 u0xefd01a89, ; 285: System.IO.Pipelines => 48
	i32 u0xeff49a63, ; 286: System.Memory => 52
	i32 u0xeff49c4a, ; 287: lib_System.Text.Encoding.Extensions.dll.so => 85
	i32 u0xf11e43d6, ; 288: TaoLive.Kernel.Android.dll => 18
	i32 u0xf1ad867b, ; 289: System.Reflection.Emit.ILGeneration => 70
	i32 u0xf27f60d1, ; 290: System.Private.Xml.Linq.dll => 68
	i32 u0xf2ce3c98, ; 291: System.Threading.dll => 92
	i32 u0xf45985cf, ; 292: System.Drawing.dll => 42
	i32 u0xf462c30d, ; 293: System.Private.Uri => 67
	i32 u0xf53cb11d, ; 294: lib_System.Net.Security.dll.so => 60
	i32 u0xf5abe30f, ; 295: TaoLive.App.dll => 15
	i32 u0xf5f4f1f0, ; 296: Microsoft.Extensions.DependencyInjection => 2
	i32 u0xf5fdf056, ; 297: lib_Microsoft.Extensions.DependencyInjection.dll.so => 2
	i32 u0xf73be021, ; 298: System.Reflection.Emit.ILGeneration.dll => 70
	i32 u0xf9be026d, ; 299: lib_SQLitePCLRaw.core.dll.so => 5
	i32 u0xfa3bfa08, ; 300: lib_TaoLive.Shim.dll.so => 23
	i32 u0xfa50891f, ; 301: lib_System.Linq.dll.so => 51
	i32 u0xfb1dad5d, ; 302: System.Diagnostics.DiagnosticSource.dll => 36
	i32 u0xfbc4b67c, ; 303: lib_System.IO.Compression.Brotli.dll.so => 44
	i32 u0xfe960e4f, ; 304: TaoLive.Session.dll => 22
	i32 u0xfecef6ea ; 305: System.Runtime.Numerics => 79
], align 4

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [306 x i32] [
	i32 56, i32 59, i32 55, i32 77, i32 3, i32 18, i32 14, i32 46,
	i32 64, i32 90, i32 21, i32 16, i32 28, i32 14, i32 76, i32 89,
	i32 19, i32 62, i32 33, i32 71, i32 81, i32 6, i32 78, i32 49,
	i32 90, i32 52, i32 91, i32 0, i32 30, i32 100, i32 99, i32 96,
	i32 67, i32 66, i32 29, i32 61, i32 86, i32 35, i32 26, i32 60,
	i32 8, i32 93, i32 78, i32 4, i32 59, i32 49, i32 24, i32 45,
	i32 22, i32 35, i32 90, i32 67, i32 44, i32 58, i32 49, i32 6,
	i32 31, i32 47, i32 24, i32 13, i32 14, i32 40, i32 95, i32 30,
	i32 42, i32 3, i32 41, i32 50, i32 30, i32 32, i32 96, i32 86,
	i32 32, i32 63, i32 65, i32 53, i32 23, i32 74, i32 38, i32 10,
	i32 13, i32 68, i32 5, i32 51, i32 8, i32 98, i32 80, i32 12,
	i32 18, i32 58, i32 25, i32 43, i32 60, i32 27, i32 45, i32 27,
	i32 44, i32 25, i32 1, i32 41, i32 11, i32 88, i32 31, i32 53,
	i32 88, i32 45, i32 94, i32 12, i32 81, i32 46, i32 57, i32 64,
	i32 83, i32 1, i32 72, i32 6, i32 37, i32 48, i32 25, i32 43,
	i32 39, i32 62, i32 100, i32 92, i32 23, i32 85, i32 80, i32 50,
	i32 10, i32 73, i32 72, i32 28, i32 101, i32 7, i32 68, i32 52,
	i32 74, i32 8, i32 69, i32 0, i32 39, i32 81, i32 54, i32 65,
	i32 7, i32 34, i32 29, i32 37, i32 80, i32 36, i32 66, i32 50,
	i32 58, i32 53, i32 64, i32 15, i32 97, i32 61, i32 4, i32 98,
	i32 12, i32 75, i32 34, i32 57, i32 94, i32 84, i32 17, i32 69,
	i32 73, i32 34, i32 61, i32 4, i32 97, i32 99, i32 87, i32 71,
	i32 86, i32 85, i32 91, i32 69, i32 78, i32 95, i32 41, i32 76,
	i32 35, i32 88, i32 82, i32 79, i32 89, i32 24, i32 26, i32 27,
	i32 20, i32 46, i32 55, i32 83, i32 84, i32 19, i32 98, i32 16,
	i32 65, i32 9, i32 33, i32 13, i32 84, i32 93, i32 0, i32 100,
	i32 31, i32 82, i32 43, i32 66, i32 40, i32 73, i32 47, i32 21,
	i32 72, i32 17, i32 92, i32 22, i32 9, i32 10, i32 70, i32 74,
	i32 37, i32 59, i32 33, i32 87, i32 5, i32 99, i32 39, i32 71,
	i32 2, i32 97, i32 9, i32 38, i32 32, i32 101, i32 87, i32 17,
	i32 93, i32 16, i32 54, i32 21, i32 96, i32 77, i32 51, i32 20,
	i32 75, i32 89, i32 56, i32 101, i32 19, i32 11, i32 63, i32 77,
	i32 55, i32 36, i32 7, i32 40, i32 91, i32 95, i32 20, i32 28,
	i32 79, i32 29, i32 48, i32 15, i32 47, i32 63, i32 82, i32 83,
	i32 3, i32 76, i32 54, i32 62, i32 1, i32 26, i32 11, i32 94,
	i32 75, i32 56, i32 57, i32 42, i32 38, i32 48, i32 52, i32 85,
	i32 18, i32 70, i32 68, i32 92, i32 42, i32 67, i32 60, i32 15,
	i32 2, i32 2, i32 70, i32 5, i32 23, i32 51, i32 36, i32 44,
	i32 22, i32 79
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 33, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [33 x %struct.MarshalMethodsManagedClass] [
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000a3, ; class name: Javax.Net.Ssl.IX509TrustManagerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 0
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200009d, ; class name: Javax.Net.Ssl.ISSLSessionInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 1
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000099, ; class name: Javax.Net.Ssl.IHostnameVerifierInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 2
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000ba, ; class name: Android.Widget.AdapterView/IOnItemClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 3
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000115, ; class name: Android.Views.View/IOnClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 4
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000118, ; class name: Android.Views.View/IOnFocusChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 5
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200011c, ; class name: Android.Views.View/IOnLayoutChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 6
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000120, ; class name: Android.Views.View/IOnLongClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 7
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200011f, ; class name: Android.Views.View/IOnLongClickListener, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 8
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000229, ; class name: Java.IO.InputStream, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 9
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000276, ; class name: Java.Lang.Object, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 10
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200022f, ; class name: Java.IO.OutputStream, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 11
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200028d, ; class name: Java.Lang.IRunnableInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 12
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000023, ; class name: AndroidX.Media3.DataSource.ITransferListenerInvoker, Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
		ptr null; MonoClass* klass
	}, ; 13
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200004a, ; class name: AndroidX.Media3.Common.IPlayerListener, Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
		ptr null; MonoClass* klass
	}, ; 14
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000c7, ; class name: AndroidX.Media3.ExoPlayer.Video.IVideoFrameMetadataListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
		ptr null; MonoClass* klass
	}, ; 15
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000c3, ; class name: AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
		ptr null; MonoClass* klass
	}, ; 16
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000102, ; class name: Android.Media.MediaPlayer/IOnPreparedListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 17
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000100, ; class name: Android.Media.MediaPlayer/IOnInfoListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 18
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000fe, ; class name: Android.Media.MediaPlayer/IOnErrorListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 19
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000fa, ; class name: Android.Media.MediaPlayer/IOnBufferingUpdateListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 20
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000fc, ; class name: Android.Media.MediaPlayer/IOnCompletionListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 21
	%struct.MarshalMethodsManagedClass {
		i32 u0x020001cd, ; class name: Android.Content.BroadcastReceiver, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 22
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200027f, ; class name: Java.Lang.Thread/IUncaughtExceptionHandlerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 23
	%struct.MarshalMethodsManagedClass {
		i32 u0x020001ee, ; class name: Android.App.Activity, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 24
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200015d, ; class name: Android.Views.TextureView/ISurfaceTextureListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 25
	%struct.MarshalMethodsManagedClass {
		i32 u0x020001d6, ; class name: Android.Content.IDialogInterfaceOnCancelListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 26
	%struct.MarshalMethodsManagedClass {
		i32 u0x020001d8, ; class name: Android.Content.IDialogInterfaceOnDismissListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 27
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000c3, ; class name: Android.Widget.BaseAdapter, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 28
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000112, ; class name: Android.Views.View, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 29
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200015e, ; class name: Android.Views.ViewGroup, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 30
	%struct.MarshalMethodsManagedClass {
		i32 u0x020001ac, ; class name: Android.Net.ConnectivityManager/NetworkCallback, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 31
	%struct.MarshalMethodsManagedClass {
		i32 u0x020002a6, ; class name: Java.Interop.TypeManager/JavaTypeManager, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	} ; 32
], align 4

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [33 x ptr] [
	ptr @.mm.0, ; 0 ('Javax.Net.Ssl.IX509TrustManagerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.1, ; 1 ('Javax.Net.Ssl.ISSLSessionInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.2, ; 2 ('Javax.Net.Ssl.IHostnameVerifierInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.3, ; 3 ('Android.Widget.AdapterView/IOnItemClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.4, ; 4 ('Android.Views.View/IOnClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.5, ; 5 ('Android.Views.View/IOnFocusChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.6, ; 6 ('Android.Views.View/IOnLayoutChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.7, ; 7 ('Android.Views.View/IOnLongClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.8, ; 8 ('Android.Views.View/IOnLongClickListener, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.9, ; 9 ('Java.IO.InputStream, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.10, ; 10 ('Java.Lang.Object, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.11, ; 11 ('Java.IO.OutputStream, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.12, ; 12 ('Java.Lang.IRunnableInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.13, ; 13 ('AndroidX.Media3.DataSource.ITransferListenerInvoker, Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null')
	ptr @.mm.14, ; 14 ('AndroidX.Media3.Common.IPlayerListener, Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null')
	ptr @.mm.15, ; 15 ('AndroidX.Media3.ExoPlayer.Video.IVideoFrameMetadataListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null')
	ptr @.mm.16, ; 16 ('AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null')
	ptr @.mm.17, ; 17 ('Android.Media.MediaPlayer/IOnPreparedListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.18, ; 18 ('Android.Media.MediaPlayer/IOnInfoListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.19, ; 19 ('Android.Media.MediaPlayer/IOnErrorListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.20, ; 20 ('Android.Media.MediaPlayer/IOnBufferingUpdateListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.21, ; 21 ('Android.Media.MediaPlayer/IOnCompletionListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.22, ; 22 ('Android.Content.BroadcastReceiver, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.23, ; 23 ('Java.Lang.Thread/IUncaughtExceptionHandlerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.24, ; 24 ('Android.App.Activity, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.25, ; 25 ('Android.Views.TextureView/ISurfaceTextureListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.26, ; 26 ('Android.Content.IDialogInterfaceOnCancelListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.27, ; 27 ('Android.Content.IDialogInterfaceOnDismissListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.28, ; 28 ('Android.Widget.BaseAdapter, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.29, ; 29 ('Android.Views.View, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.30, ; 30 ('Android.Views.ViewGroup, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.31, ; 31 ('Android.Net.ConnectivityManager/NetworkCallback, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.32 ; 32 ('Java.Interop.TypeManager/JavaTypeManager, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
], align 4

@mm_method_names = dso_local local_unnamed_addr constant [194 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 u0x00000065060002b6, ; name: n_CheckClientTrusted_arrayLjava_security_cert_X509Certificate_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.0_name; char* name
	}, ; 0
	%struct.MarshalMethodName {
		i64 u0x00000065060002b7, ; name: n_CheckServerTrusted_arrayLjava_security_cert_X509Certificate_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.1_name; char* name
	}, ; 1
	%struct.MarshalMethodName {
		i64 u0x00000065060002b8, ; name: n_GetAcceptedIssuers_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.2_name; char* name
	}, ; 2
	%struct.MarshalMethodName {
		i64 u0x0000006506000268, ; name: n_GetApplicationBufferSize_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.3_name; char* name
	}, ; 3
	%struct.MarshalMethodName {
		i64 u0x0000006506000269, ; name: n_GetCipherSuite_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.4_name; char* name
	}, ; 4
	%struct.MarshalMethodName {
		i64 u0x000000650600026a, ; name: n_GetCreationTime_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.5_name; char* name
	}, ; 5
	%struct.MarshalMethodName {
		i64 u0x000000650600026b, ; name: n_IsValid_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.6_name; char* name
	}, ; 6
	%struct.MarshalMethodName {
		i64 u0x000000650600026c, ; name: n_GetLastAccessedTime_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.7_name; char* name
	}, ; 7
	%struct.MarshalMethodName {
		i64 u0x000000650600026d, ; name: n_GetLocalPrincipal_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.8_name; char* name
	}, ; 8
	%struct.MarshalMethodName {
		i64 u0x000000650600026e, ; name: n_GetPacketBufferSize_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.9_name; char* name
	}, ; 9
	%struct.MarshalMethodName {
		i64 u0x000000650600026f, ; name: n_GetPeerHost_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.10_name; char* name
	}, ; 10
	%struct.MarshalMethodName {
		i64 u0x0000006506000270, ; name: n_GetPeerPort_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.11_name; char* name
	}, ; 11
	%struct.MarshalMethodName {
		i64 u0x0000006506000271, ; name: n_GetPeerPrincipal_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.12_name; char* name
	}, ; 12
	%struct.MarshalMethodName {
		i64 u0x0000006506000272, ; name: n_GetProtocol_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.13_name; char* name
	}, ; 13
	%struct.MarshalMethodName {
		i64 u0x0000006506000273, ; name: n_GetSessionContext_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.14_name; char* name
	}, ; 14
	%struct.MarshalMethodName {
		i64 u0x0000006506000274, ; name: n_GetId_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.15_name; char* name
	}, ; 15
	%struct.MarshalMethodName {
		i64 u0x0000006506000275, ; name: n_GetLocalCertificates_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.16_name; char* name
	}, ; 16
	%struct.MarshalMethodName {
		i64 u0x0000006506000276, ; name: n_GetPeerCertificateChain_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.17_name; char* name
	}, ; 17
	%struct.MarshalMethodName {
		i64 u0x0000006506000277, ; name: n_GetPeerCertificates_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.18_name; char* name
	}, ; 18
	%struct.MarshalMethodName {
		i64 u0x0000006506000278, ; name: n_GetValue_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.19_name; char* name
	}, ; 19
	%struct.MarshalMethodName {
		i64 u0x0000006506000279, ; name: n_GetValueNames_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.20_name; char* name
	}, ; 20
	%struct.MarshalMethodName {
		i64 u0x000000650600027a, ; name: n_Invalidate_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.21_name; char* name
	}, ; 21
	%struct.MarshalMethodName {
		i64 u0x000000650600027b, ; name: n_PutValue_Ljava_lang_String_Ljava_lang_Object__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.22_name; char* name
	}, ; 22
	%struct.MarshalMethodName {
		i64 u0x000000650600027c, ; name: n_RemoveValue_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.23_name; char* name
	}, ; 23
	%struct.MarshalMethodName {
		i64 u0x0000006506000218, ; name: n_Verify_Ljava_lang_String_Ljavax_net_ssl_SSLSession__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.24_name; char* name
	}, ; 24
	%struct.MarshalMethodName {
		i64 u0x0000006506000387, ; name: n_OnItemClick_Landroid_widget_AdapterView_Landroid_view_View_IJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32,Int64)
		ptr @.MarshalMethodName.25_name; char* name
	}, ; 25
	%struct.MarshalMethodName {
		i64 u0x00000065060007c2, ; name: n_OnClick_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.26_name; char* name
	}, ; 26
	%struct.MarshalMethodName {
		i64 u0x00000065060007d4, ; name: n_OnFocusChange_Landroid_view_View_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.27_name; char* name
	}, ; 27
	%struct.MarshalMethodName {
		i64 u0x00000065060007e8, ; name: n_OnLayoutChange_Landroid_view_View_IIIIIIII_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,Int32,Int32,Int32,Int32,Int32,Int32)
		ptr @.MarshalMethodName.28_name; char* name
	}, ; 28
	%struct.MarshalMethodName {
		i64 u0x00000065060007ff, ; name: n_OnLongClick_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.29_name; char* name
	}, ; 29
	%struct.MarshalMethodName {
		i64 u0x00000065060007f4, ; name: n_OnLongClickUseDefaultHapticFeedback_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.30_name; char* name
	}, ; 30
	%struct.MarshalMethodName {
		i64 u0x00000065060013e1, ; name: n_Close_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.31_name; char* name
	}, ; 31
	%struct.MarshalMethodName {
		i64 u0x00000065060013e2, ; name: n_Read_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.32_name; char* name
	}, ; 32
	%struct.MarshalMethodName {
		i64 u0x00000065060013e3, ; name: n_Read_arrayB_mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.33_name; char* name
	}, ; 33
	%struct.MarshalMethodName {
		i64 u0x00000065060013e4, ; name: n_Read_arrayBII_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.34_name; char* name
	}, ; 34
	%struct.MarshalMethodName {
		i64 u0x0000006506001906, ; name: n_Equals_Ljava_lang_Object__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.35_name; char* name
	}, ; 35
	%struct.MarshalMethodName {
		i64 u0x0000006506001907, ; name: n_GetHashCode_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.36_name; char* name
	}, ; 36
	%struct.MarshalMethodName {
		i64 u0x0000006506001908, ; name: n_ToString_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.37_name; char* name
	}, ; 37
	%struct.MarshalMethodName {
		i64 u0x0000006506001410, ; name: n_Close_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.31_name; char* name
	}, ; 38
	%struct.MarshalMethodName {
		i64 u0x0000006506001411, ; name: n_Flush_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.38_name; char* name
	}, ; 39
	%struct.MarshalMethodName {
		i64 u0x0000006506001412, ; name: n_Write_arrayB_mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.39_name; char* name
	}, ; 40
	%struct.MarshalMethodName {
		i64 u0x0000006506001413, ; name: n_Write_arrayBII_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.40_name; char* name
	}, ; 41
	%struct.MarshalMethodName {
		i64 u0x0000006506001414, ; name: n_Write_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.41_name; char* name
	}, ; 42
	%struct.MarshalMethodName {
		i64 u0x00000065060019e1, ; name: n_Run_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.42_name; char* name
	}, ; 43
	%struct.MarshalMethodName {
		i64 u0x000000090600011c, ; name: n_OnBytesTransferred_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_ZI_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte,Int32)
		ptr @.MarshalMethodName.43_name; char* name
	}, ; 44
	%struct.MarshalMethodName {
		i64 u0x000000090600011d, ; name: n_OnTransferEnd_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.44_name; char* name
	}, ; 45
	%struct.MarshalMethodName {
		i64 u0x000000090600011e, ; name: n_OnTransferInitializing_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.45_name; char* name
	}, ; 46
	%struct.MarshalMethodName {
		i64 u0x000000090600011f, ; name: n_OnTransferStart_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.46_name; char* name
	}, ; 47
	%struct.MarshalMethodName {
		i64 u0x00000008060002f6, ; name: n_OnAudioAttributesChanged_Landroidx_media3_common_AudioAttributes__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.47_name; char* name
	}, ; 48
	%struct.MarshalMethodName {
		i64 u0x00000008060002f7, ; name: n_OnAudioSessionIdChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.48_name; char* name
	}, ; 49
	%struct.MarshalMethodName {
		i64 u0x00000008060002f8, ; name: n_OnAvailableCommandsChanged_Landroidx_media3_common_Player_Commands__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.49_name; char* name
	}, ; 50
	%struct.MarshalMethodName {
		i64 u0x00000008060002f9, ; name: n_OnCues_Landroidx_media3_common_text_CueGroup__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.50_name; char* name
	}, ; 51
	%struct.MarshalMethodName {
		i64 u0x00000008060002fa, ; name: n_OnCuesDeprecated_Ljava_util_List__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.51_name; char* name
	}, ; 52
	%struct.MarshalMethodName {
		i64 u0x00000008060002fb, ; name: n_OnDeviceInfoChanged_Landroidx_media3_common_DeviceInfo__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.52_name; char* name
	}, ; 53
	%struct.MarshalMethodName {
		i64 u0x00000008060002fc, ; name: n_OnDeviceVolumeChanged_IZ_mm_wrapper(IntPtr,IntPtr,Int32,SByte)
		ptr @.MarshalMethodName.53_name; char* name
	}, ; 54
	%struct.MarshalMethodName {
		i64 u0x00000008060002fd, ; name: n_OnEvents_Landroidx_media3_common_Player_Landroidx_media3_common_Player_Events__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.54_name; char* name
	}, ; 55
	%struct.MarshalMethodName {
		i64 u0x00000008060002fe, ; name: n_OnIsLoadingChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.55_name; char* name
	}, ; 56
	%struct.MarshalMethodName {
		i64 u0x00000008060002ff, ; name: n_OnIsPlayingChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.56_name; char* name
	}, ; 57
	%struct.MarshalMethodName {
		i64 u0x0000000806000300, ; name: n_OnLoadingChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.57_name; char* name
	}, ; 58
	%struct.MarshalMethodName {
		i64 u0x0000000806000301, ; name: n_OnMaxSeekToPreviousPositionChanged_J_mm_wrapper(IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.58_name; char* name
	}, ; 59
	%struct.MarshalMethodName {
		i64 u0x0000000806000302, ; name: n_OnMediaItemTransition_Landroidx_media3_common_MediaItem_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.59_name; char* name
	}, ; 60
	%struct.MarshalMethodName {
		i64 u0x0000000806000303, ; name: n_OnMediaMetadataChanged_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.60_name; char* name
	}, ; 61
	%struct.MarshalMethodName {
		i64 u0x0000000806000304, ; name: n_OnMetadata_Landroidx_media3_common_Metadata__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.61_name; char* name
	}, ; 62
	%struct.MarshalMethodName {
		i64 u0x0000000806000305, ; name: n_OnPlayWhenReadyChanged_ZI_mm_wrapper(IntPtr,IntPtr,SByte,Int32)
		ptr @.MarshalMethodName.62_name; char* name
	}, ; 63
	%struct.MarshalMethodName {
		i64 u0x0000000806000306, ; name: n_OnPlaybackParametersChanged_Landroidx_media3_common_PlaybackParameters__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.63_name; char* name
	}, ; 64
	%struct.MarshalMethodName {
		i64 u0x0000000806000307, ; name: n_OnPlaybackStateChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.64_name; char* name
	}, ; 65
	%struct.MarshalMethodName {
		i64 u0x0000000806000308, ; name: n_OnPlaybackSuppressionReasonChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.65_name; char* name
	}, ; 66
	%struct.MarshalMethodName {
		i64 u0x0000000806000309, ; name: n_OnPlayerError_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.66_name; char* name
	}, ; 67
	%struct.MarshalMethodName {
		i64 u0x000000080600030a, ; name: n_OnPlayerErrorChanged_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.67_name; char* name
	}, ; 68
	%struct.MarshalMethodName {
		i64 u0x000000080600030b, ; name: n_OnPlayerStateChanged_ZI_mm_wrapper(IntPtr,IntPtr,SByte,Int32)
		ptr @.MarshalMethodName.68_name; char* name
	}, ; 69
	%struct.MarshalMethodName {
		i64 u0x000000080600030c, ; name: n_OnPlaylistMetadataChanged_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.69_name; char* name
	}, ; 70
	%struct.MarshalMethodName {
		i64 u0x000000080600030d, ; name: n_OnPositionDiscontinuity_Landroidx_media3_common_Player_PositionInfo_Landroidx_media3_common_Player_PositionInfo_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.70_name; char* name
	}, ; 71
	%struct.MarshalMethodName {
		i64 u0x000000080600030e, ; name: n_OnRenderedFirstFrame_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.71_name; char* name
	}, ; 72
	%struct.MarshalMethodName {
		i64 u0x000000080600030f, ; name: n_OnRepeatModeChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.72_name; char* name
	}, ; 73
	%struct.MarshalMethodName {
		i64 u0x0000000806000310, ; name: n_OnSeekBackIncrementChanged_J_mm_wrapper(IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.73_name; char* name
	}, ; 74
	%struct.MarshalMethodName {
		i64 u0x0000000806000311, ; name: n_OnSeekForwardIncrementChanged_J_mm_wrapper(IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.74_name; char* name
	}, ; 75
	%struct.MarshalMethodName {
		i64 u0x0000000806000312, ; name: n_OnShuffleModeEnabledChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.75_name; char* name
	}, ; 76
	%struct.MarshalMethodName {
		i64 u0x0000000806000313, ; name: n_OnSkipSilenceEnabledChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.76_name; char* name
	}, ; 77
	%struct.MarshalMethodName {
		i64 u0x0000000806000314, ; name: n_OnSurfaceSizeChanged_II_mm_wrapper(IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.77_name; char* name
	}, ; 78
	%struct.MarshalMethodName {
		i64 u0x0000000806000315, ; name: n_OnTimelineChanged_Landroidx_media3_common_Timeline_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.78_name; char* name
	}, ; 79
	%struct.MarshalMethodName {
		i64 u0x0000000806000316, ; name: n_OnTrackSelectionParametersChanged_Landroidx_media3_common_TrackSelectionParameters__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.79_name; char* name
	}, ; 80
	%struct.MarshalMethodName {
		i64 u0x0000000806000317, ; name: n_OnTracksChanged_Landroidx_media3_common_Tracks__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.80_name; char* name
	}, ; 81
	%struct.MarshalMethodName {
		i64 u0x0000000806000318, ; name: n_OnVideoSizeChanged_Landroidx_media3_common_VideoSize__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.81_name; char* name
	}, ; 82
	%struct.MarshalMethodName {
		i64 u0x0000000806000319, ; name: n_OnVolumeChanged_F_mm_wrapper(IntPtr,IntPtr,Single)
		ptr @.MarshalMethodName.82_name; char* name
	}, ; 83
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aea, ; name: n_OnVideoFrameAboutToBeRendered_JJLandroidx_media3_common_Format_Landroid_media_MediaFormat__mm_wrapper(IntPtr,IntPtr,Int64,Int64,IntPtr,IntPtr)
		ptr @.MarshalMethodName.83_name; char* name
	}, ; 84
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a7a, ; name: n_OnAudioAttributesChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_AudioAttributes__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.84_name; char* name
	}, ; 85
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a7b, ; name: n_OnAudioCodecError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.85_name; char* name
	}, ; 86
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a7c, ; name: n_OnAudioDecoderInitializedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_J_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.86_name; char* name
	}, ; 87
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a7d, ; name: n_OnAudioDecoderInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_JJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64,Int64)
		ptr @.MarshalMethodName.87_name; char* name
	}, ; 88
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a7e, ; name: n_OnAudioDecoderReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.88_name; char* name
	}, ; 89
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a7f, ; name: n_OnAudioDisabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.89_name; char* name
	}, ; 90
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a80, ; name: n_OnAudioEnabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.90_name; char* name
	}, ; 91
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a81, ; name: n_OnAudioInputFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Format_Landroidx_media3_exoplayer_DecoderReuseEvaluation__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.91_name; char* name
	}, ; 92
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a82, ; name: n_OnAudioPositionAdvancing_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.92_name; char* name
	}, ; 93
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a83, ; name: n_OnAudioSessionIdChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.93_name; char* name
	}, ; 94
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a84, ; name: n_OnAudioSinkError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.94_name; char* name
	}, ; 95
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a85, ; name: n_OnAudioTrackInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.95_name; char* name
	}, ; 96
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a86, ; name: n_OnAudioTrackReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.96_name; char* name
	}, ; 97
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a87, ; name: n_OnAudioUnderrun_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJJ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int64,Int64)
		ptr @.MarshalMethodName.97_name; char* name
	}, ; 98
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a88, ; name: n_OnAvailableCommandsChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Player_Commands__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.98_name; char* name
	}, ; 99
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a89, ; name: n_OnBandwidthEstimate_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJJ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int64,Int64)
		ptr @.MarshalMethodName.99_name; char* name
	}, ; 100
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a8a, ; name: n_OnCues_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_text_CueGroup__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.100_name; char* name
	}, ; 101
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a8b, ; name: n_OnCuesDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_util_List__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.101_name; char* name
	}, ; 102
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a8c, ; name: n_OnDeviceInfoChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_DeviceInfo__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.102_name; char* name
	}, ; 103
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a8d, ; name: n_OnDeviceVolumeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IZ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,SByte)
		ptr @.MarshalMethodName.103_name; char* name
	}, ; 104
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a8e, ; name: n_OnDownstreamFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.104_name; char* name
	}, ; 105
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a8f, ; name: n_OnDrmKeysLoaded_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.105_name; char* name
	}, ; 106
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a90, ; name: n_OnDrmKeysLoaded2_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_drm_KeyRequestInfo__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.106_name; char* name
	}, ; 107
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a91, ; name: n_OnDrmKeysRemoved_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.107_name; char* name
	}, ; 108
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a92, ; name: n_OnDrmKeysRestored_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.108_name; char* name
	}, ; 109
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a93, ; name: n_OnDrmSessionAcquiredDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.109_name; char* name
	}, ; 110
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a94, ; name: n_OnDrmSessionAcquired_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.110_name; char* name
	}, ; 111
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a95, ; name: n_OnDrmSessionManagerError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.111_name; char* name
	}, ; 112
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a96, ; name: n_OnDrmSessionReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.112_name; char* name
	}, ; 113
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a97, ; name: n_OnDroppedSeeksWhileScrubbing_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.113_name; char* name
	}, ; 114
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a98, ; name: n_OnDroppedVideoFrames_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int64)
		ptr @.MarshalMethodName.114_name; char* name
	}, ; 115
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a99, ; name: n_OnEvents_Landroidx_media3_common_Player_Landroidx_media3_exoplayer_analytics_AnalyticsListener_Events__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.115_name; char* name
	}, ; 116
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a9a, ; name: n_OnIsLoadingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.116_name; char* name
	}, ; 117
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a9b, ; name: n_OnIsPlayingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.117_name; char* name
	}, ; 118
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a9c, ; name: n_OnLoadCanceled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.118_name; char* name
	}, ; 119
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a9d, ; name: n_OnLoadCompleted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.119_name; char* name
	}, ; 120
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a9e, ; name: n_OnLoadError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData_Ljava_io_IOException_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.120_name; char* name
	}, ; 121
	%struct.MarshalMethodName {
		i64 u0x0000000b06000a9f, ; name: n_OnLoadStarted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.121_name; char* name
	}, ; 122
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aa0, ; name: n_OnLoadingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.122_name; char* name
	}, ; 123
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aa1, ; name: n_OnMaxSeekToPreviousPositionChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.123_name; char* name
	}, ; 124
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aa2, ; name: n_OnMediaItemTransition_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaItem_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.124_name; char* name
	}, ; 125
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aa3, ; name: n_OnMediaMetadataChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.125_name; char* name
	}, ; 126
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aa4, ; name: n_OnMetadata_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Metadata__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.126_name; char* name
	}, ; 127
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aa5, ; name: n_OnPlayWhenReadyChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_ZI_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte,Int32)
		ptr @.MarshalMethodName.127_name; char* name
	}, ; 128
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aa6, ; name: n_OnPlaybackParametersChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackParameters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.128_name; char* name
	}, ; 129
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aa7, ; name: n_OnPlaybackStateChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.129_name; char* name
	}, ; 130
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aa8, ; name: n_OnPlaybackSuppressionReasonChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.130_name; char* name
	}, ; 131
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aa9, ; name: n_OnPlayerError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.131_name; char* name
	}, ; 132
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aaa, ; name: n_OnPlayerErrorChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.132_name; char* name
	}, ; 133
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aab, ; name: n_OnPlayerReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.133_name; char* name
	}, ; 134
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aac, ; name: n_OnPlayerStateChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_ZI_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte,Int32)
		ptr @.MarshalMethodName.134_name; char* name
	}, ; 135
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aad, ; name: n_OnPlaylistMetadataChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.135_name; char* name
	}, ; 136
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aae, ; name: n_OnPositionDiscontinuity_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Player_PositionInfo_Landroidx_media3_common_Player_PositionInfo_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.136_name; char* name
	}, ; 137
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aaf, ; name: n_OnPositionDiscontinuityDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.137_name; char* name
	}, ; 138
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ab0, ; name: n_OnRenderedFirstFrame_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Object_J_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.138_name; char* name
	}, ; 139
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ab1, ; name: n_OnRendererReadyChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IIZ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,SByte)
		ptr @.MarshalMethodName.139_name; char* name
	}, ; 140
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ab2, ; name: n_OnRepeatModeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.140_name; char* name
	}, ; 141
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ab3, ; name: n_OnSeekBackIncrementChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.141_name; char* name
	}, ; 142
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ab4, ; name: n_OnSeekForwardIncrementChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.142_name; char* name
	}, ; 143
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ab5, ; name: n_OnSeekStarted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.143_name; char* name
	}, ; 144
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ab6, ; name: n_OnShuffleModeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.144_name; char* name
	}, ; 145
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ab7, ; name: n_OnSkipSilenceEnabledChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.145_name; char* name
	}, ; 146
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ab8, ; name: n_OnSurfaceSizeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.146_name; char* name
	}, ; 147
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ab9, ; name: n_OnTimelineChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.147_name; char* name
	}, ; 148
	%struct.MarshalMethodName {
		i64 u0x0000000b06000aba, ; name: n_OnTrackSelectionParametersChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_TrackSelectionParameters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.148_name; char* name
	}, ; 149
	%struct.MarshalMethodName {
		i64 u0x0000000b06000abb, ; name: n_OnTracksChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Tracks__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.149_name; char* name
	}, ; 150
	%struct.MarshalMethodName {
		i64 u0x0000000b06000abc, ; name: n_OnUpstreamDiscarded_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.150_name; char* name
	}, ; 151
	%struct.MarshalMethodName {
		i64 u0x0000000b06000abd, ; name: n_OnVideoCodecError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.151_name; char* name
	}, ; 152
	%struct.MarshalMethodName {
		i64 u0x0000000b06000abe, ; name: n_OnVideoDecoderInitializedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_J_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.152_name; char* name
	}, ; 153
	%struct.MarshalMethodName {
		i64 u0x0000000b06000abf, ; name: n_OnVideoDecoderInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_JJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64,Int64)
		ptr @.MarshalMethodName.153_name; char* name
	}, ; 154
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ac0, ; name: n_OnVideoDecoderReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.154_name; char* name
	}, ; 155
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ac1, ; name: n_OnVideoDisabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.155_name; char* name
	}, ; 156
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ac2, ; name: n_OnVideoEnabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.156_name; char* name
	}, ; 157
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ac3, ; name: n_OnVideoFrameProcessingOffset_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_JI_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64,Int32)
		ptr @.MarshalMethodName.157_name; char* name
	}, ; 158
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ac4, ; name: n_OnVideoInputFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Format_Landroidx_media3_exoplayer_DecoderReuseEvaluation__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.158_name; char* name
	}, ; 159
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ac5, ; name: n_OnVideoSizeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_VideoSize__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.159_name; char* name
	}, ; 160
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ac6, ; name: n_OnVideoSizeChangedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IIIF_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,Int32,Single)
		ptr @.MarshalMethodName.160_name; char* name
	}, ; 161
	%struct.MarshalMethodName {
		i64 u0x0000000b06000ac7, ; name: n_OnVolumeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_F_mm_wrapper(IntPtr,IntPtr,IntPtr,Single)
		ptr @.MarshalMethodName.161_name; char* name
	}, ; 162
	%struct.MarshalMethodName {
		i64 u0x00000065060006af, ; name: n_OnPrepared_Landroid_media_MediaPlayer__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.162_name; char* name
	}, ; 163
	%struct.MarshalMethodName {
		i64 u0x00000065060006a3, ; name: n_OnInfo_Landroid_media_MediaPlayer_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.163_name; char* name
	}, ; 164
	%struct.MarshalMethodName {
		i64 u0x0000006506000697, ; name: n_OnError_Landroid_media_MediaPlayer_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.164_name; char* name
	}, ; 165
	%struct.MarshalMethodName {
		i64 u0x000000650600067f, ; name: n_OnBufferingUpdate_Landroid_media_MediaPlayer_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.165_name; char* name
	}, ; 166
	%struct.MarshalMethodName {
		i64 u0x000000650600068b, ; name: n_OnCompletion_Landroid_media_MediaPlayer__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.166_name; char* name
	}, ; 167
	%struct.MarshalMethodName {
		i64 u0x0000006506001063, ; name: n_OnReceive_Landroid_content_Context_Landroid_content_Intent__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.167_name; char* name
	}, ; 168
	%struct.MarshalMethodName {
		i64 u0x0000006506001959, ; name: n_UncaughtException_Ljava_lang_Thread_Ljava_lang_Throwable__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.168_name; char* name
	}, ; 169
	%struct.MarshalMethodName {
		i64 u0x00000065060011b5, ; name: n_OnCreate_Landroid_os_Bundle__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.169_name; char* name
	}, ; 170
	%struct.MarshalMethodName {
		i64 u0x00000065060011b6, ; name: n_OnResume_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.170_name; char* name
	}, ; 171
	%struct.MarshalMethodName {
		i64 u0x00000065060011b7, ; name: n_OnPause_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.171_name; char* name
	}, ; 172
	%struct.MarshalMethodName {
		i64 u0x00000065060011b8, ; name: n_OnTrimMemory_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.172_name; char* name
	}, ; 173
	%struct.MarshalMethodName {
		i64 u0x00000065060011b9, ; name: n_OnDestroy_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.173_name; char* name
	}, ; 174
	%struct.MarshalMethodName {
		i64 u0x00000065060011ba, ; name: n_OnKeyDown_ILandroid_view_KeyEvent__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr)
		ptr @.MarshalMethodName.174_name; char* name
	}, ; 175
	%struct.MarshalMethodName {
		i64 u0x00000065060011bb, ; name: n_OnKeyUp_ILandroid_view_KeyEvent__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr)
		ptr @.MarshalMethodName.175_name; char* name
	}, ; 176
	%struct.MarshalMethodName {
		i64 u0x00000065060011bc, ; name: n_OnKeyLongPress_ILandroid_view_KeyEvent__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr)
		ptr @.MarshalMethodName.176_name; char* name
	}, ; 177
	%struct.MarshalMethodName {
		i64 u0x0000006506000ba7, ; name: n_OnSurfaceTextureAvailable_Landroid_graphics_SurfaceTexture_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.177_name; char* name
	}, ; 178
	%struct.MarshalMethodName {
		i64 u0x0000006506000ba8, ; name: n_OnSurfaceTextureDestroyed_Landroid_graphics_SurfaceTexture__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.178_name; char* name
	}, ; 179
	%struct.MarshalMethodName {
		i64 u0x0000006506000ba9, ; name: n_OnSurfaceTextureSizeChanged_Landroid_graphics_SurfaceTexture_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.179_name; char* name
	}, ; 180
	%struct.MarshalMethodName {
		i64 u0x0000006506000baa, ; name: n_OnSurfaceTextureUpdated_Landroid_graphics_SurfaceTexture__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.180_name; char* name
	}, ; 181
	%struct.MarshalMethodName {
		i64 u0x00000065060010be, ; name: n_OnCancel_Landroid_content_DialogInterface__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.181_name; char* name
	}, ; 182
	%struct.MarshalMethodName {
		i64 u0x00000065060010ca, ; name: n_OnDismiss_Landroid_content_DialogInterface__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.182_name; char* name
	}, ; 183
	%struct.MarshalMethodName {
		i64 u0x00000065060003f9, ; name: n_GetCount_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.183_name; char* name
	}, ; 184
	%struct.MarshalMethodName {
		i64 u0x00000065060003fa, ; name: n_GetItem_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.184_name; char* name
	}, ; 185
	%struct.MarshalMethodName {
		i64 u0x00000065060003fb, ; name: n_GetItemId_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.185_name; char* name
	}, ; 186
	%struct.MarshalMethodName {
		i64 u0x00000065060003fc, ; name: n_GetView_ILandroid_view_View_Landroid_view_ViewGroup__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr,IntPtr)
		ptr @.MarshalMethodName.186_name; char* name
	}, ; 187
	%struct.MarshalMethodName {
		i64 u0x00000065060007af, ; name: n_OnMeasure_II_mm_wrapper(IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.187_name; char* name
	}, ; 188
	%struct.MarshalMethodName {
		i64 u0x0000006506000c26, ; name: n_OnLayout_ZIIII_mm_wrapper(IntPtr,IntPtr,SByte,Int32,Int32,Int32,Int32)
		ptr @.MarshalMethodName.188_name; char* name
	}, ; 189
	%struct.MarshalMethodName {
		i64 u0x0000006506000f3e, ; name: n_OnAvailable_Landroid_net_Network__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.189_name; char* name
	}, ; 190
	%struct.MarshalMethodName {
		i64 u0x0000006506000f3f, ; name: n_OnLost_Landroid_net_Network__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.190_name; char* name
	}, ; 191
	%struct.MarshalMethodName {
		i64 u0x0000006506001a95, ; name: n_Activate_mm(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.191_name; char* name
	}, ; 192
	%struct.MarshalMethodName {
		i64 u0x0000000000000000, ; name: 
		ptr @.MarshalMethodName.192_name; char* name
	} ; 193
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 4

; Marshal methods backing fields, pointers to native functions
@native_cb_checkClientTrusted_0_0_60002b6 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_checkServerTrusted_0_0_60002b7 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getAcceptedIssuers_0_0_60002b8 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getApplicationBufferSize_0_1_6000268 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getCipherSuite_0_1_6000269 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getCreationTime_0_1_600026a = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_isValid_0_1_600026b = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getLastAccessedTime_0_1_600026c = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getLocalPrincipal_0_1_600026d = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getPacketBufferSize_0_1_600026e = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getPeerHost_0_1_600026f = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getPeerPort_0_1_6000270 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getPeerPrincipal_0_1_6000271 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getProtocol_0_1_6000272 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getSessionContext_0_1_6000273 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getId_0_1_6000274 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getLocalCertificates_0_1_6000275 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getPeerCertificateChain_0_1_6000276 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getPeerCertificates_0_1_6000277 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getValue_0_1_6000278 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getValueNames_0_1_6000279 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_invalidate_0_1_600027a = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_putValue_0_1_600027b = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_removeValue_0_1_600027c = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_verify_0_2_6000218 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onItemClick_0_3_6000387 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onClick_0_4_60007c2 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onFocusChange_0_5_60007d4 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onLayoutChange_0_6_60007e8 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onLongClick_0_7_60007ff = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onLongClickUseDefaultHapticFeedback_0_8_60007f4 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_close_0_9_60013e1 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_read_0_9_60013e2 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_read_0_9_60013e3 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_read_0_9_60013e4 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_equals_0_10_6001906 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_hashCode_0_10_6001907 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_toString_0_10_6001908 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_close_0_11_6001410 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_flush_0_11_6001411 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_write_0_11_6001412 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_write_0_11_6001413 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_write_0_11_6001414 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_run_0_12_60019e1 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onBytesTransferred_1_13_600011c = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onTransferEnd_1_13_600011d = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onTransferInitializing_1_13_600011e = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onTransferStart_1_13_600011f = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioAttributesChanged_2_14_60002f6 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioSessionIdChanged_2_14_60002f7 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAvailableCommandsChanged_2_14_60002f8 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onCues_2_14_60002f9 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onCues_2_14_60002fa = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDeviceInfoChanged_2_14_60002fb = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDeviceVolumeChanged_2_14_60002fc = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onEvents_2_14_60002fd = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onIsLoadingChanged_2_14_60002fe = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onIsPlayingChanged_2_14_60002ff = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onLoadingChanged_2_14_6000300 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onMaxSeekToPreviousPositionChanged_2_14_6000301 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onMediaItemTransition_2_14_6000302 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onMediaMetadataChanged_2_14_6000303 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onMetadata_2_14_6000304 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlayWhenReadyChanged_2_14_6000305 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlaybackParametersChanged_2_14_6000306 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlaybackStateChanged_2_14_6000307 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlaybackSuppressionReasonChanged_2_14_6000308 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlayerError_2_14_6000309 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlayerErrorChanged_2_14_600030a = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlayerStateChanged_2_14_600030b = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlaylistMetadataChanged_2_14_600030c = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPositionDiscontinuity_2_14_600030d = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onRenderedFirstFrame_2_14_600030e = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onRepeatModeChanged_2_14_600030f = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSeekBackIncrementChanged_2_14_6000310 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSeekForwardIncrementChanged_2_14_6000311 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onShuffleModeEnabledChanged_2_14_6000312 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSkipSilenceEnabledChanged_2_14_6000313 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSurfaceSizeChanged_2_14_6000314 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onTimelineChanged_2_14_6000315 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onTrackSelectionParametersChanged_2_14_6000316 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onTracksChanged_2_14_6000317 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVideoSizeChanged_2_14_6000318 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVolumeChanged_2_14_6000319 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVideoFrameAboutToBeRendered_3_15_6000aea = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioAttributesChanged_3_16_6000a7a = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioCodecError_3_16_6000a7b = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioDecoderInitialized_3_16_6000a7c = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioDecoderInitialized_3_16_6000a7d = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioDecoderReleased_3_16_6000a7e = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioDisabled_3_16_6000a7f = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioEnabled_3_16_6000a80 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioInputFormatChanged_3_16_6000a81 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioPositionAdvancing_3_16_6000a82 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioSessionIdChanged_3_16_6000a83 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioSinkError_3_16_6000a84 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioTrackInitialized_3_16_6000a85 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioTrackReleased_3_16_6000a86 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAudioUnderrun_3_16_6000a87 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAvailableCommandsChanged_3_16_6000a88 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onBandwidthEstimate_3_16_6000a89 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onCues_3_16_6000a8a = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onCues_3_16_6000a8b = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDeviceInfoChanged_3_16_6000a8c = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDeviceVolumeChanged_3_16_6000a8d = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDownstreamFormatChanged_3_16_6000a8e = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDrmKeysLoaded_3_16_6000a8f = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDrmKeysLoaded_3_16_6000a90 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDrmKeysRemoved_3_16_6000a91 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDrmKeysRestored_3_16_6000a92 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDrmSessionAcquired_3_16_6000a93 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDrmSessionAcquired_3_16_6000a94 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDrmSessionManagerError_3_16_6000a95 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDrmSessionReleased_3_16_6000a96 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDroppedSeeksWhileScrubbing_3_16_6000a97 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDroppedVideoFrames_3_16_6000a98 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onEvents_3_16_6000a99 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onIsLoadingChanged_3_16_6000a9a = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onIsPlayingChanged_3_16_6000a9b = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onLoadCanceled_3_16_6000a9c = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onLoadCompleted_3_16_6000a9d = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onLoadError_3_16_6000a9e = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onLoadStarted_3_16_6000a9f = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onLoadingChanged_3_16_6000aa0 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onMaxSeekToPreviousPositionChanged_3_16_6000aa1 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onMediaItemTransition_3_16_6000aa2 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onMediaMetadataChanged_3_16_6000aa3 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onMetadata_3_16_6000aa4 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlayWhenReadyChanged_3_16_6000aa5 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlaybackParametersChanged_3_16_6000aa6 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlaybackStateChanged_3_16_6000aa7 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlaybackSuppressionReasonChanged_3_16_6000aa8 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlayerError_3_16_6000aa9 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlayerErrorChanged_3_16_6000aaa = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlayerReleased_3_16_6000aab = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlayerStateChanged_3_16_6000aac = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPlaylistMetadataChanged_3_16_6000aad = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPositionDiscontinuity_3_16_6000aae = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPositionDiscontinuity_3_16_6000aaf = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onRenderedFirstFrame_3_16_6000ab0 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onRendererReadyChanged_3_16_6000ab1 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onRepeatModeChanged_3_16_6000ab2 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSeekBackIncrementChanged_3_16_6000ab3 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSeekForwardIncrementChanged_3_16_6000ab4 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSeekStarted_3_16_6000ab5 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onShuffleModeChanged_3_16_6000ab6 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSkipSilenceEnabledChanged_3_16_6000ab7 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSurfaceSizeChanged_3_16_6000ab8 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onTimelineChanged_3_16_6000ab9 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onTrackSelectionParametersChanged_3_16_6000aba = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onTracksChanged_3_16_6000abb = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onUpstreamDiscarded_3_16_6000abc = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVideoCodecError_3_16_6000abd = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVideoDecoderInitialized_3_16_6000abe = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVideoDecoderInitialized_3_16_6000abf = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVideoDecoderReleased_3_16_6000ac0 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVideoDisabled_3_16_6000ac1 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVideoEnabled_3_16_6000ac2 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVideoFrameProcessingOffset_3_16_6000ac3 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVideoInputFormatChanged_3_16_6000ac4 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVideoSizeChanged_3_16_6000ac5 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVideoSizeChanged_3_16_6000ac6 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onVolumeChanged_3_16_6000ac7 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPrepared_0_17_60006af = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onInfo_0_18_60006a3 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onError_0_19_6000697 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onBufferingUpdate_0_20_600067f = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onCompletion_0_21_600068b = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onReceive_0_22_6001063 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_uncaughtException_0_23_6001959 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onCreate_0_24_60011b5 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onResume_0_24_60011b6 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onPause_0_24_60011b7 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onTrimMemory_0_24_60011b8 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDestroy_0_24_60011b9 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onKeyDown_0_24_60011ba = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onKeyUp_0_24_60011bb = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onKeyLongPress_0_24_60011bc = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSurfaceTextureAvailable_0_25_6000ba7 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSurfaceTextureDestroyed_0_25_6000ba8 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSurfaceTextureSizeChanged_0_25_6000ba9 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onSurfaceTextureUpdated_0_25_6000baa = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onCancel_0_26_60010be = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onDismiss_0_27_60010ca = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getCount_0_28_60003f9 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getItem_0_28_60003fa = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getItemId_0_28_60003fb = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_getView_0_28_60003fc = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onMeasure_0_29_60007af = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onLayout_0_30_6000c26 = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onAvailable_0_31_6000f3e = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_onLost_0_31_6000f3f = internal dso_local unnamed_addr global ptr null, align 4
@native_cb_activate_0_32_6001a95 = internal dso_local unnamed_addr global ptr null, align 4

; Functions

; Function attributes: memory(write, argmem: none, inaccessiblemem: none) "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" nofree norecurse nosync nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.mm.33)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 4, !tbaa !3
	ret void
}

; Method: System.Void Javax.Net.Ssl.IX509TrustManagerInvoker::n_CheckClientTrusted_arrayLjava_security_cert_X509Certificate_Ljava_lang_String__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Javax.Net.Ssl.IX509TrustManager::CheckClientTrusted(Java.Security.Cert.X509Certificate[],System.String)
; Implemented: System.Void Javax.Net.Ssl.IX509TrustManager::CheckClientTrusted(Java.Security.Cert.X509Certificate[],System.String)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_n_1checkClientTrusted(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_checkClientTrusted_0_0_60002b6, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 0, i32 noundef 100663990, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_checkClientTrusted_0_0_60002b6)
	%cb2 = load ptr, ptr @native_cb_checkClientTrusted_0_0_60002b6, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void Javax.Net.Ssl.IX509TrustManagerInvoker::n_CheckServerTrusted_arrayLjava_security_cert_X509Certificate_Ljava_lang_String__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Javax.Net.Ssl.IX509TrustManager::CheckServerTrusted(Java.Security.Cert.X509Certificate[],System.String)
; Implemented: System.Void Javax.Net.Ssl.IX509TrustManager::CheckServerTrusted(Java.Security.Cert.X509Certificate[],System.String)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_n_1checkServerTrusted(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_checkServerTrusted_0_0_60002b7, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 0, i32 noundef 100663991, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_checkServerTrusted_0_0_60002b7)
	%cb2 = load ptr, ptr @native_cb_checkServerTrusted_0_0_60002b7, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.IntPtr Javax.Net.Ssl.IX509TrustManagerInvoker::n_GetAcceptedIssuers_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: Java.Security.Cert.X509Certificate[] Javax.Net.Ssl.IX509TrustManager::GetAcceptedIssuers()
; Implemented: Java.Security.Cert.X509Certificate[] Javax.Net.Ssl.IX509TrustManager::GetAcceptedIssuers()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_n_1getAcceptedIssuers(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getAcceptedIssuers_0_0_60002b8, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 0, i32 noundef 100663992, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getAcceptedIssuers_0_0_60002b8)
	%cb2 = load ptr, ptr @native_cb_getAcceptedIssuers_0_0_60002b8, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.Int32 Javax.Net.Ssl.ISSLSessionInvoker::n_GetApplicationBufferSize_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int32 Javax.Net.Ssl.ISSLSession::get_ApplicationBufferSize()
; Implemented: System.Int32 Javax.Net.Ssl.ISSLSession::get_ApplicationBufferSize()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i32 @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getApplicationBufferSize(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getApplicationBufferSize_0_1_6000268, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663912, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getApplicationBufferSize_0_1_6000268)
	%cb2 = load ptr, ptr @native_cb_getApplicationBufferSize_0_1_6000268, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i32 %fn(ptr noundef %env, ptr noundef %klass)
	ret i32 %1
}

; Method: System.IntPtr Javax.Net.Ssl.ISSLSessionInvoker::n_GetCipherSuite_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.String Javax.Net.Ssl.ISSLSession::get_CipherSuite()
; Implemented: System.String Javax.Net.Ssl.ISSLSession::get_CipherSuite()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getCipherSuite(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getCipherSuite_0_1_6000269, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663913, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getCipherSuite_0_1_6000269)
	%cb2 = load ptr, ptr @native_cb_getCipherSuite_0_1_6000269, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.Int64 Javax.Net.Ssl.ISSLSessionInvoker::n_GetCreationTime_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int64 Javax.Net.Ssl.ISSLSession::get_CreationTime()
; Implemented: System.Int64 Javax.Net.Ssl.ISSLSession::get_CreationTime()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i64 @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getCreationTime(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getCreationTime_0_1_600026a, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663914, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getCreationTime_0_1_600026a)
	%cb2 = load ptr, ptr @native_cb_getCreationTime_0_1_600026a, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i64 %fn(ptr noundef %env, ptr noundef %klass)
	ret i64 %1
}

; Method: System.SByte Javax.Net.Ssl.ISSLSessionInvoker::n_IsValid_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Javax.Net.Ssl.ISSLSession::get_IsValid()
; Implemented: System.Boolean Javax.Net.Ssl.ISSLSession::get_IsValid()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1isValid(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_isValid_0_1_600026b, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663915, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_isValid_0_1_600026b)
	%cb2 = load ptr, ptr @native_cb_isValid_0_1_600026b, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass)
	ret i1 %1
}

; Method: System.Int64 Javax.Net.Ssl.ISSLSessionInvoker::n_GetLastAccessedTime_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int64 Javax.Net.Ssl.ISSLSession::get_LastAccessedTime()
; Implemented: System.Int64 Javax.Net.Ssl.ISSLSession::get_LastAccessedTime()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i64 @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getLastAccessedTime(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getLastAccessedTime_0_1_600026c, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663916, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getLastAccessedTime_0_1_600026c)
	%cb2 = load ptr, ptr @native_cb_getLastAccessedTime_0_1_600026c, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i64 %fn(ptr noundef %env, ptr noundef %klass)
	ret i64 %1
}

; Method: System.IntPtr Javax.Net.Ssl.ISSLSessionInvoker::n_GetLocalPrincipal_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: Java.Security.IPrincipal Javax.Net.Ssl.ISSLSession::get_LocalPrincipal()
; Implemented: Java.Security.IPrincipal Javax.Net.Ssl.ISSLSession::get_LocalPrincipal()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getLocalPrincipal(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getLocalPrincipal_0_1_600026d, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663917, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getLocalPrincipal_0_1_600026d)
	%cb2 = load ptr, ptr @native_cb_getLocalPrincipal_0_1_600026d, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.Int32 Javax.Net.Ssl.ISSLSessionInvoker::n_GetPacketBufferSize_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int32 Javax.Net.Ssl.ISSLSession::get_PacketBufferSize()
; Implemented: System.Int32 Javax.Net.Ssl.ISSLSession::get_PacketBufferSize()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i32 @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getPacketBufferSize(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getPacketBufferSize_0_1_600026e, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663918, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getPacketBufferSize_0_1_600026e)
	%cb2 = load ptr, ptr @native_cb_getPacketBufferSize_0_1_600026e, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i32 %fn(ptr noundef %env, ptr noundef %klass)
	ret i32 %1
}

; Method: System.IntPtr Javax.Net.Ssl.ISSLSessionInvoker::n_GetPeerHost_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.String Javax.Net.Ssl.ISSLSession::get_PeerHost()
; Implemented: System.String Javax.Net.Ssl.ISSLSession::get_PeerHost()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getPeerHost(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getPeerHost_0_1_600026f, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663919, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getPeerHost_0_1_600026f)
	%cb2 = load ptr, ptr @native_cb_getPeerHost_0_1_600026f, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.Int32 Javax.Net.Ssl.ISSLSessionInvoker::n_GetPeerPort_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int32 Javax.Net.Ssl.ISSLSession::get_PeerPort()
; Implemented: System.Int32 Javax.Net.Ssl.ISSLSession::get_PeerPort()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i32 @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getPeerPort(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getPeerPort_0_1_6000270, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663920, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getPeerPort_0_1_6000270)
	%cb2 = load ptr, ptr @native_cb_getPeerPort_0_1_6000270, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i32 %fn(ptr noundef %env, ptr noundef %klass)
	ret i32 %1
}

; Method: System.IntPtr Javax.Net.Ssl.ISSLSessionInvoker::n_GetPeerPrincipal_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: Java.Security.IPrincipal Javax.Net.Ssl.ISSLSession::get_PeerPrincipal()
; Implemented: Java.Security.IPrincipal Javax.Net.Ssl.ISSLSession::get_PeerPrincipal()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getPeerPrincipal(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getPeerPrincipal_0_1_6000271, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663921, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getPeerPrincipal_0_1_6000271)
	%cb2 = load ptr, ptr @native_cb_getPeerPrincipal_0_1_6000271, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.IntPtr Javax.Net.Ssl.ISSLSessionInvoker::n_GetProtocol_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.String Javax.Net.Ssl.ISSLSession::get_Protocol()
; Implemented: System.String Javax.Net.Ssl.ISSLSession::get_Protocol()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getProtocol(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getProtocol_0_1_6000272, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663922, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getProtocol_0_1_6000272)
	%cb2 = load ptr, ptr @native_cb_getProtocol_0_1_6000272, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.IntPtr Javax.Net.Ssl.ISSLSessionInvoker::n_GetSessionContext_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: Javax.Net.Ssl.ISSLSessionContext Javax.Net.Ssl.ISSLSession::get_SessionContext()
; Implemented: Javax.Net.Ssl.ISSLSessionContext Javax.Net.Ssl.ISSLSession::get_SessionContext()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getSessionContext(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getSessionContext_0_1_6000273, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663923, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getSessionContext_0_1_6000273)
	%cb2 = load ptr, ptr @native_cb_getSessionContext_0_1_6000273, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.IntPtr Javax.Net.Ssl.ISSLSessionInvoker::n_GetId_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Byte[] Javax.Net.Ssl.ISSLSession::GetId()
; Implemented: System.Byte[] Javax.Net.Ssl.ISSLSession::GetId()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getId(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getId_0_1_6000274, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663924, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getId_0_1_6000274)
	%cb2 = load ptr, ptr @native_cb_getId_0_1_6000274, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.IntPtr Javax.Net.Ssl.ISSLSessionInvoker::n_GetLocalCertificates_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: Java.Security.Cert.Certificate[] Javax.Net.Ssl.ISSLSession::GetLocalCertificates()
; Implemented: Java.Security.Cert.Certificate[] Javax.Net.Ssl.ISSLSession::GetLocalCertificates()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getLocalCertificates(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getLocalCertificates_0_1_6000275, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663925, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getLocalCertificates_0_1_6000275)
	%cb2 = load ptr, ptr @native_cb_getLocalCertificates_0_1_6000275, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.IntPtr Javax.Net.Ssl.ISSLSessionInvoker::n_GetPeerCertificateChain_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: Javax.Security.Cert.X509Certificate[] Javax.Net.Ssl.ISSLSession::GetPeerCertificateChain()
; Implemented: Javax.Security.Cert.X509Certificate[] Javax.Net.Ssl.ISSLSession::GetPeerCertificateChain()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getPeerCertificateChain(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getPeerCertificateChain_0_1_6000276, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663926, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getPeerCertificateChain_0_1_6000276)
	%cb2 = load ptr, ptr @native_cb_getPeerCertificateChain_0_1_6000276, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.IntPtr Javax.Net.Ssl.ISSLSessionInvoker::n_GetPeerCertificates_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: Java.Security.Cert.Certificate[] Javax.Net.Ssl.ISSLSession::GetPeerCertificates()
; Implemented: Java.Security.Cert.Certificate[] Javax.Net.Ssl.ISSLSession::GetPeerCertificates()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getPeerCertificates(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getPeerCertificates_0_1_6000277, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663927, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getPeerCertificates_0_1_6000277)
	%cb2 = load ptr, ptr @native_cb_getPeerCertificates_0_1_6000277, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.IntPtr Javax.Net.Ssl.ISSLSessionInvoker::n_GetValue_Ljava_lang_String__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: Java.Lang.Object Javax.Net.Ssl.ISSLSession::GetValue(System.String)
; Implemented: Java.Lang.Object Javax.Net.Ssl.ISSLSession::GetValue(System.String)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getValue(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getValue_0_1_6000278, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663928, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getValue_0_1_6000278)
	%cb2 = load ptr, ptr @native_cb_getValue_0_1_6000278, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	%2 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret ptr %2
}

; Method: System.IntPtr Javax.Net.Ssl.ISSLSessionInvoker::n_GetValueNames_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.String[] Javax.Net.Ssl.ISSLSession::GetValueNames()
; Implemented: System.String[] Javax.Net.Ssl.ISSLSession::GetValueNames()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1getValueNames(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getValueNames_0_1_6000279, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663929, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getValueNames_0_1_6000279)
	%cb2 = load ptr, ptr @native_cb_getValueNames_0_1_6000279, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.Void Javax.Net.Ssl.ISSLSessionInvoker::n_Invalidate_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Javax.Net.Ssl.ISSLSession::Invalidate()
; Implemented: System.Void Javax.Net.Ssl.ISSLSession::Invalidate()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1invalidate(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_invalidate_0_1_600027a, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663930, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_invalidate_0_1_600027a)
	%cb2 = load ptr, ptr @native_cb_invalidate_0_1_600027a, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void Javax.Net.Ssl.ISSLSessionInvoker::n_PutValue_Ljava_lang_String_Ljava_lang_Object__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Javax.Net.Ssl.ISSLSession::PutValue(System.String,Java.Lang.Object)
; Implemented: System.Void Javax.Net.Ssl.ISSLSession::PutValue(System.String,Java.Lang.Object)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1putValue(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_putValue_0_1_600027b, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663931, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_putValue_0_1_600027b)
	%cb2 = load ptr, ptr @native_cb_putValue_0_1_600027b, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void Javax.Net.Ssl.ISSLSessionInvoker::n_RemoveValue_Ljava_lang_String__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Javax.Net.Ssl.ISSLSession::RemoveValue(System.String)
; Implemented: System.Void Javax.Net.Ssl.ISSLSession::RemoveValue(System.String)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_xamarin_android_net_ServerCertificateCustomValidator_1TrustManager_1FakeSSLSession_n_1removeValue(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_removeValue_0_1_600027c, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 1, i32 noundef 100663932, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_removeValue_0_1_600027c)
	%cb2 = load ptr, ptr @native_cb_removeValue_0_1_600027c, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.SByte Javax.Net.Ssl.IHostnameVerifierInvoker::n_Verify_Ljava_lang_String_Ljavax_net_ssl_SSLSession__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Javax.Net.Ssl.IHostnameVerifier::Verify(System.String,Javax.Net.Ssl.ISSLSession)
; Implemented: System.Boolean Javax.Net.Ssl.IHostnameVerifier::Verify(System.String,Javax.Net.Ssl.ISSLSession)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_xamarin_android_net_ServerCertificateCustomValidator_1AlwaysAcceptingHostnameVerifier_n_1verify(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_verify_0_2_6000218, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 2, i32 noundef 100663832, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_verify_0_2_6000218)
	%cb2 = load ptr, ptr @native_cb_verify_0_2_6000218, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	%3 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret i1 %3
}

; Method: System.Void Android.Widget.AdapterView/IOnItemClickListenerInvoker::n_OnItemClick_Landroid_widget_AdapterView_Landroid_view_View_IJ_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int64)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Widget.AdapterView/IOnItemClickListener::OnItemClick(Android.Widget.AdapterView,Android.Views.View,System.Int32,System.Int64)
; Implemented: System.Void Android.Widget.AdapterView/IOnItemClickListener::OnItemClick(Android.Widget.AdapterView,Android.Views.View,System.Int32,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_widget_AdapterView_1OnItemClickListenerImplementor_n_1onItemClick(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i32 noundef %2, i64 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onItemClick_0_3_6000387, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 3, i32 noundef 100664199, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onItemClick_0_3_6000387)
	%cb2 = load ptr, ptr @native_cb_onItemClick_0_3_6000387, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i32 noundef %2, i64 noundef %3)
	ret void
}

; Method: System.Void Android.Views.View/IOnClickListenerInvoker::n_OnClick_Landroid_view_View__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View/IOnClickListener::OnClick(Android.Views.View)
; Implemented: System.Void Android.Views.View/IOnClickListener::OnClick(Android.Views.View)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_view_View_1OnClickListenerImplementor_n_1onClick(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onClick_0_4_60007c2, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 4, i32 noundef 100665282, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onClick_0_4_60007c2)
	%cb2 = load ptr, ptr @native_cb_onClick_0_4_60007c2, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void Android.Views.View/IOnFocusChangeListenerInvoker::n_OnFocusChange_Landroid_view_View_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View/IOnFocusChangeListener::OnFocusChange(Android.Views.View,System.Boolean)
; Implemented: System.Void Android.Views.View/IOnFocusChangeListener::OnFocusChange(Android.Views.View,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_view_View_1OnFocusChangeListenerImplementor_n_1onFocusChange(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onFocusChange_0_5_60007d4, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 5, i32 noundef 100665300, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onFocusChange_0_5_60007d4)
	%cb2 = load ptr, ptr @native_cb_onFocusChange_0_5_60007d4, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1)
	ret void
}

; Method: System.Void Android.Views.View/IOnLayoutChangeListenerInvoker::n_OnLayoutChange_Landroid_view_View_IIIIIIII_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View/IOnLayoutChangeListener::OnLayoutChange(Android.Views.View,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32)
; Implemented: System.Void Android.Views.View/IOnLayoutChangeListener::OnLayoutChange(Android.Views.View,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_view_View_1OnLayoutChangeListenerImplementor_n_1onLayoutChange(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLayoutChange_0_6_60007e8, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %9
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 6, i32 noundef 100665320, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onLayoutChange_0_6_60007e8)
	%cb2 = load ptr, ptr @native_cb_onLayoutChange_0_6_60007e8, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %9
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %9]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8)
	ret void
}

; Method: System.SByte Android.Views.View/IOnLongClickListenerInvoker::n_OnLongClick_Landroid_view_View__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.View/IOnLongClickListener::OnLongClick(Android.Views.View)
; Implemented: System.Boolean Android.Views.View/IOnLongClickListener::OnLongClick(Android.Views.View)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_mono_android_view_View_1OnLongClickListenerImplementor_n_1onLongClick(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLongClick_0_7_60007ff, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 7, i32 noundef 100665343, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onLongClick_0_7_60007ff)
	%cb2 = load ptr, ptr @native_cb_onLongClick_0_7_60007ff, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	%2 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret i1 %2
}

; Method: System.SByte Android.Views.View/IOnLongClickListener::n_OnLongClickUseDefaultHapticFeedback_Landroid_view_View__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.View/IOnLongClickListener::OnLongClickUseDefaultHapticFeedback(Android.Views.View)
; Implemented: System.Boolean Android.Views.View/IOnLongClickListener::OnLongClickUseDefaultHapticFeedback(Android.Views.View)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_mono_android_view_View_1OnLongClickListenerImplementor_n_1onLongClickUseDefaultHapticFeedback(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLongClickUseDefaultHapticFeedback_0_8_60007f4, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 8, i32 noundef 100665332, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onLongClickUseDefaultHapticFeedback_0_8_60007f4)
	%cb2 = load ptr, ptr @native_cb_onLongClickUseDefaultHapticFeedback_0_8_60007f4, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	%2 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret i1 %2
}

; Method: System.Void Java.IO.InputStream::n_Close_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Java.IO.InputStream::Close()
; Implemented: System.Void Android.Runtime.InputStreamAdapter::Close()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_runtime_InputStreamAdapter_n_1close(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_close_0_9_60013e1, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 9, i32 noundef 100668385, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_close_0_9_60013e1)
	%cb2 = load ptr, ptr @native_cb_close_0_9_60013e1, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Int32 Java.IO.InputStream::n_Read_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int32 Java.IO.InputStream::Read()
; Implemented: System.Int32 Android.Runtime.InputStreamAdapter::Read()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i32 @Java_mono_android_runtime_InputStreamAdapter_n_1read__(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_read_0_9_60013e2, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 9, i32 noundef 100668386, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_read_0_9_60013e2)
	%cb2 = load ptr, ptr @native_cb_read_0_9_60013e2, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i32 %fn(ptr noundef %env, ptr noundef %klass)
	ret i32 %1
}

; Method: System.Int32 Java.IO.InputStream::n_Read_arrayB_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int32 Java.IO.InputStream::Read(System.Byte[])
; Implemented: System.Int32 Android.Runtime.InputStreamAdapter::Read(System.Byte[])
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i32 @Java_mono_android_runtime_InputStreamAdapter_n_1read___3B(ptr noundef %env, ptr noundef %klass, ptr noundef %bytes) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_read_0_9_60013e3, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 9, i32 noundef 100668387, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_read_0_9_60013e3)
	%cb2 = load ptr, ptr @native_cb_read_0_9_60013e3, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i32 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %bytes)
	ret i32 %1
}

; Method: System.Int32 Java.IO.InputStream::n_Read_arrayBII_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int32 Java.IO.InputStream::Read(System.Byte[],System.Int32,System.Int32)
; Implemented: System.Int32 Android.Runtime.InputStreamAdapter::Read(System.Byte[],System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i32 @Java_mono_android_runtime_InputStreamAdapter_n_1read___3BII(ptr noundef %env, ptr noundef %klass, ptr noundef %bytes, i32 noundef %offset, i32 noundef %length) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_read_0_9_60013e4, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 9, i32 noundef 100668388, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_read_0_9_60013e4)
	%cb2 = load ptr, ptr @native_cb_read_0_9_60013e4, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i32 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %bytes, i32 noundef %offset, i32 noundef %length)
	ret i32 %1
}

; Method: System.SByte Java.Lang.Object::n_Equals_Ljava_lang_Object__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Java.Lang.Object::Equals(Java.Lang.Object)
; Implemented: System.Boolean Android.Runtime.JavaObject::Equals(Java.Lang.Object)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_mono_android_runtime_JavaObject_n_1equals(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_equals_0_10_6001906, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 10, i32 noundef 100669702, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_equals_0_10_6001906)
	%cb2 = load ptr, ptr @native_cb_equals_0_10_6001906, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	%2 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret i1 %2
}

; Method: System.Int32 Java.Lang.Object::n_GetHashCode_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int32 Java.Lang.Object::GetHashCode()
; Implemented: System.Int32 Android.Runtime.JavaObject::GetHashCode()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i32 @Java_mono_android_runtime_JavaObject_n_1hashCode(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_hashCode_0_10_6001907, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 10, i32 noundef 100669703, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_hashCode_0_10_6001907)
	%cb2 = load ptr, ptr @native_cb_hashCode_0_10_6001907, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i32 %fn(ptr noundef %env, ptr noundef %klass)
	ret i32 %1
}

; Method: System.IntPtr Java.Lang.Object::n_ToString_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.String Java.Lang.Object::ToString()
; Implemented: System.String Android.Runtime.JavaObject::ToString()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_mono_android_runtime_JavaObject_n_1toString(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_toString_0_10_6001908, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 10, i32 noundef 100669704, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_toString_0_10_6001908)
	%cb2 = load ptr, ptr @native_cb_toString_0_10_6001908, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass)
	ret ptr %1
}

; Method: System.Void Java.IO.OutputStream::n_Close_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Java.IO.OutputStream::Close()
; Implemented: System.Void Android.Runtime.OutputStreamAdapter::Close()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_runtime_OutputStreamAdapter_n_1close(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_close_0_11_6001410, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 11, i32 noundef 100668432, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_close_0_11_6001410)
	%cb2 = load ptr, ptr @native_cb_close_0_11_6001410, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void Java.IO.OutputStream::n_Flush_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Java.IO.OutputStream::Flush()
; Implemented: System.Void Android.Runtime.OutputStreamAdapter::Flush()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_runtime_OutputStreamAdapter_n_1flush(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_flush_0_11_6001411, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 11, i32 noundef 100668433, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_flush_0_11_6001411)
	%cb2 = load ptr, ptr @native_cb_flush_0_11_6001411, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void Java.IO.OutputStream::n_Write_arrayB_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Java.IO.OutputStream::Write(System.Byte[])
; Implemented: System.Void Android.Runtime.OutputStreamAdapter::Write(System.Byte[])
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_runtime_OutputStreamAdapter_n_1write___3B(ptr noundef %env, ptr noundef %klass, ptr noundef %buffer) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_write_0_11_6001412, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 11, i32 noundef 100668434, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_write_0_11_6001412)
	%cb2 = load ptr, ptr @native_cb_write_0_11_6001412, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %buffer)
	ret void
}

; Method: System.Void Java.IO.OutputStream::n_Write_arrayBII_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Java.IO.OutputStream::Write(System.Byte[],System.Int32,System.Int32)
; Implemented: System.Void Android.Runtime.OutputStreamAdapter::Write(System.Byte[],System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_runtime_OutputStreamAdapter_n_1write___3BII(ptr noundef %env, ptr noundef %klass, ptr noundef %buffer, i32 noundef %offset, i32 noundef %length) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_write_0_11_6001413, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 11, i32 noundef 100668435, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_write_0_11_6001413)
	%cb2 = load ptr, ptr @native_cb_write_0_11_6001413, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %buffer, i32 noundef %offset, i32 noundef %length)
	ret void
}

; Method: System.Void Java.IO.OutputStream::n_Write_I_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Java.IO.OutputStream::Write(System.Int32)
; Implemented: System.Void Android.Runtime.OutputStreamAdapter::Write(System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_runtime_OutputStreamAdapter_n_1write__I(ptr noundef %env, ptr noundef %klass, i32 noundef %oneByte) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_write_0_11_6001414, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 11, i32 noundef 100668436, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_write_0_11_6001414)
	%cb2 = load ptr, ptr @native_cb_write_0_11_6001414, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %oneByte)
	ret void
}

; Method: System.Void Java.Lang.IRunnableInvoker::n_Run_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Java.Lang.IRunnable::Run()
; Implemented: System.Void Java.Lang.IRunnable::Run()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_java_lang_Runnable_n_1run__(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_run_0_12_60019e1, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 12, i32 noundef 100669921, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_run_0_12_60019e1)
	%cb2 = load ptr, ptr @native_cb_run_0_12_60019e1, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void Java.Lang.IRunnableInvoker::n_Run_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Java.Lang.IRunnable::Run()
; Implemented: System.Void Java.Lang.IRunnable::Run()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_java_lang_RunnableImplementor_n_1run__(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_run_0_12_60019e1, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 12, i32 noundef 100669921, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_run_0_12_60019e1)
	%cb2 = load ptr, ptr @native_cb_run_0_12_60019e1, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void AndroidX.Media3.DataSource.ITransferListenerInvoker::n_OnBytesTransferred_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_ZI_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.SByte,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.DataSource.ITransferListener::OnBytesTransferred(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean,System.Int32)
; Implemented: System.Void AndroidX.Media3.DataSource.ITransferListener::OnBytesTransferred(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_datasource_TransferListenerImplementor_n_1onBytesTransferred(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef zeroext %2, i32 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onBytesTransferred_1_13_600011c, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 9, i32 noundef 13, i32 noundef 100663580, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onBytesTransferred_1_13_600011c)
	%cb2 = load ptr, ptr @native_cb_onBytesTransferred_1_13_600011c, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef zeroext %2, i32 noundef %3)
	ret void
}

; Method: System.Void AndroidX.Media3.DataSource.ITransferListenerInvoker::n_OnTransferEnd_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.DataSource.ITransferListener::OnTransferEnd(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean)
; Implemented: System.Void AndroidX.Media3.DataSource.ITransferListener::OnTransferEnd(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_datasource_TransferListenerImplementor_n_1onTransferEnd(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef zeroext %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTransferEnd_1_13_600011d, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 9, i32 noundef 13, i32 noundef 100663581, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onTransferEnd_1_13_600011d)
	%cb2 = load ptr, ptr @native_cb_onTransferEnd_1_13_600011d, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef zeroext %2)
	ret void
}

; Method: System.Void AndroidX.Media3.DataSource.ITransferListenerInvoker::n_OnTransferInitializing_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.DataSource.ITransferListener::OnTransferInitializing(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean)
; Implemented: System.Void AndroidX.Media3.DataSource.ITransferListener::OnTransferInitializing(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_datasource_TransferListenerImplementor_n_1onTransferInitializing(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef zeroext %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTransferInitializing_1_13_600011e, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 9, i32 noundef 13, i32 noundef 100663582, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onTransferInitializing_1_13_600011e)
	%cb2 = load ptr, ptr @native_cb_onTransferInitializing_1_13_600011e, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef zeroext %2)
	ret void
}

; Method: System.Void AndroidX.Media3.DataSource.ITransferListenerInvoker::n_OnTransferStart_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.DataSource.ITransferListener::OnTransferStart(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean)
; Implemented: System.Void AndroidX.Media3.DataSource.ITransferListener::OnTransferStart(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_datasource_TransferListenerImplementor_n_1onTransferStart(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef zeroext %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTransferStart_1_13_600011f, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 9, i32 noundef 13, i32 noundef 100663583, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onTransferStart_1_13_600011f)
	%cb2 = load ptr, ptr @native_cb_onTransferStart_1_13_600011f, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef zeroext %2)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnAudioAttributesChanged_Landroidx_media3_common_AudioAttributes__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnAudioAttributesChanged(AndroidX.Media3.Common.AudioAttributes)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnAudioAttributesChanged(AndroidX.Media3.Common.AudioAttributes)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onAudioAttributesChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioAttributesChanged_2_14_60002f6, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664054, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioAttributesChanged_2_14_60002f6)
	%cb2 = load ptr, ptr @native_cb_onAudioAttributesChanged_2_14_60002f6, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnAudioSessionIdChanged_I_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnAudioSessionIdChanged(System.Int32)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnAudioSessionIdChanged(System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onAudioSessionIdChanged(ptr noundef %env, ptr noundef %klass, i32 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioSessionIdChanged_2_14_60002f7, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664055, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioSessionIdChanged_2_14_60002f7)
	%cb2 = load ptr, ptr @native_cb_onAudioSessionIdChanged_2_14_60002f7, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnAvailableCommandsChanged_Landroidx_media3_common_Player_Commands__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnAvailableCommandsChanged(AndroidX.Media3.Common.PlayerCommands)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnAvailableCommandsChanged(AndroidX.Media3.Common.PlayerCommands)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onAvailableCommandsChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAvailableCommandsChanged_2_14_60002f8, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664056, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAvailableCommandsChanged_2_14_60002f8)
	%cb2 = load ptr, ptr @native_cb_onAvailableCommandsChanged_2_14_60002f8, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnCues_Landroidx_media3_common_text_CueGroup__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnCues(AndroidX.Media3.Common.Text.CueGroup)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnCues(AndroidX.Media3.Common.Text.CueGroup)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onCues__Landroidx_media3_common_text_CueGroup_2(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onCues_2_14_60002f9, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664057, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onCues_2_14_60002f9)
	%cb2 = load ptr, ptr @native_cb_onCues_2_14_60002f9, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnCuesDeprecated_Ljava_util_List__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnCuesDeprecated(System.Collections.Generic.IList`1<AndroidX.Media3.Common.Text.Cue>)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnCuesDeprecated(System.Collections.Generic.IList`1<AndroidX.Media3.Common.Text.Cue>)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onCues__Ljava_util_List_2(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onCues_2_14_60002fa, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664058, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onCues_2_14_60002fa)
	%cb2 = load ptr, ptr @native_cb_onCues_2_14_60002fa, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnDeviceInfoChanged_Landroidx_media3_common_DeviceInfo__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnDeviceInfoChanged(AndroidX.Media3.Common.DeviceInfo)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnDeviceInfoChanged(AndroidX.Media3.Common.DeviceInfo)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onDeviceInfoChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDeviceInfoChanged_2_14_60002fb, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664059, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDeviceInfoChanged_2_14_60002fb)
	%cb2 = load ptr, ptr @native_cb_onDeviceInfoChanged_2_14_60002fb, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnDeviceVolumeChanged_IZ_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnDeviceVolumeChanged(System.Int32,System.Boolean)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnDeviceVolumeChanged(System.Int32,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onDeviceVolumeChanged(ptr noundef %env, ptr noundef %klass, i32 noundef %0, i1 noundef zeroext %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDeviceVolumeChanged_2_14_60002fc, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664060, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDeviceVolumeChanged_2_14_60002fc)
	%cb2 = load ptr, ptr @native_cb_onDeviceVolumeChanged_2_14_60002fc, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %0, i1 noundef zeroext %1)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnEvents_Landroidx_media3_common_Player_Landroidx_media3_common_Player_Events__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnEvents(AndroidX.Media3.Common.IPlayer,AndroidX.Media3.Common.PlayerEvents)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnEvents(AndroidX.Media3.Common.IPlayer,AndroidX.Media3.Common.PlayerEvents)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onEvents(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onEvents_2_14_60002fd, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664061, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onEvents_2_14_60002fd)
	%cb2 = load ptr, ptr @native_cb_onEvents_2_14_60002fd, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnIsLoadingChanged_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnIsLoadingChanged(System.Boolean)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnIsLoadingChanged(System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onIsLoadingChanged(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onIsLoadingChanged_2_14_60002fe, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664062, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onIsLoadingChanged_2_14_60002fe)
	%cb2 = load ptr, ptr @native_cb_onIsLoadingChanged_2_14_60002fe, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnIsPlayingChanged_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnIsPlayingChanged(System.Boolean)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnIsPlayingChanged(System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onIsPlayingChanged(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onIsPlayingChanged_2_14_60002ff, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664063, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onIsPlayingChanged_2_14_60002ff)
	%cb2 = load ptr, ptr @native_cb_onIsPlayingChanged_2_14_60002ff, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnLoadingChanged_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnLoadingChanged(System.Boolean)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnLoadingChanged(System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onLoadingChanged(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLoadingChanged_2_14_6000300, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664064, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onLoadingChanged_2_14_6000300)
	%cb2 = load ptr, ptr @native_cb_onLoadingChanged_2_14_6000300, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnMaxSeekToPreviousPositionChanged_J_mm_wrapper(System.IntPtr,System.IntPtr,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnMaxSeekToPreviousPositionChanged(System.Int64)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnMaxSeekToPreviousPositionChanged(System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onMaxSeekToPreviousPositionChanged(ptr noundef %env, ptr noundef %klass, i64 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMaxSeekToPreviousPositionChanged_2_14_6000301, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664065, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onMaxSeekToPreviousPositionChanged_2_14_6000301)
	%cb2 = load ptr, ptr @native_cb_onMaxSeekToPreviousPositionChanged_2_14_6000301, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i64 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnMediaItemTransition_Landroidx_media3_common_MediaItem_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnMediaItemTransition(AndroidX.Media3.Common.MediaItem,System.Int32)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnMediaItemTransition(AndroidX.Media3.Common.MediaItem,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onMediaItemTransition(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMediaItemTransition_2_14_6000302, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664066, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onMediaItemTransition_2_14_6000302)
	%cb2 = load ptr, ptr @native_cb_onMediaItemTransition_2_14_6000302, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnMediaMetadataChanged_Landroidx_media3_common_MediaMetadata__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnMediaMetadataChanged(AndroidX.Media3.Common.MediaMetadata)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnMediaMetadataChanged(AndroidX.Media3.Common.MediaMetadata)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onMediaMetadataChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMediaMetadataChanged_2_14_6000303, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664067, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onMediaMetadataChanged_2_14_6000303)
	%cb2 = load ptr, ptr @native_cb_onMediaMetadataChanged_2_14_6000303, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnMetadata_Landroidx_media3_common_Metadata__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnMetadata(AndroidX.Media3.Common.Metadata)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnMetadata(AndroidX.Media3.Common.Metadata)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onMetadata(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMetadata_2_14_6000304, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664068, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onMetadata_2_14_6000304)
	%cb2 = load ptr, ptr @native_cb_onMetadata_2_14_6000304, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnPlayWhenReadyChanged_ZI_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlayWhenReadyChanged(System.Boolean,System.Int32)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlayWhenReadyChanged(System.Boolean,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onPlayWhenReadyChanged(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayWhenReadyChanged_2_14_6000305, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664069, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlayWhenReadyChanged_2_14_6000305)
	%cb2 = load ptr, ptr @native_cb_onPlayWhenReadyChanged_2_14_6000305, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnPlaybackParametersChanged_Landroidx_media3_common_PlaybackParameters__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlaybackParametersChanged(AndroidX.Media3.Common.PlaybackParameters)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlaybackParametersChanged(AndroidX.Media3.Common.PlaybackParameters)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onPlaybackParametersChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlaybackParametersChanged_2_14_6000306, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664070, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlaybackParametersChanged_2_14_6000306)
	%cb2 = load ptr, ptr @native_cb_onPlaybackParametersChanged_2_14_6000306, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnPlaybackStateChanged_I_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlaybackStateChanged(System.Int32)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlaybackStateChanged(System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onPlaybackStateChanged(ptr noundef %env, ptr noundef %klass, i32 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlaybackStateChanged_2_14_6000307, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664071, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlaybackStateChanged_2_14_6000307)
	%cb2 = load ptr, ptr @native_cb_onPlaybackStateChanged_2_14_6000307, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnPlaybackSuppressionReasonChanged_I_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlaybackSuppressionReasonChanged(System.Int32)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlaybackSuppressionReasonChanged(System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onPlaybackSuppressionReasonChanged(ptr noundef %env, ptr noundef %klass, i32 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlaybackSuppressionReasonChanged_2_14_6000308, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664072, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlaybackSuppressionReasonChanged_2_14_6000308)
	%cb2 = load ptr, ptr @native_cb_onPlaybackSuppressionReasonChanged_2_14_6000308, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnPlayerError_Landroidx_media3_common_PlaybackException__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlayerError(AndroidX.Media3.Common.PlaybackException)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlayerError(AndroidX.Media3.Common.PlaybackException)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onPlayerError(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayerError_2_14_6000309, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664073, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlayerError_2_14_6000309)
	%cb2 = load ptr, ptr @native_cb_onPlayerError_2_14_6000309, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnPlayerErrorChanged_Landroidx_media3_common_PlaybackException__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlayerErrorChanged(AndroidX.Media3.Common.PlaybackException)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlayerErrorChanged(AndroidX.Media3.Common.PlaybackException)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onPlayerErrorChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayerErrorChanged_2_14_600030a, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664074, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlayerErrorChanged_2_14_600030a)
	%cb2 = load ptr, ptr @native_cb_onPlayerErrorChanged_2_14_600030a, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnPlayerStateChanged_ZI_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlayerStateChanged(System.Boolean,System.Int32)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlayerStateChanged(System.Boolean,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onPlayerStateChanged(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayerStateChanged_2_14_600030b, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664075, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlayerStateChanged_2_14_600030b)
	%cb2 = load ptr, ptr @native_cb_onPlayerStateChanged_2_14_600030b, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnPlaylistMetadataChanged_Landroidx_media3_common_MediaMetadata__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlaylistMetadataChanged(AndroidX.Media3.Common.MediaMetadata)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnPlaylistMetadataChanged(AndroidX.Media3.Common.MediaMetadata)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onPlaylistMetadataChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlaylistMetadataChanged_2_14_600030c, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664076, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlaylistMetadataChanged_2_14_600030c)
	%cb2 = load ptr, ptr @native_cb_onPlaylistMetadataChanged_2_14_600030c, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnPositionDiscontinuity_Landroidx_media3_common_Player_PositionInfo_Landroidx_media3_common_Player_PositionInfo_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnPositionDiscontinuity(AndroidX.Media3.Common.PlayerPositionInfo,AndroidX.Media3.Common.PlayerPositionInfo,System.Int32)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnPositionDiscontinuity(AndroidX.Media3.Common.PlayerPositionInfo,AndroidX.Media3.Common.PlayerPositionInfo,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onPositionDiscontinuity(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPositionDiscontinuity_2_14_600030d, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664077, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPositionDiscontinuity_2_14_600030d)
	%cb2 = load ptr, ptr @native_cb_onPositionDiscontinuity_2_14_600030d, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i32 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnRenderedFirstFrame_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnRenderedFirstFrame()
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnRenderedFirstFrame()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onRenderedFirstFrame(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onRenderedFirstFrame_2_14_600030e, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664078, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onRenderedFirstFrame_2_14_600030e)
	%cb2 = load ptr, ptr @native_cb_onRenderedFirstFrame_2_14_600030e, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnRepeatModeChanged_I_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnRepeatModeChanged(System.Int32)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnRepeatModeChanged(System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onRepeatModeChanged(ptr noundef %env, ptr noundef %klass, i32 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onRepeatModeChanged_2_14_600030f, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664079, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onRepeatModeChanged_2_14_600030f)
	%cb2 = load ptr, ptr @native_cb_onRepeatModeChanged_2_14_600030f, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnSeekBackIncrementChanged_J_mm_wrapper(System.IntPtr,System.IntPtr,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnSeekBackIncrementChanged(System.Int64)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnSeekBackIncrementChanged(System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onSeekBackIncrementChanged(ptr noundef %env, ptr noundef %klass, i64 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSeekBackIncrementChanged_2_14_6000310, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664080, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSeekBackIncrementChanged_2_14_6000310)
	%cb2 = load ptr, ptr @native_cb_onSeekBackIncrementChanged_2_14_6000310, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i64 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnSeekForwardIncrementChanged_J_mm_wrapper(System.IntPtr,System.IntPtr,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnSeekForwardIncrementChanged(System.Int64)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnSeekForwardIncrementChanged(System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onSeekForwardIncrementChanged(ptr noundef %env, ptr noundef %klass, i64 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSeekForwardIncrementChanged_2_14_6000311, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664081, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSeekForwardIncrementChanged_2_14_6000311)
	%cb2 = load ptr, ptr @native_cb_onSeekForwardIncrementChanged_2_14_6000311, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i64 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnShuffleModeEnabledChanged_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnShuffleModeEnabledChanged(System.Boolean)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnShuffleModeEnabledChanged(System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onShuffleModeEnabledChanged(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onShuffleModeEnabledChanged_2_14_6000312, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664082, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onShuffleModeEnabledChanged_2_14_6000312)
	%cb2 = load ptr, ptr @native_cb_onShuffleModeEnabledChanged_2_14_6000312, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnSkipSilenceEnabledChanged_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnSkipSilenceEnabledChanged(System.Boolean)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnSkipSilenceEnabledChanged(System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onSkipSilenceEnabledChanged(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSkipSilenceEnabledChanged_2_14_6000313, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664083, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSkipSilenceEnabledChanged_2_14_6000313)
	%cb2 = load ptr, ptr @native_cb_onSkipSilenceEnabledChanged_2_14_6000313, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnSurfaceSizeChanged_II_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnSurfaceSizeChanged(System.Int32,System.Int32)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnSurfaceSizeChanged(System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onSurfaceSizeChanged(ptr noundef %env, ptr noundef %klass, i32 noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSurfaceSizeChanged_2_14_6000314, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664084, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSurfaceSizeChanged_2_14_6000314)
	%cb2 = load ptr, ptr @native_cb_onSurfaceSizeChanged_2_14_6000314, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnTimelineChanged_Landroidx_media3_common_Timeline_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnTimelineChanged(AndroidX.Media3.Common.Timeline,System.Int32)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnTimelineChanged(AndroidX.Media3.Common.Timeline,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onTimelineChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTimelineChanged_2_14_6000315, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664085, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onTimelineChanged_2_14_6000315)
	%cb2 = load ptr, ptr @native_cb_onTimelineChanged_2_14_6000315, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnTrackSelectionParametersChanged_Landroidx_media3_common_TrackSelectionParameters__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnTrackSelectionParametersChanged(AndroidX.Media3.Common.TrackSelectionParameters)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnTrackSelectionParametersChanged(AndroidX.Media3.Common.TrackSelectionParameters)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onTrackSelectionParametersChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTrackSelectionParametersChanged_2_14_6000316, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664086, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onTrackSelectionParametersChanged_2_14_6000316)
	%cb2 = load ptr, ptr @native_cb_onTrackSelectionParametersChanged_2_14_6000316, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnTracksChanged_Landroidx_media3_common_Tracks__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnTracksChanged(AndroidX.Media3.Common.Tracks)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnTracksChanged(AndroidX.Media3.Common.Tracks)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onTracksChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTracksChanged_2_14_6000317, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664087, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onTracksChanged_2_14_6000317)
	%cb2 = load ptr, ptr @native_cb_onTracksChanged_2_14_6000317, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnVideoSizeChanged_Landroidx_media3_common_VideoSize__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnVideoSizeChanged(AndroidX.Media3.Common.VideoSize)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnVideoSizeChanged(AndroidX.Media3.Common.VideoSize)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onVideoSizeChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVideoSizeChanged_2_14_6000318, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664088, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVideoSizeChanged_2_14_6000318)
	%cb2 = load ptr, ptr @native_cb_onVideoSizeChanged_2_14_6000318, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnVolumeChanged_F_mm_wrapper(System.IntPtr,System.IntPtr,System.Single)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnVolumeChanged(System.Single)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnVolumeChanged(System.Single)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onVolumeChanged(ptr noundef %env, ptr noundef %klass, float noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVolumeChanged_2_14_6000319, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 14, i32 noundef 100664089, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVolumeChanged_2_14_6000319)
	%cb2 = load ptr, ptr @native_cb_onVolumeChanged_2_14_6000319, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, float noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Video.IVideoFrameMetadataListenerInvoker::n_OnVideoFrameAboutToBeRendered_JJLandroidx_media3_common_Format_Landroid_media_MediaFormat__mm_wrapper(System.IntPtr,System.IntPtr,System.Int64,System.Int64,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Video.IVideoFrameMetadataListener::OnVideoFrameAboutToBeRendered(System.Int64,System.Int64,AndroidX.Media3.Common.Format,Android.Media.MediaFormat)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Video.IVideoFrameMetadataListener::OnVideoFrameAboutToBeRendered(System.Int64,System.Int64,AndroidX.Media3.Common.Format,Android.Media.MediaFormat)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1FrameTickForwarder_n_1onVideoFrameAboutToBeRendered(ptr noundef %env, ptr noundef %klass, i64 noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVideoFrameAboutToBeRendered_3_15_6000aea, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 15, i32 noundef 100666090, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVideoFrameAboutToBeRendered_3_15_6000aea)
	%cb2 = load ptr, ptr @native_cb_onVideoFrameAboutToBeRendered_3_15_6000aea, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i64 noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioAttributesChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_AudioAttributes__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioAttributesChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.AudioAttributes)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioAttributesChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.AudioAttributes)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioAttributesChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioAttributesChanged_3_16_6000a7a, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665978, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioAttributesChanged_3_16_6000a7a)
	%cb2 = load ptr, ptr @native_cb_onAudioAttributesChanged_3_16_6000a7a, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioCodecError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioCodecError(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,Java.Lang.Exception)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioCodecError(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,Java.Lang.Exception)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioCodecError(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioCodecError_3_16_6000a7b, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665979, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioCodecError_3_16_6000a7b)
	%cb2 = load ptr, ptr @native_cb_onAudioCodecError_3_16_6000a7b, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioDecoderInitializedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_J_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioDecoderInitializedDeprecated(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.String,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioDecoderInitializedDeprecated(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.String,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioDecoderInitialized__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2Ljava_lang_String_2J(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioDecoderInitialized_3_16_6000a7c, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665980, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioDecoderInitialized_3_16_6000a7c)
	%cb2 = load ptr, ptr @native_cb_onAudioDecoderInitialized_3_16_6000a7c, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i64 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioDecoderInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_JJ_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Int64,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioDecoderInitialized(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.String,System.Int64,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioDecoderInitialized(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.String,System.Int64,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioDecoderInitialized__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2Ljava_lang_String_2JJ(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioDecoderInitialized_3_16_6000a7d, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665981, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioDecoderInitialized_3_16_6000a7d)
	%cb2 = load ptr, ptr @native_cb_onAudioDecoderInitialized_3_16_6000a7d, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioDecoderReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioDecoderReleased(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.String)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioDecoderReleased(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.String)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioDecoderReleased(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioDecoderReleased_3_16_6000a7e, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665982, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioDecoderReleased_3_16_6000a7e)
	%cb2 = load ptr, ptr @native_cb_onAudioDecoderReleased_3_16_6000a7e, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioDisabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioDisabled(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.DecoderCounters)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioDisabled(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.DecoderCounters)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioDisabled(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioDisabled_3_16_6000a7f, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665983, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioDisabled_3_16_6000a7f)
	%cb2 = load ptr, ptr @native_cb_onAudioDisabled_3_16_6000a7f, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioEnabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioEnabled(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.DecoderCounters)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioEnabled(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.DecoderCounters)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioEnabled(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioEnabled_3_16_6000a80, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665984, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioEnabled_3_16_6000a80)
	%cb2 = load ptr, ptr @native_cb_onAudioEnabled_3_16_6000a80, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioInputFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Format_Landroidx_media3_exoplayer_DecoderReuseEvaluation__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioInputFormatChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.Format,AndroidX.Media3.ExoPlayer.DecoderReuseEvaluation)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioInputFormatChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.Format,AndroidX.Media3.ExoPlayer.DecoderReuseEvaluation)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioInputFormatChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioInputFormatChanged_3_16_6000a81, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665985, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioInputFormatChanged_3_16_6000a81)
	%cb2 = load ptr, ptr @native_cb_onAudioInputFormatChanged_3_16_6000a81, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioPositionAdvancing_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioPositionAdvancing(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioPositionAdvancing(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioPositionAdvancing(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i64 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioPositionAdvancing_3_16_6000a82, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665986, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioPositionAdvancing_3_16_6000a82)
	%cb2 = load ptr, ptr @native_cb_onAudioPositionAdvancing_3_16_6000a82, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i64 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioSessionIdChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioSessionIdChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioSessionIdChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioSessionIdChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioSessionIdChanged_3_16_6000a83, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665987, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioSessionIdChanged_3_16_6000a83)
	%cb2 = load ptr, ptr @native_cb_onAudioSessionIdChanged_3_16_6000a83, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioSinkError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioSinkError(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,Java.Lang.Exception)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioSinkError(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,Java.Lang.Exception)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioSinkError(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioSinkError_3_16_6000a84, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665988, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioSinkError_3_16_6000a84)
	%cb2 = load ptr, ptr @native_cb_onAudioSinkError_3_16_6000a84, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioTrackInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioTrackInitialized(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Audio.AudioSinkAudioTrackConfig)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioTrackInitialized(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Audio.AudioSinkAudioTrackConfig)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioTrackInitialized(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioTrackInitialized_3_16_6000a85, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665989, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioTrackInitialized_3_16_6000a85)
	%cb2 = load ptr, ptr @native_cb_onAudioTrackInitialized_3_16_6000a85, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioTrackReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioTrackReleased(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Audio.AudioSinkAudioTrackConfig)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioTrackReleased(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Audio.AudioSinkAudioTrackConfig)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioTrackReleased(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioTrackReleased_3_16_6000a86, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665990, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioTrackReleased_3_16_6000a86)
	%cb2 = load ptr, ptr @native_cb_onAudioTrackReleased_3_16_6000a86, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAudioUnderrun_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJJ_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int64,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioUnderrun(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Int64,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAudioUnderrun(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Int64,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAudioUnderrun(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioUnderrun_3_16_6000a87, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665991, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAudioUnderrun_3_16_6000a87)
	%cb2 = load ptr, ptr @native_cb_onAudioUnderrun_3_16_6000a87, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i64 noundef %2, i64 noundef %3)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnAvailableCommandsChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Player_Commands__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAvailableCommandsChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.PlayerCommands)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnAvailableCommandsChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.PlayerCommands)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onAvailableCommandsChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAvailableCommandsChanged_3_16_6000a88, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665992, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAvailableCommandsChanged_3_16_6000a88)
	%cb2 = load ptr, ptr @native_cb_onAvailableCommandsChanged_3_16_6000a88, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnBandwidthEstimate_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJJ_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int64,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnBandwidthEstimate(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Int64,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnBandwidthEstimate(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Int64,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onBandwidthEstimate(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onBandwidthEstimate_3_16_6000a89, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665993, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onBandwidthEstimate_3_16_6000a89)
	%cb2 = load ptr, ptr @native_cb_onBandwidthEstimate_3_16_6000a89, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i64 noundef %2, i64 noundef %3)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnCues_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_text_CueGroup__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnCues(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.Text.CueGroup)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnCues(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.Text.CueGroup)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onCues__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2Landroidx_media3_common_text_CueGroup_2(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onCues_3_16_6000a8a, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665994, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onCues_3_16_6000a8a)
	%cb2 = load ptr, ptr @native_cb_onCues_3_16_6000a8a, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnCuesDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_util_List__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnCuesDeprecated(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Collections.Generic.IList`1<AndroidX.Media3.Common.Text.Cue>)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnCuesDeprecated(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Collections.Generic.IList`1<AndroidX.Media3.Common.Text.Cue>)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onCues__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2Ljava_util_List_2(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onCues_3_16_6000a8b, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665995, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onCues_3_16_6000a8b)
	%cb2 = load ptr, ptr @native_cb_onCues_3_16_6000a8b, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDeviceInfoChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_DeviceInfo__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDeviceInfoChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.DeviceInfo)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDeviceInfoChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.DeviceInfo)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDeviceInfoChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDeviceInfoChanged_3_16_6000a8c, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665996, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDeviceInfoChanged_3_16_6000a8c)
	%cb2 = load ptr, ptr @native_cb_onDeviceInfoChanged_3_16_6000a8c, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDeviceVolumeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IZ_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDeviceVolumeChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Boolean)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDeviceVolumeChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDeviceVolumeChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i1 noundef zeroext %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDeviceVolumeChanged_3_16_6000a8d, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665997, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDeviceVolumeChanged_3_16_6000a8d)
	%cb2 = load ptr, ptr @native_cb_onDeviceVolumeChanged_3_16_6000a8d, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i1 noundef zeroext %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDownstreamFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDownstreamFormatChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Source.MediaLoadData)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDownstreamFormatChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Source.MediaLoadData)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDownstreamFormatChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDownstreamFormatChanged_3_16_6000a8e, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665998, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDownstreamFormatChanged_3_16_6000a8e)
	%cb2 = load ptr, ptr @native_cb_onDownstreamFormatChanged_3_16_6000a8e, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDrmKeysLoaded_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmKeysLoaded(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmKeysLoaded(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDrmKeysLoaded__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDrmKeysLoaded_3_16_6000a8f, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100665999, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDrmKeysLoaded_3_16_6000a8f)
	%cb2 = load ptr, ptr @native_cb_onDrmKeysLoaded_3_16_6000a8f, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDrmKeysLoaded2_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_drm_KeyRequestInfo__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmKeysLoaded2(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Drm.KeyRequestInfo)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmKeysLoaded2(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Drm.KeyRequestInfo)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDrmKeysLoaded__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2Landroidx_media3_exoplayer_drm_KeyRequestInfo_2(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDrmKeysLoaded_3_16_6000a90, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666000, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDrmKeysLoaded_3_16_6000a90)
	%cb2 = load ptr, ptr @native_cb_onDrmKeysLoaded_3_16_6000a90, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDrmKeysRemoved_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmKeysRemoved(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmKeysRemoved(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDrmKeysRemoved(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDrmKeysRemoved_3_16_6000a91, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666001, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDrmKeysRemoved_3_16_6000a91)
	%cb2 = load ptr, ptr @native_cb_onDrmKeysRemoved_3_16_6000a91, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDrmKeysRestored_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmKeysRestored(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmKeysRestored(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDrmKeysRestored(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDrmKeysRestored_3_16_6000a92, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666002, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDrmKeysRestored_3_16_6000a92)
	%cb2 = load ptr, ptr @native_cb_onDrmKeysRestored_3_16_6000a92, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDrmSessionAcquiredDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmSessionAcquiredDeprecated(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmSessionAcquiredDeprecated(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDrmSessionAcquired__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDrmSessionAcquired_3_16_6000a93, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666003, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDrmSessionAcquired_3_16_6000a93)
	%cb2 = load ptr, ptr @native_cb_onDrmSessionAcquired_3_16_6000a93, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDrmSessionAcquired_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmSessionAcquired(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmSessionAcquired(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDrmSessionAcquired__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2I(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDrmSessionAcquired_3_16_6000a94, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666004, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDrmSessionAcquired_3_16_6000a94)
	%cb2 = load ptr, ptr @native_cb_onDrmSessionAcquired_3_16_6000a94, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDrmSessionManagerError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmSessionManagerError(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,Java.Lang.Exception)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmSessionManagerError(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,Java.Lang.Exception)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDrmSessionManagerError(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDrmSessionManagerError_3_16_6000a95, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666005, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDrmSessionManagerError_3_16_6000a95)
	%cb2 = load ptr, ptr @native_cb_onDrmSessionManagerError_3_16_6000a95, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDrmSessionReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmSessionReleased(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDrmSessionReleased(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDrmSessionReleased(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDrmSessionReleased_3_16_6000a96, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666006, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDrmSessionReleased_3_16_6000a96)
	%cb2 = load ptr, ptr @native_cb_onDrmSessionReleased_3_16_6000a96, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDroppedSeeksWhileScrubbing_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDroppedSeeksWhileScrubbing(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDroppedSeeksWhileScrubbing(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDroppedSeeksWhileScrubbing(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDroppedSeeksWhileScrubbing_3_16_6000a97, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666007, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDroppedSeeksWhileScrubbing_3_16_6000a97)
	%cb2 = load ptr, ptr @native_cb_onDroppedSeeksWhileScrubbing_3_16_6000a97, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnDroppedVideoFrames_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJ_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDroppedVideoFrames(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnDroppedVideoFrames(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDroppedVideoFrames(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i64 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDroppedVideoFrames_3_16_6000a98, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666008, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDroppedVideoFrames_3_16_6000a98)
	%cb2 = load ptr, ptr @native_cb_onDroppedVideoFrames_3_16_6000a98, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i64 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnEvents_Landroidx_media3_common_Player_Landroidx_media3_exoplayer_analytics_AnalyticsListener_Events__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnEvents(AndroidX.Media3.Common.IPlayer,AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEvents)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnEvents(AndroidX.Media3.Common.IPlayer,AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEvents)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onEvents(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onEvents_3_16_6000a99, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666009, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onEvents_3_16_6000a99)
	%cb2 = load ptr, ptr @native_cb_onEvents_3_16_6000a99, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnIsLoadingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnIsLoadingChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnIsLoadingChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onIsLoadingChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onIsLoadingChanged_3_16_6000a9a, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666010, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onIsLoadingChanged_3_16_6000a9a)
	%cb2 = load ptr, ptr @native_cb_onIsLoadingChanged_3_16_6000a9a, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnIsPlayingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnIsPlayingChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnIsPlayingChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onIsPlayingChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onIsPlayingChanged_3_16_6000a9b, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666011, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onIsPlayingChanged_3_16_6000a9b)
	%cb2 = load ptr, ptr @native_cb_onIsPlayingChanged_3_16_6000a9b, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnLoadCanceled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnLoadCanceled(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Source.LoadEventInfo,AndroidX.Media3.ExoPlayer.Source.MediaLoadData)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnLoadCanceled(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Source.LoadEventInfo,AndroidX.Media3.ExoPlayer.Source.MediaLoadData)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onLoadCanceled(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLoadCanceled_3_16_6000a9c, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666012, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onLoadCanceled_3_16_6000a9c)
	%cb2 = load ptr, ptr @native_cb_onLoadCanceled_3_16_6000a9c, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnLoadCompleted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnLoadCompleted(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Source.LoadEventInfo,AndroidX.Media3.ExoPlayer.Source.MediaLoadData)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnLoadCompleted(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Source.LoadEventInfo,AndroidX.Media3.ExoPlayer.Source.MediaLoadData)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onLoadCompleted(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLoadCompleted_3_16_6000a9d, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666013, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onLoadCompleted_3_16_6000a9d)
	%cb2 = load ptr, ptr @native_cb_onLoadCompleted_3_16_6000a9d, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnLoadError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData_Ljava_io_IOException_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnLoadError(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Source.LoadEventInfo,AndroidX.Media3.ExoPlayer.Source.MediaLoadData,Java.IO.IOException,System.Boolean)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnLoadError(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Source.LoadEventInfo,AndroidX.Media3.ExoPlayer.Source.MediaLoadData,Java.IO.IOException,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onLoadError(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, i1 noundef zeroext %4) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLoadError_3_16_6000a9e, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %5
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666014, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onLoadError_3_16_6000a9e)
	%cb2 = load ptr, ptr @native_cb_onLoadError_3_16_6000a9e, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %5
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %5]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, i1 noundef zeroext %4)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnLoadStarted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnLoadStarted(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Source.LoadEventInfo,AndroidX.Media3.ExoPlayer.Source.MediaLoadData,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnLoadStarted(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Source.LoadEventInfo,AndroidX.Media3.ExoPlayer.Source.MediaLoadData,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onLoadStarted(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLoadStarted_3_16_6000a9f, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666015, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onLoadStarted_3_16_6000a9f)
	%cb2 = load ptr, ptr @native_cb_onLoadStarted_3_16_6000a9f, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnLoadingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnLoadingChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnLoadingChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onLoadingChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLoadingChanged_3_16_6000aa0, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666016, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onLoadingChanged_3_16_6000aa0)
	%cb2 = load ptr, ptr @native_cb_onLoadingChanged_3_16_6000aa0, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnMaxSeekToPreviousPositionChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnMaxSeekToPreviousPositionChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnMaxSeekToPreviousPositionChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onMaxSeekToPreviousPositionChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i64 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMaxSeekToPreviousPositionChanged_3_16_6000aa1, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666017, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onMaxSeekToPreviousPositionChanged_3_16_6000aa1)
	%cb2 = load ptr, ptr @native_cb_onMaxSeekToPreviousPositionChanged_3_16_6000aa1, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i64 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnMediaItemTransition_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaItem_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnMediaItemTransition(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.MediaItem,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnMediaItemTransition(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.MediaItem,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onMediaItemTransition(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMediaItemTransition_3_16_6000aa2, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666018, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onMediaItemTransition_3_16_6000aa2)
	%cb2 = load ptr, ptr @native_cb_onMediaItemTransition_3_16_6000aa2, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i32 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnMediaMetadataChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaMetadata__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnMediaMetadataChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.MediaMetadata)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnMediaMetadataChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.MediaMetadata)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onMediaMetadataChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMediaMetadataChanged_3_16_6000aa3, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666019, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onMediaMetadataChanged_3_16_6000aa3)
	%cb2 = load ptr, ptr @native_cb_onMediaMetadataChanged_3_16_6000aa3, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnMetadata_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Metadata__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnMetadata(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.Metadata)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnMetadata(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.Metadata)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onMetadata(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMetadata_3_16_6000aa4, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666020, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onMetadata_3_16_6000aa4)
	%cb2 = load ptr, ptr @native_cb_onMetadata_3_16_6000aa4, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnPlayWhenReadyChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_ZI_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.SByte,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlayWhenReadyChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlayWhenReadyChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPlayWhenReadyChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayWhenReadyChanged_3_16_6000aa5, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666021, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlayWhenReadyChanged_3_16_6000aa5)
	%cb2 = load ptr, ptr @native_cb_onPlayWhenReadyChanged_3_16_6000aa5, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1, i32 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnPlaybackParametersChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackParameters__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlaybackParametersChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.PlaybackParameters)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlaybackParametersChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.PlaybackParameters)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPlaybackParametersChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlaybackParametersChanged_3_16_6000aa6, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666022, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlaybackParametersChanged_3_16_6000aa6)
	%cb2 = load ptr, ptr @native_cb_onPlaybackParametersChanged_3_16_6000aa6, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnPlaybackStateChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlaybackStateChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlaybackStateChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPlaybackStateChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlaybackStateChanged_3_16_6000aa7, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666023, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlaybackStateChanged_3_16_6000aa7)
	%cb2 = load ptr, ptr @native_cb_onPlaybackStateChanged_3_16_6000aa7, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnPlaybackSuppressionReasonChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlaybackSuppressionReasonChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlaybackSuppressionReasonChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPlaybackSuppressionReasonChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlaybackSuppressionReasonChanged_3_16_6000aa8, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666024, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlaybackSuppressionReasonChanged_3_16_6000aa8)
	%cb2 = load ptr, ptr @native_cb_onPlaybackSuppressionReasonChanged_3_16_6000aa8, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnPlayerError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackException__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlayerError(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.PlaybackException)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlayerError(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.PlaybackException)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPlayerError(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayerError_3_16_6000aa9, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666025, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlayerError_3_16_6000aa9)
	%cb2 = load ptr, ptr @native_cb_onPlayerError_3_16_6000aa9, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnPlayerErrorChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackException__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlayerErrorChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.PlaybackException)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlayerErrorChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.PlaybackException)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPlayerErrorChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayerErrorChanged_3_16_6000aaa, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666026, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlayerErrorChanged_3_16_6000aaa)
	%cb2 = load ptr, ptr @native_cb_onPlayerErrorChanged_3_16_6000aaa, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnPlayerReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlayerReleased(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlayerReleased(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPlayerReleased(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayerReleased_3_16_6000aab, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666027, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlayerReleased_3_16_6000aab)
	%cb2 = load ptr, ptr @native_cb_onPlayerReleased_3_16_6000aab, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnPlayerStateChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_ZI_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.SByte,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlayerStateChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlayerStateChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPlayerStateChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayerStateChanged_3_16_6000aac, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666028, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlayerStateChanged_3_16_6000aac)
	%cb2 = load ptr, ptr @native_cb_onPlayerStateChanged_3_16_6000aac, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1, i32 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnPlaylistMetadataChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaMetadata__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlaylistMetadataChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.MediaMetadata)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPlaylistMetadataChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.MediaMetadata)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPlaylistMetadataChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlaylistMetadataChanged_3_16_6000aad, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666029, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPlaylistMetadataChanged_3_16_6000aad)
	%cb2 = load ptr, ptr @native_cb_onPlaylistMetadataChanged_3_16_6000aad, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnPositionDiscontinuity_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Player_PositionInfo_Landroidx_media3_common_Player_PositionInfo_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPositionDiscontinuity(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.PlayerPositionInfo,AndroidX.Media3.Common.PlayerPositionInfo,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPositionDiscontinuity(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.PlayerPositionInfo,AndroidX.Media3.Common.PlayerPositionInfo,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPositionDiscontinuity__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2Landroidx_media3_common_Player_00024PositionInfo_2Landroidx_media3_common_Player_00024PositionInfo_2I(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPositionDiscontinuity_3_16_6000aae, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666030, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPositionDiscontinuity_3_16_6000aae)
	%cb2 = load ptr, ptr @native_cb_onPositionDiscontinuity_3_16_6000aae, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnPositionDiscontinuityDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPositionDiscontinuityDeprecated(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnPositionDiscontinuityDeprecated(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPositionDiscontinuity__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2I(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPositionDiscontinuity_3_16_6000aaf, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666031, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPositionDiscontinuity_3_16_6000aaf)
	%cb2 = load ptr, ptr @native_cb_onPositionDiscontinuity_3_16_6000aaf, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnRenderedFirstFrame_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Object_J_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnRenderedFirstFrame(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,Java.Lang.Object,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnRenderedFirstFrame(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,Java.Lang.Object,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onRenderedFirstFrame(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onRenderedFirstFrame_3_16_6000ab0, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666032, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onRenderedFirstFrame_3_16_6000ab0)
	%cb2 = load ptr, ptr @native_cb_onRenderedFirstFrame_3_16_6000ab0, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i64 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnRendererReadyChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IIZ_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnRendererReadyChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Int32,System.Boolean)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnRendererReadyChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Int32,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onRendererReadyChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2, i1 noundef zeroext %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onRendererReadyChanged_3_16_6000ab1, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666033, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onRendererReadyChanged_3_16_6000ab1)
	%cb2 = load ptr, ptr @native_cb_onRendererReadyChanged_3_16_6000ab1, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2, i1 noundef zeroext %3)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnRepeatModeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnRepeatModeChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnRepeatModeChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onRepeatModeChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onRepeatModeChanged_3_16_6000ab2, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666034, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onRepeatModeChanged_3_16_6000ab2)
	%cb2 = load ptr, ptr @native_cb_onRepeatModeChanged_3_16_6000ab2, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnSeekBackIncrementChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnSeekBackIncrementChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnSeekBackIncrementChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onSeekBackIncrementChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i64 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSeekBackIncrementChanged_3_16_6000ab3, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666035, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSeekBackIncrementChanged_3_16_6000ab3)
	%cb2 = load ptr, ptr @native_cb_onSeekBackIncrementChanged_3_16_6000ab3, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i64 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnSeekForwardIncrementChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnSeekForwardIncrementChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnSeekForwardIncrementChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onSeekForwardIncrementChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i64 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSeekForwardIncrementChanged_3_16_6000ab4, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666036, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSeekForwardIncrementChanged_3_16_6000ab4)
	%cb2 = load ptr, ptr @native_cb_onSeekForwardIncrementChanged_3_16_6000ab4, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i64 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnSeekStarted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnSeekStarted(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnSeekStarted(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onSeekStarted(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSeekStarted_3_16_6000ab5, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666037, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSeekStarted_3_16_6000ab5)
	%cb2 = load ptr, ptr @native_cb_onSeekStarted_3_16_6000ab5, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnShuffleModeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnShuffleModeChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnShuffleModeChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onShuffleModeChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onShuffleModeChanged_3_16_6000ab6, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666038, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onShuffleModeChanged_3_16_6000ab6)
	%cb2 = load ptr, ptr @native_cb_onShuffleModeChanged_3_16_6000ab6, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnSkipSilenceEnabledChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnSkipSilenceEnabledChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnSkipSilenceEnabledChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onSkipSilenceEnabledChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSkipSilenceEnabledChanged_3_16_6000ab7, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666039, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSkipSilenceEnabledChanged_3_16_6000ab7)
	%cb2 = load ptr, ptr @native_cb_onSkipSilenceEnabledChanged_3_16_6000ab7, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef zeroext %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnSurfaceSizeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_II_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnSurfaceSizeChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnSurfaceSizeChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onSurfaceSizeChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSurfaceSizeChanged_3_16_6000ab8, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666040, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSurfaceSizeChanged_3_16_6000ab8)
	%cb2 = load ptr, ptr @native_cb_onSurfaceSizeChanged_3_16_6000ab8, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnTimelineChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnTimelineChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnTimelineChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onTimelineChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTimelineChanged_3_16_6000ab9, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666041, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onTimelineChanged_3_16_6000ab9)
	%cb2 = load ptr, ptr @native_cb_onTimelineChanged_3_16_6000ab9, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnTrackSelectionParametersChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_TrackSelectionParameters__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnTrackSelectionParametersChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.TrackSelectionParameters)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnTrackSelectionParametersChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.TrackSelectionParameters)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onTrackSelectionParametersChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTrackSelectionParametersChanged_3_16_6000aba, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666042, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onTrackSelectionParametersChanged_3_16_6000aba)
	%cb2 = load ptr, ptr @native_cb_onTrackSelectionParametersChanged_3_16_6000aba, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnTracksChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Tracks__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnTracksChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.Tracks)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnTracksChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.Tracks)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onTracksChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTracksChanged_3_16_6000abb, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666043, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onTracksChanged_3_16_6000abb)
	%cb2 = load ptr, ptr @native_cb_onTracksChanged_3_16_6000abb, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnUpstreamDiscarded_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnUpstreamDiscarded(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Source.MediaLoadData)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnUpstreamDiscarded(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.Source.MediaLoadData)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onUpstreamDiscarded(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onUpstreamDiscarded_3_16_6000abc, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666044, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onUpstreamDiscarded_3_16_6000abc)
	%cb2 = load ptr, ptr @native_cb_onUpstreamDiscarded_3_16_6000abc, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnVideoCodecError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoCodecError(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,Java.Lang.Exception)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoCodecError(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,Java.Lang.Exception)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onVideoCodecError(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVideoCodecError_3_16_6000abd, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666045, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVideoCodecError_3_16_6000abd)
	%cb2 = load ptr, ptr @native_cb_onVideoCodecError_3_16_6000abd, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnVideoDecoderInitializedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_J_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoDecoderInitializedDeprecated(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.String,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoDecoderInitializedDeprecated(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.String,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onVideoDecoderInitialized__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2Ljava_lang_String_2J(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVideoDecoderInitialized_3_16_6000abe, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666046, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVideoDecoderInitialized_3_16_6000abe)
	%cb2 = load ptr, ptr @native_cb_onVideoDecoderInitialized_3_16_6000abe, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i64 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnVideoDecoderInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_JJ_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Int64,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoDecoderInitialized(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.String,System.Int64,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoDecoderInitialized(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.String,System.Int64,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onVideoDecoderInitialized__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2Ljava_lang_String_2JJ(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVideoDecoderInitialized_3_16_6000abf, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666047, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVideoDecoderInitialized_3_16_6000abf)
	%cb2 = load ptr, ptr @native_cb_onVideoDecoderInitialized_3_16_6000abf, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnVideoDecoderReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoDecoderReleased(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.String)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoDecoderReleased(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.String)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onVideoDecoderReleased(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVideoDecoderReleased_3_16_6000ac0, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666048, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVideoDecoderReleased_3_16_6000ac0)
	%cb2 = load ptr, ptr @native_cb_onVideoDecoderReleased_3_16_6000ac0, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnVideoDisabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoDisabled(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.DecoderCounters)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoDisabled(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.DecoderCounters)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onVideoDisabled(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVideoDisabled_3_16_6000ac1, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666049, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVideoDisabled_3_16_6000ac1)
	%cb2 = load ptr, ptr @native_cb_onVideoDisabled_3_16_6000ac1, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnVideoEnabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoEnabled(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.DecoderCounters)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoEnabled(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.ExoPlayer.DecoderCounters)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onVideoEnabled(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVideoEnabled_3_16_6000ac2, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666050, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVideoEnabled_3_16_6000ac2)
	%cb2 = load ptr, ptr @native_cb_onVideoEnabled_3_16_6000ac2, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnVideoFrameProcessingOffset_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_JI_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int64,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoFrameProcessingOffset(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int64,System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoFrameProcessingOffset(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int64,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onVideoFrameProcessingOffset(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVideoFrameProcessingOffset_3_16_6000ac3, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666051, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVideoFrameProcessingOffset_3_16_6000ac3)
	%cb2 = load ptr, ptr @native_cb_onVideoFrameProcessingOffset_3_16_6000ac3, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i64 noundef %1, i32 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnVideoInputFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Format_Landroidx_media3_exoplayer_DecoderReuseEvaluation__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoInputFormatChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.Format,AndroidX.Media3.ExoPlayer.DecoderReuseEvaluation)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoInputFormatChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.Format,AndroidX.Media3.ExoPlayer.DecoderReuseEvaluation)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onVideoInputFormatChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVideoInputFormatChanged_3_16_6000ac4, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666052, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVideoInputFormatChanged_3_16_6000ac4)
	%cb2 = load ptr, ptr @native_cb_onVideoInputFormatChanged_3_16_6000ac4, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnVideoSizeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_VideoSize__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoSizeChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.VideoSize)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoSizeChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,AndroidX.Media3.Common.VideoSize)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onVideoSizeChanged__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2Landroidx_media3_common_VideoSize_2(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVideoSizeChanged_3_16_6000ac5, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666053, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVideoSizeChanged_3_16_6000ac5)
	%cb2 = load ptr, ptr @native_cb_onVideoSizeChanged_3_16_6000ac5, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnVideoSizeChangedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IIIF_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32,System.Int32,System.Single)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoSizeChangedDeprecated(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Int32,System.Int32,System.Single)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVideoSizeChangedDeprecated(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Int32,System.Int32,System.Int32,System.Single)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onVideoSizeChanged__Landroidx_media3_exoplayer_analytics_AnalyticsListener_00024EventTime_2IIIF(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, float noundef %4) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVideoSizeChanged_3_16_6000ac6, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %5
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666054, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVideoSizeChanged_3_16_6000ac6)
	%cb2 = load ptr, ptr @native_cb_onVideoSizeChanged_3_16_6000ac6, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %5
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %5]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, float noundef %4)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnVolumeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_F_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Single)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVolumeChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Single)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnVolumeChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Single)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onVolumeChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, float noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onVolumeChanged_3_16_6000ac7, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 16, i32 noundef 100666055, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onVolumeChanged_3_16_6000ac7)
	%cb2 = load ptr, ptr @native_cb_onVolumeChanged_3_16_6000ac7, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, float noundef %1)
	ret void
}

; Method: System.Void Android.Media.MediaPlayer/IOnPreparedListenerInvoker::n_OnPrepared_Landroid_media_MediaPlayer__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Media.MediaPlayer/IOnPreparedListener::OnPrepared(Android.Media.MediaPlayer)
; Implemented: System.Void Android.Media.MediaPlayer/IOnPreparedListener::OnPrepared(Android.Media.MediaPlayer)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_MediaPlayerKernel_1PreparedListener_n_1onPrepared(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPrepared_0_17_60006af, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 17, i32 noundef 100665007, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPrepared_0_17_60006af)
	%cb2 = load ptr, ptr @native_cb_onPrepared_0_17_60006af, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.SByte Android.Media.MediaPlayer/IOnInfoListenerInvoker::n_OnInfo_Landroid_media_MediaPlayer_II_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Media.MediaPlayer/IOnInfoListener::OnInfo(Android.Media.MediaPlayer,Android.Media.MediaInfo,System.Int32)
; Implemented: System.Boolean Android.Media.MediaPlayer/IOnInfoListener::OnInfo(Android.Media.MediaPlayer,Android.Media.MediaInfo,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64928605a5ef146bd8_MediaPlayerKernel_1InfoListener_n_1onInfo(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onInfo_0_18_60006a3, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 18, i32 noundef 100664995, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onInfo_0_18_60006a3)
	%cb2 = load ptr, ptr @native_cb_onInfo_0_18_60006a3, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	%4 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2)
	ret i1 %4
}

; Method: System.SByte Android.Media.MediaPlayer/IOnErrorListenerInvoker::n_OnError_Landroid_media_MediaPlayer_II_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Media.MediaPlayer/IOnErrorListener::OnError(Android.Media.MediaPlayer,Android.Media.MediaError,System.Int32)
; Implemented: System.Boolean Android.Media.MediaPlayer/IOnErrorListener::OnError(Android.Media.MediaPlayer,Android.Media.MediaError,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64928605a5ef146bd8_MediaPlayerKernel_1ErrorListener_n_1onError(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onError_0_19_6000697, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 19, i32 noundef 100664983, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onError_0_19_6000697)
	%cb2 = load ptr, ptr @native_cb_onError_0_19_6000697, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	%4 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2)
	ret i1 %4
}

; Method: System.Void Android.Media.MediaPlayer/IOnBufferingUpdateListenerInvoker::n_OnBufferingUpdate_Landroid_media_MediaPlayer_I_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Media.MediaPlayer/IOnBufferingUpdateListener::OnBufferingUpdate(Android.Media.MediaPlayer,System.Int32)
; Implemented: System.Void Android.Media.MediaPlayer/IOnBufferingUpdateListener::OnBufferingUpdate(Android.Media.MediaPlayer,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_MediaPlayerKernel_1BufferingListener_n_1onBufferingUpdate(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onBufferingUpdate_0_20_600067f, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 20, i32 noundef 100664959, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onBufferingUpdate_0_20_600067f)
	%cb2 = load ptr, ptr @native_cb_onBufferingUpdate_0_20_600067f, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1)
	ret void
}

; Method: System.Void Android.Media.MediaPlayer/IOnCompletionListenerInvoker::n_OnCompletion_Landroid_media_MediaPlayer__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Media.MediaPlayer/IOnCompletionListener::OnCompletion(Android.Media.MediaPlayer)
; Implemented: System.Void Android.Media.MediaPlayer/IOnCompletionListener::OnCompletion(Android.Media.MediaPlayer)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_MediaPlayerKernel_1CompletionListener_n_1onCompletion(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onCompletion_0_21_600068b, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 21, i32 noundef 100664971, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onCompletion_0_21_600068b)
	%cb2 = load ptr, ptr @native_cb_onCompletion_0_21_600068b, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void Android.Content.BroadcastReceiver::n_OnReceive_Landroid_content_Context_Landroid_content_Intent__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Content.BroadcastReceiver::OnReceive(Android.Content.Context,Android.Content.Intent)
; Implemented: System.Void TaoLive.Tv.BootReceiver::OnReceive(Android.Content.Context,Android.Content.Intent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_com_taolive_tv_BootReceiver_n_1onReceive(ptr noundef %env, ptr noundef %klass, ptr noundef %context, ptr noundef %intent) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onReceive_0_22_6001063, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 22, i32 noundef 100667491, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onReceive_0_22_6001063)
	%cb2 = load ptr, ptr @native_cb_onReceive_0_22_6001063, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %context, ptr noundef %intent)
	ret void
}

; Method: System.Void Java.Lang.Thread/IUncaughtExceptionHandlerInvoker::n_UncaughtException_Ljava_lang_Thread_Ljava_lang_Throwable__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Java.Lang.Thread/IUncaughtExceptionHandler::UncaughtException(Java.Lang.Thread,Java.Lang.Throwable)
; Implemented: System.Void Java.Lang.Thread/IUncaughtExceptionHandler::UncaughtException(Java.Lang.Thread,Java.Lang.Throwable)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_UncaughtCrashPeer_n_1uncaughtException(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_uncaughtException_0_23_6001959, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 23, i32 noundef 100669785, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_uncaughtException_0_23_6001959)
	%cb2 = load ptr, ptr @native_cb_uncaughtException_0_23_6001959, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.Void Android.App.Activity::n_OnCreate_Landroid_os_Bundle__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.App.Activity::OnCreate(Android.OS.Bundle)
; Implemented: System.Void TaoLive.Tv.MainActivity::OnCreate(Android.OS.Bundle)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_n_1onCreate(ptr noundef %env, ptr noundef %klass, ptr noundef %savedInstanceState) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onCreate_0_24_60011b5, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 24, i32 noundef 100667829, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onCreate_0_24_60011b5)
	%cb2 = load ptr, ptr @native_cb_onCreate_0_24_60011b5, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %savedInstanceState)
	ret void
}

; Method: System.Void Android.App.Activity::n_OnResume_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.App.Activity::OnResume()
; Implemented: System.Void TaoLive.Tv.MainActivity::OnResume()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_n_1onResume(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onResume_0_24_60011b6, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 24, i32 noundef 100667830, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onResume_0_24_60011b6)
	%cb2 = load ptr, ptr @native_cb_onResume_0_24_60011b6, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void Android.App.Activity::n_OnPause_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.App.Activity::OnPause()
; Implemented: System.Void TaoLive.Tv.MainActivity::OnPause()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_n_1onPause(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPause_0_24_60011b7, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 24, i32 noundef 100667831, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onPause_0_24_60011b7)
	%cb2 = load ptr, ptr @native_cb_onPause_0_24_60011b7, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void Android.App.Activity::n_OnTrimMemory_I_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.App.Activity::OnTrimMemory(Android.Content.TrimMemory)
; Implemented: System.Void TaoLive.Tv.MainActivity::OnTrimMemory(Android.Content.TrimMemory)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_n_1onTrimMemory(ptr noundef %env, ptr noundef %klass, i32 noundef %trimLevel) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTrimMemory_0_24_60011b8, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 24, i32 noundef 100667832, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onTrimMemory_0_24_60011b8)
	%cb2 = load ptr, ptr @native_cb_onTrimMemory_0_24_60011b8, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %trimLevel)
	ret void
}

; Method: System.Void Android.App.Activity::n_OnDestroy_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.App.Activity::OnDestroy()
; Implemented: System.Void TaoLive.Tv.MainActivity::OnDestroy()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_n_1onDestroy(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDestroy_0_24_60011b9, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 24, i32 noundef 100667833, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDestroy_0_24_60011b9)
	%cb2 = load ptr, ptr @native_cb_onDestroy_0_24_60011b9, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.SByte Android.App.Activity::n_OnKeyDown_ILandroid_view_KeyEvent__mm_wrapper(System.IntPtr,System.IntPtr,System.Int32,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.App.Activity::OnKeyDown(Android.Views.Keycode,Android.Views.KeyEvent)
; Implemented: System.Boolean TaoLive.Tv.MainActivity::OnKeyDown(Android.Views.Keycode,Android.Views.KeyEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64498e9bc45e39a552_MainActivity_n_1onKeyDown(ptr noundef %env, ptr noundef %klass, i32 noundef %keyCode, ptr noundef %e) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onKeyDown_0_24_60011ba, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 24, i32 noundef 100667834, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onKeyDown_0_24_60011ba)
	%cb2 = load ptr, ptr @native_cb_onKeyDown_0_24_60011ba, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %keyCode, ptr noundef %e)
	ret i1 %1
}

; Method: System.SByte Android.App.Activity::n_OnKeyUp_ILandroid_view_KeyEvent__mm_wrapper(System.IntPtr,System.IntPtr,System.Int32,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.App.Activity::OnKeyUp(Android.Views.Keycode,Android.Views.KeyEvent)
; Implemented: System.Boolean TaoLive.Tv.MainActivity::OnKeyUp(Android.Views.Keycode,Android.Views.KeyEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64498e9bc45e39a552_MainActivity_n_1onKeyUp(ptr noundef %env, ptr noundef %klass, i32 noundef %keyCode, ptr noundef %e) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onKeyUp_0_24_60011bb, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 24, i32 noundef 100667835, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onKeyUp_0_24_60011bb)
	%cb2 = load ptr, ptr @native_cb_onKeyUp_0_24_60011bb, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %keyCode, ptr noundef %e)
	ret i1 %1
}

; Method: System.SByte Android.App.Activity::n_OnKeyLongPress_ILandroid_view_KeyEvent__mm_wrapper(System.IntPtr,System.IntPtr,System.Int32,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.App.Activity::OnKeyLongPress(Android.Views.Keycode,Android.Views.KeyEvent)
; Implemented: System.Boolean TaoLive.Tv.MainActivity::OnKeyLongPress(Android.Views.Keycode,Android.Views.KeyEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64498e9bc45e39a552_MainActivity_n_1onKeyLongPress(ptr noundef %env, ptr noundef %klass, i32 noundef %keyCode, ptr noundef %e) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onKeyLongPress_0_24_60011bc, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 24, i32 noundef 100667836, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onKeyLongPress_0_24_60011bc)
	%cb2 = load ptr, ptr @native_cb_onKeyLongPress_0_24_60011bc, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %keyCode, ptr noundef %e)
	ret i1 %1
}

; Method: System.Void Android.Views.TextureView/ISurfaceTextureListenerInvoker::n_OnSurfaceTextureAvailable_Landroid_graphics_SurfaceTexture_II_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.TextureView/ISurfaceTextureListener::OnSurfaceTextureAvailable(Android.Graphics.SurfaceTexture,System.Int32,System.Int32)
; Implemented: System.Void Android.Views.TextureView/ISurfaceTextureListener::OnSurfaceTextureAvailable(Android.Graphics.SurfaceTexture,System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_1TextureHook_n_1onSurfaceTextureAvailable(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSurfaceTextureAvailable_0_25_6000ba7, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 25, i32 noundef 100666279, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSurfaceTextureAvailable_0_25_6000ba7)
	%cb2 = load ptr, ptr @native_cb_onSurfaceTextureAvailable_0_25_6000ba7, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2)
	ret void
}

; Method: System.SByte Android.Views.TextureView/ISurfaceTextureListenerInvoker::n_OnSurfaceTextureDestroyed_Landroid_graphics_SurfaceTexture__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.TextureView/ISurfaceTextureListener::OnSurfaceTextureDestroyed(Android.Graphics.SurfaceTexture)
; Implemented: System.Boolean Android.Views.TextureView/ISurfaceTextureListener::OnSurfaceTextureDestroyed(Android.Graphics.SurfaceTexture)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64498e9bc45e39a552_MainActivity_1TextureHook_n_1onSurfaceTextureDestroyed(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSurfaceTextureDestroyed_0_25_6000ba8, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 25, i32 noundef 100666280, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSurfaceTextureDestroyed_0_25_6000ba8)
	%cb2 = load ptr, ptr @native_cb_onSurfaceTextureDestroyed_0_25_6000ba8, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	%2 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret i1 %2
}

; Method: System.Void Android.Views.TextureView/ISurfaceTextureListenerInvoker::n_OnSurfaceTextureSizeChanged_Landroid_graphics_SurfaceTexture_II_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.TextureView/ISurfaceTextureListener::OnSurfaceTextureSizeChanged(Android.Graphics.SurfaceTexture,System.Int32,System.Int32)
; Implemented: System.Void Android.Views.TextureView/ISurfaceTextureListener::OnSurfaceTextureSizeChanged(Android.Graphics.SurfaceTexture,System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_1TextureHook_n_1onSurfaceTextureSizeChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSurfaceTextureSizeChanged_0_25_6000ba9, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 25, i32 noundef 100666281, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSurfaceTextureSizeChanged_0_25_6000ba9)
	%cb2 = load ptr, ptr @native_cb_onSurfaceTextureSizeChanged_0_25_6000ba9, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2)
	ret void
}

; Method: System.Void Android.Views.TextureView/ISurfaceTextureListenerInvoker::n_OnSurfaceTextureUpdated_Landroid_graphics_SurfaceTexture__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.TextureView/ISurfaceTextureListener::OnSurfaceTextureUpdated(Android.Graphics.SurfaceTexture)
; Implemented: System.Void Android.Views.TextureView/ISurfaceTextureListener::OnSurfaceTextureUpdated(Android.Graphics.SurfaceTexture)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_1TextureHook_n_1onSurfaceTextureUpdated(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSurfaceTextureUpdated_0_25_6000baa, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 25, i32 noundef 100666282, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onSurfaceTextureUpdated_0_25_6000baa)
	%cb2 = load ptr, ptr @native_cb_onSurfaceTextureUpdated_0_25_6000baa, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void Android.Content.IDialogInterfaceOnCancelListenerInvoker::n_OnCancel_Landroid_content_DialogInterface__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Content.IDialogInterfaceOnCancelListener::OnCancel(Android.Content.IDialogInterface)
; Implemented: System.Void Android.Content.IDialogInterfaceOnCancelListener::OnCancel(Android.Content.IDialogInterface)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_1DialogActionPeer_n_1onCancel(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onCancel_0_26_60010be, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 26, i32 noundef 100667582, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onCancel_0_26_60010be)
	%cb2 = load ptr, ptr @native_cb_onCancel_0_26_60010be, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void Android.Content.IDialogInterfaceOnDismissListenerInvoker::n_OnDismiss_Landroid_content_DialogInterface__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Content.IDialogInterfaceOnDismissListener::OnDismiss(Android.Content.IDialogInterface)
; Implemented: System.Void Android.Content.IDialogInterfaceOnDismissListener::OnDismiss(Android.Content.IDialogInterface)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_1DismissActionPeer_n_1onDismiss(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDismiss_0_27_60010ca, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 27, i32 noundef 100667594, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onDismiss_0_27_60010ca)
	%cb2 = load ptr, ptr @native_cb_onDismiss_0_27_60010ca, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Int32 Android.Widget.BaseAdapter::n_GetCount_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int32 Android.Widget.BaseAdapter::get_Count()
; Implemented: System.Int32 TaoLive.Tv.MainActivity/ChannelListAdapter::get_Count()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i32 @Java_crc64498e9bc45e39a552_MainActivity_1ChannelListAdapter_n_1getCount(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getCount_0_28_60003f9, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 28, i32 noundef 100664313, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getCount_0_28_60003f9)
	%cb2 = load ptr, ptr @native_cb_getCount_0_28_60003f9, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i32 %fn(ptr noundef %env, ptr noundef %klass)
	ret i32 %1
}

; Method: System.IntPtr Android.Widget.BaseAdapter::n_GetItem_I_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: Java.Lang.Object Android.Widget.BaseAdapter::GetItem(System.Int32)
; Implemented: Java.Lang.Object TaoLive.Tv.MainActivity/ChannelListAdapter::GetItem(System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_crc64498e9bc45e39a552_MainActivity_1ChannelListAdapter_n_1getItem(ptr noundef %env, ptr noundef %klass, i32 noundef %position) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getItem_0_28_60003fa, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 28, i32 noundef 100664314, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getItem_0_28_60003fa)
	%cb2 = load ptr, ptr @native_cb_getItem_0_28_60003fa, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %position)
	ret ptr %1
}

; Method: System.Int64 Android.Widget.BaseAdapter::n_GetItemId_I_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int64 Android.Widget.BaseAdapter::GetItemId(System.Int32)
; Implemented: System.Int64 TaoLive.Tv.MainActivity/ChannelListAdapter::GetItemId(System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i64 @Java_crc64498e9bc45e39a552_MainActivity_1ChannelListAdapter_n_1getItemId(ptr noundef %env, ptr noundef %klass, i32 noundef %position) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getItemId_0_28_60003fb, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 28, i32 noundef 100664315, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getItemId_0_28_60003fb)
	%cb2 = load ptr, ptr @native_cb_getItemId_0_28_60003fb, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i64 %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %position)
	ret i64 %1
}

; Method: System.IntPtr Android.Widget.BaseAdapter::n_GetView_ILandroid_view_View_Landroid_view_ViewGroup__mm_wrapper(System.IntPtr,System.IntPtr,System.Int32,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: Android.Views.View Android.Widget.BaseAdapter::GetView(System.Int32,Android.Views.View,Android.Views.ViewGroup)
; Implemented: Android.Views.View TaoLive.Tv.MainActivity/ChannelListAdapter::GetView(System.Int32,Android.Views.View,Android.Views.ViewGroup)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_crc64498e9bc45e39a552_MainActivity_1ChannelListAdapter_n_1getView(ptr noundef %env, ptr noundef %klass, i32 noundef %position, ptr noundef %convertView, ptr noundef %parent) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getView_0_28_60003fc, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 28, i32 noundef 100664316, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_getView_0_28_60003fc)
	%cb2 = load ptr, ptr @native_cb_getView_0_28_60003fc, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %position, ptr noundef %convertView, ptr noundef %parent)
	ret ptr %1
}

; Method: System.Void Android.Views.View::n_OnMeasure_II_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View::OnMeasure(System.Int32,System.Int32)
; Implemented: System.Void TaoLive.Tv.MainActivity/FlowLayout::OnMeasure(System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_1FlowLayout_n_1onMeasure__II(ptr noundef %env, ptr noundef %klass, i32 noundef %widthMeasureSpec, i32 noundef %heightMeasureSpec) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMeasure_0_29_60007af, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 29, i32 noundef 100665263, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onMeasure_0_29_60007af)
	%cb2 = load ptr, ptr @native_cb_onMeasure_0_29_60007af, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %widthMeasureSpec, i32 noundef %heightMeasureSpec)
	ret void
}

; Method: System.Void Android.Views.View::n_OnMeasure_II_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View::OnMeasure(System.Int32,System.Int32)
; Implemented: System.Void TaoLive.Tv.MainActivity/MaxHeightScrollView::OnMeasure(System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_1MaxHeightScrollView_n_1onMeasure__II(ptr noundef %env, ptr noundef %klass, i32 noundef %widthMeasureSpec, i32 noundef %heightMeasureSpec) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMeasure_0_29_60007af, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 29, i32 noundef 100665263, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onMeasure_0_29_60007af)
	%cb2 = load ptr, ptr @native_cb_onMeasure_0_29_60007af, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %widthMeasureSpec, i32 noundef %heightMeasureSpec)
	ret void
}

; Method: System.Void Android.Views.ViewGroup::n_OnLayout_ZIIII_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte,System.Int32,System.Int32,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.ViewGroup::OnLayout(System.Boolean,System.Int32,System.Int32,System.Int32,System.Int32)
; Implemented: System.Void TaoLive.Tv.MainActivity/FlowLayout::OnLayout(System.Boolean,System.Int32,System.Int32,System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_MainActivity_1FlowLayout_n_1onLayout(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %changed, i32 noundef %l, i32 noundef %t, i32 noundef %r, i32 noundef %b) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLayout_0_30_6000c26, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 30, i32 noundef 100666406, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onLayout_0_30_6000c26)
	%cb2 = load ptr, ptr @native_cb_onLayout_0_30_6000c26, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef zeroext %changed, i32 noundef %l, i32 noundef %t, i32 noundef %r, i32 noundef %b)
	ret void
}

; Method: System.Void Android.Net.ConnectivityManager/NetworkCallback::n_OnAvailable_Landroid_net_Network__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Net.ConnectivityManager/NetworkCallback::OnAvailable(Android.Net.Network)
; Implemented: System.Void TaoLive.Tv.WifiAssist/WatchCallback::OnAvailable(Android.Net.Network)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_WifiAssist_1WatchCallback_n_1onAvailable(ptr noundef %env, ptr noundef %klass, ptr noundef %network) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAvailable_0_31_6000f3e, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 31, i32 noundef 100667198, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onAvailable_0_31_6000f3e)
	%cb2 = load ptr, ptr @native_cb_onAvailable_0_31_6000f3e, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %network)
	ret void
}

; Method: System.Void Android.Net.ConnectivityManager/NetworkCallback::n_OnLost_Landroid_net_Network__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Net.ConnectivityManager/NetworkCallback::OnLost(Android.Net.Network)
; Implemented: System.Void TaoLive.Tv.WifiAssist/WatchCallback::OnLost(Android.Net.Network)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64498e9bc45e39a552_WifiAssist_1WatchCallback_n_1onLost(ptr noundef %env, ptr noundef %klass, ptr noundef %network) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLost_0_31_6000f3f, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 31, i32 noundef 100667199, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_onLost_0_31_6000f3f)
	%cb2 = load ptr, ptr @native_cb_onLost_0_31_6000f3f, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %network)
	ret void
}

; Method: System.Void Java.Interop.TypeManager/JavaTypeManager::n_Activate_mm(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: none
; Implemented: none
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_TypeManager_n_1activate(ptr noundef %env, ptr noundef %klass, ptr noundef %jnienv, ptr noundef %jclass, ptr noundef %typename_ptr, ptr noundef %signature_ptr) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_activate_0_32_6001a95, align 4, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 4, !tbaa !3
	call void %get_func_ptr(i32 noundef 101, i32 noundef 32, i32 noundef 100670101, ptr nonnull noundef align(4) dereferenceable(4) @native_cb_activate_0_32_6001a95)
	%cb2 = load ptr, ptr @native_cb_activate_0_32_6001a95, align 4, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %jnienv, ptr noundef %jclass, ptr noundef %typename_ptr, ptr noundef %signature_ptr)
	ret void
}

; Strings
@.mm.0 = private unnamed_addr constant [120 x i8] c"Javax.Net.Ssl.IX509TrustManagerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.1 = private unnamed_addr constant [114 x i8] c"Javax.Net.Ssl.ISSLSessionInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.2 = private unnamed_addr constant [120 x i8] c"Javax.Net.Ssl.IHostnameVerifierInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.3 = private unnamed_addr constant [136 x i8] c"Android.Widget.AdapterView/IOnItemClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.4 = private unnamed_addr constant [124 x i8] c"Android.Views.View/IOnClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.5 = private unnamed_addr constant [130 x i8] c"Android.Views.View/IOnFocusChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.6 = private unnamed_addr constant [131 x i8] c"Android.Views.View/IOnLayoutChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.7 = private unnamed_addr constant [128 x i8] c"Android.Views.View/IOnLongClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.8 = private unnamed_addr constant [121 x i8] c"Android.Views.View/IOnLongClickListener, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.9 = private unnamed_addr constant [101 x i8] c"Java.IO.InputStream, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.10 = private unnamed_addr constant [98 x i8] c"Java.Lang.Object, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.11 = private unnamed_addr constant [102 x i8] c"Java.IO.OutputStream, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.12 = private unnamed_addr constant [108 x i8] c"Java.Lang.IRunnableInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.13 = private unnamed_addr constant [143 x i8] c"AndroidX.Media3.DataSource.ITransferListenerInvoker, Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null\00", align 1
@.mm.14 = private unnamed_addr constant [126 x i8] c"AndroidX.Media3.Common.IPlayerListener, Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null\00", align 1
@.mm.15 = private unnamed_addr constant [157 x i8] c"AndroidX.Media3.ExoPlayer.Video.IVideoFrameMetadataListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null\00", align 1
@.mm.16 = private unnamed_addr constant [145 x i8] c"AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null\00", align 1
@.mm.17 = private unnamed_addr constant [134 x i8] c"Android.Media.MediaPlayer/IOnPreparedListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.18 = private unnamed_addr constant [130 x i8] c"Android.Media.MediaPlayer/IOnInfoListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.19 = private unnamed_addr constant [131 x i8] c"Android.Media.MediaPlayer/IOnErrorListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.20 = private unnamed_addr constant [141 x i8] c"Android.Media.MediaPlayer/IOnBufferingUpdateListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.21 = private unnamed_addr constant [136 x i8] c"Android.Media.MediaPlayer/IOnCompletionListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.22 = private unnamed_addr constant [115 x i8] c"Android.Content.BroadcastReceiver, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.23 = private unnamed_addr constant [131 x i8] c"Java.Lang.Thread/IUncaughtExceptionHandlerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.24 = private unnamed_addr constant [102 x i8] c"Android.App.Activity, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.25 = private unnamed_addr constant [138 x i8] c"Android.Views.TextureView/ISurfaceTextureListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.26 = private unnamed_addr constant [137 x i8] c"Android.Content.IDialogInterfaceOnCancelListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.27 = private unnamed_addr constant [138 x i8] c"Android.Content.IDialogInterfaceOnDismissListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.28 = private unnamed_addr constant [108 x i8] c"Android.Widget.BaseAdapter, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.29 = private unnamed_addr constant [100 x i8] c"Android.Views.View, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.30 = private unnamed_addr constant [105 x i8] c"Android.Views.ViewGroup, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.31 = private unnamed_addr constant [129 x i8] c"Android.Net.ConnectivityManager/NetworkCallback, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.32 = private unnamed_addr constant [122 x i8] c"Java.Interop.TypeManager/JavaTypeManager, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.33 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

;MarshalMethodName
@.MarshalMethodName.0_name = private unnamed_addr constant [121 x i8] c"n_CheckClientTrusted_arrayLjava_security_cert_X509Certificate_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.1_name = private unnamed_addr constant [121 x i8] c"n_CheckServerTrusted_arrayLjava_security_cert_X509Certificate_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.2_name = private unnamed_addr constant [47 x i8] c"n_GetAcceptedIssuers_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.3_name = private unnamed_addr constant [53 x i8] c"n_GetApplicationBufferSize_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.4_name = private unnamed_addr constant [43 x i8] c"n_GetCipherSuite_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.5_name = private unnamed_addr constant [44 x i8] c"n_GetCreationTime_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.6_name = private unnamed_addr constant [36 x i8] c"n_IsValid_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.7_name = private unnamed_addr constant [48 x i8] c"n_GetLastAccessedTime_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.8_name = private unnamed_addr constant [46 x i8] c"n_GetLocalPrincipal_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.9_name = private unnamed_addr constant [48 x i8] c"n_GetPacketBufferSize_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.10_name = private unnamed_addr constant [40 x i8] c"n_GetPeerHost_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.11_name = private unnamed_addr constant [40 x i8] c"n_GetPeerPort_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.12_name = private unnamed_addr constant [45 x i8] c"n_GetPeerPrincipal_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.13_name = private unnamed_addr constant [40 x i8] c"n_GetProtocol_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.14_name = private unnamed_addr constant [46 x i8] c"n_GetSessionContext_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.15_name = private unnamed_addr constant [34 x i8] c"n_GetId_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.16_name = private unnamed_addr constant [49 x i8] c"n_GetLocalCertificates_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.17_name = private unnamed_addr constant [52 x i8] c"n_GetPeerCertificateChain_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.18_name = private unnamed_addr constant [48 x i8] c"n_GetPeerCertificates_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.19_name = private unnamed_addr constant [63 x i8] c"n_GetValue_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.20_name = private unnamed_addr constant [42 x i8] c"n_GetValueNames_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.21_name = private unnamed_addr constant [39 x i8] c"n_Invalidate_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.22_name = private unnamed_addr constant [88 x i8] c"n_PutValue_Ljava_lang_String_Ljava_lang_Object__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.23_name = private unnamed_addr constant [66 x i8] c"n_RemoveValue_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.24_name = private unnamed_addr constant [94 x i8] c"n_Verify_Ljava_lang_String_Ljavax_net_ssl_SSLSession__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.25_name = private unnamed_addr constant [116 x i8] c"n_OnItemClick_Landroid_widget_AdapterView_Landroid_view_View_IJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32,Int64)\00", align 1
@.MarshalMethodName.26_name = private unnamed_addr constant [63 x i8] c"n_OnClick_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.27_name = private unnamed_addr constant [76 x i8] c"n_OnFocusChange_Landroid_view_View_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.28_name = private unnamed_addr constant [126 x i8] c"n_OnLayoutChange_Landroid_view_View_IIIIIIII_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,Int32,Int32,Int32,Int32,Int32,Int32)\00", align 1
@.MarshalMethodName.29_name = private unnamed_addr constant [67 x i8] c"n_OnLongClick_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.30_name = private unnamed_addr constant [91 x i8] c"n_OnLongClickUseDefaultHapticFeedback_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.31_name = private unnamed_addr constant [34 x i8] c"n_Close_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.32_name = private unnamed_addr constant [33 x i8] c"n_Read_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.33_name = private unnamed_addr constant [47 x i8] c"n_Read_arrayB_mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.34_name = private unnamed_addr constant [61 x i8] c"n_Read_arrayBII_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.35_name = private unnamed_addr constant [61 x i8] c"n_Equals_Ljava_lang_Object__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.36_name = private unnamed_addr constant [40 x i8] c"n_GetHashCode_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.37_name = private unnamed_addr constant [37 x i8] c"n_ToString_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.38_name = private unnamed_addr constant [34 x i8] c"n_Flush_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.39_name = private unnamed_addr constant [48 x i8] c"n_Write_arrayB_mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.40_name = private unnamed_addr constant [62 x i8] c"n_Write_arrayBII_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.41_name = private unnamed_addr constant [42 x i8] c"n_Write_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.42_name = private unnamed_addr constant [32 x i8] c"n_Run_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.43_name = private unnamed_addr constant [152 x i8] c"n_OnBytesTransferred_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_ZI_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte,Int32)\00", align 1
@.MarshalMethodName.44_name = private unnamed_addr constant [140 x i8] c"n_OnTransferEnd_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.45_name = private unnamed_addr constant [149 x i8] c"n_OnTransferInitializing_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.46_name = private unnamed_addr constant [142 x i8] c"n_OnTransferStart_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.47_name = private unnamed_addr constant [101 x i8] c"n_OnAudioAttributesChanged_Landroidx_media3_common_AudioAttributes__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.48_name = private unnamed_addr constant [60 x i8] c"n_OnAudioSessionIdChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.49_name = private unnamed_addr constant [103 x i8] c"n_OnAvailableCommandsChanged_Landroidx_media3_common_Player_Commands__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.50_name = private unnamed_addr constant [81 x i8] c"n_OnCues_Landroidx_media3_common_text_CueGroup__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.51_name = private unnamed_addr constant [69 x i8] c"n_OnCuesDeprecated_Ljava_util_List__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.52_name = private unnamed_addr constant [91 x i8] c"n_OnDeviceInfoChanged_Landroidx_media3_common_DeviceInfo__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.53_name = private unnamed_addr constant [65 x i8] c"n_OnDeviceVolumeChanged_IZ_mm_wrapper(IntPtr,IntPtr,Int32,SByte)\00", align 1
@.MarshalMethodName.54_name = private unnamed_addr constant [121 x i8] c"n_OnEvents_Landroidx_media3_common_Player_Landroidx_media3_common_Player_Events__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.55_name = private unnamed_addr constant [55 x i8] c"n_OnIsLoadingChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.56_name = private unnamed_addr constant [55 x i8] c"n_OnIsPlayingChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.57_name = private unnamed_addr constant [53 x i8] c"n_OnLoadingChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.58_name = private unnamed_addr constant [71 x i8] c"n_OnMaxSeekToPreviousPositionChanged_J_mm_wrapper(IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.59_name = private unnamed_addr constant [99 x i8] c"n_OnMediaItemTransition_Landroidx_media3_common_MediaItem_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.60_name = private unnamed_addr constant [97 x i8] c"n_OnMediaMetadataChanged_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.61_name = private unnamed_addr constant [80 x i8] c"n_OnMetadata_Landroidx_media3_common_Metadata__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.62_name = private unnamed_addr constant [66 x i8] c"n_OnPlayWhenReadyChanged_ZI_mm_wrapper(IntPtr,IntPtr,SByte,Int32)\00", align 1
@.MarshalMethodName.63_name = private unnamed_addr constant [107 x i8] c"n_OnPlaybackParametersChanged_Landroidx_media3_common_PlaybackParameters__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.64_name = private unnamed_addr constant [59 x i8] c"n_OnPlaybackStateChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.65_name = private unnamed_addr constant [71 x i8] c"n_OnPlaybackSuppressionReasonChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.66_name = private unnamed_addr constant [92 x i8] c"n_OnPlayerError_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.67_name = private unnamed_addr constant [99 x i8] c"n_OnPlayerErrorChanged_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.68_name = private unnamed_addr constant [64 x i8] c"n_OnPlayerStateChanged_ZI_mm_wrapper(IntPtr,IntPtr,SByte,Int32)\00", align 1
@.MarshalMethodName.69_name = private unnamed_addr constant [100 x i8] c"n_OnPlaylistMetadataChanged_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.70_name = private unnamed_addr constant [162 x i8] c"n_OnPositionDiscontinuity_Landroidx_media3_common_Player_PositionInfo_Landroidx_media3_common_Player_PositionInfo_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.71_name = private unnamed_addr constant [49 x i8] c"n_OnRenderedFirstFrame_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.72_name = private unnamed_addr constant [56 x i8] c"n_OnRepeatModeChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.73_name = private unnamed_addr constant [63 x i8] c"n_OnSeekBackIncrementChanged_J_mm_wrapper(IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.74_name = private unnamed_addr constant [66 x i8] c"n_OnSeekForwardIncrementChanged_J_mm_wrapper(IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.75_name = private unnamed_addr constant [64 x i8] c"n_OnShuffleModeEnabledChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.76_name = private unnamed_addr constant [64 x i8] c"n_OnSkipSilenceEnabledChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.77_name = private unnamed_addr constant [64 x i8] c"n_OnSurfaceSizeChanged_II_mm_wrapper(IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.78_name = private unnamed_addr constant [94 x i8] c"n_OnTimelineChanged_Landroidx_media3_common_Timeline_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.79_name = private unnamed_addr constant [119 x i8] c"n_OnTrackSelectionParametersChanged_Landroidx_media3_common_TrackSelectionParameters__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.80_name = private unnamed_addr constant [83 x i8] c"n_OnTracksChanged_Landroidx_media3_common_Tracks__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.81_name = private unnamed_addr constant [89 x i8] c"n_OnVideoSizeChanged_Landroidx_media3_common_VideoSize__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.82_name = private unnamed_addr constant [53 x i8] c"n_OnVolumeChanged_F_mm_wrapper(IntPtr,IntPtr,Single)\00", align 1
@.MarshalMethodName.83_name = private unnamed_addr constant [145 x i8] c"n_OnVideoFrameAboutToBeRendered_JJLandroidx_media3_common_Format_Landroid_media_MediaFormat__mm_wrapper(IntPtr,IntPtr,Int64,Int64,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.84_name = private unnamed_addr constant [173 x i8] c"n_OnAudioAttributesChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_AudioAttributes__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.85_name = private unnamed_addr constant [147 x i8] c"n_OnAudioCodecError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.86_name = private unnamed_addr constant [169 x i8] c"n_OnAudioDecoderInitializedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_J_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.87_name = private unnamed_addr constant [166 x i8] c"n_OnAudioDecoderInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_JJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64,Int64)\00", align 1
@.MarshalMethodName.88_name = private unnamed_addr constant [149 x i8] c"n_OnAudioDecoderReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.89_name = private unnamed_addr constant [167 x i8] c"n_OnAudioDisabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.90_name = private unnamed_addr constant [166 x i8] c"n_OnAudioEnabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.91_name = private unnamed_addr constant [222 x i8] c"n_OnAudioInputFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Format_Landroidx_media3_exoplayer_DecoderReuseEvaluation__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.92_name = private unnamed_addr constant [133 x i8] c"n_OnAudioPositionAdvancing_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.93_name = private unnamed_addr constant [132 x i8] c"n_OnAudioSessionIdChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.94_name = private unnamed_addr constant [146 x i8] c"n_OnAudioSinkError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.95_name = private unnamed_addr constant [192 x i8] c"n_OnAudioTrackInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.96_name = private unnamed_addr constant [189 x i8] c"n_OnAudioTrackReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.97_name = private unnamed_addr constant [138 x i8] c"n_OnAudioUnderrun_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJJ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int64,Int64)\00", align 1
@.MarshalMethodName.98_name = private unnamed_addr constant [175 x i8] c"n_OnAvailableCommandsChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Player_Commands__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.99_name = private unnamed_addr constant [142 x i8] c"n_OnBandwidthEstimate_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJJ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int64,Int64)\00", align 1
@.MarshalMethodName.100_name = private unnamed_addr constant [153 x i8] c"n_OnCues_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_text_CueGroup__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.101_name = private unnamed_addr constant [141 x i8] c"n_OnCuesDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_util_List__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.102_name = private unnamed_addr constant [163 x i8] c"n_OnDeviceInfoChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_DeviceInfo__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.103_name = private unnamed_addr constant [137 x i8] c"n_OnDeviceVolumeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IZ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,SByte)\00", align 1
@.MarshalMethodName.104_name = private unnamed_addr constant [182 x i8] c"n_OnDownstreamFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.105_name = private unnamed_addr constant [117 x i8] c"n_OnDrmKeysLoaded_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.106_name = private unnamed_addr constant [171 x i8] c"n_OnDrmKeysLoaded2_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_drm_KeyRequestInfo__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.107_name = private unnamed_addr constant [118 x i8] c"n_OnDrmKeysRemoved_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.108_name = private unnamed_addr constant [119 x i8] c"n_OnDrmKeysRestored_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.109_name = private unnamed_addr constant [132 x i8] c"n_OnDrmSessionAcquiredDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.110_name = private unnamed_addr constant [129 x i8] c"n_OnDrmSessionAcquired_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.111_name = private unnamed_addr constant [154 x i8] c"n_OnDrmSessionManagerError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.112_name = private unnamed_addr constant [122 x i8] c"n_OnDrmSessionReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.113_name = private unnamed_addr constant [137 x i8] c"n_OnDroppedSeeksWhileScrubbing_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.114_name = private unnamed_addr constant [136 x i8] c"n_OnDroppedVideoFrames_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int64)\00", align 1
@.MarshalMethodName.115_name = private unnamed_addr constant [145 x i8] c"n_OnEvents_Landroidx_media3_common_Player_Landroidx_media3_exoplayer_analytics_AnalyticsListener_Events__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.116_name = private unnamed_addr constant [127 x i8] c"n_OnIsLoadingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.117_name = private unnamed_addr constant [127 x i8] c"n_OnIsPlayingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.118_name = private unnamed_addr constant [226 x i8] c"n_OnLoadCanceled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.119_name = private unnamed_addr constant [227 x i8] c"n_OnLoadCompleted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.120_name = private unnamed_addr constant [258 x i8] c"n_OnLoadError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData_Ljava_io_IOException_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.121_name = private unnamed_addr constant [232 x i8] c"n_OnLoadStarted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.122_name = private unnamed_addr constant [125 x i8] c"n_OnLoadingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.123_name = private unnamed_addr constant [143 x i8] c"n_OnMaxSeekToPreviousPositionChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.124_name = private unnamed_addr constant [171 x i8] c"n_OnMediaItemTransition_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaItem_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.125_name = private unnamed_addr constant [169 x i8] c"n_OnMediaMetadataChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.126_name = private unnamed_addr constant [152 x i8] c"n_OnMetadata_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Metadata__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.127_name = private unnamed_addr constant [138 x i8] c"n_OnPlayWhenReadyChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_ZI_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte,Int32)\00", align 1
@.MarshalMethodName.128_name = private unnamed_addr constant [179 x i8] c"n_OnPlaybackParametersChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackParameters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.129_name = private unnamed_addr constant [131 x i8] c"n_OnPlaybackStateChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.130_name = private unnamed_addr constant [143 x i8] c"n_OnPlaybackSuppressionReasonChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.131_name = private unnamed_addr constant [164 x i8] c"n_OnPlayerError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.132_name = private unnamed_addr constant [171 x i8] c"n_OnPlayerErrorChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.133_name = private unnamed_addr constant [118 x i8] c"n_OnPlayerReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.134_name = private unnamed_addr constant [136 x i8] c"n_OnPlayerStateChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_ZI_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte,Int32)\00", align 1
@.MarshalMethodName.135_name = private unnamed_addr constant [172 x i8] c"n_OnPlaylistMetadataChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.136_name = private unnamed_addr constant [234 x i8] c"n_OnPositionDiscontinuity_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Player_PositionInfo_Landroidx_media3_common_Player_PositionInfo_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.137_name = private unnamed_addr constant [142 x i8] c"n_OnPositionDiscontinuityDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.138_name = private unnamed_addr constant [154 x i8] c"n_OnRenderedFirstFrame_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Object_J_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.139_name = private unnamed_addr constant [145 x i8] c"n_OnRendererReadyChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IIZ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,SByte)\00", align 1
@.MarshalMethodName.140_name = private unnamed_addr constant [128 x i8] c"n_OnRepeatModeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.141_name = private unnamed_addr constant [135 x i8] c"n_OnSeekBackIncrementChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.142_name = private unnamed_addr constant [138 x i8] c"n_OnSeekForwardIncrementChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.143_name = private unnamed_addr constant [115 x i8] c"n_OnSeekStarted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.144_name = private unnamed_addr constant [129 x i8] c"n_OnShuffleModeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.145_name = private unnamed_addr constant [136 x i8] c"n_OnSkipSilenceEnabledChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.146_name = private unnamed_addr constant [136 x i8] c"n_OnSurfaceSizeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.147_name = private unnamed_addr constant [126 x i8] c"n_OnTimelineChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.148_name = private unnamed_addr constant [191 x i8] c"n_OnTrackSelectionParametersChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_TrackSelectionParameters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.149_name = private unnamed_addr constant [155 x i8] c"n_OnTracksChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Tracks__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.150_name = private unnamed_addr constant [176 x i8] c"n_OnUpstreamDiscarded_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.151_name = private unnamed_addr constant [147 x i8] c"n_OnVideoCodecError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.152_name = private unnamed_addr constant [169 x i8] c"n_OnVideoDecoderInitializedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_J_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.153_name = private unnamed_addr constant [166 x i8] c"n_OnVideoDecoderInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_JJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64,Int64)\00", align 1
@.MarshalMethodName.154_name = private unnamed_addr constant [149 x i8] c"n_OnVideoDecoderReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.155_name = private unnamed_addr constant [167 x i8] c"n_OnVideoDisabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.156_name = private unnamed_addr constant [166 x i8] c"n_OnVideoEnabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.157_name = private unnamed_addr constant [144 x i8] c"n_OnVideoFrameProcessingOffset_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_JI_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64,Int32)\00", align 1
@.MarshalMethodName.158_name = private unnamed_addr constant [222 x i8] c"n_OnVideoInputFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Format_Landroidx_media3_exoplayer_DecoderReuseEvaluation__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.159_name = private unnamed_addr constant [161 x i8] c"n_OnVideoSizeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_VideoSize__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.160_name = private unnamed_addr constant [159 x i8] c"n_OnVideoSizeChangedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IIIF_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,Int32,Single)\00", align 1
@.MarshalMethodName.161_name = private unnamed_addr constant [125 x i8] c"n_OnVolumeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_F_mm_wrapper(IntPtr,IntPtr,IntPtr,Single)\00", align 1
@.MarshalMethodName.162_name = private unnamed_addr constant [74 x i8] c"n_OnPrepared_Landroid_media_MediaPlayer__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.163_name = private unnamed_addr constant [84 x i8] c"n_OnInfo_Landroid_media_MediaPlayer_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.164_name = private unnamed_addr constant [85 x i8] c"n_OnError_Landroid_media_MediaPlayer_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.165_name = private unnamed_addr constant [88 x i8] c"n_OnBufferingUpdate_Landroid_media_MediaPlayer_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.166_name = private unnamed_addr constant [76 x i8] c"n_OnCompletion_Landroid_media_MediaPlayer__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.167_name = private unnamed_addr constant [102 x i8] c"n_OnReceive_Landroid_content_Context_Landroid_content_Intent__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.168_name = private unnamed_addr constant [100 x i8] c"n_UncaughtException_Ljava_lang_Thread_Ljava_lang_Throwable__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.169_name = private unnamed_addr constant [64 x i8] c"n_OnCreate_Landroid_os_Bundle__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.170_name = private unnamed_addr constant [37 x i8] c"n_OnResume_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.171_name = private unnamed_addr constant [36 x i8] c"n_OnPause_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.172_name = private unnamed_addr constant [49 x i8] c"n_OnTrimMemory_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.173_name = private unnamed_addr constant [38 x i8] c"n_OnDestroy_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.174_name = private unnamed_addr constant [76 x i8] c"n_OnKeyDown_ILandroid_view_KeyEvent__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr)\00", align 1
@.MarshalMethodName.175_name = private unnamed_addr constant [74 x i8] c"n_OnKeyUp_ILandroid_view_KeyEvent__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr)\00", align 1
@.MarshalMethodName.176_name = private unnamed_addr constant [81 x i8] c"n_OnKeyLongPress_ILandroid_view_KeyEvent__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr)\00", align 1
@.MarshalMethodName.177_name = private unnamed_addr constant [109 x i8] c"n_OnSurfaceTextureAvailable_Landroid_graphics_SurfaceTexture_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.178_name = private unnamed_addr constant [95 x i8] c"n_OnSurfaceTextureDestroyed_Landroid_graphics_SurfaceTexture__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.179_name = private unnamed_addr constant [111 x i8] c"n_OnSurfaceTextureSizeChanged_Landroid_graphics_SurfaceTexture_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.180_name = private unnamed_addr constant [93 x i8] c"n_OnSurfaceTextureUpdated_Landroid_graphics_SurfaceTexture__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.181_name = private unnamed_addr constant [78 x i8] c"n_OnCancel_Landroid_content_DialogInterface__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.182_name = private unnamed_addr constant [79 x i8] c"n_OnDismiss_Landroid_content_DialogInterface__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.183_name = private unnamed_addr constant [37 x i8] c"n_GetCount_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.184_name = private unnamed_addr constant [44 x i8] c"n_GetItem_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.185_name = private unnamed_addr constant [46 x i8] c"n_GetItemId_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.186_name = private unnamed_addr constant [101 x i8] c"n_GetView_ILandroid_view_View_Landroid_view_ViewGroup__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.187_name = private unnamed_addr constant [53 x i8] c"n_OnMeasure_II_mm_wrapper(IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.188_name = private unnamed_addr constant [73 x i8] c"n_OnLayout_ZIIII_mm_wrapper(IntPtr,IntPtr,SByte,Int32,Int32,Int32,Int32)\00", align 1
@.MarshalMethodName.189_name = private unnamed_addr constant [69 x i8] c"n_OnAvailable_Landroid_net_Network__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.190_name = private unnamed_addr constant [64 x i8] c"n_OnLost_Landroid_net_Network__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.191_name = private unnamed_addr constant [57 x i8] c"n_Activate_mm(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.192_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: "no-trapping-math"="true" noreturn nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { memory(write, argmem: none, inaccessiblemem: none) "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" nofree norecurse nosync nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { "no-trapping-math"="true" noreturn nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" uwtable }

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
