package androidx.media3.exoplayer.upstream.contentsteering;

import android.net.Uri;
import androidx.media3.exoplayer.source.MediaSourceEventListener;

/* JADX INFO: loaded from: classes6.dex */
public interface ContentSteeringTracker {
    boolean excludeCurrentPathway(long j);

    boolean isActive();

    void start(Uri uri, String str, MediaSourceEventListener.EventDispatcher eventDispatcher);

    void stop();
}
