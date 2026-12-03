package com.gunes.tv;

import com.google.android.gms.common.internal.ImagesContract;
import java.util.Map;
import kotlin.Metadata;

/* JADX INFO: compiled from: IframeResolverPipeline.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\bf\u0018\u00002\u00020\u0001J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\u0003H&J&\u0010\t\u001a\u0004\u0018\u00010\n2\u0006\u0010\b\u001a\u00020\u00032\u0012\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\fH&R\u0012\u0010\u0002\u001a\u00020\u0003X¦\u0004¢\u0006\u0006\u001a\u0004\b\u0004\u0010\u0005¨\u0006\rÀ\u0006\u0003"}, d2 = {"Lcom/gunes/tv/NativeStreamResolver;", "", "id", "", "getId", "()Ljava/lang/String;", "canHandle", "", ImagesContract.URL, "resolveSync", "Lcom/gunes/tv/ResolvedStreamCandidate;", "initialHeaders", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public interface NativeStreamResolver {
    boolean canHandle(String url);

    String getId();

    ResolvedStreamCandidate resolveSync(String url, Map<String, String> initialHeaders);
}
