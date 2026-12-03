package com.gunes.tv;

import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import androidx.activity.EdgeToEdge;
import androidx.appcompat.app.AppCompatActivity;
import com.google.android.gms.ads.AdError;
import com.google.android.gms.ads.FullScreenContentCallback;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: InterstitialAdHostActivity.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\b\u001a\u00020\t2\b\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0014J\b\u0010\f\u001a\u00020\tH\u0014J\b\u0010\r\u001a\u00020\tH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u000e"}, d2 = {"Lcom/gunes/tv/InterstitialAdHostActivity;", "Landroidx/appcompat/app/AppCompatActivity;", "<init>", "()V", "showAttempted", "", "activeAd", "Lcom/gunes/tv/HostedInterstitialAd;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onResume", "finishAndReturnToPlayer", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class InterstitialAdHostActivity extends AppCompatActivity {
    public static final int $stable = 8;
    private HostedInterstitialAd activeAd;
    private boolean showAttempted;

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        EdgeToEdge.enable$default(this, null, null, 3, null);
        super.onCreate(savedInstanceState);
        View view = new View(this);
        view.setBackgroundColor(-16777216);
        setContentView(view);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        Object objM11376constructorimpl;
        super.onResume();
        if (this.showAttempted) {
            return;
        }
        this.showAttempted = true;
        final HostedInterstitialAd hostedInterstitialAdConsume = HostedInterstitialAdBridge.INSTANCE.consume();
        this.activeAd = hostedInterstitialAdConsume;
        if (hostedInterstitialAdConsume == null) {
            Log.w("InterstitialAdHost", "Host acildi ama bekleyen reklam bulunamadi");
            finishAndReturnToPlayer();
            return;
        }
        hostedInterstitialAdConsume.getAd().setFullScreenContentCallback(new FullScreenContentCallback() { // from class: com.gunes.tv.InterstitialAdHostActivity.onResume.1
            @Override // com.google.android.gms.ads.FullScreenContentCallback
            public void onAdShowedFullScreenContent() {
                Log.d("InterstitialAdHost", "Host reklam gosterdi");
                hostedInterstitialAdConsume.getOnAdShowed().invoke();
            }

            @Override // com.google.android.gms.ads.FullScreenContentCallback
            public void onAdDismissedFullScreenContent() {
                Log.d("InterstitialAdHost", "Host reklam kapandi");
                hostedInterstitialAdConsume.getOnAdDismissed().invoke();
                this.activeAd = null;
                this.finishAndReturnToPlayer();
            }

            @Override // com.google.android.gms.ads.FullScreenContentCallback
            public void onAdFailedToShowFullScreenContent(AdError adError) {
                Intrinsics.checkNotNullParameter(adError, "adError");
                Log.d("InterstitialAdHost", "Host reklam gosteremedi: " + adError.getMessage());
                hostedInterstitialAdConsume.getOnAdFailedToShow().invoke(adError);
                this.activeAd = null;
                this.finishAndReturnToPlayer();
            }
        });
        Log.d("InterstitialAdHost", "Host reklam show cagrisi yapiyor");
        try {
            Result.Companion companion = Result.INSTANCE;
            InterstitialAdHostActivity interstitialAdHostActivity = this;
            hostedInterstitialAdConsume.getAd().show(this);
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w("InterstitialAdHost", "Host show cagrisi hata verdi: " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
            hostedInterstitialAdConsume.getOnShowCallFailed().invoke(thM11379exceptionOrNullimpl);
            this.activeAd = null;
            finishAndReturnToPlayer();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void finishAndReturnToPlayer() {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            InterstitialAdHostActivity interstitialAdHostActivity = this;
            Intent intent = new Intent(this, (Class<?>) MainActivity.class);
            intent.addFlags(805437440);
            startActivity(intent);
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w("InterstitialAdHost", "MainActivity geri getirilemedi: " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
        }
        finish();
        if (Build.VERSION.SDK_INT >= 34) {
            overrideActivityTransition(1, 0, 0);
        } else {
            overridePendingTransition(0, 0);
        }
    }
}
