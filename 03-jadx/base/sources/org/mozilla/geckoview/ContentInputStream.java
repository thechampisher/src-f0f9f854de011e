package org.mozilla.geckoview;

import android.content.ContentResolver;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.pm.ProviderInfo;
import android.content.res.AssetFileDescriptor;
import android.net.Uri;
import android.os.Process;
import android.util.Log;
import java.io.IOException;
import org.mozilla.gecko.GeckoAppShell;
import org.mozilla.gecko.annotation.WrapForJNI;

/* JADX INFO: loaded from: classes8.dex */
class ContentInputStream extends GeckoViewInputStream {
    private static final byte[][] HEADERS = {new byte[]{37, 80, 68, 70, 45}};
    private static final String LOGTAG = "ContentInputStream";
    private AssetFileDescriptor mFd;

    ContentInputStream(String str) {
        try {
            AssetFileDescriptor assetFileDescriptorOpenAssetFileDescriptor = GeckoAppShell.getApplicationContext().getContentResolver().openAssetFileDescriptor(Uri.parse(str), "r");
            this.mFd = assetFileDescriptorOpenAssetFileDescriptor;
            if (assetFileDescriptorOpenAssetFileDescriptor == null) {
                Log.e(LOGTAG, "Cannot open the uri: " + str + " (no file descriptor)");
                close();
                return;
            }
            setInputStream(assetFileDescriptorOpenAssetFileDescriptor.createInputStream());
            if (checkHeaders(HEADERS)) {
                return;
            }
            Log.e(LOGTAG, "Cannot open the uri: " + str + " (invalid header)");
            close();
        } catch (Exception e) {
            Log.e(LOGTAG, "Cannot open the uri: " + str, e);
            close();
        }
    }

    @Override // org.mozilla.geckoview.GeckoViewInputStream
    public void close() {
        AssetFileDescriptor assetFileDescriptor = this.mFd;
        if (assetFileDescriptor != null) {
            try {
                try {
                    assetFileDescriptor.close();
                } catch (IOException e) {
                    Log.e(LOGTAG, "Cannot close the file descriptor", e);
                }
                this.mFd = null;
            } catch (Throwable th) {
                this.mFd = null;
                throw th;
            }
        }
        super.close();
    }

    private static boolean isExported(Context context, Uri uri) {
        ProviderInfo providerInfoResolveContentProvider;
        String authority = uri.getAuthority();
        PackageManager packageManager = context.getPackageManager();
        if (authority == null || packageManager == null || (providerInfoResolveContentProvider = packageManager.resolveContentProvider(authority, 0)) == null) {
            return false;
        }
        return providerInfoResolveContentProvider.exported;
    }

    private static boolean wasGrantedPermission(Context context, Uri uri) {
        return context.checkUriPermission(uri, Process.myPid(), Process.myUid(), 1) == 0;
    }

    private static boolean belongsToCurrentApplication(Context context, Uri uri) {
        ProviderInfo providerInfoResolveContentProvider;
        String packageName;
        String authority = uri.getAuthority();
        PackageManager packageManager = context.getPackageManager();
        return (authority == null || packageManager == null || (providerInfoResolveContentProvider = packageManager.resolveContentProvider(authority, 0)) == null || (packageName = context.getPackageName()) == null || !packageName.equals(providerInfoResolveContentProvider.packageName)) ? false : true;
    }

    @WrapForJNI
    private static boolean isReadable(String str) {
        Uri uri = Uri.parse(str);
        Context applicationContext = GeckoAppShell.getApplicationContext();
        try {
            if (belongsToCurrentApplication(applicationContext, uri) || isExported(applicationContext, uri) || wasGrantedPermission(applicationContext, uri)) {
                ContentResolver contentResolver = applicationContext.getContentResolver();
                if (contentResolver == null) {
                    Log.e(LOGTAG, "No content resolver");
                    return false;
                }
                AssetFileDescriptor assetFileDescriptorOpenAssetFileDescriptor = contentResolver.openAssetFileDescriptor(uri, "r");
                if (assetFileDescriptorOpenAssetFileDescriptor == null) {
                    Log.e(LOGTAG, "No asset file descriptor");
                    return false;
                }
                assetFileDescriptorOpenAssetFileDescriptor.close();
                Log.d(LOGTAG, "The uri is readable: " + uri);
                return true;
            }
        } catch (Exception e) {
            Log.e(LOGTAG, "Cannot read the uri: " + uri, e);
        }
        Log.d(LOGTAG, "The uri isn't readable: " + uri);
        return false;
    }

    @WrapForJNI
    private static GeckoViewInputStream getInstance(String str) {
        return new ContentInputStream(str);
    }
}
