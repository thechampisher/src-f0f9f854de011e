package org.mozilla.gecko.util;

import android.view.InputDevice;

/* JADX INFO: loaded from: classes8.dex */
public class InputDeviceUtils {
    public static boolean isPointerTypeDevice(InputDevice inputDevice) {
        return (inputDevice.getSources() & 30) != 0;
    }
}
