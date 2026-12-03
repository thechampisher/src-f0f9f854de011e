package com.gunes.tv;

import android.content.Context;
import android.net.nsd.NsdManager;
import android.net.nsd.NsdServiceInfo;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Environment;
import android.util.Base64;
import android.util.Log;
import android.widget.Toast;
import androidx.core.app.NotificationCompat;
import androidx.core.os.EnvironmentCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.android.gms.common.internal.ServiceSpecificExtraArgs;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.messaging.FirebaseMessaging;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import fi.iki.elonen.NanoHTTPD;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.Reader;
import java.net.ConnectException;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.ServerSocket;
import java.util.Arrays;
import java.util.Collection;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CancellationException;
import java.util.concurrent.TimeUnit;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.random.Random;
import kotlin.ranges.IntRange;
import kotlin.ranges.RangesKt;
import kotlin.text.CharsKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import okhttp3.MediaType;
import okhttp3.MultipartBody;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import okio.BufferedSink;
import org.json.JSONException;
import org.json.JSONObject;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: WifiTransferManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000z\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0017\b\u0007\u0018\u0000 H2\u00020\u0001:\u0002HIB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0006\u0010'\u001a\u00020\u0014J\b\u0010(\u001a\u0004\u0018\u00010\u0014J\u0006\u0010)\u001a\u00020\u0014J\u0006\u0010*\u001a\u00020+J\u0010\u0010,\u001a\u00020-2\b\b\u0002\u0010.\u001a\u00020/J\u0010\u00102\u001a\u0002032\u0006\u00104\u001a\u00020\u0014H\u0002J \u00105\u001a\u0002032\u0006\u00106\u001a\u00020\u00142\u0006\u00107\u001a\u00020\u00142\u0006\u00108\u001a\u00020\u0014H\u0002J\u0010\u00109\u001a\u00020/2\u0006\u0010:\u001a\u00020/H\u0002J\u0010\u0010;\u001a\u0002032\u0006\u0010.\u001a\u00020/H\u0002J\u0006\u0010<\u001a\u000203J6\u0010=\u001a\u0002032\u0006\u0010>\u001a\u00020\u00142\u0006\u0010?\u001a\u00020/2\u0006\u0010@\u001a\u00020+2\n\b\u0002\u0010A\u001a\u0004\u0018\u00010\u00142\n\b\u0002\u0010B\u001a\u0004\u0018\u00010\u0014J,\u0010C\u001a\u0002032\u0006\u0010D\u001a\u00020\u00142\u0006\u0010@\u001a\u00020+2\n\b\u0002\u0010A\u001a\u0004\u0018\u00010\u00142\b\b\u0002\u0010E\u001a\u00020\u0014J\b\u0010F\u001a\u000203H\u0002J\u0006\u0010G\u001a\u000203R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u001b\u0010\u0006\u001a\u00020\u00078BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\n\u0010\u000b\u001a\u0004\b\b\u0010\tR\u0014\u0010\f\u001a\b\u0018\u00010\rR\u00020\u0000X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0014\u0012\u0004\u0012\u00020\u00150\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001a\u0010\u001b\"\u0004\b\u001c\u0010\u001dR\u001e\u0010\u001f\u001a\u00020\u00142\u0006\u0010\u001e\u001a\u00020\u0014@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b \u0010!R\u000e\u0010\"\u001a\u00020#X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010$\u001a\b\u0018\u00010%R\u00020&X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u000101X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006J"}, d2 = {"Lcom/gunes/tv/WifiTransferManager;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "nsdManager", "Landroid/net/nsd/NsdManager;", "getNsdManager", "()Landroid/net/nsd/NsdManager;", "nsdManager$delegate", "Lkotlin/Lazy;", "nanoServer", "Lcom/gunes/tv/WifiTransferManager$TransferHttpServer;", "registrationListener", "Landroid/net/nsd/NsdManager$RegistrationListener;", "discoveryListener", "Landroid/net/nsd/NsdManager$DiscoveryListener;", "discoveredDevicesMap", "", "", "Lcom/gunes/tv/DiscoveredDevice;", "httpClient", "Lokhttp3/OkHttpClient;", ServiceSpecificExtraArgs.CastExtraArgs.LISTENER, "Lcom/gunes/tv/WifiTransferListener;", "getListener", "()Lcom/gunes/tv/WifiTransferListener;", "setListener", "(Lcom/gunes/tv/WifiTransferListener;)V", "value", "pairingCode", "getPairingCode", "()Ljava/lang/String;", "scope", "Lkotlinx/coroutines/CoroutineScope;", "multicastLock", "Landroid/net/wifi/WifiManager$MulticastLock;", "Landroid/net/wifi/WifiManager;", "generate6DigitCode", "getLocalIpAddress", "getDeviceName", "getReceivedFilesDirectory", "Ljava/io/File;", "startReceiverMode", "", "port", "", "cloudPollingJob", "Lkotlinx/coroutines/Job;", "startCloudRelayPolling", "", "cleanCode", "downloadAndImportRemoteFile", "fileUrl", "fileName", "senderName", "findOpenPort", "startPort", "registerNsdService", "startSenderDiscovery", "sendFileToDevice", "targetIp", "targetPort", "file", "customFileName", "pairingCodeInput", "sendRemoteFileWithCode", "rawCode", "chosenServer", "acquireMulticastLock", "stopAll", "Companion", "TransferHttpServer", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class WifiTransferManager {
    private static final int DEFAULT_PORT = 8888;
    private static final String RECEIVED_FOLDER_NAME = "GunesTV_Received";
    private static final String SERVICE_TYPE = "_gunestv-share._tcp.";
    private static final String TAG = "WifiTransferManager";
    private Job cloudPollingJob;
    private final Context context;
    private final Map<String, DiscoveredDevice> discoveredDevicesMap;
    private NsdManager.DiscoveryListener discoveryListener;
    private final OkHttpClient httpClient;
    private WifiTransferListener listener;
    private WifiManager.MulticastLock multicastLock;
    private TransferHttpServer nanoServer;

    /* JADX INFO: renamed from: nsdManager$delegate, reason: from kotlin metadata */
    private final Lazy nsdManager;
    private String pairingCode;
    private NsdManager.RegistrationListener registrationListener;
    private final CoroutineScope scope;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    public WifiTransferManager(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.context = context;
        this.nsdManager = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.WifiTransferManager$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return WifiTransferManager.nsdManager_delegate$lambda$0(this.f$0);
            }
        });
        this.discoveredDevicesMap = new LinkedHashMap();
        this.httpClient = new OkHttpClient.Builder().connectTimeout(15L, TimeUnit.SECONDS).readTimeout(60L, TimeUnit.SECONDS).writeTimeout(60L, TimeUnit.SECONDS).build();
        this.pairingCode = generate6DigitCode();
        this.scope = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO().plus(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null)));
    }

    /* JADX INFO: compiled from: WifiTransferManager.kt */
    @Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0006\u0010\n\u001a\u00020\u000bJ\u0006\u0010\f\u001a\u00020\u0005J\u0016\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u0011J\u001e\u0010\u0012\u001a\u00020\u000e2\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0015H\u0086@¢\u0006\u0002\u0010\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/WifiTransferManager$Companion;", "", "<init>", "()V", "TAG", "", "SERVICE_TYPE", "DEFAULT_PORT", "", "RECEIVED_FOLDER_NAME", "isEmulator", "", "getDeviceName", "detectFileType", "Lcom/gunes/tv/TransferredFileType;", "fileName", "file", "Ljava/io/File;", "detectUrlFormat", ImagesContract.URL, "httpClient", "Lokhttp3/OkHttpClient;", "(Ljava/lang/String;Lokhttp3/OkHttpClient;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final boolean isEmulator() {
            String BRAND = Build.BRAND;
            Intrinsics.checkNotNullExpressionValue(BRAND, "BRAND");
            if (StringsKt.startsWith$default(BRAND, "generic", false, 2, (Object) null)) {
                String DEVICE = Build.DEVICE;
                Intrinsics.checkNotNullExpressionValue(DEVICE, "DEVICE");
                if (StringsKt.startsWith$default(DEVICE, "generic", false, 2, (Object) null)) {
                    return true;
                }
            }
            String FINGERPRINT = Build.FINGERPRINT;
            Intrinsics.checkNotNullExpressionValue(FINGERPRINT, "FINGERPRINT");
            if (StringsKt.startsWith$default(FINGERPRINT, "generic", false, 2, (Object) null)) {
                return true;
            }
            String FINGERPRINT2 = Build.FINGERPRINT;
            Intrinsics.checkNotNullExpressionValue(FINGERPRINT2, "FINGERPRINT");
            if (StringsKt.startsWith$default(FINGERPRINT2, EnvironmentCompat.MEDIA_UNKNOWN, false, 2, (Object) null)) {
                return true;
            }
            String HARDWARE = Build.HARDWARE;
            Intrinsics.checkNotNullExpressionValue(HARDWARE, "HARDWARE");
            if (StringsKt.contains$default((CharSequence) HARDWARE, (CharSequence) "goldfish", false, 2, (Object) null)) {
                return true;
            }
            String HARDWARE2 = Build.HARDWARE;
            Intrinsics.checkNotNullExpressionValue(HARDWARE2, "HARDWARE");
            if (StringsKt.contains$default((CharSequence) HARDWARE2, (CharSequence) "ranchu", false, 2, (Object) null)) {
                return true;
            }
            String MODEL = Build.MODEL;
            Intrinsics.checkNotNullExpressionValue(MODEL, "MODEL");
            if (StringsKt.contains$default((CharSequence) MODEL, (CharSequence) "google_sdk", false, 2, (Object) null)) {
                return true;
            }
            String MODEL2 = Build.MODEL;
            Intrinsics.checkNotNullExpressionValue(MODEL2, "MODEL");
            if (StringsKt.contains$default((CharSequence) MODEL2, (CharSequence) "Emulator", false, 2, (Object) null)) {
                return true;
            }
            String MODEL3 = Build.MODEL;
            Intrinsics.checkNotNullExpressionValue(MODEL3, "MODEL");
            if (StringsKt.contains$default((CharSequence) MODEL3, (CharSequence) "Android SDK built for x86", false, 2, (Object) null)) {
                return true;
            }
            String MANUFACTURER = Build.MANUFACTURER;
            Intrinsics.checkNotNullExpressionValue(MANUFACTURER, "MANUFACTURER");
            if (StringsKt.contains$default((CharSequence) MANUFACTURER, (CharSequence) "Genymotion", false, 2, (Object) null)) {
                return true;
            }
            String PRODUCT = Build.PRODUCT;
            Intrinsics.checkNotNullExpressionValue(PRODUCT, "PRODUCT");
            if (StringsKt.contains$default((CharSequence) PRODUCT, (CharSequence) "sdk", false, 2, (Object) null)) {
                return true;
            }
            String PRODUCT2 = Build.PRODUCT;
            Intrinsics.checkNotNullExpressionValue(PRODUCT2, "PRODUCT");
            if (StringsKt.contains$default((CharSequence) PRODUCT2, (CharSequence) "google_sdk", false, 2, (Object) null)) {
                return true;
            }
            String PRODUCT3 = Build.PRODUCT;
            Intrinsics.checkNotNullExpressionValue(PRODUCT3, "PRODUCT");
            return StringsKt.contains$default((CharSequence) PRODUCT3, (CharSequence) "sdk_gphone", false, 2, (Object) null);
        }

        public final String getDeviceName() {
            String strValueOf;
            String MANUFACTURER = Build.MANUFACTURER;
            Intrinsics.checkNotNullExpressionValue(MANUFACTURER, "MANUFACTURER");
            if (MANUFACTURER.length() > 0) {
                StringBuilder sb = new StringBuilder();
                char cCharAt = MANUFACTURER.charAt(0);
                if (Character.isLowerCase(cCharAt)) {
                    Locale locale = Locale.getDefault();
                    Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
                    strValueOf = CharsKt.titlecase(cCharAt, locale);
                } else {
                    strValueOf = String.valueOf(cCharAt);
                }
                sb.append((Object) strValueOf);
                String strSubstring = MANUFACTURER.substring(1);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                sb.append(strSubstring);
                MANUFACTURER = sb.toString();
            }
            String str = Build.MODEL;
            Intrinsics.checkNotNull(str);
            if (!StringsKt.startsWith(str, MANUFACTURER, true)) {
                str = MANUFACTURER + " " + str;
            }
            return (isEmulator() ? "[Emülatör] " : "") + "Güneş TV (" + str + ")";
        }

        public final TransferredFileType detectFileType(String fileName, File file) {
            Intrinsics.checkNotNullParameter(fileName, "fileName");
            Intrinsics.checkNotNullParameter(file, "file");
            Locale US = Locale.US;
            Intrinsics.checkNotNullExpressionValue(US, "US");
            String lowerCase = fileName.toLowerCase(US);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (StringsKt.endsWith$default(lowerCase, ".gunesbackup", false, 2, (Object) null)) {
                return TransferredFileType.BACKUP;
            }
            if (StringsKt.endsWith$default(lowerCase, ".url", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".link", false, 2, (Object) null)) {
                return TransferredFileType.URL_LINK;
            }
            if (StringsKt.endsWith$default(lowerCase, ".m3u", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".m3u8", false, 2, (Object) null)) {
                return TransferredFileType.M3U_PLAYLIST;
            }
            if (StringsKt.endsWith$default(lowerCase, ".json", false, 2, (Object) null)) {
                return TransferredFileType.JSON_PLAYLIST;
            }
            if (StringsKt.endsWith$default(lowerCase, ".apk", false, 2, (Object) null)) {
                return TransferredFileType.APK;
            }
            if (StringsKt.endsWith$default(lowerCase, ".jpg", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".jpeg", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".png", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".webp", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".gif", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".bmp", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".heic", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".svg", false, 2, (Object) null)) {
                return TransferredFileType.IMAGE;
            }
            if (StringsKt.endsWith$default(lowerCase, ".mp4", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".mkv", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".avi", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".ts", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".m4v", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".mov", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".webm", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".flv", false, 2, (Object) null)) {
                return TransferredFileType.VIDEO;
            }
            if (StringsKt.endsWith$default(lowerCase, DefaultHlsExtractorFactory.MP3_FILE_EXTENSION, false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, DefaultHlsExtractorFactory.AAC_FILE_EXTENSION, false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".wav", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".flac", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".ogg", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".m4a", false, 2, (Object) null)) {
                return TransferredFileType.AUDIO;
            }
            if (StringsKt.endsWith$default(lowerCase, ".pdf", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".doc", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".docx", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".zip", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".rar", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".txt", false, 2, (Object) null)) {
                return TransferredFileType.DOCUMENT;
            }
            try {
                if (file.exists() && file.length() < 10000000) {
                    Reader inputStreamReader = new InputStreamReader(new FileInputStream(file), Charsets.UTF_8);
                    BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                    try {
                        String strTake = StringsKt.take(TextStreamsKt.readText(bufferedReader), 1000);
                        CloseableKt.closeFinally(bufferedReader, null);
                        if (!StringsKt.contains$default((CharSequence) strTake, (CharSequence) "\"type\":\"URL\"", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) strTake, (CharSequence) "\"url\":", false, 2, (Object) null) && ((!StringsKt.startsWith$default(strTake, "http://", false, 2, (Object) null) && !StringsKt.startsWith$default(strTake, "https://", false, 2, (Object) null)) || StringsKt.contains$default((CharSequence) strTake, (CharSequence) "\n", false, 2, (Object) null))) {
                            if (!StringsKt.contains$default((CharSequence) strTake, (CharSequence) "#EXTM3U", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) strTake, (CharSequence) "#EXTINF", false, 2, (Object) null)) {
                                if (!StringsKt.contains$default((CharSequence) strTake, (CharSequence) "formatVersion", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) strTake, (CharSequence) "serviceProviders", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) strTake, (CharSequence) "vodSources", false, 2, (Object) null)) {
                                    if (StringsKt.startsWith$default(StringsKt.trim((CharSequence) strTake).toString(), "{", false, 2, (Object) null) || StringsKt.startsWith$default(StringsKt.trim((CharSequence) strTake).toString(), "[", false, 2, (Object) null)) {
                                        return TransferredFileType.JSON_PLAYLIST;
                                    }
                                }
                                return TransferredFileType.BACKUP;
                            }
                            return TransferredFileType.M3U_PLAYLIST;
                        }
                        return TransferredFileType.URL_LINK;
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(bufferedReader, th);
                            throw th2;
                        }
                    }
                }
            } catch (Exception unused) {
            }
            return TransferredFileType.UNKNOWN;
        }

        public final Object detectUrlFormat(String str, OkHttpClient okHttpClient, Continuation<? super TransferredFileType> continuation) {
            return BuildersKt.withContext(Dispatchers.getIO(), new WifiTransferManager$Companion$detectUrlFormat$2(str, okHttpClient, null), continuation);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final NsdManager getNsdManager() {
        return (NsdManager) this.nsdManager.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final NsdManager nsdManager_delegate$lambda$0(WifiTransferManager wifiTransferManager) {
        Object systemService = wifiTransferManager.context.getApplicationContext().getSystemService("servicediscovery");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.net.nsd.NsdManager");
        return (NsdManager) systemService;
    }

    public final WifiTransferListener getListener() {
        return this.listener;
    }

    public final void setListener(WifiTransferListener wifiTransferListener) {
        this.listener = wifiTransferListener;
    }

    public final String getPairingCode() {
        return this.pairingCode;
    }

    public final String generate6DigitCode() {
        return RangesKt.random(new IntRange(100, 999), Random.INSTANCE) + "-" + RangesKt.random(new IntRange(100, 999), Random.INSTANCE);
    }

    public final String getLocalIpAddress() {
        try {
            Object systemService = this.context.getApplicationContext().getSystemService("wifi");
            WifiManager wifiManager = systemService instanceof WifiManager ? (WifiManager) systemService : null;
            WifiInfo connectionInfo = wifiManager != null ? wifiManager.getConnectionInfo() : null;
            int ipAddress = connectionInfo != null ? connectionInfo.getIpAddress() : 0;
            if (ipAddress != 0) {
                StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                String str = String.format(Locale.US, "%d.%d.%d.%d", Arrays.copyOf(new Object[]{Integer.valueOf(ipAddress & 255), Integer.valueOf((ipAddress >> 8) & 255), Integer.valueOf((ipAddress >> 16) & 255), Integer.valueOf((ipAddress >> 24) & 255)}, 4));
                Intrinsics.checkNotNullExpressionValue(str, "format(...)");
                return str;
            }
            Enumeration<NetworkInterface> networkInterfaces = NetworkInterface.getNetworkInterfaces();
            while (networkInterfaces.hasMoreElements()) {
                NetworkInterface networkInterfaceNextElement = networkInterfaces.nextElement();
                if (!networkInterfaceNextElement.isLoopback() && networkInterfaceNextElement.isUp()) {
                    Enumeration<InetAddress> inetAddresses = networkInterfaceNextElement.getInetAddresses();
                    while (inetAddresses.hasMoreElements()) {
                        InetAddress inetAddressNextElement = inetAddresses.nextElement();
                        if (!inetAddressNextElement.isLoopbackAddress() && (inetAddressNextElement instanceof Inet4Address)) {
                            return ((Inet4Address) inetAddressNextElement).getHostAddress();
                        }
                    }
                }
            }
            return null;
        } catch (Exception e) {
            Log.e(TAG, "Error getting IP address", e);
        }
    }

    public final String getDeviceName() {
        String str = Build.MANUFACTURER;
        if (str == null) {
            str = "";
        }
        String str2 = Build.MODEL;
        String str3 = str2 != null ? str2 : "";
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = str3.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        Locale ROOT2 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
        String lowerCase2 = str.toLowerCase(ROOT2);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        if (StringsKt.startsWith$default(lowerCase, lowerCase2, false, 2, (Object) null)) {
            Locale ROOT3 = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
            String upperCase = str3.toUpperCase(ROOT3);
            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
            return "Güneş TV (" + upperCase + ")";
        }
        Locale ROOT4 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT4, "ROOT");
        String upperCase2 = str.toUpperCase(ROOT4);
        Intrinsics.checkNotNullExpressionValue(upperCase2, "toUpperCase(...)");
        return "Güneş TV (" + upperCase2 + " " + str3 + ")";
    }

    public final File getReceivedFilesDirectory() {
        File externalFilesDir = this.context.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
        if (externalFilesDir == null) {
            externalFilesDir = new File(this.context.getFilesDir(), "downloads");
        }
        File file = new File(externalFilesDir, RECEIVED_FOLDER_NAME);
        if (!file.exists()) {
            file.mkdirs();
        }
        try {
            File file2 = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), RECEIVED_FOLDER_NAME);
            return (file2.exists() || file2.mkdirs()) ? file2 : file;
        } catch (Exception e) {
            Log.w(TAG, "Public downloads directory not accessible, falling back to app storage", e);
            return file;
        }
    }

    public static /* synthetic */ boolean startReceiverMode$default(WifiTransferManager wifiTransferManager, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = DEFAULT_PORT;
        }
        return wifiTransferManager.startReceiverMode(i);
    }

    public final boolean startReceiverMode(int port) {
        stopAll();
        this.pairingCode = generate6DigitCode();
        acquireMulticastLock();
        try {
            int iFindOpenPort = findOpenPort(port);
            TransferHttpServer transferHttpServer = new TransferHttpServer(iFindOpenPort);
            this.nanoServer = transferHttpServer;
            transferHttpServer.start(5000, false);
            Log.d(TAG, "Server started on port " + iFindOpenPort);
            registerNsdService(iFindOpenPort);
            try {
                String string = StringsKt.trim((CharSequence) StringsKt.replace$default(this.pairingCode, "-", "", false, 4, (Object) null)).toString();
                FirebaseMessaging.getInstance().subscribeToTopic("remote_transfer_" + string);
                startCloudRelayPolling(string);
                return true;
            } catch (Exception e) {
                Log.w(TAG, "FCM remote topic subscription warning", e);
                return true;
            }
        } catch (Exception e2) {
            Log.e(TAG, "Failed to start HTTP server", e2);
            WifiTransferListener wifiTransferListener = this.listener;
            if (wifiTransferListener != null) {
                wifiTransferListener.onError("Sunucu başlatılamadı: " + e2.getLocalizedMessage());
            }
            return false;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$startCloudRelayPolling$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WifiTransferManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$startCloudRelayPolling$1", f = "WifiTransferManager.kt", i = {0, 0}, l = {333}, m = "invokeSuspend", n = {"$this$launch", "pollUrl"}, s = {"L$0", "L$1"}, v = 1)
    static final class C07551 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $cleanCode;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;
        final /* synthetic */ WifiTransferManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07551(String str, WifiTransferManager wifiTransferManager, Continuation<? super C07551> continuation) {
            super(2, continuation);
            this.$cleanCode = str;
            this.this$0 = wifiTransferManager;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C07551 c07551 = new C07551(this.$cleanCode, this.this$0, continuation);
            c07551.L$0 = obj;
            return c07551;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07551) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:15:0x0053 A[Catch: Exception -> 0x0027, TRY_ENTER, TryCatch #4 {Exception -> 0x0027, blocks: (B:6:0x0023, B:18:0x0065, B:20:0x008a, B:22:0x0090, B:24:0x0096, B:26:0x009b, B:29:0x00a3, B:31:0x00ab, B:15:0x0053), top: B:75:0x0023 }] */
        /* JADX WARN: Code duplicated, block: B:17:0x0064 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:20:0x008a A[Catch: Exception -> 0x0027, TryCatch #4 {Exception -> 0x0027, blocks: (B:6:0x0023, B:18:0x0065, B:20:0x008a, B:22:0x0090, B:24:0x0096, B:26:0x009b, B:29:0x00a3, B:31:0x00ab, B:15:0x0053), top: B:75:0x0023 }] */
        /* JADX WARN: Code duplicated, block: B:21:0x008f  */
        /* JADX WARN: Code duplicated, block: B:24:0x0096 A[Catch: Exception -> 0x0027, TryCatch #4 {Exception -> 0x0027, blocks: (B:6:0x0023, B:18:0x0065, B:20:0x008a, B:22:0x0090, B:24:0x0096, B:26:0x009b, B:29:0x00a3, B:31:0x00ab, B:15:0x0053), top: B:75:0x0023 }] */
        /* JADX WARN: Code duplicated, block: B:60:0x020e  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:16:0x0062 -> B:18:0x0065). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r30) {
            /*
                Method dump skipped, instruction units count: 558
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.WifiTransferManager.C07551.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$startCloudRelayPolling$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$startCloudRelayPolling$1$3", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $fileName;
            final /* synthetic */ TransferredFileType $fileType;
            final /* synthetic */ File $targetFile;
            int label;
            final /* synthetic */ WifiTransferManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(WifiTransferManager wifiTransferManager, String str, File file, TransferredFileType transferredFileType, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferManager;
                this.$fileName = str;
                this.$targetFile = file;
                this.$fileType = transferredFileType;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, this.$fileName, this.$targetFile, this.$fileType, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    Toast.makeText(this.this$0.context, "🌐 Uzaktan gönderilen '" + this.$fileName + "' indirildi!", 0).show();
                    WifiTransferListener listener = this.this$0.getListener();
                    if (listener != null) {
                        File file = this.$targetFile;
                        TransferredFileType transferredFileType = this.$fileType;
                        String str = this.$fileName;
                        Intrinsics.checkNotNull(str);
                        listener.onTransferCompleted(file, transferredFileType, str);
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$startCloudRelayPolling$1$4, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$startCloudRelayPolling$1$4", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $fileName;
            final /* synthetic */ File $targetFile;
            int label;
            final /* synthetic */ WifiTransferManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass4(WifiTransferManager wifiTransferManager, String str, File file, Continuation<? super AnonymousClass4> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferManager;
                this.$fileName = str;
                this.$targetFile = file;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass4(this.this$0, this.$fileName, this.$targetFile, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    Toast.makeText(this.this$0.context, "🌐 Uzaktan '" + this.$fileName + "' linki ulaştı!", 0).show();
                    WifiTransferListener listener = this.this$0.getListener();
                    if (listener != null) {
                        File file = this.$targetFile;
                        TransferredFileType transferredFileType = TransferredFileType.URL_LINK;
                        String str = this.$fileName;
                        Intrinsics.checkNotNull(str);
                        listener.onTransferCompleted(file, transferredFileType, str);
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    private final void startCloudRelayPolling(String cleanCode) {
        Job job = this.cloudPollingJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.cloudPollingJob = BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getIO(), null, new C07551(cleanCode, this, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$downloadAndImportRemoteFile$1, reason: invalid class name */
    /* JADX INFO: compiled from: WifiTransferManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$downloadAndImportRemoteFile$1", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $fileName;
        final /* synthetic */ String $fileUrl;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(String str, String str2, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$fileName = str;
            this.$fileUrl = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return WifiTransferManager.this.new AnonymousClass1(this.$fileName, this.$fileUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            try {
                File file = new File(WifiTransferManager.this.getReceivedFilesDirectory(), this.$fileName);
                Response responseExecute = WifiTransferManager.this.httpClient.newCall(new Request.Builder().url(this.$fileUrl).header("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36").get().build()).execute();
                if (responseExecute.getIsSuccessful() && responseExecute.body() != null) {
                    FileOutputStream fileOutputStream = new FileOutputStream(file);
                    try {
                        ResponseBody responseBodyBody = responseExecute.body();
                        Intrinsics.checkNotNull(responseBodyBody);
                        ByteStreamsKt.copyTo$default(responseBodyBody.byteStream(), fileOutputStream, 0, 2, null);
                        CloseableKt.closeFinally(fileOutputStream, null);
                        BuildersKt__Builders_commonKt.launch$default(WifiTransferManager.this.scope, Dispatchers.getMain(), null, new AnonymousClass2(WifiTransferManager.this, this.$fileName, file, WifiTransferManager.INSTANCE.detectFileType(this.$fileName, file), null), 2, null);
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(fileOutputStream, th);
                            throw th2;
                        }
                    }
                } else {
                    Boxing.boxInt(Log.e(WifiTransferManager.TAG, "Failed to download remote file. HTTP code: " + responseExecute.code()));
                }
            } catch (Exception e) {
                Boxing.boxInt(Log.e(WifiTransferManager.TAG, "Error downloading remote payload file: " + e.getLocalizedMessage()));
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$downloadAndImportRemoteFile$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$downloadAndImportRemoteFile$1$2", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $fileName;
            final /* synthetic */ TransferredFileType $fileType;
            final /* synthetic */ File $targetFile;
            int label;
            final /* synthetic */ WifiTransferManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(WifiTransferManager wifiTransferManager, String str, File file, TransferredFileType transferredFileType, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferManager;
                this.$fileName = str;
                this.$targetFile = file;
                this.$fileType = transferredFileType;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$fileName, this.$targetFile, this.$fileType, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    Toast.makeText(this.this$0.context, "🌐 Uzaktan gönderilen '" + this.$fileName + "' indirildi!", 0).show();
                    WifiTransferListener listener = this.this$0.getListener();
                    if (listener != null) {
                        listener.onTransferCompleted(this.$targetFile, this.$fileType, this.$fileName);
                    }
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void downloadAndImportRemoteFile(String fileUrl, String fileName, String senderName) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getIO(), null, new AnonymousClass1(fileName, fileUrl, null), 2, null);
    }

    private final int findOpenPort(int startPort) {
        for (int i = startPort; i < startPort + 50; i++) {
            try {
                ServerSocket serverSocket = new ServerSocket(i);
                try {
                    continue;
                    CloseableKt.closeFinally(serverSocket, null);
                    return i;
                } catch (Throwable th) {
                    try {
                        continue;
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(serverSocket, th);
                        throw th2;
                    }
                }
            } catch (Exception unused) {
            }
        }
        return startPort;
    }

    private final void registerNsdService(int port) {
        NsdServiceInfo nsdServiceInfo = new NsdServiceInfo();
        nsdServiceInfo.setServiceName(getDeviceName());
        nsdServiceInfo.setServiceType(SERVICE_TYPE);
        nsdServiceInfo.setPort(port);
        this.registrationListener = new NsdManager.RegistrationListener() { // from class: com.gunes.tv.WifiTransferManager.registerNsdService.1
            @Override // android.net.nsd.NsdManager.RegistrationListener
            public void onServiceRegistered(NsdServiceInfo NsdServiceInfo) {
                Intrinsics.checkNotNullParameter(NsdServiceInfo, "NsdServiceInfo");
                Log.d(WifiTransferManager.TAG, "NSD Service registered: " + NsdServiceInfo.getServiceName());
            }

            @Override // android.net.nsd.NsdManager.RegistrationListener
            public void onRegistrationFailed(NsdServiceInfo arg0, int arg1) {
                Intrinsics.checkNotNullParameter(arg0, "arg0");
                Log.e(WifiTransferManager.TAG, "NSD Registration failed: " + arg1);
            }

            @Override // android.net.nsd.NsdManager.RegistrationListener
            public void onServiceUnregistered(NsdServiceInfo arg0) {
                Intrinsics.checkNotNullParameter(arg0, "arg0");
                Log.d(WifiTransferManager.TAG, "NSD Service unregistered");
            }

            @Override // android.net.nsd.NsdManager.RegistrationListener
            public void onUnregistrationFailed(NsdServiceInfo arg0, int arg1) {
                Intrinsics.checkNotNullParameter(arg0, "arg0");
                Log.e(WifiTransferManager.TAG, "NSD Unregistration failed: " + arg1);
            }
        };
        try {
            getNsdManager().registerService(nsdServiceInfo, 1, this.registrationListener);
        } catch (Exception e) {
            Log.e(TAG, "NSD registerService exception", e);
        }
    }

    public final void startSenderDiscovery() {
        stopAll();
        this.discoveredDevicesMap.clear();
        acquireMulticastLock();
        this.discoveryListener = new NsdManager.DiscoveryListener() { // from class: com.gunes.tv.WifiTransferManager.startSenderDiscovery.1
            @Override // android.net.nsd.NsdManager.DiscoveryListener
            public void onDiscoveryStarted(String regType) {
                Intrinsics.checkNotNullParameter(regType, "regType");
                Log.d(WifiTransferManager.TAG, "Service discovery started");
            }

            @Override // android.net.nsd.NsdManager.DiscoveryListener
            public void onServiceFound(NsdServiceInfo service) {
                Intrinsics.checkNotNullParameter(service, "service");
                Log.d(WifiTransferManager.TAG, "Service found: " + service.getServiceName());
                String serviceType = service.getServiceType();
                Intrinsics.checkNotNullExpressionValue(serviceType, "getServiceType(...)");
                if (StringsKt.contains$default((CharSequence) serviceType, (CharSequence) StringsKt.dropLast(WifiTransferManager.SERVICE_TYPE, 1), false, 2, (Object) null)) {
                    try {
                        NsdManager nsdManager = WifiTransferManager.this.getNsdManager();
                        final WifiTransferManager wifiTransferManager = WifiTransferManager.this;
                        nsdManager.resolveService(service, new NsdManager.ResolveListener() { // from class: com.gunes.tv.WifiTransferManager$startSenderDiscovery$1$onServiceFound$1
                            @Override // android.net.nsd.NsdManager.ResolveListener
                            public void onResolveFailed(NsdServiceInfo serviceInfo, int errorCode) {
                                Intrinsics.checkNotNullParameter(serviceInfo, "serviceInfo");
                                Log.e("WifiTransferManager", "Resolve failed: " + errorCode);
                            }

                            @Override // android.net.nsd.NsdManager.ResolveListener
                            public void onServiceResolved(NsdServiceInfo serviceInfo) {
                                String hostAddress;
                                Intrinsics.checkNotNullParameter(serviceInfo, "serviceInfo");
                                InetAddress host = serviceInfo.getHost();
                                if (host == null || (hostAddress = host.getHostAddress()) == null) {
                                    return;
                                }
                                int port = serviceInfo.getPort();
                                String serviceName = serviceInfo.getServiceName();
                                String localIpAddress = wifiTransferManager.getLocalIpAddress();
                                String deviceName = wifiTransferManager.getDeviceName();
                                if (Intrinsics.areEqual(hostAddress, localIpAddress) || Intrinsics.areEqual(hostAddress, "127.0.0.1") || StringsKt.equals(serviceName, deviceName, true)) {
                                    Log.d("WifiTransferManager", "Ignoring self device in discovery: " + serviceName + " (" + hostAddress + ")");
                                    return;
                                }
                                Intrinsics.checkNotNull(serviceName);
                                DiscoveredDevice discoveredDevice = new DiscoveredDevice(serviceName, hostAddress, port, true);
                                wifiTransferManager.discoveredDevicesMap.put(hostAddress, discoveredDevice);
                                BuildersKt__Builders_commonKt.launch$default(wifiTransferManager.scope, Dispatchers.getMain(), null, new WifiTransferManager$startSenderDiscovery$1$onServiceFound$1$onServiceResolved$1(wifiTransferManager, discoveredDevice, null), 2, null);
                            }
                        });
                    } catch (Exception e) {
                        Log.e(WifiTransferManager.TAG, "Error resolving NSD service", e);
                    }
                }
            }

            @Override // android.net.nsd.NsdManager.DiscoveryListener
            public void onServiceLost(NsdServiceInfo service) {
                DiscoveredDevice discoveredDevice;
                Intrinsics.checkNotNullParameter(service, "service");
                Log.d(WifiTransferManager.TAG, "Service lost: " + service.getServiceName());
                InetAddress host = service.getHost();
                String hostAddress = host != null ? host.getHostAddress() : null;
                if (hostAddress == null || !WifiTransferManager.this.discoveredDevicesMap.containsKey(hostAddress) || (discoveredDevice = (DiscoveredDevice) WifiTransferManager.this.discoveredDevicesMap.remove(hostAddress)) == null) {
                    return;
                }
                BuildersKt__Builders_commonKt.launch$default(WifiTransferManager.this.scope, Dispatchers.getMain(), null, new WifiTransferManager$startSenderDiscovery$1$onServiceLost$1(WifiTransferManager.this, discoveredDevice, null), 2, null);
            }

            @Override // android.net.nsd.NsdManager.DiscoveryListener
            public void onDiscoveryStopped(String serviceType) {
                Intrinsics.checkNotNullParameter(serviceType, "serviceType");
                Log.d(WifiTransferManager.TAG, "Discovery stopped: " + serviceType);
            }

            @Override // android.net.nsd.NsdManager.DiscoveryListener
            public void onStartDiscoveryFailed(String serviceType, int errorCode) {
                Intrinsics.checkNotNullParameter(serviceType, "serviceType");
                Log.e(WifiTransferManager.TAG, "Discovery failed: Error code:" + errorCode);
                WifiTransferManager.this.getNsdManager().stopServiceDiscovery(this);
            }

            @Override // android.net.nsd.NsdManager.DiscoveryListener
            public void onStopDiscoveryFailed(String serviceType, int errorCode) {
                Intrinsics.checkNotNullParameter(serviceType, "serviceType");
                Log.e(WifiTransferManager.TAG, "Stop Discovery failed: Error code:" + errorCode);
            }
        };
        try {
            getNsdManager().discoverServices(SERVICE_TYPE, 1, this.discoveryListener);
        } catch (Exception e) {
            Log.e(TAG, "NSD discoverServices exception", e);
        }
    }

    public static /* synthetic */ void sendFileToDevice$default(WifiTransferManager wifiTransferManager, String str, int i, File file, String str2, String str3, int i2, Object obj) {
        if ((i2 & 8) != 0) {
            str2 = null;
        }
        if ((i2 & 16) != 0) {
            str3 = null;
        }
        wifiTransferManager.sendFileToDevice(str, i, file, str2, str3);
    }

    /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$sendFileToDevice$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WifiTransferManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$sendFileToDevice$1", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07531 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $customFileName;
        final /* synthetic */ File $file;
        final /* synthetic */ String $pairingCodeInput;
        final /* synthetic */ String $targetIp;
        final /* synthetic */ int $targetPort;
        int label;
        final /* synthetic */ WifiTransferManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07531(String str, File file, WifiTransferManager wifiTransferManager, String str2, String str3, int i, Continuation<? super C07531> continuation) {
            super(2, continuation);
            this.$customFileName = str;
            this.$file = file;
            this.this$0 = wifiTransferManager;
            this.$pairingCodeInput = str2;
            this.$targetIp = str3;
            this.$targetPort = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07531(this.$customFileName, this.$file, this.this$0, this.$pairingCodeInput, this.$targetIp, this.$targetPort, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07531) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String str;
            String message;
            String strOptString;
            String strString;
            Integer intOrNull;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            String name = this.$customFileName;
            if (name == null) {
                name = this.$file.getName();
            }
            final String str2 = name;
            final long length = this.$file.length();
            String deviceName = this.this$0.getDeviceName();
            int i = 1;
            String str3 = null;
            Object[] objArr = 0;
            try {
                final File file = this.$file;
                final WifiTransferManager wifiTransferManager = this.this$0;
                RequestBody requestBody = new RequestBody() { // from class: com.gunes.tv.WifiTransferManager$sendFileToDevice$1$requestBody$1
                    @Override // okhttp3.RequestBody
                    /* JADX INFO: renamed from: contentType */
                    public MediaType getContentType() {
                        return MediaType.INSTANCE.parse("application/octet-stream");
                    }

                    @Override // okhttp3.RequestBody
                    /* JADX INFO: renamed from: contentLength, reason: from getter */
                    public long get$totalLength() {
                        return length;
                    }

                    @Override // okhttp3.RequestBody
                    public void writeTo(BufferedSink sink) throws IOException {
                        BufferedSink sink2 = sink;
                        Intrinsics.checkNotNullParameter(sink2, "sink");
                        FileInputStream fileInputStream = new FileInputStream(file);
                        WifiTransferManager wifiTransferManager2 = wifiTransferManager;
                        String str4 = str2;
                        long j = length;
                        try {
                            FileInputStream fileInputStream2 = fileInputStream;
                            byte[] bArr = new byte[8192];
                            Ref.LongRef longRef = new Ref.LongRef();
                            long jCurrentTimeMillis = System.currentTimeMillis();
                            long j2 = 0;
                            while (true) {
                                int i2 = fileInputStream2.read(bArr);
                                if (i2 != -1) {
                                    sink2.write(bArr, 0, i2);
                                    longRef.element += (long) i2;
                                    long jCurrentTimeMillis2 = System.currentTimeMillis();
                                    long j3 = jCurrentTimeMillis2 - jCurrentTimeMillis;
                                    if (j3 >= 200) {
                                        double d = j3 / 1000.0d;
                                        long j4 = d > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE ? (long) ((longRef.element - j2) / d) : 0L;
                                        long j5 = longRef.element;
                                        BuildersKt__Builders_commonKt.launch$default(wifiTransferManager2.scope, Dispatchers.getMain(), null, new WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2(wifiTransferManager2, str4, longRef, j, j4, null), 2, null);
                                        jCurrentTimeMillis = jCurrentTimeMillis2;
                                        j2 = j5;
                                    }
                                    sink2 = sink;
                                } else {
                                    Unit unit = Unit.INSTANCE;
                                    CloseableKt.closeFinally(fileInputStream, null);
                                    return;
                                }
                            }
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                CloseableKt.closeFinally(fileInputStream, th);
                                throw th2;
                            }
                        }
                    }
                };
                MultipartBody.Builder builderAddFormDataPart = new MultipartBody.Builder(str3, i, objArr == true ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("senderName", deviceName);
                String str4 = this.$pairingCodeInput;
                String str5 = "";
                if (str4 == null) {
                    str4 = "";
                }
                MultipartBody multipartBodyBuild = builderAddFormDataPart.addFormDataPart("pairingCode", str4).addFormDataPart("file", str2, requestBody).build();
                String string = StringsKt.trim((CharSequence) StringsKt.removePrefix(StringsKt.removePrefix(this.$targetIp, (CharSequence) "http://"), (CharSequence) "https://")).toString();
                int iIntValue = this.$targetPort;
                if (StringsKt.contains$default((CharSequence) string, (CharSequence) ":", false, 2, (Object) null)) {
                    List listSplit$default = StringsKt.split$default((CharSequence) string, new String[]{":"}, false, 0, 6, (Object) null);
                    String string2 = StringsKt.trim((CharSequence) listSplit$default.get(0)).toString();
                    String str6 = (String) CollectionsKt.getOrNull(listSplit$default, 1);
                    iIntValue = (str6 == null || (intOrNull = StringsKt.toIntOrNull(str6)) == null) ? this.$targetPort : intOrNull.intValue();
                    string = string2;
                }
                Response responseExecute = this.this$0.httpClient.newCall(new Request.Builder().url("http://" + string + ":" + iIntValue + "/api/upload").post(multipartBodyBuild).build()).execute();
                ResponseBody responseBodyBody = responseExecute.body();
                if (responseBodyBody != null && (strString = responseBodyBody.string()) != null) {
                    str5 = strString;
                }
                if (responseExecute.getIsSuccessful()) {
                    BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new C01911(this.this$0, str2, null), 2, null);
                } else {
                    try {
                        strOptString = new JSONObject(str5).optString("error", "Gönderim reddedildi veya hata oluştu");
                    } catch (Exception unused) {
                        strOptString = "Sunucu Hatası: " + responseExecute.code();
                    }
                    BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass2(this.this$0, strOptString, null), 2, null);
                }
            } catch (Exception e) {
                Log.e(WifiTransferManager.TAG, "Error sending file", e);
                if ((e instanceof ConnectException) || ((message = e.getMessage()) != null && StringsKt.contains((CharSequence) message, (CharSequence) "ECONNREFUSED", true))) {
                    str = "Alıcı cihaza bağlanılamadı. Lütfen alıcı cihazda Transfer Merkezinin 'AL (Alıcı Modu)' açık olduğundan emin olun veya aşağıdaki 6 Haneli Kod alanını kullanın.";
                } else {
                    str = "Dosya gönderilemedi: " + e.getLocalizedMessage();
                }
                BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass3(this.this$0, str, null), 2, null);
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$sendFileToDevice$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: WifiTransferManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$sendFileToDevice$1$1", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01911 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $fileNameToSend;
            int label;
            final /* synthetic */ WifiTransferManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01911(WifiTransferManager wifiTransferManager, String str, Continuation<? super C01911> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferManager;
                this.$fileNameToSend = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01911(this.this$0, this.$fileNameToSend, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01911) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                WifiTransferListener listener = this.this$0.getListener();
                if (listener != null) {
                    String str = this.$fileNameToSend;
                    Intrinsics.checkNotNull(str);
                    listener.onSendCompleted(str);
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$sendFileToDevice$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$sendFileToDevice$1$2", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $errorMsg;
            int label;
            final /* synthetic */ WifiTransferManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(WifiTransferManager wifiTransferManager, String str, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferManager;
                this.$errorMsg = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$errorMsg, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                WifiTransferListener listener = this.this$0.getListener();
                if (listener != null) {
                    String str = this.$errorMsg;
                    Intrinsics.checkNotNull(str);
                    listener.onError(str);
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$sendFileToDevice$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$sendFileToDevice$1$3", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $userMsg;
            int label;
            final /* synthetic */ WifiTransferManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(WifiTransferManager wifiTransferManager, String str, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferManager;
                this.$userMsg = str;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, this.$userMsg, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                WifiTransferListener listener = this.this$0.getListener();
                if (listener != null) {
                    listener.onError(this.$userMsg);
                }
                return Unit.INSTANCE;
            }
        }
    }

    public final void sendFileToDevice(String targetIp, int targetPort, File file, String customFileName, String pairingCodeInput) {
        Intrinsics.checkNotNullParameter(targetIp, "targetIp");
        Intrinsics.checkNotNullParameter(file, "file");
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getIO(), null, new C07531(customFileName, file, this, pairingCodeInput, targetIp, targetPort, null), 2, null);
    }

    public static /* synthetic */ void sendRemoteFileWithCode$default(WifiTransferManager wifiTransferManager, String str, File file, String str2, String str3, int i, Object obj) {
        if ((i & 4) != 0) {
            str2 = null;
        }
        if ((i & 8) != 0) {
            str3 = "gofile";
        }
        wifiTransferManager.sendRemoteFileWithCode(str, file, str2, str3);
    }

    public final void sendRemoteFileWithCode(String rawCode, File file, String customFileName, String chosenServer) {
        Intrinsics.checkNotNullParameter(rawCode, "rawCode");
        Intrinsics.checkNotNullParameter(file, "file");
        Intrinsics.checkNotNullParameter(chosenServer, "chosenServer");
        String string = StringsKt.trim((CharSequence) StringsKt.replace$default(rawCode, "-", "", false, 4, (Object) null)).toString();
        if (string.length() == 6) {
            BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getIO(), null, new C07541(customFileName, file, this, chosenServer, string, null), 2, null);
            return;
        }
        WifiTransferListener wifiTransferListener = this.listener;
        if (wifiTransferListener != null) {
            wifiTransferListener.onError("Geçersiz 6 haneli kod! Kod 6 rakamdan oluşmalıdır.");
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: WifiTransferManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C07541 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $chosenServer;
        final /* synthetic */ String $cleanCode;
        final /* synthetic */ String $customFileName;
        final /* synthetic */ File $file;
        int label;
        final /* synthetic */ WifiTransferManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07541(String str, File file, WifiTransferManager wifiTransferManager, String str2, String str3, Continuation<? super C07541> continuation) {
            super(2, continuation);
            this.$customFileName = str;
            this.$file = file;
            this.this$0 = wifiTransferManager;
            this.$chosenServer = str2;
            this.$cleanCode = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C07541(this.$customFileName, this.$file, this.this$0, this.$chosenServer, this.$cleanCode, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07541) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:100:0x036b  */
        /* JADX WARN: Code duplicated, block: B:103:0x0378 A[Catch: Exception -> 0x04b6, TryCatch #4 {Exception -> 0x04b6, blocks: (B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:148:0x0181, outer: #5 }] */
        /* JADX WARN: Code duplicated, block: B:109:0x039c  */
        /* JADX WARN: Code duplicated, block: B:112:0x03de A[Catch: Exception -> 0x04e4, TryCatch #5 {Exception -> 0x04e4, blocks: (B:29:0x00c4, B:32:0x00cb, B:35:0x00d2, B:37:0x00d9, B:44:0x00e6, B:45:0x00eb, B:110:0x03a0, B:112:0x03de, B:113:0x03e3, B:115:0x0453, B:116:0x048b, B:117:0x04a5, B:46:0x00ef, B:48:0x00fc, B:49:0x0135, B:58:0x015d, B:107:0x0393, B:118:0x04a6, B:119:0x04ad, B:123:0x04b7, B:54:0x0151, B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:149:0x00c4, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:115:0x0453 A[Catch: Exception -> 0x04e4, TryCatch #5 {Exception -> 0x04e4, blocks: (B:29:0x00c4, B:32:0x00cb, B:35:0x00d2, B:37:0x00d9, B:44:0x00e6, B:45:0x00eb, B:110:0x03a0, B:112:0x03de, B:113:0x03e3, B:115:0x0453, B:116:0x048b, B:117:0x04a5, B:46:0x00ef, B:48:0x00fc, B:49:0x0135, B:58:0x015d, B:107:0x0393, B:118:0x04a6, B:119:0x04ad, B:123:0x04b7, B:54:0x0151, B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:149:0x00c4, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:116:0x048b A[Catch: Exception -> 0x04e4, TryCatch #5 {Exception -> 0x04e4, blocks: (B:29:0x00c4, B:32:0x00cb, B:35:0x00d2, B:37:0x00d9, B:44:0x00e6, B:45:0x00eb, B:110:0x03a0, B:112:0x03de, B:113:0x03e3, B:115:0x0453, B:116:0x048b, B:117:0x04a5, B:46:0x00ef, B:48:0x00fc, B:49:0x0135, B:58:0x015d, B:107:0x0393, B:118:0x04a6, B:119:0x04ad, B:123:0x04b7, B:54:0x0151, B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:149:0x00c4, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:118:0x04a6 A[Catch: Exception -> 0x04e4, TryCatch #5 {Exception -> 0x04e4, blocks: (B:29:0x00c4, B:32:0x00cb, B:35:0x00d2, B:37:0x00d9, B:44:0x00e6, B:45:0x00eb, B:110:0x03a0, B:112:0x03de, B:113:0x03e3, B:115:0x0453, B:116:0x048b, B:117:0x04a5, B:46:0x00ef, B:48:0x00fc, B:49:0x0135, B:58:0x015d, B:107:0x0393, B:118:0x04a6, B:119:0x04ad, B:123:0x04b7, B:54:0x0151, B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:149:0x00c4, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:32:0x00cb A[Catch: Exception -> 0x04e4, TRY_ENTER, TryCatch #5 {Exception -> 0x04e4, blocks: (B:29:0x00c4, B:32:0x00cb, B:35:0x00d2, B:37:0x00d9, B:44:0x00e6, B:45:0x00eb, B:110:0x03a0, B:112:0x03de, B:113:0x03e3, B:115:0x0453, B:116:0x048b, B:117:0x04a5, B:46:0x00ef, B:48:0x00fc, B:49:0x0135, B:58:0x015d, B:107:0x0393, B:118:0x04a6, B:119:0x04ad, B:123:0x04b7, B:54:0x0151, B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:149:0x00c4, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:46:0x00ef A[Catch: Exception -> 0x04e4, TryCatch #5 {Exception -> 0x04e4, blocks: (B:29:0x00c4, B:32:0x00cb, B:35:0x00d2, B:37:0x00d9, B:44:0x00e6, B:45:0x00eb, B:110:0x03a0, B:112:0x03de, B:113:0x03e3, B:115:0x0453, B:116:0x048b, B:117:0x04a5, B:46:0x00ef, B:48:0x00fc, B:49:0x0135, B:58:0x015d, B:107:0x0393, B:118:0x04a6, B:119:0x04ad, B:123:0x04b7, B:54:0x0151, B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:149:0x00c4, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:48:0x00fc A[Catch: Exception -> 0x04e4, TryCatch #5 {Exception -> 0x04e4, blocks: (B:29:0x00c4, B:32:0x00cb, B:35:0x00d2, B:37:0x00d9, B:44:0x00e6, B:45:0x00eb, B:110:0x03a0, B:112:0x03de, B:113:0x03e3, B:115:0x0453, B:116:0x048b, B:117:0x04a5, B:46:0x00ef, B:48:0x00fc, B:49:0x0135, B:58:0x015d, B:107:0x0393, B:118:0x04a6, B:119:0x04ad, B:123:0x04b7, B:54:0x0151, B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:149:0x00c4, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:49:0x0135 A[Catch: Exception -> 0x04e4, TRY_LEAVE, TryCatch #5 {Exception -> 0x04e4, blocks: (B:29:0x00c4, B:32:0x00cb, B:35:0x00d2, B:37:0x00d9, B:44:0x00e6, B:45:0x00eb, B:110:0x03a0, B:112:0x03de, B:113:0x03e3, B:115:0x0453, B:116:0x048b, B:117:0x04a5, B:46:0x00ef, B:48:0x00fc, B:49:0x0135, B:58:0x015d, B:107:0x0393, B:118:0x04a6, B:119:0x04ad, B:123:0x04b7, B:54:0x0151, B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:149:0x00c4, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:52:0x014c  */
        /* JADX WARN: Code duplicated, block: B:54:0x0151 A[Catch: Exception -> 0x04e4, TryCatch #5 {Exception -> 0x04e4, blocks: (B:29:0x00c4, B:32:0x00cb, B:35:0x00d2, B:37:0x00d9, B:44:0x00e6, B:45:0x00eb, B:110:0x03a0, B:112:0x03de, B:113:0x03e3, B:115:0x0453, B:116:0x048b, B:117:0x04a5, B:46:0x00ef, B:48:0x00fc, B:49:0x0135, B:58:0x015d, B:107:0x0393, B:118:0x04a6, B:119:0x04ad, B:123:0x04b7, B:54:0x0151, B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:149:0x00c4, inners: #4 }] */
        /* JADX WARN: Code duplicated, block: B:56:0x0157  */
        /* JADX WARN: Code duplicated, block: B:57:0x015a  */
        /* JADX WARN: Code duplicated, block: B:61:0x0195 A[Catch: Exception -> 0x04b6, TryCatch #4 {Exception -> 0x04b6, blocks: (B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:148:0x0181, outer: #5 }] */
        /* JADX WARN: Code duplicated, block: B:63:0x01ef A[Catch: Exception -> 0x04b6, TryCatch #4 {Exception -> 0x04b6, blocks: (B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:148:0x0181, outer: #5 }] */
        /* JADX WARN: Code duplicated, block: B:67:0x0201  */
        /* JADX WARN: Code duplicated, block: B:70:0x0209 A[Catch: Exception -> 0x04b6, TryCatch #4 {Exception -> 0x04b6, blocks: (B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:148:0x0181, outer: #5 }] */
        /* JADX WARN: Code duplicated, block: B:75:0x022d A[Catch: Exception -> 0x04b6, TRY_LEAVE, TryCatch #4 {Exception -> 0x04b6, blocks: (B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:148:0x0181, outer: #5 }] */
        /* JADX WARN: Code duplicated, block: B:78:0x023c A[Catch: Exception -> 0x04b6, TRY_ENTER, TryCatch #4 {Exception -> 0x04b6, blocks: (B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:148:0x0181, outer: #5 }] */
        /* JADX WARN: Code duplicated, block: B:80:0x0282 A[Catch: Exception -> 0x04b6, TryCatch #4 {Exception -> 0x04b6, blocks: (B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:148:0x0181, outer: #5 }] */
        /* JADX WARN: Code duplicated, block: B:82:0x0288  */
        /* JADX WARN: Code duplicated, block: B:85:0x0295 A[Catch: Exception -> 0x04b6, TryCatch #4 {Exception -> 0x04b6, blocks: (B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:148:0x0181, outer: #5 }] */
        /* JADX WARN: Code duplicated, block: B:91:0x02ca A[Catch: Exception -> 0x04b6, TryCatch #4 {Exception -> 0x04b6, blocks: (B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:148:0x0181, outer: #5 }] */
        /* JADX WARN: Code duplicated, block: B:93:0x02ef A[Catch: Exception -> 0x04b6, TryCatch #4 {Exception -> 0x04b6, blocks: (B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:148:0x0181, outer: #5 }] */
        /* JADX WARN: Code duplicated, block: B:95:0x02f5  */
        /* JADX WARN: Code duplicated, block: B:98:0x0365 A[Catch: Exception -> 0x04b6, TryCatch #4 {Exception -> 0x04b6, blocks: (B:59:0x0181, B:61:0x0195, B:63:0x01ef, B:65:0x01f5, B:68:0x0203, B:70:0x0209, B:73:0x0217, B:74:0x022c, B:75:0x022d, B:78:0x023c, B:80:0x0282, B:83:0x028a, B:85:0x0295, B:87:0x02a2, B:89:0x02c2, B:90:0x02c9, B:91:0x02ca, B:93:0x02ef, B:96:0x02f7, B:98:0x0365, B:101:0x036d, B:103:0x0378, B:105:0x0384, B:120:0x04ae, B:121:0x04b5), top: B:148:0x0181, outer: #5 }] */
        /* JADX WARN: Instruction removed from duplicated block: B:116:0x048b, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r11v1, types: [T] */
        /* JADX WARN: Type inference failed for: r11v28 */
        /* JADX WARN: Type inference failed for: r11v29 */
        /* JADX WARN: Type inference failed for: r4v57 */
        /* JADX WARN: Type inference failed for: r4v58 */
        /* JADX WARN: Type inference failed for: r4v59, types: [T] */
        /* JADX WARN: Type inference failed for: r4v61, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r4v66 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String str;
            String str2;
            String str3;
            String strOptString;
            String strOptString2;
            String str4;
            String str5;
            String lowerCase;
            String str6;
            WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1 wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1;
            String lowerCase2;
            ResponseBody responseBodyBody;
            String strString;
            Response responseExecute;
            ResponseBody responseBodyBody2;
            String strString2;
            String string;
            Response responseExecute2;
            ResponseBody responseBodyBody3;
            String strString3;
            String str7;
            Response responseExecute3;
            ResponseBody responseBodyBody4;
            String string2;
            String strString4;
            JSONObject jSONObject;
            Response responseExecute4;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            try {
                Ref.ObjectRef objectRef = new Ref.ObjectRef();
                String str8 = this.$customFileName;
                ?? name = str8;
                if (str8 == null) {
                    name = this.$file.getName();
                }
                objectRef.element = name;
                BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new C01921(this.this$0, objectRef, this.$file.length(), null), 2, null);
                try {
                    if (!(Intrinsics.areEqual(this.$file.getName(), "playlist_link.url") || Intrinsics.areEqual(FilesKt.getExtension(this.$file), ImagesContract.URL))) {
                        str2 = WifiTransferManager.TAG;
                        str3 = "FILE";
                    } else {
                        try {
                            String string3 = StringsKt.trim((CharSequence) FilesKt.readText(this.$file, Charsets.UTF_8)).toString();
                            str2 = WifiTransferManager.TAG;
                            str3 = "FILE";
                            try {
                                if (StringsKt.startsWith$default(string3, "{", false, 2, (Object) null)) {
                                    JSONObject jSONObject2 = new JSONObject(string3);
                                    strOptString = jSONObject2.optString(ImagesContract.URL);
                                    try {
                                        strOptString2 = jSONObject2.optString("listName");
                                    } catch (Exception unused) {
                                        strOptString2 = null;
                                    }
                                }
                            } catch (Exception unused2) {
                                strOptString = null;
                                strOptString2 = null;
                                str4 = strOptString;
                                str5 = "";
                                if (str4 == null) {
                                    if (this.$file.length() <= 10485760) {
                                        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass4(this.this$0, null), 2, null);
                                        String strEncodeToString = Base64.encodeToString(FilesKt.readBytes(this.$file), 2);
                                        Intrinsics.checkNotNullExpressionValue(strEncodeToString, "encodeToString(...)");
                                        strOptString = "";
                                        str7 = str3;
                                        str5 = strEncodeToString;
                                    } else {
                                        String str9 = this.$chosenServer;
                                        Locale US = Locale.US;
                                        Intrinsics.checkNotNullExpressionValue(US, "US");
                                        lowerCase = str9.toLowerCase(US);
                                        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                        if (Intrinsics.areEqual(lowerCase, "litterbox")) {
                                            str6 = "Litterbox";
                                        } else if (Intrinsics.areEqual(lowerCase, "tmpfiles")) {
                                            str6 = "Tmpfiles";
                                        } else {
                                            str6 = "Gofile";
                                        }
                                        String str10 = str6;
                                        wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1 = new WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1(RequestBody.INSTANCE.create(this.$file, MediaType.INSTANCE.parse("application/octet-stream")), new Ref.LongRef(), System.currentTimeMillis(), this.this$0, str10);
                                        try {
                                            String str11 = this.$chosenServer;
                                            Locale US2 = Locale.US;
                                            Intrinsics.checkNotNullExpressionValue(US2, "US");
                                            lowerCase2 = str11.toLowerCase(US2);
                                            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                            if (Intrinsics.areEqual(lowerCase2, "litterbox")) {
                                                responseExecute3 = this.this$0.httpClient.newCall(new Request.Builder().url("https://litterbox.catbox.moe/resources/internals/api.php").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("reqtype", "fileupload").addFormDataPart("time", "1h").addFormDataPart("fileToUpload", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                                                responseBodyBody4 = responseExecute3.body();
                                                if (responseBodyBody4 != null) {
                                                    string2 = "";
                                                } else {
                                                    string2 = "";
                                                }
                                                if (responseExecute3.getIsSuccessful()) {
                                                }
                                                throw new IOException("Litterbox " + responseExecute3.code());
                                            }
                                            if (Intrinsics.areEqual(lowerCase2, "tmpfiles")) {
                                                responseExecute2 = this.this$0.httpClient.newCall(new Request.Builder().url("https://tmpfiles.org/api/v1/upload").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("file", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                                                responseBodyBody3 = responseExecute2.body();
                                                if (responseBodyBody3 != null) {
                                                    strString3 = "";
                                                } else {
                                                    strString3 = "";
                                                }
                                                JSONObject jSONObject3 = new JSONObject(strString3);
                                                if (!responseExecute2.getIsSuccessful()) {
                                                }
                                                throw new IOException("Tmpfiles upload error");
                                            }
                                            responseBodyBody = this.this$0.httpClient.newCall(new Request.Builder().url("https://api.gofile.io/servers").build()).execute().body();
                                            if (responseBodyBody != null) {
                                                strString = "";
                                            } else {
                                                strString = "";
                                            }
                                            String string4 = new JSONObject(strString).getJSONObject("data").getJSONArray("servers").getJSONObject(0).getString("name");
                                            responseExecute = this.this$0.httpClient.newCall(new Request.Builder().url("https://" + string4 + ".gofile.io/contents/uploadfile").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("file", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                                            responseBodyBody2 = responseExecute.body();
                                            if (responseBodyBody2 != null) {
                                                strString2 = "";
                                            } else {
                                                strString2 = "";
                                            }
                                            JSONObject jSONObject4 = new JSONObject(strString2);
                                            if (!responseExecute.getIsSuccessful()) {
                                            }
                                            throw new IOException("Gofile upload error");
                                            strOptString = string;
                                            if (StringsKt.isBlank(strOptString)) {
                                                throw new IOException("Bulut sunucuya dosya yüklemesi başarısız oldu.");
                                            }
                                            str7 = str3;
                                            str5 = "";
                                        } catch (Exception e) {
                                            str = str2;
                                            try {
                                                Log.e(str, "Cloud server upload error: " + this.$chosenServer, e);
                                                throw new IOException(this.this$0.context.getString(R.string.cloud_server_down_error, str10));
                                            } catch (Exception e2) {
                                                e = e2;
                                                Log.e(str, "Error in remote code transfer", e);
                                                BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass7(this.this$0, e, null), 2, null);
                                                return Unit.INSTANCE;
                                            }
                                        }
                                    }
                                } else if (this.$file.length() <= 10485760) {
                                    BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass4(this.this$0, null), 2, null);
                                    String strEncodeToString2 = Base64.encodeToString(FilesKt.readBytes(this.$file), 2);
                                    Intrinsics.checkNotNullExpressionValue(strEncodeToString2, "encodeToString(...)");
                                    strOptString = "";
                                    str7 = str3;
                                    str5 = strEncodeToString2;
                                } else {
                                    String str12 = this.$chosenServer;
                                    Locale US3 = Locale.US;
                                    Intrinsics.checkNotNullExpressionValue(US3, "US");
                                    lowerCase = str12.toLowerCase(US3);
                                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                    if (Intrinsics.areEqual(lowerCase, "litterbox")) {
                                        str6 = "Litterbox";
                                    } else if (Intrinsics.areEqual(lowerCase, "tmpfiles")) {
                                        str6 = "Tmpfiles";
                                    } else {
                                        str6 = "Gofile";
                                    }
                                    String str13 = str6;
                                    wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1 = new WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1(RequestBody.INSTANCE.create(this.$file, MediaType.INSTANCE.parse("application/octet-stream")), new Ref.LongRef(), System.currentTimeMillis(), this.this$0, str13);
                                    String str14 = this.$chosenServer;
                                    Locale US4 = Locale.US;
                                    Intrinsics.checkNotNullExpressionValue(US4, "US");
                                    lowerCase2 = str14.toLowerCase(US4);
                                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                    if (Intrinsics.areEqual(lowerCase2, "litterbox")) {
                                        responseExecute3 = this.this$0.httpClient.newCall(new Request.Builder().url("https://litterbox.catbox.moe/resources/internals/api.php").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("reqtype", "fileupload").addFormDataPart("time", "1h").addFormDataPart("fileToUpload", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                                        responseBodyBody4 = responseExecute3.body();
                                        if (responseBodyBody4 != null) {
                                            string2 = "";
                                        } else {
                                            string2 = "";
                                        }
                                        if (responseExecute3.getIsSuccessful()) {
                                        }
                                        throw new IOException("Litterbox " + responseExecute3.code());
                                    }
                                    if (Intrinsics.areEqual(lowerCase2, "tmpfiles")) {
                                        responseExecute2 = this.this$0.httpClient.newCall(new Request.Builder().url("https://tmpfiles.org/api/v1/upload").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("file", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                                        responseBodyBody3 = responseExecute2.body();
                                        if (responseBodyBody3 != null) {
                                            strString3 = "";
                                        } else {
                                            strString3 = "";
                                        }
                                        JSONObject jSONObject5 = new JSONObject(strString3);
                                        if (!responseExecute2.getIsSuccessful()) {
                                        }
                                        throw new IOException("Tmpfiles upload error");
                                    }
                                    responseBodyBody = this.this$0.httpClient.newCall(new Request.Builder().url("https://api.gofile.io/servers").build()).execute().body();
                                    if (responseBodyBody != null) {
                                        strString = "";
                                    } else {
                                        strString = "";
                                    }
                                    String string5 = new JSONObject(strString).getJSONObject("data").getJSONArray("servers").getJSONObject(0).getString("name");
                                    responseExecute = this.this$0.httpClient.newCall(new Request.Builder().url("https://" + string5 + ".gofile.io/contents/uploadfile").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("file", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                                    responseBodyBody2 = responseExecute.body();
                                    if (responseBodyBody2 != null) {
                                        strString2 = "";
                                    } else {
                                        strString2 = "";
                                    }
                                    JSONObject jSONObject6 = new JSONObject(strString2);
                                    if (!responseExecute.getIsSuccessful()) {
                                    }
                                    throw new IOException("Gofile upload error");
                                    strOptString = string;
                                    if (StringsKt.isBlank(strOptString)) {
                                        throw new IOException("Bulut sunucuya dosya yüklemesi başarısız oldu.");
                                    }
                                    str7 = str3;
                                    str5 = "";
                                }
                                BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass5(this.this$0, null), 2, null);
                                jSONObject = new JSONObject();
                                WifiTransferManager wifiTransferManager = this.this$0;
                                String str15 = this.$cleanCode;
                                jSONObject.put("type", str7);
                                jSONObject.put(ImagesContract.URL, strOptString);
                                if (!StringsKt.isBlank(str5)) {
                                    jSONObject.put("base64Data", str5);
                                }
                                jSONObject.put("fileName", objectRef.element);
                                jSONObject.put("senderName", wifiTransferManager.getDeviceName());
                                jSONObject.put("pairingCode", str15);
                                jSONObject.put("timestamp", System.currentTimeMillis());
                                RequestBody.Companion companion = RequestBody.INSTANCE;
                                String string6 = jSONObject.toString();
                                Intrinsics.checkNotNullExpressionValue(string6, "toString(...)");
                                responseExecute4 = this.this$0.httpClient.newCall(new Request.Builder().url("https://gunestv-68e9d-default-rtdb.firebaseio.com/transfers/" + this.$cleanCode + ".json").put(companion.create(string6, MediaType.INSTANCE.parse("application/json; charset=utf-8"))).build()).execute();
                                if (!responseExecute4.getIsSuccessful()) {
                                    throw new IOException("Bulut aktarım sinyali iletilemedi. (HTTP " + responseExecute4.code() + ")");
                                }
                                Companion companion2 = WifiTransferManager.INSTANCE;
                                Object element = objectRef.element;
                                Intrinsics.checkNotNullExpressionValue(element, "element");
                                BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass6(this.this$0, this.$cleanCode, this.$file, companion2.detectFileType((String) element, this.$file), objectRef, null), 2, null);
                                return Unit.INSTANCE;
                            }
                        } catch (Exception unused3) {
                            str2 = WifiTransferManager.TAG;
                            str3 = "FILE";
                        }
                        str4 = strOptString;
                        str5 = "";
                        if (str4 == null && !StringsKt.isBlank(str4)) {
                            str7 = "URL";
                            String str16 = strOptString2;
                            ?? r4 = !(str16 == null || StringsKt.isBlank(str16)) ? strOptString2 : 0;
                            if (r4 == 0) {
                                r4 = (String) objectRef.element;
                            }
                            objectRef.element = r4;
                        } else if (this.$file.length() <= 10485760) {
                            BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass4(this.this$0, null), 2, null);
                            String strEncodeToString3 = Base64.encodeToString(FilesKt.readBytes(this.$file), 2);
                            Intrinsics.checkNotNullExpressionValue(strEncodeToString3, "encodeToString(...)");
                            strOptString = "";
                            str7 = str3;
                            str5 = strEncodeToString3;
                        } else {
                            String str17 = this.$chosenServer;
                            Locale US5 = Locale.US;
                            Intrinsics.checkNotNullExpressionValue(US5, "US");
                            lowerCase = str17.toLowerCase(US5);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                            if (Intrinsics.areEqual(lowerCase, "litterbox")) {
                                str6 = "Litterbox";
                            } else if (Intrinsics.areEqual(lowerCase, "tmpfiles")) {
                                str6 = "Tmpfiles";
                            } else {
                                str6 = "Gofile";
                            }
                            String str18 = str6;
                            wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1 = new WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1(RequestBody.INSTANCE.create(this.$file, MediaType.INSTANCE.parse("application/octet-stream")), new Ref.LongRef(), System.currentTimeMillis(), this.this$0, str18);
                            String str19 = this.$chosenServer;
                            Locale US6 = Locale.US;
                            Intrinsics.checkNotNullExpressionValue(US6, "US");
                            lowerCase2 = str19.toLowerCase(US6);
                            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                            if (Intrinsics.areEqual(lowerCase2, "litterbox")) {
                                responseExecute3 = this.this$0.httpClient.newCall(new Request.Builder().url("https://litterbox.catbox.moe/resources/internals/api.php").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("reqtype", "fileupload").addFormDataPart("time", "1h").addFormDataPart("fileToUpload", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                                responseBodyBody4 = responseExecute3.body();
                                if (responseBodyBody4 != null || (strString4 = responseBodyBody4.string()) == null || (string2 = StringsKt.trim((CharSequence) strString4).toString()) == null) {
                                    string2 = "";
                                }
                                if (responseExecute3.getIsSuccessful() || !StringsKt.startsWith$default(string2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                    throw new IOException("Litterbox " + responseExecute3.code());
                                }
                                strOptString = string2;
                            } else {
                                if (Intrinsics.areEqual(lowerCase2, "tmpfiles")) {
                                    responseExecute2 = this.this$0.httpClient.newCall(new Request.Builder().url("https://tmpfiles.org/api/v1/upload").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("file", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                                    responseBodyBody3 = responseExecute2.body();
                                    if (responseBodyBody3 != null || (strString3 = responseBodyBody3.string()) == null) {
                                        strString3 = "";
                                    }
                                    JSONObject jSONObject7 = new JSONObject(strString3);
                                    if (!responseExecute2.getIsSuccessful() && Intrinsics.areEqual(jSONObject7.optString(NotificationCompat.CATEGORY_STATUS), FirebaseAnalytics.Param.SUCCESS)) {
                                        String string7 = jSONObject7.getJSONObject("data").getString(ImagesContract.URL);
                                        Intrinsics.checkNotNullExpressionValue(string7, "getString(...)");
                                        string = StringsKt.replace$default(string7, "tmpfiles.org/", "tmpfiles.org/dl/", false, 4, (Object) null);
                                    } else {
                                        throw new IOException("Tmpfiles upload error");
                                    }
                                } else {
                                    responseBodyBody = this.this$0.httpClient.newCall(new Request.Builder().url("https://api.gofile.io/servers").build()).execute().body();
                                    if (responseBodyBody != null || (strString = responseBodyBody.string()) == null) {
                                        strString = "";
                                    }
                                    String string8 = new JSONObject(strString).getJSONObject("data").getJSONArray("servers").getJSONObject(0).getString("name");
                                    responseExecute = this.this$0.httpClient.newCall(new Request.Builder().url("https://" + string8 + ".gofile.io/contents/uploadfile").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("file", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                                    responseBodyBody2 = responseExecute.body();
                                    if (responseBodyBody2 != null || (strString2 = responseBodyBody2.string()) == null) {
                                        strString2 = "";
                                    }
                                    JSONObject jSONObject8 = new JSONObject(strString2);
                                    if (!responseExecute.getIsSuccessful() && Intrinsics.areEqual(jSONObject8.optString(NotificationCompat.CATEGORY_STATUS), "ok")) {
                                        string = jSONObject8.getJSONObject("data").getString("downloadPage");
                                        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                                    } else {
                                        throw new IOException("Gofile upload error");
                                    }
                                }
                                strOptString = string;
                            }
                            if (StringsKt.isBlank(strOptString)) {
                                throw new IOException("Bulut sunucuya dosya yüklemesi başarısız oldu.");
                            }
                            str7 = str3;
                            str5 = "";
                        }
                        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass5(this.this$0, null), 2, null);
                        jSONObject = new JSONObject();
                        WifiTransferManager wifiTransferManager2 = this.this$0;
                        String str110 = this.$cleanCode;
                        jSONObject.put("type", str7);
                        jSONObject.put(ImagesContract.URL, strOptString);
                        if (!StringsKt.isBlank(str5)) {
                            jSONObject.put("base64Data", str5);
                        }
                        jSONObject.put("fileName", objectRef.element);
                        jSONObject.put("senderName", wifiTransferManager2.getDeviceName());
                        jSONObject.put("pairingCode", str110);
                        jSONObject.put("timestamp", System.currentTimeMillis());
                        RequestBody.Companion companion3 = RequestBody.INSTANCE;
                        String string9 = jSONObject.toString();
                        Intrinsics.checkNotNullExpressionValue(string9, "toString(...)");
                        responseExecute4 = this.this$0.httpClient.newCall(new Request.Builder().url("https://gunestv-68e9d-default-rtdb.firebaseio.com/transfers/" + this.$cleanCode + ".json").put(companion3.create(string9, MediaType.INSTANCE.parse("application/json; charset=utf-8"))).build()).execute();
                        if (!responseExecute4.getIsSuccessful()) {
                            throw new IOException("Bulut aktarım sinyali iletilemedi. (HTTP " + responseExecute4.code() + ")");
                        }
                        Companion companion4 = WifiTransferManager.INSTANCE;
                        Object element2 = objectRef.element;
                        Intrinsics.checkNotNullExpressionValue(element2, "element");
                        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass6(this.this$0, this.$cleanCode, this.$file, companion4.detectFileType((String) element2, this.$file), objectRef, null), 2, null);
                        return Unit.INSTANCE;
                    }
                    str4 = strOptString;
                    str5 = "";
                    if (str4 == null) {
                        if (this.$file.length() <= 10485760) {
                            BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass4(this.this$0, null), 2, null);
                            String strEncodeToString4 = Base64.encodeToString(FilesKt.readBytes(this.$file), 2);
                            Intrinsics.checkNotNullExpressionValue(strEncodeToString4, "encodeToString(...)");
                            strOptString = "";
                            str7 = str3;
                            str5 = strEncodeToString4;
                        } else {
                            String str111 = this.$chosenServer;
                            Locale US7 = Locale.US;
                            Intrinsics.checkNotNullExpressionValue(US7, "US");
                            lowerCase = str111.toLowerCase(US7);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                            if (Intrinsics.areEqual(lowerCase, "litterbox")) {
                                str6 = "Litterbox";
                            } else if (Intrinsics.areEqual(lowerCase, "tmpfiles")) {
                                str6 = "Tmpfiles";
                            } else {
                                str6 = "Gofile";
                            }
                            String str112 = str6;
                            wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1 = new WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1(RequestBody.INSTANCE.create(this.$file, MediaType.INSTANCE.parse("application/octet-stream")), new Ref.LongRef(), System.currentTimeMillis(), this.this$0, str112);
                            String str113 = this.$chosenServer;
                            Locale US8 = Locale.US;
                            Intrinsics.checkNotNullExpressionValue(US8, "US");
                            lowerCase2 = str113.toLowerCase(US8);
                            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                            if (Intrinsics.areEqual(lowerCase2, "litterbox")) {
                                responseExecute3 = this.this$0.httpClient.newCall(new Request.Builder().url("https://litterbox.catbox.moe/resources/internals/api.php").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("reqtype", "fileupload").addFormDataPart("time", "1h").addFormDataPart("fileToUpload", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                                responseBodyBody4 = responseExecute3.body();
                                if (responseBodyBody4 != null) {
                                    string2 = "";
                                } else {
                                    string2 = "";
                                }
                                if (responseExecute3.getIsSuccessful()) {
                                }
                                throw new IOException("Litterbox " + responseExecute3.code());
                            }
                            if (Intrinsics.areEqual(lowerCase2, "tmpfiles")) {
                                responseExecute2 = this.this$0.httpClient.newCall(new Request.Builder().url("https://tmpfiles.org/api/v1/upload").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("file", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                                responseBodyBody3 = responseExecute2.body();
                                if (responseBodyBody3 != null) {
                                    strString3 = "";
                                } else {
                                    strString3 = "";
                                }
                                JSONObject jSONObject9 = new JSONObject(strString3);
                                if (!responseExecute2.getIsSuccessful()) {
                                }
                                throw new IOException("Tmpfiles upload error");
                            }
                            responseBodyBody = this.this$0.httpClient.newCall(new Request.Builder().url("https://api.gofile.io/servers").build()).execute().body();
                            if (responseBodyBody != null) {
                                strString = "";
                            } else {
                                strString = "";
                            }
                            String string10 = new JSONObject(strString).getJSONObject("data").getJSONArray("servers").getJSONObject(0).getString("name");
                            responseExecute = this.this$0.httpClient.newCall(new Request.Builder().url("https://" + string10 + ".gofile.io/contents/uploadfile").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("file", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                            responseBodyBody2 = responseExecute.body();
                            if (responseBodyBody2 != null) {
                                strString2 = "";
                            } else {
                                strString2 = "";
                            }
                            JSONObject jSONObject10 = new JSONObject(strString2);
                            if (!responseExecute.getIsSuccessful()) {
                            }
                            throw new IOException("Gofile upload error");
                            strOptString = string;
                            if (StringsKt.isBlank(strOptString)) {
                                throw new IOException("Bulut sunucuya dosya yüklemesi başarısız oldu.");
                            }
                            str7 = str3;
                            str5 = "";
                        }
                    } else if (this.$file.length() <= 10485760) {
                        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass4(this.this$0, null), 2, null);
                        String strEncodeToString5 = Base64.encodeToString(FilesKt.readBytes(this.$file), 2);
                        Intrinsics.checkNotNullExpressionValue(strEncodeToString5, "encodeToString(...)");
                        strOptString = "";
                        str7 = str3;
                        str5 = strEncodeToString5;
                    } else {
                        String str114 = this.$chosenServer;
                        Locale US9 = Locale.US;
                        Intrinsics.checkNotNullExpressionValue(US9, "US");
                        lowerCase = str114.toLowerCase(US9);
                        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                        if (Intrinsics.areEqual(lowerCase, "litterbox")) {
                            str6 = "Litterbox";
                        } else if (Intrinsics.areEqual(lowerCase, "tmpfiles")) {
                            str6 = "Tmpfiles";
                        } else {
                            str6 = "Gofile";
                        }
                        String str115 = str6;
                        wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1 = new WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1(RequestBody.INSTANCE.create(this.$file, MediaType.INSTANCE.parse("application/octet-stream")), new Ref.LongRef(), System.currentTimeMillis(), this.this$0, str115);
                        String str116 = this.$chosenServer;
                        Locale US10 = Locale.US;
                        Intrinsics.checkNotNullExpressionValue(US10, "US");
                        lowerCase2 = str116.toLowerCase(US10);
                        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                        if (Intrinsics.areEqual(lowerCase2, "litterbox")) {
                            responseExecute3 = this.this$0.httpClient.newCall(new Request.Builder().url("https://litterbox.catbox.moe/resources/internals/api.php").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("reqtype", "fileupload").addFormDataPart("time", "1h").addFormDataPart("fileToUpload", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                            responseBodyBody4 = responseExecute3.body();
                            if (responseBodyBody4 != null) {
                                string2 = "";
                            } else {
                                string2 = "";
                            }
                            if (responseExecute3.getIsSuccessful()) {
                            }
                            throw new IOException("Litterbox " + responseExecute3.code());
                        }
                        if (Intrinsics.areEqual(lowerCase2, "tmpfiles")) {
                            responseExecute2 = this.this$0.httpClient.newCall(new Request.Builder().url("https://tmpfiles.org/api/v1/upload").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("file", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                            responseBodyBody3 = responseExecute2.body();
                            if (responseBodyBody3 != null) {
                                strString3 = "";
                            } else {
                                strString3 = "";
                            }
                            JSONObject jSONObject11 = new JSONObject(strString3);
                            if (!responseExecute2.getIsSuccessful()) {
                            }
                            throw new IOException("Tmpfiles upload error");
                        }
                        responseBodyBody = this.this$0.httpClient.newCall(new Request.Builder().url("https://api.gofile.io/servers").build()).execute().body();
                        if (responseBodyBody != null) {
                            strString = "";
                        } else {
                            strString = "";
                        }
                        String string11 = new JSONObject(strString).getJSONObject("data").getJSONArray("servers").getJSONObject(0).getString("name");
                        responseExecute = this.this$0.httpClient.newCall(new Request.Builder().url("https://" + string11 + ".gofile.io/contents/uploadfile").post(new MultipartBody.Builder(null, 1, false ? 1 : 0).setType(MultipartBody.FORM).addFormDataPart("file", (String) objectRef.element, wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1).build()).build()).execute();
                        responseBodyBody2 = responseExecute.body();
                        if (responseBodyBody2 != null) {
                            strString2 = "";
                        } else {
                            strString2 = "";
                        }
                        JSONObject jSONObject12 = new JSONObject(strString2);
                        if (!responseExecute.getIsSuccessful()) {
                        }
                        throw new IOException("Gofile upload error");
                        strOptString = string;
                        if (StringsKt.isBlank(strOptString)) {
                            throw new IOException("Bulut sunucuya dosya yüklemesi başarısız oldu.");
                        }
                        str7 = str3;
                        str5 = "";
                    }
                    BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass5(this.this$0, null), 2, null);
                    jSONObject = new JSONObject();
                    WifiTransferManager wifiTransferManager3 = this.this$0;
                    String str117 = this.$cleanCode;
                    jSONObject.put("type", str7);
                    jSONObject.put(ImagesContract.URL, strOptString);
                    if (!StringsKt.isBlank(str5)) {
                        jSONObject.put("base64Data", str5);
                    }
                    jSONObject.put("fileName", objectRef.element);
                    jSONObject.put("senderName", wifiTransferManager3.getDeviceName());
                    jSONObject.put("pairingCode", str117);
                    jSONObject.put("timestamp", System.currentTimeMillis());
                    RequestBody.Companion companion5 = RequestBody.INSTANCE;
                    String string12 = jSONObject.toString();
                    Intrinsics.checkNotNullExpressionValue(string12, "toString(...)");
                    responseExecute4 = this.this$0.httpClient.newCall(new Request.Builder().url("https://gunestv-68e9d-default-rtdb.firebaseio.com/transfers/" + this.$cleanCode + ".json").put(companion5.create(string12, MediaType.INSTANCE.parse("application/json; charset=utf-8"))).build()).execute();
                    if (!responseExecute4.getIsSuccessful()) {
                        throw new IOException("Bulut aktarım sinyali iletilemedi. (HTTP " + responseExecute4.code() + ")");
                    }
                    Companion companion6 = WifiTransferManager.INSTANCE;
                    Object element3 = objectRef.element;
                    Intrinsics.checkNotNullExpressionValue(element3, "element");
                    BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass6(this.this$0, this.$cleanCode, this.$file, companion6.detectFileType((String) element3, this.$file), objectRef, null), 2, null);
                    return Unit.INSTANCE;
                } catch (Exception e3) {
                    e = e3;
                    str = str2;
                    Log.e(str, "Error in remote code transfer", e);
                    BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, Dispatchers.getMain(), null, new AnonymousClass7(this.this$0, e, null), 2, null);
                }
                strOptString2 = null;
                strOptString = null;
            } catch (Exception e4) {
                e = e4;
                str = WifiTransferManager.TAG;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: WifiTransferManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1$1", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01921 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<String> $fileNameToSend;
            final /* synthetic */ long $totalLength;
            int label;
            final /* synthetic */ WifiTransferManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01921(WifiTransferManager wifiTransferManager, Ref.ObjectRef<String> objectRef, long j, Continuation<? super C01921> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferManager;
                this.$fileNameToSend = objectRef;
                this.$totalLength = j;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01921(this.this$0, this.$fileNameToSend, this.$totalLength, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01921) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                WifiTransferListener listener = this.this$0.getListener();
                if (listener != null) {
                    String element = this.$fileNameToSend.element;
                    Intrinsics.checkNotNullExpressionValue(element, "element");
                    listener.onTransferProgress(new TransferProgress(element, 0L, this.$totalLength, 0L));
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1$4, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1$4", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ WifiTransferManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass4(WifiTransferManager wifiTransferManager, Continuation<? super AnonymousClass4> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferManager;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass4(this.this$0, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                WifiTransferListener listener = this.this$0.getListener();
                if (listener != null) {
                    listener.onTransferProgress(new TransferProgress("Google CDN üzerinden aktarılıyor...", 50L, 100L, 0L));
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1$5, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1$5", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass5 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ WifiTransferManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass5(WifiTransferManager wifiTransferManager, Continuation<? super AnonymousClass5> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferManager;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass5(this.this$0, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                WifiTransferListener listener = this.this$0.getListener();
                if (listener != null) {
                    listener.onTransferProgress(new TransferProgress("Alıcı cihaza sinyal aktarılıyor...", 75L, 100L, 0L));
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1$6, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1$6", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass6 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $cleanCode;
            final /* synthetic */ File $file;
            final /* synthetic */ Ref.ObjectRef<String> $fileNameToSend;
            final /* synthetic */ TransferredFileType $fileType;
            int label;
            final /* synthetic */ WifiTransferManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass6(WifiTransferManager wifiTransferManager, String str, File file, TransferredFileType transferredFileType, Ref.ObjectRef<String> objectRef, Continuation<? super AnonymousClass6> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferManager;
                this.$cleanCode = str;
                this.$file = file;
                this.$fileType = transferredFileType;
                this.$fileNameToSend = objectRef;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass6(this.this$0, this.$cleanCode, this.$file, this.$fileType, this.$fileNameToSend, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass6) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                WifiTransferListener listener = this.this$0.getListener();
                if (listener != null) {
                    listener.onTransferProgress(new TransferProgress("Aktarım Başarılı!", 100L, 100L, 0L));
                }
                Toast.makeText(this.this$0.context, "🌐 Uzaktan gönderim '" + this.$cleanCode + "' kodlu alıcı cihaza ulaştırıldı!", 1).show();
                WifiTransferListener listener2 = this.this$0.getListener();
                if (listener2 != null) {
                    File file = this.$file;
                    TransferredFileType transferredFileType = this.$fileType;
                    String element = this.$fileNameToSend.element;
                    Intrinsics.checkNotNullExpressionValue(element, "element");
                    listener2.onTransferCompleted(file, transferredFileType, element);
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1$7, reason: invalid class name */
        /* JADX INFO: compiled from: WifiTransferManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1$7", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass7 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            int label;
            final /* synthetic */ WifiTransferManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass7(WifiTransferManager wifiTransferManager, Exception exc, Continuation<? super AnonymousClass7> continuation) {
                super(2, continuation);
                this.this$0 = wifiTransferManager;
                this.$e = exc;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass7(this.this$0, this.$e, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass7) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                WifiTransferListener listener = this.this$0.getListener();
                if (listener != null) {
                    listener.onError("Uzaktan gönderim hatası: " + this.$e.getLocalizedMessage());
                }
                return Unit.INSTANCE;
            }
        }
    }

    private final void acquireMulticastLock() {
        try {
            Object systemService = this.context.getApplicationContext().getSystemService("wifi");
            WifiManager wifiManager = systemService instanceof WifiManager ? (WifiManager) systemService : null;
            if (wifiManager != null) {
                WifiManager.MulticastLock multicastLockCreateMulticastLock = wifiManager.createMulticastLock("GunesTvMulticastLock");
                multicastLockCreateMulticastLock.setReferenceCounted(true);
                multicastLockCreateMulticastLock.acquire();
                this.multicastLock = multicastLockCreateMulticastLock;
            }
        } catch (Exception e) {
            Log.e(TAG, "Error acquiring multicast lock", e);
        }
    }

    public final void stopAll() {
        Job job = this.cloudPollingJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.cloudPollingJob = null;
        try {
            String string = StringsKt.trim((CharSequence) StringsKt.replace$default(this.pairingCode, "-", "", false, 4, (Object) null)).toString();
            Intrinsics.checkNotNull(FirebaseMessaging.getInstance().unsubscribeFromTopic("remote_transfer_" + string));
        } catch (Exception unused) {
        }
        try {
            TransferHttpServer transferHttpServer = this.nanoServer;
            if (transferHttpServer != null) {
                transferHttpServer.stop();
            }
            this.nanoServer = null;
        } catch (Exception e) {
            Log.e(TAG, "Error stopping NanoHTTPD", e);
        }
        try {
            NsdManager.RegistrationListener registrationListener = this.registrationListener;
            if (registrationListener != null) {
                getNsdManager().unregisterService(registrationListener);
                this.registrationListener = null;
            }
        } catch (Exception e2) {
            Log.e(TAG, "Error unregistering NSD service", e2);
        }
        try {
            NsdManager.DiscoveryListener discoveryListener = this.discoveryListener;
            if (discoveryListener != null) {
                getNsdManager().stopServiceDiscovery(discoveryListener);
                this.discoveryListener = null;
            }
        } catch (Exception e3) {
            Log.e(TAG, "Error stopping NSD discovery", e3);
        }
        try {
            WifiManager.MulticastLock multicastLock = this.multicastLock;
            if (multicastLock != null && multicastLock.isHeld()) {
                WifiManager.MulticastLock multicastLock2 = this.multicastLock;
                if (multicastLock2 != null) {
                    multicastLock2.release();
                }
                this.multicastLock = null;
            }
        } catch (Exception e4) {
            Log.e(TAG, "Error releasing multicast lock", e4);
        }
        this.discoveredDevicesMap.clear();
    }

    /* JADX INFO: compiled from: WifiTransferManager.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0082\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tH\u0016J\b\u0010\n\u001a\u00020\u0007H\u0002J\b\u0010\u000b\u001a\u00020\u0007H\u0002J\u0010\u0010\f\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tH\u0002J\u0010\u0010\r\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tH\u0002J\u0012\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u000fH\u0002¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/WifiTransferManager$TransferHttpServer;", "Lfi/iki/elonen/NanoHTTPD;", "port", "", "<init>", "(Lcom/gunes/tv/WifiTransferManager;I)V", "serve", "Lfi/iki/elonen/NanoHTTPD$Response;", "session", "Lfi/iki/elonen/NanoHTTPD$IHTTPSession;", "serveDeviceInfo", "serveWebUploadPage", "handleFileUpload", "handleAiKeySave", "extractFilenameFromContentDisposition", "", "cd", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private final class TransferHttpServer extends NanoHTTPD {
        public TransferHttpServer(int i) {
            super(i);
        }

        @Override // fi.iki.elonen.NanoHTTPD
        public NanoHTTPD.Response serve(NanoHTTPD.IHTTPSession session) {
            NanoHTTPD.Response responseNewFixedLengthResponse;
            Intrinsics.checkNotNullParameter(session, "session");
            String uri = session.getUri();
            NanoHTTPD.Method method = session.getMethod();
            if (method == NanoHTTPD.Method.OPTIONS) {
                NanoHTTPD.Response responseNewFixedLengthResponse2 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.OK, "text/plain", "OK");
                responseNewFixedLengthResponse2.addHeader(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                responseNewFixedLengthResponse2.addHeader(HttpHeaders.ACCESS_CONTROL_ALLOW_METHODS, "GET, POST, OPTIONS, PUT, DELETE");
                responseNewFixedLengthResponse2.addHeader(HttpHeaders.ACCESS_CONTROL_ALLOW_HEADERS, ProxyConfig.MATCH_ALL_SCHEMES);
                Intrinsics.checkNotNull(responseNewFixedLengthResponse2);
                return responseNewFixedLengthResponse2;
            }
            try {
                if ((Intrinsics.areEqual(uri, "/") || Intrinsics.areEqual(uri, "/index.html")) && method == NanoHTTPD.Method.GET) {
                    responseNewFixedLengthResponse = serveWebUploadPage();
                } else if ((Intrinsics.areEqual(uri, "/api/info") || Intrinsics.areEqual(uri, "/info")) && method == NanoHTTPD.Method.GET) {
                    responseNewFixedLengthResponse = serveDeviceInfo();
                } else if ((Intrinsics.areEqual(uri, "/api/upload") || Intrinsics.areEqual(uri, "/upload")) && method == NanoHTTPD.Method.POST) {
                    responseNewFixedLengthResponse = handleFileUpload(session);
                } else {
                    responseNewFixedLengthResponse = (Intrinsics.areEqual(uri, "/api/ai-key") && method == NanoHTTPD.Method.POST) ? handleAiKeySave(session) : NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.NOT_FOUND, "text/plain", "Not Found");
                }
            } catch (Exception e) {
                Log.e(WifiTransferManager.TAG, "Error serving HTTP request", e);
                JSONObject jSONObject = new JSONObject();
                String localizedMessage = e.getLocalizedMessage();
                if (localizedMessage == null) {
                    localizedMessage = "Internal Server Error";
                }
                responseNewFixedLengthResponse = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.INTERNAL_ERROR, "application/json", jSONObject.put("error", localizedMessage).toString());
            }
            responseNewFixedLengthResponse.addHeader(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
            responseNewFixedLengthResponse.addHeader(HttpHeaders.ACCESS_CONTROL_ALLOW_METHODS, "GET, POST, OPTIONS, PUT, DELETE");
            responseNewFixedLengthResponse.addHeader(HttpHeaders.ACCESS_CONTROL_ALLOW_HEADERS, ProxyConfig.MATCH_ALL_SCHEMES);
            Intrinsics.checkNotNull(responseNewFixedLengthResponse);
            return responseNewFixedLengthResponse;
        }

        private final NanoHTTPD.Response serveDeviceInfo() throws JSONException {
            JSONObject jSONObject = new JSONObject();
            WifiTransferManager wifiTransferManager = WifiTransferManager.this;
            jSONObject.put("deviceName", wifiTransferManager.getDeviceName());
            String localIpAddress = wifiTransferManager.getLocalIpAddress();
            if (localIpAddress == null) {
                localIpAddress = "";
            }
            jSONObject.put("ipAddress", localIpAddress);
            jSONObject.put("pairingCode", wifiTransferManager.getPairingCode());
            jSONObject.put("version", "5.0");
            NanoHTTPD.Response responseNewFixedLengthResponse = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.OK, "application/json", jSONObject.toString());
            Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse, "newFixedLengthResponse(...)");
            return responseNewFixedLengthResponse;
        }

        private final NanoHTTPD.Response serveWebUploadPage() {
            NanoHTTPD.Response responseNewFixedLengthResponse = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.OK, "text/html; charset=utf-8", StringsKt.trimIndent("\n                <!DOCTYPE html>\n                <html lang=\"tr\">\n                <head>\n                    <meta charset=\"UTF-8\">\n                    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n                    <title>Güneş TV - Dosya & Liste Gönder</title>\n                    <style>\n                        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', system-ui, sans-serif; }\n                        body { background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); color: #f8fafc; min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px; }\n                        .card { background: rgba(30, 41, 59, 0.7); backdrop-filter: blur(12px); border: 1px solid rgba(255, 255, 255, 0.1); border-radius: 24px; padding: 32px; width: 100%; max-width: 520px; box-shadow: 0 20px 40px rgba(0,0,0,0.4); text-align: center; }\n                        .logo { width: 64px; height: 64px; background: linear-gradient(135deg, #f59e0b, #ef4444); border-radius: 16px; margin: 0 auto 16px; display: flex; align-items: center; justify-content: center; font-size: 32px; }\n                        h1 { font-size: 24px; font-weight: 700; margin-bottom: 8px; color: #fff; }\n                        p.subtitle { color: #94a3b8; font-size: 14px; margin-bottom: 24px; }\n                        .device-badge { background: rgba(245, 158, 11, 0.15); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.3); padding: 8px 16px; border-radius: 20px; display: inline-block; font-size: 14px; font-weight: 600; margin-bottom: 24px; }\n                        .drop-zone { border: 2px dashed rgba(245, 158, 11, 0.4); border-radius: 16px; padding: 40px 20px; background: rgba(15, 23, 42, 0.4); cursor: pointer; transition: all 0.3s; margin-bottom: 20px; }\n                        .drop-zone:hover, .drop-zone.dragover { border-color: #f59e0b; background: rgba(245, 158, 11, 0.08); transform: translateY(-2px); }\n                        .drop-zone p { color: #cbd5e1; font-size: 15px; }\n                        .drop-zone span { color: #f59e0b; font-weight: 600; }\n                        input[type=\"file\"] { display: none; }\n                        .input-group { margin-bottom: 16px; text-align: left; }\n                        label { display: block; font-size: 13px; color: #94a3b8; margin-bottom: 6px; }\n                        input[type=\"text\"] { width: 100%; padding: 12px 16px; background: rgba(15, 23, 42, 0.6); border: 1px solid rgba(255, 255, 255, 0.1); border-radius: 12px; color: #fff; font-size: 15px; outline: none; }\n                        input[type=\"text\"]:focus { border-color: #f59e0b; }\n                        .btn-submit { width: 100%; padding: 14px; background: linear-gradient(135deg, #f59e0b, #d97706); border: none; border-radius: 12px; color: #fff; font-size: 16px; font-weight: 600; cursor: pointer; transition: opacity 0.2s; margin-top: 8px; }\n                        .btn-submit:hover { opacity: 0.9; }\n                        .progress-bar { width: 100%; height: 8px; background: rgba(255,255,255,0.1); border-radius: 4px; overflow: hidden; margin-top: 16px; display: none; }\n                        .progress-fill { width: 0%; height: 100%; background: #f59e0b; transition: width 0.2s; }\n                        .status-msg { font-size: 14px; margin-top: 12px; color: #94a3b8; }\n                    </style>\n                </head>\n                <body>\n                    <div class=\"card\">\n                        <div style=\"width: 90px; height: 90px; margin: 0 auto 12px; display: flex; align-items: center; justify-content: center; filter: drop-shadow(0 0 18px rgba(245, 158, 11, 0.75));\">\n                            <img src=\"data:image/png;base64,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\" alt=\"Güneş TV Logo\" style=\"width: 100%; height: 100%; object-fit: contain;\">\n                        </div>\n                        <h1>Güneş TV Transfer</h1>\n                        <p class=\"subtitle\">M3U Listesi, Uygulama Yedeği, Film veya APK Yükle</p>\n                        <div class=\"device-badge\">📲 Alıcı Cihaz: " + WifiTransferManager.this.getDeviceName() + "</div>\n\n                        <div style=\"display:flex; gap:8px; margin-bottom:16px; background:rgba(15,23,42,0.6); padding:4px; border-radius:12px;\">\n                            <button type=\"button\" class=\"tab-btn active\" id=\"tabFileBtn\" onclick=\"switchTab('file')\" style=\"flex:1; padding:10px; border:none; background:#f59e0b; color:#fff; font-weight:600; border-radius:8px; cursor:pointer;\">📁 Dosya</button>\n                            <button type=\"button\" class=\"tab-btn\" id=\"tabUrlBtn\" onclick=\"switchTab('url')\" style=\"flex:1; padding:10px; border:none; background:transparent; color:#94a3b8; font-weight:600; border-radius:8px; cursor:pointer;\">🔗 Link</button>\n                            <button type=\"button\" class=\"tab-btn\" id=\"tabAiBtn\" onclick=\"switchTab('ai')\" style=\"flex:1; padding:10px; border:none; background:transparent; color:#94a3b8; font-weight:600; border-radius:8px; cursor:pointer;\">🤖 AI Anahtar</button>\n                        </div>\n\n                        <form id=\"uploadForm\">\n                            <div class=\"input-group\">\n                                <label>Gönderen Adınız (Opsiyonel):</label>\n                                <input type=\"text\" id=\"senderName\" placeholder=\"Örn: Bilgisayarım / Telefonum\" value=\"Web Browser\">\n                            </div>\n\n                            <div class=\"input-group\">\n                                <label>Güvenlik Kodu (Alıcı Cihazdaki 6 Haneli Kod):</label>\n                                <input type=\"text\" id=\"pairingCode\" placeholder=\"Örn: 839-214\" maxlength=\"7\" value=\"" + WifiTransferManager.this.getPairingCode() + "\">\n                            </div>\n\n                            <div id=\"tabFile\" class=\"tab-content\">\n                                <div class=\"drop-zone\" id=\"dropZone\" onclick=\"document.getElementById('fileInput').click()\">\n                                    <div style=\"font-size: 40px; margin-bottom: 8px;\">📂</div>\n                                    <p id=\"filePrompt\">Dosyayı buraya sürükleyin veya <span>seçmek için tıklayın</span></p>\n                                    <input type=\"file\" id=\"fileInput\" name=\"file\">\n                                </div>\n                            </div>\n\n                            <div id=\"tabUrl\" class=\"tab-content\" style=\"display:none;\">\n                                <div class=\"input-group\">\n                                    <label>M3U veya JSON Liste Web Bağlantısı (URL):</label>\n                                    <input type=\"text\" id=\"playlistUrl\" placeholder=\"https://sunucu.com/liste.m3u\">\n                                </div>\n                                <div class=\"input-group\">\n                                    <label>Liste Adı (Opsiyonel):</label>\n                                    <input type=\"text\" id=\"listName\" placeholder=\"Örn: Spor & Film Kanalları\">\n                                </div>\n                            </div>\n\n                            <div id=\"tabAi\" class=\"tab-content\" style=\"display:none;\">\n                                <div class=\"input-group\">\n                                    <label>Google Gemini API Anahtarı (Ücretsiz: aistudio.google.com/apikey):</label>\n                                    <input type=\"text\" id=\"geminiApiKey\" placeholder=\"AIzaSy...\">\n                                </div>\n                                <div class=\"input-group\">\n                                    <label>Groq Whisper API Anahtarı (Opsiyonel: console.groq.com/keys):</label>\n                                    <input type=\"text\" id=\"groqApiKey\" placeholder=\"gsk_...\">\n                                </div>\n                            </div>\n\n                            <button type=\"submit\" class=\"btn-submit\" id=\"btnSubmit\">Gönderimi Başlat</button>\n\n                            <div class=\"progress-bar\" id=\"progressBar\">\n                                <div class=\"progress-fill\" id=\"progressFill\"></div>\n                            </div>\n                            <div class=\"status-msg\" id=\"statusMsg\"></div>\n                        </form>\n                    </div>\n\n                    <script>\n                        let currentTab = 'file';\n                        function switchTab(tab) {\n                            currentTab = tab;\n                            document.getElementById('tabFileBtn').style.background = tab === 'file' ? '#f59e0b' : 'transparent';\n                            document.getElementById('tabFileBtn').style.color = tab === 'file' ? '#fff' : '#94a3b8';\n                            document.getElementById('tabUrlBtn').style.background = tab === 'url' ? '#f59e0b' : 'transparent';\n                            document.getElementById('tabUrlBtn').style.color = tab === 'url' ? '#fff' : '#94a3b8';\n                            document.getElementById('tabAiBtn').style.background = tab === 'ai' ? '#f59e0b' : 'transparent';\n                            document.getElementById('tabAiBtn').style.color = tab === 'ai' ? '#fff' : '#94a3b8';\n                            document.getElementById('tabFile').style.display = tab === 'file' ? 'block' : 'none';\n                            document.getElementById('tabUrl').style.display = tab === 'url' ? 'block' : 'none';\n                            document.getElementById('tabAi').style.display = tab === 'ai' ? 'block' : 'none';\n                        }\n                        const dropZone = document.getElementById('dropZone');\n                        const fileInput = document.getElementById('fileInput');\n                        const filePrompt = document.getElementById('filePrompt');\n                        const uploadForm = document.getElementById('uploadForm');\n                        const btnSubmit = document.getElementById('btnSubmit');\n                        const progressBar = document.getElementById('progressBar');\n                        const progressFill = document.getElementById('progressFill');\n                        const statusMsg = document.getElementById('statusMsg');\n\n                        fileInput.addEventListener('change', () => {\n                            if (fileInput.files.length > 0) {\n                                filePrompt.innerHTML = 'Seçilen Dosya: <b>' + fileInput.files[0].name + '</b> (' + (fileInput.files[0].size / 1024 / 1024).toFixed(2) + ' MB)';\n                            }\n                        });\n\n                        dropZone.addEventListener('dragover', (e) => { e.preventDefault(); dropZone.classList.add('dragover'); });\n                        dropZone.addEventListener('dragleave', () => { dropZone.classList.remove('dragover'); });\n                        dropZone.addEventListener('drop', (e) => {\n                            e.preventDefault();\n                            dropZone.classList.remove('dragover');\n                            if (e.dataTransfer.files.length > 0) {\n                                fileInput.files = e.dataTransfer.files;\n                                filePrompt.innerHTML = 'Seçilen Dosya: <b>' + fileInput.files[0].name + '</b> (' + (fileInput.files[0].size / 1024 / 1024).toFixed(2) + ' MB)';\n                            }\n                        });\n\n                        uploadForm.addEventListener('submit', (e) => {\n                            e.preventDefault();\n                            const formData = new FormData();\n                            formData.append('senderName', document.getElementById('senderName').value || 'Web Browser');\n                            formData.append('pairingCode', document.getElementById('pairingCode').value || '');\n\n                            if (currentTab === 'ai') {\n                                const geminiKey = document.getElementById('geminiApiKey').value.trim();\n                                const groqKey = document.getElementById('groqApiKey').value.trim();\n                                if (!geminiKey && !groqKey) {\n                                    alert('Lütfen Gemini veya Groq API anahtarından en az birini girin.');\n                                    return;\n                                }\n                                btnSubmit.disabled = true;\n                                btnSubmit.innerText = 'Kaydediliyor...';\n                                fetch('/api/ai-key', {\n                                    method: 'POST',\n                                    headers: { 'Content-Type': 'application/json' },\n                                    body: JSON.stringify({\n                                        pairingCode: document.getElementById('pairingCode').value || '',\n                                        geminiKey: geminiKey,\n                                        groqKey: groqKey\n                                    })\n                                }).then(r => r.json().then(d => ({ ok: r.ok, data: d }))).then(res => {\n                                    btnSubmit.disabled = false;\n                                    btnSubmit.innerText = 'Gönderimi Başlat';\n                                    if (res.ok) {\n                                        statusMsg.innerHTML = '<span style=\"color:#10b981; font-weight:600;\">✅ AI Altyazı API anahtarı Güneş TV cihazına şifreli olarak kaydedildi!</span>';\n                                    } else {\n                                        statusMsg.innerHTML = '<span style=\"color:#ef4444; font-weight:600;\">❌ ' + (res.data.error || 'Hata oluştu') + '</span>';\n                                    }\n                                }).catch(() => {\n                                    btnSubmit.disabled = false;\n                                    btnSubmit.innerText = 'Gönderimi Başlat';\n                                    statusMsg.innerHTML = '<span style=\"color:#ef4444; font-weight:600;\">❌ Bağlantı hatası oluştu.</span>';\n                                });\n                                return;\n                            }\n\n                            if (currentTab === 'file') {\n                                if (!fileInput.files || fileInput.files.length === 0) {\n                                    alert('Lütfen gönderilecek bir dosya seçin.');\n                                    return;\n                                }\n                                const file = fileInput.files[0];\n                                formData.append('file', file, file.name);\n                            } else {\n                                const url = document.getElementById('playlistUrl').value.trim();\n                                if (!url) {\n                                    alert('Lütfen geçerli bir M3U veya JSON URL adresi girin.');\n                                    return;\n                                }\n                                const listName = document.getElementById('listName').value.trim() || 'Web Kanal Listesi';\n                                const payload = JSON.stringify({ type: 'URL', url: url, listName: listName });\n                                const blob = new Blob([payload], { type: 'application/json' });\n                                formData.append('file', blob, 'playlist_link.url');\n                            }\n\n                            btnSubmit.disabled = true;\n                            btnSubmit.innerText = 'Gönderiliyor...';\n                            progressBar.style.display = 'block';\n                            statusMsg.innerText = 'Alıcı cihazdaki onay bekleniyor...';\n\n                            const xhr = new XMLHttpRequest();\n                            xhr.open('POST', '/api/upload', true);\n\n                            xhr.upload.onprogress = (e) => {\n                                if (e.lengthComputable) {\n                                    const percent = Math.round((e.loaded / e.total) * 100);\n                                    progressFill.style.width = percent + '%';\n                                    statusMsg.innerText = 'Aktarılıyor: ' + percent + '%';\n                                }\n                            };\n\n                            xhr.onload = () => {\n                                btnSubmit.disabled = false;\n                                btnSubmit.innerText = 'Gönderimi Başlat';\n                                if (xhr.status === 200) {\n                                    statusMsg.innerHTML = '<span style=\"color:#10b981; font-weight:600;\">✅ Dosya başarıyla alıcı cihaza gönderildi!</span>';\n                                } else {\n                                    let err = 'Gönderim başarısız.';\n                                    try { err = JSON.parse(xhr.responseText).error || err; } catch(e){}\n                                    statusMsg.innerHTML = '<span style=\"color:#ef4444; font-weight:600;\">❌ ' + err + '</span>';\n                                }\n                            };\n\n                            xhr.onerror = () => {\n                                btnSubmit.disabled = false;\n                                btnSubmit.innerText = 'Gönderimi Başlat';\n                                statusMsg.innerHTML = '<span style=\"color:#ef4444; font-weight:600;\">❌ Bağlantı hatası oluştu.</span>';\n                            };\n\n                            xhr.send(formData);\n                        });\n                    </script>\n                </body>\n                </html>\n            "));
            Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse, "newFixedLengthResponse(...)");
            return responseNewFixedLengthResponse;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r6v17, types: [T, java.io.File] */
        /* JADX WARN: Type inference failed for: r6v22, types: [T, java.io.File] */
        private final NanoHTTPD.Response handleFileUpload(NanoHTTPD.IHTTPSession session) throws JSONException {
            String string;
            String str;
            String strReplace$default;
            HashMap map = new HashMap();
            HashMap map2 = new HashMap();
            try {
                session.parseBody(map);
                Map<String, List<String>> parameters = session.getParameters();
                Intrinsics.checkNotNullExpressionValue(parameters, "getParameters(...)");
                for (Map.Entry<String, List<String>> entry : parameters.entrySet()) {
                    String key = entry.getKey();
                    List<String> value = entry.getValue();
                    Intrinsics.checkNotNull(value);
                    if (!value.isEmpty()) {
                        map2.put(key, value.get(0));
                    }
                }
                String str2 = (String) map2.get("pairingCode");
                if (str2 == null || (strReplace$default = StringsKt.replace$default(str2, "-", "", false, 4, (Object) null)) == null || (string = StringsKt.trim((CharSequence) strReplace$default).toString()) == null) {
                    string = "";
                }
                String string2 = StringsKt.trim((CharSequence) StringsKt.replace$default(WifiTransferManager.this.getPairingCode(), "-", "", false, 4, (Object) null)).toString();
                if (string.length() > 0 && !Intrinsics.areEqual(string, string2)) {
                    NanoHTTPD.Response responseNewFixedLengthResponse = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.UNAUTHORIZED, "application/json", new JSONObject().put("error", "Geçersiz güvenlik/eşleşme kodu! Alıcı cihazdaki 6 haneli kodu kontrol edin.").toString());
                    Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse, "newFixedLengthResponse(...)");
                    return responseNewFixedLengthResponse;
                }
                String str3 = (String) map2.get("senderName");
                if (str3 != null && StringsKt.isBlank(str3)) {
                }
                String str4 = (String) map.get("file");
                if (str4 == null) {
                    Collection collectionValues = map.values();
                    Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
                    str4 = (String) CollectionsKt.firstOrNull(collectionValues);
                }
                if (str4 == null) {
                    NanoHTTPD.Response responseNewFixedLengthResponse2 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.BAD_REQUEST, "application/json", new JSONObject().put("error", "Dosya bulunamadı").toString());
                    Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse2, "newFixedLengthResponse(...)");
                    return responseNewFixedLengthResponse2;
                }
                File file = new File(str4);
                String str5 = (String) map2.get("file");
                if (str5 == null && (str5 = (String) map2.get("filename")) == null) {
                    String str6 = session.getHeaders().get("content-disposition");
                    String strExtractFilenameFromContentDisposition = str6 != null ? extractFilenameFromContentDisposition(str6) : null;
                    if (strExtractFilenameFromContentDisposition == null) {
                        str5 = "transferred_file_" + System.currentTimeMillis();
                        str = str5;
                    } else {
                        str = strExtractFilenameFromContentDisposition;
                    }
                } else {
                    str = str5;
                }
                file.length();
                TransferredFileType transferredFileTypeDetectFileType = WifiTransferManager.INSTANCE.detectFileType(str, file);
                File receivedFilesDirectory = WifiTransferManager.this.getReceivedFilesDirectory();
                if (!receivedFilesDirectory.exists()) {
                    receivedFilesDirectory.mkdirs();
                }
                Ref.ObjectRef objectRef = new Ref.ObjectRef();
                objectRef.element = new File(receivedFilesDirectory, str);
                try {
                    File parentFile = ((File) objectRef.element).getParentFile();
                    if (parentFile != null) {
                        parentFile.mkdirs();
                    }
                    FilesKt.copyTo$default(file, (File) objectRef.element, true, 0, 4, null);
                } catch (Exception e) {
                    Log.w(WifiTransferManager.TAG, "Failed to copy file to primary destination " + objectRef.element + ", attempting fallback storage", e);
                    try {
                        File externalFilesDir = WifiTransferManager.this.context.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
                        if (externalFilesDir == null) {
                            externalFilesDir = new File(WifiTransferManager.this.context.getFilesDir(), WifiTransferManager.RECEIVED_FOLDER_NAME);
                        }
                        externalFilesDir.mkdirs();
                        objectRef.element = new File(externalFilesDir, str);
                        FilesKt.copyTo$default(file, (File) objectRef.element, true, 0, 4, null);
                    } catch (Exception e2) {
                        Log.e(WifiTransferManager.TAG, "Failed to copy file to fallback destination", e2);
                        NanoHTTPD.Response responseNewFixedLengthResponse3 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.INTERNAL_ERROR, "application/json", new JSONObject().put("error", "Kayıt hatası: " + e.getLocalizedMessage()).toString());
                        Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse3, "newFixedLengthResponse(...)");
                        return responseNewFixedLengthResponse3;
                    }
                }
                BuildersKt__Builders_commonKt.launch$default(WifiTransferManager.this.scope, Dispatchers.getMain(), null, new WifiTransferManager$TransferHttpServer$handleFileUpload$2(WifiTransferManager.this, objectRef, transferredFileTypeDetectFileType, str, null), 2, null);
                JSONObject jSONObject = new JSONObject();
                jSONObject.put(FirebaseAnalytics.Param.SUCCESS, true);
                jSONObject.put("message", "Dosya başarıyla aktarıldı.");
                jSONObject.put("fileName", str);
                NanoHTTPD.Response responseNewFixedLengthResponse4 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.OK, "application/json", jSONObject.toString());
                Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse4, "newFixedLengthResponse(...)");
                return responseNewFixedLengthResponse4;
            } catch (Exception e3) {
                Log.e(WifiTransferManager.TAG, "Error parsing upload body", e3);
                NanoHTTPD.Response responseNewFixedLengthResponse5 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.BAD_REQUEST, "application/json", new JSONObject().put("error", "Dosya verisi okunamadı").toString());
                Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse5, "newFixedLengthResponse(...)");
                return responseNewFixedLengthResponse5;
            }
        }

        private final NanoHTTPD.Response handleAiKeySave(NanoHTTPD.IHTTPSession session) throws JSONException, NanoHTTPD.ResponseException, IOException {
            HashMap map = new HashMap();
            session.parseBody(map);
            String str = (String) map.get("postData");
            if (str == null) {
                str = "";
            }
            String str2 = str;
            if (StringsKt.isBlank(str2)) {
                str2 = "{}";
            }
            JSONObject jSONObject = new JSONObject(str2);
            String strOptString = jSONObject.optString("pairingCode");
            Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
            String string = StringsKt.trim((CharSequence) StringsKt.replace$default(strOptString, "-", "", false, 4, (Object) null)).toString();
            String string2 = StringsKt.trim((CharSequence) StringsKt.replace$default(WifiTransferManager.this.getPairingCode(), "-", "", false, 4, (Object) null)).toString();
            if (string.length() > 0 && !Intrinsics.areEqual(string, string2)) {
                NanoHTTPD.Response responseNewFixedLengthResponse = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.UNAUTHORIZED, "application/json", new JSONObject().put("error", "Geçersiz 6 haneli güvenlik kodu!").toString());
                Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse, "newFixedLengthResponse(...)");
                return responseNewFixedLengthResponse;
            }
            String strOptString2 = jSONObject.optString("geminiKey");
            Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
            String string3 = StringsKt.trim((CharSequence) strOptString2).toString();
            String strOptString3 = jSONObject.optString("groqKey");
            Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
            String string4 = StringsKt.trim((CharSequence) strOptString3).toString();
            String str3 = string3;
            if (str3.length() == 0 && string4.length() == 0) {
                NanoHTTPD.Response responseNewFixedLengthResponse2 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.BAD_REQUEST, "application/json", new JSONObject().put("error", "API anahtarı boş olamaz.").toString());
                Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse2, "newFixedLengthResponse(...)");
                return responseNewFixedLengthResponse2;
            }
            if (str3.length() > 0) {
                AiSubtitleSettingsManager.INSTANCE.saveGeminiApiKey(WifiTransferManager.this.context, string3);
                AiSubtitleSettingsManager.INSTANCE.setProvider(WifiTransferManager.this.context, AiSubtitleSettingsManager.Provider.GEMINI_API);
            }
            if (string4.length() > 0) {
                AiSubtitleSettingsManager.INSTANCE.saveGroqApiKey(WifiTransferManager.this.context, string4);
                if (str3.length() == 0) {
                    AiSubtitleSettingsManager.INSTANCE.setProvider(WifiTransferManager.this.context, AiSubtitleSettingsManager.Provider.GROQ_WHISPER);
                }
            }
            BuildersKt__Builders_commonKt.launch$default(WifiTransferManager.this.scope, Dispatchers.getMain(), null, new WifiTransferManager$TransferHttpServer$handleAiKeySave$1(WifiTransferManager.this, null), 2, null);
            NanoHTTPD.Response responseNewFixedLengthResponse3 = NanoHTTPD.newFixedLengthResponse(NanoHTTPD.Response.Status.OK, "application/json", new JSONObject().put(FirebaseAnalytics.Param.SUCCESS, true).toString());
            Intrinsics.checkNotNullExpressionValue(responseNewFixedLengthResponse3, "newFixedLengthResponse(...)");
            return responseNewFixedLengthResponse3;
        }

        private final String extractFilenameFromContentDisposition(String cd) {
            int iIndexOf$default = StringsKt.indexOf$default((CharSequence) cd, "filename=", 0, false, 6, (Object) null);
            if (iIndexOf$default == -1) {
                return null;
            }
            String strSubstring = cd.substring(iIndexOf$default + 9);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
            String string = StringsKt.trim((CharSequence) strSubstring).toString();
            if (StringsKt.startsWith$default(string, "\"", false, 2, (Object) null) && StringsKt.endsWith$default(string, "\"", false, 2, (Object) null)) {
                string = string.substring(1, string.length() - 1);
                Intrinsics.checkNotNullExpressionValue(string, "substring(...)");
            }
            return new File(string).getName();
        }
    }
}
