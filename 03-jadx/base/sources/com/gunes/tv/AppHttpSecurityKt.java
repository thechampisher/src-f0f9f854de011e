package com.gunes.tv;

import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.net.URLConnection;
import java.security.KeyManagementException;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.security.cert.X509Certificate;
import java.util.Locale;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSession;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.X509TrustManager;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import okhttp3.Call;
import okhttp3.ConnectionPool;
import okhttp3.HttpUrl;
import okhttp3.OkHttpClient;
import okhttp3.Request;

/* JADX INFO: compiled from: AppHttpSecurity.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000`\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u0006\u0010\u0015\u001a\u00020\u0016\u001a\u0006\u0010\u0017\u001a\u00020\u0016\u001a\u0006\u0010\u0018\u001a\u00020\u0016\u001a\u0012\u0010\u0019\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u001a\u001a\u00020\u0001H\u0002\u001a\u000e\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u0001\u001a\u0018\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u00012\u0006\u0010 \u001a\u00020\u0001H\u0000\u001a\u0010\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001a\u001a\u00020!H\u0000\u001a\u000e\u0010\"\u001a\u00020#2\u0006\u0010\u001a\u001a\u00020$\u001a\u001f\u0010%\u001a\u00020&2\u0017\u0010'\u001a\u0013\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001c0(¢\u0006\u0002\b)\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"N\u0010\u0002\u001aB\u0012\f\u0012\n \u0004*\u0004\u0018\u00010\u00010\u0001\u0012\f\u0012\n \u0004*\u0004\u0018\u00010\u00050\u0005 \u0004* \u0012\f\u0012\n \u0004*\u0004\u0018\u00010\u00010\u0001\u0012\f\u0012\n \u0004*\u0004\u0018\u00010\u00050\u0005\u0018\u00010\u00030\u0003X\u0082\u0004¢\u0006\u0002\n\u0000\"\u001b\u0010\u0006\u001a\u00020\u00078BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\n\u0010\u000b\u001a\u0004\b\b\u0010\t\"\u001b\u0010\f\u001a\u00020\r8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0010\u0010\u000b\u001a\u0004\b\u000e\u0010\u000f\"\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006*"}, d2 = {"HTTP_SECURITY_TAG", "", "trustedResolverTlsBypassHosts", "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;", "kotlin.jvm.PlatformType", "", "trustAllCertificates", "Ljavax/net/ssl/X509TrustManager;", "getTrustAllCertificates", "()Ljavax/net/ssl/X509TrustManager;", "trustAllCertificates$delegate", "Lkotlin/Lazy;", "unsafeSslSocketFactory", "Ljavax/net/ssl/SSLSocketFactory;", "getUnsafeSslSocketFactory", "()Ljavax/net/ssl/SSLSocketFactory;", "unsafeSslSocketFactory$delegate", "unsafeHostnameVerifier", "Ljavax/net/ssl/HostnameVerifier;", "appSharedConnectionPool", "Lokhttp3/ConnectionPool;", "newSafeOkHttpBuilder", "Lokhttp3/OkHttpClient$Builder;", "newAppOkHttpBuilder", "newLenientOkHttpBuilder", "extractHttpsHost", ImagesContract.URL, "rememberTrustedResolverHostForTemporaryTlsBypass", "", "resolvedUrl", "shouldBypassTlsValidation", "protocol", "host", "Lokhttp3/HttpUrl;", "openAppConnection", "Ljava/net/HttpURLConnection;", "Ljava/net/URL;", "buildTrustedResolverScopedCallFactory", "Lokhttp3/Call$Factory;", "configure", "Lkotlin/Function1;", "Lkotlin/ExtensionFunctionType;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class AppHttpSecurityKt {
    private static final String HTTP_SECURITY_TAG = "AppHttpSecurity";
    private static final ConcurrentHashMap.KeySetView<String, Boolean> trustedResolverTlsBypassHosts = ConcurrentHashMap.newKeySet();
    private static final Lazy trustAllCertificates$delegate = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.AppHttpSecurityKt$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return AppHttpSecurityKt.trustAllCertificates_delegate$lambda$0();
        }
    });
    private static final Lazy unsafeSslSocketFactory$delegate = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.AppHttpSecurityKt$$ExternalSyntheticLambda1
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return AppHttpSecurityKt.unsafeSslSocketFactory_delegate$lambda$0();
        }
    });
    private static final HostnameVerifier unsafeHostnameVerifier = new HostnameVerifier() { // from class: com.gunes.tv.AppHttpSecurityKt$$ExternalSyntheticLambda2
        @Override // javax.net.ssl.HostnameVerifier
        public final boolean verify(String str, SSLSession sSLSession) {
            return AppHttpSecurityKt.unsafeHostnameVerifier$lambda$0(str, sSLSession);
        }
    };
    private static final ConnectionPool appSharedConnectionPool = new ConnectionPool(32, 5, TimeUnit.MINUTES);

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean unsafeHostnameVerifier$lambda$0(String str, SSLSession sSLSession) {
        return true;
    }

    private static final X509TrustManager getTrustAllCertificates() {
        return (X509TrustManager) trustAllCertificates$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v0, types: [com.gunes.tv.AppHttpSecurityKt$trustAllCertificates$2$1] */
    public static final AppHttpSecurityKt$trustAllCertificates$2$1 trustAllCertificates_delegate$lambda$0() {
        return new X509TrustManager() { // from class: com.gunes.tv.AppHttpSecurityKt$trustAllCertificates$2$1
            @Override // javax.net.ssl.X509TrustManager
            public void checkClientTrusted(X509Certificate[] chain, String authType) {
                Intrinsics.checkNotNullParameter(chain, "chain");
                Intrinsics.checkNotNullParameter(authType, "authType");
            }

            @Override // javax.net.ssl.X509TrustManager
            public void checkServerTrusted(X509Certificate[] chain, String authType) {
                Intrinsics.checkNotNullParameter(chain, "chain");
                Intrinsics.checkNotNullParameter(authType, "authType");
            }

            @Override // javax.net.ssl.X509TrustManager
            public X509Certificate[] getAcceptedIssuers() {
                return new X509Certificate[0];
            }
        };
    }

    private static final SSLSocketFactory getUnsafeSslSocketFactory() {
        Object value = unsafeSslSocketFactory$delegate.getValue();
        Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
        return (SSLSocketFactory) value;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final SSLSocketFactory unsafeSslSocketFactory_delegate$lambda$0() throws NoSuchAlgorithmException, KeyManagementException {
        SSLContext sSLContext = SSLContext.getInstance("TLS");
        sSLContext.init(null, new X509TrustManager[]{getTrustAllCertificates()}, new SecureRandom());
        return sSLContext.getSocketFactory();
    }

    public static final OkHttpClient.Builder newSafeOkHttpBuilder() {
        return new OkHttpClient.Builder().connectionPool(appSharedConnectionPool).dns(FastIpv4FirstDns.INSTANCE);
    }

    public static final OkHttpClient.Builder newAppOkHttpBuilder() {
        return newSafeOkHttpBuilder();
    }

    public static final OkHttpClient.Builder newLenientOkHttpBuilder() {
        return newSafeOkHttpBuilder().sslSocketFactory(getUnsafeSslSocketFactory(), getTrustAllCertificates()).hostnameVerifier(unsafeHostnameVerifier);
    }

    private static final String extractHttpsHost(String str) {
        String lowerCase;
        String str2;
        try {
            URI uri = new URI(str);
            String host = uri.getHost();
            if (host != null) {
                lowerCase = host.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            } else {
                lowerCase = null;
            }
            if (!StringsKt.equals(uri.getScheme(), ProxyConfig.MATCH_HTTPS, true) || (str2 = lowerCase) == null || StringsKt.isBlank(str2)) {
                return null;
            }
            return lowerCase;
        } catch (Exception unused) {
        }
    }

    public static final void rememberTrustedResolverHostForTemporaryTlsBypass(String resolvedUrl) {
        Intrinsics.checkNotNullParameter(resolvedUrl, "resolvedUrl");
        String strExtractHttpsHost = extractHttpsHost(resolvedUrl);
        if (strExtractHttpsHost == null) {
            return;
        }
        ConcurrentHashMap.KeySetView<String, Boolean> trustedResolverTlsBypassHosts2 = trustedResolverTlsBypassHosts;
        Intrinsics.checkNotNullExpressionValue(trustedResolverTlsBypassHosts2, "trustedResolverTlsBypassHosts");
        trustedResolverTlsBypassHosts2.add(strExtractHttpsHost);
    }

    public static final boolean shouldBypassTlsValidation(String protocol, String host) {
        Intrinsics.checkNotNullParameter(protocol, "protocol");
        Intrinsics.checkNotNullParameter(host, "host");
        if (!StringsKt.equals(protocol, ProxyConfig.MATCH_HTTPS, true)) {
            return false;
        }
        ConcurrentHashMap.KeySetView<String, Boolean> keySetView = trustedResolverTlsBypassHosts;
        String lowerCase = host.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return keySetView.contains(lowerCase);
    }

    public static final boolean shouldBypassTlsValidation(HttpUrl url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return shouldBypassTlsValidation(url.scheme(), url.host());
    }

    public static final HttpURLConnection openAppConnection(URL url) throws IOException {
        Intrinsics.checkNotNullParameter(url, "url");
        URLConnection uRLConnectionOpenConnection = url.openConnection();
        String host = url.getHost();
        if (host != null) {
            String protocol = url.getProtocol();
            Intrinsics.checkNotNullExpressionValue(protocol, "getProtocol(...)");
            if (shouldBypassTlsValidation(protocol, host) && (uRLConnectionOpenConnection instanceof HttpsURLConnection)) {
                HttpsURLConnection httpsURLConnection = (HttpsURLConnection) uRLConnectionOpenConnection;
                httpsURLConnection.setSSLSocketFactory(getUnsafeSslSocketFactory());
                httpsURLConnection.setHostnameVerifier(unsafeHostnameVerifier);
            }
        }
        Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
        return (HttpURLConnection) uRLConnectionOpenConnection;
    }

    public static final Call.Factory buildTrustedResolverScopedCallFactory(Function1<? super OkHttpClient.Builder, Unit> configure) {
        Intrinsics.checkNotNullParameter(configure, "configure");
        OkHttpClient.Builder builderNewSafeOkHttpBuilder = newSafeOkHttpBuilder();
        configure.invoke(builderNewSafeOkHttpBuilder);
        final OkHttpClient okHttpClientBuild = builderNewSafeOkHttpBuilder.build();
        OkHttpClient.Builder builderNewSafeOkHttpBuilder2 = newSafeOkHttpBuilder();
        configure.invoke(builderNewSafeOkHttpBuilder2);
        final OkHttpClient okHttpClientBuild2 = builderNewSafeOkHttpBuilder2.sslSocketFactory(getUnsafeSslSocketFactory(), getTrustAllCertificates()).hostnameVerifier(unsafeHostnameVerifier).build();
        return new Call.Factory() { // from class: com.gunes.tv.AppHttpSecurityKt.buildTrustedResolverScopedCallFactory.1
            @Override // okhttp3.Call.Factory
            public Call newCall(Request request) {
                Intrinsics.checkNotNullParameter(request, "request");
                if (AppHttpSecurityKt.shouldBypassTlsValidation(request.url())) {
                    return okHttpClientBuild2.newCall(request);
                }
                return okHttpClientBuild.newCall(request);
            }
        };
    }
}
