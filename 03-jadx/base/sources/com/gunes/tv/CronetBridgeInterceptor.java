package com.gunes.tv;

import android.content.Context;
import android.util.Log;
import android.webkit.CookieManager;
import androidx.browser.trusted.sharing.ShareTarget;
import com.google.common.net.HttpHeaders;
import java.io.ByteArrayInputStream;
import java.io.FilterInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.PushbackInputStream;
import java.net.HttpURLConnection;
import java.net.URLConnection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import java.util.concurrent.atomic.AtomicReference;
import java.util.zip.GZIPInputStream;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import okhttp3.Headers;
import okhttp3.HttpUrl;
import okhttp3.Interceptor;
import okhttp3.MediaType;
import okhttp3.Protocol;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import okio.Buffer;
import okio.Okio;
import org.chromium.net.CronetEngine;

/* JADX INFO: compiled from: CronetNetworkEngine.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0007\u0018\u0000 \u00152\u00020\u0001:\u0001\u0015B\u0013\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tH\u0016J<\u0010\n\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00102\u0012\b\u0002\u0010\u0012\u001a\f\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0018\u00010\u0013H\u0002R\u0010\u0010\u0002\u001a\u0004\u0018\u00010\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/CronetBridgeInterceptor;", "Lokhttp3/Interceptor;", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "intercept", "Lokhttp3/Response;", "chain", "Lokhttp3/Interceptor$Chain;", "executeWithCronet", "engine", "Lorg/chromium/net/CronetEngine;", "initialRequest", "Lokhttp3/Request;", "connectTimeoutMs", "", "readTimeoutMs", "activeConnRef", "Ljava/util/concurrent/atomic/AtomicReference;", "Ljava/net/HttpURLConnection;", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class CronetBridgeInterceptor implements Interceptor {
    private static final int MAX_REDIRECTS = 6;
    private static final String TAG = "CronetBridge";
    private final Context context;
    public static final int $stable = 8;
    private static final ExecutorService cronetExecutor = Executors.newCachedThreadPool(new ThreadFactory() { // from class: com.gunes.tv.CronetBridgeInterceptor$$ExternalSyntheticLambda0
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return CronetBridgeInterceptor.cronetExecutor$lambda$0(runnable);
        }
    });

    /* JADX WARN: Multi-variable type inference failed */
    public CronetBridgeInterceptor() {
        this(null, 1, 0 == true ? 1 : 0);
    }

    public CronetBridgeInterceptor(Context context) {
        this.context = context;
    }

    public /* synthetic */ CronetBridgeInterceptor(Context context, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? null : context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Thread cronetExecutor$lambda$0(Runnable runnable) {
        Thread thread = new Thread(runnable, "CronetBridgeWorker");
        thread.setDaemon(true);
        return thread;
    }

    @Override // okhttp3.Interceptor
    public Response intercept(Interceptor.Chain chain) {
        Intrinsics.checkNotNullParameter(chain, "chain");
        final Request request = chain.request();
        HttpUrl httpUrlUrl = request.url();
        String lowerCase = httpUrlUrl.host().toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (Intrinsics.areEqual(lowerCase, "127.0.0.1") || Intrinsics.areEqual(lowerCase, "localhost") || CronetNetworkEngine.INSTANCE.getCronetBypassHosts().contains(lowerCase) || AppHttpSecurityKt.shouldBypassTlsValidation(httpUrlUrl.scheme(), lowerCase) || (!Intrinsics.areEqual(request.method(), ShareTarget.METHOD_GET) && !Intrinsics.areEqual(request.method(), "HEAD") && !Intrinsics.areEqual(request.method(), "POST"))) {
            return chain.proceed(request);
        }
        CronetNetworkEngine cronetNetworkEngine = CronetNetworkEngine.INSTANCE;
        Context appContext = this.context;
        if (appContext == null) {
            appContext = GunesTvApp.INSTANCE.getAppContext();
        }
        final CronetEngine orCreateEngine = cronetNetworkEngine.getOrCreateEngine(appContext);
        if (orCreateEngine == null) {
            return chain.proceed(request);
        }
        final int iCoerceAtLeast = RangesKt.coerceAtLeast(chain.getConnectTimeoutMillis(), 3000);
        final int iCoerceAtLeast2 = RangesKt.coerceAtLeast(chain.readTimeoutMillis(), 4000);
        long jCoerceIn = RangesKt.coerceIn(((long) iCoerceAtLeast) + 2000, 4000L, 10000L);
        final AtomicReference atomicReference = new AtomicReference();
        Future futureSubmit = cronetExecutor.submit(new Callable() { // from class: com.gunes.tv.CronetBridgeInterceptor$$ExternalSyntheticLambda1
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return this.f$0.executeWithCronet(orCreateEngine, request, iCoerceAtLeast, iCoerceAtLeast2, atomicReference);
            }
        });
        Unit unit = null;
        try {
            try {
                Object obj = futureSubmit.get(jCoerceIn, TimeUnit.MILLISECONDS);
                Intrinsics.checkNotNullExpressionValue(obj, "get(...)");
                return (Response) obj;
            } catch (Throwable th) {
                Result.Companion companion = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
                ConcurrentHashMap.KeySetView<String, Boolean> cronetBypassHosts = CronetNetworkEngine.INSTANCE.getCronetBypassHosts();
                Intrinsics.checkNotNullExpressionValue(cronetBypassHosts, "<get-cronetBypassHosts>(...)");
                cronetBypassHosts.add(lowerCase);
                return chain.proceed(request);
            }
        } catch (ExecutionException e) {
            if (e.getCause() == null) {
            }
            try {
                Result.Companion companion2 = Result.INSTANCE;
                HttpURLConnection httpURLConnection = (HttpURLConnection) atomicReference.get();
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                    unit = Unit.INSTANCE;
                }
                Result.m11376constructorimpl(unit);
            } catch (Throwable th2) {
                Result.Companion companion3 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
            ConcurrentHashMap.KeySetView<String, Boolean> cronetBypassHosts2 = CronetNetworkEngine.INSTANCE.getCronetBypassHosts();
            Intrinsics.checkNotNullExpressionValue(cronetBypassHosts2, "<get-cronetBypassHosts>(...)");
            cronetBypassHosts2.add(lowerCase);
            return chain.proceed(request);
        } catch (TimeoutException unused) {
            futureSubmit.cancel(true);
            try {
                Result.Companion companion4 = Result.INSTANCE;
                HttpURLConnection httpURLConnection2 = (HttpURLConnection) atomicReference.get();
                if (httpURLConnection2 != null) {
                    httpURLConnection2.disconnect();
                    unit = Unit.INSTANCE;
                }
                Result.m11376constructorimpl(unit);
            } catch (Throwable th3) {
                Result.Companion companion5 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th3));
            }
            ConcurrentHashMap.KeySetView<String, Boolean> cronetBypassHosts3 = CronetNetworkEngine.INSTANCE.getCronetBypassHosts();
            Intrinsics.checkNotNullExpressionValue(cronetBypassHosts3, "<get-cronetBypassHosts>(...)");
            cronetBypassHosts3.add(lowerCase);
            Log.w(TAG, "⏱️ Cronet zaman aşımına uğradı (" + jCoerceIn + "ms, host=" + lowerCase + "), OkHttp'ye devrediliyor");
            return chain.proceed(request);
        } catch (Throwable unused2) {
            Result.Companion companion6 = Result.INSTANCE;
            HttpURLConnection httpURLConnection3 = (HttpURLConnection) atomicReference.get();
            if (httpURLConnection3 != null) {
                httpURLConnection3.disconnect();
                unit = Unit.INSTANCE;
            }
            Result.m11376constructorimpl(unit);
            ConcurrentHashMap.KeySetView<String, Boolean> cronetBypassHosts4 = CronetNetworkEngine.INSTANCE.getCronetBypassHosts();
            Intrinsics.checkNotNullExpressionValue(cronetBypassHosts4, "<get-cronetBypassHosts>(...)");
            cronetBypassHosts4.add(lowerCase);
            return chain.proceed(request);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ Response executeWithCronet$default(CronetBridgeInterceptor cronetBridgeInterceptor, CronetEngine cronetEngine, Request request, int i, int i2, AtomicReference atomicReference, int i3, Object obj) {
        if ((i3 & 16) != 0) {
            atomicReference = null;
        }
        return cronetBridgeInterceptor.executeWithCronet(cronetEngine, request, i, i2, atomicReference);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v0 */
    /* JADX WARN: Type inference failed for: r11v1, types: [int] */
    /* JADX WARN: Type inference failed for: r11v33 */
    /* JADX WARN: Type inference failed for: r9v0, types: [okhttp3.Headers] */
    public final Response executeWithCronet(CronetEngine engine, Request initialRequest, int connectTimeoutMs, int readTimeoutMs, AtomicReference<HttpURLConnection> activeConnRef) throws IOException {
        final HttpURLConnection httpURLConnection;
        int responseCode;
        boolean z;
        String str;
        String str2;
        long jLongValue;
        final ByteArrayInputStream errorStream;
        String lowerCase;
        long j;
        PushbackInputStream gZIPInputStream;
        Iterator<String> it;
        boolean z2;
        HttpUrl httpUrlResolve;
        String strMethod;
        Object objM11376constructorimpl;
        String string;
        boolean z3 = false;
        Request requestBuild = initialRequest;
        int i = 0;
        while (true) {
            if (Thread.currentThread().isInterrupted()) {
                throw new IOException("Cronet execution thread interrupted");
            }
            URLConnection uRLConnectionOpenConnection = engine.openConnection(requestBuild.url().url());
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            httpURLConnection.setInstanceFollowRedirects(z3);
            httpURLConnection.setConnectTimeout(RangesKt.coerceAtLeast(connectTimeoutMs, 3000));
            httpURLConnection.setReadTimeout(RangesKt.coerceAtLeast(readTimeoutMs, 4000));
            httpURLConnection.setRequestMethod(requestBuild.method());
            httpURLConnection.setUseCaches(z3);
            httpURLConnection.setDoInput(true);
            if (activeConnRef != null) {
                activeConnRef.set(httpURLConnection);
            }
            ?? Headers = requestBuild.headers();
            int size = Headers.size();
            for (?? r11 = z3; r11 < size; r11++) {
                String strName = Headers.name(r11);
                String strValue = Headers.value(r11);
                if (!StringsKt.equals(strName, HttpHeaders.HOST, true) && !StringsKt.equals(strName, "Connection", true) && !StringsKt.equals(strName, HttpHeaders.ACCEPT_ENCODING, true)) {
                    httpURLConnection.setRequestProperty(strName, strValue);
                }
            }
            RequestBody requestBodyBody = requestBuild.body();
            if (requestBodyBody != null && Intrinsics.areEqual(requestBuild.method(), "POST")) {
                httpURLConnection.setDoOutput(true);
                MediaType contentType = requestBodyBody.getContentType();
                if (contentType != null && (string = contentType.toString()) != null && requestBuild.header("Content-Type") == null) {
                    httpURLConnection.setRequestProperty("Content-Type", string);
                }
                OutputStream outputStream = httpURLConnection.getOutputStream();
                try {
                    OutputStream outputStream2 = outputStream;
                    Buffer buffer = new Buffer();
                    requestBodyBody.writeTo(buffer);
                    Intrinsics.checkNotNull(outputStream2);
                    Buffer.writeTo$default(buffer, outputStream2, 0L, 2, null);
                    CloseableKt.closeFinally(outputStream, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(outputStream, th);
                        throw th2;
                    }
                }
            }
            responseCode = httpURLConnection.getResponseCode();
            if (!CollectionsKt.listOf((Object[]) new Integer[]{301, 302, 303, 307, 308}).contains(Integer.valueOf(responseCode)) || i >= 6) {
                break;
            }
            String headerField = httpURLConnection.getHeaderField("Location");
            httpURLConnection.disconnect();
            String str3 = headerField;
            if (str3 == null || StringsKt.isBlank(str3) || (httpUrlResolve = requestBuild.url().resolve(headerField)) == null) {
                break;
            }
            if (!AppHttpSecurityKt.shouldBypassTlsValidation(httpUrlResolve.scheme(), httpUrlResolve.host())) {
                if (responseCode == 303 || ((responseCode == 301 || responseCode == 302) && Intrinsics.areEqual(requestBuild.method(), "POST"))) {
                    strMethod = ShareTarget.METHOD_GET;
                } else {
                    strMethod = requestBuild.method();
                }
                Request.Builder builderMethod = requestBuild.newBuilder().url(httpUrlResolve).method(strMethod, Intrinsics.areEqual(strMethod, ShareTarget.METHOD_GET) ? null : requestBuild.body());
                if (!StringsKt.equals(httpUrlResolve.host(), requestBuild.url().host(), true)) {
                    builderMethod.removeHeader(HttpHeaders.COOKIE);
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        CronetBridgeInterceptor cronetBridgeInterceptor = this;
                        objM11376constructorimpl = Result.m11376constructorimpl(CookieManager.getInstance().getCookie(httpUrlResolve.getUrl()));
                    } catch (Throwable th3) {
                        Result.Companion companion2 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
                    }
                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                        objM11376constructorimpl = null;
                    }
                    String str4 = (String) objM11376constructorimpl;
                    if (str4 != null) {
                        String str5 = !StringsKt.isBlank(str4) ? str4 : null;
                        if (str5 != null) {
                            builderMethod.header(HttpHeaders.COOKIE, str5);
                        }
                    }
                }
                requestBuild = builderMethod.build();
                i++;
                z3 = false;
            } else {
                throw new IOException("Redirect target requires TLS bypass: " + httpUrlResolve.host());
            }
        }
        Headers.Builder builder = new Headers.Builder();
        Map<String, List<String>> headerFields = httpURLConnection.getHeaderFields();
        if (headerFields != null) {
            Iterator<Map.Entry<String, List<String>>> it2 = headerFields.entrySet().iterator();
            z = false;
            str = null;
            str2 = null;
            jLongValue = -1;
            while (it2.hasNext()) {
                Map.Entry<String, List<String>> next = it2.next();
                String key = next.getKey();
                List<String> value = next.getValue();
                if (key == null || value == null) {
                    it2 = it2;
                } else {
                    Iterator<String> it3 = value.iterator();
                    while (it3.hasNext()) {
                        it2 = it2;
                        String next2 = it3.next();
                        if (next2 != null) {
                            builder.add(key, next2);
                            if (StringsKt.equals(key, "Content-Type", true)) {
                                str = next2;
                            } else if (StringsKt.equals(key, "Content-Encoding", true)) {
                                str2 = next2;
                            } else {
                                it = it3;
                                if (!StringsKt.equals(key, HttpHeaders.CONTENT_RANGE, true)) {
                                    if (StringsKt.equals(key, HttpHeaders.VARY, true)) {
                                        z2 = z;
                                        if (StringsKt.contains((CharSequence) next2, (CharSequence) HttpHeaders.ACCEPT_ENCODING, true)) {
                                            z = true;
                                            it3 = it;
                                        }
                                    } else {
                                        z2 = z;
                                        if (StringsKt.equals(key, "Content-Length", true)) {
                                            Long longOrNull = StringsKt.toLongOrNull(StringsKt.trim((CharSequence) next2).toString());
                                            jLongValue = longOrNull != null ? longOrNull.longValue() : -1L;
                                        }
                                    }
                                    it3 = it;
                                    z = z2;
                                }
                            }
                        } else {
                            it = it3;
                        }
                        z2 = z;
                        it3 = it;
                        z = z2;
                    }
                }
            }
        } else {
            z = false;
            str = null;
            str2 = null;
            jLongValue = -1;
        }
        try {
            if (responseCode >= 400) {
                errorStream = httpURLConnection.getErrorStream();
                if (errorStream == null) {
                    errorStream = new ByteArrayInputStream(new byte[0]);
                }
            } else {
                errorStream = httpURLConnection.getInputStream();
            }
            Intrinsics.checkNotNull(errorStream);
        } catch (Exception unused) {
            errorStream = httpURLConnection.getErrorStream();
            if (errorStream == null) {
                errorStream = new ByteArrayInputStream(new byte[0]);
            }
        }
        if (str != null) {
            lowerCase = str.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        if (lowerCase == null) {
            lowerCase = "";
        }
        String str6 = lowerCase;
        boolean z4 = z;
        boolean z5 = StringsKt.contains$default((CharSequence) str6, (CharSequence) "mpegurl", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, (CharSequence) "text/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, (CharSequence) "json", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, (CharSequence) "xml", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, (CharSequence) "javascript", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, (CharSequence) "html", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, (CharSequence) "vtt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, (CharSequence) "srt", false, 2, (Object) null);
        String str7 = str2;
        boolean z6 = (str7 == null || StringsKt.isBlank(str7) || StringsKt.equals(str2, "identity", true)) ? false : true;
        if (z5 && (z6 || z4)) {
            PushbackInputStream pushbackInputStream = new PushbackInputStream(errorStream, 2);
            byte[] bArr = new byte[2];
            int i2 = pushbackInputStream.read(bArr);
            if (i2 > 0) {
                pushbackInputStream.unread(bArr, 0, i2);
            }
            if (i2 == 2 && bArr[0] == 31 && bArr[1] == -117 && str2 != null && StringsKt.contains((CharSequence) str7, (CharSequence) "gzip", true)) {
                builder.removeAll("Content-Encoding");
                builder.removeAll("Content-Length");
                gZIPInputStream = new GZIPInputStream(pushbackInputStream);
            } else {
                builder.removeAll("Content-Encoding");
                builder.removeAll("Content-Length");
                gZIPInputStream = pushbackInputStream;
            }
            errorStream = gZIPInputStream;
            j = -1;
        } else {
            j = jLongValue;
        }
        ResponseBody responseBodyCreate = ResponseBody.INSTANCE.create(Okio.buffer(Okio.source(new FilterInputStream(errorStream) { // from class: com.gunes.tv.CronetBridgeInterceptor$executeWithCronet$disconnectingStream$1
            @Override // java.io.FilterInputStream, java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
            public void close() {
                HttpURLConnection httpURLConnection2;
                try {
                    super.close();
                    httpURLConnection2 = httpURLConnection;
                    try {
                        Result.Companion companion3 = Result.INSTANCE;
                        CronetBridgeInterceptor$executeWithCronet$disconnectingStream$1 cronetBridgeInterceptor$executeWithCronet$disconnectingStream$1 = this;
                    } catch (Throwable th4) {
                    }
                } finally {
                    httpURLConnection2 = httpURLConnection;
                    try {
                        Result.Companion companion4 = Result.INSTANCE;
                        httpURLConnection2.disconnect();
                        Result.m11376constructorimpl(Unit.INSTANCE);
                    } catch (Throwable th5) {
                        Result.Companion companion5 = Result.INSTANCE;
                        Result.m11376constructorimpl(ResultKt.createFailure(th5));
                    }
                }
            }
        })), str != null ? MediaType.INSTANCE.parse(str) : null, j);
        Response.Builder builderCode = new Response.Builder().request(requestBuild).protocol(Protocol.HTTP_2).code(responseCode);
        String responseMessage = httpURLConnection.getResponseMessage();
        return builderCode.message(responseMessage == null ? "" : responseMessage).headers(builder.build()).body(responseBodyCreate).build();
    }
}
