package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.WebViewFeature;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: StealthProbeDialog.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J&\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0016\b\u0002\u0010\f\u001a\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\t\u0018\u00010\r¨\u0006\u000e"}, d2 = {"Lcom/gunes/tv/StealthProbeDialog;", "", "<init>", "()V", "isStealthProbeCommand", "", TvContractCompat.PARAM_INPUT, "", "show", "", "context", "Landroid/content/Context;", "onNavigateUrl", "Lkotlin/Function1;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class StealthProbeDialog {
    public static final int $stable = 0;
    public static final StealthProbeDialog INSTANCE = new StealthProbeDialog();

    private StealthProbeDialog() {
    }

    public final boolean isStealthProbeCommand(String input) {
        Intrinsics.checkNotNullParameter(input, "input");
        String lowerCase = StringsKt.trim((CharSequence) input).toString().toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return Intrinsics.areEqual(lowerCase, "gunes://stealth") || Intrinsics.areEqual(lowerCase, "gunestv://stealth") || Intrinsics.areEqual(lowerCase, "about:stealth") || Intrinsics.areEqual(lowerCase, "stealth");
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void show$default(StealthProbeDialog stealthProbeDialog, Context context, Function1 function1, int i, Object obj) {
        if ((i & 2) != 0) {
            function1 = null;
        }
        stealthProbeDialog.show(context, function1);
    }

    public final void show(final Context context, final Function1<? super String, Unit> onNavigateUrl) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        Object objM11376constructorimpl3;
        String strJoinToString$default;
        Intrinsics.checkNotNullParameter(context, "context");
        BrowserIdentityProfile.INSTANCE.init(context);
        boolean zIsCronetActive = CronetNetworkEngine.INSTANCE.isCronetActive();
        try {
            Result.Companion companion = Result.INSTANCE;
            StealthProbeDialog stealthProbeDialog = this;
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(WebViewFeature.isFeatureSupported("REQUESTED_WITH_HEADER_ALLOW_LIST")));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = false;
        }
        boolean zBooleanValue = ((Boolean) objM11376constructorimpl).booleanValue();
        try {
            Result.Companion companion3 = Result.INSTANCE;
            StealthProbeDialog stealthProbeDialog2 = this;
            objM11376constructorimpl2 = Result.m11376constructorimpl(Boolean.valueOf(WebViewFeature.isFeatureSupported("USER_AGENT_METADATA")));
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
            objM11376constructorimpl2 = false;
        }
        boolean zBooleanValue2 = ((Boolean) objM11376constructorimpl2).booleanValue();
        try {
            Result.Companion companion5 = Result.INSTANCE;
            StealthProbeDialog stealthProbeDialog3 = this;
            objM11376constructorimpl3 = Result.m11376constructorimpl(Boolean.valueOf(WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)));
        } catch (Throwable th3) {
            Result.Companion companion6 = Result.INSTANCE;
            objM11376constructorimpl3 = Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl3)) {
            objM11376constructorimpl3 = false;
        }
        boolean zBooleanValue3 = ((Boolean) objM11376constructorimpl3).booleanValue();
        List<IframeResolverPipeline.DomainRecipe> allRecipes = IframeResolverPipeline.INSTANCE.getAllRecipes(context);
        if (allRecipes.isEmpty()) {
            strJoinToString$default = "Henüz kayıtlı domain reçetesi yok.";
        } else {
            strJoinToString$default = CollectionsKt.joinToString$default(CollectionsKt.take(allRecipes, 8), "\n", null, null, 0, null, new Function1() { // from class: com.gunes.tv.StealthProbeDialog$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return StealthProbeDialog.show$lambda$3((IframeResolverPipeline.DomainRecipe) obj);
                }
            }, 30, null);
        }
        String strMobileUserAgent = BrowserIdentityProfile.INSTANCE.mobileUserAgent(context);
        String strExtractChromeMajor = BrowserIdentityProfile.INSTANCE.extractChromeMajor(strMobileUserAgent);
        boolean zIsExtensionReady = GhostGeckoRuntimeManager.INSTANCE.isExtensionReady();
        StringBuilder sb = new StringBuilder("🦊 1. Evrensel Hayalet Motor: Mozilla GeckoView (Aşama 2)\n• Motor: Mozilla GeckoView (Tam Masaüstü/Mobil Firefox Çekirdeği)\n");
        sb.append("• Yerleşik WebExtension: ".concat(zIsExtensionReady ? "Aktif (ghost-sniffer@gunestv.internal)" : "Hazırlanıyor (İlk İframe'de Başlar)"));
        sb.append("\n• Ağ Yakalama: C++/Rust webRequest (Sayfa JS'sine %100 Görünmez)\n• Main-World JS Kancası: YOK (Sıfır window / console.log İzi)\n• Otomatik Oynatma: İzole Sandbox Koordinat Tespiti + Donanım MotionEvent\n\n🛡️ 2. Birleşik Ağ & TLS Parmak İzi (Faz 1)\n");
        sb.append("• Motor: ".concat(zIsCronetActive ? "Chromium Cronet (BoringSSL + HTTP/2 + QUIC)" : "OkHttp Fallback"));
        sb.append('\n');
        sb.append("• Chrome Sürümü: v" + strExtractChromeMajor);
        sb.append('\n');
        sb.append("• Mobil UA: " + StringsKt.take(strMobileUserAgent, 78) + "...");
        sb.append('\n');
        sb.append("• Sec-CH-UA: " + BrowserIdentityProfile.INSTANCE.buildSecChUa(strMobileUserAgent));
        sb.append("\n\n👻 3. Yedek Hayalet WebView & İzolasyon\n");
        sb.append("• X-Requested-With Bastırma: ".concat(zBooleanValue ? "Aktif (Sıfır Paket Sızıntısı)" : "WebView Sürümü Desteklemiyor"));
        sb.append('\n');
        sb.append("• Client Hints (UA Metadata): ".concat(zBooleanValue2 ? "Aktif (Tam Senkron)" : "Pasif"));
        sb.append('\n');
        sb.append("• DOCUMENT_START Enjeksiyon: ".concat(zBooleanValue3 ? "Aktif (Sayfa Öncesi Kanca)" : "Fallback (onPageStarted)"));
        sb.append("\n• Dokunuş Motoru: Gerçek Android MotionEvent (isTrusted = true)\n\n⚡ 4. Kademeli Çözücü & Domain Reçeteleri\n");
        sb.append(strJoinToString$default);
        sb.append('\n');
        AlertDialog.Builder positiveButton = new AlertDialog.Builder(context).setTitle("🕵️ Hayalet Motor & Stealth Tanılama").setMessage(sb.toString()).setPositiveButton("Kapat", (DialogInterface.OnClickListener) null);
        if (onNavigateUrl != null) {
            positiveButton.setNeutralButton("Bot Testi (Sannysoft)", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.StealthProbeDialog$$ExternalSyntheticLambda1
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    StealthProbeDialog.show$lambda$5(onNavigateUrl, dialogInterface, i);
                }
            });
            positiveButton.setNegativeButton("TLS / HTTP2 Testi", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.StealthProbeDialog$$ExternalSyntheticLambda2
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    StealthProbeDialog.show$lambda$6(onNavigateUrl, dialogInterface, i);
                }
            });
        } else {
            positiveButton.setNeutralButton("Önbelleği Temizle", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.StealthProbeDialog$$ExternalSyntheticLambda3
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    StealthProbeDialog.show$lambda$7(context, dialogInterface, i);
                }
            });
        }
        positiveButton.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence show$lambda$3(IframeResolverPipeline.DomainRecipe r) {
        Intrinsics.checkNotNullParameter(r, "r");
        return "• " + r.getHost() + ": [" + r.getPreferredTier() + "] ✅" + r.getSuccessCount() + " ❌" + r.getFailureCount() + " (~" + r.getAvgDurationMs() + "ms)";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void show$lambda$5(Function1 function1, DialogInterface dialogInterface, int i) {
        dialogInterface.dismiss();
        function1.invoke("https://bot.sannysoft.com");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void show$lambda$6(Function1 function1, DialogInterface dialogInterface, int i) {
        dialogInterface.dismiss();
        function1.invoke("https://tls.peet.ws/api/all");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void show$lambda$7(Context context, DialogInterface dialogInterface, int i) {
        IframeResolverPipeline.INSTANCE.clearMemoryCache();
        Toast.makeText(context, "Iframe akış önbelleği temizlendi", 0).show();
        dialogInterface.dismiss();
    }
}
