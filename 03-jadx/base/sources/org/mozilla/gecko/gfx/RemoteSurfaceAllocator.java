package org.mozilla.gecko.gfx;

import java.util.concurrent.atomic.AtomicInteger;
import org.mozilla.gecko.GeckoThread;

/* JADX INFO: loaded from: classes8.dex */
public final class RemoteSurfaceAllocator extends ISurfaceAllocator.Stub {
    private static final String LOGTAG = "RemoteSurfaceAllocator";
    private static RemoteSurfaceAllocator mInstance;
    private static AtomicInteger sNextHandle = new AtomicInteger(1);
    private final int mAllocatorId;

    public static synchronized RemoteSurfaceAllocator getInstance(int i) {
        if (mInstance == null && GeckoThread.isStateAtLeast(GeckoThread.State.JNI_READY)) {
            mInstance = new RemoteSurfaceAllocator(i);
        }
        return mInstance;
    }

    private RemoteSurfaceAllocator(int i) {
        this.mAllocatorId = i;
    }

    @Override // org.mozilla.gecko.gfx.ISurfaceAllocator
    public GeckoSurface acquireSurface(int i, int i2, boolean z) {
        GeckoSurfaceTexture geckoSurfaceTextureAcquire = GeckoSurfaceTexture.acquire(z, (((long) this.mAllocatorId) << 32) | ((long) sNextHandle.getAndIncrement()));
        if (geckoSurfaceTextureAcquire == null) {
            return null;
        }
        if (i > 0 && i2 > 0) {
            geckoSurfaceTextureAcquire.setDefaultBufferSize(i, i2);
        }
        return new GeckoSurface(geckoSurfaceTextureAcquire);
    }

    @Override // org.mozilla.gecko.gfx.ISurfaceAllocator
    public void releaseSurface(long j) {
        GeckoSurfaceTexture geckoSurfaceTextureLookup = GeckoSurfaceTexture.lookup(j);
        if (geckoSurfaceTextureLookup != null) {
            geckoSurfaceTextureLookup.decrementUse();
        }
    }

    @Override // org.mozilla.gecko.gfx.ISurfaceAllocator
    public void configureSync(SyncConfig syncConfig) {
        GeckoSurfaceTexture geckoSurfaceTextureLookup = GeckoSurfaceTexture.lookup(syncConfig.sourceTextureHandle);
        if (geckoSurfaceTextureLookup != null) {
            geckoSurfaceTextureLookup.configureSnapshot(syncConfig.targetSurface, syncConfig.width, syncConfig.height);
        }
    }

    @Override // org.mozilla.gecko.gfx.ISurfaceAllocator
    public void sync(long j) {
        GeckoSurfaceTexture geckoSurfaceTextureLookup = GeckoSurfaceTexture.lookup(j);
        if (geckoSurfaceTextureLookup != null) {
            geckoSurfaceTextureLookup.takeSnapshot();
        }
    }
}
