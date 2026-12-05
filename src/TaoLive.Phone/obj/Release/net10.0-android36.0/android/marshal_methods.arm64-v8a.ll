; ModuleID = 'marshal_methods.arm64-v8a.ll'
source_filename = "marshal_methods.arm64-v8a.ll"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128"
target triple = "aarch64-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [105 x ptr] zeroinitializer, align 8

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [315 x i64] [
	i64 u0x02abedc11addc1ed, ; 0: lib_Mono.Android.Runtime.dll.so => 103
	i64 u0x02f55bf70672f5c8, ; 1: lib_System.IO.FileSystem.DriveInfo.dll.so => 49
	i64 u0x0363ac97a4cb84e6, ; 2: SQLitePCLRaw.provider.e_sqlite3.dll => 7
	i64 u0x04dc2ad6e3212592, ; 3: lib_TaoAura.Video.dll.so => 17
	i64 u0x0517ef04e06e9f76, ; 4: System.Net.Primitives => 60
	i64 u0x057bf9fa9fb09f7c, ; 5: Microsoft.Data.Sqlite.dll => 1
	i64 u0x0581db89237110e9, ; 6: lib_System.Collections.dll.so => 33
	i64 u0x05ef98b6a1db882c, ; 7: lib_Microsoft.Data.Sqlite.dll.so => 1
	i64 u0x06388ffe9f6c161a, ; 8: System.Xml.Linq.dll => 96
	i64 u0x07dcdc7460a0c5e4, ; 9: System.Collections.NonGeneric => 31
	i64 u0x08a7c865576bbde7, ; 10: System.Reflection.Primitives => 76
	i64 u0x092266563089ae3e, ; 11: lib_System.Collections.NonGeneric.dll.so => 31
	i64 u0x09d144a7e214d457, ; 12: System.Security.Cryptography => 86
	i64 u0x09e2b9f743db21a8, ; 13: lib_System.Reflection.Metadata.dll.so => 75
	i64 u0x0abb3e2b271edc45, ; 14: System.Threading.Channels.dll => 92
	i64 u0x0c59ad9fbbd43abe, ; 15: Mono.Android => 104
	i64 u0x0c9c1f839d5d028c, ; 16: lib_TaoLive.Data.dll.so => 20
	i64 u0x0e14e73a54dda68e, ; 17: lib_System.Net.NameResolution.dll.so => 58
	i64 u0x0f5e7abaa7cf470a, ; 18: System.Net.HttpListener => 57
	i64 u0x10f6cfcbcf801616, ; 19: System.IO.Compression.Brotli => 47
	i64 u0x11a70d0e1009fb11, ; 20: System.Net.WebSockets.dll => 67
	i64 u0x123639456fb056da, ; 21: System.Reflection.Emit.Lightweight.dll => 74
	i64 u0x12ab5c6763abb78f, ; 22: Xamarin.AndroidX.Media3.ExoPlayer => 11
	i64 u0x13f1e5e209e91af4, ; 23: lib_Java.Interop.dll.so => 102
	i64 u0x143d8ea60a6a4011, ; 24: Microsoft.Extensions.DependencyInjection.Abstractions => 3
	i64 u0x1497051b917530bd, ; 25: lib_System.Net.WebSockets.dll.so => 67
	i64 u0x152a448bd1e745a7, ; 26: Microsoft.Win32.Primitives => 28
	i64 u0x15e300c2c1668655, ; 27: System.Resources.Writer.dll => 77
	i64 u0x16bf2a22df043a09, ; 28: System.IO.Pipes.dll => 52
	i64 u0x17125c9a85b4929f, ; 29: lib_netstandard.dll.so => 100
	i64 u0x178721bae79a52da, ; 30: Xamarin.AndroidX.Media3.Extractor => 12
	i64 u0x17f9358913beb16a, ; 31: System.Text.Encodings.Web => 89
	i64 u0x19a4c090f14ebb66, ; 32: System.Security.Claims => 85
	i64 u0x1a91866a319e9259, ; 33: lib_System.Collections.Concurrent.dll.so => 29
	i64 u0x1aac34d1917ba5d3, ; 34: lib_System.dll.so => 99
	i64 u0x1c753b5ff15bce1b, ; 35: Mono.Android.Runtime.dll => 103
	i64 u0x1ecef297d80cfa8d, ; 36: TaoLive.Contracts.dll => 19
	i64 u0x1f1ed22c1085f044, ; 37: lib_System.Diagnostics.FileVersionInfo.dll.so => 40
	i64 u0x209375905fcc1bad, ; 38: lib_System.IO.Compression.Brotli.dll.so => 47
	i64 u0x20c972047f4dc9ab, ; 39: lib_TaoLive.Playback.dll.so => 22
	i64 u0x20dcfa8ec26a651b, ; 40: TaoLive.Session => 25
	i64 u0x20fab3cf2dfbc8df, ; 41: lib_System.Diagnostics.Process.dll.so => 41
	i64 u0x2174319c0d835bc9, ; 42: System.Runtime => 84
	i64 u0x21cc7e445dcd5469, ; 43: System.Reflection.Emit.ILGeneration => 73
	i64 u0x21cfc3b16bdcd5fb, ; 44: lib_Xamarin.AndroidX.Media3.Extractor.dll.so => 12
	i64 u0x224538d85ed15a82, ; 45: System.IO.Pipes => 52
	i64 u0x237be844f1f812c7, ; 46: System.Threading.Thread.dll => 93
	i64 u0x2407aef2bbe8fadf, ; 47: System.Console => 37
	i64 u0x25a0a7eff76ea08e, ; 48: SQLitePCLRaw.batteries_v2.dll => 4
	i64 u0x25fc33c1868f4cf3, ; 49: TaoAi.Core.dll => 15
	i64 u0x2759af78ab94d39b, ; 50: System.Net.WebSockets => 67
	i64 u0x27b410442fad6cf1, ; 51: Java.Interop.dll => 102
	i64 u0x2801845a2c71fbfb, ; 52: System.Net.Primitives.dll => 60
	i64 u0x2986ac7534873411, ; 53: lib_TaoLive.Services.dll.so => 24
	i64 u0x29e06b513a1e737d, ; 54: TaoLive.Kernel.Android => 21
	i64 u0x2a3b095612184159, ; 55: lib_System.Net.NetworkInformation.dll.so => 59
	i64 u0x2a6507a5ffabdf28, ; 56: System.Diagnostics.TraceSource.dll => 42
	i64 u0x2af298f63581d886, ; 57: System.Text.RegularExpressions.dll => 91
	i64 u0x2afc1c4f898552ee, ; 58: lib_System.Formats.Asn1.dll.so => 46
	i64 u0x2b19a0bc2a65b7c1, ; 59: TaoAura.Video.dll => 17
	i64 u0x2cc9e1fed6257257, ; 60: lib_System.Reflection.Emit.Lightweight.dll.so => 74
	i64 u0x2cd723e9fe623c7c, ; 61: lib_System.Private.Xml.Linq.dll.so => 71
	i64 u0x2d169d318a968379, ; 62: System.Threading.dll => 95
	i64 u0x2db915caf23548d2, ; 63: System.Text.Json.dll => 90
	i64 u0x2eaf5248b185df90, ; 64: TaoLive.Players.dll => 23
	i64 u0x2f02f94df3200fe5, ; 65: System.Diagnostics.Process => 41
	i64 u0x2f2e98e1c89b1aff, ; 66: System.Xml.ReaderWriter => 97
	i64 u0x2f5911d9ba814e4e, ; 67: System.Diagnostics.Tracing => 43
	i64 u0x31195fef5d8fb552, ; 68: _Microsoft.Android.Resource.Designer.dll => 0
	i64 u0x3235427f8d12dae1, ; 69: lib_System.Drawing.Primitives.dll.so => 44
	i64 u0x32aa989ff07a84ff, ; 70: lib_System.Xml.ReaderWriter.dll.so => 97
	i64 u0x330c08774e89e47f, ; 71: TaoAi.Core => 15
	i64 u0x33829542f112d59b, ; 72: System.Collections.Immutable => 30
	i64 u0x341abc357fbb4ebf, ; 73: lib_System.Net.Sockets.dll.so => 64
	i64 u0x34d308d1da867a2a, ; 74: TaoLive.Playback.dll => 22
	i64 u0x355c649948d55d97, ; 75: lib_System.Runtime.Intrinsics.dll.so => 80
	i64 u0x36b2b50fdf589ae2, ; 76: System.Reflection.Emit.Lightweight => 74
	i64 u0x36b307c41e7fe7bc, ; 77: lib_TaoAi.Core.dll.so => 15
	i64 u0x36cada77dc79928b, ; 78: System.IO.MemoryMappedFiles => 50
	i64 u0x3720e9fa04234c1c, ; 79: lib_TaoLive.Session.dll.so => 25
	i64 u0x374ef46b06791af6, ; 80: System.Reflection.Primitives.dll => 76
	i64 u0x380134e03b1e160a, ; 81: System.Collections.Immutable.dll => 30
	i64 u0x38869c811d74050e, ; 82: System.Net.NameResolution.dll => 58
	i64 u0x3b7fd21010990ab8, ; 83: lib_Xamarin.AndroidX.Media3.ExoPlayer.dll.so => 11
	i64 u0x3b860f9932505633, ; 84: lib_System.Text.Encoding.Extensions.dll.so => 88
	i64 u0x3cb3e0581d37cbab, ; 85: Xamarin.AndroidX.Media3.Common => 8
	i64 u0x3d1c50cc001a991e, ; 86: Xamarin.Google.Guava.ListenableFuture.dll => 14
	i64 u0x3d2b1913edfc08d7, ; 87: lib_System.Threading.ThreadPool.dll.so => 94
	i64 u0x3d46f0b995082740, ; 88: System.Xml.Linq => 96
	i64 u0x3da7781d6333a8fe, ; 89: SQLitePCLRaw.batteries_v2 => 4
	i64 u0x3f1edf1f1774c1f7, ; 90: Xamarin.AndroidX.Media3.ExoPlayer.dll => 11
	i64 u0x414529b8f17e5abe, ; 91: Xamarin.AndroidX.Media3.Decoder.dll => 10
	i64 u0x43375950ec7c1b6a, ; 92: netstandard.dll => 100
	i64 u0x434c4e1d9284cdae, ; 93: Mono.Android.dll => 104
	i64 u0x45c40276a42e283e, ; 94: System.Diagnostics.TraceSource => 42
	i64 u0x47358bd471172e1d, ; 95: lib_System.Xml.Linq.dll.so => 96
	i64 u0x480c0a47dd42dd81, ; 96: lib_System.IO.MemoryMappedFiles.dll.so => 50
	i64 u0x49e952f19a4e2022, ; 97: System.ObjectModel => 69
	i64 u0x4b7b6532ded934b7, ; 98: System.Text.Json => 90
	i64 u0x4cf6f67dc77aacd2, ; 99: System.Net.NetworkInformation.dll => 59
	i64 u0x4d479f968a05e504, ; 100: System.Linq.Expressions.dll => 53
	i64 u0x4d55a010ffc4faff, ; 101: System.Private.Xml => 72
	i64 u0x4d95fccc1f67c7ca, ; 102: System.Runtime.Loader.dll => 81
	i64 u0x4e242846f88f02ba, ; 103: TaoLive.App.dll => 18
	i64 u0x4e32f00cb0937401, ; 104: Mono.Android.Runtime => 103
	i64 u0x4ebd0c4b82c5eefc, ; 105: lib_System.Threading.Channels.dll.so => 92
	i64 u0x4fd5f3ee53d0a4f0, ; 106: SQLitePCLRaw.lib.e_sqlite3.android => 6
	i64 u0x516324a5050a7e3c, ; 107: System.Net.WebProxy => 66
	i64 u0x51bb8a2afe774e32, ; 108: System.Drawing => 45
	i64 u0x526ce79eb8e90527, ; 109: lib_System.Net.Primitives.dll.so => 60
	i64 u0x52829f00b4467c38, ; 110: lib_System.Data.Common.dll.so => 38
	i64 u0x53a96d5c86c9e194, ; 111: System.Net.NetworkInformation => 59
	i64 u0x53be1038a61e8d44, ; 112: System.Runtime.InteropServices.RuntimeInformation.dll => 78
	i64 u0x5435e6f049e9bc37, ; 113: System.Security.Claims.dll => 85
	i64 u0x54795225dd1587af, ; 114: lib_System.Runtime.dll.so => 84
	i64 u0x549189f64ed96153, ; 115: Xamarin.AndroidX.Media3.Decoder => 10
	i64 u0x5588627c9a108ec9, ; 116: System.Collections.Specialized => 32
	i64 u0x571c5cfbec5ae8e2, ; 117: System.Private.Uri => 70
	i64 u0x578cd35c91d7b347, ; 118: lib_SQLitePCLRaw.core.dll.so => 5
	i64 u0x579a06fed6eec900, ; 119: System.Private.CoreLib.dll => 101
	i64 u0x57c542c14049b66d, ; 120: System.Diagnostics.DiagnosticSource => 39
	i64 u0x58688d9af496b168, ; 121: Microsoft.Extensions.DependencyInjection.dll => 2
	i64 u0x5a8f6699f4a1caa9, ; 122: lib_System.Threading.dll.so => 95
	i64 u0x5ae9cd33b15841bf, ; 123: System.ComponentModel => 36
	i64 u0x5aeb8cd498d4823e, ; 124: lib_Xamarin.Google.Guava.dll.so => 13
	i64 u0x5c53c29f5073b0c9, ; 125: System.Diagnostics.FileVersionInfo => 40
	i64 u0x5d0a4a29b02d9d3c, ; 126: System.Net.WebHeaderCollection.dll => 65
	i64 u0x5db0cbbd1028510e, ; 127: lib_System.Runtime.InteropServices.dll.so => 79
	i64 u0x5e467bc8f09ad026, ; 128: System.Collections.Specialized.dll => 32
	i64 u0x5ea92fdb19ec8c4c, ; 129: System.Text.Encodings.Web.dll => 89
	i64 u0x5eb8046dd40e9ac3, ; 130: System.ComponentModel.Primitives => 34
	i64 u0x5eee1376d94c7f5e, ; 131: System.Net.HttpListener.dll => 57
	i64 u0x5f36ccf5c6a57e24, ; 132: System.Xml.ReaderWriter.dll => 97
	i64 u0x5f4294b9b63cb842, ; 133: System.Data.Common => 38
	i64 u0x5f7399e166075632, ; 134: lib_SQLitePCLRaw.lib.e_sqlite3.android.dll.so => 6
	i64 u0x609f4b7b63d802d4, ; 135: lib_Microsoft.Extensions.DependencyInjection.dll.so => 2
	i64 u0x60f62d786afcf130, ; 136: System.Memory => 55
	i64 u0x61d88f399afb2f45, ; 137: lib_System.Runtime.Loader.dll.so => 81
	i64 u0x622eef6f9e59068d, ; 138: System.Private.CoreLib => 101
	i64 u0x62f1b5e15e9c4a5b, ; 139: lib_TaoLive.Kernel.Android.dll.so => 21
	i64 u0x63982c87366f9be8, ; 140: Xamarin.Google.Guava => 13
	i64 u0x63f1f6883c1e23c2, ; 141: lib_System.Collections.Immutable.dll.so => 30
	i64 u0x65ece51227bfa724, ; 142: lib_System.Runtime.Numerics.dll.so => 82
	i64 u0x6692e924eade1b29, ; 143: lib_System.Console.dll.so => 37
	i64 u0x674303f65d8fad6f, ; 144: lib_System.Net.Quic.dll.so => 61
	i64 u0x67f0ac6419fdbe3d, ; 145: lib_TaoLive.Contracts.dll.so => 19
	i64 u0x6872ec7a2e36b1ac, ; 146: System.Drawing.Primitives.dll => 44
	i64 u0x68fbbbe2eb455198, ; 147: System.Formats.Asn1 => 46
	i64 u0x699dffb2427a2d71, ; 148: SQLitePCLRaw.lib.e_sqlite3.android.dll => 6
	i64 u0x6a4d7577b2317255, ; 149: System.Runtime.InteropServices.dll => 79
	i64 u0x6d7eeca99577fc8b, ; 150: lib_System.Net.WebProxy.dll.so => 66
	i64 u0x6d8515b19946b6a2, ; 151: System.Net.WebProxy.dll => 66
	i64 u0x6fd3409e882fa0d0, ; 152: lib_TaoLive.Phone.dll.so => 27
	i64 u0x71ad672adbe48f35, ; 153: System.ComponentModel.Primitives.dll => 34
	i64 u0x73e4ce94e2eb6ffc, ; 154: lib_System.Memory.dll.so => 55
	i64 u0x748690d8fe6172f0, ; 155: Xamarin.AndroidX.Media3.Extractor.dll => 12
	i64 u0x76831244462fd558, ; 156: lib_TaoLive.Shim.dll.so => 26
	i64 u0x76ca07b878f44da0, ; 157: System.Runtime.Numerics.dll => 82
	i64 u0x79c01e1d7113d760, ; 158: lib_Xamarin.AndroidX.Media3.Decoder.dll.so => 10
	i64 u0x7b150145c0a9058c, ; 159: Microsoft.Data.Sqlite => 1
	i64 u0x7bef86a4335c4870, ; 160: System.ComponentModel.TypeConverter => 35
	i64 u0x7d8ee2bdc8e3aad1, ; 161: System.Numerics.Vectors => 68
	i64 u0x7dfc3d6d9d8d7b70, ; 162: System.Collections => 33
	i64 u0x7e2e564fa2f76c65, ; 163: lib_System.Diagnostics.Tracing.dll.so => 43
	i64 u0x7e302e110e1e1346, ; 164: lib_System.Security.Claims.dll.so => 85
	i64 u0x7e946809d6008ef2, ; 165: lib_System.ObjectModel.dll.so => 69
	i64 u0x7ecc13347c8fd849, ; 166: lib_System.ComponentModel.dll.so => 36
	i64 u0x8076a9a44a2ca331, ; 167: System.Net.Quic => 61
	i64 u0x80da183a87731838, ; 168: System.Reflection.Metadata => 75
	i64 u0x80fa55b6d1b0be99, ; 169: SQLitePCLRaw.provider.e_sqlite3 => 7
	i64 u0x812c069d5cdecc17, ; 170: System.dll => 99
	i64 u0x82df8f5532a10c59, ; 171: lib_System.Drawing.dll.so => 45
	i64 u0x84ae73148a4557d2, ; 172: lib_System.IO.Pipes.dll.so => 52
	i64 u0x87c69b87d9283884, ; 173: lib_System.Threading.Thread.dll.so => 93
	i64 u0x87f6569b25707834, ; 174: System.IO.Compression.Brotli.dll => 47
	i64 u0x8930322c7bd8f768, ; 175: netstandard => 100
	i64 u0x897a606c9e39c75f, ; 176: lib_System.ComponentModel.Primitives.dll.so => 34
	i64 u0x89911a22005b92b7, ; 177: System.IO.FileSystem.DriveInfo.dll => 49
	i64 u0x89c5188089ec2cd5, ; 178: lib_System.Runtime.InteropServices.RuntimeInformation.dll.so => 78
	i64 u0x8a39f7289921b6e8, ; 179: lib_Xamarin.AndroidX.Media3.DataSource.dll.so => 9
	i64 u0x8b4ff5d0fdd5faa1, ; 180: lib_System.Diagnostics.DiagnosticSource.dll.so => 39
	i64 u0x8b541d476eb3774c, ; 181: System.Security.Principal.Windows => 87
	i64 u0x8b8d01333a96d0b5, ; 182: System.Diagnostics.Process.dll => 41
	i64 u0x8cdfdb4ce85fb925, ; 183: lib_System.Security.Principal.Windows.dll.so => 87
	i64 u0x8d539e5d5f2b3a2b, ; 184: TaoLive.Players => 23
	i64 u0x8d7b8ab4b3310ead, ; 185: System.Threading => 95
	i64 u0x8da188285aadfe8e, ; 186: System.Collections.Concurrent => 29
	i64 u0x8ef9414937d93a0a, ; 187: SQLitePCLRaw.core.dll => 5
	i64 u0x8fd27d934d7b3a55, ; 188: SQLitePCLRaw.core => 5
	i64 u0x90263f8448b8f572, ; 189: lib_System.Diagnostics.TraceSource.dll.so => 42
	i64 u0x903101b46fb73a04, ; 190: _Microsoft.Android.Resource.Designer => 0
	i64 u0x90393bd4865292f3, ; 191: lib_System.IO.Compression.dll.so => 48
	i64 u0x9157bd523cd7ed36, ; 192: lib_System.Text.Json.dll.so => 90
	i64 u0x91a74f07b30d37e2, ; 193: System.Linq.dll => 54
	i64 u0x92054e486c0c7ea7, ; 194: System.IO.FileSystem.DriveInfo => 49
	i64 u0x944077d8ca3c6580, ; 195: System.IO.Compression.dll => 48
	i64 u0x97b8c771ea3e4220, ; 196: System.ComponentModel.dll => 36
	i64 u0x97b970e9fcbc533a, ; 197: Xamarin.AndroidX.Media3.Common.dll => 8
	i64 u0x97e144c9d3c6976e, ; 198: System.Collections.Concurrent.dll => 29
	i64 u0x991d510397f92d9d, ; 199: System.Linq.Expressions => 53
	i64 u0xa0d8259f4cc284ec, ; 200: lib_System.Security.Cryptography.dll.so => 86
	i64 u0xa0ff9b3e34d92f11, ; 201: lib_System.Resources.Writer.dll.so => 77
	i64 u0xa2572680829d2c7c, ; 202: System.IO.Pipelines.dll => 51
	i64 u0xa4edc8f2ceae241a, ; 203: System.Data.Common.dll => 38
	i64 u0xa5494f40f128ce6a, ; 204: System.Runtime.Serialization.Formatters.dll => 83
	i64 u0xa56cb182b0c63eb7, ; 205: TaoLive.Phone.dll => 27
	i64 u0xa5e599d1e0524750, ; 206: System.Numerics.Vectors.dll => 68
	i64 u0xa5f1ba49b85dd355, ; 207: System.Security.Cryptography.dll => 86
	i64 u0xa763fbb98df8d9fb, ; 208: lib_Microsoft.Win32.Primitives.dll.so => 28
	i64 u0xaa443ac34067eeef, ; 209: System.Private.Xml.dll => 72
	i64 u0xaa52de307ef5d1dd, ; 210: System.Net.Http => 56
	i64 u0xaaaf86367285a918, ; 211: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 3
	i64 u0xab9c1b2687d86b0b, ; 212: lib_System.Linq.Expressions.dll.so => 53
	i64 u0xac2af3fa195a15ce, ; 213: System.Runtime.Numerics => 82
	i64 u0xac79c7e46047ad98, ; 214: System.Security.Principal.Windows.dll => 87
	i64 u0xac98d31068e24591, ; 215: System.Xml.XDocument => 98
	i64 u0xacb4bcd23e587b2f, ; 216: TaoAi.dll => 16
	i64 u0xacf42eea7ef9cd12, ; 217: System.Threading.Channels => 92
	i64 u0xadc90ab061a9e6e4, ; 218: System.ComponentModel.TypeConverter.dll => 35
	i64 u0xadf511667bef3595, ; 219: System.Net.Security => 63
	i64 u0xae282bcd03739de7, ; 220: Java.Interop => 102
	i64 u0xae53579c90db1107, ; 221: System.ObjectModel.dll => 69
	i64 u0xb0bb43dc52ea59f9, ; 222: System.Diagnostics.Tracing.dll => 43
	i64 u0xb220631954820169, ; 223: System.Text.RegularExpressions => 91
	i64 u0xb4bd7015ecee9d86, ; 224: System.IO.Pipelines => 51
	i64 u0xb4ff710863453fda, ; 225: System.Diagnostics.FileVersionInfo.dll => 40
	i64 u0xb5ea31d5244c6626, ; 226: System.Threading.ThreadPool.dll => 94
	i64 u0xb7212c4683a94afe, ; 227: System.Drawing.Primitives => 44
	i64 u0xb81a2c6e0aee50fe, ; 228: lib_System.Private.CoreLib.dll.so => 101
	i64 u0xba4670aa94a2b3c6, ; 229: lib_System.Xml.XDocument.dll.so => 98
	i64 u0xba48785529705af9, ; 230: System.Collections.dll => 33
	i64 u0xbb65706fde942ce3, ; 231: System.Net.Sockets => 64
	i64 u0xbbd180354b67271a, ; 232: System.Runtime.Serialization.Formatters => 83
	i64 u0xbc22a245dab70cb4, ; 233: lib_SQLitePCLRaw.provider.e_sqlite3.dll.so => 7
	i64 u0xbd0e2c0d55246576, ; 234: System.Net.Http.dll => 56
	i64 u0xbd3fbd85b9e1cb29, ; 235: lib_System.Net.HttpListener.dll.so => 57
	i64 u0xbd877b14d0b56392, ; 236: System.Runtime.Intrinsics.dll => 80
	i64 u0xc0d928351ab5ca77, ; 237: System.Console.dll => 37
	i64 u0xc0f5a221a9383aea, ; 238: System.Runtime.Intrinsics => 80
	i64 u0xc111030af54d7191, ; 239: System.Resources.Writer => 77
	i64 u0xc12b8b3afa48329c, ; 240: lib_System.Linq.dll.so => 54
	i64 u0xc15d39a6bd09afeb, ; 241: lib_TaoLive.Players.dll.so => 23
	i64 u0xc50fded0ded1418c, ; 242: lib_System.ComponentModel.TypeConverter.dll.so => 35
	i64 u0xc519125d6bc8fb11, ; 243: lib_System.Net.Requests.dll.so => 62
	i64 u0xc5325b2fcb37446f, ; 244: lib_System.Private.Xml.dll.so => 72
	i64 u0xc5a0f4b95a699af7, ; 245: lib_System.Private.Uri.dll.so => 70
	i64 u0xc73b58d596292257, ; 246: Xamarin.AndroidX.Media3.DataSource.dll => 9
	i64 u0xc7c01e7d7c93a110, ; 247: System.Text.Encoding.Extensions.dll => 88
	i64 u0xc858a28d9ee5a6c5, ; 248: lib_System.Collections.Specialized.dll.so => 32
	i64 u0xcbd4fdd9cef4a294, ; 249: lib__Microsoft.Android.Resource.Designer.dll.so => 0
	i64 u0xcc2876b32ef2794c, ; 250: lib_System.Text.RegularExpressions.dll.so => 91
	i64 u0xcd10a42808629144, ; 251: System.Net.Requests => 62
	i64 u0xcdf079c8285750b8, ; 252: TaoLive.Session.dll => 25
	i64 u0xcf23d8093f3ceadf, ; 253: System.Diagnostics.DiagnosticSource.dll => 39
	i64 u0xcf385a43e3bc1f6f, ; 254: TaoLive.Contracts => 19
	i64 u0xcf8fc898f98b0d34, ; 255: System.Private.Xml.Linq => 71
	i64 u0xd04b5f59ed596e31, ; 256: System.Reflection.Metadata.dll => 75
	i64 u0xd1159086b60a99c9, ; 257: TaoLive.Services.dll => 24
	i64 u0xd198e7ce1b6a8344, ; 258: System.Net.Quic.dll => 61
	i64 u0xd3144156a3727ebe, ; 259: Xamarin.Google.Guava.ListenableFuture => 14
	i64 u0xd333d0af9e423810, ; 260: System.Runtime.InteropServices => 79
	i64 u0xd3651b6fc3125825, ; 261: System.Private.Uri.dll => 70
	i64 u0xd4645626dffec99d, ; 262: lib_Microsoft.Extensions.DependencyInjection.Abstractions.dll.so => 3
	i64 u0xd4cdb56de51c6487, ; 263: TaoLive.Shim.dll => 26
	i64 u0xd4f13b214c326acd, ; 264: TaoLive.Data.dll => 20
	i64 u0xd50de8559a1a56e8, ; 265: TaoLive.App => 18
	i64 u0xda1dfa4c534a9251, ; 266: Microsoft.Extensions.DependencyInjection => 2
	i64 u0xdad05a11827959a3, ; 267: System.Collections.NonGeneric.dll => 31
	i64 u0xdb58816721c02a59, ; 268: lib_System.Reflection.Emit.ILGeneration.dll.so => 73
	i64 u0xdbf9607a441b4505, ; 269: System.Linq => 54
	i64 u0xdd2b722d78ef5f43, ; 270: System.Runtime.dll => 84
	i64 u0xdd67031857c72f96, ; 271: lib_System.Text.Encodings.Web.dll.so => 89
	i64 u0xde110ae80fa7c2e2, ; 272: System.Xml.XDocument.dll => 98
	i64 u0xe192a588d4410686, ; 273: lib_System.IO.Pipelines.dll.so => 51
	i64 u0xe1a08bd3fa539e0d, ; 274: System.Runtime.Loader => 81
	i64 u0xe1b52f9f816c70ef, ; 275: System.Private.Xml.Linq.dll => 71
	i64 u0xe1ecfdb7fff86067, ; 276: System.Net.Security.dll => 63
	i64 u0xe2420585aeceb728, ; 277: System.Net.Requests.dll => 62
	i64 u0xe2e426c7714fa0bc, ; 278: Microsoft.Win32.Primitives.dll => 28
	i64 u0xe36d43e95bf94d7b, ; 279: lib_TaoAi.dll.so => 16
	i64 u0xe4832d1552dbd350, ; 280: TaoAi => 16
	i64 u0xe5434e8a119ceb69, ; 281: lib_Mono.Android.dll.so => 104
	i64 u0xe63b8f15a0000b67, ; 282: lib_Xamarin.AndroidX.Media3.Common.dll.so => 8
	i64 u0xe6647bba89b2416f, ; 283: TaoLive.Phone => 27
	i64 u0xe89a2a9ef110899b, ; 284: System.Drawing.dll => 45
	i64 u0xe8efe6c2171f7cd2, ; 285: Xamarin.Google.Guava.dll => 13
	i64 u0xeb8e20be10c535d9, ; 286: lib_TaoLive.App.dll.so => 18
	i64 u0xedc4817167106c23, ; 287: System.Net.Sockets.dll => 64
	i64 u0xedc632067fb20ff3, ; 288: System.Memory.dll => 55
	i64 u0xee81f5b3f1c4f83b, ; 289: System.Threading.ThreadPool => 94
	i64 u0xef602c523fe2e87a, ; 290: lib_Xamarin.Google.Guava.ListenableFuture.dll.so => 14
	i64 u0xefc00d2cb52757a7, ; 291: TaoLive.Data => 20
	i64 u0xf031832907e30d74, ; 292: TaoLive.Kernel.Android.dll => 21
	i64 u0xf090b9c1be201ff4, ; 293: TaoLive.Playback => 22
	i64 u0xf09e47b6ae914f6e, ; 294: System.Net.NameResolution => 58
	i64 u0xf0de2537ee19c6ca, ; 295: lib_System.Net.WebHeaderCollection.dll.so => 65
	i64 u0xf1c4b4005493d871, ; 296: System.Formats.Asn1.dll => 46
	i64 u0xf2a4c5bbf25665d6, ; 297: TaoAura.Video => 17
	i64 u0xf3ddfe05336abf29, ; 298: System => 99
	i64 u0xf408654b2a135055, ; 299: System.Reflection.Emit.ILGeneration.dll => 73
	i64 u0xf4c1dd70a5496a17, ; 300: System.IO.Compression => 48
	i64 u0xf5fc7602fe27b333, ; 301: System.Net.WebHeaderCollection => 65
	i64 u0xf7e2cac4c45067b3, ; 302: lib_System.Numerics.Vectors.dll.so => 68
	i64 u0xf8b77539b362d3ba, ; 303: lib_System.Reflection.Primitives.dll.so => 76
	i64 u0xfa315943c3f5bdbf, ; 304: TaoLive.Shim => 26
	i64 u0xfa3f278f288b0e84, ; 305: lib_System.Net.Security.dll.so => 63
	i64 u0xfa645d91e9fc4cba, ; 306: System.Threading.Thread => 93
	i64 u0xface39e57f486e34, ; 307: TaoLive.Services => 24
	i64 u0xfb022853d73b7fa5, ; 308: lib_SQLitePCLRaw.batteries_v2.dll.so => 4
	i64 u0xfbf0a31c9fc34bc4, ; 309: lib_System.Net.Http.dll.so => 56
	i64 u0xfc6b7527cc280b3f, ; 310: lib_System.Runtime.Serialization.Formatters.dll.so => 83
	i64 u0xfcd302092ada6328, ; 311: System.IO.MemoryMappedFiles.dll => 50
	i64 u0xfd49b3c1a76e2748, ; 312: System.Runtime.InteropServices.RuntimeInformation => 78
	i64 u0xfd536c702f64dc47, ; 313: System.Text.Encoding.Extensions => 88
	i64 u0xfebc27a2c2be4585 ; 314: Xamarin.AndroidX.Media3.DataSource => 9
], align 8

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [315 x i32] [
	i32 103, i32 49, i32 7, i32 17, i32 60, i32 1, i32 33, i32 1,
	i32 96, i32 31, i32 76, i32 31, i32 86, i32 75, i32 92, i32 104,
	i32 20, i32 58, i32 57, i32 47, i32 67, i32 74, i32 11, i32 102,
	i32 3, i32 67, i32 28, i32 77, i32 52, i32 100, i32 12, i32 89,
	i32 85, i32 29, i32 99, i32 103, i32 19, i32 40, i32 47, i32 22,
	i32 25, i32 41, i32 84, i32 73, i32 12, i32 52, i32 93, i32 37,
	i32 4, i32 15, i32 67, i32 102, i32 60, i32 24, i32 21, i32 59,
	i32 42, i32 91, i32 46, i32 17, i32 74, i32 71, i32 95, i32 90,
	i32 23, i32 41, i32 97, i32 43, i32 0, i32 44, i32 97, i32 15,
	i32 30, i32 64, i32 22, i32 80, i32 74, i32 15, i32 50, i32 25,
	i32 76, i32 30, i32 58, i32 11, i32 88, i32 8, i32 14, i32 94,
	i32 96, i32 4, i32 11, i32 10, i32 100, i32 104, i32 42, i32 96,
	i32 50, i32 69, i32 90, i32 59, i32 53, i32 72, i32 81, i32 18,
	i32 103, i32 92, i32 6, i32 66, i32 45, i32 60, i32 38, i32 59,
	i32 78, i32 85, i32 84, i32 10, i32 32, i32 70, i32 5, i32 101,
	i32 39, i32 2, i32 95, i32 36, i32 13, i32 40, i32 65, i32 79,
	i32 32, i32 89, i32 34, i32 57, i32 97, i32 38, i32 6, i32 2,
	i32 55, i32 81, i32 101, i32 21, i32 13, i32 30, i32 82, i32 37,
	i32 61, i32 19, i32 44, i32 46, i32 6, i32 79, i32 66, i32 66,
	i32 27, i32 34, i32 55, i32 12, i32 26, i32 82, i32 10, i32 1,
	i32 35, i32 68, i32 33, i32 43, i32 85, i32 69, i32 36, i32 61,
	i32 75, i32 7, i32 99, i32 45, i32 52, i32 93, i32 47, i32 100,
	i32 34, i32 49, i32 78, i32 9, i32 39, i32 87, i32 41, i32 87,
	i32 23, i32 95, i32 29, i32 5, i32 5, i32 42, i32 0, i32 48,
	i32 90, i32 54, i32 49, i32 48, i32 36, i32 8, i32 29, i32 53,
	i32 86, i32 77, i32 51, i32 38, i32 83, i32 27, i32 68, i32 86,
	i32 28, i32 72, i32 56, i32 3, i32 53, i32 82, i32 87, i32 98,
	i32 16, i32 92, i32 35, i32 63, i32 102, i32 69, i32 43, i32 91,
	i32 51, i32 40, i32 94, i32 44, i32 101, i32 98, i32 33, i32 64,
	i32 83, i32 7, i32 56, i32 57, i32 80, i32 37, i32 80, i32 77,
	i32 54, i32 23, i32 35, i32 62, i32 72, i32 70, i32 9, i32 88,
	i32 32, i32 0, i32 91, i32 62, i32 25, i32 39, i32 19, i32 71,
	i32 75, i32 24, i32 61, i32 14, i32 79, i32 70, i32 3, i32 26,
	i32 20, i32 18, i32 2, i32 31, i32 73, i32 54, i32 84, i32 89,
	i32 98, i32 51, i32 81, i32 71, i32 63, i32 62, i32 28, i32 16,
	i32 16, i32 104, i32 8, i32 27, i32 45, i32 13, i32 18, i32 64,
	i32 55, i32 94, i32 14, i32 20, i32 21, i32 22, i32 58, i32 65,
	i32 46, i32 17, i32 99, i32 73, i32 48, i32 65, i32 68, i32 76,
	i32 26, i32 63, i32 93, i32 24, i32 4, i32 56, i32 83, i32 50,
	i32 78, i32 88, i32 9
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 45, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [45 x %struct.MarshalMethodsManagedClass] [
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000bf, ; class name: Javax.Net.Ssl.IX509TrustManagerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 0
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000b9, ; class name: Javax.Net.Ssl.ISSLSessionInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 1
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000b5, ; class name: Javax.Net.Ssl.IHostnameVerifierInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 2
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000d8, ; class name: Android.Widget.AdapterView/IOnItemClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 3
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000dc, ; class name: Android.Widget.AdapterView/IOnItemLongClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 4
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000116, ; class name: Android.Text.ITextWatcherInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 5
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200017d, ; class name: Android.Views.View/IOnClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 6
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000180, ; class name: Android.Views.View/IOnFocusChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 7
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000184, ; class name: Android.Views.View/IOnLayoutChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 8
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000188, ; class name: Android.Views.View/IOnLongClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 9
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000187, ; class name: Android.Views.View/IOnLongClickListener, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 10
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200018d, ; class name: Android.Views.View/IOnTouchListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 11
	%struct.MarshalMethodsManagedClass {
		i32 u0x020002f4, ; class name: Java.IO.InputStream, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 12
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000343, ; class name: Java.Lang.Object, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 13
	%struct.MarshalMethodsManagedClass {
		i32 u0x020002fa, ; class name: Java.IO.OutputStream, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 14
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200035c, ; class name: Java.Lang.IRunnableInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 15
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000023, ; class name: AndroidX.Media3.DataSource.ITransferListenerInvoker, Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
		ptr null; MonoClass* klass
	}, ; 16
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000143, ; class name: AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
		ptr null; MonoClass* klass
	}, ; 17
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000142, ; class name: AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
		ptr null; MonoClass* klass
	}, ; 18
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200008a, ; class name: AndroidX.Media3.Common.Audio.BaseAudioProcessor, Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
		ptr null; MonoClass* klass
	}, ; 19
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200026e, ; class name: Android.Graphics.SurfaceTexture/IOnFrameAvailableListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 20
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200007b, ; class name: AndroidX.Media3.ExoPlayer.DefaultRenderersFactory, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
		ptr null; MonoClass* klass
	}, ; 21
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200004b, ; class name: AndroidX.Media3.Common.IPlayerListener, Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
		ptr null; MonoClass* klass
	}, ; 22
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000e5, ; class name: AndroidX.Media3.ExoPlayer.Video.IVideoFrameMetadataListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
		ptr null; MonoClass* klass
	}, ; 23
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000e1, ; class name: AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
		ptr null; MonoClass* klass
	}, ; 24
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000160, ; class name: Android.Media.MediaPlayer/IOnPreparedListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 25
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200015e, ; class name: Android.Media.MediaPlayer/IOnInfoListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 26
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200015c, ; class name: Android.Media.MediaPlayer/IOnErrorListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 27
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000158, ; class name: Android.Media.MediaPlayer/IOnBufferingUpdateListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 28
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200015a, ; class name: Android.Media.MediaPlayer/IOnCompletionListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 29
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000282, ; class name: Android.Content.BroadcastReceiver, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 30
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200024a, ; class name: Android.Net.ConnectivityManager/NetworkCallback, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 31
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200034c, ; class name: Java.Lang.Thread/IUncaughtExceptionHandlerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 32
	%struct.MarshalMethodsManagedClass {
		i32 u0x020002b9, ; class name: Android.App.Service, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 33
	%struct.MarshalMethodsManagedClass {
		i32 u0x020002a8, ; class name: Android.App.Activity, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 34
	%struct.MarshalMethodsManagedClass {
		i32 u0x020001f0, ; class name: Android.Views.TextureView/ISurfaceTextureListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 35
	%struct.MarshalMethodsManagedClass {
		i32 u0x020001b3, ; class name: Android.Views.GestureDetector/SimpleOnGestureListener, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 36
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200017b, ; class name: Android.Views.View/IOnAttachStateChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 37
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000126, ; class name: Android.Text.Style.ClickableSpan, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 38
	%struct.MarshalMethodsManagedClass {
		i32 u0x020000e7, ; class name: Android.Widget.BaseAdapter, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 39
	%struct.MarshalMethodsManagedClass {
		i32 u0x0200019f, ; class name: Android.Views.ViewTreeObserver/IOnGlobalLayoutListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 40
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000271, ; class name: Android.Graphics.Drawables.Drawable, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 41
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000178, ; class name: Android.Views.View, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 42
	%struct.MarshalMethodsManagedClass {
		i32 u0x020001f1, ; class name: Android.Views.ViewGroup, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	}, ; 43
	%struct.MarshalMethodsManagedClass {
		i32 u0x02000379, ; class name: Java.Interop.TypeManager/JavaTypeManager, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
		ptr null; MonoClass* klass
	} ; 44
], align 8

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [45 x ptr] [
	ptr @.mm.0, ; 0 ('Javax.Net.Ssl.IX509TrustManagerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.1, ; 1 ('Javax.Net.Ssl.ISSLSessionInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.2, ; 2 ('Javax.Net.Ssl.IHostnameVerifierInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.3, ; 3 ('Android.Widget.AdapterView/IOnItemClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.4, ; 4 ('Android.Widget.AdapterView/IOnItemLongClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.5, ; 5 ('Android.Text.ITextWatcherInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.6, ; 6 ('Android.Views.View/IOnClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.7, ; 7 ('Android.Views.View/IOnFocusChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.8, ; 8 ('Android.Views.View/IOnLayoutChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.9, ; 9 ('Android.Views.View/IOnLongClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.10, ; 10 ('Android.Views.View/IOnLongClickListener, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.11, ; 11 ('Android.Views.View/IOnTouchListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.12, ; 12 ('Java.IO.InputStream, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.13, ; 13 ('Java.Lang.Object, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.14, ; 14 ('Java.IO.OutputStream, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.15, ; 15 ('Java.Lang.IRunnableInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.16, ; 16 ('AndroidX.Media3.DataSource.ITransferListenerInvoker, Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null')
	ptr @.mm.17, ; 17 ('AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null')
	ptr @.mm.18, ; 18 ('AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null')
	ptr @.mm.19, ; 19 ('AndroidX.Media3.Common.Audio.BaseAudioProcessor, Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null')
	ptr @.mm.20, ; 20 ('Android.Graphics.SurfaceTexture/IOnFrameAvailableListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.21, ; 21 ('AndroidX.Media3.ExoPlayer.DefaultRenderersFactory, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null')
	ptr @.mm.22, ; 22 ('AndroidX.Media3.Common.IPlayerListener, Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null')
	ptr @.mm.23, ; 23 ('AndroidX.Media3.ExoPlayer.Video.IVideoFrameMetadataListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null')
	ptr @.mm.24, ; 24 ('AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null')
	ptr @.mm.25, ; 25 ('Android.Media.MediaPlayer/IOnPreparedListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.26, ; 26 ('Android.Media.MediaPlayer/IOnInfoListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.27, ; 27 ('Android.Media.MediaPlayer/IOnErrorListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.28, ; 28 ('Android.Media.MediaPlayer/IOnBufferingUpdateListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.29, ; 29 ('Android.Media.MediaPlayer/IOnCompletionListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.30, ; 30 ('Android.Content.BroadcastReceiver, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.31, ; 31 ('Android.Net.ConnectivityManager/NetworkCallback, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.32, ; 32 ('Java.Lang.Thread/IUncaughtExceptionHandlerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.33, ; 33 ('Android.App.Service, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.34, ; 34 ('Android.App.Activity, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.35, ; 35 ('Android.Views.TextureView/ISurfaceTextureListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.36, ; 36 ('Android.Views.GestureDetector/SimpleOnGestureListener, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.37, ; 37 ('Android.Views.View/IOnAttachStateChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.38, ; 38 ('Android.Text.Style.ClickableSpan, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.39, ; 39 ('Android.Widget.BaseAdapter, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.40, ; 40 ('Android.Views.ViewTreeObserver/IOnGlobalLayoutListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.41, ; 41 ('Android.Graphics.Drawables.Drawable, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.42, ; 42 ('Android.Views.View, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.43, ; 43 ('Android.Views.ViewGroup, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
	ptr @.mm.44 ; 44 ('Java.Interop.TypeManager/JavaTypeManager, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065')
], align 8

@mm_method_names = dso_local local_unnamed_addr constant [238 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 u0x00000068060002ee, ; name: n_CheckClientTrusted_arrayLjava_security_cert_X509Certificate_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.0_name; char* name
	}, ; 0
	%struct.MarshalMethodName {
		i64 u0x00000068060002ef, ; name: n_CheckServerTrusted_arrayLjava_security_cert_X509Certificate_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.1_name; char* name
	}, ; 1
	%struct.MarshalMethodName {
		i64 u0x00000068060002f0, ; name: n_GetAcceptedIssuers_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.2_name; char* name
	}, ; 2
	%struct.MarshalMethodName {
		i64 u0x00000068060002a0, ; name: n_GetApplicationBufferSize_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.3_name; char* name
	}, ; 3
	%struct.MarshalMethodName {
		i64 u0x00000068060002a1, ; name: n_GetCipherSuite_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.4_name; char* name
	}, ; 4
	%struct.MarshalMethodName {
		i64 u0x00000068060002a2, ; name: n_GetCreationTime_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.5_name; char* name
	}, ; 5
	%struct.MarshalMethodName {
		i64 u0x00000068060002a3, ; name: n_IsValid_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.6_name; char* name
	}, ; 6
	%struct.MarshalMethodName {
		i64 u0x00000068060002a4, ; name: n_GetLastAccessedTime_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.7_name; char* name
	}, ; 7
	%struct.MarshalMethodName {
		i64 u0x00000068060002a5, ; name: n_GetLocalPrincipal_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.8_name; char* name
	}, ; 8
	%struct.MarshalMethodName {
		i64 u0x00000068060002a6, ; name: n_GetPacketBufferSize_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.9_name; char* name
	}, ; 9
	%struct.MarshalMethodName {
		i64 u0x00000068060002a7, ; name: n_GetPeerHost_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.10_name; char* name
	}, ; 10
	%struct.MarshalMethodName {
		i64 u0x00000068060002a8, ; name: n_GetPeerPort_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.11_name; char* name
	}, ; 11
	%struct.MarshalMethodName {
		i64 u0x00000068060002a9, ; name: n_GetPeerPrincipal_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.12_name; char* name
	}, ; 12
	%struct.MarshalMethodName {
		i64 u0x00000068060002aa, ; name: n_GetProtocol_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.13_name; char* name
	}, ; 13
	%struct.MarshalMethodName {
		i64 u0x00000068060002ab, ; name: n_GetSessionContext_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.14_name; char* name
	}, ; 14
	%struct.MarshalMethodName {
		i64 u0x00000068060002ac, ; name: n_GetId_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.15_name; char* name
	}, ; 15
	%struct.MarshalMethodName {
		i64 u0x00000068060002ad, ; name: n_GetLocalCertificates_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.16_name; char* name
	}, ; 16
	%struct.MarshalMethodName {
		i64 u0x00000068060002ae, ; name: n_GetPeerCertificateChain_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.17_name; char* name
	}, ; 17
	%struct.MarshalMethodName {
		i64 u0x00000068060002af, ; name: n_GetPeerCertificates_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.18_name; char* name
	}, ; 18
	%struct.MarshalMethodName {
		i64 u0x00000068060002b0, ; name: n_GetValue_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.19_name; char* name
	}, ; 19
	%struct.MarshalMethodName {
		i64 u0x00000068060002b1, ; name: n_GetValueNames_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.20_name; char* name
	}, ; 20
	%struct.MarshalMethodName {
		i64 u0x00000068060002b2, ; name: n_Invalidate_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.21_name; char* name
	}, ; 21
	%struct.MarshalMethodName {
		i64 u0x00000068060002b3, ; name: n_PutValue_Ljava_lang_String_Ljava_lang_Object__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.22_name; char* name
	}, ; 22
	%struct.MarshalMethodName {
		i64 u0x00000068060002b4, ; name: n_RemoveValue_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.23_name; char* name
	}, ; 23
	%struct.MarshalMethodName {
		i64 u0x0000006806000250, ; name: n_Verify_Ljava_lang_String_Ljavax_net_ssl_SSLSession__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.24_name; char* name
	}, ; 24
	%struct.MarshalMethodName {
		i64 u0x00000068060003e5, ; name: n_OnItemClick_Landroid_widget_AdapterView_Landroid_view_View_IJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32,Int64)
		ptr @.MarshalMethodName.25_name; char* name
	}, ; 25
	%struct.MarshalMethodName {
		i64 u0x00000068060003f9, ; name: n_OnItemLongClick_Landroid_widget_AdapterView_Landroid_view_View_IJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32,Int64)
		ptr @.MarshalMethodName.26_name; char* name
	}, ; 26
	%struct.MarshalMethodName {
		i64 u0x00000068060006cb, ; name: n_AfterTextChanged_Landroid_text_Editable__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.27_name; char* name
	}, ; 27
	%struct.MarshalMethodName {
		i64 u0x00000068060006cc, ; name: n_BeforeTextChanged_Ljava_lang_CharSequence_III_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,Int32)
		ptr @.MarshalMethodName.28_name; char* name
	}, ; 28
	%struct.MarshalMethodName {
		i64 u0x00000068060006cd, ; name: n_OnTextChanged_Ljava_lang_CharSequence_III_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,Int32)
		ptr @.MarshalMethodName.29_name; char* name
	}, ; 29
	%struct.MarshalMethodName {
		i64 u0x0000006806000bc9, ; name: n_OnClick_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.30_name; char* name
	}, ; 30
	%struct.MarshalMethodName {
		i64 u0x0000006806000bdb, ; name: n_OnFocusChange_Landroid_view_View_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.31_name; char* name
	}, ; 31
	%struct.MarshalMethodName {
		i64 u0x0000006806000bef, ; name: n_OnLayoutChange_Landroid_view_View_IIIIIIII_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,Int32,Int32,Int32,Int32,Int32,Int32)
		ptr @.MarshalMethodName.32_name; char* name
	}, ; 32
	%struct.MarshalMethodName {
		i64 u0x0000006806000c06, ; name: n_OnLongClick_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.33_name; char* name
	}, ; 33
	%struct.MarshalMethodName {
		i64 u0x0000006806000bfb, ; name: n_OnLongClickUseDefaultHapticFeedback_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.34_name; char* name
	}, ; 34
	%struct.MarshalMethodName {
		i64 u0x0000006806000c1d, ; name: n_OnTouch_Landroid_view_View_Landroid_view_MotionEvent__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.35_name; char* name
	}, ; 35
	%struct.MarshalMethodName {
		i64 u0x0000006806001c9e, ; name: n_Close_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.36_name; char* name
	}, ; 36
	%struct.MarshalMethodName {
		i64 u0x0000006806001c9f, ; name: n_Read_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.37_name; char* name
	}, ; 37
	%struct.MarshalMethodName {
		i64 u0x0000006806001ca0, ; name: n_Read_arrayB_mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.38_name; char* name
	}, ; 38
	%struct.MarshalMethodName {
		i64 u0x0000006806001ca1, ; name: n_Read_arrayBII_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.39_name; char* name
	}, ; 39
	%struct.MarshalMethodName {
		i64 u0x00000068060021d4, ; name: n_Equals_Ljava_lang_Object__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.40_name; char* name
	}, ; 40
	%struct.MarshalMethodName {
		i64 u0x00000068060021d5, ; name: n_GetHashCode_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.41_name; char* name
	}, ; 41
	%struct.MarshalMethodName {
		i64 u0x00000068060021d6, ; name: n_ToString_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.42_name; char* name
	}, ; 42
	%struct.MarshalMethodName {
		i64 u0x0000006806001ccd, ; name: n_Close_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.36_name; char* name
	}, ; 43
	%struct.MarshalMethodName {
		i64 u0x0000006806001cce, ; name: n_Flush_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.43_name; char* name
	}, ; 44
	%struct.MarshalMethodName {
		i64 u0x0000006806001ccf, ; name: n_Write_arrayB_mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.44_name; char* name
	}, ; 45
	%struct.MarshalMethodName {
		i64 u0x0000006806001cd0, ; name: n_Write_arrayBII_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.45_name; char* name
	}, ; 46
	%struct.MarshalMethodName {
		i64 u0x0000006806001cd1, ; name: n_Write_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.46_name; char* name
	}, ; 47
	%struct.MarshalMethodName {
		i64 u0x00000068060022c2, ; name: n_Run_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.47_name; char* name
	}, ; 48
	%struct.MarshalMethodName {
		i64 u0x000000090600011c, ; name: n_OnBytesTransferred_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_ZI_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte,Int32)
		ptr @.MarshalMethodName.48_name; char* name
	}, ; 49
	%struct.MarshalMethodName {
		i64 u0x000000090600011d, ; name: n_OnTransferEnd_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.49_name; char* name
	}, ; 50
	%struct.MarshalMethodName {
		i64 u0x000000090600011e, ; name: n_OnTransferInitializing_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.50_name; char* name
	}, ; 51
	%struct.MarshalMethodName {
		i64 u0x000000090600011f, ; name: n_OnTransferStart_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.51_name; char* name
	}, ; 52
	%struct.MarshalMethodName {
		i64 u0x0000000b060012d8, ; name: n_OnPositionDiscontinuity_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.52_name; char* name
	}, ; 53
	%struct.MarshalMethodName {
		i64 u0x0000000b060012d9, ; name: n_OnSkipSilenceEnabledChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.53_name; char* name
	}, ; 54
	%struct.MarshalMethodName {
		i64 u0x0000000b060012da, ; name: n_OnUnderrun_IJJ_mm_wrapper(IntPtr,IntPtr,Int32,Int64,Int64)
		ptr @.MarshalMethodName.54_name; char* name
	}, ; 55
	%struct.MarshalMethodName {
		i64 u0x0000000b060012c0, ; name: n_OnAudioCapabilitiesChanged_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.55_name; char* name
	}, ; 56
	%struct.MarshalMethodName {
		i64 u0x0000000b060012c1, ; name: n_OnAudioSessionIdChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.56_name; char* name
	}, ; 57
	%struct.MarshalMethodName {
		i64 u0x0000000b060012c2, ; name: n_OnAudioSinkError_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.57_name; char* name
	}, ; 58
	%struct.MarshalMethodName {
		i64 u0x0000000b060012c3, ; name: n_OnAudioTrackInitialized_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.58_name; char* name
	}, ; 59
	%struct.MarshalMethodName {
		i64 u0x0000000b060012c4, ; name: n_OnAudioTrackReleased_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.59_name; char* name
	}, ; 60
	%struct.MarshalMethodName {
		i64 u0x0000000b060012c5, ; name: n_OnOffloadBufferEmptying_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.60_name; char* name
	}, ; 61
	%struct.MarshalMethodName {
		i64 u0x0000000b060012c6, ; name: n_OnOffloadBufferFull_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.61_name; char* name
	}, ; 62
	%struct.MarshalMethodName {
		i64 u0x0000000b060012c7, ; name: n_OnPositionAdvancing_J_mm_wrapper(IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.62_name; char* name
	}, ; 63
	%struct.MarshalMethodName {
		i64 u0x0000000b060012c8, ; name: n_OnSilenceSkipped_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.63_name; char* name
	}, ; 64
	%struct.MarshalMethodName {
		i64 u0x0000000806000b57, ; name: n_OnConfigure_Landroidx_media3_common_audio_AudioProcessor_AudioFormat__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.64_name; char* name
	}, ; 65
	%struct.MarshalMethodName {
		i64 u0x0000000806000b58, ; name: n_QueueInput_Ljava_nio_ByteBuffer__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.65_name; char* name
	}, ; 66
	%struct.MarshalMethodName {
		i64 u0x0000000806000b59, ; name: n_OnQueueEndOfStream_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.66_name; char* name
	}, ; 67
	%struct.MarshalMethodName {
		i64 u0x0000000806000b5a, ; name: n_OnFlush_Landroidx_media3_common_audio_AudioProcessor_StreamMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.67_name; char* name
	}, ; 68
	%struct.MarshalMethodName {
		i64 u0x0000000806000b5b, ; name: n_OnReset_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.68_name; char* name
	}, ; 69
	%struct.MarshalMethodName {
		i64 u0x00000068060016e2, ; name: n_OnFrameAvailable_Landroid_graphics_SurfaceTexture__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.69_name; char* name
	}, ; 70
	%struct.MarshalMethodName {
		i64 u0x0000000b06000412, ; name: n_BuildAudioSink_Landroid_content_Context_ZZ_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte,SByte)
		ptr @.MarshalMethodName.70_name; char* name
	}, ; 71
	%struct.MarshalMethodName {
		i64 u0x00000008060002f8, ; name: n_OnAudioAttributesChanged_Landroidx_media3_common_AudioAttributes__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.71_name; char* name
	}, ; 72
	%struct.MarshalMethodName {
		i64 u0x00000008060002f9, ; name: n_OnAudioSessionIdChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.56_name; char* name
	}, ; 73
	%struct.MarshalMethodName {
		i64 u0x00000008060002fa, ; name: n_OnAvailableCommandsChanged_Landroidx_media3_common_Player_Commands__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.72_name; char* name
	}, ; 74
	%struct.MarshalMethodName {
		i64 u0x00000008060002fb, ; name: n_OnCues_Landroidx_media3_common_text_CueGroup__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.73_name; char* name
	}, ; 75
	%struct.MarshalMethodName {
		i64 u0x00000008060002fc, ; name: n_OnCuesDeprecated_Ljava_util_List__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.74_name; char* name
	}, ; 76
	%struct.MarshalMethodName {
		i64 u0x00000008060002fd, ; name: n_OnDeviceInfoChanged_Landroidx_media3_common_DeviceInfo__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.75_name; char* name
	}, ; 77
	%struct.MarshalMethodName {
		i64 u0x00000008060002fe, ; name: n_OnDeviceVolumeChanged_IZ_mm_wrapper(IntPtr,IntPtr,Int32,SByte)
		ptr @.MarshalMethodName.76_name; char* name
	}, ; 78
	%struct.MarshalMethodName {
		i64 u0x00000008060002ff, ; name: n_OnEvents_Landroidx_media3_common_Player_Landroidx_media3_common_Player_Events__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.77_name; char* name
	}, ; 79
	%struct.MarshalMethodName {
		i64 u0x0000000806000300, ; name: n_OnIsLoadingChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.78_name; char* name
	}, ; 80
	%struct.MarshalMethodName {
		i64 u0x0000000806000301, ; name: n_OnIsPlayingChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.79_name; char* name
	}, ; 81
	%struct.MarshalMethodName {
		i64 u0x0000000806000302, ; name: n_OnLoadingChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.80_name; char* name
	}, ; 82
	%struct.MarshalMethodName {
		i64 u0x0000000806000303, ; name: n_OnMaxSeekToPreviousPositionChanged_J_mm_wrapper(IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.81_name; char* name
	}, ; 83
	%struct.MarshalMethodName {
		i64 u0x0000000806000304, ; name: n_OnMediaItemTransition_Landroidx_media3_common_MediaItem_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.82_name; char* name
	}, ; 84
	%struct.MarshalMethodName {
		i64 u0x0000000806000305, ; name: n_OnMediaMetadataChanged_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.83_name; char* name
	}, ; 85
	%struct.MarshalMethodName {
		i64 u0x0000000806000306, ; name: n_OnMetadata_Landroidx_media3_common_Metadata__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.84_name; char* name
	}, ; 86
	%struct.MarshalMethodName {
		i64 u0x0000000806000307, ; name: n_OnPlayWhenReadyChanged_ZI_mm_wrapper(IntPtr,IntPtr,SByte,Int32)
		ptr @.MarshalMethodName.85_name; char* name
	}, ; 87
	%struct.MarshalMethodName {
		i64 u0x0000000806000308, ; name: n_OnPlaybackParametersChanged_Landroidx_media3_common_PlaybackParameters__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.86_name; char* name
	}, ; 88
	%struct.MarshalMethodName {
		i64 u0x0000000806000309, ; name: n_OnPlaybackStateChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.87_name; char* name
	}, ; 89
	%struct.MarshalMethodName {
		i64 u0x000000080600030a, ; name: n_OnPlaybackSuppressionReasonChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.88_name; char* name
	}, ; 90
	%struct.MarshalMethodName {
		i64 u0x000000080600030b, ; name: n_OnPlayerError_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.89_name; char* name
	}, ; 91
	%struct.MarshalMethodName {
		i64 u0x000000080600030c, ; name: n_OnPlayerErrorChanged_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.90_name; char* name
	}, ; 92
	%struct.MarshalMethodName {
		i64 u0x000000080600030d, ; name: n_OnPlayerStateChanged_ZI_mm_wrapper(IntPtr,IntPtr,SByte,Int32)
		ptr @.MarshalMethodName.91_name; char* name
	}, ; 93
	%struct.MarshalMethodName {
		i64 u0x000000080600030e, ; name: n_OnPlaylistMetadataChanged_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.92_name; char* name
	}, ; 94
	%struct.MarshalMethodName {
		i64 u0x000000080600030f, ; name: n_OnPositionDiscontinuity_Landroidx_media3_common_Player_PositionInfo_Landroidx_media3_common_Player_PositionInfo_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.93_name; char* name
	}, ; 95
	%struct.MarshalMethodName {
		i64 u0x0000000806000310, ; name: n_OnRenderedFirstFrame_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.94_name; char* name
	}, ; 96
	%struct.MarshalMethodName {
		i64 u0x0000000806000311, ; name: n_OnRepeatModeChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.95_name; char* name
	}, ; 97
	%struct.MarshalMethodName {
		i64 u0x0000000806000312, ; name: n_OnSeekBackIncrementChanged_J_mm_wrapper(IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.96_name; char* name
	}, ; 98
	%struct.MarshalMethodName {
		i64 u0x0000000806000313, ; name: n_OnSeekForwardIncrementChanged_J_mm_wrapper(IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.97_name; char* name
	}, ; 99
	%struct.MarshalMethodName {
		i64 u0x0000000806000314, ; name: n_OnShuffleModeEnabledChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.98_name; char* name
	}, ; 100
	%struct.MarshalMethodName {
		i64 u0x0000000806000315, ; name: n_OnSkipSilenceEnabledChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.53_name; char* name
	}, ; 101
	%struct.MarshalMethodName {
		i64 u0x0000000806000316, ; name: n_OnSurfaceSizeChanged_II_mm_wrapper(IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.99_name; char* name
	}, ; 102
	%struct.MarshalMethodName {
		i64 u0x0000000806000317, ; name: n_OnTimelineChanged_Landroidx_media3_common_Timeline_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.100_name; char* name
	}, ; 103
	%struct.MarshalMethodName {
		i64 u0x0000000806000318, ; name: n_OnTrackSelectionParametersChanged_Landroidx_media3_common_TrackSelectionParameters__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.101_name; char* name
	}, ; 104
	%struct.MarshalMethodName {
		i64 u0x0000000806000319, ; name: n_OnTracksChanged_Landroidx_media3_common_Tracks__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.102_name; char* name
	}, ; 105
	%struct.MarshalMethodName {
		i64 u0x000000080600031a, ; name: n_OnVideoSizeChanged_Landroidx_media3_common_VideoSize__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.103_name; char* name
	}, ; 106
	%struct.MarshalMethodName {
		i64 u0x000000080600031b, ; name: n_OnVolumeChanged_F_mm_wrapper(IntPtr,IntPtr,Single)
		ptr @.MarshalMethodName.104_name; char* name
	}, ; 107
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c47, ; name: n_OnVideoFrameAboutToBeRendered_JJLandroidx_media3_common_Format_Landroid_media_MediaFormat__mm_wrapper(IntPtr,IntPtr,Int64,Int64,IntPtr,IntPtr)
		ptr @.MarshalMethodName.105_name; char* name
	}, ; 108
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bd7, ; name: n_OnAudioAttributesChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_AudioAttributes__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.106_name; char* name
	}, ; 109
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bd8, ; name: n_OnAudioCodecError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.107_name; char* name
	}, ; 110
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bd9, ; name: n_OnAudioDecoderInitializedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_J_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.108_name; char* name
	}, ; 111
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bda, ; name: n_OnAudioDecoderInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_JJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64,Int64)
		ptr @.MarshalMethodName.109_name; char* name
	}, ; 112
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bdb, ; name: n_OnAudioDecoderReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.110_name; char* name
	}, ; 113
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bdc, ; name: n_OnAudioDisabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.111_name; char* name
	}, ; 114
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bdd, ; name: n_OnAudioEnabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.112_name; char* name
	}, ; 115
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bde, ; name: n_OnAudioInputFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Format_Landroidx_media3_exoplayer_DecoderReuseEvaluation__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.113_name; char* name
	}, ; 116
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bdf, ; name: n_OnAudioPositionAdvancing_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.114_name; char* name
	}, ; 117
	%struct.MarshalMethodName {
		i64 u0x0000000b06000be0, ; name: n_OnAudioSessionIdChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.115_name; char* name
	}, ; 118
	%struct.MarshalMethodName {
		i64 u0x0000000b06000be1, ; name: n_OnAudioSinkError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.116_name; char* name
	}, ; 119
	%struct.MarshalMethodName {
		i64 u0x0000000b06000be2, ; name: n_OnAudioTrackInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.117_name; char* name
	}, ; 120
	%struct.MarshalMethodName {
		i64 u0x0000000b06000be3, ; name: n_OnAudioTrackReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.118_name; char* name
	}, ; 121
	%struct.MarshalMethodName {
		i64 u0x0000000b06000be4, ; name: n_OnAudioUnderrun_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJJ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int64,Int64)
		ptr @.MarshalMethodName.119_name; char* name
	}, ; 122
	%struct.MarshalMethodName {
		i64 u0x0000000b06000be5, ; name: n_OnAvailableCommandsChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Player_Commands__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.120_name; char* name
	}, ; 123
	%struct.MarshalMethodName {
		i64 u0x0000000b06000be6, ; name: n_OnBandwidthEstimate_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJJ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int64,Int64)
		ptr @.MarshalMethodName.121_name; char* name
	}, ; 124
	%struct.MarshalMethodName {
		i64 u0x0000000b06000be7, ; name: n_OnCues_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_text_CueGroup__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.122_name; char* name
	}, ; 125
	%struct.MarshalMethodName {
		i64 u0x0000000b06000be8, ; name: n_OnCuesDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_util_List__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.123_name; char* name
	}, ; 126
	%struct.MarshalMethodName {
		i64 u0x0000000b06000be9, ; name: n_OnDeviceInfoChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_DeviceInfo__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.124_name; char* name
	}, ; 127
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bea, ; name: n_OnDeviceVolumeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IZ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,SByte)
		ptr @.MarshalMethodName.125_name; char* name
	}, ; 128
	%struct.MarshalMethodName {
		i64 u0x0000000b06000beb, ; name: n_OnDownstreamFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.126_name; char* name
	}, ; 129
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bec, ; name: n_OnDrmKeysLoaded_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.127_name; char* name
	}, ; 130
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bed, ; name: n_OnDrmKeysLoaded2_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_drm_KeyRequestInfo__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.128_name; char* name
	}, ; 131
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bee, ; name: n_OnDrmKeysRemoved_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.129_name; char* name
	}, ; 132
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bef, ; name: n_OnDrmKeysRestored_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.130_name; char* name
	}, ; 133
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bf0, ; name: n_OnDrmSessionAcquiredDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.131_name; char* name
	}, ; 134
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bf1, ; name: n_OnDrmSessionAcquired_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.132_name; char* name
	}, ; 135
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bf2, ; name: n_OnDrmSessionManagerError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.133_name; char* name
	}, ; 136
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bf3, ; name: n_OnDrmSessionReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.134_name; char* name
	}, ; 137
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bf4, ; name: n_OnDroppedSeeksWhileScrubbing_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.135_name; char* name
	}, ; 138
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bf5, ; name: n_OnDroppedVideoFrames_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int64)
		ptr @.MarshalMethodName.136_name; char* name
	}, ; 139
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bf6, ; name: n_OnEvents_Landroidx_media3_common_Player_Landroidx_media3_exoplayer_analytics_AnalyticsListener_Events__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.137_name; char* name
	}, ; 140
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bf7, ; name: n_OnIsLoadingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.138_name; char* name
	}, ; 141
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bf8, ; name: n_OnIsPlayingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.139_name; char* name
	}, ; 142
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bf9, ; name: n_OnLoadCanceled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.140_name; char* name
	}, ; 143
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bfa, ; name: n_OnLoadCompleted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.141_name; char* name
	}, ; 144
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bfb, ; name: n_OnLoadError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData_Ljava_io_IOException_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.142_name; char* name
	}, ; 145
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bfc, ; name: n_OnLoadStarted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.143_name; char* name
	}, ; 146
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bfd, ; name: n_OnLoadingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.144_name; char* name
	}, ; 147
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bfe, ; name: n_OnMaxSeekToPreviousPositionChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.145_name; char* name
	}, ; 148
	%struct.MarshalMethodName {
		i64 u0x0000000b06000bff, ; name: n_OnMediaItemTransition_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaItem_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.146_name; char* name
	}, ; 149
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c00, ; name: n_OnMediaMetadataChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.147_name; char* name
	}, ; 150
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c01, ; name: n_OnMetadata_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Metadata__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.148_name; char* name
	}, ; 151
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c02, ; name: n_OnPlayWhenReadyChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_ZI_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte,Int32)
		ptr @.MarshalMethodName.149_name; char* name
	}, ; 152
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c03, ; name: n_OnPlaybackParametersChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackParameters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.150_name; char* name
	}, ; 153
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c04, ; name: n_OnPlaybackStateChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.151_name; char* name
	}, ; 154
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c05, ; name: n_OnPlaybackSuppressionReasonChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.152_name; char* name
	}, ; 155
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c06, ; name: n_OnPlayerError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.153_name; char* name
	}, ; 156
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c07, ; name: n_OnPlayerErrorChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.154_name; char* name
	}, ; 157
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c08, ; name: n_OnPlayerReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.155_name; char* name
	}, ; 158
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c09, ; name: n_OnPlayerStateChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_ZI_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte,Int32)
		ptr @.MarshalMethodName.156_name; char* name
	}, ; 159
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c0a, ; name: n_OnPlaylistMetadataChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.157_name; char* name
	}, ; 160
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c0b, ; name: n_OnPositionDiscontinuity_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Player_PositionInfo_Landroidx_media3_common_Player_PositionInfo_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.158_name; char* name
	}, ; 161
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c0c, ; name: n_OnPositionDiscontinuityDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.159_name; char* name
	}, ; 162
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c0d, ; name: n_OnRenderedFirstFrame_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Object_J_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.160_name; char* name
	}, ; 163
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c0e, ; name: n_OnRendererReadyChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IIZ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,SByte)
		ptr @.MarshalMethodName.161_name; char* name
	}, ; 164
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c0f, ; name: n_OnRepeatModeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.162_name; char* name
	}, ; 165
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c10, ; name: n_OnSeekBackIncrementChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.163_name; char* name
	}, ; 166
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c11, ; name: n_OnSeekForwardIncrementChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.164_name; char* name
	}, ; 167
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c12, ; name: n_OnSeekStarted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.165_name; char* name
	}, ; 168
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c13, ; name: n_OnShuffleModeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.166_name; char* name
	}, ; 169
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c14, ; name: n_OnSkipSilenceEnabledChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.167_name; char* name
	}, ; 170
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c15, ; name: n_OnSurfaceSizeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.168_name; char* name
	}, ; 171
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c16, ; name: n_OnTimelineChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.169_name; char* name
	}, ; 172
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c17, ; name: n_OnTrackSelectionParametersChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_TrackSelectionParameters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.170_name; char* name
	}, ; 173
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c18, ; name: n_OnTracksChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Tracks__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.171_name; char* name
	}, ; 174
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c19, ; name: n_OnUpstreamDiscarded_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.172_name; char* name
	}, ; 175
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c1a, ; name: n_OnVideoCodecError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.173_name; char* name
	}, ; 176
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c1b, ; name: n_OnVideoDecoderInitializedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_J_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64)
		ptr @.MarshalMethodName.174_name; char* name
	}, ; 177
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c1c, ; name: n_OnVideoDecoderInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_JJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64,Int64)
		ptr @.MarshalMethodName.175_name; char* name
	}, ; 178
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c1d, ; name: n_OnVideoDecoderReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.176_name; char* name
	}, ; 179
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c1e, ; name: n_OnVideoDisabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.177_name; char* name
	}, ; 180
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c1f, ; name: n_OnVideoEnabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.178_name; char* name
	}, ; 181
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c20, ; name: n_OnVideoFrameProcessingOffset_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_JI_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64,Int32)
		ptr @.MarshalMethodName.179_name; char* name
	}, ; 182
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c21, ; name: n_OnVideoInputFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Format_Landroidx_media3_exoplayer_DecoderReuseEvaluation__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.180_name; char* name
	}, ; 183
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c22, ; name: n_OnVideoSizeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_VideoSize__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.181_name; char* name
	}, ; 184
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c23, ; name: n_OnVideoSizeChangedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IIIF_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,Int32,Single)
		ptr @.MarshalMethodName.182_name; char* name
	}, ; 185
	%struct.MarshalMethodName {
		i64 u0x0000000b06000c24, ; name: n_OnVolumeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_F_mm_wrapper(IntPtr,IntPtr,IntPtr,Single)
		ptr @.MarshalMethodName.183_name; char* name
	}, ; 186
	%struct.MarshalMethodName {
		i64 u0x0000006806000a0c, ; name: n_OnPrepared_Landroid_media_MediaPlayer__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.184_name; char* name
	}, ; 187
	%struct.MarshalMethodName {
		i64 u0x0000006806000a00, ; name: n_OnInfo_Landroid_media_MediaPlayer_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.185_name; char* name
	}, ; 188
	%struct.MarshalMethodName {
		i64 u0x00000068060009f4, ; name: n_OnError_Landroid_media_MediaPlayer_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.186_name; char* name
	}, ; 189
	%struct.MarshalMethodName {
		i64 u0x00000068060009dc, ; name: n_OnBufferingUpdate_Landroid_media_MediaPlayer_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.187_name; char* name
	}, ; 190
	%struct.MarshalMethodName {
		i64 u0x00000068060009e8, ; name: n_OnCompletion_Landroid_media_MediaPlayer__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.188_name; char* name
	}, ; 191
	%struct.MarshalMethodName {
		i64 u0x0000006806001821, ; name: n_OnReceive_Landroid_content_Context_Landroid_content_Intent__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.189_name; char* name
	}, ; 192
	%struct.MarshalMethodName {
		i64 u0x000000680600156c, ; name: n_OnAvailable_Landroid_net_Network__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.190_name; char* name
	}, ; 193
	%struct.MarshalMethodName {
		i64 u0x000000680600156d, ; name: n_OnLost_Landroid_net_Network__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.191_name; char* name
	}, ; 194
	%struct.MarshalMethodName {
		i64 u0x0000006806002226, ; name: n_UncaughtException_Ljava_lang_Thread_Ljava_lang_Throwable__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.192_name; char* name
	}, ; 195
	%struct.MarshalMethodName {
		i64 u0x0000006806001a7b, ; name: n_OnBind_Landroid_content_Intent__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.193_name; char* name
	}, ; 196
	%struct.MarshalMethodName {
		i64 u0x0000006806001a7c, ; name: n_OnStartCommand_Landroid_content_Intent_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.194_name; char* name
	}, ; 197
	%struct.MarshalMethodName {
		i64 u0x00000068060019d4, ; name: n_OnCreate_Landroid_os_Bundle__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.195_name; char* name
	}, ; 198
	%struct.MarshalMethodName {
		i64 u0x00000068060019d5, ; name: n_OnResume_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.196_name; char* name
	}, ; 199
	%struct.MarshalMethodName {
		i64 u0x00000068060019d6, ; name: n_OnPause_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.197_name; char* name
	}, ; 200
	%struct.MarshalMethodName {
		i64 u0x00000068060019d7, ; name: n_OnPictureInPictureModeChanged_ZLandroid_content_res_Configuration__mm_wrapper(IntPtr,IntPtr,SByte,IntPtr)
		ptr @.MarshalMethodName.198_name; char* name
	}, ; 201
	%struct.MarshalMethodName {
		i64 u0x00000068060019d8, ; name: n_OnStop_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.199_name; char* name
	}, ; 202
	%struct.MarshalMethodName {
		i64 u0x00000068060019d9, ; name: n_OnTrimMemory_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.200_name; char* name
	}, ; 203
	%struct.MarshalMethodName {
		i64 u0x00000068060019da, ; name: n_OnDestroy_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.201_name; char* name
	}, ; 204
	%struct.MarshalMethodName {
		i64 u0x00000068060019db, ; name: n_OnWindowFocusChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)
		ptr @.MarshalMethodName.202_name; char* name
	}, ; 205
	%struct.MarshalMethodName {
		i64 u0x00000068060019dc, ; name: n_OnConfigurationChanged_Landroid_content_res_Configuration__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.203_name; char* name
	}, ; 206
	%struct.MarshalMethodName {
		i64 u0x00000068060019dd, ; name: n_OnBackPressed_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.204_name; char* name
	}, ; 207
	%struct.MarshalMethodName {
		i64 u0x00000068060019de, ; name: n_OnKeyDown_ILandroid_view_KeyEvent__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr)
		ptr @.MarshalMethodName.205_name; char* name
	}, ; 208
	%struct.MarshalMethodName {
		i64 u0x00000068060019df, ; name: n_OnKeyUp_ILandroid_view_KeyEvent__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr)
		ptr @.MarshalMethodName.206_name; char* name
	}, ; 209
	%struct.MarshalMethodName {
		i64 u0x00000068060019e0, ; name: n_OnKeyLongPress_ILandroid_view_KeyEvent__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr)
		ptr @.MarshalMethodName.207_name; char* name
	}, ; 210
	%struct.MarshalMethodName {
		i64 u0x0000006806001158, ; name: n_OnSurfaceTextureAvailable_Landroid_graphics_SurfaceTexture_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.208_name; char* name
	}, ; 211
	%struct.MarshalMethodName {
		i64 u0x0000006806001159, ; name: n_OnSurfaceTextureDestroyed_Landroid_graphics_SurfaceTexture__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.209_name; char* name
	}, ; 212
	%struct.MarshalMethodName {
		i64 u0x000000680600115a, ; name: n_OnSurfaceTextureSizeChanged_Landroid_graphics_SurfaceTexture_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.210_name; char* name
	}, ; 213
	%struct.MarshalMethodName {
		i64 u0x000000680600115b, ; name: n_OnSurfaceTextureUpdated_Landroid_graphics_SurfaceTexture__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.211_name; char* name
	}, ; 214
	%struct.MarshalMethodName {
		i64 u0x0000006806000d1e, ; name: n_OnDown_Landroid_view_MotionEvent__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.212_name; char* name
	}, ; 215
	%struct.MarshalMethodName {
		i64 u0x0000006806000d1f, ; name: n_OnScroll_Landroid_view_MotionEvent_Landroid_view_MotionEvent_FF_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Single,Single)
		ptr @.MarshalMethodName.213_name; char* name
	}, ; 216
	%struct.MarshalMethodName {
		i64 u0x0000006806000d20, ; name: n_OnLongPress_Landroid_view_MotionEvent__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.214_name; char* name
	}, ; 217
	%struct.MarshalMethodName {
		i64 u0x0000006806000bbc, ; name: n_OnViewAttachedToWindow_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.215_name; char* name
	}, ; 218
	%struct.MarshalMethodName {
		i64 u0x0000006806000bbd, ; name: n_OnViewDetachedFromWindow_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.216_name; char* name
	}, ; 219
	%struct.MarshalMethodName {
		i64 u0x00000068060007b6, ; name: n_OnClick_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.30_name; char* name
	}, ; 220
	%struct.MarshalMethodName {
		i64 u0x00000068060007b7, ; name: n_UpdateDrawState_Landroid_text_TextPaint__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.217_name; char* name
	}, ; 221
	%struct.MarshalMethodName {
		i64 u0x000000680600048e, ; name: n_GetCount_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.218_name; char* name
	}, ; 222
	%struct.MarshalMethodName {
		i64 u0x000000680600048f, ; name: n_GetItem_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.219_name; char* name
	}, ; 223
	%struct.MarshalMethodName {
		i64 u0x0000006806000490, ; name: n_GetItemId_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.220_name; char* name
	}, ; 224
	%struct.MarshalMethodName {
		i64 u0x0000006806000491, ; name: n_GetView_ILandroid_view_View_Landroid_view_ViewGroup__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr,IntPtr)
		ptr @.MarshalMethodName.221_name; char* name
	}, ; 225
	%struct.MarshalMethodName {
		i64 u0x0000006806000c6a, ; name: n_OnGlobalLayout_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.222_name; char* name
	}, ; 226
	%struct.MarshalMethodName {
		i64 u0x00000068060016f9, ; name: n_Draw_Landroid_graphics_Canvas__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.223_name; char* name
	}, ; 227
	%struct.MarshalMethodName {
		i64 u0x00000068060016fa, ; name: n_SetAlpha_I_mm_wrapper(IntPtr,IntPtr,Int32)
		ptr @.MarshalMethodName.224_name; char* name
	}, ; 228
	%struct.MarshalMethodName {
		i64 u0x00000068060016fb, ; name: n_SetColorFilter_Landroid_graphics_ColorFilter__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.225_name; char* name
	}, ; 229
	%struct.MarshalMethodName {
		i64 u0x00000068060016fc, ; name: n_GetOpacity_mm_wrapper(IntPtr,IntPtr)
		ptr @.MarshalMethodName.226_name; char* name
	}, ; 230
	%struct.MarshalMethodName {
		i64 u0x0000006806000ba4, ; name: n_OnMeasure_II_mm_wrapper(IntPtr,IntPtr,Int32,Int32)
		ptr @.MarshalMethodName.227_name; char* name
	}, ; 231
	%struct.MarshalMethodName {
		i64 u0x00000068060011e0, ; name: n_OnLayout_ZIIII_mm_wrapper(IntPtr,IntPtr,SByte,Int32,Int32,Int32,Int32)
		ptr @.MarshalMethodName.228_name; char* name
	}, ; 232
	%struct.MarshalMethodName {
		i64 u0x0000006806000ba5, ; name: n_OnDraw_Landroid_graphics_Canvas__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.229_name; char* name
	}, ; 233
	%struct.MarshalMethodName {
		i64 u0x0000006806000d21, ; name: n_OnSingleTapConfirmed_Landroid_view_MotionEvent__mm_wrapper(IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.230_name; char* name
	}, ; 234
	%struct.MarshalMethodName {
		i64 u0x0000006806000d22, ; name: n_OnFling_Landroid_view_MotionEvent_Landroid_view_MotionEvent_FF_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Single,Single)
		ptr @.MarshalMethodName.231_name; char* name
	}, ; 235
	%struct.MarshalMethodName {
		i64 u0x0000006806002393, ; name: n_Activate_mm(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)
		ptr @.MarshalMethodName.232_name; char* name
	}, ; 236
	%struct.MarshalMethodName {
		i64 u0x0000000000000000, ; name: 
		ptr @.MarshalMethodName.233_name; char* name
	} ; 237
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 8

