package com.gunes.tv;

import android.content.Context;
import android.os.Build;
import android.os.Process;
import android.util.Log;
import androidx.core.os.EnvironmentCompat;
import java.io.File;
import java.text.DateFormat;
import java.util.Date;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.io.FilesKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: AppCrashReporter.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fJ\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000e\u001a\u00020\u000fJ \u0010\u0011\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015H\u0002J \u0010\u0016\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015H\u0002J\u0010\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u000e\u001a\u00020\u000fH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/AppCrashReporter;", "", "<init>", "()V", "TAG", "", "REPORT_DIR", "REPORT_FILE_NAME", "REPORT_CHAR_LIMIT", "", "installed", "", "install", "", "context", "Landroid/content/Context;", "readLastCrashReport", "writeCrashReport", "thread", "Ljava/lang/Thread;", "throwable", "", "buildCrashReport", "getReportFile", "Ljava/io/File;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class AppCrashReporter {
    private static final int REPORT_CHAR_LIMIT = 120000;
    private static final String REPORT_DIR = "feedback";
    private static final String REPORT_FILE_NAME = "last-crash.txt";
    private static final String TAG = "GunesTV_CrashReporter";
    private static volatile boolean installed;
    public static final AppCrashReporter INSTANCE = new AppCrashReporter();
    public static final int $stable = 8;

    private AppCrashReporter() {
    }

    public final void install(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        if (installed) {
            return;
        }
        synchronized (this) {
            if (installed) {
                return;
            }
            final Context applicationContext = context.getApplicationContext();
            final Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: com.gunes.tv.AppCrashReporter$$ExternalSyntheticLambda0
                @Override // java.lang.Thread.UncaughtExceptionHandler
                public final void uncaughtException(Thread thread, Throwable th) {
                    AppCrashReporter.install$lambda$0$0(defaultUncaughtExceptionHandler, applicationContext, thread, th);
                }
            });
            installed = true;
            Unit unit = Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void install$lambda$0$0(Thread.UncaughtExceptionHandler uncaughtExceptionHandler, Context context, Thread thread, Throwable th) {
        Object objM11376constructorimpl;
        AppCrashReporter appCrashReporter = INSTANCE;
        try {
            Result.Companion companion = Result.INSTANCE;
            Intrinsics.checkNotNull(context);
            Intrinsics.checkNotNull(thread);
            Intrinsics.checkNotNull(th);
            appCrashReporter.writeCrashReport(context, thread, th);
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th2) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.e(TAG, "Crash report could not be written.", thM11379exceptionOrNullimpl);
        }
        if (uncaughtExceptionHandler != null) {
            uncaughtExceptionHandler.uncaughtException(thread, th);
        } else {
            Process.killProcess(Process.myPid());
            System.exit(10);
            throw new RuntimeException("System.exit returned normally, while it was supposed to halt JVM.");
        }
    }

    public final String readLastCrashReport(Context context) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        File reportFile = getReportFile(context);
        if (!reportFile.exists()) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            AppCrashReporter appCrashReporter = this;
            String strTake = StringsKt.take(FilesKt.readText$default(reportFile, null, 1, null), REPORT_CHAR_LIMIT);
            if (StringsKt.isBlank(strTake)) {
                strTake = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(strTake);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(TAG, "Crash report could not be read.", thM11379exceptionOrNullimpl);
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    private final void writeCrashReport(Context context, Thread thread, Throwable throwable) {
        File reportFile = getReportFile(context);
        File parentFile = reportFile.getParentFile();
        if (parentFile != null) {
            parentFile.mkdirs();
        }
        FilesKt.writeText$default(reportFile, buildCrashReport(context, thread, throwable), null, 2, null);
    }

    private final String buildCrashReport(Context context, Thread thread, Throwable throwable) {
        Object objM11376constructorimpl;
        String str = DateFormat.getDateTimeInstance(2, 2).format(new Date());
        try {
            Result.Companion companion = Result.INSTANCE;
            AppCrashReporter appCrashReporter = this;
            objM11376constructorimpl = Result.m11376constructorimpl(context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionName);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        String str2 = (String) objM11376constructorimpl;
        if (str2 == null) {
            str2 = EnvironmentCompat.MEDIA_UNKNOWN;
        }
        StringBuilder sb = new StringBuilder();
        sb.append("Captured At: " + str);
        sb.append('\n');
        sb.append("Package: " + context.getPackageName());
        sb.append('\n');
        sb.append("App Version: " + str2);
        sb.append('\n');
        sb.append("Device: " + Build.MANUFACTURER + " " + Build.MODEL);
        sb.append('\n');
        sb.append("Android: " + Build.VERSION.RELEASE + " (SDK " + Build.VERSION.SDK_INT + ")");
        sb.append('\n');
        String name = thread.getName();
        StringBuilder sb2 = new StringBuilder("Thread: ");
        sb2.append(name);
        sb.append(sb2.toString());
        sb.append("\n\nUnhandled Exception\n===================\n");
        sb.append(Log.getStackTraceString(throwable));
        sb.append('\n');
        return sb.toString();
    }

    private final File getReportFile(Context context) {
        return new File(new File(context.getNoBackupFilesDir(), REPORT_DIR), REPORT_FILE_NAME);
    }
}
