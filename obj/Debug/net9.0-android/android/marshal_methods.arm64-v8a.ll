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

@assembly_image_cache = dso_local local_unnamed_addr global [340 x ptr] zeroinitializer, align 8

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [1020 x i64] [
	i64 u0x001e58127c546039, ; 0: lib_System.Globalization.dll.so => 41
	i64 u0x0024d0f62dee05bd, ; 1: Xamarin.KotlinX.Coroutines.Core.dll => 301
	i64 u0x0071cf2d27b7d61e, ; 2: lib_Xamarin.AndroidX.SwipeRefreshLayout.dll.so => 279
	i64 u0x01109b0e4d99e61f, ; 3: System.ComponentModel.Annotations.dll => 13
	i64 u0x02123411c4e01926, ; 4: lib_Xamarin.AndroidX.Navigation.Runtime.dll.so => 269
	i64 u0x022f31be406de945, ; 5: Microsoft.Extensions.Options.ConfigurationExtensions => 201
	i64 u0x0284512fad379f7e, ; 6: System.Runtime.Handles => 104
	i64 u0x02abedc11addc1ed, ; 7: lib_Mono.Android.Runtime.dll.so => 170
	i64 u0x02f55bf70672f5c8, ; 8: lib_System.IO.FileSystem.DriveInfo.dll.so => 47
	i64 u0x032267b2a94db371, ; 9: lib_Xamarin.AndroidX.AppCompat.dll.so => 225
	i64 u0x03621c804933a890, ; 10: System.Buffers => 7
	i64 u0x0363ac97a4cb84e6, ; 11: SQLitePCLRaw.provider.e_sqlite3.dll => 214
	i64 u0x0399610510a38a38, ; 12: lib_System.Private.DataContractSerialization.dll.so => 85
	i64 u0x043032f1d071fae0, ; 13: ru/Microsoft.Maui.Controls.resources => 329
	i64 u0x044440a55165631e, ; 14: lib-cs-Microsoft.Maui.Controls.resources.dll.so => 307
	i64 u0x046eb1581a80c6b0, ; 15: vi/Microsoft.Maui.Controls.resources => 335
	i64 u0x047408741db2431a, ; 16: Xamarin.AndroidX.DynamicAnimation => 245
	i64 u0x0517ef04e06e9f76, ; 17: System.Net.Primitives => 70
	i64 u0x0565d18c6da3de38, ; 18: Xamarin.AndroidX.RecyclerView => 272
	i64 u0x0581db89237110e9, ; 19: lib_System.Collections.dll.so => 12
	i64 u0x05989cb940b225a9, ; 20: Microsoft.Maui.dll => 206
	i64 u0x05a1c25e78e22d87, ; 21: lib_System.Runtime.CompilerServices.Unsafe.dll.so => 101
	i64 u0x06076b5d2b581f08, ; 22: zh-HK/Microsoft.Maui.Controls.resources => 336
	i64 u0x06388ffe9f6c161a, ; 23: System.Xml.Linq.dll => 155
	i64 u0x06600c4c124cb358, ; 24: System.Configuration.dll => 19
	i64 u0x067f95c5ddab55b3, ; 25: lib_Xamarin.AndroidX.Fragment.Ktx.dll.so => 250
	i64 u0x0680a433c781bb3d, ; 26: Xamarin.AndroidX.Collection.Jvm => 232
	i64 u0x0690533f9fc14683, ; 27: lib_Microsoft.AspNetCore.Components.dll.so => 176
	i64 u0x069fff96ec92a91d, ; 28: System.Xml.XPath.dll => 160
	i64 u0x070b0847e18dab68, ; 29: Xamarin.AndroidX.Emoji2.ViewsHelper.dll => 247
	i64 u0x0739448d84d3b016, ; 30: lib_Xamarin.AndroidX.VectorDrawable.dll.so => 282
	i64 u0x07469f2eecce9e85, ; 31: mscorlib.dll => 166
	i64 u0x07c57877c7ba78ad, ; 32: ru/Microsoft.Maui.Controls.resources.dll => 329
	i64 u0x07dcdc7460a0c5e4, ; 33: System.Collections.NonGeneric => 10
	i64 u0x08122e52765333c8, ; 34: lib_Microsoft.Extensions.Logging.Debug.dll.so => 199
	i64 u0x088610fc2509f69e, ; 35: lib_Xamarin.AndroidX.VectorDrawable.Animated.dll.so => 283
	i64 u0x08a7c865576bbde7, ; 36: System.Reflection.Primitives => 95
	i64 u0x08c9d051a4a817e5, ; 37: Xamarin.AndroidX.CustomView.PoolingContainer.dll => 243
	i64 u0x08f3c9788ee2153c, ; 38: Xamarin.AndroidX.DrawerLayout => 244
	i64 u0x09138715c92dba90, ; 39: lib_System.ComponentModel.Annotations.dll.so => 13
	i64 u0x0919c28b89381a0b, ; 40: lib_Microsoft.Extensions.Options.dll.so => 200
	i64 u0x092266563089ae3e, ; 41: lib_System.Collections.NonGeneric.dll.so => 10
	i64 u0x09d144a7e214d457, ; 42: System.Security.Cryptography => 126
	i64 u0x09e2b9f743db21a8, ; 43: lib_System.Reflection.Metadata.dll.so => 94
	i64 u0x0abb3e2b271edc45, ; 44: System.Threading.Channels.dll => 139
	i64 u0x0b06b1feab070143, ; 45: System.Formats.Tar => 38
	i64 u0x0b3b632c3bbee20c, ; 46: sk/Microsoft.Maui.Controls.resources => 330
	i64 u0x0b6aff547b84fbe9, ; 47: Xamarin.KotlinX.Serialization.Core.Jvm => 304
	i64 u0x0be2e1f8ce4064ed, ; 48: Xamarin.AndroidX.ViewPager => 285
	i64 u0x0c3ca6cc978e2aae, ; 49: pt-BR/Microsoft.Maui.Controls.resources => 326
	i64 u0x0c59ad9fbbd43abe, ; 50: Mono.Android => 171
	i64 u0x0c65741e86371ee3, ; 51: lib_Xamarin.Android.Glide.GifDecoder.dll.so => 219
	i64 u0x0c74af560004e816, ; 52: Microsoft.Win32.Registry.dll => 5
	i64 u0x0c7790f60165fc06, ; 53: lib_Microsoft.Maui.Essentials.dll.so => 207
	i64 u0x0c83c82812e96127, ; 54: lib_System.Net.Mail.dll.so => 66
	i64 u0x0cce4bce83380b7f, ; 55: Xamarin.AndroidX.Security.SecurityCrypto => 276
	i64 u0x0d13cd7cce4284e4, ; 56: System.Security.SecureString => 129
	i64 u0x0d63f4f73521c24f, ; 57: lib_Xamarin.AndroidX.SavedState.SavedState.Ktx.dll.so => 275
	i64 u0x0e04e702012f8463, ; 58: Xamarin.AndroidX.Emoji2 => 246
	i64 u0x0e14e73a54dda68e, ; 59: lib_System.Net.NameResolution.dll.so => 67
	i64 u0x0f37dd7a62ae99af, ; 60: lib_Xamarin.AndroidX.Collection.Ktx.dll.so => 233
	i64 u0x0f5e7abaa7cf470a, ; 61: System.Net.HttpListener => 65
	i64 u0x1001f97bbe242e64, ; 62: System.IO.UnmanagedMemoryStream => 56
	i64 u0x102a31b45304b1da, ; 63: Xamarin.AndroidX.CustomView => 242
	i64 u0x1065c4cb554c3d75, ; 64: System.IO.IsolatedStorage.dll => 51
	i64 u0x10f6cfcbcf801616, ; 65: System.IO.Compression.Brotli => 42
	i64 u0x114443cdcf2091f1, ; 66: System.Security.Cryptography.Primitives => 124
	i64 u0x11a603952763e1d4, ; 67: System.Net.Mail => 66
	i64 u0x11a70d0e1009fb11, ; 68: System.Net.WebSockets.dll => 80
	i64 u0x11f26371eee0d3c1, ; 69: lib_Xamarin.AndroidX.Lifecycle.Runtime.Ktx.dll.so => 260
	i64 u0x12128b3f59302d47, ; 70: lib_System.Xml.Serialization.dll.so => 157
	i64 u0x123639456fb056da, ; 71: System.Reflection.Emit.Lightweight.dll => 91
	i64 u0x12521e9764603eaa, ; 72: lib_System.Resources.Reader.dll.so => 98
	i64 u0x125b7f94acb989db, ; 73: Xamarin.AndroidX.RecyclerView.dll => 272
	i64 u0x12d3b63863d4ab0b, ; 74: lib_System.Threading.Overlapped.dll.so => 140
	i64 u0x134eab1061c395ee, ; 75: System.Transactions => 150
	i64 u0x138567fa954faa55, ; 76: Xamarin.AndroidX.Browser => 229
	i64 u0x13a01de0cbc3f06c, ; 77: lib-fr-Microsoft.Maui.Controls.resources.dll.so => 313
	i64 u0x13beedefb0e28a45, ; 78: lib_System.Xml.XmlDocument.dll.so => 161
	i64 u0x13f1e5e209e91af4, ; 79: lib_Java.Interop.dll.so => 168
	i64 u0x13f1e880c25d96d1, ; 80: he/Microsoft.Maui.Controls.resources => 314
	i64 u0x143d8ea60a6a4011, ; 81: Microsoft.Extensions.DependencyInjection.Abstractions => 188
	i64 u0x1497051b917530bd, ; 82: lib_System.Net.WebSockets.dll.so => 80
	i64 u0x14d612a531c79c05, ; 83: Xamarin.JSpecify.dll => 296
	i64 u0x14e68447938213b7, ; 84: Xamarin.AndroidX.Collection.Ktx.dll => 233
	i64 u0x152a448bd1e745a7, ; 85: Microsoft.Win32.Primitives => 4
	i64 u0x1557de0138c445f4, ; 86: lib_Microsoft.Win32.Registry.dll.so => 5
	i64 u0x15bdc156ed462f2f, ; 87: lib_System.IO.FileSystem.dll.so => 50
	i64 u0x15e300c2c1668655, ; 88: System.Resources.Writer.dll => 100
	i64 u0x16bf2a22df043a09, ; 89: System.IO.Pipes.dll => 55
	i64 u0x16ea2b318ad2d830, ; 90: System.Security.Cryptography.Algorithms => 119
	i64 u0x16eeae54c7ebcc08, ; 91: System.Reflection.dll => 97
	i64 u0x17125c9a85b4929f, ; 92: lib_netstandard.dll.so => 167
	i64 u0x1716866f7416792e, ; 93: lib_System.Security.AccessControl.dll.so => 117
	i64 u0x174f71c46216e44a, ; 94: Xamarin.KotlinX.Coroutines.Core => 301
	i64 u0x1752c12f1e1fc00c, ; 95: System.Core => 21
	i64 u0x17b56e25558a5d36, ; 96: lib-hu-Microsoft.Maui.Controls.resources.dll.so => 317
	i64 u0x17f9358913beb16a, ; 97: System.Text.Encodings.Web => 136
	i64 u0x1809fb23f29ba44a, ; 98: lib_System.Reflection.TypeExtensions.dll.so => 96
	i64 u0x18402a709e357f3b, ; 99: lib_Xamarin.KotlinX.Serialization.Core.Jvm.dll.so => 304
	i64 u0x18a9befae51bb361, ; 100: System.Net.WebClient => 76
	i64 u0x18f0ce884e87d89a, ; 101: nb/Microsoft.Maui.Controls.resources.dll => 323
	i64 u0x19777fba3c41b398, ; 102: Xamarin.AndroidX.Startup.StartupRuntime.dll => 278
	i64 u0x19a4c090f14ebb66, ; 103: System.Security.Claims => 118
	i64 u0x1a91866a319e9259, ; 104: lib_System.Collections.Concurrent.dll.so => 8
	i64 u0x1aac34d1917ba5d3, ; 105: lib_System.dll.so => 164
	i64 u0x1aad60783ffa3e5b, ; 106: lib-th-Microsoft.Maui.Controls.resources.dll.so => 332
	i64 u0x1aea8f1c3b282172, ; 107: lib_System.Net.Ping.dll.so => 69
	i64 u0x1b4b7a1d0d265fa2, ; 108: Xamarin.Android.Glide.DiskLruCache => 218
	i64 u0x1b8700ce6e547c0b, ; 109: lib_Microsoft.AspNetCore.Components.Forms.dll.so => 177
	i64 u0x1bbdb16cfa73e785, ; 110: Xamarin.AndroidX.Lifecycle.Runtime.Ktx.Android => 261
	i64 u0x1bc766e07b2b4241, ; 111: Xamarin.AndroidX.ResourceInspection.Annotation.dll => 273
	i64 u0x1c292b1598348d77, ; 112: Microsoft.Extensions.Diagnostics.dll => 189
	i64 u0x1c5217a9e4973753, ; 113: lib_Microsoft.Extensions.FileProviders.Physical.dll.so => 194
	i64 u0x1c753b5ff15bce1b, ; 114: Mono.Android.Runtime.dll => 170
	i64 u0x1cd47467799d8250, ; 115: System.Threading.Tasks.dll => 144
	i64 u0x1d23eafdc6dc346c, ; 116: System.Globalization.Calendars.dll => 39
	i64 u0x1da4110562816681, ; 117: Xamarin.AndroidX.Security.SecurityCrypto.dll => 276
	i64 u0x1db6820994506bf5, ; 118: System.IO.FileSystem.AccessControl.dll => 46
	i64 u0x1dbb0c2c6a999acb, ; 119: System.Diagnostics.StackTrace => 29
	i64 u0x1e3d87657e9659bc, ; 120: Xamarin.AndroidX.Navigation.UI => 270
	i64 u0x1e71143913d56c10, ; 121: lib-ko-Microsoft.Maui.Controls.resources.dll.so => 321
	i64 u0x1e7c31185e2fb266, ; 122: lib_System.Threading.Tasks.Parallel.dll.so => 143
	i64 u0x1ed8fcce5e9b50a0, ; 123: Microsoft.Extensions.Options.dll => 200
	i64 u0x1f055d15d807e1b2, ; 124: System.Xml.XmlSerializer => 162
	i64 u0x1f1ed22c1085f044, ; 125: lib_System.Diagnostics.FileVersionInfo.dll.so => 27
	i64 u0x1f61df9c5b94d2c1, ; 126: lib_System.Numerics.dll.so => 83
	i64 u0x1f750bb5421397de, ; 127: lib_Xamarin.AndroidX.Tracing.Tracing.dll.so => 280
	i64 u0x20237ea48006d7a8, ; 128: lib_System.Net.WebClient.dll.so => 76
	i64 u0x209375905fcc1bad, ; 129: lib_System.IO.Compression.Brotli.dll.so => 42
	i64 u0x20fab3cf2dfbc8df, ; 130: lib_System.Diagnostics.Process.dll.so => 28
	i64 u0x2110167c128cba15, ; 131: System.Globalization => 41
	i64 u0x21419508838f7547, ; 132: System.Runtime.CompilerServices.VisualC => 102
	i64 u0x2174319c0d835bc9, ; 133: System.Runtime => 116
	i64 u0x2198e5bc8b7153fa, ; 134: Xamarin.AndroidX.Annotation.Experimental.dll => 223
	i64 u0x219ea1b751a4dee4, ; 135: lib_System.IO.Compression.ZipFile.dll.so => 44
	i64 u0x21cc7e445dcd5469, ; 136: System.Reflection.Emit.ILGeneration => 90
	i64 u0x220fd4f2e7c48170, ; 137: th/Microsoft.Maui.Controls.resources => 332
	i64 u0x224538d85ed15a82, ; 138: System.IO.Pipes => 55
	i64 u0x22908438c6bed1af, ; 139: lib_System.Threading.Timer.dll.so => 147
	i64 u0x237be844f1f812c7, ; 140: System.Threading.Thread.dll => 145
	i64 u0x23852b3bdc9f7096, ; 141: System.Resources.ResourceManager => 99
	i64 u0x23986dd7e5d4fc01, ; 142: System.IO.FileSystem.Primitives.dll => 48
	i64 u0x2407aef2bbe8fadf, ; 143: System.Console => 20
	i64 u0x240abe014b27e7d3, ; 144: Xamarin.AndroidX.Core.dll => 238
	i64 u0x247619fe4413f8bf, ; 145: System.Runtime.Serialization.Primitives.dll => 113
	i64 u0x24de8d301281575e, ; 146: Xamarin.Android.Glide => 216
	i64 u0x252073cc3caa62c2, ; 147: fr/Microsoft.Maui.Controls.resources.dll => 313
	i64 u0x256b8d41255f01b1, ; 148: Xamarin.Google.Crypto.Tink.Android => 291
	i64 u0x25a0a7eff76ea08e, ; 149: SQLitePCLRaw.batteries_v2.dll => 211
	i64 u0x2662c629b96b0b30, ; 150: lib_Xamarin.Kotlin.StdLib.dll.so => 297
	i64 u0x268c1439f13bcc29, ; 151: lib_Microsoft.Extensions.Primitives.dll.so => 202
	i64 u0x26a670e154a9c54b, ; 152: System.Reflection.Extensions.dll => 93
	i64 u0x26d077d9678fe34f, ; 153: System.IO.dll => 57
	i64 u0x273f3515de5faf0d, ; 154: id/Microsoft.Maui.Controls.resources.dll => 318
	i64 u0x2742545f9094896d, ; 155: hr/Microsoft.Maui.Controls.resources => 316
	i64 u0x2759af78ab94d39b, ; 156: System.Net.WebSockets => 80
	i64 u0x27b2b16f3e9de038, ; 157: Xamarin.Google.Crypto.Tink.Android.dll => 291
	i64 u0x27b410442fad6cf1, ; 158: Java.Interop.dll => 168
	i64 u0x27b97e0d52c3034a, ; 159: System.Diagnostics.Debug => 26
	i64 u0x27d02a8c78fe0900, ; 160: QuestPDF.dll => 209
	i64 u0x2801845a2c71fbfb, ; 161: System.Net.Primitives.dll => 70
	i64 u0x286835e259162700, ; 162: lib_Xamarin.AndroidX.ProfileInstaller.ProfileInstaller.dll.so => 271
	i64 u0x28e52865585a1ebe, ; 163: Microsoft.Extensions.Diagnostics.Abstractions.dll => 190
	i64 u0x2949f3617a02c6b2, ; 164: Xamarin.AndroidX.ExifInterface => 248
	i64 u0x2a128783efe70ba0, ; 165: uk/Microsoft.Maui.Controls.resources.dll => 334
	i64 u0x2a3b095612184159, ; 166: lib_System.Net.NetworkInformation.dll.so => 68
	i64 u0x2a6507a5ffabdf28, ; 167: System.Diagnostics.TraceSource.dll => 32
	i64 u0x2ad156c8e1354139, ; 168: fi/Microsoft.Maui.Controls.resources => 312
	i64 u0x2ad5d6b13b7a3e04, ; 169: System.ComponentModel.DataAnnotations.dll => 14
	i64 u0x2af298f63581d886, ; 170: System.Text.RegularExpressions.dll => 138
	i64 u0x2afc1c4f898552ee, ; 171: lib_System.Formats.Asn1.dll.so => 37
	i64 u0x2b148910ed40fbf9, ; 172: zh-Hant/Microsoft.Maui.Controls.resources.dll => 338
	i64 u0x2b4d4904cebfa4e9, ; 173: Microsoft.Extensions.FileSystemGlobbing => 195
	i64 u0x2b6989d78cba9a15, ; 174: Xamarin.AndroidX.Concurrent.Futures.dll => 234
	i64 u0x2c8bd14bb93a7d82, ; 175: lib-pl-Microsoft.Maui.Controls.resources.dll.so => 325
	i64 u0x2cbd9262ca785540, ; 176: lib_System.Text.Encoding.CodePages.dll.so => 133
	i64 u0x2cc9e1fed6257257, ; 177: lib_System.Reflection.Emit.Lightweight.dll.so => 91
	i64 u0x2cd723e9fe623c7c, ; 178: lib_System.Private.Xml.Linq.dll.so => 87
	i64 u0x2d169d318a968379, ; 179: System.Threading.dll => 148
	i64 u0x2d47774b7d993f59, ; 180: sv/Microsoft.Maui.Controls.resources.dll => 331
	i64 u0x2d5ffcae1ad0aaca, ; 181: System.Data.dll => 24
	i64 u0x2db915caf23548d2, ; 182: System.Text.Json.dll => 137
	i64 u0x2dcaa0bb15a4117a, ; 183: System.IO.UnmanagedMemoryStream.dll => 56
	i64 u0x2e5a40c319acb800, ; 184: System.IO.FileSystem => 50
	i64 u0x2e6f1f226821322a, ; 185: el/Microsoft.Maui.Controls.resources.dll => 310
	i64 u0x2e8ff3fae87a8245, ; 186: lib_Microsoft.JSInterop.dll.so => 203
	i64 u0x2f02f94df3200fe5, ; 187: System.Diagnostics.Process => 28
	i64 u0x2f2e98e1c89b1aff, ; 188: System.Xml.ReaderWriter => 156
	i64 u0x2f5911d9ba814e4e, ; 189: System.Diagnostics.Tracing => 33
	i64 u0x2f84070a459bc31f, ; 190: lib_System.Xml.dll.so => 163
	i64 u0x2ff49de6a71764a1, ; 191: lib_Microsoft.Extensions.Http.dll.so => 196
	i64 u0x309ee9eeec09a71e, ; 192: lib_Xamarin.AndroidX.Fragment.dll.so => 249
	i64 u0x30c6dda129408828, ; 193: System.IO.IsolatedStorage => 51
	i64 u0x310d9651ec86c411, ; 194: Microsoft.Extensions.FileProviders.Embedded => 193
	i64 u0x31195fef5d8fb552, ; 195: _Microsoft.Android.Resource.Designer.dll => 339
	i64 u0x312c8ed623cbfc8d, ; 196: Xamarin.AndroidX.Window.dll => 287
	i64 u0x31496b779ed0663d, ; 197: lib_System.Reflection.DispatchProxy.dll.so => 89
	i64 u0x315f08d19390dc36, ; 198: Xamarin.Google.ErrorProne.TypeAnnotations => 293
	i64 u0x32243413e774362a, ; 199: Xamarin.AndroidX.CardView.dll => 230
	i64 u0x3235427f8d12dae1, ; 200: lib_System.Drawing.Primitives.dll.so => 34
	i64 u0x329753a17a517811, ; 201: fr/Microsoft.Maui.Controls.resources => 313
	i64 u0x32aa989ff07a84ff, ; 202: lib_System.Xml.ReaderWriter.dll.so => 156
	i64 u0x33642d5508314e46, ; 203: Microsoft.Extensions.FileSystemGlobbing.dll => 195
	i64 u0x33829542f112d59b, ; 204: System.Collections.Immutable => 9
	i64 u0x33a31443733849fe, ; 205: lib-es-Microsoft.Maui.Controls.resources.dll.so => 311
	i64 u0x341abc357fbb4ebf, ; 206: lib_System.Net.Sockets.dll.so => 75
	i64 u0x3496c1e2dcaf5ecc, ; 207: lib_System.IO.Pipes.AccessControl.dll.so => 54
	i64 u0x34bd01fd4be06ee3, ; 208: lib_Microsoft.Extensions.FileProviders.Composite.dll.so => 192
	i64 u0x34dfd74fe2afcf37, ; 209: Microsoft.Maui => 206
	i64 u0x34e292762d9615df, ; 210: cs/Microsoft.Maui.Controls.resources.dll => 307
	i64 u0x3508234247f48404, ; 211: Microsoft.Maui.Controls => 204
	i64 u0x353590da528c9d22, ; 212: System.ComponentModel.Annotations => 13
	i64 u0x3549870798b4cd30, ; 213: lib_Xamarin.AndroidX.ViewPager2.dll.so => 286
	i64 u0x355282fc1c909694, ; 214: Microsoft.Extensions.Configuration => 182
	i64 u0x3552fc5d578f0fbf, ; 215: Xamarin.AndroidX.Arch.Core.Common => 227
	i64 u0x355c649948d55d97, ; 216: lib_System.Runtime.Intrinsics.dll.so => 108
	i64 u0x35ea9d1c6834bc8c, ; 217: Xamarin.AndroidX.Lifecycle.ViewModel.Ktx.dll => 264
	i64 u0x3628ab68db23a01a, ; 218: lib_System.Diagnostics.Tools.dll.so => 31
	i64 u0x3673b042508f5b6b, ; 219: lib_System.Runtime.Extensions.dll.so => 103
	i64 u0x36740f1a8ecdc6c4, ; 220: System.Numerics => 83
	i64 u0x36b2b50fdf589ae2, ; 221: System.Reflection.Emit.Lightweight => 91
	i64 u0x36cada77dc79928b, ; 222: System.IO.MemoryMappedFiles => 52
	i64 u0x374ef46b06791af6, ; 223: System.Reflection.Primitives.dll => 95
	i64 u0x376bf93e521a5417, ; 224: lib_Xamarin.Jetbrains.Annotations.dll.so => 295
	i64 u0x37bc29f3183003b6, ; 225: lib_System.IO.dll.so => 57
	i64 u0x380134e03b1e160a, ; 226: System.Collections.Immutable.dll => 9
	i64 u0x38049b5c59b39324, ; 227: System.Runtime.CompilerServices.Unsafe => 101
	i64 u0x385c17636bb6fe6e, ; 228: Xamarin.AndroidX.CustomView.dll => 242
	i64 u0x38869c811d74050e, ; 229: System.Net.NameResolution.dll => 67
	i64 u0x393c226616977fdb, ; 230: lib_Xamarin.AndroidX.ViewPager.dll.so => 285
	i64 u0x395e37c3334cf82a, ; 231: lib-ca-Microsoft.Maui.Controls.resources.dll.so => 306
	i64 u0x39c3107c28752af1, ; 232: lib_Microsoft.Extensions.FileProviders.Abstractions.dll.so => 191
	i64 u0x3ab5859054645f72, ; 233: System.Security.Cryptography.Primitives.dll => 124
	i64 u0x3ad75090c3fac0e9, ; 234: lib_Xamarin.AndroidX.ResourceInspection.Annotation.dll.so => 273
	i64 u0x3ae44ac43a1fbdbb, ; 235: System.Runtime.Serialization => 115
	i64 u0x3b860f9932505633, ; 236: lib_System.Text.Encoding.Extensions.dll.so => 134
	i64 u0x3be6248c2bc7dc8c, ; 237: Microsoft.JSInterop.dll => 203
	i64 u0x3c3aafb6b3a00bf6, ; 238: lib_System.Security.Cryptography.X509Certificates.dll.so => 125
	i64 u0x3c4049146b59aa90, ; 239: System.Runtime.InteropServices.JavaScript => 105
	i64 u0x3c7c495f58ac5ee9, ; 240: Xamarin.Kotlin.StdLib => 297
	i64 u0x3c7e5ed3d5db71bb, ; 241: System.Security => 130
	i64 u0x3cd9d281d402eb9b, ; 242: Xamarin.AndroidX.Browser.dll => 229
	i64 u0x3d1c50cc001a991e, ; 243: Xamarin.Google.Guava.ListenableFuture.dll => 294
	i64 u0x3d2b1913edfc08d7, ; 244: lib_System.Threading.ThreadPool.dll.so => 146
	i64 u0x3d46f0b995082740, ; 245: System.Xml.Linq => 155
	i64 u0x3d8a8f400514a790, ; 246: Xamarin.AndroidX.Fragment.Ktx.dll => 250
	i64 u0x3d9c2a242b040a50, ; 247: lib_Xamarin.AndroidX.Core.dll.so => 238
	i64 u0x3da7781d6333a8fe, ; 248: SQLitePCLRaw.batteries_v2 => 211
	i64 u0x3db495de2204755c, ; 249: Microsoft.Extensions.Configuration.FileExtensions => 185
	i64 u0x3dbb6b9f5ab90fa7, ; 250: lib_Xamarin.AndroidX.DynamicAnimation.dll.so => 245
	i64 u0x3e5441657549b213, ; 251: Xamarin.AndroidX.ResourceInspection.Annotation => 273
	i64 u0x3e57d4d195c53c2e, ; 252: System.Reflection.TypeExtensions => 96
	i64 u0x3e616ab4ed1f3f15, ; 253: lib_System.Data.dll.so => 24
	i64 u0x3e7f8912b96e5065, ; 254: Microsoft.AspNetCore.Components.WebView.dll => 179
	i64 u0x3f1d226e6e06db7e, ; 255: Xamarin.AndroidX.SlidingPaneLayout.dll => 277
	i64 u0x3f510adf788828dd, ; 256: System.Threading.Tasks.Extensions => 142
	i64 u0x400eb4a58d8d746b, ; 257: lib_QuestPDF.dll.so => 209
	i64 u0x407a10bb4bf95829, ; 258: lib_Xamarin.AndroidX.Navigation.Common.dll.so => 267
	i64 u0x40c98b6bd77346d4, ; 259: Microsoft.VisualBasic.dll => 3
	i64 u0x41833cf766d27d96, ; 260: mscorlib => 166
	i64 u0x41cab042be111c34, ; 261: lib_Xamarin.AndroidX.AppCompat.AppCompatResources.dll.so => 226
	i64 u0x423a9ecc4d905a88, ; 262: lib_System.Resources.ResourceManager.dll.so => 99
	i64 u0x423bf51ae7def810, ; 263: System.Xml.XPath => 160
	i64 u0x42462ff15ddba223, ; 264: System.Resources.Reader.dll => 98
	i64 u0x4291015ff4e5ef71, ; 265: Xamarin.AndroidX.Core.ViewTree.dll => 240
	i64 u0x42a31b86e6ccc3f0, ; 266: System.Diagnostics.Contracts => 25
	i64 u0x430e95b891249788, ; 267: lib_System.Reflection.Emit.dll.so => 92
	i64 u0x43375950ec7c1b6a, ; 268: netstandard.dll => 167
	i64 u0x434c4e1d9284cdae, ; 269: Mono.Android.dll => 171
	i64 u0x43505013578652a0, ; 270: lib_Xamarin.AndroidX.Activity.Ktx.dll.so => 221
	i64 u0x437d06c381ed575a, ; 271: lib_Microsoft.VisualBasic.dll.so => 3
	i64 u0x43950f84de7cc79a, ; 272: pl/Microsoft.Maui.Controls.resources.dll => 325
	i64 u0x43e8ca5bc927ff37, ; 273: lib_Xamarin.AndroidX.Emoji2.ViewsHelper.dll.so => 247
	i64 u0x448bd33429269b19, ; 274: Microsoft.CSharp => 1
	i64 u0x4499fa3c8e494654, ; 275: lib_System.Runtime.Serialization.Primitives.dll.so => 113
	i64 u0x4515080865a951a5, ; 276: Xamarin.Kotlin.StdLib.dll => 297
	i64 u0x4545802489b736b9, ; 277: Xamarin.AndroidX.Fragment.Ktx => 250
	i64 u0x454b4d1e66bb783c, ; 278: Xamarin.AndroidX.Lifecycle.Process => 257
	i64 u0x45c40276a42e283e, ; 279: System.Diagnostics.TraceSource => 32
	i64 u0x45d443f2a29adc37, ; 280: System.AppContext.dll => 6
	i64 u0x46a4213bc97fe5ae, ; 281: lib-ru-Microsoft.Maui.Controls.resources.dll.so => 329
	i64 u0x47358bd471172e1d, ; 282: lib_System.Xml.Linq.dll.so => 155
	i64 u0x47daf4e1afbada10, ; 283: pt/Microsoft.Maui.Controls.resources => 327
	i64 u0x480c0a47dd42dd81, ; 284: lib_System.IO.MemoryMappedFiles.dll.so => 52
	i64 u0x49e952f19a4e2022, ; 285: System.ObjectModel => 84
	i64 u0x49f9e6948a8131e4, ; 286: lib_Xamarin.AndroidX.VersionedParcelable.dll.so => 284
	i64 u0x4a5667b2462a664b, ; 287: lib_Xamarin.AndroidX.Navigation.UI.dll.so => 270
	i64 u0x4a7a18981dbd56bc, ; 288: System.IO.Compression.FileSystem.dll => 43
	i64 u0x4aa5c60350917c06, ; 289: lib_Xamarin.AndroidX.Lifecycle.LiveData.Core.Ktx.dll.so => 256
	i64 u0x4b07a0ed0ab33ff4, ; 290: System.Runtime.Extensions.dll => 103
	i64 u0x4b576d47ac054f3c, ; 291: System.IO.FileSystem.AccessControl => 46
	i64 u0x4b7b6532ded934b7, ; 292: System.Text.Json => 137
	i64 u0x4c7755cf07ad2d5f, ; 293: System.Net.Http.Json.dll => 63
	i64 u0x4cc5f15266470798, ; 294: lib_Xamarin.AndroidX.Loader.dll.so => 266
	i64 u0x4cf6f67dc77aacd2, ; 295: System.Net.NetworkInformation.dll => 68
	i64 u0x4d09b927c2d8c67c, ; 296: Markdig.dll => 174
	i64 u0x4d3183dd245425d4, ; 297: System.Net.WebSockets.Client.dll => 79
	i64 u0x4d479f968a05e504, ; 298: System.Linq.Expressions.dll => 58
	i64 u0x4d55a010ffc4faff, ; 299: System.Private.Xml => 88
	i64 u0x4d5cbe77561c5b2e, ; 300: System.Web.dll => 153
	i64 u0x4d77512dbd86ee4c, ; 301: lib_Xamarin.AndroidX.Arch.Core.Common.dll.so => 227
	i64 u0x4d7793536e79c309, ; 302: System.ServiceProcess => 132
	i64 u0x4d95fccc1f67c7ca, ; 303: System.Runtime.Loader.dll => 109
	i64 u0x4dcf44c3c9b076a2, ; 304: it/Microsoft.Maui.Controls.resources.dll => 319
	i64 u0x4dd9247f1d2c3235, ; 305: Xamarin.AndroidX.Loader.dll => 266
	i64 u0x4df510084e2a0bae, ; 306: Microsoft.JSInterop => 203
	i64 u0x4e2aeee78e2c4a87, ; 307: Xamarin.AndroidX.ProfileInstaller.ProfileInstaller => 271
	i64 u0x4e32f00cb0937401, ; 308: Mono.Android.Runtime => 170
	i64 u0x4e5eea4668ac2b18, ; 309: System.Text.Encoding.CodePages => 133
	i64 u0x4ebd0c4b82c5eefc, ; 310: lib_System.Threading.Channels.dll.so => 139
	i64 u0x4ee8eaa9c9c1151a, ; 311: System.Globalization.Calendars => 39
	i64 u0x4f21ee6ef9eb527e, ; 312: ca/Microsoft.Maui.Controls.resources => 306
	i64 u0x4fd5f3ee53d0a4f0, ; 313: SQLitePCLRaw.lib.e_sqlite3.android => 213
	i64 u0x4fdc964ec1888e25, ; 314: lib_Microsoft.Extensions.Configuration.Binder.dll.so => 184
	i64 u0x5037f0be3c28c7a3, ; 315: lib_Microsoft.Maui.Controls.dll.so => 204
	i64 u0x50c3a29b21050d45, ; 316: System.Linq.Parallel.dll => 59
	i64 u0x5116b21580ae6eb0, ; 317: Microsoft.Extensions.Configuration.Binder.dll => 184
	i64 u0x5131bbe80989093f, ; 318: Xamarin.AndroidX.Lifecycle.ViewModel.Android.dll => 263
	i64 u0x516324a5050a7e3c, ; 319: System.Net.WebProxy => 78
	i64 u0x516d6f0b21a303de, ; 320: lib_System.Diagnostics.Contracts.dll.so => 25
	i64 u0x51bb8a2afe774e32, ; 321: System.Drawing => 35
	i64 u0x5247c5c32a4140f0, ; 322: System.Resources.Reader => 98
	i64 u0x526bb15e3c386364, ; 323: Xamarin.AndroidX.Lifecycle.Runtime.Ktx.dll => 260
	i64 u0x526ce79eb8e90527, ; 324: lib_System.Net.Primitives.dll.so => 70
	i64 u0x52829f00b4467c38, ; 325: lib_System.Data.Common.dll.so => 22
	i64 u0x529ffe06f39ab8db, ; 326: Xamarin.AndroidX.Core => 238
	i64 u0x52ff996554dbf352, ; 327: Microsoft.Maui.Graphics => 208
	i64 u0x535f7e40e8fef8af, ; 328: lib-sk-Microsoft.Maui.Controls.resources.dll.so => 330
	i64 u0x53978aac584c666e, ; 329: lib_System.Security.Cryptography.Cng.dll.so => 120
	i64 u0x53a96d5c86c9e194, ; 330: System.Net.NetworkInformation => 68
	i64 u0x53be1038a61e8d44, ; 331: System.Runtime.InteropServices.RuntimeInformation.dll => 106
	i64 u0x53c3014b9437e684, ; 332: lib-zh-HK-Microsoft.Maui.Controls.resources.dll.so => 336
	i64 u0x5435e6f049e9bc37, ; 333: System.Security.Claims.dll => 118
	i64 u0x54795225dd1587af, ; 334: lib_System.Runtime.dll.so => 116
	i64 u0x547a34f14e5f6210, ; 335: Xamarin.AndroidX.Lifecycle.Common.dll => 252
	i64 u0x556e8b63b660ab8b, ; 336: Xamarin.AndroidX.Lifecycle.Common.Jvm.dll => 253
	i64 u0x5588627c9a108ec9, ; 337: System.Collections.Specialized => 11
	i64 u0x55a898e4f42e3fae, ; 338: Microsoft.VisualBasic.Core.dll => 2
	i64 u0x55fa0c610fe93bb1, ; 339: lib_System.Security.Cryptography.OpenSsl.dll.so => 123
	i64 u0x56442b99bc64bb47, ; 340: System.Runtime.Serialization.Xml.dll => 114
	i64 u0x56a8b26e1aeae27b, ; 341: System.Threading.Tasks.Dataflow => 141
	i64 u0x56f932d61e93c07f, ; 342: System.Globalization.Extensions => 40
	i64 u0x571c5cfbec5ae8e2, ; 343: System.Private.Uri => 86
	i64 u0x576499c9f52fea31, ; 344: Xamarin.AndroidX.Annotation => 222
	i64 u0x578cd35c91d7b347, ; 345: lib_SQLitePCLRaw.core.dll.so => 212
	i64 u0x579a06fed6eec900, ; 346: System.Private.CoreLib.dll => 172
	i64 u0x57c542c14049b66d, ; 347: System.Diagnostics.DiagnosticSource => 215
	i64 u0x581a8bd5cfda563e, ; 348: System.Threading.Timer => 147
	i64 u0x584ac38e21d2fde1, ; 349: Microsoft.Extensions.Configuration.Binder => 184
	i64 u0x58601b2dda4a27b9, ; 350: lib-ja-Microsoft.Maui.Controls.resources.dll.so => 320
	i64 u0x58688d9af496b168, ; 351: Microsoft.Extensions.DependencyInjection.dll => 187
	i64 u0x588c167a79db6bfb, ; 352: lib_Xamarin.Google.ErrorProne.Annotations.dll.so => 292
	i64 u0x5906028ae5151104, ; 353: Xamarin.AndroidX.Activity.Ktx => 221
	i64 u0x595a356d23e8da9a, ; 354: lib_Microsoft.CSharp.dll.so => 1
	i64 u0x59f9e60b9475085f, ; 355: lib_Xamarin.AndroidX.Annotation.Experimental.dll.so => 223
	i64 u0x5a745f5101a75527, ; 356: lib_System.IO.Compression.FileSystem.dll.so => 43
	i64 u0x5a89a886ae30258d, ; 357: lib_Xamarin.AndroidX.CoordinatorLayout.dll.so => 237
	i64 u0x5a8f6699f4a1caa9, ; 358: lib_System.Threading.dll.so => 148
	i64 u0x5ae9cd33b15841bf, ; 359: System.ComponentModel => 18
	i64 u0x5b54391bdc6fcfe6, ; 360: System.Private.DataContractSerialization => 85
	i64 u0x5b5f0e240a06a2a2, ; 361: da/Microsoft.Maui.Controls.resources.dll => 308
	i64 u0x5b8109e8e14c5e3e, ; 362: System.Globalization.Extensions.dll => 40
	i64 u0x5bddd04d72a9e350, ; 363: Xamarin.AndroidX.Lifecycle.LiveData.Core.Ktx => 256
	i64 u0x5bdf16b09da116ab, ; 364: Xamarin.AndroidX.Collection => 231
	i64 u0x5c019d5266093159, ; 365: lib_Xamarin.AndroidX.Lifecycle.Runtime.Ktx.Android.dll.so => 261
	i64 u0x5c30a4a35f9cc8c4, ; 366: lib_System.Reflection.Extensions.dll.so => 93
	i64 u0x5c393624b8176517, ; 367: lib_Microsoft.Extensions.Logging.dll.so => 197
	i64 u0x5c53c29f5073b0c9, ; 368: System.Diagnostics.FileVersionInfo => 27
	i64 u0x5c87463c575c7616, ; 369: lib_System.Globalization.Extensions.dll.so => 40
	i64 u0x5d0a4a29b02d9d3c, ; 370: System.Net.WebHeaderCollection.dll => 77
	i64 u0x5d25ef991dd9a85c, ; 371: Microsoft.AspNetCore.Components.WebView.Maui.dll => 180
	i64 u0x5d40c9b15181641f, ; 372: lib_Xamarin.AndroidX.Emoji2.dll.so => 246
	i64 u0x5d6ca10d35e9485b, ; 373: lib_Xamarin.AndroidX.Concurrent.Futures.dll.so => 234
	i64 u0x5d7ec76c1c703055, ; 374: System.Threading.Tasks.Parallel => 143
	i64 u0x5db0cbbd1028510e, ; 375: lib_System.Runtime.InteropServices.dll.so => 107
	i64 u0x5db30905d3e5013b, ; 376: Xamarin.AndroidX.Collection.Jvm.dll => 232
	i64 u0x5e467bc8f09ad026, ; 377: System.Collections.Specialized.dll => 11
	i64 u0x5e5173b3208d97e7, ; 378: System.Runtime.Handles.dll => 104
	i64 u0x5ea92fdb19ec8c4c, ; 379: System.Text.Encodings.Web.dll => 136
	i64 u0x5eb8046dd40e9ac3, ; 380: System.ComponentModel.Primitives => 16
	i64 u0x5ec272d219c9aba4, ; 381: System.Security.Cryptography.Csp.dll => 121
	i64 u0x5eee1376d94c7f5e, ; 382: System.Net.HttpListener.dll => 65
	i64 u0x5f36ccf5c6a57e24, ; 383: System.Xml.ReaderWriter.dll => 156
	i64 u0x5f4294b9b63cb842, ; 384: System.Data.Common => 22
	i64 u0x5f7399e166075632, ; 385: lib_SQLitePCLRaw.lib.e_sqlite3.android.dll.so => 213
	i64 u0x5f9a2d823f664957, ; 386: lib-el-Microsoft.Maui.Controls.resources.dll.so => 310
	i64 u0x5fa6da9c3cd8142a, ; 387: lib_Xamarin.KotlinX.Serialization.Core.dll.so => 303
	i64 u0x5fac98e0b37a5b9d, ; 388: System.Runtime.CompilerServices.Unsafe.dll => 101
	i64 u0x609f4b7b63d802d4, ; 389: lib_Microsoft.Extensions.DependencyInjection.dll.so => 187
	i64 u0x60cd4e33d7e60134, ; 390: Xamarin.KotlinX.Coroutines.Core.Jvm => 302
	i64 u0x60f62d786afcf130, ; 391: System.Memory => 62
	i64 u0x61bb78c89f867353, ; 392: System.IO => 57
	i64 u0x61be8d1299194243, ; 393: Microsoft.Maui.Controls.Xaml => 205
	i64 u0x61d2cba29557038f, ; 394: de/Microsoft.Maui.Controls.resources => 309
	i64 u0x61d88f399afb2f45, ; 395: lib_System.Runtime.Loader.dll.so => 109
	i64 u0x622eef6f9e59068d, ; 396: System.Private.CoreLib => 172
	i64 u0x63d5e3aa4ef9b931, ; 397: Xamarin.KotlinX.Coroutines.Android.dll => 300
	i64 u0x63f1f6883c1e23c2, ; 398: lib_System.Collections.Immutable.dll.so => 9
	i64 u0x6400f68068c1e9f1, ; 399: Xamarin.Google.Android.Material.dll => 289
	i64 u0x640e3b14dbd325c2, ; 400: System.Security.Cryptography.Algorithms.dll => 119
	i64 u0x64587004560099b9, ; 401: System.Reflection => 97
	i64 u0x64b1529a438a3c45, ; 402: lib_System.Runtime.Handles.dll.so => 104
	i64 u0x6565fba2cd8f235b, ; 403: Xamarin.AndroidX.Lifecycle.ViewModel.Ktx => 264
	i64 u0x65ecac39144dd3cc, ; 404: Microsoft.Maui.Controls.dll => 204
	i64 u0x65ece51227bfa724, ; 405: lib_System.Runtime.Numerics.dll.so => 110
	i64 u0x661722438787b57f, ; 406: Xamarin.AndroidX.Annotation.Jvm.dll => 224
	i64 u0x6679b2337ee6b22a, ; 407: lib_System.IO.FileSystem.Primitives.dll.so => 48
	i64 u0x6692e924eade1b29, ; 408: lib_System.Console.dll.so => 20
	i64 u0x66a4e5c6a3fb0bae, ; 409: lib_Xamarin.AndroidX.Lifecycle.ViewModel.Android.dll.so => 263
	i64 u0x66d13304ce1a3efa, ; 410: Xamarin.AndroidX.CursorAdapter => 241
	i64 u0x674303f65d8fad6f, ; 411: lib_System.Net.Quic.dll.so => 71
	i64 u0x6756ca4cad62e9d6, ; 412: lib_Xamarin.AndroidX.ConstraintLayout.Core.dll.so => 236
	i64 u0x67c0802770244408, ; 413: System.Windows.dll => 154
	i64 u0x68100b69286e27cd, ; 414: lib_System.Formats.Tar.dll.so => 38
	i64 u0x68558ec653afa616, ; 415: lib-da-Microsoft.Maui.Controls.resources.dll.so => 308
	i64 u0x6857d56b8e8b4bb6, ; 416: lib_Microsoft.AspNetCore.Metadata.dll.so => 181
	i64 u0x6872ec7a2e36b1ac, ; 417: System.Drawing.Primitives.dll => 34
	i64 u0x68bb2c417aa9b61c, ; 418: Xamarin.KotlinX.AtomicFU.dll => 298
	i64 u0x68fbbbe2eb455198, ; 419: System.Formats.Asn1 => 37
	i64 u0x69063fc0ba8e6bdd, ; 420: he/Microsoft.Maui.Controls.resources.dll => 314
	i64 u0x699dffb2427a2d71, ; 421: SQLitePCLRaw.lib.e_sqlite3.android.dll => 213
	i64 u0x69a3e26c76f6eec4, ; 422: Xamarin.AndroidX.Window.Extensions.Core.Core.dll => 288
	i64 u0x6a4d7577b2317255, ; 423: System.Runtime.InteropServices.dll => 107
	i64 u0x6ace3b74b15ee4a4, ; 424: nb/Microsoft.Maui.Controls.resources => 323
	i64 u0x6afcedb171067e2b, ; 425: System.Core.dll => 21
	i64 u0x6bef98e124147c24, ; 426: Xamarin.Jetbrains.Annotations => 295
	i64 u0x6ce874bff138ce2b, ; 427: Xamarin.AndroidX.Lifecycle.ViewModel.dll => 262
	i64 u0x6d12bfaa99c72b1f, ; 428: lib_Microsoft.Maui.Graphics.dll.so => 208
	i64 u0x6d70755158ca866e, ; 429: lib_System.ComponentModel.EventBasedAsync.dll.so => 15
	i64 u0x6d79993361e10ef2, ; 430: Microsoft.Extensions.Primitives => 202
	i64 u0x6d7eeca99577fc8b, ; 431: lib_System.Net.WebProxy.dll.so => 78
	i64 u0x6d8515b19946b6a2, ; 432: System.Net.WebProxy.dll => 78
	i64 u0x6d86d56b84c8eb71, ; 433: lib_Xamarin.AndroidX.CursorAdapter.dll.so => 241
	i64 u0x6d9bea6b3e895cf7, ; 434: Microsoft.Extensions.Primitives.dll => 202
	i64 u0x6e25a02c3833319a, ; 435: lib_Xamarin.AndroidX.Navigation.Fragment.dll.so => 268
	i64 u0x6e79c6bd8627412a, ; 436: Xamarin.AndroidX.SavedState.SavedState.Ktx => 275
	i64 u0x6e838d9a2a6f6c9e, ; 437: lib_System.ValueTuple.dll.so => 151
	i64 u0x6e9965ce1095e60a, ; 438: lib_System.Core.dll.so => 21
	i64 u0x6fd2265da78b93a4, ; 439: lib_Microsoft.Maui.dll.so => 206
	i64 u0x6fdfc7de82c33008, ; 440: cs/Microsoft.Maui.Controls.resources => 307
	i64 u0x6ffc4967cc47ba57, ; 441: System.IO.FileSystem.Watcher.dll => 49
	i64 u0x701cd46a1c25a5fe, ; 442: System.IO.FileSystem.dll => 50
	i64 u0x70e99f48c05cb921, ; 443: tr/Microsoft.Maui.Controls.resources.dll => 333
	i64 u0x70fd3deda22442d2, ; 444: lib-nb-Microsoft.Maui.Controls.resources.dll.so => 323
	i64 u0x71485e7ffdb4b958, ; 445: System.Reflection.Extensions => 93
	i64 u0x7162a2fce67a945f, ; 446: lib_Xamarin.Android.Glide.Annotations.dll.so => 217
	i64 u0x717530326f808838, ; 447: lib_Microsoft.Extensions.Diagnostics.Abstractions.dll.so => 190
	i64 u0x71a495ea3761dde8, ; 448: lib-it-Microsoft.Maui.Controls.resources.dll.so => 319
	i64 u0x71ad672adbe48f35, ; 449: System.ComponentModel.Primitives.dll => 16
	i64 u0x720f102581a4a5c8, ; 450: Xamarin.AndroidX.Core.ViewTree => 240
	i64 u0x725f5a9e82a45c81, ; 451: System.Security.Cryptography.Encoding => 122
	i64 u0x72b1fb4109e08d7b, ; 452: lib-hr-Microsoft.Maui.Controls.resources.dll.so => 316
	i64 u0x72e0300099accce1, ; 453: System.Xml.XPath.XDocument => 159
	i64 u0x730bfb248998f67a, ; 454: System.IO.Compression.ZipFile => 44
	i64 u0x732b2d67b9e5c47b, ; 455: Xamarin.Google.ErrorProne.Annotations.dll => 292
	i64 u0x734b76fdc0dc05bb, ; 456: lib_GoogleGson.dll.so => 173
	i64 u0x73a6be34e822f9d1, ; 457: lib_System.Runtime.Serialization.dll.so => 115
	i64 u0x73e4ce94e2eb6ffc, ; 458: lib_System.Memory.dll.so => 62
	i64 u0x743a1eccf080489a, ; 459: WindowsBase.dll => 165
	i64 u0x746cf89b511b4d40, ; 460: lib_Microsoft.Extensions.Diagnostics.dll.so => 189
	i64 u0x755a91767330b3d4, ; 461: lib_Microsoft.Extensions.Configuration.dll.so => 182
	i64 u0x75c326eb821b85c4, ; 462: lib_System.ComponentModel.DataAnnotations.dll.so => 14
	i64 u0x76012e7334db86e5, ; 463: lib_Xamarin.AndroidX.SavedState.dll.so => 274
	i64 u0x76ca07b878f44da0, ; 464: System.Runtime.Numerics.dll => 110
	i64 u0x7736c8a96e51a061, ; 465: lib_Xamarin.AndroidX.Annotation.Jvm.dll.so => 224
	i64 u0x778a805e625329ef, ; 466: System.Linq.Parallel => 59
	i64 u0x779290cc2b801eb7, ; 467: Xamarin.KotlinX.AtomicFU.Jvm => 299
	i64 u0x779f67ad3b8efbd5, ; 468: Microsoft.Extensions.Configuration.Json.dll => 186
	i64 u0x77f8a4acc2fdc449, ; 469: System.Security.Cryptography.Cng.dll => 120
	i64 u0x780bc73597a503a9, ; 470: lib-ms-Microsoft.Maui.Controls.resources.dll.so => 322
	i64 u0x782c5d8eb99ff201, ; 471: lib_Microsoft.VisualBasic.Core.dll.so => 2
	i64 u0x783606d1e53e7a1a, ; 472: th/Microsoft.Maui.Controls.resources.dll => 332
	i64 u0x78a45e51311409b6, ; 473: Xamarin.AndroidX.Fragment.dll => 249
	i64 u0x78ed4ab8f9d800a1, ; 474: Xamarin.AndroidX.Lifecycle.ViewModel => 262
	i64 u0x79c1a7656f685432, ; 475: Markdig => 174
	i64 u0x7a25bdb29108c6e7, ; 476: Microsoft.Extensions.Http => 196
	i64 u0x7a39601d6f0bb831, ; 477: lib_Xamarin.KotlinX.AtomicFU.dll.so => 298
	i64 u0x7a5207a7c82d30b4, ; 478: lib_Xamarin.JSpecify.dll.so => 296
	i64 u0x7a71889545dcdb00, ; 479: lib_Microsoft.AspNetCore.Components.WebView.dll.so => 179
	i64 u0x7a7e7eddf79c5d26, ; 480: lib_Xamarin.AndroidX.Lifecycle.ViewModel.dll.so => 262
	i64 u0x7a9a57d43b0845fa, ; 481: System.AppContext => 6
	i64 u0x7ad0f4f1e5d08183, ; 482: Xamarin.AndroidX.Collection.dll => 231
	i64 u0x7adb8da2ac89b647, ; 483: fi/Microsoft.Maui.Controls.resources.dll => 312
	i64 u0x7b13d9eaa944ade8, ; 484: Xamarin.AndroidX.DynamicAnimation.dll => 245
	i64 u0x7b1ebed126f6a028, ; 485: lib_DayNote.dll.so => 0
	i64 u0x7bef86a4335c4870, ; 486: System.ComponentModel.TypeConverter => 17
	i64 u0x7c0820144cd34d6a, ; 487: sk/Microsoft.Maui.Controls.resources.dll => 330
	i64 u0x7c2a0bd1e0f988fc, ; 488: lib-de-Microsoft.Maui.Controls.resources.dll.so => 309
	i64 u0x7c41d387501568ba, ; 489: System.Net.WebClient.dll => 76
	i64 u0x7c482cd79bd24b13, ; 490: lib_Xamarin.AndroidX.ConstraintLayout.dll.so => 235
	i64 u0x7c4867f3cb880d2f, ; 491: Microsoft.AspNetCore.Metadata => 181
	i64 u0x7cd2ec8eaf5241cd, ; 492: System.Security.dll => 130
	i64 u0x7cf9ae50dd350622, ; 493: Xamarin.Jetbrains.Annotations.dll => 295
	i64 u0x7d649b75d580bb42, ; 494: ms/Microsoft.Maui.Controls.resources.dll => 322
	i64 u0x7d8b5821548f89e7, ; 495: Microsoft.AspNetCore.Components.Forms => 177
	i64 u0x7d8ee2bdc8e3aad1, ; 496: System.Numerics.Vectors => 82
	i64 u0x7df5df8db8eaa6ac, ; 497: Microsoft.Extensions.Logging.Debug => 199
	i64 u0x7dfc3d6d9d8d7b70, ; 498: System.Collections => 12
	i64 u0x7e2e564fa2f76c65, ; 499: lib_System.Diagnostics.Tracing.dll.so => 33
	i64 u0x7e302e110e1e1346, ; 500: lib_System.Security.Claims.dll.so => 118
	i64 u0x7e4465b3f78ad8d0, ; 501: Xamarin.KotlinX.Serialization.Core.dll => 303
	i64 u0x7e571cad5915e6c3, ; 502: lib_Xamarin.AndroidX.Lifecycle.Process.dll.so => 257
	i64 u0x7e6b1ca712437d7d, ; 503: Xamarin.AndroidX.Emoji2.ViewsHelper => 247
	i64 u0x7e946809d6008ef2, ; 504: lib_System.ObjectModel.dll.so => 84
	i64 u0x7ea0272c1b4a9635, ; 505: lib_Xamarin.Android.Glide.dll.so => 216
	i64 u0x7ecc13347c8fd849, ; 506: lib_System.ComponentModel.dll.so => 18
	i64 u0x7ed59dcc9f44b07b, ; 507: DayNote.dll => 0
	i64 u0x7f00ddd9b9ca5a13, ; 508: Xamarin.AndroidX.ViewPager.dll => 285
	i64 u0x7f9351cd44b1273f, ; 509: Microsoft.Extensions.Configuration.Abstractions => 183
	i64 u0x7fbd557c99b3ce6f, ; 510: lib_Xamarin.AndroidX.Lifecycle.LiveData.Core.dll.so => 255
	i64 u0x8076a9a44a2ca331, ; 511: System.Net.Quic => 71
	i64 u0x80da183a87731838, ; 512: System.Reflection.Metadata => 94
	i64 u0x80fa55b6d1b0be99, ; 513: SQLitePCLRaw.provider.e_sqlite3 => 214
	i64 u0x8101a73bd4533440, ; 514: Microsoft.AspNetCore.Components.Web => 178
	i64 u0x812c069d5cdecc17, ; 515: System.dll => 164
	i64 u0x81381be520a60adb, ; 516: Xamarin.AndroidX.Interpolator.dll => 251
	i64 u0x81657cec2b31e8aa, ; 517: System.Net => 81
	i64 u0x81ab745f6c0f5ce6, ; 518: zh-Hant/Microsoft.Maui.Controls.resources => 338
	i64 u0x8277f2be6b5ce05f, ; 519: Xamarin.AndroidX.AppCompat => 225
	i64 u0x828f06563b30bc50, ; 520: lib_Xamarin.AndroidX.CardView.dll.so => 230
	i64 u0x82920a8d9194a019, ; 521: Xamarin.KotlinX.AtomicFU.Jvm.dll => 299
	i64 u0x82b399cb01b531c4, ; 522: lib_System.Web.dll.so => 153
	i64 u0x82df8f5532a10c59, ; 523: lib_System.Drawing.dll.so => 35
	i64 u0x82f0b6e911d13535, ; 524: lib_System.Transactions.dll.so => 150
	i64 u0x82f6403342e12049, ; 525: uk/Microsoft.Maui.Controls.resources => 334
	i64 u0x83144699b312ad81, ; 526: SQLite-net.dll => 210
	i64 u0x83c14ba66c8e2b8c, ; 527: zh-Hans/Microsoft.Maui.Controls.resources => 337
	i64 u0x83de69860da6cbdd, ; 528: Microsoft.Extensions.FileProviders.Composite => 192
	i64 u0x846ce984efea52c7, ; 529: System.Threading.Tasks.Parallel.dll => 143
	i64 u0x84ae73148a4557d2, ; 530: lib_System.IO.Pipes.dll.so => 55
	i64 u0x84b01102c12a9232, ; 531: System.Runtime.Serialization.Json.dll => 112
	i64 u0x850c5ba0b57ce8e7, ; 532: lib_Xamarin.AndroidX.Collection.dll.so => 231
	i64 u0x851d02edd334b044, ; 533: Xamarin.AndroidX.VectorDrawable => 282
	i64 u0x85c919db62150978, ; 534: Xamarin.AndroidX.Transition.dll => 281
	i64 u0x8662aaeb94fef37f, ; 535: lib_System.Dynamic.Runtime.dll.so => 36
	i64 u0x86a909228dc7657b, ; 536: lib-zh-Hant-Microsoft.Maui.Controls.resources.dll.so => 338
	i64 u0x86b3e00c36b84509, ; 537: Microsoft.Extensions.Configuration.dll => 182
	i64 u0x86b62cb077ec4fd7, ; 538: System.Runtime.Serialization.Xml => 114
	i64 u0x8704193f462e892e, ; 539: lib_Microsoft.Extensions.FileSystemGlobbing.dll.so => 195
	i64 u0x8706ffb12bf3f53d, ; 540: Xamarin.AndroidX.Annotation.Experimental => 223
	i64 u0x872a5b14c18d328c, ; 541: System.ComponentModel.DataAnnotations => 14
	i64 u0x872fb9615bc2dff0, ; 542: Xamarin.Android.Glide.Annotations.dll => 217
	i64 u0x87c69b87d9283884, ; 543: lib_System.Threading.Thread.dll.so => 145
	i64 u0x87f6569b25707834, ; 544: System.IO.Compression.Brotli.dll => 42
	i64 u0x8842b3a5d2d3fb36, ; 545: Microsoft.Maui.Essentials => 207
	i64 u0x88926583efe7ee86, ; 546: Xamarin.AndroidX.Activity.Ktx.dll => 221
	i64 u0x88ba6bc4f7762b03, ; 547: lib_System.Reflection.dll.so => 97
	i64 u0x88bda98e0cffb7a9, ; 548: lib_Xamarin.KotlinX.Coroutines.Core.Jvm.dll.so => 302
	i64 u0x8930322c7bd8f768, ; 549: netstandard => 167
	i64 u0x897a606c9e39c75f, ; 550: lib_System.ComponentModel.Primitives.dll.so => 16
	i64 u0x89911a22005b92b7, ; 551: System.IO.FileSystem.DriveInfo.dll => 47
	i64 u0x89c5188089ec2cd5, ; 552: lib_System.Runtime.InteropServices.RuntimeInformation.dll.so => 106
	i64 u0x8a1246f49d11a347, ; 553: lib_Markdig.dll.so => 174
	i64 u0x8a19e3dc71b34b2c, ; 554: System.Reflection.TypeExtensions.dll => 96
	i64 u0x8ad229ea26432ee2, ; 555: Xamarin.AndroidX.Loader => 266
	i64 u0x8b4ff5d0fdd5faa1, ; 556: lib_System.Diagnostics.DiagnosticSource.dll.so => 215
	i64 u0x8b541d476eb3774c, ; 557: System.Security.Principal.Windows => 127
	i64 u0x8b8d01333a96d0b5, ; 558: System.Diagnostics.Process.dll => 28
	i64 u0x8b9ceca7acae3451, ; 559: lib-he-Microsoft.Maui.Controls.resources.dll.so => 314
	i64 u0x8c575135aa1ccef4, ; 560: Microsoft.Extensions.FileProviders.Abstractions => 191
	i64 u0x8cb8f612b633affb, ; 561: Xamarin.AndroidX.SavedState.SavedState.Ktx.dll => 275
	i64 u0x8cdfdb4ce85fb925, ; 562: lib_System.Security.Principal.Windows.dll.so => 127
	i64 u0x8cdfe7b8f4caa426, ; 563: System.IO.Compression.FileSystem => 43
	i64 u0x8d0f420977c2c1c7, ; 564: Xamarin.AndroidX.CursorAdapter.dll => 241
	i64 u0x8d52f7ea2796c531, ; 565: Xamarin.AndroidX.Emoji2.dll => 246
	i64 u0x8d7b8ab4b3310ead, ; 566: System.Threading => 148
	i64 u0x8da188285aadfe8e, ; 567: System.Collections.Concurrent => 8
	i64 u0x8ed807bfe9858dfc, ; 568: Xamarin.AndroidX.Navigation.Common => 267
	i64 u0x8ee08b8194a30f48, ; 569: lib-hi-Microsoft.Maui.Controls.resources.dll.so => 315
	i64 u0x8ef7601039857a44, ; 570: lib-ro-Microsoft.Maui.Controls.resources.dll.so => 328
	i64 u0x8ef9414937d93a0a, ; 571: SQLitePCLRaw.core.dll => 212
	i64 u0x8f32c6f611f6ffab, ; 572: pt/Microsoft.Maui.Controls.resources.dll => 327
	i64 u0x8f44b45eb046bbd1, ; 573: System.ServiceModel.Web.dll => 131
	i64 u0x8f8829d21c8985a4, ; 574: lib-pt-BR-Microsoft.Maui.Controls.resources.dll.so => 326
	i64 u0x8fbf5b0114c6dcef, ; 575: System.Globalization.dll => 41
	i64 u0x8fcc8c2a81f3d9e7, ; 576: Xamarin.KotlinX.Serialization.Core => 303
	i64 u0x8fd27d934d7b3a55, ; 577: SQLitePCLRaw.core => 212
	i64 u0x90263f8448b8f572, ; 578: lib_System.Diagnostics.TraceSource.dll.so => 32
	i64 u0x903101b46fb73a04, ; 579: _Microsoft.Android.Resource.Designer => 339
	i64 u0x90393bd4865292f3, ; 580: lib_System.IO.Compression.dll.so => 45
	i64 u0x905e2b8e7ae91ae6, ; 581: System.Threading.Tasks.Extensions.dll => 142
	i64 u0x90634f86c5ebe2b5, ; 582: Xamarin.AndroidX.Lifecycle.ViewModel.Android => 263
	i64 u0x907b636704ad79ef, ; 583: lib_Microsoft.Maui.Controls.Xaml.dll.so => 205
	i64 u0x90e9efbfd68593e0, ; 584: lib_Xamarin.AndroidX.Lifecycle.LiveData.dll.so => 254
	i64 u0x91418dc638b29e68, ; 585: lib_Xamarin.AndroidX.CustomView.dll.so => 242
	i64 u0x914647982e998267, ; 586: Microsoft.Extensions.Configuration.Json => 186
	i64 u0x9157bd523cd7ed36, ; 587: lib_System.Text.Json.dll.so => 137
	i64 u0x91a74f07b30d37e2, ; 588: System.Linq.dll => 61
	i64 u0x91cb86ea3b17111d, ; 589: System.ServiceModel.Web => 131
	i64 u0x91fa41a87223399f, ; 590: ca/Microsoft.Maui.Controls.resources.dll => 306
	i64 u0x92054e486c0c7ea7, ; 591: System.IO.FileSystem.DriveInfo => 47
	i64 u0x928614058c40c4cd, ; 592: lib_System.Xml.XPath.XDocument.dll.so => 159
	i64 u0x92b138fffca2b01e, ; 593: lib_Xamarin.AndroidX.Arch.Core.Runtime.dll.so => 228
	i64 u0x92dfc2bfc6c6a888, ; 594: Xamarin.AndroidX.Lifecycle.LiveData => 254
	i64 u0x933da2c779423d68, ; 595: Xamarin.Android.Glide.Annotations => 217
	i64 u0x9388aad9b7ae40ce, ; 596: lib_Xamarin.AndroidX.Lifecycle.Common.dll.so => 252
	i64 u0x93cfa73ab28d6e35, ; 597: ms/Microsoft.Maui.Controls.resources => 322
	i64 u0x941c00d21e5c0679, ; 598: lib_Xamarin.AndroidX.Transition.dll.so => 281
	i64 u0x944077d8ca3c6580, ; 599: System.IO.Compression.dll => 45
	i64 u0x948cffedc8ed7960, ; 600: System.Xml => 163
	i64 u0x94c8990839c4bdb1, ; 601: lib_Xamarin.AndroidX.Interpolator.dll.so => 251
	i64 u0x967fc325e09bfa8c, ; 602: es/Microsoft.Maui.Controls.resources => 311
	i64 u0x9686161486d34b81, ; 603: lib_Xamarin.AndroidX.ExifInterface.dll.so => 248
	i64 u0x9732d8dbddea3d9a, ; 604: id/Microsoft.Maui.Controls.resources => 318
	i64 u0x978be80e5210d31b, ; 605: Microsoft.Maui.Graphics.dll => 208
	i64 u0x97b8c771ea3e4220, ; 606: System.ComponentModel.dll => 18
	i64 u0x97e144c9d3c6976e, ; 607: System.Collections.Concurrent.dll => 8
	i64 u0x984184e3c70d4419, ; 608: GoogleGson => 173
	i64 u0x9843944103683dd3, ; 609: Xamarin.AndroidX.Core.Core.Ktx => 239
	i64 u0x98d720cc4597562c, ; 610: System.Security.Cryptography.OpenSsl => 123
	i64 u0x991d510397f92d9d, ; 611: System.Linq.Expressions => 58
	i64 u0x996ceeb8a3da3d67, ; 612: System.Threading.Overlapped.dll => 140
	i64 u0x99a00ca5270c6878, ; 613: Xamarin.AndroidX.Navigation.Runtime => 269
	i64 u0x99cdc6d1f2d3a72f, ; 614: ko/Microsoft.Maui.Controls.resources.dll => 321
	i64 u0x9a01b1da98b6ee10, ; 615: Xamarin.AndroidX.Lifecycle.Runtime.dll => 258
	i64 u0x9a5ccc274fd6e6ee, ; 616: Jsr305Binding.dll => 290
	i64 u0x9ae6940b11c02876, ; 617: lib_Xamarin.AndroidX.Window.dll.so => 287
	i64 u0x9b211a749105beac, ; 618: System.Transactions.Local => 149
	i64 u0x9b8734714671022d, ; 619: System.Threading.Tasks.Dataflow.dll => 141
	i64 u0x9bc6aea27fbf034f, ; 620: lib_Xamarin.KotlinX.Coroutines.Core.dll.so => 301
	i64 u0x9bd8cc74558ad4c7, ; 621: Xamarin.KotlinX.AtomicFU => 298
	i64 u0x9c244ac7cda32d26, ; 622: System.Security.Cryptography.X509Certificates.dll => 125
	i64 u0x9c465f280cf43733, ; 623: lib_Xamarin.KotlinX.Coroutines.Android.dll.so => 300
	i64 u0x9c8f6872beab6408, ; 624: System.Xml.XPath.XDocument.dll => 159
	i64 u0x9ce01cf91101ae23, ; 625: System.Xml.XmlDocument => 161
	i64 u0x9d128180c81d7ce6, ; 626: Xamarin.AndroidX.CustomView.PoolingContainer => 243
	i64 u0x9d5dbcf5a48583fe, ; 627: lib_Xamarin.AndroidX.Activity.dll.so => 220
	i64 u0x9d74dee1a7725f34, ; 628: Microsoft.Extensions.Configuration.Abstractions.dll => 183
	i64 u0x9e4534b6adaf6e84, ; 629: nl/Microsoft.Maui.Controls.resources => 324
	i64 u0x9e4b95dec42769f7, ; 630: System.Diagnostics.Debug.dll => 26
	i64 u0x9eaf1efdf6f7267e, ; 631: Xamarin.AndroidX.Navigation.Common.dll => 267
	i64 u0x9ef542cf1f78c506, ; 632: Xamarin.AndroidX.Lifecycle.LiveData.Core => 255
	i64 u0x9fbb2961ca18e5c2, ; 633: Microsoft.Extensions.FileProviders.Physical.dll => 194
	i64 u0xa00832eb975f56a8, ; 634: lib_System.Net.dll.so => 81
	i64 u0xa0ad78236b7b267f, ; 635: Xamarin.AndroidX.Window => 287
	i64 u0xa0d8259f4cc284ec, ; 636: lib_System.Security.Cryptography.dll.so => 126
	i64 u0xa0e17ca50c77a225, ; 637: lib_Xamarin.Google.Crypto.Tink.Android.dll.so => 291
	i64 u0xa0ff9b3e34d92f11, ; 638: lib_System.Resources.Writer.dll.so => 100
	i64 u0xa12fbfb4da97d9f3, ; 639: System.Threading.Timer.dll => 147
	i64 u0xa1440773ee9d341e, ; 640: Xamarin.Google.Android.Material => 289
	i64 u0xa1b9d7c27f47219f, ; 641: Xamarin.AndroidX.Navigation.UI.dll => 270
	i64 u0xa2572680829d2c7c, ; 642: System.IO.Pipelines.dll => 53
	i64 u0xa26597e57ee9c7f6, ; 643: System.Xml.XmlDocument.dll => 161
	i64 u0xa308401900e5bed3, ; 644: lib_mscorlib.dll.so => 166
	i64 u0xa35eeea065361708, ; 645: QuestPDF => 209
	i64 u0xa395572e7da6c99d, ; 646: lib_System.Security.dll.so => 130
	i64 u0xa3b8104115a36bf6, ; 647: lib_Microsoft.Extensions.FileProviders.Embedded.dll.so => 193
	i64 u0xa3e683f24b43af6f, ; 648: System.Dynamic.Runtime.dll => 36
	i64 u0xa4145becdee3dc4f, ; 649: Xamarin.AndroidX.VectorDrawable.Animated => 283
	i64 u0xa46aa1eaa214539b, ; 650: ko/Microsoft.Maui.Controls.resources => 321
	i64 u0xa4a372eecb9e4df0, ; 651: Microsoft.Extensions.Diagnostics => 189
	i64 u0xa4e62983cf1e3674, ; 652: Microsoft.AspNetCore.Components.Forms.dll => 177
	i64 u0xa4edc8f2ceae241a, ; 653: System.Data.Common.dll => 22
	i64 u0xa5494f40f128ce6a, ; 654: System.Runtime.Serialization.Formatters.dll => 111
	i64 u0xa54b74df83dce92b, ; 655: System.Reflection.DispatchProxy => 89
	i64 u0xa5b7152421ed6d98, ; 656: lib_System.IO.FileSystem.Watcher.dll.so => 49
	i64 u0xa5c3844f17b822db, ; 657: lib_System.Linq.Parallel.dll.so => 59
	i64 u0xa5ce5c755bde8cb8, ; 658: lib_System.Security.Cryptography.Csp.dll.so => 121
	i64 u0xa5e599d1e0524750, ; 659: System.Numerics.Vectors.dll => 82
	i64 u0xa5f1ba49b85dd355, ; 660: System.Security.Cryptography.dll => 126
	i64 u0xa61975a5a37873ea, ; 661: lib_System.Xml.XmlSerializer.dll.so => 162
	i64 u0xa6593e21584384d2, ; 662: lib_Jsr305Binding.dll.so => 290
	i64 u0xa66cbee0130865f7, ; 663: lib_WindowsBase.dll.so => 165
	i64 u0xa67dbee13e1df9ca, ; 664: Xamarin.AndroidX.SavedState.dll => 274
	i64 u0xa684b098dd27b296, ; 665: lib_Xamarin.AndroidX.Security.SecurityCrypto.dll.so => 276
	i64 u0xa68a420042bb9b1f, ; 666: Xamarin.AndroidX.DrawerLayout.dll => 244
	i64 u0xa6d26156d1cacc7c, ; 667: Xamarin.Android.Glide.dll => 216
	i64 u0xa75386b5cb9595aa, ; 668: Xamarin.AndroidX.Lifecycle.Runtime.Android => 259
	i64 u0xa763fbb98df8d9fb, ; 669: lib_Microsoft.Win32.Primitives.dll.so => 4
	i64 u0xa78ce3745383236a, ; 670: Xamarin.AndroidX.Lifecycle.Common.Jvm => 253
	i64 u0xa7c31b56b4dc7b33, ; 671: hu/Microsoft.Maui.Controls.resources => 317
	i64 u0xa7eab29ed44b4e7a, ; 672: Mono.Android.Export => 169
	i64 u0xa8195217cbf017b7, ; 673: Microsoft.VisualBasic.Core => 2
	i64 u0xa82fd211eef00a5b, ; 674: Microsoft.Extensions.FileProviders.Physical => 194
	i64 u0xa859a95830f367ff, ; 675: lib_Xamarin.AndroidX.Lifecycle.ViewModel.Ktx.dll.so => 264
	i64 u0xa8b52f21e0dbe690, ; 676: System.Runtime.Serialization.dll => 115
	i64 u0xa8ee4ed7de2efaee, ; 677: Xamarin.AndroidX.Annotation.dll => 222
	i64 u0xa95590e7c57438a4, ; 678: System.Configuration => 19
	i64 u0xaa2219c8e3449ff5, ; 679: Microsoft.Extensions.Logging.Abstractions => 198
	i64 u0xaa443ac34067eeef, ; 680: System.Private.Xml.dll => 88
	i64 u0xaa52de307ef5d1dd, ; 681: System.Net.Http => 64
	i64 u0xaa9a7b0214a5cc5c, ; 682: System.Diagnostics.StackTrace.dll => 29
	i64 u0xaaaf86367285a918, ; 683: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 188
	i64 u0xaaf84bb3f052a265, ; 684: el/Microsoft.Maui.Controls.resources => 310
	i64 u0xab9af77b5b67a0b8, ; 685: Xamarin.AndroidX.ConstraintLayout.Core => 236
	i64 u0xab9c1b2687d86b0b, ; 686: lib_System.Linq.Expressions.dll.so => 58
	i64 u0xac2af3fa195a15ce, ; 687: System.Runtime.Numerics => 110
	i64 u0xac5376a2a538dc10, ; 688: Xamarin.AndroidX.Lifecycle.LiveData.Core.dll => 255
	i64 u0xac5acae88f60357e, ; 689: System.Diagnostics.Tools.dll => 31
	i64 u0xac79c7e46047ad98, ; 690: System.Security.Principal.Windows.dll => 127
	i64 u0xac98d31068e24591, ; 691: System.Xml.XDocument => 158
	i64 u0xacd46e002c3ccb97, ; 692: ro/Microsoft.Maui.Controls.resources => 328
	i64 u0xacdd9e4180d56dda, ; 693: Xamarin.AndroidX.Concurrent.Futures => 234
	i64 u0xacf42eea7ef9cd12, ; 694: System.Threading.Channels => 139
	i64 u0xad89c07347f1bad6, ; 695: nl/Microsoft.Maui.Controls.resources.dll => 324
	i64 u0xadbb53caf78a79d2, ; 696: System.Web.HttpUtility => 152
	i64 u0xadc90ab061a9e6e4, ; 697: System.ComponentModel.TypeConverter.dll => 17
	i64 u0xadca1b9030b9317e, ; 698: Xamarin.AndroidX.Collection.Ktx => 233
	i64 u0xadd8eda2edf396ad, ; 699: Xamarin.Android.Glide.GifDecoder => 219
	i64 u0xadf4cf30debbeb9a, ; 700: System.Net.ServicePoint.dll => 74
	i64 u0xadf511667bef3595, ; 701: System.Net.Security => 73
	i64 u0xae0aaa94fdcfce0f, ; 702: System.ComponentModel.EventBasedAsync.dll => 15
	i64 u0xae282bcd03739de7, ; 703: Java.Interop => 168
	i64 u0xae53579c90db1107, ; 704: System.ObjectModel.dll => 84
	i64 u0xae7ea18c61eef394, ; 705: SQLite-net => 210
	i64 u0xaec7c0c7e2ed4575, ; 706: lib_Xamarin.KotlinX.AtomicFU.Jvm.dll.so => 299
	i64 u0xaf732d0b2193b8f5, ; 707: System.Security.Cryptography.OpenSsl.dll => 123
	i64 u0xafdb94dbccd9d11c, ; 708: Xamarin.AndroidX.Lifecycle.LiveData.dll => 254
	i64 u0xafe29f45095518e7, ; 709: lib_Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll.so => 265
	i64 u0xb03ae931fb25607e, ; 710: Xamarin.AndroidX.ConstraintLayout => 235
	i64 u0xb05cc42cd94c6d9d, ; 711: lib-sv-Microsoft.Maui.Controls.resources.dll.so => 331
	i64 u0xb0ac21bec8f428c5, ; 712: Xamarin.AndroidX.Lifecycle.Runtime.Ktx.Android.dll => 261
	i64 u0xb0bb43dc52ea59f9, ; 713: System.Diagnostics.Tracing.dll => 33
	i64 u0xb1ccbf6243328d1c, ; 714: Microsoft.AspNetCore.Components => 176
	i64 u0xb1dd05401aa8ee63, ; 715: System.Security.AccessControl => 117
	i64 u0xb220631954820169, ; 716: System.Text.RegularExpressions => 138
	i64 u0xb2376e1dbf8b4ed7, ; 717: System.Security.Cryptography.Csp => 121
	i64 u0xb2a1959fe95c5402, ; 718: lib_System.Runtime.InteropServices.JavaScript.dll.so => 105
	i64 u0xb2a3f67f3bf29fce, ; 719: da/Microsoft.Maui.Controls.resources => 308
	i64 u0xb3874072ee0ecf8c, ; 720: Xamarin.AndroidX.VectorDrawable.Animated.dll => 283
	i64 u0xb3f0a0fcda8d3ebc, ; 721: Xamarin.AndroidX.CardView => 230
	i64 u0xb46be1aa6d4fff93, ; 722: hi/Microsoft.Maui.Controls.resources => 315
	i64 u0xb477491be13109d8, ; 723: ar/Microsoft.Maui.Controls.resources => 305
	i64 u0xb4bd7015ecee9d86, ; 724: System.IO.Pipelines => 53
	i64 u0xb4c53d9749c5f226, ; 725: lib_System.IO.FileSystem.AccessControl.dll.so => 46
	i64 u0xb4ff710863453fda, ; 726: System.Diagnostics.FileVersionInfo.dll => 27
	i64 u0xb5c38bf497a4cfe2, ; 727: lib_System.Threading.Tasks.dll.so => 144
	i64 u0xb5c7fcdafbc67ee4, ; 728: Microsoft.Extensions.Logging.Abstractions.dll => 198
	i64 u0xb5ea31d5244c6626, ; 729: System.Threading.ThreadPool.dll => 146
	i64 u0xb7212c4683a94afe, ; 730: System.Drawing.Primitives => 34
	i64 u0xb7b7753d1f319409, ; 731: sv/Microsoft.Maui.Controls.resources => 331
	i64 u0xb81a2c6e0aee50fe, ; 732: lib_System.Private.CoreLib.dll.so => 172
	i64 u0xb872c26142d22aa9, ; 733: Microsoft.Extensions.Http.dll => 196
	i64 u0xb8b0a9b3dfbc5cb7, ; 734: Xamarin.AndroidX.Window.Extensions.Core.Core => 288
	i64 u0xb8c60af47c08d4da, ; 735: System.Net.ServicePoint => 74
	i64 u0xb8e68d20aad91196, ; 736: lib_System.Xml.XPath.dll.so => 160
	i64 u0xb9185c33a1643eed, ; 737: Microsoft.CSharp.dll => 1
	i64 u0xb9b8001adf4ed7cc, ; 738: lib_Xamarin.AndroidX.SlidingPaneLayout.dll.so => 277
	i64 u0xb9f64d3b230def68, ; 739: lib-pt-Microsoft.Maui.Controls.resources.dll.so => 327
	i64 u0xb9fc3c8a556e3691, ; 740: ja/Microsoft.Maui.Controls.resources => 320
	i64 u0xba4670aa94a2b3c6, ; 741: lib_System.Xml.XDocument.dll.so => 158
	i64 u0xba48785529705af9, ; 742: System.Collections.dll => 12
	i64 u0xba965b8c86359996, ; 743: lib_System.Windows.dll.so => 154
	i64 u0xbaf762c4825c14e9, ; 744: Microsoft.AspNetCore.Components.WebView => 179
	i64 u0xbb286883bc35db36, ; 745: System.Transactions.dll => 150
	i64 u0xbb65706fde942ce3, ; 746: System.Net.Sockets => 75
	i64 u0xbba28979413cad9e, ; 747: lib_System.Runtime.CompilerServices.VisualC.dll.so => 102
	i64 u0xbbd180354b67271a, ; 748: System.Runtime.Serialization.Formatters => 111
	i64 u0xbc22a245dab70cb4, ; 749: lib_SQLitePCLRaw.provider.e_sqlite3.dll.so => 214
	i64 u0xbc260cdba33291a3, ; 750: Xamarin.AndroidX.Arch.Core.Common.dll => 227
	i64 u0xbc3c4e8dffea9d4e, ; 751: Microsoft.AspNetCore.Metadata.dll => 181
	i64 u0xbcd36316d29f27b4, ; 752: lib_Microsoft.AspNetCore.Authorization.dll.so => 175
	i64 u0xbd0e2c0d55246576, ; 753: System.Net.Http.dll => 64
	i64 u0xbd3fbd85b9e1cb29, ; 754: lib_System.Net.HttpListener.dll.so => 65
	i64 u0xbd437a2cdb333d0d, ; 755: Xamarin.AndroidX.ViewPager2 => 286
	i64 u0xbd4f572d2bd0a789, ; 756: System.IO.Compression.ZipFile.dll => 44
	i64 u0xbd5d0b88d3d647a5, ; 757: lib_Xamarin.AndroidX.Browser.dll.so => 229
	i64 u0xbd877b14d0b56392, ; 758: System.Runtime.Intrinsics.dll => 108
	i64 u0xbe65a49036345cf4, ; 759: lib_System.Buffers.dll.so => 7
	i64 u0xbee38d4a88835966, ; 760: Xamarin.AndroidX.AppCompat.AppCompatResources => 226
	i64 u0xbef9919db45b4ca7, ; 761: System.IO.Pipes.AccessControl => 54
	i64 u0xbf0fa68611139208, ; 762: lib_Xamarin.AndroidX.Annotation.dll.so => 222
	i64 u0xbfc1e1fb3095f2b3, ; 763: lib_System.Net.Http.Json.dll.so => 63
	i64 u0xc040a4ab55817f58, ; 764: ar/Microsoft.Maui.Controls.resources.dll => 305
	i64 u0xc07cadab29efeba0, ; 765: Xamarin.AndroidX.Core.Core.Ktx.dll => 239
	i64 u0xc0d928351ab5ca77, ; 766: System.Console.dll => 20
	i64 u0xc0f5a221a9383aea, ; 767: System.Runtime.Intrinsics => 108
	i64 u0xc111030af54d7191, ; 768: System.Resources.Writer => 100
	i64 u0xc12b8b3afa48329c, ; 769: lib_System.Linq.dll.so => 61
	i64 u0xc183ca0b74453aa9, ; 770: lib_System.Threading.Tasks.Dataflow.dll.so => 141
	i64 u0xc1ebdc7e6a943450, ; 771: Microsoft.AspNetCore.Authorization.dll => 175
	i64 u0xc1ff9ae3cdb6e1e6, ; 772: Xamarin.AndroidX.Activity.dll => 220
	i64 u0xc26c064effb1dea9, ; 773: System.Buffers.dll => 7
	i64 u0xc28c50f32f81cc73, ; 774: ja/Microsoft.Maui.Controls.resources.dll => 320
	i64 u0xc2902f6cf5452577, ; 775: lib_Mono.Android.Export.dll.so => 169
	i64 u0xc2a3bca55b573141, ; 776: System.IO.FileSystem.Watcher => 49
	i64 u0xc2bcfec99f69365e, ; 777: Xamarin.AndroidX.ViewPager2.dll => 286
	i64 u0xc30b52815b58ac2c, ; 778: lib_System.Runtime.Serialization.Xml.dll.so => 114
	i64 u0xc36d7d89c652f455, ; 779: System.Threading.Overlapped => 140
	i64 u0xc396b285e59e5493, ; 780: GoogleGson.dll => 173
	i64 u0xc3c86c1e5e12f03d, ; 781: WindowsBase => 165
	i64 u0xc421b61fd853169d, ; 782: lib_System.Net.WebSockets.Client.dll.so => 79
	i64 u0xc463e077917aa21d, ; 783: System.Runtime.Serialization.Json => 112
	i64 u0xc4d3858ed4d08512, ; 784: Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll => 265
	i64 u0xc50fded0ded1418c, ; 785: lib_System.ComponentModel.TypeConverter.dll.so => 17
	i64 u0xc519125d6bc8fb11, ; 786: lib_System.Net.Requests.dll.so => 72
	i64 u0xc5293b19e4dc230e, ; 787: Xamarin.AndroidX.Navigation.Fragment => 268
	i64 u0xc5325b2fcb37446f, ; 788: lib_System.Private.Xml.dll.so => 88
	i64 u0xc535cb9a21385d9b, ; 789: lib_Xamarin.Android.Glide.DiskLruCache.dll.so => 218
	i64 u0xc5a0f4b95a699af7, ; 790: lib_System.Private.Uri.dll.so => 86
	i64 u0xc5cdcd5b6277579e, ; 791: lib_System.Security.Cryptography.Algorithms.dll.so => 119
	i64 u0xc5ec286825cb0bf4, ; 792: Xamarin.AndroidX.Tracing.Tracing => 280
	i64 u0xc659b586d4c229e2, ; 793: Microsoft.Extensions.Configuration.FileExtensions.dll => 185
	i64 u0xc6706bc8aa7fe265, ; 794: Xamarin.AndroidX.Annotation.Jvm => 224
	i64 u0xc7c01e7d7c93a110, ; 795: System.Text.Encoding.Extensions.dll => 134
	i64 u0xc7ce851898a4548e, ; 796: lib_System.Web.HttpUtility.dll.so => 152
	i64 u0xc809d4089d2556b2, ; 797: System.Runtime.InteropServices.JavaScript.dll => 105
	i64 u0xc858a28d9ee5a6c5, ; 798: lib_System.Collections.Specialized.dll.so => 11
	i64 u0xc8ac7c6bf1c2ec51, ; 799: System.Reflection.DispatchProxy.dll => 89
	i64 u0xc9c62c8f354ac568, ; 800: lib_System.Diagnostics.TextWriterTraceListener.dll.so => 30
	i64 u0xca3110fea81c8916, ; 801: Microsoft.AspNetCore.Components.Web.dll => 178
	i64 u0xca3a723e7342c5b6, ; 802: lib-tr-Microsoft.Maui.Controls.resources.dll.so => 333
	i64 u0xca5801070d9fccfb, ; 803: System.Text.Encoding => 135
	i64 u0xcab3493c70141c2d, ; 804: pl/Microsoft.Maui.Controls.resources => 325
	i64 u0xcab69b9a31439815, ; 805: lib_Xamarin.Google.ErrorProne.TypeAnnotations.dll.so => 293
	i64 u0xcacfddc9f7c6de76, ; 806: ro/Microsoft.Maui.Controls.resources.dll => 328
	i64 u0xcadbc92899a777f0, ; 807: Xamarin.AndroidX.Startup.StartupRuntime => 278
	i64 u0xcba1cb79f45292b5, ; 808: Xamarin.Android.Glide.GifDecoder.dll => 219
	i64 u0xcbb5f80c7293e696, ; 809: lib_System.Globalization.Calendars.dll.so => 39
	i64 u0xcbd4fdd9cef4a294, ; 810: lib__Microsoft.Android.Resource.Designer.dll.so => 339
	i64 u0xcc15da1e07bbd994, ; 811: Xamarin.AndroidX.SlidingPaneLayout => 277
	i64 u0xcc2876b32ef2794c, ; 812: lib_System.Text.RegularExpressions.dll.so => 138
	i64 u0xcc5c3bb714c4561e, ; 813: Xamarin.KotlinX.Coroutines.Core.Jvm.dll => 302
	i64 u0xcc76886e09b88260, ; 814: Xamarin.KotlinX.Serialization.Core.Jvm.dll => 304
	i64 u0xcc9fa2923aa1c9ef, ; 815: System.Diagnostics.Contracts.dll => 25
	i64 u0xccf25c4b634ccd3a, ; 816: zh-Hans/Microsoft.Maui.Controls.resources.dll => 337
	i64 u0xcd10a42808629144, ; 817: System.Net.Requests => 72
	i64 u0xcdca1b920e9f53ba, ; 818: Xamarin.AndroidX.Interpolator => 251
	i64 u0xcdd0c48b6937b21c, ; 819: Xamarin.AndroidX.SwipeRefreshLayout => 279
	i64 u0xcf23d8093f3ceadf, ; 820: System.Diagnostics.DiagnosticSource.dll => 215
	i64 u0xcf5ff6b6b2c4c382, ; 821: System.Net.Mail.dll => 66
	i64 u0xcf8fc898f98b0d34, ; 822: System.Private.Xml.Linq => 87
	i64 u0xd04b5f59ed596e31, ; 823: System.Reflection.Metadata.dll => 94
	i64 u0xd063299fcfc0c93f, ; 824: lib_System.Runtime.Serialization.Json.dll.so => 112
	i64 u0xd0de8a113e976700, ; 825: System.Diagnostics.TextWriterTraceListener => 30
	i64 u0xd0fc33d5ae5d4cb8, ; 826: System.Runtime.Extensions => 103
	i64 u0xd1194e1d8a8de83c, ; 827: lib_Xamarin.AndroidX.Lifecycle.Common.Jvm.dll.so => 253
	i64 u0xd12beacdfc14f696, ; 828: System.Dynamic.Runtime => 36
	i64 u0xd16fd7fb9bbcd43e, ; 829: Microsoft.Extensions.Diagnostics.Abstractions => 190
	i64 u0xd198e7ce1b6a8344, ; 830: System.Net.Quic.dll => 71
	i64 u0xd2505d8abeed6983, ; 831: lib_Microsoft.AspNetCore.Components.Web.dll.so => 178
	i64 u0xd3144156a3727ebe, ; 832: Xamarin.Google.Guava.ListenableFuture => 294
	i64 u0xd333d0af9e423810, ; 833: System.Runtime.InteropServices => 107
	i64 u0xd33a415cb4278969, ; 834: System.Security.Cryptography.Encoding.dll => 122
	i64 u0xd3426d966bb704f5, ; 835: Xamarin.AndroidX.AppCompat.AppCompatResources.dll => 226
	i64 u0xd3651b6fc3125825, ; 836: System.Private.Uri.dll => 86
	i64 u0xd373685349b1fe8b, ; 837: Microsoft.Extensions.Logging.dll => 197
	i64 u0xd3801faafafb7698, ; 838: System.Private.DataContractSerialization.dll => 85
	i64 u0xd3e4c8d6a2d5d470, ; 839: it/Microsoft.Maui.Controls.resources => 319
	i64 u0xd3edcc1f25459a50, ; 840: System.Reflection.Emit => 92
	i64 u0xd4645626dffec99d, ; 841: lib_Microsoft.Extensions.DependencyInjection.Abstractions.dll.so => 188
	i64 u0xd46b4a8758d1f3ee, ; 842: Microsoft.Extensions.FileProviders.Composite.dll => 192
	i64 u0xd4fa0abb79079ea9, ; 843: System.Security.Principal.dll => 128
	i64 u0xd5507e11a2b2839f, ; 844: Xamarin.AndroidX.Lifecycle.ViewModelSavedState => 265
	i64 u0xd5d04bef8478ea19, ; 845: Xamarin.AndroidX.Tracing.Tracing.dll => 280
	i64 u0xd60815f26a12e140, ; 846: Microsoft.Extensions.Logging.Debug.dll => 199
	i64 u0xd6694f8359737e4e, ; 847: Xamarin.AndroidX.SavedState => 274
	i64 u0xd6949e129339eae5, ; 848: lib_Xamarin.AndroidX.Core.Core.Ktx.dll.so => 239
	i64 u0xd6d21782156bc35b, ; 849: Xamarin.AndroidX.SwipeRefreshLayout.dll => 279
	i64 u0xd6de019f6af72435, ; 850: Xamarin.AndroidX.ConstraintLayout.Core.dll => 236
	i64 u0xd6f697a581fc6fe3, ; 851: Xamarin.Google.ErrorProne.TypeAnnotations.dll => 293
	i64 u0xd70956d1e6deefb9, ; 852: Jsr305Binding => 290
	i64 u0xd72329819cbbbc44, ; 853: lib_Microsoft.Extensions.Configuration.Abstractions.dll.so => 183
	i64 u0xd72c760af136e863, ; 854: System.Xml.XmlSerializer.dll => 162
	i64 u0xd753f071e44c2a03, ; 855: lib_System.Security.SecureString.dll.so => 129
	i64 u0xd7b3764ada9d341d, ; 856: lib_Microsoft.Extensions.Logging.Abstractions.dll.so => 198
	i64 u0xd7f0088bc5ad71f2, ; 857: Xamarin.AndroidX.VersionedParcelable => 284
	i64 u0xd8fb25e28ae30a12, ; 858: Xamarin.AndroidX.ProfileInstaller.ProfileInstaller.dll => 271
	i64 u0xda1dfa4c534a9251, ; 859: Microsoft.Extensions.DependencyInjection => 187
	i64 u0xdad05a11827959a3, ; 860: System.Collections.NonGeneric.dll => 10
	i64 u0xdaefdfe71aa53cf9, ; 861: System.IO.FileSystem.Primitives => 48
	i64 u0xdb5383ab5865c007, ; 862: lib-vi-Microsoft.Maui.Controls.resources.dll.so => 335
	i64 u0xdb58816721c02a59, ; 863: lib_System.Reflection.Emit.ILGeneration.dll.so => 90
	i64 u0xdbeda89f832aa805, ; 864: vi/Microsoft.Maui.Controls.resources.dll => 335
	i64 u0xdbf2a779fbc3ac31, ; 865: System.Transactions.Local.dll => 149
	i64 u0xdbf9607a441b4505, ; 866: System.Linq => 61
	i64 u0xdbfc90157a0de9b0, ; 867: lib_System.Text.Encoding.dll.so => 135
	i64 u0xdc75032002d1a212, ; 868: lib_System.Transactions.Local.dll.so => 149
	i64 u0xdca8be7403f92d4f, ; 869: lib_System.Linq.Queryable.dll.so => 60
	i64 u0xdce2c53525640bf3, ; 870: Microsoft.Extensions.Logging => 197
	i64 u0xdd2b722d78ef5f43, ; 871: System.Runtime.dll => 116
	i64 u0xdd67031857c72f96, ; 872: lib_System.Text.Encodings.Web.dll.so => 136
	i64 u0xdd70765ad6162057, ; 873: Xamarin.JSpecify => 296
	i64 u0xdd92e229ad292030, ; 874: System.Numerics.dll => 83
	i64 u0xddca7b0c4957419e, ; 875: DayNote => 0
	i64 u0xdde30e6b77aa6f6c, ; 876: lib-zh-Hans-Microsoft.Maui.Controls.resources.dll.so => 337
	i64 u0xde110ae80fa7c2e2, ; 877: System.Xml.XDocument.dll => 158
	i64 u0xde4726fcdf63a198, ; 878: Xamarin.AndroidX.Transition => 281
	i64 u0xde572c2b2fb32f93, ; 879: lib_System.Threading.Tasks.Extensions.dll.so => 142
	i64 u0xde8769ebda7d8647, ; 880: hr/Microsoft.Maui.Controls.resources.dll => 316
	i64 u0xdee075f3477ef6be, ; 881: Xamarin.AndroidX.ExifInterface.dll => 248
	i64 u0xdf4b773de8fb1540, ; 882: System.Net.dll => 81
	i64 u0xdfa254ebb4346068, ; 883: System.Net.Ping => 69
	i64 u0xe0142572c095a480, ; 884: Xamarin.AndroidX.AppCompat.dll => 225
	i64 u0xe021eaa401792a05, ; 885: System.Text.Encoding.dll => 135
	i64 u0xe02f89350ec78051, ; 886: Xamarin.AndroidX.CoordinatorLayout.dll => 237
	i64 u0xe0496b9d65ef5474, ; 887: Xamarin.Android.Glide.DiskLruCache.dll => 218
	i64 u0xe10b760bb1462e7a, ; 888: lib_System.Security.Cryptography.Primitives.dll.so => 124
	i64 u0xe192a588d4410686, ; 889: lib_System.IO.Pipelines.dll.so => 53
	i64 u0xe1a08bd3fa539e0d, ; 890: System.Runtime.Loader => 109
	i64 u0xe1a77eb8831f7741, ; 891: System.Security.SecureString.dll => 129
	i64 u0xe1b52f9f816c70ef, ; 892: System.Private.Xml.Linq.dll => 87
	i64 u0xe1e199c8ab02e356, ; 893: System.Data.DataSetExtensions.dll => 23
	i64 u0xe1ecfdb7fff86067, ; 894: System.Net.Security.dll => 73
	i64 u0xe2252a80fe853de4, ; 895: lib_System.Security.Principal.dll.so => 128
	i64 u0xe22fa4c9c645db62, ; 896: System.Diagnostics.TextWriterTraceListener.dll => 30
	i64 u0xe2420585aeceb728, ; 897: System.Net.Requests.dll => 72
	i64 u0xe26692647e6bcb62, ; 898: Xamarin.AndroidX.Lifecycle.Runtime.Ktx => 260
	i64 u0xe29b73bc11392966, ; 899: lib-id-Microsoft.Maui.Controls.resources.dll.so => 318
	i64 u0xe2ad448dee50fbdf, ; 900: System.Xml.Serialization => 157
	i64 u0xe2d920f978f5d85c, ; 901: System.Data.DataSetExtensions => 23
	i64 u0xe2e426c7714fa0bc, ; 902: Microsoft.Win32.Primitives.dll => 4
	i64 u0xe31089e70e4e84ee, ; 903: Microsoft.AspNetCore.Components.WebView.Maui => 180
	i64 u0xe332bacb3eb4a806, ; 904: Mono.Android.Export.dll => 169
	i64 u0xe3811d68d4fe8463, ; 905: pt-BR/Microsoft.Maui.Controls.resources.dll => 326
	i64 u0xe3a586956771a0ed, ; 906: lib_SQLite-net.dll.so => 210
	i64 u0xe3b7cbae5ad66c75, ; 907: lib_System.Security.Cryptography.Encoding.dll.so => 122
	i64 u0xe4292b48f3224d5b, ; 908: lib_Xamarin.AndroidX.Core.ViewTree.dll.so => 240
	i64 u0xe494f7ced4ecd10a, ; 909: hu/Microsoft.Maui.Controls.resources.dll => 317
	i64 u0xe4a9b1e40d1e8917, ; 910: lib-fi-Microsoft.Maui.Controls.resources.dll.so => 312
	i64 u0xe4f74a0b5bf9703f, ; 911: System.Runtime.Serialization.Primitives => 113
	i64 u0xe5434e8a119ceb69, ; 912: lib_Mono.Android.dll.so => 171
	i64 u0xe55703b9ce5c038a, ; 913: System.Diagnostics.Tools => 31
	i64 u0xe57013c8afc270b5, ; 914: Microsoft.VisualBasic => 3
	i64 u0xe62913cc36bc07ec, ; 915: System.Xml.dll => 163
	i64 u0xe7bea09c4900a191, ; 916: Xamarin.AndroidX.VectorDrawable.dll => 282
	i64 u0xe7e03cc18dcdeb49, ; 917: lib_System.Diagnostics.StackTrace.dll.so => 29
	i64 u0xe7e147ff99a7a380, ; 918: lib_System.Configuration.dll.so => 19
	i64 u0xe8397cf3948e7cb7, ; 919: lib_Microsoft.Extensions.Options.ConfigurationExtensions.dll.so => 201
	i64 u0xe86b0df4ba9e5db8, ; 920: lib_Xamarin.AndroidX.Lifecycle.Runtime.Android.dll.so => 259
	i64 u0xe896622fe0902957, ; 921: System.Reflection.Emit.dll => 92
	i64 u0xe89a2a9ef110899b, ; 922: System.Drawing.dll => 35
	i64 u0xe8c5f8c100b5934b, ; 923: Microsoft.Win32.Registry => 5
	i64 u0xe957c3976986ab72, ; 924: lib_Xamarin.AndroidX.Window.Extensions.Core.Core.dll.so => 288
	i64 u0xe9772100456fb4b4, ; 925: Microsoft.AspNetCore.Components.dll => 176
	i64 u0xe98163eb702ae5c5, ; 926: Xamarin.AndroidX.Arch.Core.Runtime => 228
	i64 u0xe994f23ba4c143e5, ; 927: Xamarin.KotlinX.Coroutines.Android => 300
	i64 u0xe9b9c8c0458fd92a, ; 928: System.Windows => 154
	i64 u0xe9d166d87a7f2bdb, ; 929: lib_Xamarin.AndroidX.Startup.StartupRuntime.dll.so => 278
	i64 u0xea154e342c6ac70f, ; 930: Microsoft.Extensions.FileProviders.Embedded.dll => 193
	i64 u0xea5a4efc2ad81d1b, ; 931: Xamarin.Google.ErrorProne.Annotations => 292
	i64 u0xeb2313fe9d65b785, ; 932: Xamarin.AndroidX.ConstraintLayout.dll => 235
	i64 u0xec8abb68d340aac6, ; 933: Microsoft.AspNetCore.Authorization => 175
	i64 u0xed19c616b3fcb7eb, ; 934: Xamarin.AndroidX.VersionedParcelable.dll => 284
	i64 u0xedc4817167106c23, ; 935: System.Net.Sockets.dll => 75
	i64 u0xedc632067fb20ff3, ; 936: System.Memory.dll => 62
	i64 u0xedc8e4ca71a02a8b, ; 937: Xamarin.AndroidX.Navigation.Runtime.dll => 269
	i64 u0xee81f5b3f1c4f83b, ; 938: System.Threading.ThreadPool => 146
	i64 u0xeeb7ebb80150501b, ; 939: lib_Xamarin.AndroidX.Collection.Jvm.dll.so => 232
	i64 u0xeefc635595ef57f0, ; 940: System.Security.Cryptography.Cng => 120
	i64 u0xef03b1b5a04e9709, ; 941: System.Text.Encoding.CodePages.dll => 133
	i64 u0xef602c523fe2e87a, ; 942: lib_Xamarin.Google.Guava.ListenableFuture.dll.so => 294
	i64 u0xef72742e1bcca27a, ; 943: Microsoft.Maui.Essentials.dll => 207
	i64 u0xefd1e0c4e5c9b371, ; 944: System.Resources.ResourceManager.dll => 99
	i64 u0xefe8f8d5ed3c72ea, ; 945: System.Formats.Tar.dll => 38
	i64 u0xefec0b7fdc57ec42, ; 946: Xamarin.AndroidX.Activity => 220
	i64 u0xf00c29406ea45e19, ; 947: es/Microsoft.Maui.Controls.resources.dll => 311
	i64 u0xf09e47b6ae914f6e, ; 948: System.Net.NameResolution => 67
	i64 u0xf0ac2b489fed2e35, ; 949: lib_System.Diagnostics.Debug.dll.so => 26
	i64 u0xf0bb49dadd3a1fe1, ; 950: lib_System.Net.ServicePoint.dll.so => 74
	i64 u0xf0de2537ee19c6ca, ; 951: lib_System.Net.WebHeaderCollection.dll.so => 77
	i64 u0xf1138779fa181c68, ; 952: lib_Xamarin.AndroidX.Lifecycle.Runtime.dll.so => 258
	i64 u0xf11b621fc87b983f, ; 953: Microsoft.Maui.Controls.Xaml.dll => 205
	i64 u0xf161f4f3c3b7e62c, ; 954: System.Data => 24
	i64 u0xf16eb650d5a464bc, ; 955: System.ValueTuple => 151
	i64 u0xf1c4b4005493d871, ; 956: System.Formats.Asn1.dll => 37
	i64 u0xf238bd79489d3a96, ; 957: lib-nl-Microsoft.Maui.Controls.resources.dll.so => 324
	i64 u0xf2feea356ba760af, ; 958: Xamarin.AndroidX.Arch.Core.Runtime.dll => 228
	i64 u0xf300e085f8acd238, ; 959: lib_System.ServiceProcess.dll.so => 132
	i64 u0xf34e52b26e7e059d, ; 960: System.Runtime.CompilerServices.VisualC.dll => 102
	i64 u0xf37221fda4ef8830, ; 961: lib_Xamarin.Google.Android.Material.dll.so => 289
	i64 u0xf3ad9b8fb3eefd12, ; 962: lib_System.IO.UnmanagedMemoryStream.dll.so => 56
	i64 u0xf3ddfe05336abf29, ; 963: System => 164
	i64 u0xf408654b2a135055, ; 964: System.Reflection.Emit.ILGeneration.dll => 90
	i64 u0xf4103170a1de5bd0, ; 965: System.Linq.Queryable.dll => 60
	i64 u0xf42d20c23173d77c, ; 966: lib_System.ServiceModel.Web.dll.so => 131
	i64 u0xf4c1dd70a5496a17, ; 967: System.IO.Compression => 45
	i64 u0xf4ecf4b9afc64781, ; 968: System.ServiceProcess.dll => 132
	i64 u0xf4eeeaa566e9b970, ; 969: lib_Xamarin.AndroidX.CustomView.PoolingContainer.dll.so => 243
	i64 u0xf518f63ead11fcd1, ; 970: System.Threading.Tasks => 144
	i64 u0xf5fc7602fe27b333, ; 971: System.Net.WebHeaderCollection => 77
	i64 u0xf6077741019d7428, ; 972: Xamarin.AndroidX.CoordinatorLayout => 237
	i64 u0xf6742cbf457c450b, ; 973: Xamarin.AndroidX.Lifecycle.Runtime.Android.dll => 259
	i64 u0xf6de7fa3776f8927, ; 974: lib_Microsoft.Extensions.Configuration.Json.dll.so => 186
	i64 u0xf6f893f692f8cb43, ; 975: Microsoft.Extensions.Options.ConfigurationExtensions.dll => 201
	i64 u0xf70c0a7bf8ccf5af, ; 976: System.Web => 153
	i64 u0xf77b20923f07c667, ; 977: de/Microsoft.Maui.Controls.resources.dll => 309
	i64 u0xf7e2cac4c45067b3, ; 978: lib_System.Numerics.Vectors.dll.so => 82
	i64 u0xf7e74930e0e3d214, ; 979: zh-HK/Microsoft.Maui.Controls.resources.dll => 336
	i64 u0xf84773b5c81e3cef, ; 980: lib-uk-Microsoft.Maui.Controls.resources.dll.so => 334
	i64 u0xf8aac5ea82de1348, ; 981: System.Linq.Queryable => 60
	i64 u0xf8b77539b362d3ba, ; 982: lib_System.Reflection.Primitives.dll.so => 95
	i64 u0xf8e045dc345b2ea3, ; 983: lib_Xamarin.AndroidX.RecyclerView.dll.so => 272
	i64 u0xf915dc29808193a1, ; 984: System.Web.HttpUtility.dll => 152
	i64 u0xf96c777a2a0686f4, ; 985: hi/Microsoft.Maui.Controls.resources.dll => 315
	i64 u0xf9be54c8bcf8ff3b, ; 986: System.Security.AccessControl.dll => 117
	i64 u0xf9eec5bb3a6aedc6, ; 987: Microsoft.Extensions.Options => 200
	i64 u0xfa0e82300e67f913, ; 988: lib_System.AppContext.dll.so => 6
	i64 u0xfa2fdb27e8a2c8e8, ; 989: System.ComponentModel.EventBasedAsync => 15
	i64 u0xfa3f278f288b0e84, ; 990: lib_System.Net.Security.dll.so => 73
	i64 u0xfa504dfa0f097d72, ; 991: Microsoft.Extensions.FileProviders.Abstractions.dll => 191
	i64 u0xfa5ed7226d978949, ; 992: lib-ar-Microsoft.Maui.Controls.resources.dll.so => 305
	i64 u0xfa645d91e9fc4cba, ; 993: System.Threading.Thread => 145
	i64 u0xfad4d2c770e827f9, ; 994: lib_System.IO.IsolatedStorage.dll.so => 51
	i64 u0xfb022853d73b7fa5, ; 995: lib_SQLitePCLRaw.batteries_v2.dll.so => 211
	i64 u0xfb06dd2338e6f7c4, ; 996: System.Net.Ping.dll => 69
	i64 u0xfb087abe5365e3b7, ; 997: lib_System.Data.DataSetExtensions.dll.so => 23
	i64 u0xfb846e949baff5ea, ; 998: System.Xml.Serialization.dll => 157
	i64 u0xfbad3e4ce4b98145, ; 999: System.Security.Cryptography.X509Certificates => 125
	i64 u0xfbf0a31c9fc34bc4, ; 1000: lib_System.Net.Http.dll.so => 64
	i64 u0xfc6b7527cc280b3f, ; 1001: lib_System.Runtime.Serialization.Formatters.dll.so => 111
	i64 u0xfc719aec26adf9d9, ; 1002: Xamarin.AndroidX.Navigation.Fragment.dll => 268
	i64 u0xfc82690c2fe2735c, ; 1003: Xamarin.AndroidX.Lifecycle.Process.dll => 257
	i64 u0xfc93fc307d279893, ; 1004: System.IO.Pipes.AccessControl.dll => 54
	i64 u0xfcd302092ada6328, ; 1005: System.IO.MemoryMappedFiles.dll => 52
	i64 u0xfd22f00870e40ae0, ; 1006: lib_Xamarin.AndroidX.DrawerLayout.dll.so => 244
	i64 u0xfd2e866c678cac90, ; 1007: lib_Microsoft.AspNetCore.Components.WebView.Maui.dll.so => 180
	i64 u0xfd49b3c1a76e2748, ; 1008: System.Runtime.InteropServices.RuntimeInformation => 106
	i64 u0xfd536c702f64dc47, ; 1009: System.Text.Encoding.Extensions => 134
	i64 u0xfd583f7657b6a1cb, ; 1010: Xamarin.AndroidX.Fragment => 249
	i64 u0xfd8dd91a2c26bd5d, ; 1011: Xamarin.AndroidX.Lifecycle.Runtime => 258
	i64 u0xfda36abccf05cf5c, ; 1012: System.Net.WebSockets.Client => 79
	i64 u0xfddbe9695626a7f5, ; 1013: Xamarin.AndroidX.Lifecycle.Common => 252
	i64 u0xfe9856c3af9365ab, ; 1014: lib_Microsoft.Extensions.Configuration.FileExtensions.dll.so => 185
	i64 u0xfeae9952cf03b8cb, ; 1015: tr/Microsoft.Maui.Controls.resources => 333
	i64 u0xfebe1950717515f9, ; 1016: Xamarin.AndroidX.Lifecycle.LiveData.Core.Ktx.dll => 256
	i64 u0xff270a55858bac8d, ; 1017: System.Security.Principal => 128
	i64 u0xff9b54613e0d2cc8, ; 1018: System.Net.Http.Json => 63
	i64 u0xffdb7a971be4ec73 ; 1019: System.ValueTuple.dll => 151
], align 8

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [1020 x i32] [
	i32 41, i32 301, i32 279, i32 13, i32 269, i32 201, i32 104, i32 170,
	i32 47, i32 225, i32 7, i32 214, i32 85, i32 329, i32 307, i32 335,
	i32 245, i32 70, i32 272, i32 12, i32 206, i32 101, i32 336, i32 155,
	i32 19, i32 250, i32 232, i32 176, i32 160, i32 247, i32 282, i32 166,
	i32 329, i32 10, i32 199, i32 283, i32 95, i32 243, i32 244, i32 13,
	i32 200, i32 10, i32 126, i32 94, i32 139, i32 38, i32 330, i32 304,
	i32 285, i32 326, i32 171, i32 219, i32 5, i32 207, i32 66, i32 276,
	i32 129, i32 275, i32 246, i32 67, i32 233, i32 65, i32 56, i32 242,
	i32 51, i32 42, i32 124, i32 66, i32 80, i32 260, i32 157, i32 91,
	i32 98, i32 272, i32 140, i32 150, i32 229, i32 313, i32 161, i32 168,
	i32 314, i32 188, i32 80, i32 296, i32 233, i32 4, i32 5, i32 50,
	i32 100, i32 55, i32 119, i32 97, i32 167, i32 117, i32 301, i32 21,
	i32 317, i32 136, i32 96, i32 304, i32 76, i32 323, i32 278, i32 118,
	i32 8, i32 164, i32 332, i32 69, i32 218, i32 177, i32 261, i32 273,
	i32 189, i32 194, i32 170, i32 144, i32 39, i32 276, i32 46, i32 29,
	i32 270, i32 321, i32 143, i32 200, i32 162, i32 27, i32 83, i32 280,
	i32 76, i32 42, i32 28, i32 41, i32 102, i32 116, i32 223, i32 44,
	i32 90, i32 332, i32 55, i32 147, i32 145, i32 99, i32 48, i32 20,
	i32 238, i32 113, i32 216, i32 313, i32 291, i32 211, i32 297, i32 202,
	i32 93, i32 57, i32 318, i32 316, i32 80, i32 291, i32 168, i32 26,
	i32 209, i32 70, i32 271, i32 190, i32 248, i32 334, i32 68, i32 32,
	i32 312, i32 14, i32 138, i32 37, i32 338, i32 195, i32 234, i32 325,
	i32 133, i32 91, i32 87, i32 148, i32 331, i32 24, i32 137, i32 56,
	i32 50, i32 310, i32 203, i32 28, i32 156, i32 33, i32 163, i32 196,
	i32 249, i32 51, i32 193, i32 339, i32 287, i32 89, i32 293, i32 230,
	i32 34, i32 313, i32 156, i32 195, i32 9, i32 311, i32 75, i32 54,
	i32 192, i32 206, i32 307, i32 204, i32 13, i32 286, i32 182, i32 227,
	i32 108, i32 264, i32 31, i32 103, i32 83, i32 91, i32 52, i32 95,
	i32 295, i32 57, i32 9, i32 101, i32 242, i32 67, i32 285, i32 306,
	i32 191, i32 124, i32 273, i32 115, i32 134, i32 203, i32 125, i32 105,
	i32 297, i32 130, i32 229, i32 294, i32 146, i32 155, i32 250, i32 238,
	i32 211, i32 185, i32 245, i32 273, i32 96, i32 24, i32 179, i32 277,
	i32 142, i32 209, i32 267, i32 3, i32 166, i32 226, i32 99, i32 160,
	i32 98, i32 240, i32 25, i32 92, i32 167, i32 171, i32 221, i32 3,
	i32 325, i32 247, i32 1, i32 113, i32 297, i32 250, i32 257, i32 32,
	i32 6, i32 329, i32 155, i32 327, i32 52, i32 84, i32 284, i32 270,
	i32 43, i32 256, i32 103, i32 46, i32 137, i32 63, i32 266, i32 68,
	i32 174, i32 79, i32 58, i32 88, i32 153, i32 227, i32 132, i32 109,
	i32 319, i32 266, i32 203, i32 271, i32 170, i32 133, i32 139, i32 39,
	i32 306, i32 213, i32 184, i32 204, i32 59, i32 184, i32 263, i32 78,
	i32 25, i32 35, i32 98, i32 260, i32 70, i32 22, i32 238, i32 208,
	i32 330, i32 120, i32 68, i32 106, i32 336, i32 118, i32 116, i32 252,
	i32 253, i32 11, i32 2, i32 123, i32 114, i32 141, i32 40, i32 86,
	i32 222, i32 212, i32 172, i32 215, i32 147, i32 184, i32 320, i32 187,
	i32 292, i32 221, i32 1, i32 223, i32 43, i32 237, i32 148, i32 18,
	i32 85, i32 308, i32 40, i32 256, i32 231, i32 261, i32 93, i32 197,
	i32 27, i32 40, i32 77, i32 180, i32 246, i32 234, i32 143, i32 107,
	i32 232, i32 11, i32 104, i32 136, i32 16, i32 121, i32 65, i32 156,
	i32 22, i32 213, i32 310, i32 303, i32 101, i32 187, i32 302, i32 62,
	i32 57, i32 205, i32 309, i32 109, i32 172, i32 300, i32 9, i32 289,
	i32 119, i32 97, i32 104, i32 264, i32 204, i32 110, i32 224, i32 48,
	i32 20, i32 263, i32 241, i32 71, i32 236, i32 154, i32 38, i32 308,
	i32 181, i32 34, i32 298, i32 37, i32 314, i32 213, i32 288, i32 107,
	i32 323, i32 21, i32 295, i32 262, i32 208, i32 15, i32 202, i32 78,
	i32 78, i32 241, i32 202, i32 268, i32 275, i32 151, i32 21, i32 206,
	i32 307, i32 49, i32 50, i32 333, i32 323, i32 93, i32 217, i32 190,
	i32 319, i32 16, i32 240, i32 122, i32 316, i32 159, i32 44, i32 292,
	i32 173, i32 115, i32 62, i32 165, i32 189, i32 182, i32 14, i32 274,
	i32 110, i32 224, i32 59, i32 299, i32 186, i32 120, i32 322, i32 2,
	i32 332, i32 249, i32 262, i32 174, i32 196, i32 298, i32 296, i32 179,
	i32 262, i32 6, i32 231, i32 312, i32 245, i32 0, i32 17, i32 330,
	i32 309, i32 76, i32 235, i32 181, i32 130, i32 295, i32 322, i32 177,
	i32 82, i32 199, i32 12, i32 33, i32 118, i32 303, i32 257, i32 247,
	i32 84, i32 216, i32 18, i32 0, i32 285, i32 183, i32 255, i32 71,
	i32 94, i32 214, i32 178, i32 164, i32 251, i32 81, i32 338, i32 225,
	i32 230, i32 299, i32 153, i32 35, i32 150, i32 334, i32 210, i32 337,
	i32 192, i32 143, i32 55, i32 112, i32 231, i32 282, i32 281, i32 36,
	i32 338, i32 182, i32 114, i32 195, i32 223, i32 14, i32 217, i32 145,
	i32 42, i32 207, i32 221, i32 97, i32 302, i32 167, i32 16, i32 47,
	i32 106, i32 174, i32 96, i32 266, i32 215, i32 127, i32 28, i32 314,
	i32 191, i32 275, i32 127, i32 43, i32 241, i32 246, i32 148, i32 8,
	i32 267, i32 315, i32 328, i32 212, i32 327, i32 131, i32 326, i32 41,
	i32 303, i32 212, i32 32, i32 339, i32 45, i32 142, i32 263, i32 205,
	i32 254, i32 242, i32 186, i32 137, i32 61, i32 131, i32 306, i32 47,
	i32 159, i32 228, i32 254, i32 217, i32 252, i32 322, i32 281, i32 45,
	i32 163, i32 251, i32 311, i32 248, i32 318, i32 208, i32 18, i32 8,
	i32 173, i32 239, i32 123, i32 58, i32 140, i32 269, i32 321, i32 258,
	i32 290, i32 287, i32 149, i32 141, i32 301, i32 298, i32 125, i32 300,
	i32 159, i32 161, i32 243, i32 220, i32 183, i32 324, i32 26, i32 267,
	i32 255, i32 194, i32 81, i32 287, i32 126, i32 291, i32 100, i32 147,
	i32 289, i32 270, i32 53, i32 161, i32 166, i32 209, i32 130, i32 193,
	i32 36, i32 283, i32 321, i32 189, i32 177, i32 22, i32 111, i32 89,
	i32 49, i32 59, i32 121, i32 82, i32 126, i32 162, i32 290, i32 165,
	i32 274, i32 276, i32 244, i32 216, i32 259, i32 4, i32 253, i32 317,
	i32 169, i32 2, i32 194, i32 264, i32 115, i32 222, i32 19, i32 198,
	i32 88, i32 64, i32 29, i32 188, i32 310, i32 236, i32 58, i32 110,
	i32 255, i32 31, i32 127, i32 158, i32 328, i32 234, i32 139, i32 324,
	i32 152, i32 17, i32 233, i32 219, i32 74, i32 73, i32 15, i32 168,
	i32 84, i32 210, i32 299, i32 123, i32 254, i32 265, i32 235, i32 331,
	i32 261, i32 33, i32 176, i32 117, i32 138, i32 121, i32 105, i32 308,
	i32 283, i32 230, i32 315, i32 305, i32 53, i32 46, i32 27, i32 144,
	i32 198, i32 146, i32 34, i32 331, i32 172, i32 196, i32 288, i32 74,
	i32 160, i32 1, i32 277, i32 327, i32 320, i32 158, i32 12, i32 154,
	i32 179, i32 150, i32 75, i32 102, i32 111, i32 214, i32 227, i32 181,
	i32 175, i32 64, i32 65, i32 286, i32 44, i32 229, i32 108, i32 7,
	i32 226, i32 54, i32 222, i32 63, i32 305, i32 239, i32 20, i32 108,
	i32 100, i32 61, i32 141, i32 175, i32 220, i32 7, i32 320, i32 169,
	i32 49, i32 286, i32 114, i32 140, i32 173, i32 165, i32 79, i32 112,
	i32 265, i32 17, i32 72, i32 268, i32 88, i32 218, i32 86, i32 119,
	i32 280, i32 185, i32 224, i32 134, i32 152, i32 105, i32 11, i32 89,
	i32 30, i32 178, i32 333, i32 135, i32 325, i32 293, i32 328, i32 278,
	i32 219, i32 39, i32 339, i32 277, i32 138, i32 302, i32 304, i32 25,
	i32 337, i32 72, i32 251, i32 279, i32 215, i32 66, i32 87, i32 94,
	i32 112, i32 30, i32 103, i32 253, i32 36, i32 190, i32 71, i32 178,
	i32 294, i32 107, i32 122, i32 226, i32 86, i32 197, i32 85, i32 319,
	i32 92, i32 188, i32 192, i32 128, i32 265, i32 280, i32 199, i32 274,
	i32 239, i32 279, i32 236, i32 293, i32 290, i32 183, i32 162, i32 129,
	i32 198, i32 284, i32 271, i32 187, i32 10, i32 48, i32 335, i32 90,
	i32 335, i32 149, i32 61, i32 135, i32 149, i32 60, i32 197, i32 116,
	i32 136, i32 296, i32 83, i32 0, i32 337, i32 158, i32 281, i32 142,
	i32 316, i32 248, i32 81, i32 69, i32 225, i32 135, i32 237, i32 218,
	i32 124, i32 53, i32 109, i32 129, i32 87, i32 23, i32 73, i32 128,
	i32 30, i32 72, i32 260, i32 318, i32 157, i32 23, i32 4, i32 180,
	i32 169, i32 326, i32 210, i32 122, i32 240, i32 317, i32 312, i32 113,
	i32 171, i32 31, i32 3, i32 163, i32 282, i32 29, i32 19, i32 201,
	i32 259, i32 92, i32 35, i32 5, i32 288, i32 176, i32 228, i32 300,
	i32 154, i32 278, i32 193, i32 292, i32 235, i32 175, i32 284, i32 75,
	i32 62, i32 269, i32 146, i32 232, i32 120, i32 133, i32 294, i32 207,
	i32 99, i32 38, i32 220, i32 311, i32 67, i32 26, i32 74, i32 77,
	i32 258, i32 205, i32 24, i32 151, i32 37, i32 324, i32 228, i32 132,
	i32 102, i32 289, i32 56, i32 164, i32 90, i32 60, i32 131, i32 45,
	i32 132, i32 243, i32 144, i32 77, i32 237, i32 259, i32 186, i32 201,
	i32 153, i32 309, i32 82, i32 336, i32 334, i32 60, i32 95, i32 272,
	i32 152, i32 315, i32 117, i32 200, i32 6, i32 15, i32 73, i32 191,
	i32 305, i32 145, i32 51, i32 211, i32 69, i32 23, i32 157, i32 125,
	i32 64, i32 111, i32 268, i32 257, i32 54, i32 52, i32 244, i32 180,
	i32 106, i32 134, i32 249, i32 258, i32 79, i32 252, i32 185, i32 333,
	i32 256, i32 128, i32 63, i32 151
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 8

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 8

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 u0x0000000000000000, ; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 8

; Functions

; Function attributes: memory(write, argmem: none, inaccessiblemem: none) "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" nofree norecurse nosync nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.str.0)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 8, !tbaa !3
	ret void
}

; Strings
@.str.0 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

;MarshalMethodName
@.MarshalMethodName.0_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: "no-trapping-math"="true" noreturn nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { memory(write, argmem: none, inaccessiblemem: none) "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" nofree norecurse nosync nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { "no-trapping-math"="true" noreturn nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" }

; Metadata
!llvm.module.flags = !{!0, !1, !7, !8, !9, !10}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!".NET for Android remotes/origin/release/9.0.1xx @ 1dcfb6f8779c33b6f768c996495cb90ecd729329"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"branch-target-enforcement", i32 0}
!8 = !{i32 1, !"sign-return-address", i32 0}
!9 = !{i32 1, !"sign-return-address-all", i32 0}
!10 = !{i32 1, !"sign-return-address-with-bkey", i32 0}