; Marshal methods backing fields, pointers to native functions
@native_cb_checkClientTrusted_0_0_60002ee = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_checkServerTrusted_0_0_60002ef = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getAcceptedIssuers_0_0_60002f0 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getApplicationBufferSize_0_1_60002a0 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getCipherSuite_0_1_60002a1 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getCreationTime_0_1_60002a2 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_isValid_0_1_60002a3 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getLastAccessedTime_0_1_60002a4 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getLocalPrincipal_0_1_60002a5 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getPacketBufferSize_0_1_60002a6 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getPeerHost_0_1_60002a7 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getPeerPort_0_1_60002a8 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getPeerPrincipal_0_1_60002a9 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getProtocol_0_1_60002aa = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getSessionContext_0_1_60002ab = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getId_0_1_60002ac = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getLocalCertificates_0_1_60002ad = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getPeerCertificateChain_0_1_60002ae = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getPeerCertificates_0_1_60002af = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getValue_0_1_60002b0 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getValueNames_0_1_60002b1 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_invalidate_0_1_60002b2 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_putValue_0_1_60002b3 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_removeValue_0_1_60002b4 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_verify_0_2_6000250 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onItemClick_0_3_60003e5 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onItemLongClick_0_4_60003f9 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_afterTextChanged_0_5_60006cb = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_beforeTextChanged_0_5_60006cc = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onTextChanged_0_5_60006cd = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onClick_0_6_6000bc9 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onFocusChange_0_7_6000bdb = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onLayoutChange_0_8_6000bef = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onLongClick_0_9_6000c06 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onLongClickUseDefaultHapticFeedback_0_10_6000bfb = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onTouch_0_11_6000c1d = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_close_0_12_6001c9e = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_read_0_12_6001c9f = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_read_0_12_6001ca0 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_read_0_12_6001ca1 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_equals_0_13_60021d4 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_hashCode_0_13_60021d5 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_toString_0_13_60021d6 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_close_0_14_6001ccd = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_flush_0_14_6001cce = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_write_0_14_6001ccf = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_write_0_14_6001cd0 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_write_0_14_6001cd1 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_run_0_15_60022c2 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onBytesTransferred_1_16_600011c = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onTransferEnd_1_16_600011d = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onTransferInitializing_1_16_600011e = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onTransferStart_1_16_600011f = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPositionDiscontinuity_2_17_60012d8 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSkipSilenceEnabledChanged_2_17_60012d9 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onUnderrun_2_17_60012da = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioCapabilitiesChanged_2_18_60012c0 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioSessionIdChanged_2_18_60012c1 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioSinkError_2_18_60012c2 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioTrackInitialized_2_18_60012c3 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioTrackReleased_2_18_60012c4 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onOffloadBufferEmptying_2_18_60012c5 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onOffloadBufferFull_2_18_60012c6 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPositionAdvancing_2_18_60012c7 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSilenceSkipped_2_18_60012c8 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onConfigure_3_19_6000b57 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_queueInput_3_19_6000b58 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onQueueEndOfStream_3_19_6000b59 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onFlush_3_19_6000b5a = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onReset_3_19_6000b5b = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onFrameAvailable_0_20_60016e2 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_buildAudioSink_2_21_6000412 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioAttributesChanged_3_22_60002f8 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioSessionIdChanged_3_22_60002f9 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAvailableCommandsChanged_3_22_60002fa = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onCues_3_22_60002fb = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onCues_3_22_60002fc = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDeviceInfoChanged_3_22_60002fd = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDeviceVolumeChanged_3_22_60002fe = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onEvents_3_22_60002ff = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onIsLoadingChanged_3_22_6000300 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onIsPlayingChanged_3_22_6000301 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onLoadingChanged_3_22_6000302 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onMaxSeekToPreviousPositionChanged_3_22_6000303 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onMediaItemTransition_3_22_6000304 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onMediaMetadataChanged_3_22_6000305 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onMetadata_3_22_6000306 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlayWhenReadyChanged_3_22_6000307 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlaybackParametersChanged_3_22_6000308 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlaybackStateChanged_3_22_6000309 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlaybackSuppressionReasonChanged_3_22_600030a = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlayerError_3_22_600030b = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlayerErrorChanged_3_22_600030c = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlayerStateChanged_3_22_600030d = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlaylistMetadataChanged_3_22_600030e = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPositionDiscontinuity_3_22_600030f = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onRenderedFirstFrame_3_22_6000310 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onRepeatModeChanged_3_22_6000311 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSeekBackIncrementChanged_3_22_6000312 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSeekForwardIncrementChanged_3_22_6000313 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onShuffleModeEnabledChanged_3_22_6000314 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSkipSilenceEnabledChanged_3_22_6000315 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSurfaceSizeChanged_3_22_6000316 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onTimelineChanged_3_22_6000317 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onTrackSelectionParametersChanged_3_22_6000318 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onTracksChanged_3_22_6000319 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVideoSizeChanged_3_22_600031a = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVolumeChanged_3_22_600031b = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVideoFrameAboutToBeRendered_2_23_6000c47 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioAttributesChanged_2_24_6000bd7 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioCodecError_2_24_6000bd8 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioDecoderInitialized_2_24_6000bd9 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioDecoderInitialized_2_24_6000bda = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioDecoderReleased_2_24_6000bdb = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioDisabled_2_24_6000bdc = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioEnabled_2_24_6000bdd = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioInputFormatChanged_2_24_6000bde = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioPositionAdvancing_2_24_6000bdf = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioSessionIdChanged_2_24_6000be0 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioSinkError_2_24_6000be1 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioTrackInitialized_2_24_6000be2 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioTrackReleased_2_24_6000be3 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAudioUnderrun_2_24_6000be4 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAvailableCommandsChanged_2_24_6000be5 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onBandwidthEstimate_2_24_6000be6 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onCues_2_24_6000be7 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onCues_2_24_6000be8 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDeviceInfoChanged_2_24_6000be9 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDeviceVolumeChanged_2_24_6000bea = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDownstreamFormatChanged_2_24_6000beb = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDrmKeysLoaded_2_24_6000bec = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDrmKeysLoaded_2_24_6000bed = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDrmKeysRemoved_2_24_6000bee = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDrmKeysRestored_2_24_6000bef = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDrmSessionAcquired_2_24_6000bf0 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDrmSessionAcquired_2_24_6000bf1 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDrmSessionManagerError_2_24_6000bf2 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDrmSessionReleased_2_24_6000bf3 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDroppedSeeksWhileScrubbing_2_24_6000bf4 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDroppedVideoFrames_2_24_6000bf5 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onEvents_2_24_6000bf6 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onIsLoadingChanged_2_24_6000bf7 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onIsPlayingChanged_2_24_6000bf8 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onLoadCanceled_2_24_6000bf9 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onLoadCompleted_2_24_6000bfa = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onLoadError_2_24_6000bfb = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onLoadStarted_2_24_6000bfc = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onLoadingChanged_2_24_6000bfd = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onMaxSeekToPreviousPositionChanged_2_24_6000bfe = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onMediaItemTransition_2_24_6000bff = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onMediaMetadataChanged_2_24_6000c00 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onMetadata_2_24_6000c01 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlayWhenReadyChanged_2_24_6000c02 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlaybackParametersChanged_2_24_6000c03 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlaybackStateChanged_2_24_6000c04 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlaybackSuppressionReasonChanged_2_24_6000c05 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlayerError_2_24_6000c06 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlayerErrorChanged_2_24_6000c07 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlayerReleased_2_24_6000c08 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlayerStateChanged_2_24_6000c09 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPlaylistMetadataChanged_2_24_6000c0a = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPositionDiscontinuity_2_24_6000c0b = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPositionDiscontinuity_2_24_6000c0c = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onRenderedFirstFrame_2_24_6000c0d = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onRendererReadyChanged_2_24_6000c0e = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onRepeatModeChanged_2_24_6000c0f = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSeekBackIncrementChanged_2_24_6000c10 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSeekForwardIncrementChanged_2_24_6000c11 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSeekStarted_2_24_6000c12 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onShuffleModeChanged_2_24_6000c13 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSkipSilenceEnabledChanged_2_24_6000c14 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSurfaceSizeChanged_2_24_6000c15 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onTimelineChanged_2_24_6000c16 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onTrackSelectionParametersChanged_2_24_6000c17 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onTracksChanged_2_24_6000c18 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onUpstreamDiscarded_2_24_6000c19 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVideoCodecError_2_24_6000c1a = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVideoDecoderInitialized_2_24_6000c1b = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVideoDecoderInitialized_2_24_6000c1c = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVideoDecoderReleased_2_24_6000c1d = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVideoDisabled_2_24_6000c1e = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVideoEnabled_2_24_6000c1f = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVideoFrameProcessingOffset_2_24_6000c20 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVideoInputFormatChanged_2_24_6000c21 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVideoSizeChanged_2_24_6000c22 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVideoSizeChanged_2_24_6000c23 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onVolumeChanged_2_24_6000c24 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPrepared_0_25_6000a0c = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onInfo_0_26_6000a00 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onError_0_27_60009f4 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onBufferingUpdate_0_28_60009dc = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onCompletion_0_29_60009e8 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onReceive_0_30_6001821 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onAvailable_0_31_600156c = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onLost_0_31_600156d = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_uncaughtException_0_32_6002226 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onBind_0_33_6001a7b = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onStartCommand_0_33_6001a7c = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onCreate_0_34_60019d4 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onResume_0_34_60019d5 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPause_0_34_60019d6 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onPictureInPictureModeChanged_0_34_60019d7 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onStop_0_34_60019d8 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onTrimMemory_0_34_60019d9 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDestroy_0_34_60019da = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onWindowFocusChanged_0_34_60019db = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onConfigurationChanged_0_34_60019dc = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onBackPressed_0_34_60019dd = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onKeyDown_0_34_60019de = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onKeyUp_0_34_60019df = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onKeyLongPress_0_34_60019e0 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSurfaceTextureAvailable_0_35_6001158 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSurfaceTextureDestroyed_0_35_6001159 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSurfaceTextureSizeChanged_0_35_600115a = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSurfaceTextureUpdated_0_35_600115b = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDown_0_36_6000d1e = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onScroll_0_36_6000d1f = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onLongPress_0_36_6000d20 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onViewAttachedToWindow_0_37_6000bbc = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onViewDetachedFromWindow_0_37_6000bbd = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onClick_0_38_60007b6 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_updateDrawState_0_38_60007b7 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getCount_0_39_600048e = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getItem_0_39_600048f = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getItemId_0_39_6000490 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getView_0_39_6000491 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onGlobalLayout_0_40_6000c6a = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_draw_0_41_60016f9 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_setAlpha_0_41_60016fa = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_setColorFilter_0_41_60016fb = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_getOpacity_0_41_60016fc = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onMeasure_0_42_6000ba4 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onLayout_0_43_60011e0 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onDraw_0_42_6000ba5 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onSingleTapConfirmed_0_36_6000d21 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_onFling_0_36_6000d22 = internal dso_local unnamed_addr global ptr null, align 8
@native_cb_activate_0_44_6002393 = internal dso_local unnamed_addr global ptr null, align 8

