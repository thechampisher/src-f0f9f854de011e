package org.mozilla.gecko.process;

import android.os.Binder;
import android.util.SparseArray;
import android.view.Surface;
import org.mozilla.gecko.annotation.WrapForJNI;
import org.mozilla.gecko.gfx.ICompositorSurfaceManager;
import org.mozilla.gecko.gfx.ISurfaceAllocator;
import org.mozilla.gecko.gfx.RemoteSurfaceAllocator;

/* JADX INFO: loaded from: classes8.dex */
public class GeckoServiceGpuProcess extends GeckoServiceChildProcess {
    private static final String LOGTAG = "ServiceGpuProcess";

    private static final class GpuProcessBinder extends GeckoServiceChildProcess.ChildProcessBinder {
        private GpuProcessBinder() {
        }

        @Override // org.mozilla.gecko.process.GeckoServiceChildProcess.ChildProcessBinder, org.mozilla.gecko.process.IChildProcess
        public ICompositorSurfaceManager getCompositorSurfaceManager() {
            return RemoteCompositorSurfaceManager.getInstance();
        }

        @Override // org.mozilla.gecko.process.GeckoServiceChildProcess.ChildProcessBinder, org.mozilla.gecko.process.IChildProcess
        public ISurfaceAllocator getSurfaceAllocator(int i) {
            return RemoteSurfaceAllocator.getInstance(i);
        }
    }

    @Override // org.mozilla.gecko.process.GeckoServiceChildProcess
    protected Binder createBinder() {
        return new GpuProcessBinder();
    }

    public static final class RemoteCompositorSurfaceManager extends ICompositorSurfaceManager.Stub {
        private static RemoteCompositorSurfaceManager mInstance;
        private final SparseArray<Surface> mSurfaces = new SparseArray<>();

        /* JADX INFO: Access modifiers changed from: private */
        @WrapForJNI
        public static synchronized RemoteCompositorSurfaceManager getInstance() {
            if (mInstance == null) {
                mInstance = new RemoteCompositorSurfaceManager();
            }
            return mInstance;
        }

        @Override // org.mozilla.gecko.gfx.ICompositorSurfaceManager
        public synchronized void onSurfaceChanged(int i, Surface surface) {
            Surface surface2 = this.mSurfaces.get(i);
            if (surface2 != null) {
                surface2.release();
                this.mSurfaces.delete(i);
            }
            if (surface != null) {
                this.mSurfaces.put(i, surface);
            }
        }

        @WrapForJNI
        public synchronized Surface getCompositorSurface(int i) {
            return this.mSurfaces.get(i);
        }
    }
}
