package org.mozilla.geckoview;

import org.mozilla.gecko.util.ThreadUtils;

/* JADX INFO: loaded from: classes8.dex */
public class OrientationController {
    private OrientationDelegate mDelegate;

    public interface OrientationDelegate {
        default GeckoResult<AllowOrDeny> onOrientationLock(int i) {
            return null;
        }

        default void onOrientationUnlock() {
        }
    }

    OrientationController() {
    }

    public void setDelegate(OrientationDelegate orientationDelegate) {
        ThreadUtils.assertOnUiThread();
        this.mDelegate = orientationDelegate;
    }

    public OrientationDelegate getDelegate() {
        ThreadUtils.assertOnUiThread();
        return this.mDelegate;
    }
}
