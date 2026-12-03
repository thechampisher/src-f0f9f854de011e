package androidx.media3.session;

import java.util.concurrent.Executor;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes6.dex */
public final /* synthetic */ class MediaSessionLegacyStub$$ExternalSyntheticLambda21 implements Executor {
    public final /* synthetic */ MediaSessionLegacyStub f$0;

    public /* synthetic */ MediaSessionLegacyStub$$ExternalSyntheticLambda21(MediaSessionLegacyStub mediaSessionLegacyStub) {
        this.f$0 = mediaSessionLegacyStub;
    }

    @Override // java.util.concurrent.Executor
    public final void execute(Runnable runnable) {
        this.f$0.postOrRunOnApplicationHandler(runnable);
    }
}