; Functions

; Function attributes: memory(write, argmem: none, inaccessiblemem: none) "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" nofree norecurse nosync nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.mm.45)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_checkClientTrusted_0_0_60002ee, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 0, i32 noundef 100664046, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_checkClientTrusted_0_0_60002ee)
	%cb2 = load ptr, ptr @native_cb_checkClientTrusted_0_0_60002ee, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_checkServerTrusted_0_0_60002ef, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 0, i32 noundef 100664047, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_checkServerTrusted_0_0_60002ef)
	%cb2 = load ptr, ptr @native_cb_checkServerTrusted_0_0_60002ef, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getAcceptedIssuers_0_0_60002f0, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 0, i32 noundef 100664048, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getAcceptedIssuers_0_0_60002f0)
	%cb2 = load ptr, ptr @native_cb_getAcceptedIssuers_0_0_60002f0, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getApplicationBufferSize_0_1_60002a0, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663968, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getApplicationBufferSize_0_1_60002a0)
	%cb2 = load ptr, ptr @native_cb_getApplicationBufferSize_0_1_60002a0, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getCipherSuite_0_1_60002a1, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663969, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getCipherSuite_0_1_60002a1)
	%cb2 = load ptr, ptr @native_cb_getCipherSuite_0_1_60002a1, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getCreationTime_0_1_60002a2, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663970, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getCreationTime_0_1_60002a2)
	%cb2 = load ptr, ptr @native_cb_getCreationTime_0_1_60002a2, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_isValid_0_1_60002a3, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663971, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_isValid_0_1_60002a3)
	%cb2 = load ptr, ptr @native_cb_isValid_0_1_60002a3, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getLastAccessedTime_0_1_60002a4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663972, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getLastAccessedTime_0_1_60002a4)
	%cb2 = load ptr, ptr @native_cb_getLastAccessedTime_0_1_60002a4, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getLocalPrincipal_0_1_60002a5, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663973, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getLocalPrincipal_0_1_60002a5)
	%cb2 = load ptr, ptr @native_cb_getLocalPrincipal_0_1_60002a5, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getPacketBufferSize_0_1_60002a6, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663974, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getPacketBufferSize_0_1_60002a6)
	%cb2 = load ptr, ptr @native_cb_getPacketBufferSize_0_1_60002a6, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getPeerHost_0_1_60002a7, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663975, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getPeerHost_0_1_60002a7)
	%cb2 = load ptr, ptr @native_cb_getPeerHost_0_1_60002a7, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getPeerPort_0_1_60002a8, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663976, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getPeerPort_0_1_60002a8)
	%cb2 = load ptr, ptr @native_cb_getPeerPort_0_1_60002a8, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getPeerPrincipal_0_1_60002a9, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663977, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getPeerPrincipal_0_1_60002a9)
	%cb2 = load ptr, ptr @native_cb_getPeerPrincipal_0_1_60002a9, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getProtocol_0_1_60002aa, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663978, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getProtocol_0_1_60002aa)
	%cb2 = load ptr, ptr @native_cb_getProtocol_0_1_60002aa, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getSessionContext_0_1_60002ab, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663979, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getSessionContext_0_1_60002ab)
	%cb2 = load ptr, ptr @native_cb_getSessionContext_0_1_60002ab, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getId_0_1_60002ac, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663980, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getId_0_1_60002ac)
	%cb2 = load ptr, ptr @native_cb_getId_0_1_60002ac, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getLocalCertificates_0_1_60002ad, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663981, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getLocalCertificates_0_1_60002ad)
	%cb2 = load ptr, ptr @native_cb_getLocalCertificates_0_1_60002ad, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getPeerCertificateChain_0_1_60002ae, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663982, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getPeerCertificateChain_0_1_60002ae)
	%cb2 = load ptr, ptr @native_cb_getPeerCertificateChain_0_1_60002ae, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getPeerCertificates_0_1_60002af, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663983, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getPeerCertificates_0_1_60002af)
	%cb2 = load ptr, ptr @native_cb_getPeerCertificates_0_1_60002af, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getValue_0_1_60002b0, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663984, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getValue_0_1_60002b0)
	%cb2 = load ptr, ptr @native_cb_getValue_0_1_60002b0, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_getValueNames_0_1_60002b1, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663985, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getValueNames_0_1_60002b1)
	%cb2 = load ptr, ptr @native_cb_getValueNames_0_1_60002b1, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_invalidate_0_1_60002b2, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663986, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_invalidate_0_1_60002b2)
	%cb2 = load ptr, ptr @native_cb_invalidate_0_1_60002b2, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_putValue_0_1_60002b3, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663987, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_putValue_0_1_60002b3)
	%cb2 = load ptr, ptr @native_cb_putValue_0_1_60002b3, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_removeValue_0_1_60002b4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 1, i32 noundef 100663988, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_removeValue_0_1_60002b4)
	%cb2 = load ptr, ptr @native_cb_removeValue_0_1_60002b4, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_verify_0_2_6000250, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 2, i32 noundef 100663888, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_verify_0_2_6000250)
	%cb2 = load ptr, ptr @native_cb_verify_0_2_6000250, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onItemClick_0_3_60003e5, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 3, i32 noundef 100664293, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onItemClick_0_3_60003e5)
	%cb2 = load ptr, ptr @native_cb_onItemClick_0_3_60003e5, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i32 noundef %2, i64 noundef %3)
	ret void
}

