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

@assembly_image_cache = dso_local local_unnamed_addr global [215 x ptr] zeroinitializer, align 4

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [645 x i32] [
	i32 u0x0027eb9e, ; 0: System.Net.NetworkInformation.dll => 70
	i32 u0x00345a11, ; 1: lib_System.Net.Requests.dll.so => 74
	i32 u0x009b21bb, ; 2: System.Net.NameResolution.dll => 69
	i32 u0x00e0bbf7, ; 3: lib_System.Xml.XmlSerializer.dll.so => 166
	i32 u0x00efe298, ; 4: System.Runtime.Intrinsics.dll => 111
	i32 u0x0119bc86, ; 5: lib_Microsoft.Extensions.DependencyInjection.Abstractions.dll.so => 180
	i32 u0x01aa4d71, ; 6: TaoLive.Kernel.Android => 208
	i32 u0x01cdfed1, ; 7: System.Linq.AsyncEnumerable => 59
	i32 u0x0211b5dc, ; 8: Xamarin.Google.Guava.ListenableFuture.dll => 201
	i32 u0x02139ac3, ; 9: System.IO.FileSystem.DriveInfo => 48
	i32 u0x024d836b, ; 10: Xamarin.AndroidX.Media3.Database => 192
	i32 u0x025a8054, ; 11: System.Net.WebSockets.dll => 83
	i32 u0x028aa24d, ; 12: System.Threading.Thread => 149
	i32 u0x02d3d52d, ; 13: TaoLive.Services => 213
	i32 u0x03f75868, ; 14: System.Diagnostics.StackTrace => 30
	i32 u0x0410f24b, ; 15: System.Security.Cryptography.Primitives => 127
	i32 u0x048d6599, ; 16: TaoLive.Contracts.dll => 206
	i32 u0x04e7b0a1, ; 17: System.Runtime.CompilerServices.VisualC.dll => 105
	i32 u0x056606a6, ; 18: lib_System.Collections.NonGeneric.dll.so => 10
	i32 u0x0621fa55, ; 19: lib_System.Net.ServerSentEvents.dll.so => 76
	i32 u0x065dd880, ; 20: lib_System.Linq.Queryable.dll.so => 62
	i32 u0x06e4e181, ; 21: lib_Xamarin.Google.Guava.ListenableFuture.dll.so => 201
	i32 u0x06ee56d3, ; 22: lib_System.Net.Mail.dll.so => 68
	i32 u0x06ffddbc, ; 23: System.Runtime.InteropServices => 110
	i32 u0x074aea82, ; 24: System.Threading.Channels.dll => 143
	i32 u0x0772c6a7, ; 25: lib_System.Diagnostics.TextWriterTraceListener.dll.so => 31
	i32 u0x077fad6c, ; 26: lib_TaoLive.Playback.dll.so => 209
	i32 u0x0881c32f, ; 27: System.Net.WebHeaderCollection => 80
	i32 u0x08f064cf, ; 28: System.Security.Cryptography.Primitives.dll => 127
	i32 u0x096d9aa8, ; 29: Xamarin.AndroidX.Media3.Container.dll => 191
	i32 u0x097ed3c0, ; 30: System.ComponentModel.Annotations => 13
	i32 u0x098905a2, ; 31: lib_Xamarin.AndroidX.Concurrent.Futures.dll.so => 188
	i32 u0x0a81994f, ; 32: System.ServiceProcess => 135
	i32 u0x0afca281, ; 33: System.ValueTuple.dll => 155
	i32 u0x0b0de1c3, ; 34: lib_System.Xml.XPath.XDocument.dll.so => 163
	i32 u0x0b63b1e1, ; 35: lib_System.Net.Http.Json.dll.so => 65
	i32 u0x0ba8e231, ; 36: lib_System.Net.ServicePoint.dll.so => 77
	i32 u0x0c38ff48, ; 37: System.ComponentModel => 18
	i32 u0x0cbc4dce, ; 38: System.Threading.AccessControl.dll => 142
	i32 u0x0cfa66a6, ; 39: lib_System.IO.Compression.FileSystem.dll.so => 44
	i32 u0x0d1f8edb, ; 40: System.Diagnostics.Debug => 26
	i32 u0x0dc10265, ; 41: Microsoft.CSharp.dll => 1
	i32 u0x0dcb05c4, ; 42: System.Linq.Parallel => 61
	i32 u0x0dd133ce, ; 43: System.Globalization => 42
	i32 u0x0e3c65a0, ; 44: lib_System.Threading.AccessControl.dll.so => 142
	i32 u0x0eb2f8c5, ; 45: System.Reflection.Emit.Lightweight => 94
	i32 u0x0ec71be0, ; 46: lib_System.Security.SecureString.dll.so => 132
	i32 u0x0fdffcc7, ; 47: Xamarin.Google.Guava.FailureAccess.dll => 200
	i32 u0x107abf20, ; 48: System.Threading.Timer.dll => 151
	i32 u0x10c1d9f6, ; 49: lib_System.Data.DataSetExtensions.dll.so => 23
	i32 u0x1159791e, ; 50: System.IO.Pipes.AccessControl.dll => 55
	i32 u0x11d123fd, ; 51: System.Net.Ping.dll => 71
	i32 u0x132b30dd, ; 52: System.Numerics => 86
	i32 u0x136bf828, ; 53: lib_System.Runtime.dll.so => 119
	i32 u0x14afd810, ; 54: SQLitePCLRaw.lib.e_sqlite3.android.dll => 183
	i32 u0x14eaf2a7, ; 55: lib_System.ComponentModel.Annotations.dll.so => 13
	i32 u0x15766b7b, ; 56: System.ServiceModel.Web => 134
	i32 u0x15e184df, ; 57: lib_System.Runtime.Loader.dll.so => 112
	i32 u0x15ebe147, ; 58: System.IO.Pipes => 56
	i32 u0x1658bf94, ; 59: System.Transactions.Local => 153
	i32 u0x16646418, ; 60: System.Net.ServicePoint.dll => 77
	i32 u0x16a510e1, ; 61: System.Threading.Thread.dll => 149
	i32 u0x16d476c4, ; 62: System.IO.Hashing.dll => 176
	i32 u0x16fe439a, ; 63: System.Memory.dll => 64
	i32 u0x1766c1f7, ; 64: System.Threading.ThreadPool.dll => 150
	i32 u0x17969339, ; 65: _Microsoft.Android.Resource.Designer => 214
	i32 u0x180c08d0, ; 66: WindowsBase => 169
	i32 u0x198cd3eb, ; 67: lib_System.Security.Cryptography.Encoding.dll.so => 125
	i32 u0x1a61054f, ; 68: System.Collections => 12
	i32 u0x1ae969b2, ; 69: System.Security.Cryptography.X509Certificates => 128
	i32 u0x1b317bfd, ; 70: System.Web.HttpUtility.dll => 156
	i32 u0x1b5932ea, ; 71: lib_Mono.Android.Runtime.dll.so => 174
	i32 u0x1b611806, ; 72: System.Runtime.Serialization.Primitives.dll => 116
	i32 u0x1bc4415d, ; 73: mscorlib => 170
	i32 u0x1bc6ffe7, ; 74: lib_Java.Interop.dll.so => 172
	i32 u0x1bff388e, ; 75: System.dll => 168
	i32 u0x1c78d08a, ; 76: lib_System.Private.Uri.dll.so => 89
	i32 u0x1d4d8185, ; 77: lib_System.Runtime.Serialization.dll.so => 118
	i32 u0x1dbae811, ; 78: System.ObjectModel => 87
	i32 u0x1f1dceb7, ; 79: lib_System.Security.Cryptography.Primitives.dll.so => 127
	i32 u0x1f443e2d, ; 80: lib_System.AppContext.dll.so => 6
	i32 u0x1f6088c2, ; 81: System.Transactions.dll => 154
	i32 u0x1f9b4faa, ; 82: System.Linq.Queryable => 62
	i32 u0x20303736, ; 83: System.IO.FileSystem.dll => 51
	i32 u0x2080b118, ; 84: System.Runtime.Extensions => 106
	i32 u0x20924146, ; 85: System.Runtime.Serialization.Xml => 117
	i32 u0x20bbb280, ; 86: System.Globalization.Calendars => 40
	i32 u0x2116ab2f, ; 87: Xamarin.JSpecify.dll => 203
	i32 u0x22697083, ; 88: System.Security.Cryptography.Cng => 123
	i32 u0x2386616a, ; 89: lib_System.ServiceModel.Web.dll.so => 134
	i32 u0x2397454a, ; 90: lib_System.Collections.Specialized.dll.so => 11
	i32 u0x23d83352, ; 91: System.IO.IsolatedStorage.dll => 52
	i32 u0x23eaab34, ; 92: lib_System.Core.dll.so => 21
	i32 u0x24154ecb, ; 93: System.IO.Compression.FileSystem => 44
	i32 u0x2459aaf0, ; 94: lib_System.Net.Sockets.dll.so => 78
	i32 u0x2493d7b9, ; 95: System.Security.Cryptography.Algorithms => 122
	i32 u0x24a354d9, ; 96: Xamarin.AndroidX.Media3.ExoPlayer.Hls => 196
	i32 u0x262968a7, ; 97: lib_System.Reflection.Extensions.dll.so => 96
	i32 u0x2660a755, ; 98: System.Net => 84
	i32 u0x27787397, ; 99: System.Text.Encodings.Web.dll => 139
	i32 u0x27b53050, ; 100: lib_System.Data.Common.dll.so => 22
	i32 u0x2814a96c, ; 101: System.Collections.Concurrent => 8
	i32 u0x282acf5e, ; 102: lib_System.IO.FileSystem.dll.so => 51
	i32 u0x28bdabca, ; 103: System.Net.Security => 75
	i32 u0x28ecc4dd, ; 104: Xamarin.AndroidX.Media3.Common => 190
	i32 u0x29293ff5, ; 105: System.Xml.Linq.dll => 159
	i32 u0x295a9e3d, ; 106: System.Windows => 158
	i32 u0x296c7566, ; 107: lib_System.Xml.dll.so => 167
	i32 u0x29af2b3b, ; 108: System.Reflection.Emit => 95
	i32 u0x29bd7e5b, ; 109: Xamarin.Jetbrains.Annotations => 202
	i32 u0x29be9df3, ; 110: System.IO.Compression.ZipFile => 45
	i32 u0x2b15ed29, ; 111: System.Runtime.Loader.dll => 112
	i32 u0x2ba1ca8c, ; 112: lib_System.Security.dll.so => 133
	i32 u0x2bd14e96, ; 113: System.Security.SecureString.dll => 132
	i32 u0x2ca248c0, ; 114: SQLitePCLRaw.batteries_v2 => 181
	i32 u0x2cd6293c, ; 115: System.Diagnostics.Contracts.dll => 25
	i32 u0x2d322560, ; 116: lib_System.Xml.XmlDocument.dll.so => 165
	i32 u0x2d445acd, ; 117: System.Net.Requests => 74
	i32 u0x2d745423, ; 118: System.IO.Pipes.dll => 56
	i32 u0x2dfd1dfe, ; 119: TaoLive.Tv.dll => 0
	i32 u0x2e394f87, ; 120: System.IO.Compression => 46
	i32 u0x2eec5558, ; 121: lib_System.Reflection.dll.so => 100
	i32 u0x2f0fe5eb, ; 122: lib_System.Reflection.DispatchProxy.dll.so => 92
	i32 u0x2f8ac1c8, ; 123: lib_TaoLive.Session.dll.so => 211
	i32 u0x2ff6fb9f, ; 124: System.Data.Common => 22
	i32 u0x30a0e95c, ; 125: lib_System.Threading.Thread.dll.so => 149
	i32 u0x31122bf6, ; 126: lib_Xamarin.AndroidX.Media3.Database.dll.so => 192
	i32 u0x311247b5, ; 127: System.Private.Uri.dll => 89
	i32 u0x317d5b75, ; 128: System.IO.Compression.Brotli => 43
	i32 u0x31a103c6, ; 129: System.Xml.XPath.dll => 164
	i32 u0x31b69d60, ; 130: System.Net.Quic => 73
	i32 u0x340ac0b8, ; 131: Microsoft.VisualBasic => 3
	i32 u0x34505120, ; 132: System.Globalization.dll => 42
	i32 u0x3463c971, ; 133: System.Net.Http.Json => 65
	i32 u0x34a30d77, ; 134: System.IO.Hashing => 176
	i32 u0x34a66c56, ; 135: lib_System.IO.Pipes.dll.so => 56
	i32 u0x351454c7, ; 136: lib_SQLitePCLRaw.lib.e_sqlite3.android.dll.so => 183
	i32 u0x352e5794, ; 137: lib_Xamarin.Google.ErrorProne.Annotations.dll.so => 198
	i32 u0x35e25008, ; 138: System.ComponentModel.Primitives.dll => 16
	i32 u0x3612ff2c, ; 139: lib_System.IO.dll.so => 58
	i32 u0x364e69a3, ; 140: System.IO.MemoryMappedFiles.dll => 53
	i32 u0x369fd50c, ; 141: lib_TaoLive.Tv.dll.so => 0
	i32 u0x36e9595b, ; 142: lib_System.Transactions.dll.so => 154
	i32 u0x3703cbbc, ; 143: lib_Xamarin.Google.Guava.dll.so => 199
	i32 u0x370eff4f, ; 144: lib_System.Globalization.Extensions.dll.so => 41
	i32 u0x3751ef41, ; 145: Xamarin.Google.Guava.ListenableFuture => 201
	i32 u0x3787b992, ; 146: lib_System.ComponentModel.DataAnnotations.dll.so => 14
	i32 u0x38c136f7, ; 147: System.Runtime.InteropServices.JavaScript.dll => 108
	i32 u0x39481653, ; 148: lib_mscorlib.dll.so => 170
	i32 u0x3a20ecf3, ; 149: System.Diagnostics.Tracing => 34
	i32 u0x3a2aaa1d, ; 150: System.Xml.XDocument => 162
	i32 u0x3acd0267, ; 151: System.Private.DataContractSerialization.dll => 88
	i32 u0x3ad7b407, ; 152: System.Diagnostics.Tools => 32
	i32 u0x3b2c715c, ; 153: System.Collections.dll => 12
	i32 u0x3b458447, ; 154: lib_System.Threading.Tasks.Dataflow.dll.so => 145
	i32 u0x3b45fb35, ; 155: System.IO.FileSystem => 51
	i32 u0x3bb6bd33, ; 156: System.IO.UnmanagedMemoryStream.dll => 57
	i32 u0x3cbffa41, ; 157: System.Drawing => 36
	i32 u0x3d548d92, ; 158: Microsoft.Extensions.DependencyInjection.Abstractions => 180
	i32 u0x3d7be038, ; 159: Xamarin.Google.ErrorProne.Annotations.dll => 198
	i32 u0x3dc84a49, ; 160: System.Drawing.Primitives.dll => 35
	i32 u0x3e444eb4, ; 161: System.Linq.Expressions.dll => 60
	i32 u0x3e5c42fd, ; 162: lib_System.Reflection.TypeExtensions.dll.so => 99
	i32 u0x3ebd41f6, ; 163: lib_System.Collections.dll.so => 12
	i32 u0x3ecd3024, ; 164: lib_System.Resources.Reader.dll.so => 101
	i32 u0x408b17f4, ; 165: System.ComponentModel.TypeConverter => 17
	i32 u0x409e66d8, ; 166: Xamarin.Kotlin.StdLib => 204
	i32 u0x41761b2c, ; 167: System => 168
	i32 u0x4232ae7b, ; 168: lib_System.Reflection.Emit.dll.so => 95
	i32 u0x42be2972, ; 169: lib_System.Text.Encodings.Web.dll.so => 139
	i32 u0x441f18e1, ; 170: lib_System.Security.Cryptography.OpenSsl.dll.so => 126
	i32 u0x444e5c8e, ; 171: lib_System.ComponentModel.TypeConverter.dll.so => 17
	i32 u0x44549c93, ; 172: lib_System.Net.WebProxy.dll.so => 81
	i32 u0x4474042c, ; 173: lib_System.Numerics.Vectors.dll.so => 85
	i32 u0x44845810, ; 174: lib_System.Net.Http.dll.so => 66
	i32 u0x44c3958b, ; 175: lib_System.Private.DataContractSerialization.dll.so => 88
	i32 u0x4528fc75, ; 176: System.Net.ServerSentEvents.dll => 76
	i32 u0x45bde382, ; 177: lib_System.Windows.dll.so => 158
	i32 u0x45c677b2, ; 178: System.Web.dll => 157
	i32 u0x45e83d29, ; 179: TaoLive.Shim => 212
	i32 u0x466ae52b, ; 180: lib_System.Threading.Overlapped.dll.so => 144
	i32 u0x47a87de7, ; 181: lib_System.Resources.Writer.dll.so => 103
	i32 u0x480a69ad, ; 182: System.Diagnostics.Process => 29
	i32 u0x48aa6be3, ; 183: System.IO.IsolatedStorage => 52
	i32 u0x49654709, ; 184: lib_System.Threading.Timer.dll.so => 151
	i32 u0x4a8cb221, ; 185: lib_Xamarin.JSpecify.dll.so => 203
	i32 u0x4aaf6f7c, ; 186: Microsoft.Win32.Registry => 5
	i32 u0x4b1be438, ; 187: Xamarin.AndroidX.Media3.Decoder => 194
	i32 u0x4b556063, ; 188: Xamarin.Google.Guava.dll => 199
	i32 u0x4b863c7a, ; 189: lib_System.Private.Xml.Linq.dll.so => 90
	i32 u0x4bb12d98, ; 190: lib_System.Runtime.Serialization.Xml.dll.so => 117
	i32 u0x4c3393c5, ; 191: Xamarin.AndroidX.Annotation.Jvm => 187
	i32 u0x4d0585a0, ; 192: SQLitePCLRaw.core.dll => 182
	i32 u0x4e08a30b, ; 193: System.Private.DataContractSerialization => 88
	i32 u0x4eed2679, ; 194: System.Linq => 63
	i32 u0x4f97822f, ; 195: System.Runtime.Serialization.Json.dll => 115
	i32 u0x514d38cd, ; 196: System.IO => 58
	i32 u0x523dc4c1, ; 197: System.Resources.ResourceManager => 102
	i32 u0x5243ecf8, ; 198: Xamarin.AndroidX.Media3.Common.dll => 190
	i32 u0x533678bd, ; 199: lib_System.Private.CoreLib.dll.so => 177
	i32 u0x53701274, ; 200: lib_System.IO.FileSystem.Watcher.dll.so => 50
	i32 u0x53936ab4, ; 201: System.Configuration.dll => 19
	i32 u0x53d26ba1, ; 202: Xamarin.Google.Guava.FailureAccess => 200
	i32 u0x53f80ba6, ; 203: System.Runtime.Serialization.Formatters.dll => 114
	i32 u0x5423e47b, ; 204: System.Runtime.CompilerServices.Unsafe => 104
	i32 u0x54246761, ; 205: lib_System.Diagnostics.Tools.dll.so => 32
	i32 u0x5498bac9, ; 206: lib_Microsoft.VisualBasic.dll.so => 3
	i32 u0x54ca50cb, ; 207: System.Runtime.CompilerServices.VisualC => 105
	i32 u0x54d2f713, ; 208: lib_Xamarin.AndroidX.Media3.Extractor.dll.so => 197
	i32 u0x5518be05, ; 209: lib_TaoLive.Kernel.Android.dll.so => 208
	i32 u0x557217fe, ; 210: lib_System.Numerics.dll.so => 86
	i32 u0x557b5293, ; 211: System.Runtime.Handles => 107
	i32 u0x55d10363, ; 212: System.Net.Quic.dll => 73
	i32 u0x55dfaca3, ; 213: lib_Microsoft.Win32.Primitives.dll.so => 4
	i32 u0x568cd628, ; 214: System.Formats.Asn1.dll => 38
	i32 u0x569fcb36, ; 215: System.Diagnostics.Tools.dll => 32
	i32 u0x56c018af, ; 216: lib_System.IO.UnmanagedMemoryStream.dll.so => 57
	i32 u0x56e36530, ; 217: System.Runtime.Extensions.dll => 106
	i32 u0x56e7a7ad, ; 218: System.Net.Security.dll => 75
	i32 u0x5718a9ef, ; 219: System.Collections.Immutable.dll => 9
	i32 u0x57201017, ; 220: System.Security.Cryptography.OpenSsl => 126
	i32 u0x57261233, ; 221: System.IO.Compression.dll => 46
	i32 u0x5833866d, ; 222: System.Collections.Immutable => 9
	i32 u0x583e844f, ; 223: System.IO.Compression.Brotli.dll => 43
	i32 u0x58a57897, ; 224: Microsoft.Win32.Primitives => 4
	i32 u0x58d4f4b4, ; 225: Microsoft.Data.Sqlite.dll => 178
	i32 u0x596b5b3a, ; 226: lib_System.Drawing.Primitives.dll.so => 35
	i32 u0x59e205f8, ; 227: Xamarin.AndroidX.Media3.ExoPlayer => 195
	i32 u0x5b9331b6, ; 228: System.Diagnostics.TextWriterTraceListener => 31
	i32 u0x5bf8ca0f, ; 229: System.Text.RegularExpressions.dll => 141
	i32 u0x5bfdbb43, ; 230: System.Reflection.Emit.dll => 95
	i32 u0x5c680b40, ; 231: System.Reflection.Extensions.dll => 96
	i32 u0x5d552ab7, ; 232: System.IO.FileSystem.Primitives => 49
	i32 u0x5d5a6c40, ; 233: System.Threading.Tasks.Dataflow.dll => 145
	i32 u0x5dccd455, ; 234: System.Runtime.Serialization.Json => 115
	i32 u0x5e2d7514, ; 235: System.Threading.Overlapped => 144
	i32 u0x5e2e3abe, ; 236: lib_Microsoft.VisualBasic.Core.dll.so => 2
	i32 u0x5e7321d2, ; 237: lib_System.ComponentModel.Primitives.dll.so => 16
	i32 u0x5ef2ee25, ; 238: System.Runtime.Serialization.dll => 118
	i32 u0x5f3ec4dd, ; 239: Xamarin.Google.ErrorProne.Annotations => 198
	i32 u0x5f6f0b5b, ; 240: System.Xml.Serialization => 161
	i32 u0x5fa7b851, ; 241: System.Net.WebClient => 79
	i32 u0x6078995d, ; 242: System.Net.WebSockets.Client.dll => 82
	i32 u0x60892624, ; 243: lib_System.Formats.Tar.dll.so => 39
	i32 u0x60b33958, ; 244: System.Dynamic.Runtime => 37
	i32 u0x61b9038d, ; 245: System.Net.Http.dll => 66
	i32 u0x61c036ca, ; 246: System.Text.RegularExpressions => 141
	i32 u0x61d59e0e, ; 247: System.ComponentModel.EventBasedAsync.dll => 15
	i32 u0x62021776, ; 248: lib_System.IO.Compression.dll.so => 46
	i32 u0x620a8774, ; 249: lib_System.Xml.ReaderWriter.dll.so => 160
	i32 u0x62377f21, ; 250: Xamarin.AndroidX.Media3.Extractor => 197
	i32 u0x625755ef, ; 251: lib_WindowsBase.dll.so => 169
	i32 u0x62c6282e, ; 252: System.Runtime => 119
	i32 u0x63dee9da, ; 253: System.IO.FileSystem.DriveInfo.dll => 48
	i32 u0x63fca3d0, ; 254: System.Net.Primitives.dll => 72
	i32 u0x640c0103, ; 255: System.Net.WebSockets => 83
	i32 u0x641979dd, ; 256: Xamarin.JSpecify => 203
	i32 u0x641f3e5a, ; 257: System.Security.Cryptography => 129
	i32 u0x649e8ef3, ; 258: Microsoft.Data.Sqlite => 178
	i32 u0x64d1e4f5, ; 259: System.Reflection.Metadata => 97
	i32 u0x6525abc9, ; 260: System.Security.Cryptography.Csp => 124
	i32 u0x654b1498, ; 261: lib_System.Transactions.Local.dll.so => 153
	i32 u0x656b7698, ; 262: System.Diagnostics.Debug.dll => 26
	i32 u0x660284a1, ; 263: SQLitePCLRaw.lib.e_sqlite3.android => 183
	i32 u0x6670b12e, ; 264: lib_System.Security.AccessControl.dll.so => 120
	i32 u0x66e27484, ; 265: System.Reflection.dll => 100
	i32 u0x66ffb0f8, ; 266: System.Diagnostics.FileVersionInfo.dll => 28
	i32 u0x67577fe1, ; 267: lib_System.Runtime.CompilerServices.VisualC.dll.so => 105
	i32 u0x67fe8db2, ; 268: System.Transactions.Local.dll => 153
	i32 u0x68139a0d, ; 269: System.IO.Pipelines.dll => 54
	i32 u0x6816ab6a, ; 270: Mono.Android.Export => 173
	i32 u0x6853a83d, ; 271: Microsoft.Win32.Primitives.dll => 4
	i32 u0x68cc9d1e, ; 272: System.Resources.Reader.dll => 101
	i32 u0x68f61ae4, ; 273: lib_System.Formats.Asn1.dll.so => 38
	i32 u0x69239124, ; 274: System.Diagnostics.TraceSource.dll => 33
	i32 u0x693efa35, ; 275: lib_System.Net.WebHeaderCollection.dll.so => 80
	i32 u0x6942234e, ; 276: System.Reflection.Extensions => 96
	i32 u0x69ae5451, ; 277: lib_System.Runtime.InteropServices.JavaScript.dll.so => 108
	i32 u0x69dc03cc, ; 278: System.Core.dll => 21
	i32 u0x69ec0683, ; 279: System.Globalization.Extensions.dll => 41
	i32 u0x6a216153, ; 280: Mono.Android.Runtime.dll => 174
	i32 u0x6a539b49, ; 281: lib_System.Runtime.Extensions.dll.so => 106
	i32 u0x6afaf338, ; 282: lib_System.Threading.dll.so => 152
	i32 u0x6c111525, ; 283: Xamarin.Kotlin.StdLib.dll => 204
	i32 u0x6c687fa7, ; 284: Microsoft.VisualBasic.Core => 2
	i32 u0x6cb4eb1d, ; 285: TaoLive.Shim.dll => 212
	i32 u0x6cbab720, ; 286: System.Text.Encoding.Extensions => 137
	i32 u0x6cc30c8c, ; 287: System.Runtime.Serialization.Formatters => 114
	i32 u0x6ec71a65, ; 288: System.Linq.Expressions => 60
	i32 u0x6f32c616, ; 289: Xamarin.AndroidX.Media3.Decoder.dll => 194
	i32 u0x6f7a29e4, ; 290: System.Reflection.Primitives => 98
	i32 u0x7009e4c3, ; 291: System.Formats.Tar.dll => 39
	i32 u0x70972b6d, ; 292: System.Diagnostics.Contracts => 25
	i32 u0x70a66bdd, ; 293: System.Reflection.Metadata.dll => 97
	i32 u0x7124cf39, ; 294: System.Reflection.DispatchProxy => 92
	i32 u0x71490522, ; 295: System.Resources.ResourceManager.dll => 102
	i32 u0x71dc7c8b, ; 296: System.Collections.NonGeneric.dll => 10
	i32 u0x731dd955, ; 297: lib_Mono.Android.dll.so => 175
	i32 u0x73338de5, ; 298: lib_Xamarin.Google.Guava.FailureAccess.dll.so => 200
	i32 u0x73674b00, ; 299: lib_SQLitePCLRaw.provider.e_sqlite3.dll.so => 184
	i32 u0x739bd4a8, ; 300: System.Private.Xml.Linq => 90
	i32 u0x73b20433, ; 301: lib_System.IO.FileSystem.Primitives.dll.so => 49
	i32 u0x73fbecbe, ; 302: lib_System.Memory.dll.so => 64
	i32 u0x74126030, ; 303: lib_System.Net.WebClient.dll.so => 79
	i32 u0x74a1c5bb, ; 304: System.Resources.Writer => 103
	i32 u0x7593c33f, ; 305: lib_System.IO.FileSystem.AccessControl.dll.so => 47
	i32 u0x75bc4383, ; 306: lib_Xamarin.AndroidX.Media3.ExoPlayer.Hls.dll.so => 196
	i32 u0x75ec88d8, ; 307: System.Net.ServerSentEvents => 76
	i32 u0x7608f90a, ; 308: lib_Xamarin.AndroidX.Media3.Common.dll.so => 190
	i32 u0x77ec19b4, ; 309: System.Buffers.dll => 7
	i32 u0x784d3e49, ; 310: lib_System.Net.dll.so => 84
	i32 u0x790376c9, ; 311: lib_Xamarin.AndroidX.Annotation.Experimental.dll.so => 186
	i32 u0x79eb68ee, ; 312: System.Private.Xml => 91
	i32 u0x7aca0819, ; 313: System.Windows.dll => 158
	i32 u0x7b350579, ; 314: lib__Microsoft.Android.Resource.Designer.dll.so => 214
	i32 u0x7b3b4d96, ; 315: System.Linq.AsyncEnumerable.dll => 59
	i32 u0x7b6f419e, ; 316: System.Diagnostics.TraceSource => 33
	i32 u0x7b8f6ff7, ; 317: lib_System.Runtime.Serialization.Json.dll.so => 115
	i32 u0x7bf8cdab, ; 318: System.Runtime.dll => 119
	i32 u0x7c51ebd4, ; 319: lib_System.Net.HttpListener.dll.so => 67
	i32 u0x7c9bf920, ; 320: System.Numerics.Vectors => 85
	i32 u0x7d603cde, ; 321: SQLitePCLRaw.provider.e_sqlite3.dll => 184
	i32 u0x7d702d52, ; 322: lib_System.Text.Encoding.dll.so => 138
	i32 u0x7ec9ffe9, ; 323: System.Console => 20
	i32 u0x7fb38cd2, ; 324: System.Collections.Specialized => 11
	i32 u0x7fc7a41e, ; 325: System.Xml.XmlSerializer.dll => 166
	i32 u0x7fd90a71, ; 326: lib_System.Text.Encoding.CodePages.dll.so => 136
	i32 u0x7ff65cf5, ; 327: Microsoft.VisualBasic.dll => 3
	i32 u0x802a7166, ; 328: lib_System.Diagnostics.FileVersionInfo.dll.so => 28
	i32 u0x80f2f56e, ; 329: lib_System.Runtime.Serialization.Formatters.dll.so => 114
	i32 u0x8115bdf3, ; 330: lib_System.Resources.ResourceManager.dll.so => 102
	i32 u0x816751d8, ; 331: lib_System.Diagnostics.DiagnosticSource.dll.so => 27
	i32 u0x81a110ae, ; 332: lib_System.ComponentModel.EventBasedAsync.dll.so => 15
	i32 u0x82364da2, ; 333: lib_System.Buffers.dll.so => 7
	i32 u0x82b6c85e, ; 334: System.ObjectModel.dll => 87
	i32 u0x82bb5429, ; 335: lib_System.Linq.Expressions.dll.so => 60
	i32 u0x82c1cf3e, ; 336: lib_System.Net.Quic.dll.so => 73
	i32 u0x832ec206, ; 337: lib_System.Diagnostics.StackTrace.dll.so => 30
	i32 u0x8334206b, ; 338: System.Net.Http => 66
	i32 u0x8471e4ec, ; 339: System.Threading.Tasks.Parallel => 147
	i32 u0x857e4dd2, ; 340: lib_System.Net.WebSockets.dll.so => 83
	i32 u0x85cf278c, ; 341: TaoLive.App => 205
	i32 u0x863c6ac5, ; 342: System.Xml.Serialization.dll => 161
	i32 u0x867c9c52, ; 343: System.Globalization.Extensions => 41
	i32 u0x8702d9a2, ; 344: System.Security.AccessControl.dll => 120
	i32 u0x881f94da, ; 345: lib_netstandard.dll.so => 171
	i32 u0x88acefcd, ; 346: System.ServiceModel.Web.dll => 134
	i32 u0x88d8bfaa, ; 347: System.Net.Sockets => 78
	i32 u0x88ed6f27, ; 348: lib_SQLitePCLRaw.batteries_v2.dll.so => 181
	i32 u0x88ffe49e, ; 349: System.Net.Mail => 68
	i32 u0x896b7878, ; 350: System.Private.CoreLib.dll => 177
	i32 u0x8a068af2, ; 351: Xamarin.AndroidX.Annotation.dll => 185
	i32 u0x8a52059a, ; 352: System.Threading.Tasks.Parallel.dll => 147
	i32 u0x8b53f2ca, ; 353: Xamarin.AndroidX.Media3.Extractor.dll => 197
	i32 u0x8b804dbf, ; 354: System.Runtime.InteropServices.RuntimeInformation.dll => 109
	i32 u0x8bbaa2cd, ; 355: System.ValueTuple => 155
	i32 u0x8c20f140, ; 356: lib_System.Console.dll.so => 20
	i32 u0x8c40e0db, ; 357: System.Net.Primitives => 72
	i32 u0x8d24e767, ; 358: System.Xml.ReaderWriter.dll => 160
	i32 u0x8d52d3de, ; 359: lib_System.Threading.Tasks.dll.so => 148
	i32 u0x8dc6dbce, ; 360: System.Security.Cryptography.Csp.dll => 124
	i32 u0x8e114655, ; 361: System.Security.Principal.Windows.dll => 130
	i32 u0x8ebb3438, ; 362: TaoLive.Data => 207
	i32 u0x8f24faee, ; 363: System.Web.HttpUtility => 156
	i32 u0x8f4e087a, ; 364: lib_System.Web.dll.so => 157
	i32 u0x8f8c64e2, ; 365: lib_System.Private.Xml.dll.so => 91
	i32 u0x905355ed, ; 366: System.Threading.Tasks.Dataflow => 145
	i32 u0x90e50509, ; 367: lib_System.Reflection.Primitives.dll.so => 98
	i32 u0x912896e5, ; 368: System.Console.dll => 20
	i32 u0x9130f5e7, ; 369: System.ComponentModel.DataAnnotations.dll => 14
	i32 u0x924edee6, ; 370: System.Text.Encoding.dll => 138
	i32 u0x928c75ca, ; 371: System.Net.Sockets.dll => 78
	i32 u0x92916334, ; 372: System.Linq.Parallel.dll => 61
	i32 u0x92f11675, ; 373: SQLitePCLRaw.batteries_v2.dll => 181
	i32 u0x93554fdc, ; 374: netstandard.dll => 171
	i32 u0x93918882, ; 375: Java.Interop.dll => 172
	i32 u0x940d5c2f, ; 376: System.ComponentModel.EventBasedAsync => 15
	i32 u0x94147f61, ; 377: System.Net.ServicePoint => 77
	i32 u0x9438d78e, ; 378: lib_System.Text.Json.dll.so => 140
	i32 u0x94798bc5, ; 379: System.AppContext.dll => 6
	i32 u0x95178668, ; 380: System.Data.DataSetExtensions => 23
	i32 u0x974b89a2, ; 381: System.Reflection.Emit.Lightweight.dll => 94
	i32 u0x98ba5a04, ; 382: Microsoft.CSharp => 1
	i32 u0x9930ee42, ; 383: System.Text.Encodings.Web => 139
	i32 u0x9a1756ac, ; 384: System.Text.Encoding.Extensions.dll => 137
	i32 u0x9a20430d, ; 385: System.Net.Ping => 71
	i32 u0x9a5a3337, ; 386: System.Threading.ThreadPool => 150
	i32 u0x9b24ab96, ; 387: lib_System.Runtime.Serialization.Primitives.dll.so => 116
	i32 u0x9b5e5b1c, ; 388: lib_System.Diagnostics.Contracts.dll.so => 25
	i32 u0x9bfe3a41, ; 389: System.Private.Xml.dll => 91
	i32 u0x9c165ff9, ; 390: System.Reflection.TypeExtensions.dll => 99
	i32 u0x9c97ad4a, ; 391: System.Diagnostics.TextWriterTraceListener.dll => 31
	i32 u0x9cc03a58, ; 392: System.IO.Compression.ZipFile.dll => 45
	i32 u0x9cd341b2, ; 393: lib_System.Threading.Tasks.Parallel.dll.so => 147
	i32 u0x9ec4cf01, ; 394: System.Runtime.Loader => 112
	i32 u0x9ecf752a, ; 395: System.Xml.XDocument.dll => 162
	i32 u0x9ee22cc0, ; 396: System.Drawing.Primitives => 35
	i32 u0x9f7ea921, ; 397: lib_System.Runtime.InteropServices.dll.so => 110
	i32 u0x9f8c6f40, ; 398: System.Data.Common.dll => 22
	i32 u0xa026a50c, ; 399: System.Runtime.Serialization.Xml.dll => 117
	i32 u0xa090e36a, ; 400: System.IO.dll => 58
	i32 u0xa0fb56af, ; 401: lib_System.Text.RegularExpressions.dll.so => 141
	i32 u0xa1d8b647, ; 402: System.Threading.Tasks.dll => 148
	i32 u0xa1fd7d9f, ; 403: System.Security.Claims => 121
	i32 u0xa21f5a1f, ; 404: System.Security.Cryptography.Cng.dll => 123
	i32 u0xa262a30f, ; 405: System.Runtime.Numerics.dll => 113
	i32 u0xa30769e5, ; 406: System.Threading.Channels => 143
	i32 u0xa35f8f92, ; 407: System.IO.Pipes.AccessControl => 55
	i32 u0xa379f1ff, ; 408: TaoLive.Tv => 0
	i32 u0xa3c818c7, ; 409: lib_System.Net.WebSockets.Client.dll.so => 82
	i32 u0xa3cc7fa7, ; 410: System.Runtime.InteropServices.JavaScript => 108
	i32 u0xa493aa02, ; 411: lib_System.Collections.Concurrent.dll.so => 8
	i32 u0xa4d4aaf8, ; 412: lib_System.Security.Cryptography.Cng.dll.so => 123
	i32 u0xa4db22c6, ; 413: System.Text.Encoding.CodePages.dll => 136
	i32 u0xa522693c, ; 414: Xamarin.Jetbrains.Annotations.dll => 202
	i32 u0xa553c739, ; 415: lib_System.ValueTuple.dll.so => 155
	i32 u0xa5c5753c, ; 416: lib_System.Collections.Immutable.dll.so => 9
	i32 u0xa60da3b0, ; 417: TaoLive.Players.dll => 210
	i32 u0xa6133c7f, ; 418: lib_System.IO.FileSystem.DriveInfo.dll.so => 48
	i32 u0xa668c988, ; 419: lib_System.Net.NameResolution.dll.so => 69
	i32 u0xa715dd7e, ; 420: System.Xml.XPath.XDocument.dll => 163
	i32 u0xa8032c67, ; 421: lib_Microsoft.Win32.Registry.dll.so => 5
	i32 u0xa80db4e1, ; 422: System.Xml.dll => 167
	i32 u0xa81b119f, ; 423: lib_System.Security.Cryptography.dll.so => 129
	i32 u0xa8282c09, ; 424: System.ServiceProcess.dll => 135
	i32 u0xa85a7b6c, ; 425: System.Xml.XmlDocument => 165
	i32 u0xa9d96f9b, ; 426: System.Threading.Overlapped.dll => 144
	i32 u0xaa2b531f, ; 427: lib_System.Globalization.dll.so => 42
	i32 u0xaa88e550, ; 428: Mono.Android.Export.dll => 173
	i32 u0xab606289, ; 429: System.Globalization.Calendars.dll => 40
	i32 u0xabf58099, ; 430: Xamarin.AndroidX.ExifInterface => 189
	i32 u0xac1dd496, ; 431: System.Net.dll => 84
	i32 u0xacd6baa9, ; 432: System.IO.UnmanagedMemoryStream => 57
	i32 u0xace3f9b4, ; 433: System.Dynamic.Runtime.dll => 37
	i32 u0xace7ba82, ; 434: lib_System.Security.Principal.Windows.dll.so => 130
	i32 u0xacf080de, ; 435: System.Reflection => 100
	i32 u0xacf097ce, ; 436: System.Threading.AccessControl => 142
	i32 u0xacf6fa81, ; 437: TaoLive.Playback.dll => 209
	i32 u0xad2a79b6, ; 438: mscorlib.dll => 170
	i32 u0xad6f1e8a, ; 439: System.Private.CoreLib => 177
	i32 u0xadd2a005, ; 440: TaoLive.Contracts => 206
	i32 u0xae037813, ; 441: System.Numerics.Vectors.dll => 85
	i32 u0xae1ce33f, ; 442: Xamarin.AndroidX.Annotation.Experimental.dll => 186
	i32 u0xaf06273c, ; 443: System.Resources.Reader => 101
	i32 u0xaf3a6b91, ; 444: lib_System.Diagnostics.Debug.dll.so => 26
	i32 u0xaf4af872, ; 445: System.Diagnostics.StackTrace.dll => 30
	i32 u0xaf624531, ; 446: System.Xml.XPath.XDocument => 163
	i32 u0xafe494ff, ; 447: Xamarin.AndroidX.Media3.DataSource => 193
	i32 u0xb0682092, ; 448: System.ComponentModel.dll => 18
	i32 u0xb073cee0, ; 449: Xamarin.Google.Guava => 199
	i32 u0xb0ed41f3, ; 450: System.Security.Principal.Windows => 130
	i32 u0xb128f886, ; 451: System.Security.Cryptography.Algorithms.dll => 122
	i32 u0xb1a434a2, ; 452: lib_System.Xml.Linq.dll.so => 159
	i32 u0xb294d40b, ; 453: lib_System.Net.Ping.dll.so => 71
	i32 u0xb434b64b, ; 454: WindowsBase.dll => 169
	i32 u0xb514b305, ; 455: _Microsoft.Android.Resource.Designer.dll => 214
	i32 u0xb58d85d9, ; 456: lib_System.Runtime.Handles.dll.so => 107
	i32 u0xb6490b5e, ; 457: lib_Mono.Android.Export.dll.so => 173
	i32 u0xb65adef9, ; 458: Mono.Android.Runtime => 174
	i32 u0xb660be12, ; 459: System.ComponentModel.Primitives => 16
	i32 u0xb755818f, ; 460: System.Threading.Tasks => 148
	i32 u0xb7e7c341, ; 461: lib_System.Globalization.Calendars.dll.so => 40
	i32 u0xb838e2b0, ; 462: System.Security.Cryptography.X509Certificates.dll => 128
	i32 u0xb8c22b7f, ; 463: System.Security.Claims.dll => 121
	i32 u0xb8fd311b, ; 464: System.Formats.Asn1 => 38
	i32 u0xb979e222, ; 465: System.Runtime.Serialization => 118
	i32 u0xba0dbf1c, ; 466: System.IO.FileSystem.AccessControl.dll => 47
	i32 u0xba4127cb, ; 467: System.Threading.Tasks.Extensions => 146
	i32 u0xbaa520e7, ; 468: lib_System.ObjectModel.dll.so => 87
	i32 u0xbab301d1, ; 469: System.Security.AccessControl => 120
	i32 u0xbb95ee37, ; 470: System.Diagnostics.Tracing.dll => 34
	i32 u0xbc4c6465, ; 471: System.Reflection.Primitives.dll => 98
	i32 u0xbc652da7, ; 472: System.IO.MemoryMappedFiles => 53
	i32 u0xbc7cd402, ; 473: lib_TaoLive.Services.dll.so => 213
	i32 u0xbcc610a0, ; 474: lib_System.Reflection.Metadata.dll.so => 97
	i32 u0xbdce8c7a, ; 475: lib_TaoLive.Data.dll.so => 207
	i32 u0xbddce8a2, ; 476: lib_System.Security.Principal.dll.so => 131
	i32 u0xbe3f07c2, ; 477: lib_System.Runtime.CompilerServices.Unsafe.dll.so => 104
	i32 u0xbe4755f4, ; 478: System.Security.SecureString => 132
	i32 u0xbe592c0c, ; 479: System.Web => 157
	i32 u0xbefef58f, ; 480: System.Data.dll => 24
	i32 u0xbf506931, ; 481: System.Xml.XmlDocument.dll => 165
	i32 u0xbff2e236, ; 482: System.Threading => 152
	i32 u0xc04c3c0a, ; 483: System.Runtime.Handles.dll => 107
	i32 u0xc06bacab, ; 484: TaoLive.Session => 211
	i32 u0xc0dac123, ; 485: lib_Xamarin.AndroidX.Media3.DataSource.dll.so => 193
	i32 u0xc1861a75, ; 486: lib_Xamarin.AndroidX.Media3.Decoder.dll.so => 194
	i32 u0xc1c6ebf4, ; 487: System.Reflection.DispatchProxy.dll => 92
	i32 u0xc2a37b91, ; 488: System.Linq.Queryable.dll => 62
	i32 u0xc2a993fa, ; 489: System.Threading.Tasks.Extensions.dll => 146
	i32 u0xc3428433, ; 490: lib_System.Reflection.Emit.ILGeneration.dll.so => 93
	i32 u0xc35f7fa4, ; 491: System.Resources.Writer.dll => 103
	i32 u0xc37f65ce, ; 492: Microsoft.Win32.Registry.dll => 5
	i32 u0xc3888e16, ; 493: System.ComponentModel.Annotations.dll => 13
	i32 u0xc3ba1d80, ; 494: lib_System.Security.Cryptography.Csp.dll.so => 124
	i32 u0xc4251ff9, ; 495: System.Security.Cryptography.Encoding => 125
	i32 u0xc4684d9e, ; 496: lib_System.Security.Cryptography.Algorithms.dll.so => 122
	i32 u0xc4a8494a, ; 497: System.Text.Encoding => 138
	i32 u0xc4b4ac53, ; 498: Xamarin.AndroidX.Media3.ExoPlayer.Hls.dll => 196
	i32 u0xc4e76306, ; 499: System.Diagnostics.FileVersionInfo => 28
	i32 u0xc5b097e4, ; 500: System.Net.Requests.dll => 74
	i32 u0xc5b79d28, ; 501: System.Data => 24
	i32 u0xc69f3b41, ; 502: lib_System.Data.dll.so => 24
	i32 u0xc821fc10, ; 503: lib_System.ComponentModel.dll.so => 18
	i32 u0xc82afec1, ; 504: System.Text.Json => 140
	i32 u0xc849ca45, ; 505: SQLitePCLRaw.core => 182
	i32 u0xc8a662e9, ; 506: Java.Interop => 172
	i32 u0xc8d10307, ; 507: lib_System.Diagnostics.TraceSource.dll.so => 33
	i32 u0xca5de1fa, ; 508: System.Runtime.CompilerServices.Unsafe.dll => 104
	i32 u0xcae37e41, ; 509: System.Security.Cryptography.OpenSsl.dll => 126
	i32 u0xcb5af55c, ; 510: lib_System.Reflection.Emit.Lightweight.dll.so => 94
	i32 u0xcc5af6ee, ; 511: Microsoft.Extensions.DependencyInjection.dll => 179
	i32 u0xcc6479a0, ; 512: System.Xml => 167
	i32 u0xcc7d82b4, ; 513: netstandard => 171
	i32 u0xcd5a809f, ; 514: System.Formats.Tar => 39
	i32 u0xce0a036c, ; 515: Xamarin.AndroidX.Media3.DataSource.dll => 193
	i32 u0xce3fa116, ; 516: lib_System.Diagnostics.Process.dll.so => 29
	i32 u0xcef19b37, ; 517: System.ComponentModel.TypeConverter.dll => 17
	i32 u0xcf3163e6, ; 518: Mono.Android => 175
	i32 u0xcfbaacae, ; 519: System.Text.Json.dll => 140
	i32 u0xcfd0c798, ; 520: System.Transactions => 154
	i32 u0xd0418592, ; 521: Xamarin.AndroidX.Concurrent.Futures.dll => 188
	i32 u0xd07ba47f, ; 522: TaoLive.Data.dll => 207
	i32 u0xd128d608, ; 523: System.Xml.Linq => 159
	i32 u0xd1854eb4, ; 524: System.Security.dll => 133
	i32 u0xd2757232, ; 525: System.Configuration => 19
	i32 u0xd2ad663d, ; 526: lib_TaoLive.Contracts.dll.so => 206
	i32 u0xd2ff69f1, ; 527: System.Net.HttpListener => 67
	i32 u0xd310c033, ; 528: lib_Xamarin.Jetbrains.Annotations.dll.so => 202
	i32 u0xd393dc7b, ; 529: TaoLive.Services.dll => 213
	i32 u0xd4045e1b, ; 530: lib_System.dll.so => 168
	i32 u0xd404ddfe, ; 531: lib_System.Runtime.Intrinsics.dll.so => 111
	i32 u0xd432d20b, ; 532: System.Threading.Timer => 151
	i32 u0xd457e5c9, ; 533: lib_Microsoft.CSharp.dll.so => 1
	i32 u0xd496c3c3, ; 534: lib_Xamarin.AndroidX.ExifInterface.dll.so => 189
	i32 u0xd4d2575b, ; 535: System.IO.FileSystem.AccessControl => 47
	i32 u0xd505225a, ; 536: lib_System.Xml.XPath.dll.so => 164
	i32 u0xd67a52b3, ; 537: System.Net.WebSockets.Client => 82
	i32 u0xd715a361, ; 538: System.Linq.dll => 63
	i32 u0xd7dcb3bd, ; 539: TaoLive.Players => 210
	i32 u0xd804d57a, ; 540: System.Runtime.InteropServices.RuntimeInformation => 109
	i32 u0xd889aee8, ; 541: lib_System.Threading.Channels.dll.so => 143
	i32 u0xd8950487, ; 542: Xamarin.AndroidX.Annotation.Experimental => 186
	i32 u0xd8dbab5d, ; 543: System.IO.FileSystem.Primitives.dll => 49
	i32 u0xd943a729, ; 544: System.ComponentModel.DataAnnotations => 14
	i32 u0xda2f27df, ; 545: System.Net.NetworkInformation => 70
	i32 u0xdabf74ac, ; 546: lib_Xamarin.AndroidX.Annotation.Jvm.dll.so => 187
	i32 u0xdae8aa5e, ; 547: Mono.Android.dll => 175
	i32 u0xdb10ea49, ; 548: TaoLive.Playback => 209
	i32 u0xdb9df1ce, ; 549: Xamarin.AndroidX.Concurrent.Futures => 188
	i32 u0xdbc30a1e, ; 550: lib_Xamarin.AndroidX.Media3.ExoPlayer.dll.so => 195
	i32 u0xdc5370c5, ; 551: lib_System.Web.HttpUtility.dll.so => 156
	i32 u0xdc96bdf5, ; 552: System.Net.WebProxy.dll => 81
	i32 u0xdd864306, ; 553: System.Runtime.Intrinsics => 111
	i32 u0xdda814c6, ; 554: Xamarin.AndroidX.Annotation => 185
	i32 u0xde7354ab, ; 555: System.Net.NameResolution => 69
	i32 u0xdecad304, ; 556: System.Net.Http.Json.dll => 65
	i32 u0xded1a18f, ; 557: Xamarin.AndroidX.Media3.Container => 191
	i32 u0xdf1b1ecd, ; 558: lib_System.ServiceProcess.dll.so => 135
	i32 u0xdf6f3870, ; 559: System.Diagnostics.DiagnosticSource => 27
	i32 u0xdf9a7f42, ; 560: System.Xml.XPath => 164
	i32 u0xdfca27bc, ; 561: SQLitePCLRaw.provider.e_sqlite3 => 184
	i32 u0xdfd65a5d, ; 562: lib_System.Diagnostics.Tracing.dll.so => 34
	i32 u0xe12f62fc, ; 563: lib_System.Threading.ThreadPool.dll.so => 150
	i32 u0xe1a41194, ; 564: lib_System.Xml.XDocument.dll.so => 162
	i32 u0xe1b1f4cc, ; 565: lib_TaoLive.Players.dll.so => 210
	i32 u0xe1eea3e4, ; 566: lib_System.IO.Compression.ZipFile.dll.so => 45
	i32 u0xe2098b0b, ; 567: System.Collections.NonGeneric => 10
	i32 u0xe2513246, ; 568: lib_System.Runtime.Numerics.dll.so => 113
	i32 u0xe2a3f2e8, ; 569: System.Collections.Specialized.dll => 11
	i32 u0xe34ee011, ; 570: lib_System.IO.Pipelines.dll.so => 54
	i32 u0xe3748b92, ; 571: lib_TaoLive.App.dll.so => 205
	i32 u0xe3774f52, ; 572: lib_System.IO.MemoryMappedFiles.dll.so => 53
	i32 u0xe3a54a09, ; 573: System.Net.WebProxy => 81
	i32 u0xe3c7860c, ; 574: lib_System.Security.Claims.dll.so => 121
	i32 u0xe3df9d2b, ; 575: System.Security.Cryptography.dll => 129
	i32 u0xe4436460, ; 576: System.Numerics.dll => 86
	i32 u0xe4fab729, ; 577: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 180
	i32 u0xe52378b9, ; 578: System.Net.Mail.dll => 68
	i32 u0xe56ef253, ; 579: System.Runtime.InteropServices.dll => 110
	i32 u0xe6b14171, ; 580: System.Net.HttpListener.dll => 67
	i32 u0xe6e179fa, ; 581: System.Security.Principal => 131
	i32 u0xe6f98713, ; 582: System.Security.Cryptography.Encoding.dll => 125
	i32 u0xe797fcc1, ; 583: System.Net.WebHeaderCollection.dll => 80
	i32 u0xe7b46f0d, ; 584: lib_Microsoft.Data.Sqlite.dll.so => 178
	i32 u0xe839deed, ; 585: System.Collections.Concurrent.dll => 8
	i32 u0xe876b7d2, ; 586: lib_Xamarin.AndroidX.Media3.Container.dll.so => 191
	i32 u0xe89260c1, ; 587: Microsoft.VisualBasic.Core.dll => 2
	i32 u0xe8e9ec5a, ; 588: Xamarin.AndroidX.Media3.ExoPlayer.dll => 195
	i32 u0xe92ace5f, ; 589: lib_System.Linq.Parallel.dll.so => 61
	i32 u0xe97d0db9, ; 590: lib_System.IO.Hashing.dll.so => 176
	i32 u0xe9b2d35e, ; 591: System.IO.Compression.FileSystem.dll => 44
	i32 u0xea0092d6, ; 592: lib_System.Threading.Tasks.Extensions.dll.so => 146
	i32 u0xea213423, ; 593: System.Xml.ReaderWriter => 160
	i32 u0xea4780ec, ; 594: System.Security.Principal.dll => 131
	i32 u0xeaf244cc, ; 595: lib_System.IO.Pipes.AccessControl.dll.so => 55
	i32 u0xeb2ecede, ; 596: System.Data.DataSetExtensions.dll => 23
	i32 u0xeb5560c9, ; 597: lib_System.Runtime.InteropServices.RuntimeInformation.dll.so => 109
	i32 u0xebac8bfe, ; 598: System.Text.Encoding.CodePages => 136
	i32 u0xebb0254b, ; 599: lib_System.Net.NetworkInformation.dll.so => 70
	i32 u0xed1090ae, ; 600: lib_System.Net.Primitives.dll.so => 72
	i32 u0xedf6669b, ; 601: lib_System.Drawing.dll.so => 36
	i32 u0xee9f991d, ; 602: System.Diagnostics.Process.dll => 29
	i32 u0xeeefb9c8, ; 603: lib_System.Dynamic.Runtime.dll.so => 37
	i32 u0xef5e8475, ; 604: Xamarin.AndroidX.Annotation.Jvm.dll => 187
	i32 u0xefd01a89, ; 605: System.IO.Pipelines => 54
	i32 u0xeff49a63, ; 606: System.Memory => 64
	i32 u0xeff49c4a, ; 607: lib_System.Text.Encoding.Extensions.dll.so => 137
	i32 u0xf09122fc, ; 608: lib_System.IO.IsolatedStorage.dll.so => 52
	i32 u0xf11e43d6, ; 609: TaoLive.Kernel.Android.dll => 208
	i32 u0xf1ad867b, ; 610: System.Reflection.Emit.ILGeneration => 93
	i32 u0xf27f60d1, ; 611: System.Private.Xml.Linq.dll => 90
	i32 u0xf2ce3c98, ; 612: System.Threading.dll => 152
	i32 u0xf323e0a6, ; 613: lib_Xamarin.Kotlin.StdLib.dll.so => 204
	i32 u0xf42589bc, ; 614: lib_System.Security.Cryptography.X509Certificates.dll.so => 128
	i32 u0xf45985cf, ; 615: System.Drawing.dll => 36
	i32 u0xf462c30d, ; 616: System.Private.Uri => 89
	i32 u0xf47b0a29, ; 617: lib_System.Configuration.dll.so => 19
	i32 u0xf53cb11d, ; 618: lib_System.Net.Security.dll.so => 75
	i32 u0xf554c79b, ; 619: lib_System.Linq.AsyncEnumerable.dll.so => 59
	i32 u0xf5abe30f, ; 620: TaoLive.App.dll => 205
	i32 u0xf5f4f1f0, ; 621: Microsoft.Extensions.DependencyInjection => 179
	i32 u0xf5fdf056, ; 622: lib_Microsoft.Extensions.DependencyInjection.dll.so => 179
	i32 u0xf60736e2, ; 623: System.IO.FileSystem.Watcher => 50
	i32 u0xf6318da0, ; 624: System.AppContext => 6
	i32 u0xf705ebbb, ; 625: Xamarin.AndroidX.Media3.Database.dll => 192
	i32 u0xf73be021, ; 626: System.Reflection.Emit.ILGeneration.dll => 93
	i32 u0xf76edc75, ; 627: System.Core => 21
	i32 u0xf7e95c85, ; 628: System.Xml.XmlSerializer => 166
	i32 u0xf807b767, ; 629: System.Reflection.TypeExtensions => 99
	i32 u0xf83dd773, ; 630: System.IO.FileSystem.Watcher.dll => 50
	i32 u0xf93ba7d4, ; 631: System.Runtime.Serialization.Primitives => 116
	i32 u0xf97c5a99, ; 632: System.Security => 133
	i32 u0xf9be026d, ; 633: lib_SQLitePCLRaw.core.dll.so => 182
	i32 u0xfa21f6af, ; 634: System.Net.WebClient.dll => 79
	i32 u0xfa3bfa08, ; 635: lib_TaoLive.Shim.dll.so => 212
	i32 u0xfa50891f, ; 636: lib_System.Linq.dll.so => 63
	i32 u0xfa6ae1e2, ; 637: lib_Xamarin.AndroidX.Annotation.dll.so => 185
	i32 u0xfb1dad5d, ; 638: System.Diagnostics.DiagnosticSource.dll => 27
	i32 u0xfbc4b67c, ; 639: lib_System.IO.Compression.Brotli.dll.so => 43
	i32 u0xfdf2741f, ; 640: System.Buffers => 7
	i32 u0xfe960e4f, ; 641: TaoLive.Session.dll => 211
	i32 u0xfecef6ea, ; 642: System.Runtime.Numerics => 113
	i32 u0xff912ee3, ; 643: lib_System.Xml.Serialization.dll.so => 161
	i32 u0xfffce3e8 ; 644: Xamarin.AndroidX.ExifInterface.dll => 189
], align 4

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [645 x i32] [
	i32 70, i32 74, i32 69, i32 166, i32 111, i32 180, i32 208, i32 59,
	i32 201, i32 48, i32 192, i32 83, i32 149, i32 213, i32 30, i32 127,
	i32 206, i32 105, i32 10, i32 76, i32 62, i32 201, i32 68, i32 110,
	i32 143, i32 31, i32 209, i32 80, i32 127, i32 191, i32 13, i32 188,
	i32 135, i32 155, i32 163, i32 65, i32 77, i32 18, i32 142, i32 44,
	i32 26, i32 1, i32 61, i32 42, i32 142, i32 94, i32 132, i32 200,
	i32 151, i32 23, i32 55, i32 71, i32 86, i32 119, i32 183, i32 13,
	i32 134, i32 112, i32 56, i32 153, i32 77, i32 149, i32 176, i32 64,
	i32 150, i32 214, i32 169, i32 125, i32 12, i32 128, i32 156, i32 174,
	i32 116, i32 170, i32 172, i32 168, i32 89, i32 118, i32 87, i32 127,
	i32 6, i32 154, i32 62, i32 51, i32 106, i32 117, i32 40, i32 203,
	i32 123, i32 134, i32 11, i32 52, i32 21, i32 44, i32 78, i32 122,
	i32 196, i32 96, i32 84, i32 139, i32 22, i32 8, i32 51, i32 75,
	i32 190, i32 159, i32 158, i32 167, i32 95, i32 202, i32 45, i32 112,
	i32 133, i32 132, i32 181, i32 25, i32 165, i32 74, i32 56, i32 0,
	i32 46, i32 100, i32 92, i32 211, i32 22, i32 149, i32 192, i32 89,
	i32 43, i32 164, i32 73, i32 3, i32 42, i32 65, i32 176, i32 56,
	i32 183, i32 198, i32 16, i32 58, i32 53, i32 0, i32 154, i32 199,
	i32 41, i32 201, i32 14, i32 108, i32 170, i32 34, i32 162, i32 88,
	i32 32, i32 12, i32 145, i32 51, i32 57, i32 36, i32 180, i32 198,
	i32 35, i32 60, i32 99, i32 12, i32 101, i32 17, i32 204, i32 168,
	i32 95, i32 139, i32 126, i32 17, i32 81, i32 85, i32 66, i32 88,
	i32 76, i32 158, i32 157, i32 212, i32 144, i32 103, i32 29, i32 52,
	i32 151, i32 203, i32 5, i32 194, i32 199, i32 90, i32 117, i32 187,
	i32 182, i32 88, i32 63, i32 115, i32 58, i32 102, i32 190, i32 177,
	i32 50, i32 19, i32 200, i32 114, i32 104, i32 32, i32 3, i32 105,
	i32 197, i32 208, i32 86, i32 107, i32 73, i32 4, i32 38, i32 32,
	i32 57, i32 106, i32 75, i32 9, i32 126, i32 46, i32 9, i32 43,
	i32 4, i32 178, i32 35, i32 195, i32 31, i32 141, i32 95, i32 96,
	i32 49, i32 145, i32 115, i32 144, i32 2, i32 16, i32 118, i32 198,
	i32 161, i32 79, i32 82, i32 39, i32 37, i32 66, i32 141, i32 15,
	i32 46, i32 160, i32 197, i32 169, i32 119, i32 48, i32 72, i32 83,
	i32 203, i32 129, i32 178, i32 97, i32 124, i32 153, i32 26, i32 183,
	i32 120, i32 100, i32 28, i32 105, i32 153, i32 54, i32 173, i32 4,
	i32 101, i32 38, i32 33, i32 80, i32 96, i32 108, i32 21, i32 41,
	i32 174, i32 106, i32 152, i32 204, i32 2, i32 212, i32 137, i32 114,
	i32 60, i32 194, i32 98, i32 39, i32 25, i32 97, i32 92, i32 102,
	i32 10, i32 175, i32 200, i32 184, i32 90, i32 49, i32 64, i32 79,
	i32 103, i32 47, i32 196, i32 76, i32 190, i32 7, i32 84, i32 186,
	i32 91, i32 158, i32 214, i32 59, i32 33, i32 115, i32 119, i32 67,
	i32 85, i32 184, i32 138, i32 20, i32 11, i32 166, i32 136, i32 3,
	i32 28, i32 114, i32 102, i32 27, i32 15, i32 7, i32 87, i32 60,
	i32 73, i32 30, i32 66, i32 147, i32 83, i32 205, i32 161, i32 41,
	i32 120, i32 171, i32 134, i32 78, i32 181, i32 68, i32 177, i32 185,
	i32 147, i32 197, i32 109, i32 155, i32 20, i32 72, i32 160, i32 148,
	i32 124, i32 130, i32 207, i32 156, i32 157, i32 91, i32 145, i32 98,
	i32 20, i32 14, i32 138, i32 78, i32 61, i32 181, i32 171, i32 172,
	i32 15, i32 77, i32 140, i32 6, i32 23, i32 94, i32 1, i32 139,
	i32 137, i32 71, i32 150, i32 116, i32 25, i32 91, i32 99, i32 31,
	i32 45, i32 147, i32 112, i32 162, i32 35, i32 110, i32 22, i32 117,
	i32 58, i32 141, i32 148, i32 121, i32 123, i32 113, i32 143, i32 55,
	i32 0, i32 82, i32 108, i32 8, i32 123, i32 136, i32 202, i32 155,
	i32 9, i32 210, i32 48, i32 69, i32 163, i32 5, i32 167, i32 129,
	i32 135, i32 165, i32 144, i32 42, i32 173, i32 40, i32 189, i32 84,
	i32 57, i32 37, i32 130, i32 100, i32 142, i32 209, i32 170, i32 177,
	i32 206, i32 85, i32 186, i32 101, i32 26, i32 30, i32 163, i32 193,
	i32 18, i32 199, i32 130, i32 122, i32 159, i32 71, i32 169, i32 214,
	i32 107, i32 173, i32 174, i32 16, i32 148, i32 40, i32 128, i32 121,
	i32 38, i32 118, i32 47, i32 146, i32 87, i32 120, i32 34, i32 98,
	i32 53, i32 213, i32 97, i32 207, i32 131, i32 104, i32 132, i32 157,
	i32 24, i32 165, i32 152, i32 107, i32 211, i32 193, i32 194, i32 92,
	i32 62, i32 146, i32 93, i32 103, i32 5, i32 13, i32 124, i32 125,
	i32 122, i32 138, i32 196, i32 28, i32 74, i32 24, i32 24, i32 18,
	i32 140, i32 182, i32 172, i32 33, i32 104, i32 126, i32 94, i32 179,
	i32 167, i32 171, i32 39, i32 193, i32 29, i32 17, i32 175, i32 140,
	i32 154, i32 188, i32 207, i32 159, i32 133, i32 19, i32 206, i32 67,
	i32 202, i32 213, i32 168, i32 111, i32 151, i32 1, i32 189, i32 47,
	i32 164, i32 82, i32 63, i32 210, i32 109, i32 143, i32 186, i32 49,
	i32 14, i32 70, i32 187, i32 175, i32 209, i32 188, i32 195, i32 156,
	i32 81, i32 111, i32 185, i32 69, i32 65, i32 191, i32 135, i32 27,
	i32 164, i32 184, i32 34, i32 150, i32 162, i32 210, i32 45, i32 10,
	i32 113, i32 11, i32 54, i32 205, i32 53, i32 81, i32 121, i32 129,
	i32 86, i32 180, i32 68, i32 110, i32 67, i32 131, i32 125, i32 80,
	i32 178, i32 8, i32 191, i32 2, i32 195, i32 61, i32 176, i32 44,
	i32 146, i32 160, i32 131, i32 55, i32 23, i32 109, i32 136, i32 70,
	i32 72, i32 36, i32 29, i32 37, i32 187, i32 54, i32 64, i32 137,
	i32 52, i32 208, i32 93, i32 90, i32 152, i32 204, i32 128, i32 36,
	i32 89, i32 19, i32 75, i32 59, i32 205, i32 179, i32 179, i32 50,
	i32 6, i32 192, i32 93, i32 21, i32 166, i32 99, i32 50, i32 116,
	i32 133, i32 182, i32 79, i32 212, i32 63, i32 185, i32 27, i32 43,
	i32 7, i32 211, i32 113, i32 161, i32 189
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 4

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 4

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 u0x0000000000000000, ; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 4

; Functions

; Function attributes: memory(write, argmem: none, inaccessiblemem: none) "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" nofree norecurse nosync nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.mm.0)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 4, !tbaa !3
	ret void
}

; Strings
@.mm.0 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

;MarshalMethodName
@.MarshalMethodName.0_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: "no-trapping-math"="true" noreturn nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { memory(write, argmem: none, inaccessiblemem: none) "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" nofree norecurse nosync nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { "no-trapping-math"="true" noreturn nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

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
