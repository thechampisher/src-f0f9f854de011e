package org.mozilla.geckoview;

import androidx.webkit.ProxyConfig;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.net.InetAddress;
import java.nio.ByteBuffer;
import java.util.Locale;
import org.mozilla.gecko.GeckoThread;
import org.mozilla.gecko.annotation.WrapForJNI;

/* JADX INFO: loaded from: classes8.dex */
public class GeckoWebExecutor {

    @WrapForJNI
    public static final int FETCH_FLAGS_ANONYMOUS = 1;
    public static final int FETCH_FLAGS_NONE = 0;

    @WrapForJNI
    public static final int FETCH_FLAGS_NO_REDIRECTS = 2;

    @WrapForJNI
    public static final int FETCH_FLAGS_PRIVATE = 8;

    @WrapForJNI
    public static final int FETCH_FLAGS_STREAM_FAILURE_TEST = 1024;
    private final GeckoRuntime mRuntime;

    @Retention(RetentionPolicy.SOURCE)
    public @interface FetchFlags {
    }

    @WrapForJNI(dispatchTo = "gecko", stubName = "Fetch")
    private static native void nativeFetch(WebRequest webRequest, int i, GeckoResult<WebResponse> geckoResult);

    @WrapForJNI(dispatchTo = "gecko", stubName = "Resolve")
    private static native void nativeResolve(String str, GeckoResult<InetAddress[]> geckoResult);

    @WrapForJNI(calledFrom = "gecko", exceptionMode = "nsresult")
    private static ByteBuffer createByteBuffer(int i) {
        return ByteBuffer.allocateDirect(i);
    }

    public GeckoWebExecutor(GeckoRuntime geckoRuntime) {
        this.mRuntime = geckoRuntime;
    }

    public GeckoResult<WebResponse> fetch(WebRequest webRequest) {
        return fetch(webRequest, 0);
    }

    public GeckoResult<WebResponse> fetch(WebRequest webRequest, int i) throws Throwable {
        if (webRequest.body != null && !webRequest.body.isDirect()) {
            throw new IllegalArgumentException("Request body must be a direct ByteBuffer");
        }
        if (webRequest.cacheMode < 1 || webRequest.cacheMode > 6) {
            throw new IllegalArgumentException("Unknown cache mode");
        }
        String lowerCase = webRequest.uri.toLowerCase(Locale.ROOT);
        if (!lowerCase.startsWith(ProxyConfig.MATCH_HTTP) && !lowerCase.startsWith("blob")) {
            StringBuilder sb = new StringBuilder("Unsupported URI scheme: ");
            if (lowerCase.length() > 10) {
                lowerCase = lowerCase.substring(0, 10);
            }
            sb.append(lowerCase);
            throw new IllegalArgumentException(sb.toString());
        }
        GeckoResult<WebResponse> geckoResult = new GeckoResult<>();
        if (GeckoThread.isStateAtLeast(GeckoThread.State.PROFILE_READY)) {
            nativeFetch(webRequest, i, geckoResult);
            return geckoResult;
        }
        GeckoThread.queueNativeCallUntil(GeckoThread.State.PROFILE_READY, this, "nativeFetch", WebRequest.class, webRequest, Integer.valueOf(i), GeckoResult.class, geckoResult);
        return geckoResult;
    }

    public GeckoResult<InetAddress[]> resolve(String str) throws Throwable {
        GeckoResult<InetAddress[]> geckoResult = new GeckoResult<>();
        if (GeckoThread.isStateAtLeast(GeckoThread.State.PROFILE_READY)) {
            nativeResolve(str, geckoResult);
            return geckoResult;
        }
        GeckoThread.queueNativeCallUntil(GeckoThread.State.PROFILE_READY, this, "nativeResolve", String.class, str, GeckoResult.class, geckoResult);
        return geckoResult;
    }

    public void speculativeConnect(String str) {
        GeckoThread.speculativeConnect(str);
    }
}