; Method: System.SByte Android.Widget.AdapterView/IOnItemLongClickListenerInvoker::n_OnItemLongClick_Landroid_widget_AdapterView_Landroid_view_View_IJ_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int64)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Widget.AdapterView/IOnItemLongClickListener::OnItemLongClick(Android.Widget.AdapterView,Android.Views.View,System.Int32,System.Int64)
; Implemented: System.Boolean Android.Widget.AdapterView/IOnItemLongClickListener::OnItemLongClick(Android.Widget.AdapterView,Android.Views.View,System.Int32,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_mono_android_widget_AdapterView_1OnItemLongClickListenerImplementor_n_1onItemLongClick(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i32 noundef %2, i64 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onItemLongClick_0_4_60003f9, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 4, i32 noundef 100664313, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onItemLongClick_0_4_60003f9)
	%cb2 = load ptr, ptr @native_cb_onItemLongClick_0_4_60003f9, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	%5 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i32 noundef %2, i64 noundef %3)
	ret i1 %5
}

; Method: System.Void Android.Text.ITextWatcherInvoker::n_AfterTextChanged_Landroid_text_Editable__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Text.ITextWatcher::AfterTextChanged(Android.Text.IEditable)
; Implemented: System.Void Android.Text.ITextWatcher::AfterTextChanged(Android.Text.IEditable)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_text_TextWatcherImplementor_n_1afterTextChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_afterTextChanged_0_5_60006cb, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 5, i32 noundef 100665035, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_afterTextChanged_0_5_60006cb)
	%cb2 = load ptr, ptr @native_cb_afterTextChanged_0_5_60006cb, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void Android.Text.ITextWatcherInvoker::n_BeforeTextChanged_Ljava_lang_CharSequence_III_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Text.ITextWatcher::BeforeTextChanged(Java.Lang.ICharSequence,System.Int32,System.Int32,System.Int32)
; Implemented: System.Void Android.Text.ITextWatcher::BeforeTextChanged(Java.Lang.ICharSequence,System.Int32,System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_text_TextWatcherImplementor_n_1beforeTextChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_beforeTextChanged_0_5_60006cc, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 5, i32 noundef 100665036, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_beforeTextChanged_0_5_60006cc)
	%cb2 = load ptr, ptr @native_cb_beforeTextChanged_0_5_60006cc, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3)
	ret void
}

; Method: System.Void Android.Text.ITextWatcherInvoker::n_OnTextChanged_Ljava_lang_CharSequence_III_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Text.ITextWatcher::OnTextChanged(Java.Lang.ICharSequence,System.Int32,System.Int32,System.Int32)
; Implemented: System.Void Android.Text.ITextWatcher::OnTextChanged(Java.Lang.ICharSequence,System.Int32,System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_text_TextWatcherImplementor_n_1onTextChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTextChanged_0_5_60006cd, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 5, i32 noundef 100665037, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTextChanged_0_5_60006cd)
	%cb2 = load ptr, ptr @native_cb_onTextChanged_0_5_60006cd, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3)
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
	%cb1 = load ptr, ptr @native_cb_onClick_0_6_6000bc9, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 6, i32 noundef 100666313, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onClick_0_6_6000bc9)
	%cb2 = load ptr, ptr @native_cb_onClick_0_6_6000bc9, align 8, !tbaa !3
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
define void @Java_mono_android_view_View_1OnFocusChangeListenerImplementor_n_1onFocusChange(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onFocusChange_0_7_6000bdb, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 7, i32 noundef 100666331, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onFocusChange_0_7_6000bdb)
	%cb2 = load ptr, ptr @native_cb_onFocusChange_0_7_6000bdb, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1)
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
	%cb1 = load ptr, ptr @native_cb_onLayoutChange_0_8_6000bef, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %9
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 8, i32 noundef 100666351, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLayoutChange_0_8_6000bef)
	%cb2 = load ptr, ptr @native_cb_onLayoutChange_0_8_6000bef, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onLongClick_0_9_6000c06, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 9, i32 noundef 100666374, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLongClick_0_9_6000c06)
	%cb2 = load ptr, ptr @native_cb_onLongClick_0_9_6000c06, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onLongClickUseDefaultHapticFeedback_0_10_6000bfb, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 10, i32 noundef 100666363, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLongClickUseDefaultHapticFeedback_0_10_6000bfb)
	%cb2 = load ptr, ptr @native_cb_onLongClickUseDefaultHapticFeedback_0_10_6000bfb, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	%2 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret i1 %2
}

; Method: System.SByte Android.Views.View/IOnTouchListenerInvoker::n_OnTouch_Landroid_view_View_Landroid_view_MotionEvent__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.View/IOnTouchListener::OnTouch(Android.Views.View,Android.Views.MotionEvent)
; Implemented: System.Boolean Android.Views.View/IOnTouchListener::OnTouch(Android.Views.View,Android.Views.MotionEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_mono_android_view_View_1OnTouchListenerImplementor_n_1onTouch__Landroid_view_View_2Landroid_view_MotionEvent_2(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTouch_0_11_6000c1d, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 11, i32 noundef 100666397, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTouch_0_11_6000c1d)
	%cb2 = load ptr, ptr @native_cb_onTouch_0_11_6000c1d, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	%3 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret i1 %3
}

; Method: System.SByte Android.Views.View/IOnTouchListenerInvoker::n_OnTouch_Landroid_view_View_Landroid_view_MotionEvent__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.View/IOnTouchListener::OnTouch(Android.Views.View,Android.Views.MotionEvent)
; Implemented: System.Boolean Android.Views.View/IOnTouchListener::OnTouch(Android.Views.View,Android.Views.MotionEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_1SortDragTouchListener_n_1onTouch__Landroid_view_View_2Landroid_view_MotionEvent_2(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTouch_0_11_6000c1d, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 11, i32 noundef 100666397, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTouch_0_11_6000c1d)
	%cb2 = load ptr, ptr @native_cb_onTouch_0_11_6000c1d, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	%3 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret i1 %3
}

; Method: System.SByte Android.Views.View/IOnTouchListenerInvoker::n_OnTouch_Landroid_view_View_Landroid_view_MotionEvent__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.View/IOnTouchListener::OnTouch(Android.Views.View,Android.Views.MotionEvent)
; Implemented: System.Boolean Android.Views.View/IOnTouchListener::OnTouch(Android.Views.View,Android.Views.MotionEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_1TabSwipeTouchListener_n_1onTouch__Landroid_view_View_2Landroid_view_MotionEvent_2(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTouch_0_11_6000c1d, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 11, i32 noundef 100666397, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTouch_0_11_6000c1d)
	%cb2 = load ptr, ptr @native_cb_onTouch_0_11_6000c1d, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	%3 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret i1 %3
}

; Method: System.Void Java.IO.InputStream::n_Close_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Java.IO.InputStream::Close()
; Implemented: System.Void Android.Runtime.InputStreamAdapter::Close()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_runtime_InputStreamAdapter_n_1close(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_close_0_12_6001c9e, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 12, i32 noundef 100670622, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_close_0_12_6001c9e)
	%cb2 = load ptr, ptr @native_cb_close_0_12_6001c9e, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_read_0_12_6001c9f, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 12, i32 noundef 100670623, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_read_0_12_6001c9f)
	%cb2 = load ptr, ptr @native_cb_read_0_12_6001c9f, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_read_0_12_6001ca0, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 12, i32 noundef 100670624, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_read_0_12_6001ca0)
	%cb2 = load ptr, ptr @native_cb_read_0_12_6001ca0, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_read_0_12_6001ca1, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 12, i32 noundef 100670625, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_read_0_12_6001ca1)
	%cb2 = load ptr, ptr @native_cb_read_0_12_6001ca1, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_equals_0_13_60021d4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 13, i32 noundef 100671956, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_equals_0_13_60021d4)
	%cb2 = load ptr, ptr @native_cb_equals_0_13_60021d4, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_hashCode_0_13_60021d5, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 13, i32 noundef 100671957, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_hashCode_0_13_60021d5)
	%cb2 = load ptr, ptr @native_cb_hashCode_0_13_60021d5, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_toString_0_13_60021d6, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 13, i32 noundef 100671958, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_toString_0_13_60021d6)
	%cb2 = load ptr, ptr @native_cb_toString_0_13_60021d6, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_close_0_14_6001ccd, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 14, i32 noundef 100670669, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_close_0_14_6001ccd)
	%cb2 = load ptr, ptr @native_cb_close_0_14_6001ccd, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_flush_0_14_6001cce, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 14, i32 noundef 100670670, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_flush_0_14_6001cce)
	%cb2 = load ptr, ptr @native_cb_flush_0_14_6001cce, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_write_0_14_6001ccf, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 14, i32 noundef 100670671, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_write_0_14_6001ccf)
	%cb2 = load ptr, ptr @native_cb_write_0_14_6001ccf, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_write_0_14_6001cd0, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 14, i32 noundef 100670672, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_write_0_14_6001cd0)
	%cb2 = load ptr, ptr @native_cb_write_0_14_6001cd0, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_write_0_14_6001cd1, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 14, i32 noundef 100670673, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_write_0_14_6001cd1)
	%cb2 = load ptr, ptr @native_cb_write_0_14_6001cd1, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_run_0_15_60022c2, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 15, i32 noundef 100672194, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_run_0_15_60022c2)
	%cb2 = load ptr, ptr @native_cb_run_0_15_60022c2, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_run_0_15_60022c2, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 15, i32 noundef 100672194, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_run_0_15_60022c2)
	%cb2 = load ptr, ptr @native_cb_run_0_15_60022c2, align 8, !tbaa !3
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
define void @Java_mono_androidx_media3_datasource_TransferListenerImplementor_n_1onBytesTransferred(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef %2, i32 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onBytesTransferred_1_16_600011c, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 9, i32 noundef 16, i32 noundef 100663580, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onBytesTransferred_1_16_600011c)
	%cb2 = load ptr, ptr @native_cb_onBytesTransferred_1_16_600011c, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef %2, i32 noundef %3)
	ret void
}

