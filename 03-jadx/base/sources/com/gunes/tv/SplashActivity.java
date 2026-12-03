package com.gunes.tv;

import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import androidx.activity.EdgeToEdge;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.view.WindowCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.WindowInsetsControllerCompat;
import androidx.media3.common.C;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: SplashActivity.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0014J\b\u0010\b\u001a\u00020\u0005H\u0002J\u0010\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u000bH\u0016¨\u0006\f"}, d2 = {"Lcom/gunes/tv/SplashActivity;", "Landroidx/appcompat/app/AppCompatActivity;", "<init>", "()V", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "setupImmersiveMode", "onWindowFocusChanged", "hasFocus", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SplashActivity extends AppCompatActivity {
    public static final int $stable = 8;

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        final Uri data;
        SplashActivity splashActivity = this;
        AppLanguageManager.INSTANCE.applyFromPrefs(splashActivity);
        GunesTvApp.INSTANCE.applyThemeFromPrefs(splashActivity);
        AppColorPaletteManager.INSTANCE.applyPalette(this);
        super.onCreate(savedInstanceState);
        requestWindowFeature(1);
        AnnouncementPayload announcementPayloadExtractAnnouncementPayload = null;
        EdgeToEdge.enable$default(this, null, null, 3, null);
        setupImmersiveMode();
        setContentView(R.layout.activity_splash);
        Intent intent = getIntent();
        if (intent == null || (data = intent.getData()) == null || !Intrinsics.areEqual(data.getScheme(), "gunestv")) {
            data = null;
        }
        Intent intent2 = getIntent();
        if (intent2 != null) {
            String string = getString(R.string.app_name);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            announcementPayloadExtractAnnouncementPayload = AnnouncementMessagingKt.extractAnnouncementPayload(intent2, string, false);
        }
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: com.gunes.tv.SplashActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                SplashActivity.onCreate$lambda$1(this.f$0, data);
            }
        }, (data != null || (announcementPayloadExtractAnnouncementPayload != null)) ? 0L : C.DEFAULT_MAX_SEEK_TO_PREVIOUS_POSITION_MS);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$1(SplashActivity splashActivity, Uri uri) {
        if (splashActivity.isFinishing()) {
            return;
        }
        Intent intent = new Intent(splashActivity, (Class<?>) MainActivity.class);
        if (uri != null) {
            intent.putExtra("deep_link_uri", uri.toString());
        }
        Intent intent2 = splashActivity.getIntent();
        String string = splashActivity.getString(R.string.app_name);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        AnnouncementMessagingKt.copyAnnouncementPayloadFrom(intent, intent2, string);
        splashActivity.startActivity(intent);
        splashActivity.finish();
    }

    private final void setupImmersiveMode() {
        WindowInsetsControllerCompat insetsController = WindowCompat.getInsetsController(getWindow(), getWindow().getDecorView());
        Intrinsics.checkNotNullExpressionValue(insetsController, "getInsetsController(...)");
        insetsController.hide(WindowInsetsCompat.Type.systemBars());
        insetsController.setSystemBarsBehavior(2);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) {
            setupImmersiveMode();
        }
    }
}
