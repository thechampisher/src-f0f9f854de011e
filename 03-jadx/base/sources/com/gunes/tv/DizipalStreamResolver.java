package com.gunes.tv;

import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: IframeResolverPipeline.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0016J&\u0010\u000b\u001a\u0004\u0018\u00010\f2\u0006\u0010\n\u001a\u00020\u00052\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u000eH\u0016R\u0014\u0010\u0004\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u000f"}, d2 = {"Lcom/gunes/tv/DizipalStreamResolver;", "Lcom/gunes/tv/NativeStreamResolver;", "<init>", "()V", "id", "", "getId", "()Ljava/lang/String;", "canHandle", "", ImagesContract.URL, "resolveSync", "Lcom/gunes/tv/ResolvedStreamCandidate;", "initialHeaders", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DizipalStreamResolver implements NativeStreamResolver {
    public static final int $stable = 0;
    public static final DizipalStreamResolver INSTANCE = new DizipalStreamResolver();
    private static final String id = "NATIVE_DIZIPAL";

    private DizipalStreamResolver() {
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public String getId() {
        return id;
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public boolean canHandle(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return DizipalResolver.INSTANCE.isSupportedUrl(url);
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public ResolvedStreamCandidate resolveSync(String url, Map<String, String> initialHeaders) {
        ResolvedStreamCandidate resolvedStreamCandidateResolveSync;
        ResolvedStreamCandidate resolvedStreamCandidateResolveSync2;
        DizipalResolver.DirectStreamResult directStreamResultResolveStreamFromDplayerIframeSync;
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        if (DizipalResolver.INSTANCE.isDplayerUrl(url)) {
            String str = initialHeaders.get(HttpHeaders.REFERER);
            if (str == null) {
                str = url;
            }
            DizipalResolver.DirectStreamResult directStreamResultResolveStreamFromDplayerIframeSync2 = DizipalResolver.INSTANCE.resolveStreamFromDplayerIframeSync(url, str, initialHeaders);
            if (directStreamResultResolveStreamFromDplayerIframeSync2 != null) {
                return new ResolvedStreamCandidate(directStreamResultResolveStreamFromDplayerIframeSync2.getStreamUrl(), directStreamResultResolveStreamFromDplayerIframeSync2.getHeaders(), directStreamResultResolveStreamFromDplayerIframeSync2.getHeaders().get(HttpHeaders.REFERER), MediaSourceType.HLS, directStreamResultResolveStreamFromDplayerIframeSync2.getSubtitles(), getId(), null, 64, null);
            }
        }
        DizipalResolver.DirectStreamResult directStreamResultResolveDirectStreamSync = DizipalResolver.INSTANCE.resolveDirectStreamSync(url, initialHeaders);
        if (directStreamResultResolveDirectStreamSync != null) {
            return new ResolvedStreamCandidate(directStreamResultResolveDirectStreamSync.getStreamUrl(), directStreamResultResolveDirectStreamSync.getHeaders(), directStreamResultResolveDirectStreamSync.getHeaders().get(HttpHeaders.REFERER), MediaSourceType.HLS, directStreamResultResolveDirectStreamSync.getSubtitles(), getId(), null, 64, null);
        }
        String strExtractAndDecryptFromDizipalPageSync = DizipalResolver.INSTANCE.extractAndDecryptFromDizipalPageSync(url, initialHeaders);
        String str2 = strExtractAndDecryptFromDizipalPageSync;
        if (str2 == null || StringsKt.isBlank(str2)) {
            return null;
        }
        Map<String, String> mutableMap = MapsKt.toMutableMap(initialHeaders);
        mutableMap.put(HttpHeaders.REFERER, url);
        if (DizipalResolver.INSTANCE.isDplayerUrl(strExtractAndDecryptFromDizipalPageSync) && (directStreamResultResolveStreamFromDplayerIframeSync = DizipalResolver.INSTANCE.resolveStreamFromDplayerIframeSync(strExtractAndDecryptFromDizipalPageSync, url, mutableMap)) != null) {
            return new ResolvedStreamCandidate(directStreamResultResolveStreamFromDplayerIframeSync.getStreamUrl(), directStreamResultResolveStreamFromDplayerIframeSync.getHeaders(), directStreamResultResolveStreamFromDplayerIframeSync.getHeaders().get(HttpHeaders.REFERER), MediaSourceType.HLS, directStreamResultResolveStreamFromDplayerIframeSync.getSubtitles(), getId(), null, 64, null);
        }
        if (!RapidVidStreamResolver.INSTANCE.canHandle(strExtractAndDecryptFromDizipalPageSync) || (resolvedStreamCandidateResolveSync2 = RapidVidStreamResolver.INSTANCE.resolveSync(strExtractAndDecryptFromDizipalPageSync, mutableMap)) == null) {
            return (!CloseLoadStreamResolver.INSTANCE.canHandle(strExtractAndDecryptFromDizipalPageSync) || (resolvedStreamCandidateResolveSync = CloseLoadStreamResolver.INSTANCE.resolveSync(strExtractAndDecryptFromDizipalPageSync, mutableMap)) == null) ? new ResolvedStreamCandidate("", initialHeaders, url, null, null, getId(), strExtractAndDecryptFromDizipalPageSync, 24, null) : resolvedStreamCandidateResolveSync;
        }
        return resolvedStreamCandidateResolveSync2;
    }
}