; Method: System.Void AndroidX.Media3.DataSource.ITransferListenerInvoker::n_OnTransferEnd_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.DataSource.ITransferListener::OnTransferEnd(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean)
; Implemented: System.Void AndroidX.Media3.DataSource.ITransferListener::OnTransferEnd(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_datasource_TransferListenerImplementor_n_1onTransferEnd(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTransferEnd_1_16_600011d, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 9, i32 noundef 16, i32 noundef 100663581, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTransferEnd_1_16_600011d)
	%cb2 = load ptr, ptr @native_cb_onTransferEnd_1_16_600011d, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.DataSource.ITransferListenerInvoker::n_OnTransferInitializing_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.DataSource.ITransferListener::OnTransferInitializing(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean)
; Implemented: System.Void AndroidX.Media3.DataSource.ITransferListener::OnTransferInitializing(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_datasource_TransferListenerImplementor_n_1onTransferInitializing(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTransferInitializing_1_16_600011e, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 9, i32 noundef 16, i32 noundef 100663582, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTransferInitializing_1_16_600011e)
	%cb2 = load ptr, ptr @native_cb_onTransferInitializing_1_16_600011e, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.DataSource.ITransferListenerInvoker::n_OnTransferStart_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.DataSource.ITransferListener::OnTransferStart(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean)
; Implemented: System.Void AndroidX.Media3.DataSource.ITransferListener::OnTransferStart(AndroidX.Media3.DataSource.IDataSource,AndroidX.Media3.DataSource.DataSpec,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_datasource_TransferListenerImplementor_n_1onTransferStart(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTransferStart_1_16_600011f, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 9, i32 noundef 16, i32 noundef 100663583, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTransferStart_1_16_600011f)
	%cb2 = load ptr, ptr @native_cb_onTransferStart_1_16_600011f, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, i1 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListenerInvoker::n_OnPositionDiscontinuity_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnPositionDiscontinuity()
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnPositionDiscontinuity()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_exoplayer_audio_AudioSink_1ListenerImplementor_n_1onPositionDiscontinuity(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPositionDiscontinuity_2_17_60012d8, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 17, i32 noundef 100668120, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPositionDiscontinuity_2_17_60012d8)
	%cb2 = load ptr, ptr @native_cb_onPositionDiscontinuity_2_17_60012d8, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListenerInvoker::n_OnSkipSilenceEnabledChanged_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnSkipSilenceEnabledChanged(System.Boolean)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnSkipSilenceEnabledChanged(System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_exoplayer_audio_AudioSink_1ListenerImplementor_n_1onSkipSilenceEnabledChanged(ptr noundef %env, ptr noundef %klass, i1 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSkipSilenceEnabledChanged_2_17_60012d9, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 17, i32 noundef 100668121, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSkipSilenceEnabledChanged_2_17_60012d9)
	%cb2 = load ptr, ptr @native_cb_onSkipSilenceEnabledChanged_2_17_60012d9, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListenerInvoker::n_OnUnderrun_IJJ_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32,System.Int64,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnUnderrun(System.Int32,System.Int64,System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnUnderrun(System.Int32,System.Int64,System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_exoplayer_audio_AudioSink_1ListenerImplementor_n_1onUnderrun(ptr noundef %env, ptr noundef %klass, i32 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onUnderrun_2_17_60012da, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 17, i32 noundef 100668122, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onUnderrun_2_17_60012da)
	%cb2 = load ptr, ptr @native_cb_onUnderrun_2_17_60012da, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %0, i64 noundef %1, i64 noundef %2)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::n_OnAudioCapabilitiesChanged_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnAudioCapabilitiesChanged()
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnAudioCapabilitiesChanged()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_exoplayer_audio_AudioSink_1ListenerImplementor_n_1onAudioCapabilitiesChanged(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioCapabilitiesChanged_2_18_60012c0, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 18, i32 noundef 100668096, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioCapabilitiesChanged_2_18_60012c0)
	%cb2 = load ptr, ptr @native_cb_onAudioCapabilitiesChanged_2_18_60012c0, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::n_OnAudioSessionIdChanged_I_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnAudioSessionIdChanged(System.Int32)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnAudioSessionIdChanged(System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_exoplayer_audio_AudioSink_1ListenerImplementor_n_1onAudioSessionIdChanged(ptr noundef %env, ptr noundef %klass, i32 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioSessionIdChanged_2_18_60012c1, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 18, i32 noundef 100668097, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioSessionIdChanged_2_18_60012c1)
	%cb2 = load ptr, ptr @native_cb_onAudioSessionIdChanged_2_18_60012c1, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::n_OnAudioSinkError_Ljava_lang_Exception__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnAudioSinkError(Java.Lang.Exception)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnAudioSinkError(Java.Lang.Exception)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_exoplayer_audio_AudioSink_1ListenerImplementor_n_1onAudioSinkError(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioSinkError_2_18_60012c2, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 18, i32 noundef 100668098, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioSinkError_2_18_60012c2)
	%cb2 = load ptr, ptr @native_cb_onAudioSinkError_2_18_60012c2, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::n_OnAudioTrackInitialized_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnAudioTrackInitialized(AndroidX.Media3.ExoPlayer.Audio.AudioSinkAudioTrackConfig)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnAudioTrackInitialized(AndroidX.Media3.ExoPlayer.Audio.AudioSinkAudioTrackConfig)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_exoplayer_audio_AudioSink_1ListenerImplementor_n_1onAudioTrackInitialized(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioTrackInitialized_2_18_60012c3, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 18, i32 noundef 100668099, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioTrackInitialized_2_18_60012c3)
	%cb2 = load ptr, ptr @native_cb_onAudioTrackInitialized_2_18_60012c3, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::n_OnAudioTrackReleased_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnAudioTrackReleased(AndroidX.Media3.ExoPlayer.Audio.AudioSinkAudioTrackConfig)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnAudioTrackReleased(AndroidX.Media3.ExoPlayer.Audio.AudioSinkAudioTrackConfig)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_exoplayer_audio_AudioSink_1ListenerImplementor_n_1onAudioTrackReleased(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioTrackReleased_2_18_60012c4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 18, i32 noundef 100668100, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioTrackReleased_2_18_60012c4)
	%cb2 = load ptr, ptr @native_cb_onAudioTrackReleased_2_18_60012c4, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::n_OnOffloadBufferEmptying_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnOffloadBufferEmptying()
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnOffloadBufferEmptying()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_exoplayer_audio_AudioSink_1ListenerImplementor_n_1onOffloadBufferEmptying(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onOffloadBufferEmptying_2_18_60012c5, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 18, i32 noundef 100668101, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onOffloadBufferEmptying_2_18_60012c5)
	%cb2 = load ptr, ptr @native_cb_onOffloadBufferEmptying_2_18_60012c5, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::n_OnOffloadBufferFull_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnOffloadBufferFull()
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnOffloadBufferFull()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_exoplayer_audio_AudioSink_1ListenerImplementor_n_1onOffloadBufferFull(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onOffloadBufferFull_2_18_60012c6, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 18, i32 noundef 100668102, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onOffloadBufferFull_2_18_60012c6)
	%cb2 = load ptr, ptr @native_cb_onOffloadBufferFull_2_18_60012c6, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::n_OnPositionAdvancing_J_mm_wrapper(System.IntPtr,System.IntPtr,System.Int64)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnPositionAdvancing(System.Int64)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnPositionAdvancing(System.Int64)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_exoplayer_audio_AudioSink_1ListenerImplementor_n_1onPositionAdvancing(ptr noundef %env, ptr noundef %klass, i64 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPositionAdvancing_2_18_60012c7, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 18, i32 noundef 100668103, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPositionAdvancing_2_18_60012c7)
	%cb2 = load ptr, ptr @native_cb_onPositionAdvancing_2_18_60012c7, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i64 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::n_OnSilenceSkipped_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnSilenceSkipped()
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener::OnSilenceSkipped()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_androidx_media3_exoplayer_audio_AudioSink_1ListenerImplementor_n_1onSilenceSkipped(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSilenceSkipped_2_18_60012c8, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 18, i32 noundef 100668104, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSilenceSkipped_2_18_60012c8)
	%cb2 = load ptr, ptr @native_cb_onSilenceSkipped_2_18_60012c8, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.IntPtr AndroidX.Media3.Common.Audio.BaseAudioProcessor::n_OnConfigure_Landroidx_media3_common_audio_AudioProcessor_AudioFormat__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: AndroidX.Media3.Common.Audio.AudioProcessorAudioFormat AndroidX.Media3.Common.Audio.BaseAudioProcessor::OnConfigure(AndroidX.Media3.Common.Audio.AudioProcessorAudioFormat)
; Implemented: AndroidX.Media3.Common.Audio.AudioProcessorAudioFormat TaoAi.TaoAiAudioProcessor::OnConfigure(AndroidX.Media3.Common.Audio.AudioProcessorAudioFormat)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_crc64de3e662c59a81309_TaoAiAudioProcessor_n_1onConfigure__Landroidx_media3_common_audio_AudioProcessor_00024AudioFormat_2(ptr noundef %env, ptr noundef %klass, ptr noundef %inputAudioFormat) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onConfigure_3_19_6000b57, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 19, i32 noundef 100666199, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onConfigure_3_19_6000b57)
	%cb2 = load ptr, ptr @native_cb_onConfigure_3_19_6000b57, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %inputAudioFormat)
	ret ptr %1
}

; Method: System.IntPtr AndroidX.Media3.Common.Audio.BaseAudioProcessor::n_OnConfigure_Landroidx_media3_common_audio_AudioProcessor_AudioFormat__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: AndroidX.Media3.Common.Audio.AudioProcessorAudioFormat AndroidX.Media3.Common.Audio.BaseAudioProcessor::OnConfigure(AndroidX.Media3.Common.Audio.AudioProcessorAudioFormat)
; Implemented: AndroidX.Media3.Common.Audio.AudioProcessorAudioFormat TaoLive.Kernel.Android.ExoPlayerKernel/AudioGateProcessor::OnConfigure(AndroidX.Media3.Common.Audio.AudioProcessorAudioFormat)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1AudioGateProcessor_n_1onConfigure__Landroidx_media3_common_audio_AudioProcessor_00024AudioFormat_2(ptr noundef %env, ptr noundef %klass, ptr noundef %inputAudioFormat) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onConfigure_3_19_6000b57, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 19, i32 noundef 100666199, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onConfigure_3_19_6000b57)
	%cb2 = load ptr, ptr @native_cb_onConfigure_3_19_6000b57, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %inputAudioFormat)
	ret ptr %1
}

; Method: System.Void AndroidX.Media3.Common.Audio.BaseAudioProcessor::n_QueueInput_Ljava_nio_ByteBuffer__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.Audio.BaseAudioProcessor::QueueInput(Java.Nio.ByteBuffer)
; Implemented: System.Void TaoAi.TaoAiAudioProcessor::QueueInput(Java.Nio.ByteBuffer)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64de3e662c59a81309_TaoAiAudioProcessor_n_1queueInput__Ljava_nio_ByteBuffer_2(ptr noundef %env, ptr noundef %klass, ptr noundef %input) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_queueInput_3_19_6000b58, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 19, i32 noundef 100666200, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_queueInput_3_19_6000b58)
	%cb2 = load ptr, ptr @native_cb_queueInput_3_19_6000b58, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %input)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.Audio.BaseAudioProcessor::n_QueueInput_Ljava_nio_ByteBuffer__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.Audio.BaseAudioProcessor::QueueInput(Java.Nio.ByteBuffer)
; Implemented: System.Void TaoLive.Kernel.Android.ExoPlayerKernel/AudioGateProcessor::QueueInput(Java.Nio.ByteBuffer)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1AudioGateProcessor_n_1queueInput__Ljava_nio_ByteBuffer_2(ptr noundef %env, ptr noundef %klass, ptr noundef %input) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_queueInput_3_19_6000b58, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 19, i32 noundef 100666200, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_queueInput_3_19_6000b58)
	%cb2 = load ptr, ptr @native_cb_queueInput_3_19_6000b58, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %input)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.Audio.BaseAudioProcessor::n_OnQueueEndOfStream_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.Audio.BaseAudioProcessor::OnQueueEndOfStream()
; Implemented: System.Void TaoAi.TaoAiAudioProcessor::OnQueueEndOfStream()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64de3e662c59a81309_TaoAiAudioProcessor_n_1onQueueEndOfStream(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onQueueEndOfStream_3_19_6000b59, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 19, i32 noundef 100666201, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onQueueEndOfStream_3_19_6000b59)
	%cb2 = load ptr, ptr @native_cb_onQueueEndOfStream_3_19_6000b59, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.Audio.BaseAudioProcessor::n_OnFlush_Landroidx_media3_common_audio_AudioProcessor_StreamMetadata__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.Audio.BaseAudioProcessor::OnFlush(AndroidX.Media3.Common.Audio.AudioProcessorStreamMetadata)
; Implemented: System.Void TaoAi.TaoAiAudioProcessor::OnFlush(AndroidX.Media3.Common.Audio.AudioProcessorStreamMetadata)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64de3e662c59a81309_TaoAiAudioProcessor_n_1onFlush(ptr noundef %env, ptr noundef %klass, ptr noundef %streamMetadata) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onFlush_3_19_6000b5a, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 19, i32 noundef 100666202, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onFlush_3_19_6000b5a)
	%cb2 = load ptr, ptr @native_cb_onFlush_3_19_6000b5a, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %streamMetadata)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.Audio.BaseAudioProcessor::n_OnReset_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.Audio.BaseAudioProcessor::OnReset()
; Implemented: System.Void TaoAi.TaoAiAudioProcessor::OnReset()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64de3e662c59a81309_TaoAiAudioProcessor_n_1onReset(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onReset_3_19_6000b5b, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 19, i32 noundef 100666203, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onReset_3_19_6000b5b)
	%cb2 = load ptr, ptr @native_cb_onReset_3_19_6000b5b, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void Android.Graphics.SurfaceTexture/IOnFrameAvailableListenerInvoker::n_OnFrameAvailable_Landroid_graphics_SurfaceTexture__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Graphics.SurfaceTexture/IOnFrameAvailableListener::OnFrameAvailable(Android.Graphics.SurfaceTexture)
; Implemented: System.Void Android.Graphics.SurfaceTexture/IOnFrameAvailableListener::OnFrameAvailable(Android.Graphics.SurfaceTexture)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc6408f0b57705c448da_AuraVideoPipeline_1FrameListener_n_1onFrameAvailable(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onFrameAvailable_0_20_60016e2, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 20, i32 noundef 100669154, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onFrameAvailable_0_20_60016e2)
	%cb2 = load ptr, ptr @native_cb_onFrameAvailable_0_20_60016e2, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.IntPtr AndroidX.Media3.ExoPlayer.DefaultRenderersFactory::n_BuildAudioSink_Landroid_content_Context_ZZ_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.SByte,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: AndroidX.Media3.ExoPlayer.Audio.IAudioSink AndroidX.Media3.ExoPlayer.DefaultRenderersFactory::BuildAudioSink(Android.Content.Context,System.Boolean,System.Boolean)
; Implemented: AndroidX.Media3.ExoPlayer.Audio.IAudioSink TaoLive.Kernel.Android.ExoPlayerKernel/AuraRenderersFactory::BuildAudioSink(Android.Content.Context,System.Boolean,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1AuraRenderersFactory_n_1buildAudioSink(ptr noundef %env, ptr noundef %klass, ptr noundef %context, i1 noundef %enableFloatOutput, i1 noundef %enableAudioTrackPlaybackParams) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_buildAudioSink_2_21_6000412, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 21, i32 noundef 100664338, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_buildAudioSink_2_21_6000412)
	%cb2 = load ptr, ptr @native_cb_buildAudioSink_2_21_6000412, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %context, i1 noundef %enableFloatOutput, i1 noundef %enableAudioTrackPlaybackParams)
	ret ptr %1
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnAudioAttributesChanged_Landroidx_media3_common_AudioAttributes__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnAudioAttributesChanged(AndroidX.Media3.Common.AudioAttributes)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnAudioAttributesChanged(AndroidX.Media3.Common.AudioAttributes)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onAudioAttributesChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAudioAttributesChanged_3_22_60002f8, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664056, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioAttributesChanged_3_22_60002f8)
	%cb2 = load ptr, ptr @native_cb_onAudioAttributesChanged_3_22_60002f8, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioSessionIdChanged_3_22_60002f9, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664057, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioSessionIdChanged_3_22_60002f9)
	%cb2 = load ptr, ptr @native_cb_onAudioSessionIdChanged_3_22_60002f9, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAvailableCommandsChanged_3_22_60002fa, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664058, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAvailableCommandsChanged_3_22_60002fa)
	%cb2 = load ptr, ptr @native_cb_onAvailableCommandsChanged_3_22_60002fa, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onCues_3_22_60002fb, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664059, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onCues_3_22_60002fb)
	%cb2 = load ptr, ptr @native_cb_onCues_3_22_60002fb, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onCues_3_22_60002fc, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664060, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onCues_3_22_60002fc)
	%cb2 = load ptr, ptr @native_cb_onCues_3_22_60002fc, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onDeviceInfoChanged_3_22_60002fd, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664061, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDeviceInfoChanged_3_22_60002fd)
	%cb2 = load ptr, ptr @native_cb_onDeviceInfoChanged_3_22_60002fd, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onDeviceVolumeChanged(ptr noundef %env, ptr noundef %klass, i32 noundef %0, i1 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDeviceVolumeChanged_3_22_60002fe, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664062, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDeviceVolumeChanged_3_22_60002fe)
	%cb2 = load ptr, ptr @native_cb_onDeviceVolumeChanged_3_22_60002fe, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %0, i1 noundef %1)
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
	%cb1 = load ptr, ptr @native_cb_onEvents_3_22_60002ff, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664063, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onEvents_3_22_60002ff)
	%cb2 = load ptr, ptr @native_cb_onEvents_3_22_60002ff, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onIsLoadingChanged(ptr noundef %env, ptr noundef %klass, i1 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onIsLoadingChanged_3_22_6000300, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664064, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onIsLoadingChanged_3_22_6000300)
	%cb2 = load ptr, ptr @native_cb_onIsLoadingChanged_3_22_6000300, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnIsPlayingChanged_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnIsPlayingChanged(System.Boolean)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnIsPlayingChanged(System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onIsPlayingChanged(ptr noundef %env, ptr noundef %klass, i1 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onIsPlayingChanged_3_22_6000301, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664065, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onIsPlayingChanged_3_22_6000301)
	%cb2 = load ptr, ptr @native_cb_onIsPlayingChanged_3_22_6000301, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnLoadingChanged_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnLoadingChanged(System.Boolean)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnLoadingChanged(System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onLoadingChanged(ptr noundef %env, ptr noundef %klass, i1 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLoadingChanged_3_22_6000302, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664066, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLoadingChanged_3_22_6000302)
	%cb2 = load ptr, ptr @native_cb_onLoadingChanged_3_22_6000302, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef %0)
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
	%cb1 = load ptr, ptr @native_cb_onMaxSeekToPreviousPositionChanged_3_22_6000303, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664067, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMaxSeekToPreviousPositionChanged_3_22_6000303)
	%cb2 = load ptr, ptr @native_cb_onMaxSeekToPreviousPositionChanged_3_22_6000303, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onMediaItemTransition_3_22_6000304, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664068, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMediaItemTransition_3_22_6000304)
	%cb2 = load ptr, ptr @native_cb_onMediaItemTransition_3_22_6000304, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onMediaMetadataChanged_3_22_6000305, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664069, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMediaMetadataChanged_3_22_6000305)
	%cb2 = load ptr, ptr @native_cb_onMediaMetadataChanged_3_22_6000305, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onMetadata_3_22_6000306, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664070, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMetadata_3_22_6000306)
	%cb2 = load ptr, ptr @native_cb_onMetadata_3_22_6000306, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onPlayWhenReadyChanged(ptr noundef %env, ptr noundef %klass, i1 noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayWhenReadyChanged_3_22_6000307, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664071, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlayWhenReadyChanged_3_22_6000307)
	%cb2 = load ptr, ptr @native_cb_onPlayWhenReadyChanged_3_22_6000307, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef %0, i32 noundef %1)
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
	%cb1 = load ptr, ptr @native_cb_onPlaybackParametersChanged_3_22_6000308, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664072, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlaybackParametersChanged_3_22_6000308)
	%cb2 = load ptr, ptr @native_cb_onPlaybackParametersChanged_3_22_6000308, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPlaybackStateChanged_3_22_6000309, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664073, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlaybackStateChanged_3_22_6000309)
	%cb2 = load ptr, ptr @native_cb_onPlaybackStateChanged_3_22_6000309, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPlaybackSuppressionReasonChanged_3_22_600030a, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664074, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlaybackSuppressionReasonChanged_3_22_600030a)
	%cb2 = load ptr, ptr @native_cb_onPlaybackSuppressionReasonChanged_3_22_600030a, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPlayerError_3_22_600030b, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664075, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlayerError_3_22_600030b)
	%cb2 = load ptr, ptr @native_cb_onPlayerError_3_22_600030b, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPlayerErrorChanged_3_22_600030c, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664076, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlayerErrorChanged_3_22_600030c)
	%cb2 = load ptr, ptr @native_cb_onPlayerErrorChanged_3_22_600030c, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onPlayerStateChanged(ptr noundef %env, ptr noundef %klass, i1 noundef %0, i32 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayerStateChanged_3_22_600030d, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664077, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlayerStateChanged_3_22_600030d)
	%cb2 = load ptr, ptr @native_cb_onPlayerStateChanged_3_22_600030d, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef %0, i32 noundef %1)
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
	%cb1 = load ptr, ptr @native_cb_onPlaylistMetadataChanged_3_22_600030e, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664078, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlaylistMetadataChanged_3_22_600030e)
	%cb2 = load ptr, ptr @native_cb_onPlaylistMetadataChanged_3_22_600030e, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPositionDiscontinuity_3_22_600030f, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664079, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPositionDiscontinuity_3_22_600030f)
	%cb2 = load ptr, ptr @native_cb_onPositionDiscontinuity_3_22_600030f, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onRenderedFirstFrame_3_22_6000310, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664080, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onRenderedFirstFrame_3_22_6000310)
	%cb2 = load ptr, ptr @native_cb_onRenderedFirstFrame_3_22_6000310, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onRepeatModeChanged_3_22_6000311, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664081, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onRepeatModeChanged_3_22_6000311)
	%cb2 = load ptr, ptr @native_cb_onRepeatModeChanged_3_22_6000311, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onSeekBackIncrementChanged_3_22_6000312, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664082, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSeekBackIncrementChanged_3_22_6000312)
	%cb2 = load ptr, ptr @native_cb_onSeekBackIncrementChanged_3_22_6000312, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onSeekForwardIncrementChanged_3_22_6000313, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664083, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSeekForwardIncrementChanged_3_22_6000313)
	%cb2 = load ptr, ptr @native_cb_onSeekForwardIncrementChanged_3_22_6000313, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onShuffleModeEnabledChanged(ptr noundef %env, ptr noundef %klass, i1 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onShuffleModeEnabledChanged_3_22_6000314, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664084, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onShuffleModeEnabledChanged_3_22_6000314)
	%cb2 = load ptr, ptr @native_cb_onShuffleModeEnabledChanged_3_22_6000314, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef %0)
	ret void
}

