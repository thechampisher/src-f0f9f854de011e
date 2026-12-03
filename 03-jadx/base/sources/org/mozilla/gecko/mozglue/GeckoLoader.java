package org.mozilla.gecko.mozglue;

import android.app.Service;
import android.content.Context;
import android.os.Build;
import android.os.Environment;
import android.os.Process;
import android.os.UserManager;
import android.util.Log;
import dalvik.system.BaseDexClassLoader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.Collection;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.mozilla.gecko.GeckoAppShell;
import org.mozilla.geckoview.TranslationsController;

/* JADX INFO: loaded from: classes8.dex */
public final class GeckoLoader {
    private static final String LOGTAG = "GeckoLoader";
    private static File sGREDir;
    private static boolean sMozGlueLoaded;
    private static boolean sNSSLibsLoaded;
    private static boolean sSQLiteLibsLoaded;

    private static native void loadGeckoLibsNative();

    private static native void loadNSSLibsNative();

    private static native void loadSQLiteLibsNative();

    public static native void nativeRun(String[] strArr, int[] iArr, boolean z, String str);

    private static native void putenv(String str);

    public static native void suppressCrashDialog();

    private GeckoLoader() {
    }

    public static File getGREDir(Context context) {
        if (sGREDir == null) {
            sGREDir = new File(context.getApplicationInfo().dataDir);
        }
        return sGREDir;
    }

    private static void setupDownloadEnvironment(Context context) {
        try {
            File externalStoragePublicDirectory = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
            File externalFilesDir = context.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
            if (externalStoragePublicDirectory == null) {
                externalStoragePublicDirectory = new File(Environment.getExternalStorageDirectory().getPath(), TranslationsController.RuntimeTranslation.DOWNLOAD);
            }
            if (externalFilesDir == null) {
                externalFilesDir = externalStoragePublicDirectory;
            }
            putenv("DOWNLOADS_DIRECTORY=" + externalStoragePublicDirectory.getPath());
            putenv("UPDATES_DIRECTORY=" + externalFilesDir.getPath());
        } catch (Exception e) {
            Log.w(LOGTAG, "No download directory found.", e);
        }
    }

    private static void delTree(File file) {
        if (file.isDirectory()) {
            for (File file2 : file.listFiles()) {
                delTree(file2);
            }
        }
        file.delete();
    }

    private static File getTmpDir(Context context) {
        return new File(context.getCacheDir(), "gecko_temp");
    }

    private static String escapeDoubleQuotes(String str) {
        return str.replaceAll("\"", "\\\"");
    }

    private static void setupInitialPrefs(Map<String, Object> map) {
        if (map != null) {
            StringBuilder sb = new StringBuilder("MOZ_DEFAULT_PREFS=");
            for (String str : map.keySet()) {
                Object obj = map.get(str);
                if (obj != null) {
                    sb.append(String.format("pref(\"%s\",", escapeDoubleQuotes(str)));
                    if (obj instanceof String) {
                        sb.append(String.format("\"%s\"", escapeDoubleQuotes(obj.toString())));
                    } else if (obj instanceof Boolean) {
                        sb.append(((Boolean) obj).booleanValue() ? "true" : "false");
                    } else {
                        sb.append(obj.toString());
                    }
                    sb.append(");\n");
                }
            }
            putenv(sb.toString());
        }
    }

    public static synchronized void setupGeckoEnvironment(Context context, boolean z, String str, Collection<String> collection, Map<String, Object> map, boolean z2) {
        Iterator<String> it = collection.iterator();
        while (it.hasNext()) {
            putenv(it.next());
        }
        putenv("MOZ_ANDROID_PACKAGE_NAME=" + context.getPackageName());
        if (!z) {
            setupDownloadEnvironment(context);
            putenv("HOME=" + str);
            putenv("EXTERNAL_STORAGE=" + Environment.getDownloadCacheDirectory().getPath());
            putenv("CACHE_DIRECTORY=" + context.getCacheDir().getPath());
            File externalFilesDir = context.getExternalFilesDir(null);
            if (externalFilesDir != null) {
                putenv("PUBLIC_STORAGE=" + externalFilesDir.getPath());
            }
            UserManager userManager = (UserManager) context.getSystemService("user");
            if (userManager != null) {
                putenv("MOZ_ANDROID_USER_SERIAL_NUMBER=" + userManager.getSerialNumberForUser(Process.myUserHandle()));
            } else {
                Log.d(LOGTAG, "Unable to obtain user manager service on a device with SDK version " + Build.VERSION.SDK_INT);
            }
            setupInitialPrefs(map);
        }
        if (!z2) {
            File tmpDir = getTmpDir(context);
            if (!tmpDir.exists()) {
                tmpDir.mkdirs();
            }
            putenv("TMPDIR=" + tmpDir.getPath());
        }
        putenv("LANG=" + Locale.getDefault().toString());
        Class<? extends Service> crashHandlerService = GeckoAppShell.getCrashHandlerService();
        if (crashHandlerService != null) {
            putenv("MOZ_ANDROID_CRASH_HANDLER=" + context.getPackageName() + "/" + crashHandlerService.getName());
        }
        putenv("MOZ_ANDROID_DEVICE_SDK_VERSION=" + Build.VERSION.SDK_INT);
        putenv("MOZ_ANDROID_CPU_ABI=" + Build.CPU_ABI);
        loadLibsSetupLocked(context);
    }

    private static String getLibraryPath(String str) {
        String strFindLibrary;
        String strFindLibrary2 = ((BaseDexClassLoader) GeckoAppShell.class.getClassLoader()).findLibrary(str);
        if (strFindLibrary2 != null) {
            return strFindLibrary2;
        }
        ClassLoader classLoader = GeckoAppShell.getApplicationContext().getClassLoader();
        if (!(classLoader instanceof BaseDexClassLoader) || (strFindLibrary = ((BaseDexClassLoader) classLoader).findLibrary(str)) == null) {
            throw new RuntimeException("Could not find mozglue path.");
        }
        return strFindLibrary;
    }

