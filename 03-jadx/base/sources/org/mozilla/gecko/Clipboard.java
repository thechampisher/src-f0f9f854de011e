package org.mozilla.gecko;

import android.content.ClipData;
import android.content.ClipDescription;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.os.Build;
import android.os.PersistableBundle;
import android.text.TextUtils;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.concurrent.atomic.AtomicLong;
import org.mozilla.gecko.annotation.WrapForJNI;

/* JADX INFO: loaded from: classes6.dex */
public final class Clipboard {
    private static final int DEFAULT_BUFFER_SIZE = 8192;
    private static final String HTML_MIME = "text/html";
    private static final String LOGTAG = "GeckoClipboard";
    private static final String PLAINTEXT_MIME = "text/plain";
    private static ClipboardManager.OnPrimaryClipChangedListener sClipboardChangedListener;
    private static final AtomicLong sClipboardSequenceNumber = new AtomicLong();
    private static final AtomicLong sClipboardTimestamp = new AtomicLong();

    private Clipboard() {
    }

    public static String getText(Context context) {
        return getTextData(context, "text/plain");
    }

    @WrapForJNI(calledFrom = "gecko")
    private static String getTextData(Context context, String str) {
        ClipData primaryClip;
        ClipboardManager clipboardManager = (ClipboardManager) context.getSystemService("clipboard");
        if (clipboardManager.hasPrimaryClip() && (primaryClip = clipboardManager.getPrimaryClip()) != null && primaryClip.getItemCount() != 0) {
            ClipDescription description = primaryClip.getDescription();
            if ("text/html".equals(str) && description.hasMimeType("text/html")) {
                String htmlText = primaryClip.getItemAt(0).getHtmlText();
                if (htmlText == null) {
                    return null;
                }
                return htmlText.toString();
            }
            if ("text/plain".equals(str)) {
                try {
                    return primaryClip.getItemAt(0).coerceToText(context).toString();
                } catch (SecurityException e) {
                    Log.e(LOGTAG, "Couldn't get clip data from clipboard", e);
                }
            }
        }
        return null;
    }

    @WrapForJNI(calledFrom = "gecko", exceptionMode = "nsresult")
    private static byte[] getRawData(String str) {
        ClipData primaryClip;
        Context applicationContext = GeckoAppShell.getApplicationContext();
        ClipboardManager clipboardManager = (ClipboardManager) applicationContext.getSystemService("clipboard");
        if (!clipboardManager.hasPrimaryClip() || (primaryClip = clipboardManager.getPrimaryClip()) == null || primaryClip.getItemCount() == 0 || !primaryClip.getDescription().hasMimeType(str)) {
            return null;
        }
        return getRawDataFromClipData(applicationContext, primaryClip);
    }