; Method: System.Void AndroidX.Media3.Common.IPlayerListener::n_OnSkipSilenceEnabledChanged_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.Common.IPlayerListener::OnSkipSilenceEnabledChanged(System.Boolean)
; Implemented: System.Void AndroidX.Media3.Common.IPlayerListener::OnSkipSilenceEnabledChanged(System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1Forwarder_n_1onSkipSilenceEnabledChanged(ptr noundef %env, ptr noundef %klass, i1 noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSkipSilenceEnabledChanged_3_22_6000315, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664085, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSkipSilenceEnabledChanged_3_22_6000315)
	%cb2 = load ptr, ptr @native_cb_onSkipSilenceEnabledChanged_3_22_6000315, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef %0)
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
	%cb1 = load ptr, ptr @native_cb_onSurfaceSizeChanged_3_22_6000316, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664086, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSurfaceSizeChanged_3_22_6000316)
	%cb2 = load ptr, ptr @native_cb_onSurfaceSizeChanged_3_22_6000316, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onTimelineChanged_3_22_6000317, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664087, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTimelineChanged_3_22_6000317)
	%cb2 = load ptr, ptr @native_cb_onTimelineChanged_3_22_6000317, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onTrackSelectionParametersChanged_3_22_6000318, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664088, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTrackSelectionParametersChanged_3_22_6000318)
	%cb2 = load ptr, ptr @native_cb_onTrackSelectionParametersChanged_3_22_6000318, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onTracksChanged_3_22_6000319, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664089, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTracksChanged_3_22_6000319)
	%cb2 = load ptr, ptr @native_cb_onTracksChanged_3_22_6000319, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVideoSizeChanged_3_22_600031a, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664090, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVideoSizeChanged_3_22_600031a)
	%cb2 = load ptr, ptr @native_cb_onVideoSizeChanged_3_22_600031a, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVolumeChanged_3_22_600031b, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 8, i32 noundef 22, i32 noundef 100664091, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVolumeChanged_3_22_600031b)
	%cb2 = load ptr, ptr @native_cb_onVolumeChanged_3_22_600031b, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVideoFrameAboutToBeRendered_2_23_6000c47, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 23, i32 noundef 100666439, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVideoFrameAboutToBeRendered_2_23_6000c47)
	%cb2 = load ptr, ptr @native_cb_onVideoFrameAboutToBeRendered_2_23_6000c47, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioAttributesChanged_2_24_6000bd7, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666327, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioAttributesChanged_2_24_6000bd7)
	%cb2 = load ptr, ptr @native_cb_onAudioAttributesChanged_2_24_6000bd7, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioCodecError_2_24_6000bd8, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666328, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioCodecError_2_24_6000bd8)
	%cb2 = load ptr, ptr @native_cb_onAudioCodecError_2_24_6000bd8, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioDecoderInitialized_2_24_6000bd9, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666329, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioDecoderInitialized_2_24_6000bd9)
	%cb2 = load ptr, ptr @native_cb_onAudioDecoderInitialized_2_24_6000bd9, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioDecoderInitialized_2_24_6000bda, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666330, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioDecoderInitialized_2_24_6000bda)
	%cb2 = load ptr, ptr @native_cb_onAudioDecoderInitialized_2_24_6000bda, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioDecoderReleased_2_24_6000bdb, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666331, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioDecoderReleased_2_24_6000bdb)
	%cb2 = load ptr, ptr @native_cb_onAudioDecoderReleased_2_24_6000bdb, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioDisabled_2_24_6000bdc, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666332, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioDisabled_2_24_6000bdc)
	%cb2 = load ptr, ptr @native_cb_onAudioDisabled_2_24_6000bdc, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioEnabled_2_24_6000bdd, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666333, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioEnabled_2_24_6000bdd)
	%cb2 = load ptr, ptr @native_cb_onAudioEnabled_2_24_6000bdd, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioInputFormatChanged_2_24_6000bde, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666334, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioInputFormatChanged_2_24_6000bde)
	%cb2 = load ptr, ptr @native_cb_onAudioInputFormatChanged_2_24_6000bde, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioPositionAdvancing_2_24_6000bdf, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666335, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioPositionAdvancing_2_24_6000bdf)
	%cb2 = load ptr, ptr @native_cb_onAudioPositionAdvancing_2_24_6000bdf, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioSessionIdChanged_2_24_6000be0, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666336, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioSessionIdChanged_2_24_6000be0)
	%cb2 = load ptr, ptr @native_cb_onAudioSessionIdChanged_2_24_6000be0, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioSinkError_2_24_6000be1, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666337, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioSinkError_2_24_6000be1)
	%cb2 = load ptr, ptr @native_cb_onAudioSinkError_2_24_6000be1, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioTrackInitialized_2_24_6000be2, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666338, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioTrackInitialized_2_24_6000be2)
	%cb2 = load ptr, ptr @native_cb_onAudioTrackInitialized_2_24_6000be2, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioTrackReleased_2_24_6000be3, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666339, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioTrackReleased_2_24_6000be3)
	%cb2 = load ptr, ptr @native_cb_onAudioTrackReleased_2_24_6000be3, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAudioUnderrun_2_24_6000be4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666340, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAudioUnderrun_2_24_6000be4)
	%cb2 = load ptr, ptr @native_cb_onAudioUnderrun_2_24_6000be4, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onAvailableCommandsChanged_2_24_6000be5, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666341, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAvailableCommandsChanged_2_24_6000be5)
	%cb2 = load ptr, ptr @native_cb_onAvailableCommandsChanged_2_24_6000be5, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onBandwidthEstimate_2_24_6000be6, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666342, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onBandwidthEstimate_2_24_6000be6)
	%cb2 = load ptr, ptr @native_cb_onBandwidthEstimate_2_24_6000be6, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onCues_2_24_6000be7, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666343, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onCues_2_24_6000be7)
	%cb2 = load ptr, ptr @native_cb_onCues_2_24_6000be7, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onCues_2_24_6000be8, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666344, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onCues_2_24_6000be8)
	%cb2 = load ptr, ptr @native_cb_onCues_2_24_6000be8, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onDeviceInfoChanged_2_24_6000be9, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666345, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDeviceInfoChanged_2_24_6000be9)
	%cb2 = load ptr, ptr @native_cb_onDeviceInfoChanged_2_24_6000be9, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onDeviceVolumeChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i1 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDeviceVolumeChanged_2_24_6000bea, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666346, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDeviceVolumeChanged_2_24_6000bea)
	%cb2 = load ptr, ptr @native_cb_onDeviceVolumeChanged_2_24_6000bea, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i1 noundef %2)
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
	%cb1 = load ptr, ptr @native_cb_onDownstreamFormatChanged_2_24_6000beb, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666347, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDownstreamFormatChanged_2_24_6000beb)
	%cb2 = load ptr, ptr @native_cb_onDownstreamFormatChanged_2_24_6000beb, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onDrmKeysLoaded_2_24_6000bec, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666348, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDrmKeysLoaded_2_24_6000bec)
	%cb2 = load ptr, ptr @native_cb_onDrmKeysLoaded_2_24_6000bec, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onDrmKeysLoaded_2_24_6000bed, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666349, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDrmKeysLoaded_2_24_6000bed)
	%cb2 = load ptr, ptr @native_cb_onDrmKeysLoaded_2_24_6000bed, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onDrmKeysRemoved_2_24_6000bee, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666350, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDrmKeysRemoved_2_24_6000bee)
	%cb2 = load ptr, ptr @native_cb_onDrmKeysRemoved_2_24_6000bee, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onDrmKeysRestored_2_24_6000bef, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666351, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDrmKeysRestored_2_24_6000bef)
	%cb2 = load ptr, ptr @native_cb_onDrmKeysRestored_2_24_6000bef, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onDrmSessionAcquired_2_24_6000bf0, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666352, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDrmSessionAcquired_2_24_6000bf0)
	%cb2 = load ptr, ptr @native_cb_onDrmSessionAcquired_2_24_6000bf0, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onDrmSessionAcquired_2_24_6000bf1, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666353, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDrmSessionAcquired_2_24_6000bf1)
	%cb2 = load ptr, ptr @native_cb_onDrmSessionAcquired_2_24_6000bf1, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onDrmSessionManagerError_2_24_6000bf2, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666354, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDrmSessionManagerError_2_24_6000bf2)
	%cb2 = load ptr, ptr @native_cb_onDrmSessionManagerError_2_24_6000bf2, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onDrmSessionReleased_2_24_6000bf3, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666355, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDrmSessionReleased_2_24_6000bf3)
	%cb2 = load ptr, ptr @native_cb_onDrmSessionReleased_2_24_6000bf3, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onDroppedSeeksWhileScrubbing_2_24_6000bf4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666356, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDroppedSeeksWhileScrubbing_2_24_6000bf4)
	%cb2 = load ptr, ptr @native_cb_onDroppedSeeksWhileScrubbing_2_24_6000bf4, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onDroppedVideoFrames_2_24_6000bf5, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666357, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDroppedVideoFrames_2_24_6000bf5)
	%cb2 = load ptr, ptr @native_cb_onDroppedVideoFrames_2_24_6000bf5, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onEvents_2_24_6000bf6, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666358, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onEvents_2_24_6000bf6)
	%cb2 = load ptr, ptr @native_cb_onEvents_2_24_6000bf6, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onIsLoadingChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onIsLoadingChanged_2_24_6000bf7, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666359, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onIsLoadingChanged_2_24_6000bf7)
	%cb2 = load ptr, ptr @native_cb_onIsLoadingChanged_2_24_6000bf7, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnIsPlayingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnIsPlayingChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnIsPlayingChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onIsPlayingChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onIsPlayingChanged_2_24_6000bf8, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666360, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onIsPlayingChanged_2_24_6000bf8)
	%cb2 = load ptr, ptr @native_cb_onIsPlayingChanged_2_24_6000bf8, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1)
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
	%cb1 = load ptr, ptr @native_cb_onLoadCanceled_2_24_6000bf9, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666361, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLoadCanceled_2_24_6000bf9)
	%cb2 = load ptr, ptr @native_cb_onLoadCanceled_2_24_6000bf9, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onLoadCompleted_2_24_6000bfa, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666362, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLoadCompleted_2_24_6000bfa)
	%cb2 = load ptr, ptr @native_cb_onLoadCompleted_2_24_6000bfa, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onLoadError(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, i1 noundef %4) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLoadError_2_24_6000bfb, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %5
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666363, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLoadError_2_24_6000bfb)
	%cb2 = load ptr, ptr @native_cb_onLoadError_2_24_6000bfb, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %5
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %5]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, i1 noundef %4)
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
	%cb1 = load ptr, ptr @native_cb_onLoadStarted_2_24_6000bfc, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666364, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLoadStarted_2_24_6000bfc)
	%cb2 = load ptr, ptr @native_cb_onLoadStarted_2_24_6000bfc, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onLoadingChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLoadingChanged_2_24_6000bfd, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666365, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLoadingChanged_2_24_6000bfd)
	%cb2 = load ptr, ptr @native_cb_onLoadingChanged_2_24_6000bfd, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1)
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
	%cb1 = load ptr, ptr @native_cb_onMaxSeekToPreviousPositionChanged_2_24_6000bfe, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666366, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMaxSeekToPreviousPositionChanged_2_24_6000bfe)
	%cb2 = load ptr, ptr @native_cb_onMaxSeekToPreviousPositionChanged_2_24_6000bfe, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onMediaItemTransition_2_24_6000bff, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666367, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMediaItemTransition_2_24_6000bff)
	%cb2 = load ptr, ptr @native_cb_onMediaItemTransition_2_24_6000bff, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onMediaMetadataChanged_2_24_6000c00, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666368, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMediaMetadataChanged_2_24_6000c00)
	%cb2 = load ptr, ptr @native_cb_onMediaMetadataChanged_2_24_6000c00, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onMetadata_2_24_6000c01, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666369, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMetadata_2_24_6000c01)
	%cb2 = load ptr, ptr @native_cb_onMetadata_2_24_6000c01, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPlayWhenReadyChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayWhenReadyChanged_2_24_6000c02, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666370, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlayWhenReadyChanged_2_24_6000c02)
	%cb2 = load ptr, ptr @native_cb_onPlayWhenReadyChanged_2_24_6000c02, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1, i32 noundef %2)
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
	%cb1 = load ptr, ptr @native_cb_onPlaybackParametersChanged_2_24_6000c03, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666371, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlaybackParametersChanged_2_24_6000c03)
	%cb2 = load ptr, ptr @native_cb_onPlaybackParametersChanged_2_24_6000c03, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPlaybackStateChanged_2_24_6000c04, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666372, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlaybackStateChanged_2_24_6000c04)
	%cb2 = load ptr, ptr @native_cb_onPlaybackStateChanged_2_24_6000c04, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPlaybackSuppressionReasonChanged_2_24_6000c05, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666373, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlaybackSuppressionReasonChanged_2_24_6000c05)
	%cb2 = load ptr, ptr @native_cb_onPlaybackSuppressionReasonChanged_2_24_6000c05, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPlayerError_2_24_6000c06, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666374, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlayerError_2_24_6000c06)
	%cb2 = load ptr, ptr @native_cb_onPlayerError_2_24_6000c06, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPlayerErrorChanged_2_24_6000c07, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666375, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlayerErrorChanged_2_24_6000c07)
	%cb2 = load ptr, ptr @native_cb_onPlayerErrorChanged_2_24_6000c07, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPlayerReleased_2_24_6000c08, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666376, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlayerReleased_2_24_6000c08)
	%cb2 = load ptr, ptr @native_cb_onPlayerReleased_2_24_6000c08, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onPlayerStateChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPlayerStateChanged_2_24_6000c09, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666377, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlayerStateChanged_2_24_6000c09)
	%cb2 = load ptr, ptr @native_cb_onPlayerStateChanged_2_24_6000c09, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %3
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %3]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1, i32 noundef %2)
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
	%cb1 = load ptr, ptr @native_cb_onPlaylistMetadataChanged_2_24_6000c0a, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666378, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPlaylistMetadataChanged_2_24_6000c0a)
	%cb2 = load ptr, ptr @native_cb_onPlaylistMetadataChanged_2_24_6000c0a, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPositionDiscontinuity_2_24_6000c0b, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666379, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPositionDiscontinuity_2_24_6000c0b)
	%cb2 = load ptr, ptr @native_cb_onPositionDiscontinuity_2_24_6000c0b, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPositionDiscontinuity_2_24_6000c0c, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666380, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPositionDiscontinuity_2_24_6000c0c)
	%cb2 = load ptr, ptr @native_cb_onPositionDiscontinuity_2_24_6000c0c, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onRenderedFirstFrame_2_24_6000c0d, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666381, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onRenderedFirstFrame_2_24_6000c0d)
	%cb2 = load ptr, ptr @native_cb_onRenderedFirstFrame_2_24_6000c0d, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onRendererReadyChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2, i1 noundef %3) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onRendererReadyChanged_2_24_6000c0e, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666382, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onRendererReadyChanged_2_24_6000c0e)
	%cb2 = load ptr, ptr @native_cb_onRendererReadyChanged_2_24_6000c0e, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %4
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %4]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2, i1 noundef %3)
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
	%cb1 = load ptr, ptr @native_cb_onRepeatModeChanged_2_24_6000c0f, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666383, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onRepeatModeChanged_2_24_6000c0f)
	%cb2 = load ptr, ptr @native_cb_onRepeatModeChanged_2_24_6000c0f, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onSeekBackIncrementChanged_2_24_6000c10, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666384, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSeekBackIncrementChanged_2_24_6000c10)
	%cb2 = load ptr, ptr @native_cb_onSeekBackIncrementChanged_2_24_6000c10, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onSeekForwardIncrementChanged_2_24_6000c11, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666385, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSeekForwardIncrementChanged_2_24_6000c11)
	%cb2 = load ptr, ptr @native_cb_onSeekForwardIncrementChanged_2_24_6000c11, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onSeekStarted_2_24_6000c12, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666386, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSeekStarted_2_24_6000c12)
	%cb2 = load ptr, ptr @native_cb_onSeekStarted_2_24_6000c12, align 8, !tbaa !3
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
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onShuffleModeChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onShuffleModeChanged_2_24_6000c13, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666387, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onShuffleModeChanged_2_24_6000c13)
	%cb2 = load ptr, ptr @native_cb_onShuffleModeChanged_2_24_6000c13, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1)
	ret void
}

; Method: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::n_OnSkipSilenceEnabledChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null
; Registered: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnSkipSilenceEnabledChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
; Implemented: System.Void AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener::OnSkipSilenceEnabledChanged(AndroidX.Media3.ExoPlayer.Analytics.AnalyticsListenerEventTime,System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64928605a5ef146bd8_ExoPlayerKernel_1SegmentLoadForwarder_n_1onSkipSilenceEnabledChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSkipSilenceEnabledChanged_2_24_6000c14, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666388, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSkipSilenceEnabledChanged_2_24_6000c14)
	%cb2 = load ptr, ptr @native_cb_onSkipSilenceEnabledChanged_2_24_6000c14, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i1 noundef %1)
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
	%cb1 = load ptr, ptr @native_cb_onSurfaceSizeChanged_2_24_6000c15, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666389, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSurfaceSizeChanged_2_24_6000c15)
	%cb2 = load ptr, ptr @native_cb_onSurfaceSizeChanged_2_24_6000c15, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onTimelineChanged_2_24_6000c16, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666390, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTimelineChanged_2_24_6000c16)
	%cb2 = load ptr, ptr @native_cb_onTimelineChanged_2_24_6000c16, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onTrackSelectionParametersChanged_2_24_6000c17, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666391, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTrackSelectionParametersChanged_2_24_6000c17)
	%cb2 = load ptr, ptr @native_cb_onTrackSelectionParametersChanged_2_24_6000c17, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onTracksChanged_2_24_6000c18, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666392, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTracksChanged_2_24_6000c18)
	%cb2 = load ptr, ptr @native_cb_onTracksChanged_2_24_6000c18, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onUpstreamDiscarded_2_24_6000c19, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666393, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onUpstreamDiscarded_2_24_6000c19)
	%cb2 = load ptr, ptr @native_cb_onUpstreamDiscarded_2_24_6000c19, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVideoCodecError_2_24_6000c1a, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666394, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVideoCodecError_2_24_6000c1a)
	%cb2 = load ptr, ptr @native_cb_onVideoCodecError_2_24_6000c1a, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVideoDecoderInitialized_2_24_6000c1b, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666395, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVideoDecoderInitialized_2_24_6000c1b)
	%cb2 = load ptr, ptr @native_cb_onVideoDecoderInitialized_2_24_6000c1b, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVideoDecoderInitialized_2_24_6000c1c, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %4
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666396, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVideoDecoderInitialized_2_24_6000c1c)
	%cb2 = load ptr, ptr @native_cb_onVideoDecoderInitialized_2_24_6000c1c, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVideoDecoderReleased_2_24_6000c1d, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666397, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVideoDecoderReleased_2_24_6000c1d)
	%cb2 = load ptr, ptr @native_cb_onVideoDecoderReleased_2_24_6000c1d, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVideoDisabled_2_24_6000c1e, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666398, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVideoDisabled_2_24_6000c1e)
	%cb2 = load ptr, ptr @native_cb_onVideoDisabled_2_24_6000c1e, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVideoEnabled_2_24_6000c1f, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666399, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVideoEnabled_2_24_6000c1f)
	%cb2 = load ptr, ptr @native_cb_onVideoEnabled_2_24_6000c1f, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVideoFrameProcessingOffset_2_24_6000c20, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666400, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVideoFrameProcessingOffset_2_24_6000c20)
	%cb2 = load ptr, ptr @native_cb_onVideoFrameProcessingOffset_2_24_6000c20, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVideoInputFormatChanged_2_24_6000c21, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666401, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVideoInputFormatChanged_2_24_6000c21)
	%cb2 = load ptr, ptr @native_cb_onVideoInputFormatChanged_2_24_6000c21, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVideoSizeChanged_2_24_6000c22, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666402, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVideoSizeChanged_2_24_6000c22)
	%cb2 = load ptr, ptr @native_cb_onVideoSizeChanged_2_24_6000c22, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVideoSizeChanged_2_24_6000c23, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %5
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666403, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVideoSizeChanged_2_24_6000c23)
	%cb2 = load ptr, ptr @native_cb_onVideoSizeChanged_2_24_6000c23, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onVolumeChanged_2_24_6000c24, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 11, i32 noundef 24, i32 noundef 100666404, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onVolumeChanged_2_24_6000c24)
	%cb2 = load ptr, ptr @native_cb_onVolumeChanged_2_24_6000c24, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onPrepared_0_25_6000a0c, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 25, i32 noundef 100665868, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPrepared_0_25_6000a0c)
	%cb2 = load ptr, ptr @native_cb_onPrepared_0_25_6000a0c, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onInfo_0_26_6000a00, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 26, i32 noundef 100665856, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onInfo_0_26_6000a00)
	%cb2 = load ptr, ptr @native_cb_onInfo_0_26_6000a00, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onError_0_27_60009f4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 27, i32 noundef 100665844, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onError_0_27_60009f4)
	%cb2 = load ptr, ptr @native_cb_onError_0_27_60009f4, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onBufferingUpdate_0_28_60009dc, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 28, i32 noundef 100665820, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onBufferingUpdate_0_28_60009dc)
	%cb2 = load ptr, ptr @native_cb_onBufferingUpdate_0_28_60009dc, align 8, !tbaa !3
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
	%cb1 = load ptr, ptr @native_cb_onCompletion_0_29_60009e8, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 29, i32 noundef 100665832, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onCompletion_0_29_60009e8)
	%cb2 = load ptr, ptr @native_cb_onCompletion_0_29_60009e8, align 8, !tbaa !3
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
; Implemented: System.Void TaoLive.Phone.BootReceiver::OnReceive(Android.Content.Context,Android.Content.Intent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_com_taolive_phone_BootReceiver_n_1onReceive__Landroid_content_Context_2Landroid_content_Intent_2(ptr noundef %env, ptr noundef %klass, ptr noundef %context, ptr noundef %intent) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onReceive_0_30_6001821, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 30, i32 noundef 100669473, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onReceive_0_30_6001821)
	%cb2 = load ptr, ptr @native_cb_onReceive_0_30_6001821, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %context, ptr noundef %intent)
	ret void
}

; Method: System.Void Android.Content.BroadcastReceiver::n_OnReceive_Landroid_content_Context_Landroid_content_Intent__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Content.BroadcastReceiver::OnReceive(Android.Content.Context,Android.Content.Intent)
; Implemented: System.Void TaoLive.Phone.MainActivity/PipActionReceiver::OnReceive(Android.Content.Context,Android.Content.Intent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_com_taolive_phone_PipActionReceiver_n_1onReceive__Landroid_content_Context_2Landroid_content_Intent_2(ptr noundef %env, ptr noundef %klass, ptr noundef %context, ptr noundef %intent) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onReceive_0_30_6001821, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 30, i32 noundef 100669473, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onReceive_0_30_6001821)
	%cb2 = load ptr, ptr @native_cb_onReceive_0_30_6001821, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %context, ptr noundef %intent)
	ret void
}

; Method: System.Void Android.Net.ConnectivityManager/NetworkCallback::n_OnAvailable_Landroid_net_Network__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Net.ConnectivityManager/NetworkCallback::OnAvailable(Android.Net.Network)
; Implemented: System.Void TaoLive.Phone.CellularAssist/CellularWatchCallback::OnAvailable(Android.Net.Network)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_CellularAssist_1CellularWatchCallback_n_1onAvailable(ptr noundef %env, ptr noundef %klass, ptr noundef %network) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onAvailable_0_31_600156c, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 31, i32 noundef 100668780, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onAvailable_0_31_600156c)
	%cb2 = load ptr, ptr @native_cb_onAvailable_0_31_600156c, align 8, !tbaa !3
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
; Implemented: System.Void TaoLive.Phone.CellularAssist/CellularWatchCallback::OnLost(Android.Net.Network)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_CellularAssist_1CellularWatchCallback_n_1onLost(ptr noundef %env, ptr noundef %klass, ptr noundef %network) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLost_0_31_600156d, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 31, i32 noundef 100668781, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLost_0_31_600156d)
	%cb2 = load ptr, ptr @native_cb_onLost_0_31_600156d, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %network)
	ret void
}

; Method: System.Void Java.Lang.Thread/IUncaughtExceptionHandlerInvoker::n_UncaughtException_Ljava_lang_Thread_Ljava_lang_Throwable__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Java.Lang.Thread/IUncaughtExceptionHandler::UncaughtException(Java.Lang.Thread,Java.Lang.Throwable)
; Implemented: System.Void Java.Lang.Thread/IUncaughtExceptionHandler::UncaughtException(Java.Lang.Thread,Java.Lang.Throwable)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_UncaughtCrashPeer_n_1uncaughtException(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_uncaughtException_0_32_6002226, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %2
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 32, i32 noundef 100672038, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_uncaughtException_0_32_6002226)
	%cb2 = load ptr, ptr @native_cb_uncaughtException_0_32_6002226, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %2
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %2]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0, ptr noundef %1)
	ret void
}

; Method: System.IntPtr Android.App.Service::n_OnBind_Landroid_content_Intent__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: Android.OS.IBinder Android.App.Service::OnBind(Android.Content.Intent)
; Implemented: Android.OS.IBinder TaoLive.Phone.KeepAliveService::OnBind(Android.Content.Intent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_com_taolive_phone_KeepAliveService_n_1onBind(ptr noundef %env, ptr noundef %klass, ptr noundef %intent) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onBind_0_33_6001a7b, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 33, i32 noundef 100670075, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onBind_0_33_6001a7b)
	%cb2 = load ptr, ptr @native_cb_onBind_0_33_6001a7b, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %intent)
	ret ptr %1
}

; Method: System.Int32 Android.App.Service::n_OnStartCommand_Landroid_content_Intent_II_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: Android.App.StartCommandResult Android.App.Service::OnStartCommand(Android.Content.Intent,Android.App.StartCommandFlags,System.Int32)
; Implemented: Android.App.StartCommandResult TaoLive.Phone.KeepAliveService::OnStartCommand(Android.Content.Intent,Android.App.StartCommandFlags,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i32 @Java_com_taolive_phone_KeepAliveService_n_1onStartCommand(ptr noundef %env, ptr noundef %klass, ptr noundef %intent, i32 noundef %flags, i32 noundef %startId) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onStartCommand_0_33_6001a7c, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 33, i32 noundef 100670076, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onStartCommand_0_33_6001a7c)
	%cb2 = load ptr, ptr @native_cb_onStartCommand_0_33_6001a7c, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i32 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %intent, i32 noundef %flags, i32 noundef %startId)
	ret i32 %1
}

; Method: System.Void Android.App.Activity::n_OnCreate_Landroid_os_Bundle__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.App.Activity::OnCreate(Android.OS.Bundle)
; Implemented: System.Void TaoLive.Phone.MainActivity::OnCreate(Android.OS.Bundle)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onCreate(ptr noundef %env, ptr noundef %klass, ptr noundef %savedInstanceState) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onCreate_0_34_60019d4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669908, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onCreate_0_34_60019d4)
	%cb2 = load ptr, ptr @native_cb_onCreate_0_34_60019d4, align 8, !tbaa !3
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
; Implemented: System.Void TaoLive.Phone.MainActivity::OnResume()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onResume(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onResume_0_34_60019d5, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669909, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onResume_0_34_60019d5)
	%cb2 = load ptr, ptr @native_cb_onResume_0_34_60019d5, align 8, !tbaa !3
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
; Implemented: System.Void TaoLive.Phone.MainActivity::OnPause()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onPause(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPause_0_34_60019d6, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669910, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPause_0_34_60019d6)
	%cb2 = load ptr, ptr @native_cb_onPause_0_34_60019d6, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void Android.App.Activity::n_OnPictureInPictureModeChanged_ZLandroid_content_res_Configuration__mm_wrapper(System.IntPtr,System.IntPtr,System.SByte,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.App.Activity::OnPictureInPictureModeChanged(System.Boolean,Android.Content.Res.Configuration)
; Implemented: System.Void TaoLive.Phone.MainActivity::OnPictureInPictureModeChanged(System.Boolean,Android.Content.Res.Configuration)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onPictureInPictureModeChanged(ptr noundef %env, ptr noundef %klass, i1 noundef %isInPipMode, ptr noundef %newConfig) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onPictureInPictureModeChanged_0_34_60019d7, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669911, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onPictureInPictureModeChanged_0_34_60019d7)
	%cb2 = load ptr, ptr @native_cb_onPictureInPictureModeChanged_0_34_60019d7, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef %isInPipMode, ptr noundef %newConfig)
	ret void
}

; Method: System.Void Android.App.Activity::n_OnStop_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.App.Activity::OnStop()
; Implemented: System.Void TaoLive.Phone.MainActivity::OnStop()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onStop(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onStop_0_34_60019d8, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669912, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onStop_0_34_60019d8)
	%cb2 = load ptr, ptr @native_cb_onStop_0_34_60019d8, align 8, !tbaa !3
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
; Implemented: System.Void TaoLive.Phone.MainActivity::OnTrimMemory(Android.Content.TrimMemory)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onTrimMemory(ptr noundef %env, ptr noundef %klass, i32 noundef %trimLevel) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onTrimMemory_0_34_60019d9, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669913, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onTrimMemory_0_34_60019d9)
	%cb2 = load ptr, ptr @native_cb_onTrimMemory_0_34_60019d9, align 8, !tbaa !3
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
; Implemented: System.Void TaoLive.Phone.MainActivity::OnDestroy()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onDestroy(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDestroy_0_34_60019da, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669914, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDestroy_0_34_60019da)
	%cb2 = load ptr, ptr @native_cb_onDestroy_0_34_60019da, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void Android.App.Activity::n_OnWindowFocusChanged_Z_mm_wrapper(System.IntPtr,System.IntPtr,System.SByte)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.App.Activity::OnWindowFocusChanged(System.Boolean)
; Implemented: System.Void TaoLive.Phone.MainActivity::OnWindowFocusChanged(System.Boolean)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onWindowFocusChanged(ptr noundef %env, ptr noundef %klass, i1 noundef %hasFocus) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onWindowFocusChanged_0_34_60019db, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669915, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onWindowFocusChanged_0_34_60019db)
	%cb2 = load ptr, ptr @native_cb_onWindowFocusChanged_0_34_60019db, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef %hasFocus)
	ret void
}

; Method: System.Void Android.App.Activity::n_OnConfigurationChanged_Landroid_content_res_Configuration__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.App.Activity::OnConfigurationChanged(Android.Content.Res.Configuration)
; Implemented: System.Void TaoLive.Phone.MainActivity::OnConfigurationChanged(Android.Content.Res.Configuration)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onConfigurationChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %newConfig) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onConfigurationChanged_0_34_60019dc, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669916, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onConfigurationChanged_0_34_60019dc)
	%cb2 = load ptr, ptr @native_cb_onConfigurationChanged_0_34_60019dc, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %newConfig)
	ret void
}

; Method: System.Void Android.App.Activity::n_OnBackPressed_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.App.Activity::OnBackPressed()
; Implemented: System.Void TaoLive.Phone.MainActivity::OnBackPressed()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onBackPressed(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onBackPressed_0_34_60019dd, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669917, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onBackPressed_0_34_60019dd)
	%cb2 = load ptr, ptr @native_cb_onBackPressed_0_34_60019dd, align 8, !tbaa !3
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
; Implemented: System.Boolean TaoLive.Phone.MainActivity::OnKeyDown(Android.Views.Keycode,Android.Views.KeyEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onKeyDown(ptr noundef %env, ptr noundef %klass, i32 noundef %keyCode, ptr noundef %e) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onKeyDown_0_34_60019de, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669918, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onKeyDown_0_34_60019de)
	%cb2 = load ptr, ptr @native_cb_onKeyDown_0_34_60019de, align 8, !tbaa !3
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
; Implemented: System.Boolean TaoLive.Phone.MainActivity::OnKeyUp(Android.Views.Keycode,Android.Views.KeyEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onKeyUp(ptr noundef %env, ptr noundef %klass, i32 noundef %keyCode, ptr noundef %e) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onKeyUp_0_34_60019df, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669919, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onKeyUp_0_34_60019df)
	%cb2 = load ptr, ptr @native_cb_onKeyUp_0_34_60019df, align 8, !tbaa !3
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
; Implemented: System.Boolean TaoLive.Phone.MainActivity::OnKeyLongPress(Android.Views.Keycode,Android.Views.KeyEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_n_1onKeyLongPress(ptr noundef %env, ptr noundef %klass, i32 noundef %keyCode, ptr noundef %e) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onKeyLongPress_0_34_60019e0, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 34, i32 noundef 100669920, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onKeyLongPress_0_34_60019e0)
	%cb2 = load ptr, ptr @native_cb_onKeyLongPress_0_34_60019e0, align 8, !tbaa !3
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
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1TextureHook_n_1onSurfaceTextureAvailable(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSurfaceTextureAvailable_0_35_6001158, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 35, i32 noundef 100667736, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSurfaceTextureAvailable_0_35_6001158)
	%cb2 = load ptr, ptr @native_cb_onSurfaceTextureAvailable_0_35_6001158, align 8, !tbaa !3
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
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_1TextureHook_n_1onSurfaceTextureDestroyed(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSurfaceTextureDestroyed_0_35_6001159, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 35, i32 noundef 100667737, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSurfaceTextureDestroyed_0_35_6001159)
	%cb2 = load ptr, ptr @native_cb_onSurfaceTextureDestroyed_0_35_6001159, align 8, !tbaa !3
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
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1TextureHook_n_1onSurfaceTextureSizeChanged(ptr noundef %env, ptr noundef %klass, ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSurfaceTextureSizeChanged_0_35_600115a, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %3
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 35, i32 noundef 100667738, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSurfaceTextureSizeChanged_0_35_600115a)
	%cb2 = load ptr, ptr @native_cb_onSurfaceTextureSizeChanged_0_35_600115a, align 8, !tbaa !3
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
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1TextureHook_n_1onSurfaceTextureUpdated(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSurfaceTextureUpdated_0_35_600115b, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 35, i32 noundef 100667739, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSurfaceTextureUpdated_0_35_600115b)
	%cb2 = load ptr, ptr @native_cb_onSurfaceTextureUpdated_0_35_600115b, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.SByte Android.Views.GestureDetector/SimpleOnGestureListener::n_OnDown_Landroid_view_MotionEvent__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.GestureDetector/SimpleOnGestureListener::OnDown(Android.Views.MotionEvent)
; Implemented: System.Boolean TaoLive.Phone.MainActivity/SortDragGesture::OnDown(Android.Views.MotionEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_1SortDragGesture_n_1onDown__Landroid_view_MotionEvent_2(ptr noundef %env, ptr noundef %klass, ptr noundef %e) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDown_0_36_6000d1e, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 36, i32 noundef 100666654, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDown_0_36_6000d1e)
	%cb2 = load ptr, ptr @native_cb_onDown_0_36_6000d1e, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %e)
	ret i1 %1
}

