package org.mozilla.gecko.gfx;

import android.view.Surface;
import android.view.SurfaceControl;
import androidx.media3.ui.DefaultTimeBar$$ExternalSyntheticApiModelOutline0;
import java.util.Iterator;
import java.util.Map;
import java.util.WeakHashMap;
import org.jsoup.Jsoup$$ExternalSyntheticApiModelOutline0;
import org.mozilla.gecko.annotation.WrapForJNI;

/* JADX INFO: loaded from: classes8.dex */
public class SurfaceControlManager {
    private static final String LOGTAG = "SurfaceControlManager";
    private static final SurfaceControlManager sInstance = new SurfaceControlManager();
    private final WeakHashMap<SurfaceControl, SurfaceControl> mChildSurfaceControls = new WeakHashMap<>();

    @WrapForJNI
    public static SurfaceControlManager getInstance() {
        return sInstance;
    }

    @WrapForJNI(exceptionMode = "abort")
    public synchronized Surface getChildSurface(SurfaceControl surfaceControl, int i, int i2) {
        SurfaceControl surfaceControlM13293m;
        surfaceControlM13293m = Jsoup$$ExternalSyntheticApiModelOutline0.m13293m((Object) this.mChildSurfaceControls.get(surfaceControl));
        if (surfaceControlM13293m == null) {
            Iterator<Map.Entry<SurfaceControl, SurfaceControl>> it = this.mChildSurfaceControls.entrySet().iterator();
            while (it.hasNext()) {
                if (!Jsoup$$ExternalSyntheticApiModelOutline0.m13293m((Object) it.next().getKey()).isValid()) {
                    it.remove();
                }
            }
            Jsoup$$ExternalSyntheticApiModelOutline0.m$2();
            surfaceControlM13293m = Jsoup$$ExternalSyntheticApiModelOutline0.m().setParent(surfaceControl).setName("GeckoSurface").build();
            this.mChildSurfaceControls.put(surfaceControl, surfaceControlM13293m);
        }
        Jsoup$$ExternalSyntheticApiModelOutline0.m13298m();
        SurfaceControl.Transaction bufferSize = DefaultTimeBar$$ExternalSyntheticApiModelOutline0.m().setVisibility(surfaceControlM13293m, true).setBufferSize(surfaceControlM13293m, i, i2);
        bufferSize.apply();
        bufferSize.close();
        Jsoup$$ExternalSyntheticApiModelOutline0.m13306m$1();
        return Jsoup$$ExternalSyntheticApiModelOutline0.m(surfaceControlM13293m);
    }

    @WrapForJNI(exceptionMode = "abort")
    public synchronized void removeSurface(SurfaceControl surfaceControl) {
        SurfaceControl surfaceControlM13293m = Jsoup$$ExternalSyntheticApiModelOutline0.m13293m((Object) this.mChildSurfaceControls.remove(surfaceControl));
        if (surfaceControlM13293m != null) {
            surfaceControlM13293m.release();
        }
    }

    @WrapForJNI(exceptionMode = "abort")
    public synchronized void onGpuProcessLoss() {
        Iterator<SurfaceControl> it = this.mChildSurfaceControls.values().iterator();
        while (it.hasNext()) {
            SurfaceControl surfaceControlM13293m = Jsoup$$ExternalSyntheticApiModelOutline0.m13293m((Object) it.next());
            Jsoup$$ExternalSyntheticApiModelOutline0.m13298m();
            SurfaceControl.Transaction transactionReparent = DefaultTimeBar$$ExternalSyntheticApiModelOutline0.m().reparent(surfaceControlM13293m, null);
            transactionReparent.apply();
            transactionReparent.close();
            surfaceControlM13293m.release();
        }
        this.mChildSurfaceControls.clear();
    }
}
