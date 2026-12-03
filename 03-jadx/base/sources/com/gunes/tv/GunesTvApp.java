package com.gunes.tv;

import android.app.Application;
import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import androidx.appcompat.app.AppCompatDelegate;
import java.io.File;
import java.security.Security;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.io.FilesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import org.conscrypt.Conscrypt;

/* JADX INFO: compiled from: GunesTvApp.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\b\u0007\u0018\u0000 \b2\u00020\u0001:\u0001\bB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0004\u001a\u00020\u0005H\u0016J\b\u0010\u0006\u001a\u00020\u0007H\u0002¨\u0006\t"}, d2 = {"Lcom/gunes/tv/GunesTvApp;", "Landroid/app/Application;", "<init>", "()V", "onCreate", "", "isIsolatedOrChildProcess", "", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public class GunesTvApp extends Application {
    private static final String PREFS_NAME = "AppSettings";
    private static final String THEME_KEY = "theme_mode";
    private static volatile Context appContext;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static final CoroutineScope processScope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getDefault()));

    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        if (isIsolatedOrChildProcess()) {
            return;
        }
        GunesTvApp gunesTvApp = this;
        AppCrashReporter.INSTANCE.install(gunesTvApp);
        AnnouncementMessagingKt.createAnnouncementNotificationChannel(gunesTvApp);
        AnnouncementMessagingKt.subscribeToGeneralAnnouncements();
        Security.insertProviderAt(Conscrypt.newProvider(), 1);
        appContext = getApplicationContext();
        RemoteResolverManager.INSTANCE.init(gunesTvApp);
        BrowserIdentityProfile.INSTANCE.init(gunesTvApp);
        CronetNetworkEngine.INSTANCE.warmUp(gunesTvApp);
        INSTANCE.applyThemeFromPrefs(gunesTvApp);
        AppLanguageManager.INSTANCE.applyFromPrefs(gunesTvApp);
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: com.gunes.tv.GunesTvApp$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                GunesTvApp.onCreate$lambda$0(this.f$0);
            }
        }, 1500L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$0(GunesTvApp gunesTvApp) {
        try {
            Result.Companion companion = Result.INSTANCE;
            GhostGeckoRuntimeManager.INSTANCE.getOrCreateRuntime(gunesTvApp);
            GhostGeckoRuntimeManager.INSTANCE.warmUpHomeSession(gunesTvApp);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    private final boolean isIsolatedOrChildProcess() {
        String string;
        try {
            if (Process.isIsolated()) {
                return true;
            }
        } catch (Throwable unused) {
        }
        try {
            if (Build.VERSION.SDK_INT >= 28) {
                string = Application.getProcessName();
            } else {
                String text$default = FilesKt.readText$default(new File("/proc/self/cmdline"), null, 1, null);
                int length = text$default.length() - 1;
                int i = 0;
                boolean z = false;
                while (i <= length) {
                    char cCharAt = text$default.charAt(!z ? i : length);
                    boolean z2 = Intrinsics.compare((int) cCharAt, 32) <= 0 || cCharAt == 0;
                    if (z) {
                        if (!z2) {
                            break;
                        }
                        length--;
                    } else if (z2) {
                        i++;
                    } else {
                        z = true;
                    }
                }
                string = text$default.subSequence(i, length + 1).toString();
            }
        } catch (Throwable unused2) {
            string = null;
        }
        String str = string;
        return (str == null || StringsKt.isBlank(str) || !StringsKt.contains$default((CharSequence) str, (CharSequence) ":", false, 2, (Object) null)) ? false : true;
    }

    /* JADX INFO: compiled from: GunesTvApp.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0005R\"\u0010\u0006\u001a\u0004\u0018\u00010\u00052\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u000e\u0010\t\u001a\u00020\nX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082T¢\u0006\u0002\n\u0000R\u0011\u0010\f\u001a\u00020\r¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u0013"}, d2 = {"Lcom/gunes/tv/GunesTvApp$Companion;", "", "<init>", "()V", "value", "Landroid/content/Context;", "appContext", "getAppContext", "()Landroid/content/Context;", "PREFS_NAME", "", "THEME_KEY", "processScope", "Lkotlinx/coroutines/CoroutineScope;", "getProcessScope", "()Lkotlinx/coroutines/CoroutineScope;", "applyThemeFromPrefs", "", "context", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final Context getAppContext() {
            return GunesTvApp.appContext;
        }

        public final CoroutineScope getProcessScope() {
            return GunesTvApp.processScope;
        }

        public final void applyThemeFromPrefs(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            AppCompatDelegate.setDefaultNightMode(context.getSharedPreferences(GunesTvApp.PREFS_NAME, 0).getInt(GunesTvApp.THEME_KEY, -1));
        }
    }
}
