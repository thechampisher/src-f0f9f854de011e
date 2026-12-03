package com.gunes.tv;

import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: IframeResolverPipeline.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0016J&\u0010\u000b\u001a\u0004\u0018\u00010\f2\u0006\u0010\n\u001a\u00020\u00052\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u000eH\u0016R\u0014\u0010\u0004\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u000f"}, d2 = {"Lcom/gunes/tv/PilavyerStreamResolver;", "Lcom/gunes/tv/NativeStreamResolver;", "<init>", "()V", "id", "", "getId", "()Ljava/lang/String;", "canHandle", "", ImagesContract.URL, "resolveSync", "Lcom/gunes/tv/ResolvedStreamCandidate;", "initialHeaders", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PilavyerStreamResolver implements NativeStreamResolver {
    public static final int $stable = 0;
    public static final PilavyerStreamResolver INSTANCE = new PilavyerStreamResolver();
    private static final String id = "NATIVE_PILAVYER";

    private PilavyerStreamResolver() {
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public String getId() {
        return id;
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public boolean canHandle(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return PilavyerResolver.INSTANCE.isSupportedUrl(url);
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public ResolvedStreamCandidate resolveSync(String url, Map<String, String> initialHeaders) {
        PilavyerResolver.ResolvedMedia resolvedMediaResolveFromFilmModuPageSync;
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        if (PilavyerResolver.INSTANCE.isPilavyerPlayerUrl(url)) {
            String str = initialHeaders.get(HttpHeaders.REFERER);
            if (str == null) {
                str = url;
            }
            resolvedMediaResolveFromFilmModuPageSync = PilavyerResolver.INSTANCE.resolveFromPilavyerPlayerSync(url, str, initialHeaders);
        } else {
            resolvedMediaResolveFromFilmModuPageSync = PilavyerResolver.INSTANCE.isFilmModuPageUrl(url) ? PilavyerResolver.INSTANCE.resolveFromFilmModuPageSync(url, initialHeaders) : null;
        }
        if (resolvedMediaResolveFromFilmModuPageSync == null) {
            return null;
        }
        return new ResolvedStreamCandidate(resolvedMediaResolveFromFilmModuPageSync.getStreamUrl(), resolvedMediaResolveFromFilmModuPageSync.getHeaders(), resolvedMediaResolveFromFilmModuPageSync.getDetectedReferer(), MediaSourceType.HLS, resolvedMediaResolveFromFilmModuPageSync.getSubtitles(), getId(), null, 64, null);
    }
}