    private static byte[] getRawDataFromClipData(Context context, ClipData clipData) {
        try {
            AssetFileDescriptor assetFileDescriptorOpenAssetFileDescriptor = context.getContentResolver().openAssetFileDescriptor(clipData.getItemAt(0).getUri(), "r");
            try {
                FileInputStream fileInputStream = new FileInputStream(assetFileDescriptorOpenAssetFileDescriptor.getFileDescriptor());
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    try {
                        byte[] bArr = new byte[8192];
                        while (true) {
                            int i = fileInputStream.read(bArr);
                            if (i == -1) {
                                break;
                            }
                            byteArrayOutputStream.write(bArr, 0, i);
                            try {
                                fileInputStream.close();
                            } catch (Throwable th) {
                                th.addSuppressed(th);
                            }
                            throw th;
                        }
                        byte[] byteArray = byteArrayOutputStream.toByteArray();
                        byteArrayOutputStream.close();
                        fileInputStream.close();
                        if (assetFileDescriptorOpenAssetFileDescriptor != null) {
                            assetFileDescriptorOpenAssetFileDescriptor.close();
                        }
                        return byteArray;
                    } catch (Throwable th2) {
                        try {
                            byteArrayOutputStream.close();
                        } catch (Throwable th3) {
                            th2.addSuppressed(th3);
                        }
                        throw th2;
                    }
                } catch (Throwable th4) {
                    fileInputStream.close();
                    throw th4;
                }
            } catch (Throwable th5) {
                if (assetFileDescriptorOpenAssetFileDescriptor != null) {
                    try {
                        assetFileDescriptorOpenAssetFileDescriptor.close();
                    } catch (Throwable th6) {
                        th5.addSuppressed(th6);
                    }
                }
                throw th5;
            }
        } catch (IOException e) {
            Log.e(LOGTAG, "Couldn't get clip data from clipboard due to I/O error", e);
            return null;
        } catch (OutOfMemoryError e2) {
            Log.e(LOGTAG, "Couldn't get clip data from clipboard due to OOM", e2);
            return null;
        }
    }

    @WrapForJNI(calledFrom = "gecko")
    public static boolean setText(Context context, CharSequence charSequence, boolean z) {
        return setData(context, ClipData.newPlainText("text", charSequence), z);
    }

    @WrapForJNI(calledFrom = "gecko")
    private static boolean setHTML(Context context, CharSequence charSequence, String str, boolean z) {
        return setData(context, ClipData.newHtmlText("html", charSequence, str), z);
    }

    private static boolean setData(Context context, ClipData clipData, boolean z) {
        ClipboardManager clipboardManager = (ClipboardManager) context.getSystemService("clipboard");
        if (z || Build.VERSION.SDK_INT < 26) {
            PersistableBundle persistableBundle = new PersistableBundle();
            if (Build.VERSION.SDK_INT < 26) {
                persistableBundle.putLong("org.mozilla.gecko.clipboard", System.currentTimeMillis());
            }
            if (z) {
                persistableBundle.putBoolean("android.content.extra.IS_SENSITIVE", true);
            }
            clipData.getDescription().setExtras(persistableBundle);
        }
        try {
            clipboardManager.setPrimaryClip(clipData);
        } catch (NullPointerException unused) {
        } catch (RuntimeException e) {
            Log.e(LOGTAG, "Couldn't set clip data to clipboard", e);
            return false;
        }
        updateSequenceNumber(context);
        return true;
    }

    @WrapForJNI(calledFrom = "gecko")
    private static boolean hasData(Context context, String str) {
        ClipDescription primaryClipDescription;
        if (Build.VERSION.SDK_INT <= 28 && ("text/html".equals(str) || "text/plain".equals(str))) {
            return !TextUtils.isEmpty(getTextData(context, str));
        }
        ClipboardManager clipboardManager = (ClipboardManager) context.getSystemService("clipboard");
        if (!clipboardManager.hasPrimaryClip() || (primaryClipDescription = clipboardManager.getPrimaryClipDescription()) == null) {
            return false;
        }
        if ("text/html".equals(str)) {
            return primaryClipDescription.hasMimeType("text/html");
        }
        if ("text/plain".equals(str)) {
            return primaryClipDescription.hasMimeType("text/html") || primaryClipDescription.hasMimeType("text/plain");
        }
        return primaryClipDescription.hasMimeType(str);
    }

    @WrapForJNI(calledFrom = "gecko")
    private static void clear(Context context) {
        if (Build.VERSION.SDK_INT <= 28) {
            setText(context, null, false);
        } else {
            ((ClipboardManager) context.getSystemService("clipboard")).clearPrimaryClip();
        }
    }

    @WrapForJNI(calledFrom = "gecko")
    private static void startTrackingClipboardData(Context context) {
        if (sClipboardChangedListener != null) {
            return;
        }
        sClipboardChangedListener = new ClipboardManager.OnPrimaryClipChangedListener() { // from class: org.mozilla.gecko.Clipboard.1
            @Override // android.content.ClipboardManager.OnPrimaryClipChangedListener
            public void onPrimaryClipChanged() {
                Clipboard.updateSequenceNumber(GeckoAppShell.getApplicationContext());
            }
        };
        ((ClipboardManager) context.getSystemService("clipboard")).addPrimaryClipChangedListener(sClipboardChangedListener);
    }

    @WrapForJNI(calledFrom = "gecko")
    private static void stopTrackingClipboardData(Context context) {
        if (sClipboardChangedListener == null) {
            return;
        }
        ((ClipboardManager) context.getSystemService("clipboard")).removePrimaryClipChangedListener(sClipboardChangedListener);
        sClipboardChangedListener = null;
    }

    private static long getClipboardTimestamp(Context context) {
        ClipDescription primaryClipDescription = ((ClipboardManager) context.getSystemService("clipboard")).getPrimaryClipDescription();
        if (primaryClipDescription == null) {
            return 0L;
        }
        if (Build.VERSION.SDK_INT >= 26) {
            return primaryClipDescription.getTimestamp();
        }
        PersistableBundle extras = primaryClipDescription.getExtras();
        if (extras == null) {
            return 0L;
        }
        return extras.getLong("org.mozilla.gecko.clipboard", 0L);
    }

    public static void updateSequenceNumber(Context context) {
        long clipboardTimestamp = getClipboardTimestamp(context);
        if (clipboardTimestamp != 0) {
            AtomicLong atomicLong = sClipboardTimestamp;
            if (clipboardTimestamp == atomicLong.get()) {
                return;
            } else {
                atomicLong.set(clipboardTimestamp);
            }
        }
        sClipboardSequenceNumber.incrementAndGet();
    }

    public static void onPause() {
        if (Build.VERSION.SDK_INT < 26) {
            sClipboardTimestamp.set(0L);
        }
    }

    @WrapForJNI(calledFrom = "gecko")
    private static long getSequenceNumber(Context context) {
        return sClipboardSequenceNumber.get();
    }
}
