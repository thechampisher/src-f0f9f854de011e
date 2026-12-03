package com.gunes.tv;

import androidx.media3.common.MimeTypes;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import okhttp3.Interceptor;
import okhttp3.MediaType;
import okhttp3.Protocol;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import okio.BufferedSource;

/* JADX INFO: compiled from: ObfuscatedPngHlsInterceptor.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0007\u0018\u0000 \b2\u00020\u0001:\u0001\bB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016¨\u0006\t"}, d2 = {"Lcom/gunes/tv/ObfuscatedPngHlsInterceptor;", "Lokhttp3/Interceptor;", "<init>", "()V", "intercept", "Lokhttp3/Response;", "chain", "Lokhttp3/Interceptor$Chain;", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ObfuscatedPngHlsInterceptor implements Interceptor {
    public static final int $stable = 0;
    private static final MediaType MPEG_TS_MEDIA_TYPE = MediaType.INSTANCE.parse(MimeTypes.VIDEO_MP2T);
    private static final String TAG = "ObfuscatedPngHls";

    @Override // okhttp3.Interceptor
    public Response intercept(Interceptor.Chain chain) {
        String lowerCase;
        SharedPlaybackSegmentCache.CachedResource cachedResourceAwaitInFlightOrGet;
        Intrinsics.checkNotNullParameter(chain, "chain");
        Request request = chain.request();
        String lowerCase2 = request.url().host().toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        if (Intrinsics.areEqual(lowerCase2, "127.0.0.1") || Intrinsics.areEqual(lowerCase2, "localhost")) {
            return chain.proceed(request);
        }
        String url = request.url().getUrl();
        String lowerCase3 = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
        String str = lowerCase3;
        boolean z = StringsKt.contains$default((CharSequence) str, (CharSequence) ".image", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".png", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".webp", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "tiktokcdn.com", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "ibyteimg.com", false, 2, (Object) null);
        if (z && request.header("Range") == null && (cachedResourceAwaitInFlightOrGet = SharedPlaybackSegmentCache.INSTANCE.awaitInFlightOrGet(url, 2500L)) != null) {
            return new Response.Builder().request(request).protocol(Protocol.HTTP_1_1).code(200).message("OK (SharedPlaybackSegmentCache)").body(ResponseBody.INSTANCE.create(cachedResourceAwaitInFlightOrGet.getData(), MPEG_TS_MEDIA_TYPE)).header("Content-Type", MimeTypes.VIDEO_MP2T).header("Content-Length", String.valueOf(cachedResourceAwaitInFlightOrGet.getData().length)).build();
        }
        boolean z2 = z && request.header("Range") == null && SharedPlaybackSegmentCache.INSTANCE.beginInFlight(url);
        try {
            Response responseProceed = chain.proceed(request);
            if (responseProceed.getIsSuccessful()) {
                ResponseBody responseBodyBody = responseProceed.body();
                if (responseBodyBody != null) {
                    String strHeader$default = Response.header$default(responseProceed, "Content-Type", null, 2, null);
                    if (strHeader$default != null) {
                        lowerCase = strHeader$default.toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    } else {
                        lowerCase = null;
                    }
                    if (lowerCase == null) {
                        lowerCase = "";
                    }
                    if (z || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "image", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "octet-stream", false, 2, (Object) null)) {
                        BufferedSource source = responseBodyBody.getBodySource();
                        if (source.request(12L)) {
                            byte[] byteArray = source.getBuffer().snapshot(12).toByteArray();
                            if (byteArray.length >= 4 && byteArray[0] == 71 && (!source.request(189L) || source.getBuffer().getByte(188L) == 71)) {
                                return responseProceed.newBuilder().header("Content-Type", MimeTypes.VIDEO_MP2T).build();
                            }
                            if (ObfuscatedPngHlsDecryptor.isPngSignature$default(ObfuscatedPngHlsDecryptor.INSTANCE, byteArray, 0, 2, null) || ObfuscatedPngHlsDecryptor.INSTANCE.isWebpSignature(byteArray)) {
                                byte[] bArrBytes = responseBodyBody.bytes();
                                byte[] bArrTryDecryptMediaSegment = ObfuscatedPngHlsDecryptor.INSTANCE.tryDecryptMediaSegment(bArrBytes);
                                if (bArrTryDecryptMediaSegment == null) {
                                    return responseProceed.newBuilder().body(ResponseBody.INSTANCE.create(bArrBytes, responseBodyBody.getMediaType())).build();
                                }
                                if (request.header("Range") == null) {
                                    SharedPlaybackSegmentCache.INSTANCE.putSegment(url, bArrTryDecryptMediaSegment, MimeTypes.VIDEO_MP2T);
                                }
                                return responseProceed.newBuilder().body(ResponseBody.INSTANCE.create(bArrTryDecryptMediaSegment, MPEG_TS_MEDIA_TYPE)).header("Content-Type", MimeTypes.VIDEO_MP2T).header("Content-Length", String.valueOf(bArrTryDecryptMediaSegment.length)).build();
                            }
                        } else if (z2) {
                            return responseProceed;
                        }
                    } else if (z2) {
                        return responseProceed;
                    }
                } else if (z2) {
                    return responseProceed;
                }
            } else if (z2) {
                return responseProceed;
            }
            return responseProceed;
        } finally {
            if (z2) {
                SharedPlaybackSegmentCache.INSTANCE.endInFlight(url);
            }
        }
    }
}