; Method: System.SByte Android.Views.GestureDetector/SimpleOnGestureListener::n_OnDown_Landroid_view_MotionEvent__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.GestureDetector/SimpleOnGestureListener::OnDown(Android.Views.MotionEvent)
; Implemented: System.Boolean TaoLive.Phone.MainActivity/TabSwipeGesture::OnDown(Android.Views.MotionEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_1TabSwipeGesture_n_1onDown__Landroid_view_MotionEvent_2(ptr noundef %env, ptr noundef %klass, ptr noundef %e) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDown_0_36_6000d1e, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 36, i32 noundef 100666654, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDown_0_36_6000d1e)
	%cb2 = load ptr, ptr @native_cb_onDown_0_36_6000d1e, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %e)
	ret i1 %1
}

; Method: System.SByte Android.Views.GestureDetector/SimpleOnGestureListener::n_OnDown_Landroid_view_MotionEvent__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.GestureDetector/SimpleOnGestureListener::OnDown(Android.Views.MotionEvent)
; Implemented: System.Boolean TaoLive.Phone.MainActivity/PhoneGestureListener::OnDown(Android.Views.MotionEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_1PhoneGestureListener_n_1onDown__Landroid_view_MotionEvent_2(ptr noundef %env, ptr noundef %klass, ptr noundef %e) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDown_0_36_6000d1e, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 36, i32 noundef 100666654, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDown_0_36_6000d1e)
	%cb2 = load ptr, ptr @native_cb_onDown_0_36_6000d1e, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %e)
	ret i1 %1
}

; Method: System.SByte Android.Views.GestureDetector/SimpleOnGestureListener::n_OnScroll_Landroid_view_MotionEvent_Landroid_view_MotionEvent_FF_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Single,System.Single)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.GestureDetector/SimpleOnGestureListener::OnScroll(Android.Views.MotionEvent,Android.Views.MotionEvent,System.Single,System.Single)
; Implemented: System.Boolean TaoLive.Phone.MainActivity/SortDragGesture::OnScroll(Android.Views.MotionEvent,Android.Views.MotionEvent,System.Single,System.Single)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_1SortDragGesture_n_1onScroll__Landroid_view_MotionEvent_2Landroid_view_MotionEvent_2FF(ptr noundef %env, ptr noundef %klass, ptr noundef %e1, ptr noundef %e2, float noundef %distanceX, float noundef %distanceY) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onScroll_0_36_6000d1f, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 36, i32 noundef 100666655, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onScroll_0_36_6000d1f)
	%cb2 = load ptr, ptr @native_cb_onScroll_0_36_6000d1f, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %e1, ptr noundef %e2, float noundef %distanceX, float noundef %distanceY)
	ret i1 %1
}

; Method: System.SByte Android.Views.GestureDetector/SimpleOnGestureListener::n_OnScroll_Landroid_view_MotionEvent_Landroid_view_MotionEvent_FF_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Single,System.Single)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.GestureDetector/SimpleOnGestureListener::OnScroll(Android.Views.MotionEvent,Android.Views.MotionEvent,System.Single,System.Single)
; Implemented: System.Boolean TaoLive.Phone.MainActivity/TabSwipeGesture::OnScroll(Android.Views.MotionEvent,Android.Views.MotionEvent,System.Single,System.Single)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_1TabSwipeGesture_n_1onScroll__Landroid_view_MotionEvent_2Landroid_view_MotionEvent_2FF(ptr noundef %env, ptr noundef %klass, ptr noundef %e1, ptr noundef %e2, float noundef %distanceX, float noundef %distanceY) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onScroll_0_36_6000d1f, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 36, i32 noundef 100666655, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onScroll_0_36_6000d1f)
	%cb2 = load ptr, ptr @native_cb_onScroll_0_36_6000d1f, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %e1, ptr noundef %e2, float noundef %distanceX, float noundef %distanceY)
	ret i1 %1
}

; Method: System.SByte Android.Views.GestureDetector/SimpleOnGestureListener::n_OnScroll_Landroid_view_MotionEvent_Landroid_view_MotionEvent_FF_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Single,System.Single)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.GestureDetector/SimpleOnGestureListener::OnScroll(Android.Views.MotionEvent,Android.Views.MotionEvent,System.Single,System.Single)
; Implemented: System.Boolean TaoLive.Phone.MainActivity/PhoneGestureListener::OnScroll(Android.Views.MotionEvent,Android.Views.MotionEvent,System.Single,System.Single)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_1PhoneGestureListener_n_1onScroll__Landroid_view_MotionEvent_2Landroid_view_MotionEvent_2FF(ptr noundef %env, ptr noundef %klass, ptr noundef %e1, ptr noundef %e2, float noundef %distanceX, float noundef %distanceY) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onScroll_0_36_6000d1f, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 36, i32 noundef 100666655, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onScroll_0_36_6000d1f)
	%cb2 = load ptr, ptr @native_cb_onScroll_0_36_6000d1f, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %e1, ptr noundef %e2, float noundef %distanceX, float noundef %distanceY)
	ret i1 %1
}

; Method: System.Void Android.Views.GestureDetector/SimpleOnGestureListener::n_OnLongPress_Landroid_view_MotionEvent__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.GestureDetector/SimpleOnGestureListener::OnLongPress(Android.Views.MotionEvent)
; Implemented: System.Void TaoLive.Phone.MainActivity/SortDragGesture::OnLongPress(Android.Views.MotionEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1SortDragGesture_n_1onLongPress__Landroid_view_MotionEvent_2(ptr noundef %env, ptr noundef %klass, ptr noundef %e) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLongPress_0_36_6000d20, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 36, i32 noundef 100666656, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLongPress_0_36_6000d20)
	%cb2 = load ptr, ptr @native_cb_onLongPress_0_36_6000d20, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %e)
	ret void
}

; Method: System.Void Android.Views.GestureDetector/SimpleOnGestureListener::n_OnLongPress_Landroid_view_MotionEvent__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.GestureDetector/SimpleOnGestureListener::OnLongPress(Android.Views.MotionEvent)
; Implemented: System.Void TaoLive.Phone.MainActivity/PhoneGestureListener::OnLongPress(Android.Views.MotionEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1PhoneGestureListener_n_1onLongPress__Landroid_view_MotionEvent_2(ptr noundef %env, ptr noundef %klass, ptr noundef %e) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLongPress_0_36_6000d20, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 36, i32 noundef 100666656, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLongPress_0_36_6000d20)
	%cb2 = load ptr, ptr @native_cb_onLongPress_0_36_6000d20, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %e)
	ret void
}

; Method: System.Void Android.Views.View/IOnAttachStateChangeListenerInvoker::n_OnViewAttachedToWindow_Landroid_view_View__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View/IOnAttachStateChangeListener::OnViewAttachedToWindow(Android.Views.View)
; Implemented: System.Void Android.Views.View/IOnAttachStateChangeListener::OnViewAttachedToWindow(Android.Views.View)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1ListTopInsetReinset_n_1onViewAttachedToWindow(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onViewAttachedToWindow_0_37_6000bbc, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 37, i32 noundef 100666300, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onViewAttachedToWindow_0_37_6000bbc)
	%cb2 = load ptr, ptr @native_cb_onViewAttachedToWindow_0_37_6000bbc, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void Android.Views.View/IOnAttachStateChangeListenerInvoker::n_OnViewDetachedFromWindow_Landroid_view_View__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View/IOnAttachStateChangeListener::OnViewDetachedFromWindow(Android.Views.View)
; Implemented: System.Void Android.Views.View/IOnAttachStateChangeListener::OnViewDetachedFromWindow(Android.Views.View)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1ListTopInsetReinset_n_1onViewDetachedFromWindow(ptr noundef %env, ptr noundef %klass, ptr noundef %0) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onViewDetachedFromWindow_0_37_6000bbd, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %1
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 37, i32 noundef 100666301, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onViewDetachedFromWindow_0_37_6000bbd)
	%cb2 = load ptr, ptr @native_cb_onViewDetachedFromWindow_0_37_6000bbd, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %1
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %1]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %0)
	ret void
}

; Method: System.Void Android.Text.Style.ClickableSpan::n_OnClick_Landroid_view_View__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Text.Style.ClickableSpan::OnClick(Android.Views.View)
; Implemented: System.Void TaoLive.Phone.MainActivity/EmptyLinkSpan::OnClick(Android.Views.View)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1EmptyLinkSpan_n_1onClick(ptr noundef %env, ptr noundef %klass, ptr noundef %widget) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onClick_0_38_60007b6, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 38, i32 noundef 100665270, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onClick_0_38_60007b6)
	%cb2 = load ptr, ptr @native_cb_onClick_0_38_60007b6, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %widget)
	ret void
}

; Method: System.Void Android.Text.Style.ClickableSpan::n_UpdateDrawState_Landroid_text_TextPaint__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Text.Style.ClickableSpan::UpdateDrawState(Android.Text.TextPaint)
; Implemented: System.Void TaoLive.Phone.MainActivity/EmptyLinkSpan::UpdateDrawState(Android.Text.TextPaint)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1EmptyLinkSpan_n_1updateDrawState(ptr noundef %env, ptr noundef %klass, ptr noundef %paint) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_updateDrawState_0_38_60007b7, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 38, i32 noundef 100665271, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_updateDrawState_0_38_60007b7)
	%cb2 = load ptr, ptr @native_cb_updateDrawState_0_38_60007b7, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %paint)
	ret void
}

; Method: System.Int32 Android.Widget.BaseAdapter::n_GetCount_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int32 Android.Widget.BaseAdapter::get_Count()
; Implemented: System.Int32 TaoLive.Phone.MainActivity/ChannelListAdapter::get_Count()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i32 @Java_crc64b53a6f6c1e1300c1_MainActivity_1ChannelListAdapter_n_1getCount(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getCount_0_39_600048e, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 39, i32 noundef 100664462, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getCount_0_39_600048e)
	%cb2 = load ptr, ptr @native_cb_getCount_0_39_600048e, align 8, !tbaa !3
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
; Implemented: Java.Lang.Object TaoLive.Phone.MainActivity/ChannelListAdapter::GetItem(System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_crc64b53a6f6c1e1300c1_MainActivity_1ChannelListAdapter_n_1getItem(ptr noundef %env, ptr noundef %klass, i32 noundef %position) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getItem_0_39_600048f, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 39, i32 noundef 100664463, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getItem_0_39_600048f)
	%cb2 = load ptr, ptr @native_cb_getItem_0_39_600048f, align 8, !tbaa !3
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
; Implemented: System.Int64 TaoLive.Phone.MainActivity/ChannelListAdapter::GetItemId(System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i64 @Java_crc64b53a6f6c1e1300c1_MainActivity_1ChannelListAdapter_n_1getItemId(ptr noundef %env, ptr noundef %klass, i32 noundef %position) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getItemId_0_39_6000490, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 39, i32 noundef 100664464, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getItemId_0_39_6000490)
	%cb2 = load ptr, ptr @native_cb_getItemId_0_39_6000490, align 8, !tbaa !3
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
; Implemented: Android.Views.View TaoLive.Phone.MainActivity/ChannelListAdapter::GetView(System.Int32,Android.Views.View,Android.Views.ViewGroup)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define ptr @Java_crc64b53a6f6c1e1300c1_MainActivity_1ChannelListAdapter_n_1getView(ptr noundef %env, ptr noundef %klass, i32 noundef %position, ptr noundef %convertView, ptr noundef %parent) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getView_0_39_6000491, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 39, i32 noundef 100664465, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getView_0_39_6000491)
	%cb2 = load ptr, ptr @native_cb_getView_0_39_6000491, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef ptr %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %position, ptr noundef %convertView, ptr noundef %parent)
	ret ptr %1
}

; Method: System.Void Android.Views.ViewTreeObserver/IOnGlobalLayoutListenerInvoker::n_OnGlobalLayout_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.ViewTreeObserver/IOnGlobalLayoutListener::OnGlobalLayout()
; Implemented: System.Void Android.Views.ViewTreeObserver/IOnGlobalLayoutListener::OnGlobalLayout()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1PipLayoutWatcher_n_1onGlobalLayout(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onGlobalLayout_0_40_6000c6a, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 40, i32 noundef 100666474, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onGlobalLayout_0_40_6000c6a)
	%cb2 = load ptr, ptr @native_cb_onGlobalLayout_0_40_6000c6a, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass)
	ret void
}

; Method: System.Void Android.Graphics.Drawables.Drawable::n_Draw_Landroid_graphics_Canvas__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Graphics.Drawables.Drawable::Draw(Android.Graphics.Canvas)
; Implemented: System.Void TaoLive.Phone.MainActivity/TabIndicatorDrawable::Draw(Android.Graphics.Canvas)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1TabIndicatorDrawable_n_1draw(ptr noundef %env, ptr noundef %klass, ptr noundef %canvas) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_draw_0_41_60016f9, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 41, i32 noundef 100669177, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_draw_0_41_60016f9)
	%cb2 = load ptr, ptr @native_cb_draw_0_41_60016f9, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %canvas)
	ret void
}

; Method: System.Void Android.Graphics.Drawables.Drawable::n_SetAlpha_I_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Graphics.Drawables.Drawable::SetAlpha(System.Int32)
; Implemented: System.Void TaoLive.Phone.MainActivity/TabIndicatorDrawable::SetAlpha(System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1TabIndicatorDrawable_n_1setAlpha(ptr noundef %env, ptr noundef %klass, i32 noundef %alpha) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_setAlpha_0_41_60016fa, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 41, i32 noundef 100669178, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_setAlpha_0_41_60016fa)
	%cb2 = load ptr, ptr @native_cb_setAlpha_0_41_60016fa, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i32 noundef %alpha)
	ret void
}

; Method: System.Void Android.Graphics.Drawables.Drawable::n_SetColorFilter_Landroid_graphics_ColorFilter__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Graphics.Drawables.Drawable::SetColorFilter(Android.Graphics.ColorFilter)
; Implemented: System.Void TaoLive.Phone.MainActivity/TabIndicatorDrawable::SetColorFilter(Android.Graphics.ColorFilter)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1TabIndicatorDrawable_n_1setColorFilter(ptr noundef %env, ptr noundef %klass, ptr noundef %colorFilter) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_setColorFilter_0_41_60016fb, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 41, i32 noundef 100669179, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_setColorFilter_0_41_60016fb)
	%cb2 = load ptr, ptr @native_cb_setColorFilter_0_41_60016fb, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %colorFilter)
	ret void
}

; Method: System.Int32 Android.Graphics.Drawables.Drawable::n_GetOpacity_mm_wrapper(System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Int32 Android.Graphics.Drawables.Drawable::get_Opacity()
; Implemented: System.Int32 TaoLive.Phone.MainActivity/TabIndicatorDrawable::get_Opacity()
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i32 @Java_crc64b53a6f6c1e1300c1_MainActivity_1TabIndicatorDrawable_n_1getOpacity(ptr noundef %env, ptr noundef %klass) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_getOpacity_0_41_60016fc, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 41, i32 noundef 100669180, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_getOpacity_0_41_60016fc)
	%cb2 = load ptr, ptr @native_cb_getOpacity_0_41_60016fc, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i32 %fn(ptr noundef %env, ptr noundef %klass)
	ret i32 %1
}

; Method: System.Void Android.Views.View::n_OnMeasure_II_mm_wrapper(System.IntPtr,System.IntPtr,System.Int32,System.Int32)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View::OnMeasure(System.Int32,System.Int32)
; Implemented: System.Void TaoLive.Phone.MainActivity/FlowLayout::OnMeasure(System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1FlowLayout_n_1onMeasure__II(ptr noundef %env, ptr noundef %klass, i32 noundef %widthMeasureSpec, i32 noundef %heightMeasureSpec) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMeasure_0_42_6000ba4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 42, i32 noundef 100666276, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMeasure_0_42_6000ba4)
	%cb2 = load ptr, ptr @native_cb_onMeasure_0_42_6000ba4, align 8, !tbaa !3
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
; Implemented: System.Void TaoLive.Phone.MainActivity/MaxHeightScrollView::OnMeasure(System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1MaxHeightScrollView_n_1onMeasure__II(ptr noundef %env, ptr noundef %klass, i32 noundef %widthMeasureSpec, i32 noundef %heightMeasureSpec) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMeasure_0_42_6000ba4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 42, i32 noundef 100666276, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMeasure_0_42_6000ba4)
	%cb2 = load ptr, ptr @native_cb_onMeasure_0_42_6000ba4, align 8, !tbaa !3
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
; Implemented: System.Void TaoLive.Phone.MainActivity/BarIconView::OnMeasure(System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1BarIconView_n_1onMeasure__II(ptr noundef %env, ptr noundef %klass, i32 noundef %widthMeasureSpec, i32 noundef %heightMeasureSpec) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMeasure_0_42_6000ba4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 42, i32 noundef 100666276, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMeasure_0_42_6000ba4)
	%cb2 = load ptr, ptr @native_cb_onMeasure_0_42_6000ba4, align 8, !tbaa !3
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
; Implemented: System.Void TaoLive.Phone.MainActivity/FullscreenIconView::OnMeasure(System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1FullscreenIconView_n_1onMeasure__II(ptr noundef %env, ptr noundef %klass, i32 noundef %widthMeasureSpec, i32 noundef %heightMeasureSpec) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMeasure_0_42_6000ba4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 42, i32 noundef 100666276, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMeasure_0_42_6000ba4)
	%cb2 = load ptr, ptr @native_cb_onMeasure_0_42_6000ba4, align 8, !tbaa !3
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
; Implemented: System.Void TaoLive.Phone.MainActivity/LockIconView::OnMeasure(System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1LockIconView_n_1onMeasure__II(ptr noundef %env, ptr noundef %klass, i32 noundef %widthMeasureSpec, i32 noundef %heightMeasureSpec) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onMeasure_0_42_6000ba4, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 42, i32 noundef 100666276, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onMeasure_0_42_6000ba4)
	%cb2 = load ptr, ptr @native_cb_onMeasure_0_42_6000ba4, align 8, !tbaa !3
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
; Implemented: System.Void TaoLive.Phone.MainActivity/FlowLayout::OnLayout(System.Boolean,System.Int32,System.Int32,System.Int32,System.Int32)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1FlowLayout_n_1onLayout(ptr noundef %env, ptr noundef %klass, i1 noundef %changed, i32 noundef %l, i32 noundef %t, i32 noundef %r, i32 noundef %b) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onLayout_0_43_60011e0, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 43, i32 noundef 100667872, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onLayout_0_43_60011e0)
	%cb2 = load ptr, ptr @native_cb_onLayout_0_43_60011e0, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, i1 noundef %changed, i32 noundef %l, i32 noundef %t, i32 noundef %r, i32 noundef %b)
	ret void
}

; Method: System.Void Android.Views.View::n_OnDraw_Landroid_graphics_Canvas__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View::OnDraw(Android.Graphics.Canvas)
; Implemented: System.Void TaoLive.Phone.MainActivity/SwitchView::OnDraw(Android.Graphics.Canvas)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1SwitchView_n_1onDraw__Landroid_graphics_Canvas_2(ptr noundef %env, ptr noundef %klass, ptr noundef %canvas) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDraw_0_42_6000ba5, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 42, i32 noundef 100666277, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDraw_0_42_6000ba5)
	%cb2 = load ptr, ptr @native_cb_onDraw_0_42_6000ba5, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %canvas)
	ret void
}

; Method: System.Void Android.Views.View::n_OnDraw_Landroid_graphics_Canvas__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View::OnDraw(Android.Graphics.Canvas)
; Implemented: System.Void TaoLive.Phone.MainActivity/HudIconView::OnDraw(Android.Graphics.Canvas)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1HudIconView_n_1onDraw__Landroid_graphics_Canvas_2(ptr noundef %env, ptr noundef %klass, ptr noundef %canvas) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDraw_0_42_6000ba5, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 42, i32 noundef 100666277, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDraw_0_42_6000ba5)
	%cb2 = load ptr, ptr @native_cb_onDraw_0_42_6000ba5, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %canvas)
	ret void
}

; Method: System.Void Android.Views.View::n_OnDraw_Landroid_graphics_Canvas__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View::OnDraw(Android.Graphics.Canvas)
; Implemented: System.Void TaoLive.Phone.MainActivity/BarIconView::OnDraw(Android.Graphics.Canvas)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1BarIconView_n_1onDraw__Landroid_graphics_Canvas_2(ptr noundef %env, ptr noundef %klass, ptr noundef %canvas) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDraw_0_42_6000ba5, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 42, i32 noundef 100666277, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDraw_0_42_6000ba5)
	%cb2 = load ptr, ptr @native_cb_onDraw_0_42_6000ba5, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %canvas)
	ret void
}

; Method: System.Void Android.Views.View::n_OnDraw_Landroid_graphics_Canvas__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View::OnDraw(Android.Graphics.Canvas)
; Implemented: System.Void TaoLive.Phone.MainActivity/FullscreenIconView::OnDraw(Android.Graphics.Canvas)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1FullscreenIconView_n_1onDraw__Landroid_graphics_Canvas_2(ptr noundef %env, ptr noundef %klass, ptr noundef %canvas) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDraw_0_42_6000ba5, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 42, i32 noundef 100666277, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDraw_0_42_6000ba5)
	%cb2 = load ptr, ptr @native_cb_onDraw_0_42_6000ba5, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %canvas)
	ret void
}

; Method: System.Void Android.Views.View::n_OnDraw_Landroid_graphics_Canvas__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Void Android.Views.View::OnDraw(Android.Graphics.Canvas)
; Implemented: System.Void TaoLive.Phone.MainActivity/LockIconView::OnDraw(Android.Graphics.Canvas)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_crc64b53a6f6c1e1300c1_MainActivity_1LockIconView_n_1onDraw__Landroid_graphics_Canvas_2(ptr noundef %env, ptr noundef %klass, ptr noundef %canvas) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onDraw_0_42_6000ba5, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 42, i32 noundef 100666277, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onDraw_0_42_6000ba5)
	%cb2 = load ptr, ptr @native_cb_onDraw_0_42_6000ba5, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	tail call void %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %canvas)
	ret void
}

; Method: System.SByte Android.Views.GestureDetector/SimpleOnGestureListener::n_OnSingleTapConfirmed_Landroid_view_MotionEvent__mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.GestureDetector/SimpleOnGestureListener::OnSingleTapConfirmed(Android.Views.MotionEvent)
; Implemented: System.Boolean TaoLive.Phone.MainActivity/PhoneGestureListener::OnSingleTapConfirmed(Android.Views.MotionEvent)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_1PhoneGestureListener_n_1onSingleTapConfirmed(ptr noundef %env, ptr noundef %klass, ptr noundef %e) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onSingleTapConfirmed_0_36_6000d21, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 36, i32 noundef 100666657, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onSingleTapConfirmed_0_36_6000d21)
	%cb2 = load ptr, ptr @native_cb_onSingleTapConfirmed_0_36_6000d21, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %e)
	ret i1 %1
}

; Method: System.SByte Android.Views.GestureDetector/SimpleOnGestureListener::n_OnFling_Landroid_view_MotionEvent_Landroid_view_MotionEvent_FF_mm_wrapper(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.Single,System.Single)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: System.Boolean Android.Views.GestureDetector/SimpleOnGestureListener::OnFling(Android.Views.MotionEvent,Android.Views.MotionEvent,System.Single,System.Single)
; Implemented: System.Boolean TaoLive.Phone.MainActivity/PhoneGestureListener::OnFling(Android.Views.MotionEvent,Android.Views.MotionEvent,System.Single,System.Single)
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define i1 @Java_crc64b53a6f6c1e1300c1_MainActivity_1PhoneGestureListener_n_1onFling(ptr noundef %env, ptr noundef %klass, ptr noundef %e1, ptr noundef %e2, float noundef %velocityX, float noundef %velocityY) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_onFling_0_36_6000d22, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 36, i32 noundef 100666658, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_onFling_0_36_6000d22)
	%cb2 = load ptr, ptr @native_cb_onFling_0_36_6000d22, align 8, !tbaa !3
	br label %callbackLoaded

callbackLoaded: ; preds = %loadCallback, %0
	%fn = phi ptr
		 [%cb2, %loadCallback],
		 [%cb1, %0]
	%1 = tail call noundef i1 %fn(ptr noundef %env, ptr noundef %klass, ptr noundef %e1, ptr noundef %e2, float noundef %velocityX, float noundef %velocityY)
	ret i1 %1
}

