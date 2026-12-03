package org.mozilla.gecko.media;

import android.util.Log;
import com.google.common.base.Ascii;

/* JADX INFO: loaded from: classes8.dex */
public class Utils {
    private static final char[] hexArray = "0123456789ABCDEF".toCharArray();

    public static long getThreadId() {
        return Thread.currentThread().getId();
    }

    public static String getThreadSignature() {
        Thread threadCurrentThread = Thread.currentThread();
        long id = threadCurrentThread.getId();
        return threadCurrentThread.getName() + ":(id)" + id + ":(priority)" + threadCurrentThread.getPriority() + ":(group)" + threadCurrentThread.getThreadGroup().getName();
    }

    public static void logThreadSignature() {
        Log.d("ThreadUtils", getThreadSignature());
    }

    public static String bytesToHex(byte[] bArr) {
        char[] cArr = new char[bArr.length * 2];
        for (int i = 0; i < bArr.length; i++) {
            byte b = bArr[i];
            int i2 = i * 2;
            char[] cArr2 = hexArray;
            cArr[i2] = cArr2[(b & 255) >>> 4];
            cArr[i2 + 1] = cArr2[b & Ascii.SI];
        }
        return new String(cArr);
    }
}
