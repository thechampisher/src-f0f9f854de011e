package org.mozilla.gecko.gfx;

import android.os.IBinder;
import android.os.RemoteException;
import android.util.Log;
import android.util.LongSparseArray;
import org.mozilla.gecko.GeckoAppShell;
import org.mozilla.gecko.annotation.WrapForJNI;
import org.mozilla.gecko.process.GeckoProcessManager;
import org.mozilla.gecko.process.GeckoServiceChildProcess;

/* JADX INFO: loaded from: classes8.dex */
final class SurfaceAllocator {
    private static final String LOGTAG = "SurfaceAllocator";
    private static ISurfaceAllocator sAllocator;
    private static final LongSparseArray<GeckoSurface> sSurfaces = new LongSparseArray<>();

    SurfaceAllocator() {
    }

    private static synchronized void ensureConnection() {
        try {
            if (sAllocator != null) {
                return;
            }
            try {
                if (GeckoAppShell.isParentProcess()) {
                    sAllocator = GeckoProcessManager.getInstance().getSurfaceAllocator();
                } else {
                    sAllocator = GeckoServiceChildProcess.getSurfaceAllocator();
                }
                ISurfaceAllocator iSurfaceAllocator = sAllocator;
                if (iSurfaceAllocator == null) {
                    Log.w(LOGTAG, "Failed to connect to RemoteSurfaceAllocator");
                } else {
                    iSurfaceAllocator.asBinder().linkToDeath(new IBinder.DeathRecipient() { // from class: org.mozilla.gecko.gfx.SurfaceAllocator.1
                        @Override // android.os.IBinder.DeathRecipient
                        public void binderDied() {
                            Log.w(SurfaceAllocator.LOGTAG, "RemoteSurfaceAllocator died");
                            synchronized (SurfaceAllocator.class) {
                                for (int i = 0; i < SurfaceAllocator.sSurfaces.size(); i++) {
                                    ((GeckoSurface) SurfaceAllocator.sSurfaces.valueAt(i)).release();
                                }
                                SurfaceAllocator.sSurfaces.clear();
                                SurfaceAllocator.sAllocator = null;
                            }
                        }
                    }, 0);
                }
            } catch (RemoteException e) {
                Log.w(LOGTAG, "Failed to connect to RemoteSurfaceAllocator", e);
                sAllocator = null;
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    @WrapForJNI
    public static synchronized GeckoSurface acquireSurface(int i, int i2, boolean z) {
        SyncConfig syncConfigInitSyncSurface;
        try {
            ensureConnection();
            ISurfaceAllocator iSurfaceAllocator = sAllocator;
            if (iSurfaceAllocator == null) {
                Log.w(LOGTAG, "Failed to acquire GeckoSurface: not connected");
                return null;
            }
            GeckoSurface geckoSurfaceAcquireSurface = iSurfaceAllocator.acquireSurface(i, i2, z);
            if (geckoSurfaceAcquireSurface == null) {
                Log.w(LOGTAG, "Failed to acquire GeckoSurface: RemoteSurfaceAllocator returned null");
                return null;
            }
            sSurfaces.put(geckoSurfaceAcquireSurface.getHandle(), geckoSurfaceAcquireSurface);
            if (!geckoSurfaceAcquireSurface.inProcess() && (syncConfigInitSyncSurface = geckoSurfaceAcquireSurface.initSyncSurface(i, i2)) != null) {
                sAllocator.configureSync(syncConfigInitSyncSurface);
            }
            return geckoSurfaceAcquireSurface;
        } catch (RemoteException e) {
            Log.w(LOGTAG, "Failed to acquire GeckoSurface", e);
            return null;
        }
    }

    @WrapForJNI
    public static synchronized void disposeSurface(GeckoSurface geckoSurface) {
        if (geckoSurface.isReleased()) {
            return;
        }
        sSurfaces.remove(geckoSurface.getHandle());
        geckoSurface.release();
        ISurfaceAllocator iSurfaceAllocator = sAllocator;
        if (iSurfaceAllocator == null) {
            return;
        }
        if (iSurfaceAllocator != null) {
            try {
                iSurfaceAllocator.releaseSurface(geckoSurface.getHandle());
            } catch (RemoteException e) {
                Log.w(LOGTAG, "Failed to release surface texture", e);
            }
        }
    }

    public static synchronized void sync(long j) {
        try {
            ISurfaceAllocator iSurfaceAllocator = sAllocator;
            if (iSurfaceAllocator != null) {
                iSurfaceAllocator.sync(j);
            }
        } catch (RemoteException e) {
            Log.w(LOGTAG, "Failed to sync texture", e);
        }
    }
}
