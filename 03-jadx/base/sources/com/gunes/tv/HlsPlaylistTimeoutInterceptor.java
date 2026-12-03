package com.gunes.tv;

import java.util.Locale;
import java.util.concurrent.TimeUnit;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import okhttp3.Interceptor;
import okhttp3.Request;
import okhttp3.Response;

/* JADX INFO: compiled from: HlsPlaylistTimeoutInterceptor.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016¨\u0006\b"}, d2 = {"Lcom/gunes/tv/HlsPlaylistTimeoutInterceptor;", "Lokhttp3/Interceptor;", "<init>", "()V", "intercept", "Lokhttp3/Response;", "chain", "Lokhttp3/Interceptor$Chain;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class HlsPlaylistTimeoutInterceptor implements Interceptor {
    public static final int $stable = 0;

    @Override // okhttp3.Interceptor
    public Response intercept(Interceptor.Chain chain) {
        Intrinsics.checkNotNullParameter(chain, "chain");
        Request request = chain.request();
        String lowerCase = request.url().encodedPath().toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String strQuery = request.url().query();
        if (strQuery == null) {
            strQuery = "";
        }
        Intrinsics.checkNotNullExpressionValue(request.url().host().toLowerCase(Locale.ROOT), "toLowerCase(...)");
        if (!StringsKt.endsWith$default(lowerCase, ".m3u8", false, 2, (Object) null) && !StringsKt.contains((CharSequence) strQuery, (CharSequence) ".m3u8", true)) {
            String str = lowerCase;
            if (!StringsKt.contains((CharSequence) str, (CharSequence) "/manifest", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "playlist", true) && !StringsKt.endsWith$default(lowerCase, "/master.txt", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/txt/master", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/txt/sublist", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, "m.php", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, "stream.php", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".mpd", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "/play/", false, 2, (Object) null)) {
                return chain.proceed(request);
            }
        }
        return chain.withConnectTimeout(4, TimeUnit.SECONDS).withReadTimeout(5, TimeUnit.SECONDS).proceed(request.newBuilder().header("Priority", "u=0, i").build());
    }
}