; Method: System.Void Java.Interop.TypeManager/JavaTypeManager::n_Activate_mm(System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr,System.IntPtr)
; Assembly: Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065
; Registered: none
; Implemented: none
;
; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" uwtable
define void @Java_mono_android_TypeManager_n_1activate(ptr noundef %env, ptr noundef %klass, ptr noundef %jnienv, ptr noundef %jclass, ptr noundef %typename_ptr, ptr noundef %signature_ptr) local_unnamed_addr #3
{
	%cb1 = load ptr, ptr @native_cb_activate_0_44_6002393, align 8, !tbaa !3
	%isNull = icmp eq ptr %cb1, null
	br i1 %isNull, label %loadCallback, label %callbackLoaded

loadCallback: ; preds = %0
	%get_func_ptr = load ptr, ptr @get_function_pointer, align 8, !tbaa !3
	call void %get_func_ptr(i32 noundef 104, i32 noundef 44, i32 noundef 100672403, ptr nonnull noundef align(8) dereferenceable(8) @native_cb_activate_0_44_6002393)
	%cb2 = load ptr, ptr @native_cb_activate_0_44_6002393, align 8, !tbaa !3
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
@.mm.4 = private unnamed_addr constant [140 x i8] c"Android.Widget.AdapterView/IOnItemLongClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.5 = private unnamed_addr constant [114 x i8] c"Android.Text.ITextWatcherInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.6 = private unnamed_addr constant [124 x i8] c"Android.Views.View/IOnClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.7 = private unnamed_addr constant [130 x i8] c"Android.Views.View/IOnFocusChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.8 = private unnamed_addr constant [131 x i8] c"Android.Views.View/IOnLayoutChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.9 = private unnamed_addr constant [128 x i8] c"Android.Views.View/IOnLongClickListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.10 = private unnamed_addr constant [121 x i8] c"Android.Views.View/IOnLongClickListener, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.11 = private unnamed_addr constant [124 x i8] c"Android.Views.View/IOnTouchListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.12 = private unnamed_addr constant [101 x i8] c"Java.IO.InputStream, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.13 = private unnamed_addr constant [98 x i8] c"Java.Lang.Object, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.14 = private unnamed_addr constant [102 x i8] c"Java.IO.OutputStream, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.15 = private unnamed_addr constant [108 x i8] c"Java.Lang.IRunnableInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.16 = private unnamed_addr constant [143 x i8] c"AndroidX.Media3.DataSource.ITransferListenerInvoker, Xamarin.AndroidX.Media3.DataSource, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null\00", align 1
@.mm.17 = private unnamed_addr constant [148 x i8] c"AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null\00", align 1
@.mm.18 = private unnamed_addr constant [141 x i8] c"AndroidX.Media3.ExoPlayer.Audio.IAudioSinkListener, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null\00", align 1
@.mm.19 = private unnamed_addr constant [135 x i8] c"AndroidX.Media3.Common.Audio.BaseAudioProcessor, Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null\00", align 1
@.mm.20 = private unnamed_addr constant [146 x i8] c"Android.Graphics.SurfaceTexture/IOnFrameAvailableListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.21 = private unnamed_addr constant [140 x i8] c"AndroidX.Media3.ExoPlayer.DefaultRenderersFactory, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null\00", align 1
@.mm.22 = private unnamed_addr constant [126 x i8] c"AndroidX.Media3.Common.IPlayerListener, Xamarin.AndroidX.Media3.Common, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null\00", align 1
@.mm.23 = private unnamed_addr constant [157 x i8] c"AndroidX.Media3.ExoPlayer.Video.IVideoFrameMetadataListenerInvoker, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null\00", align 1
@.mm.24 = private unnamed_addr constant [145 x i8] c"AndroidX.Media3.ExoPlayer.Analytics.IAnalyticsListener, Xamarin.AndroidX.Media3.ExoPlayer, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null\00", align 1
@.mm.25 = private unnamed_addr constant [134 x i8] c"Android.Media.MediaPlayer/IOnPreparedListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.26 = private unnamed_addr constant [130 x i8] c"Android.Media.MediaPlayer/IOnInfoListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.27 = private unnamed_addr constant [131 x i8] c"Android.Media.MediaPlayer/IOnErrorListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.28 = private unnamed_addr constant [141 x i8] c"Android.Media.MediaPlayer/IOnBufferingUpdateListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.29 = private unnamed_addr constant [136 x i8] c"Android.Media.MediaPlayer/IOnCompletionListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.30 = private unnamed_addr constant [115 x i8] c"Android.Content.BroadcastReceiver, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.31 = private unnamed_addr constant [129 x i8] c"Android.Net.ConnectivityManager/NetworkCallback, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.32 = private unnamed_addr constant [131 x i8] c"Java.Lang.Thread/IUncaughtExceptionHandlerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.33 = private unnamed_addr constant [101 x i8] c"Android.App.Service, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.34 = private unnamed_addr constant [102 x i8] c"Android.App.Activity, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.35 = private unnamed_addr constant [138 x i8] c"Android.Views.TextureView/ISurfaceTextureListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.36 = private unnamed_addr constant [135 x i8] c"Android.Views.GestureDetector/SimpleOnGestureListener, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.37 = private unnamed_addr constant [136 x i8] c"Android.Views.View/IOnAttachStateChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.38 = private unnamed_addr constant [114 x i8] c"Android.Text.Style.ClickableSpan, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.39 = private unnamed_addr constant [108 x i8] c"Android.Widget.BaseAdapter, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.40 = private unnamed_addr constant [143 x i8] c"Android.Views.ViewTreeObserver/IOnGlobalLayoutListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.41 = private unnamed_addr constant [117 x i8] c"Android.Graphics.Drawables.Drawable, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.42 = private unnamed_addr constant [100 x i8] c"Android.Views.View, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.43 = private unnamed_addr constant [105 x i8] c"Android.Views.ViewGroup, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.44 = private unnamed_addr constant [122 x i8] c"Java.Interop.TypeManager/JavaTypeManager, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=84e04ff9cfb79065\00", align 1
@.mm.45 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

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
@.MarshalMethodName.26_name = private unnamed_addr constant [120 x i8] c"n_OnItemLongClick_Landroid_widget_AdapterView_Landroid_view_View_IJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32,Int64)\00", align 1
@.MarshalMethodName.27_name = private unnamed_addr constant [76 x i8] c"n_AfterTextChanged_Landroid_text_Editable__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.28_name = private unnamed_addr constant [99 x i8] c"n_BeforeTextChanged_Ljava_lang_CharSequence_III_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,Int32)\00", align 1
@.MarshalMethodName.29_name = private unnamed_addr constant [95 x i8] c"n_OnTextChanged_Ljava_lang_CharSequence_III_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,Int32)\00", align 1
@.MarshalMethodName.30_name = private unnamed_addr constant [63 x i8] c"n_OnClick_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.31_name = private unnamed_addr constant [76 x i8] c"n_OnFocusChange_Landroid_view_View_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.32_name = private unnamed_addr constant [126 x i8] c"n_OnLayoutChange_Landroid_view_View_IIIIIIII_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,Int32,Int32,Int32,Int32,Int32,Int32)\00", align 1
@.MarshalMethodName.33_name = private unnamed_addr constant [67 x i8] c"n_OnLongClick_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.34_name = private unnamed_addr constant [91 x i8] c"n_OnLongClickUseDefaultHapticFeedback_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.35_name = private unnamed_addr constant [96 x i8] c"n_OnTouch_Landroid_view_View_Landroid_view_MotionEvent__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.36_name = private unnamed_addr constant [34 x i8] c"n_Close_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.37_name = private unnamed_addr constant [33 x i8] c"n_Read_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.38_name = private unnamed_addr constant [47 x i8] c"n_Read_arrayB_mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.39_name = private unnamed_addr constant [61 x i8] c"n_Read_arrayBII_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.40_name = private unnamed_addr constant [61 x i8] c"n_Equals_Ljava_lang_Object__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.41_name = private unnamed_addr constant [40 x i8] c"n_GetHashCode_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.42_name = private unnamed_addr constant [37 x i8] c"n_ToString_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.43_name = private unnamed_addr constant [34 x i8] c"n_Flush_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.44_name = private unnamed_addr constant [48 x i8] c"n_Write_arrayB_mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.45_name = private unnamed_addr constant [62 x i8] c"n_Write_arrayBII_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.46_name = private unnamed_addr constant [42 x i8] c"n_Write_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.47_name = private unnamed_addr constant [32 x i8] c"n_Run_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.48_name = private unnamed_addr constant [152 x i8] c"n_OnBytesTransferred_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_ZI_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte,Int32)\00", align 1
@.MarshalMethodName.49_name = private unnamed_addr constant [140 x i8] c"n_OnTransferEnd_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.50_name = private unnamed_addr constant [149 x i8] c"n_OnTransferInitializing_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.51_name = private unnamed_addr constant [142 x i8] c"n_OnTransferStart_Landroidx_media3_datasource_DataSource_Landroidx_media3_datasource_DataSpec_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.52_name = private unnamed_addr constant [52 x i8] c"n_OnPositionDiscontinuity_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.53_name = private unnamed_addr constant [64 x i8] c"n_OnSkipSilenceEnabledChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.54_name = private unnamed_addr constant [61 x i8] c"n_OnUnderrun_IJJ_mm_wrapper(IntPtr,IntPtr,Int32,Int64,Int64)\00", align 1
@.MarshalMethodName.55_name = private unnamed_addr constant [55 x i8] c"n_OnAudioCapabilitiesChanged_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.56_name = private unnamed_addr constant [60 x i8] c"n_OnAudioSessionIdChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.57_name = private unnamed_addr constant [74 x i8] c"n_OnAudioSinkError_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.58_name = private unnamed_addr constant [120 x i8] c"n_OnAudioTrackInitialized_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.59_name = private unnamed_addr constant [117 x i8] c"n_OnAudioTrackReleased_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.60_name = private unnamed_addr constant [52 x i8] c"n_OnOffloadBufferEmptying_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.61_name = private unnamed_addr constant [48 x i8] c"n_OnOffloadBufferFull_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.62_name = private unnamed_addr constant [56 x i8] c"n_OnPositionAdvancing_J_mm_wrapper(IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.63_name = private unnamed_addr constant [45 x i8] c"n_OnSilenceSkipped_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.64_name = private unnamed_addr constant [105 x i8] c"n_OnConfigure_Landroidx_media3_common_audio_AudioProcessor_AudioFormat__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.65_name = private unnamed_addr constant [68 x i8] c"n_QueueInput_Ljava_nio_ByteBuffer__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.66_name = private unnamed_addr constant [47 x i8] c"n_OnQueueEndOfStream_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.67_name = private unnamed_addr constant [104 x i8] c"n_OnFlush_Landroidx_media3_common_audio_AudioProcessor_StreamMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.68_name = private unnamed_addr constant [36 x i8] c"n_OnReset_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.69_name = private unnamed_addr constant [86 x i8] c"n_OnFrameAvailable_Landroid_graphics_SurfaceTexture__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.70_name = private unnamed_addr constant [90 x i8] c"n_BuildAudioSink_Landroid_content_Context_ZZ_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte,SByte)\00", align 1
@.MarshalMethodName.71_name = private unnamed_addr constant [101 x i8] c"n_OnAudioAttributesChanged_Landroidx_media3_common_AudioAttributes__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.72_name = private unnamed_addr constant [103 x i8] c"n_OnAvailableCommandsChanged_Landroidx_media3_common_Player_Commands__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.73_name = private unnamed_addr constant [81 x i8] c"n_OnCues_Landroidx_media3_common_text_CueGroup__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.74_name = private unnamed_addr constant [69 x i8] c"n_OnCuesDeprecated_Ljava_util_List__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.75_name = private unnamed_addr constant [91 x i8] c"n_OnDeviceInfoChanged_Landroidx_media3_common_DeviceInfo__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.76_name = private unnamed_addr constant [65 x i8] c"n_OnDeviceVolumeChanged_IZ_mm_wrapper(IntPtr,IntPtr,Int32,SByte)\00", align 1
@.MarshalMethodName.77_name = private unnamed_addr constant [121 x i8] c"n_OnEvents_Landroidx_media3_common_Player_Landroidx_media3_common_Player_Events__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.78_name = private unnamed_addr constant [55 x i8] c"n_OnIsLoadingChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.79_name = private unnamed_addr constant [55 x i8] c"n_OnIsPlayingChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.80_name = private unnamed_addr constant [53 x i8] c"n_OnLoadingChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.81_name = private unnamed_addr constant [71 x i8] c"n_OnMaxSeekToPreviousPositionChanged_J_mm_wrapper(IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.82_name = private unnamed_addr constant [99 x i8] c"n_OnMediaItemTransition_Landroidx_media3_common_MediaItem_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.83_name = private unnamed_addr constant [97 x i8] c"n_OnMediaMetadataChanged_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.84_name = private unnamed_addr constant [80 x i8] c"n_OnMetadata_Landroidx_media3_common_Metadata__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.85_name = private unnamed_addr constant [66 x i8] c"n_OnPlayWhenReadyChanged_ZI_mm_wrapper(IntPtr,IntPtr,SByte,Int32)\00", align 1
@.MarshalMethodName.86_name = private unnamed_addr constant [107 x i8] c"n_OnPlaybackParametersChanged_Landroidx_media3_common_PlaybackParameters__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.87_name = private unnamed_addr constant [59 x i8] c"n_OnPlaybackStateChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.88_name = private unnamed_addr constant [71 x i8] c"n_OnPlaybackSuppressionReasonChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.89_name = private unnamed_addr constant [92 x i8] c"n_OnPlayerError_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.90_name = private unnamed_addr constant [99 x i8] c"n_OnPlayerErrorChanged_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.91_name = private unnamed_addr constant [64 x i8] c"n_OnPlayerStateChanged_ZI_mm_wrapper(IntPtr,IntPtr,SByte,Int32)\00", align 1
@.MarshalMethodName.92_name = private unnamed_addr constant [100 x i8] c"n_OnPlaylistMetadataChanged_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.93_name = private unnamed_addr constant [162 x i8] c"n_OnPositionDiscontinuity_Landroidx_media3_common_Player_PositionInfo_Landroidx_media3_common_Player_PositionInfo_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.94_name = private unnamed_addr constant [49 x i8] c"n_OnRenderedFirstFrame_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.95_name = private unnamed_addr constant [56 x i8] c"n_OnRepeatModeChanged_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.96_name = private unnamed_addr constant [63 x i8] c"n_OnSeekBackIncrementChanged_J_mm_wrapper(IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.97_name = private unnamed_addr constant [66 x i8] c"n_OnSeekForwardIncrementChanged_J_mm_wrapper(IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.98_name = private unnamed_addr constant [64 x i8] c"n_OnShuffleModeEnabledChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.99_name = private unnamed_addr constant [64 x i8] c"n_OnSurfaceSizeChanged_II_mm_wrapper(IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.100_name = private unnamed_addr constant [94 x i8] c"n_OnTimelineChanged_Landroidx_media3_common_Timeline_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.101_name = private unnamed_addr constant [119 x i8] c"n_OnTrackSelectionParametersChanged_Landroidx_media3_common_TrackSelectionParameters__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.102_name = private unnamed_addr constant [83 x i8] c"n_OnTracksChanged_Landroidx_media3_common_Tracks__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.103_name = private unnamed_addr constant [89 x i8] c"n_OnVideoSizeChanged_Landroidx_media3_common_VideoSize__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.104_name = private unnamed_addr constant [53 x i8] c"n_OnVolumeChanged_F_mm_wrapper(IntPtr,IntPtr,Single)\00", align 1
@.MarshalMethodName.105_name = private unnamed_addr constant [145 x i8] c"n_OnVideoFrameAboutToBeRendered_JJLandroidx_media3_common_Format_Landroid_media_MediaFormat__mm_wrapper(IntPtr,IntPtr,Int64,Int64,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.106_name = private unnamed_addr constant [173 x i8] c"n_OnAudioAttributesChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_AudioAttributes__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.107_name = private unnamed_addr constant [147 x i8] c"n_OnAudioCodecError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.108_name = private unnamed_addr constant [169 x i8] c"n_OnAudioDecoderInitializedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_J_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.109_name = private unnamed_addr constant [166 x i8] c"n_OnAudioDecoderInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_JJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64,Int64)\00", align 1
@.MarshalMethodName.110_name = private unnamed_addr constant [149 x i8] c"n_OnAudioDecoderReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.111_name = private unnamed_addr constant [167 x i8] c"n_OnAudioDisabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.112_name = private unnamed_addr constant [166 x i8] c"n_OnAudioEnabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.113_name = private unnamed_addr constant [222 x i8] c"n_OnAudioInputFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Format_Landroidx_media3_exoplayer_DecoderReuseEvaluation__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.114_name = private unnamed_addr constant [133 x i8] c"n_OnAudioPositionAdvancing_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.115_name = private unnamed_addr constant [132 x i8] c"n_OnAudioSessionIdChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.116_name = private unnamed_addr constant [146 x i8] c"n_OnAudioSinkError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.117_name = private unnamed_addr constant [192 x i8] c"n_OnAudioTrackInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.118_name = private unnamed_addr constant [189 x i8] c"n_OnAudioTrackReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_audio_AudioSink_AudioTrackConfig__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.119_name = private unnamed_addr constant [138 x i8] c"n_OnAudioUnderrun_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJJ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int64,Int64)\00", align 1
@.MarshalMethodName.120_name = private unnamed_addr constant [175 x i8] c"n_OnAvailableCommandsChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Player_Commands__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.121_name = private unnamed_addr constant [142 x i8] c"n_OnBandwidthEstimate_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJJ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int64,Int64)\00", align 1
@.MarshalMethodName.122_name = private unnamed_addr constant [153 x i8] c"n_OnCues_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_text_CueGroup__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.123_name = private unnamed_addr constant [141 x i8] c"n_OnCuesDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_util_List__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.124_name = private unnamed_addr constant [163 x i8] c"n_OnDeviceInfoChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_DeviceInfo__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.125_name = private unnamed_addr constant [137 x i8] c"n_OnDeviceVolumeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IZ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,SByte)\00", align 1
@.MarshalMethodName.126_name = private unnamed_addr constant [182 x i8] c"n_OnDownstreamFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.127_name = private unnamed_addr constant [117 x i8] c"n_OnDrmKeysLoaded_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.128_name = private unnamed_addr constant [171 x i8] c"n_OnDrmKeysLoaded2_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_drm_KeyRequestInfo__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.129_name = private unnamed_addr constant [118 x i8] c"n_OnDrmKeysRemoved_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.130_name = private unnamed_addr constant [119 x i8] c"n_OnDrmKeysRestored_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.131_name = private unnamed_addr constant [132 x i8] c"n_OnDrmSessionAcquiredDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.132_name = private unnamed_addr constant [129 x i8] c"n_OnDrmSessionAcquired_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.133_name = private unnamed_addr constant [154 x i8] c"n_OnDrmSessionManagerError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.134_name = private unnamed_addr constant [122 x i8] c"n_OnDrmSessionReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.135_name = private unnamed_addr constant [137 x i8] c"n_OnDroppedSeeksWhileScrubbing_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.136_name = private unnamed_addr constant [136 x i8] c"n_OnDroppedVideoFrames_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IJ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int64)\00", align 1
@.MarshalMethodName.137_name = private unnamed_addr constant [145 x i8] c"n_OnEvents_Landroidx_media3_common_Player_Landroidx_media3_exoplayer_analytics_AnalyticsListener_Events__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.138_name = private unnamed_addr constant [127 x i8] c"n_OnIsLoadingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.139_name = private unnamed_addr constant [127 x i8] c"n_OnIsPlayingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.140_name = private unnamed_addr constant [226 x i8] c"n_OnLoadCanceled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.141_name = private unnamed_addr constant [227 x i8] c"n_OnLoadCompleted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.142_name = private unnamed_addr constant [258 x i8] c"n_OnLoadError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData_Ljava_io_IOException_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.143_name = private unnamed_addr constant [232 x i8] c"n_OnLoadStarted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_LoadEventInfo_Landroidx_media3_exoplayer_source_MediaLoadData_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.144_name = private unnamed_addr constant [125 x i8] c"n_OnLoadingChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.145_name = private unnamed_addr constant [143 x i8] c"n_OnMaxSeekToPreviousPositionChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.146_name = private unnamed_addr constant [171 x i8] c"n_OnMediaItemTransition_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaItem_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.147_name = private unnamed_addr constant [169 x i8] c"n_OnMediaMetadataChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.148_name = private unnamed_addr constant [152 x i8] c"n_OnMetadata_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Metadata__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.149_name = private unnamed_addr constant [138 x i8] c"n_OnPlayWhenReadyChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_ZI_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte,Int32)\00", align 1
@.MarshalMethodName.150_name = private unnamed_addr constant [179 x i8] c"n_OnPlaybackParametersChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackParameters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.151_name = private unnamed_addr constant [131 x i8] c"n_OnPlaybackStateChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.152_name = private unnamed_addr constant [143 x i8] c"n_OnPlaybackSuppressionReasonChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.153_name = private unnamed_addr constant [164 x i8] c"n_OnPlayerError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.154_name = private unnamed_addr constant [171 x i8] c"n_OnPlayerErrorChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_PlaybackException__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.155_name = private unnamed_addr constant [118 x i8] c"n_OnPlayerReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.156_name = private unnamed_addr constant [136 x i8] c"n_OnPlayerStateChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_ZI_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte,Int32)\00", align 1
@.MarshalMethodName.157_name = private unnamed_addr constant [172 x i8] c"n_OnPlaylistMetadataChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_MediaMetadata__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.158_name = private unnamed_addr constant [234 x i8] c"n_OnPositionDiscontinuity_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Player_PositionInfo_Landroidx_media3_common_Player_PositionInfo_I_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.159_name = private unnamed_addr constant [142 x i8] c"n_OnPositionDiscontinuityDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.160_name = private unnamed_addr constant [154 x i8] c"n_OnRenderedFirstFrame_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Object_J_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.161_name = private unnamed_addr constant [145 x i8] c"n_OnRendererReadyChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IIZ_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,SByte)\00", align 1
@.MarshalMethodName.162_name = private unnamed_addr constant [128 x i8] c"n_OnRepeatModeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.163_name = private unnamed_addr constant [135 x i8] c"n_OnSeekBackIncrementChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.164_name = private unnamed_addr constant [138 x i8] c"n_OnSeekForwardIncrementChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_J_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.165_name = private unnamed_addr constant [115 x i8] c"n_OnSeekStarted_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.166_name = private unnamed_addr constant [129 x i8] c"n_OnShuffleModeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.167_name = private unnamed_addr constant [136 x i8] c"n_OnSkipSilenceEnabledChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Z_mm_wrapper(IntPtr,IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.168_name = private unnamed_addr constant [136 x i8] c"n_OnSurfaceSizeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.169_name = private unnamed_addr constant [126 x i8] c"n_OnTimelineChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.170_name = private unnamed_addr constant [191 x i8] c"n_OnTrackSelectionParametersChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_TrackSelectionParameters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.171_name = private unnamed_addr constant [155 x i8] c"n_OnTracksChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Tracks__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.172_name = private unnamed_addr constant [176 x i8] c"n_OnUpstreamDiscarded_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_source_MediaLoadData__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.173_name = private unnamed_addr constant [147 x i8] c"n_OnVideoCodecError_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_Exception__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.174_name = private unnamed_addr constant [169 x i8] c"n_OnVideoDecoderInitializedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_J_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64)\00", align 1
@.MarshalMethodName.175_name = private unnamed_addr constant [166 x i8] c"n_OnVideoDecoderInitialized_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String_JJ_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Int64,Int64)\00", align 1
@.MarshalMethodName.176_name = private unnamed_addr constant [149 x i8] c"n_OnVideoDecoderReleased_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Ljava_lang_String__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.177_name = private unnamed_addr constant [167 x i8] c"n_OnVideoDisabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.178_name = private unnamed_addr constant [166 x i8] c"n_OnVideoEnabled_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_exoplayer_DecoderCounters__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.179_name = private unnamed_addr constant [144 x i8] c"n_OnVideoFrameProcessingOffset_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_JI_mm_wrapper(IntPtr,IntPtr,IntPtr,Int64,Int32)\00", align 1
@.MarshalMethodName.180_name = private unnamed_addr constant [222 x i8] c"n_OnVideoInputFormatChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_Format_Landroidx_media3_exoplayer_DecoderReuseEvaluation__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.181_name = private unnamed_addr constant [161 x i8] c"n_OnVideoSizeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_Landroidx_media3_common_VideoSize__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.182_name = private unnamed_addr constant [159 x i8] c"n_OnVideoSizeChangedDeprecated_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_IIIF_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32,Int32,Single)\00", align 1
@.MarshalMethodName.183_name = private unnamed_addr constant [125 x i8] c"n_OnVolumeChanged_Landroidx_media3_exoplayer_analytics_AnalyticsListener_EventTime_F_mm_wrapper(IntPtr,IntPtr,IntPtr,Single)\00", align 1
@.MarshalMethodName.184_name = private unnamed_addr constant [74 x i8] c"n_OnPrepared_Landroid_media_MediaPlayer__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.185_name = private unnamed_addr constant [84 x i8] c"n_OnInfo_Landroid_media_MediaPlayer_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.186_name = private unnamed_addr constant [85 x i8] c"n_OnError_Landroid_media_MediaPlayer_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.187_name = private unnamed_addr constant [88 x i8] c"n_OnBufferingUpdate_Landroid_media_MediaPlayer_I_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.188_name = private unnamed_addr constant [76 x i8] c"n_OnCompletion_Landroid_media_MediaPlayer__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.189_name = private unnamed_addr constant [102 x i8] c"n_OnReceive_Landroid_content_Context_Landroid_content_Intent__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.190_name = private unnamed_addr constant [69 x i8] c"n_OnAvailable_Landroid_net_Network__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.191_name = private unnamed_addr constant [64 x i8] c"n_OnLost_Landroid_net_Network__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.192_name = private unnamed_addr constant [100 x i8] c"n_UncaughtException_Ljava_lang_Thread_Ljava_lang_Throwable__mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.193_name = private unnamed_addr constant [67 x i8] c"n_OnBind_Landroid_content_Intent__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.194_name = private unnamed_addr constant [89 x i8] c"n_OnStartCommand_Landroid_content_Intent_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.195_name = private unnamed_addr constant [64 x i8] c"n_OnCreate_Landroid_os_Bundle__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.196_name = private unnamed_addr constant [37 x i8] c"n_OnResume_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.197_name = private unnamed_addr constant [36 x i8] c"n_OnPause_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.198_name = private unnamed_addr constant [108 x i8] c"n_OnPictureInPictureModeChanged_ZLandroid_content_res_Configuration__mm_wrapper(IntPtr,IntPtr,SByte,IntPtr)\00", align 1
@.MarshalMethodName.199_name = private unnamed_addr constant [35 x i8] c"n_OnStop_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.200_name = private unnamed_addr constant [49 x i8] c"n_OnTrimMemory_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.201_name = private unnamed_addr constant [38 x i8] c"n_OnDestroy_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.202_name = private unnamed_addr constant [57 x i8] c"n_OnWindowFocusChanged_Z_mm_wrapper(IntPtr,IntPtr,SByte)\00", align 1
@.MarshalMethodName.203_name = private unnamed_addr constant [94 x i8] c"n_OnConfigurationChanged_Landroid_content_res_Configuration__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.204_name = private unnamed_addr constant [42 x i8] c"n_OnBackPressed_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.205_name = private unnamed_addr constant [76 x i8] c"n_OnKeyDown_ILandroid_view_KeyEvent__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr)\00", align 1
@.MarshalMethodName.206_name = private unnamed_addr constant [74 x i8] c"n_OnKeyUp_ILandroid_view_KeyEvent__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr)\00", align 1
@.MarshalMethodName.207_name = private unnamed_addr constant [81 x i8] c"n_OnKeyLongPress_ILandroid_view_KeyEvent__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr)\00", align 1
@.MarshalMethodName.208_name = private unnamed_addr constant [109 x i8] c"n_OnSurfaceTextureAvailable_Landroid_graphics_SurfaceTexture_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.209_name = private unnamed_addr constant [95 x i8] c"n_OnSurfaceTextureDestroyed_Landroid_graphics_SurfaceTexture__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.210_name = private unnamed_addr constant [111 x i8] c"n_OnSurfaceTextureSizeChanged_Landroid_graphics_SurfaceTexture_II_mm_wrapper(IntPtr,IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.211_name = private unnamed_addr constant [93 x i8] c"n_OnSurfaceTextureUpdated_Landroid_graphics_SurfaceTexture__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.212_name = private unnamed_addr constant [69 x i8] c"n_OnDown_Landroid_view_MotionEvent__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.213_name = private unnamed_addr constant [120 x i8] c"n_OnScroll_Landroid_view_MotionEvent_Landroid_view_MotionEvent_FF_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Single,Single)\00", align 1
@.MarshalMethodName.214_name = private unnamed_addr constant [74 x i8] c"n_OnLongPress_Landroid_view_MotionEvent__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.215_name = private unnamed_addr constant [78 x i8] c"n_OnViewAttachedToWindow_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.216_name = private unnamed_addr constant [80 x i8] c"n_OnViewDetachedFromWindow_Landroid_view_View__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.217_name = private unnamed_addr constant [76 x i8] c"n_UpdateDrawState_Landroid_text_TextPaint__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.218_name = private unnamed_addr constant [37 x i8] c"n_GetCount_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.219_name = private unnamed_addr constant [44 x i8] c"n_GetItem_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.220_name = private unnamed_addr constant [46 x i8] c"n_GetItemId_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.221_name = private unnamed_addr constant [101 x i8] c"n_GetView_ILandroid_view_View_Landroid_view_ViewGroup__mm_wrapper(IntPtr,IntPtr,Int32,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.222_name = private unnamed_addr constant [43 x i8] c"n_OnGlobalLayout_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.223_name = private unnamed_addr constant [66 x i8] c"n_Draw_Landroid_graphics_Canvas__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.224_name = private unnamed_addr constant [45 x i8] c"n_SetAlpha_I_mm_wrapper(IntPtr,IntPtr,Int32)\00", align 1
@.MarshalMethodName.225_name = private unnamed_addr constant [81 x i8] c"n_SetColorFilter_Landroid_graphics_ColorFilter__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.226_name = private unnamed_addr constant [39 x i8] c"n_GetOpacity_mm_wrapper(IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.227_name = private unnamed_addr constant [53 x i8] c"n_OnMeasure_II_mm_wrapper(IntPtr,IntPtr,Int32,Int32)\00", align 1
@.MarshalMethodName.228_name = private unnamed_addr constant [73 x i8] c"n_OnLayout_ZIIII_mm_wrapper(IntPtr,IntPtr,SByte,Int32,Int32,Int32,Int32)\00", align 1
@.MarshalMethodName.229_name = private unnamed_addr constant [68 x i8] c"n_OnDraw_Landroid_graphics_Canvas__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.230_name = private unnamed_addr constant [83 x i8] c"n_OnSingleTapConfirmed_Landroid_view_MotionEvent__mm_wrapper(IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.231_name = private unnamed_addr constant [119 x i8] c"n_OnFling_Landroid_view_MotionEvent_Landroid_view_MotionEvent_FF_mm_wrapper(IntPtr,IntPtr,IntPtr,IntPtr,Single,Single)\00", align 1
@.MarshalMethodName.232_name = private unnamed_addr constant [57 x i8] c"n_Activate_mm(IntPtr,IntPtr,IntPtr,IntPtr,IntPtr,IntPtr)\00", align 1
@.MarshalMethodName.233_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: "no-trapping-math"="true" noreturn nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { memory(write, argmem: none, inaccessiblemem: none) "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" nofree norecurse nosync nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { "no-trapping-math"="true" noreturn nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" }
attributes #3 = { "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" uwtable }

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