    private static String getLibraryBase() {
        String libraryPath = getLibraryPath("mozglue");
        int iLastIndexOf = libraryPath.lastIndexOf(47);
        if (iLastIndexOf < 0) {
            throw new IllegalStateException("Invalid library path for libmozglue.so: " + libraryPath);
        }
        String strSubstring = libraryPath.substring(0, iLastIndexOf);
        Log.i(LOGTAG, "Library base=" + strSubstring);
        return strSubstring;
    }

    private static void loadLibsSetupLocked(Context context) {
        putenv("GRE_HOME=" + getGREDir(context).getPath());
        putenv("MOZ_ANDROID_LIBDIR=" + getLibraryBase());
    }

    public static synchronized void loadSQLiteLibs(Context context) {
        if (sSQLiteLibsLoaded) {
            return;
        }
        loadMozGlue(context);
        loadLibsSetupLocked(context);
        loadSQLiteLibsNative();
        sSQLiteLibsLoaded = true;
    }

    public static synchronized void loadNSSLibs(Context context) {
        if (sNSSLibsLoaded) {
            return;
        }
        loadMozGlue(context);
        loadLibsSetupLocked(context);
        loadNSSLibsNative();
        sNSSLibsLoaded = true;
    }

    private static String getCPUABI() {
        return Build.CPU_ABI;
    }

    private static boolean extractLibrary(Context context, String str, String str2) {
        String str3 = context.getApplicationInfo().sourceDir;
        if (!str3.endsWith(".apk")) {
            Log.w(LOGTAG, "sourceDir is not an APK.");
            return false;
        }
        File file = new File(str2);
        if (!file.isDirectory() && !file.mkdirs()) {
            Log.e(LOGTAG, "Couldn't create " + str2);
            return false;
        }
        for (String str4 : Build.SUPPORTED_ABIS) {
            if (tryLoadWithABI(str, str2, str3, str4)) {
                return true;
            }
        }
        return false;
    }

    private static boolean tryLoadWithABI(String str, String str2, String str3, String str4) {
        boolean z;
        try {
            ZipFile zipFile = new ZipFile(new File(str3));
            try {
                String str5 = "lib/" + str4 + "/lib" + str + ".so";
                ZipEntry entry = zipFile.getEntry(str5);
                if (entry == null) {
                    Log.w(LOGTAG, str5 + " not found in APK " + str3);
                    zipFile.close();
                    return false;
                }
                InputStream inputStream = zipFile.getInputStream(entry);
                try {
                    String str6 = str2 + "/lib" + str + ".so";
                    FileOutputStream fileOutputStream = new FileOutputStream(str6);
                    byte[] bArr = new byte[1024];
                    Log.d(LOGTAG, "Copying " + str5 + " to " + str6);
                    while (true) {
                        try {
                            try {
                                int i = inputStream.read(bArr, 0, 1024);
                                if (i == -1) {
                                    break;
                                }
                                fileOutputStream.write(bArr, 0, i);
                            } catch (Exception e) {
                                Log.w(LOGTAG, "Failing library copy.", e);
                                fileOutputStream.close();
                                z = true;
                            }
                        } catch (Throwable th) {
                            fileOutputStream.close();
                            throw th;
                        }
                    }
                    fileOutputStream.close();
                    z = false;
                    if (z) {
                        new File(str6).delete();
                    } else {
                        Log.d(LOGTAG, "Marking " + str6 + " as executable.");
                        new File(str6).setExecutable(true);
                    }
                    boolean z2 = !z;
                    inputStream.close();
                    zipFile.close();
                    return z2;
                } catch (Throwable th2) {
                    inputStream.close();
                    throw th2;
                }
            } catch (Throwable th3) {
                zipFile.close();
                throw th3;
            }
        } catch (Exception e2) {
            Log.e(LOGTAG, "Failed to extract lib from APK.", e2);
            return false;
        }
    }

    private static boolean attemptLoad(String str) {
        try {
            System.loadLibrary(str);
            return true;
        } catch (Throwable th) {
            Log.wtf(LOGTAG, "Couldn't load " + str + ": " + th);
            return false;
        }
    }

    public static Throwable doLoadLibrary(Context context, String str) {
        try {
            System.loadLibrary(str);
            return null;
        } catch (Throwable th) {
            String libraryPath = getLibraryPath(str);
            if (new File(libraryPath).exists()) {
                if (attemptLoad(libraryPath)) {
                    return null;
                }
                throw new RuntimeException("Library exists but couldn't load.Path: " + libraryPath + " lib: " + str, th);
            }
            throw new RuntimeException("Library doesn't exist when it should.Path: " + libraryPath + " lib: " + str, th);
        }
    }

    public static synchronized void loadMozGlue(Context context) {
        if (sMozGlueLoaded) {
            return;
        }
        doLoadLibrary(context, "mozglue");
        sMozGlueLoaded = true;
    }

    public static synchronized void loadGeckoLibs(Context context) {
        loadLibsSetupLocked(context);
        loadGeckoLibsNative();
    }

    public static class AbortException extends Exception {
        public AbortException(String str) {
            super(str);
        }
    }

    public static void abort(String str) {
        Thread threadCurrentThread = Thread.currentThread();
        Thread.UncaughtExceptionHandler uncaughtExceptionHandler = threadCurrentThread.getUncaughtExceptionHandler();
        if (uncaughtExceptionHandler != null) {
            uncaughtExceptionHandler.uncaughtException(threadCurrentThread, new AbortException(str));
        }
    }
}
