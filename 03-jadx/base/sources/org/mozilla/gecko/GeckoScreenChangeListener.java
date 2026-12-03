package org.mozilla.gecko;

import android.hardware.display.DisplayManager;
import com.google.firebase.messaging.Constants;

/* JADX INFO: loaded from: classes6.dex */
public class GeckoScreenChangeListener implements DisplayManager.DisplayListener {
    private static final boolean DEBUG = false;
    private static final String LOGTAG = "ScreenChangeListener";

    @Override // android.hardware.display.DisplayManager.DisplayListener
    public void onDisplayAdded(int i) {
    }

    @Override // android.hardware.display.DisplayManager.DisplayListener
    public void onDisplayRemoved(int i) {
    }

    @Override // android.hardware.display.DisplayManager.DisplayListener
    public void onDisplayChanged(int i) {
        DisplayManager displayManager;
        if (i != 0 || (displayManager = getDisplayManager()) == null || GeckoScreenOrientation.getInstance().update(displayManager.getDisplay(i))) {
            return;
        }
        ScreenManagerHelper.refreshScreenInfo();
    }

    private static DisplayManager getDisplayManager() {
        return (DisplayManager) GeckoAppShell.getApplicationContext().getSystemService(Constants.ScionAnalytics.MessageType.DISPLAY_NOTIFICATION);
    }

    public void enable() {
        DisplayManager displayManager = getDisplayManager();
        if (displayManager == null) {
            return;
        }
        displayManager.registerDisplayListener(this, null);
    }

    public void disable() {
        DisplayManager displayManager = getDisplayManager();
        if (displayManager == null) {
            return;
        }
        displayManager.unregisterDisplayListener(this);
    }
}
