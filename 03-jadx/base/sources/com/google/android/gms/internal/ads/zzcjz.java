package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.webkit.WebChromeClient;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.common.util.Predicate;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.List;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public interface zzcjz extends com.google.android.gms.ads.internal.client.zza, zzdkd, zzcjq, zzbrr, zzclg, zzcll, zzbsd, zzbdv, zzclp, com.google.android.gms.ads.internal.zzn, zzcls, zzclt, zzcgs, zzclu {
    boolean canGoBack();

    void destroy();

    @Override // com.google.android.gms.internal.ads.zzcll, com.google.android.gms.internal.ads.zzcgs
    Context getContext();

    int getHeight();

    ViewGroup.LayoutParams getLayoutParams();

    void getLocationOnScreen(int[] iArr);

    int getMeasuredHeight();

    int getMeasuredWidth();

    ViewParent getParent();

    int getWidth();

    void goBack();

    boolean isAttachedToWindow();

    void loadData(String str, String str2, String str3);

    void loadDataWithBaseURL(String str, String str2, String str3, String str4, String str5);

    void loadUrl(String str);

    void measure(int i, int i2);

    void onPause();

    void onResume();

    @Override // com.google.android.gms.internal.ads.zzcgs
    void setBackgroundColor(int i);

    void setOnClickListener(View.OnClickListener onClickListener);

    void setOnTouchListener(View.OnTouchListener onTouchListener);

    void setWebChromeClient(WebChromeClient webChromeClient);

    void setWebViewClient(WebViewClient webViewClient);

    @Override // com.google.android.gms.internal.ads.zzcjq
    zzfjk zzC();

    WebView zzD();

    @Override // com.google.android.gms.internal.ads.zzclu
    View zzE();

    List zzF();

    void zzG();

    void zzH(int i);

    void zzI();

    void zzJ();

    Context zzK();

    com.google.android.gms.ads.internal.overlay.zzm zzL();

    com.google.android.gms.ads.internal.overlay.zzm zzM();

    @Override // com.google.android.gms.internal.ads.zzclr
    zzcmj zzN();

    String zzO();

    zzclx zzP();

    WebViewClient zzQ();

    boolean zzR();

    @Override // com.google.android.gms.internal.ads.zzcls
    zzazz zzS();

    zzfkh zzT();

    zzeks zzU();

    zzekq zzV();

    boolean zzW();

    boolean zzX();

    void zzY();

    boolean zzZ();

    boolean zzaA(boolean z, int i);

    boolean zzaB();

    @Override // com.google.android.gms.internal.ads.zzclg
    zzfjn zzaC();

    void zzaD(zzfjk zzfjkVar, zzfjn zzfjnVar);

    void zzaE(boolean z);

    ListenableFuture zzaF();

    void zzaG(boolean z);

    boolean zzaa();

    void zzab(String str, zzbov zzbovVar);

    void zzac(String str, zzbov zzbovVar);

    void zzad(String str, Predicate predicate);

    void zzae(com.google.android.gms.ads.internal.overlay.zzm zzmVar);

    void zzaf(zzcmj zzcmjVar);

    void zzag(boolean z);

    void zzah();

    void zzai(Context context);

    void zzaj(boolean z);

    void zzak(zzeks zzeksVar);

    void zzal(zzekq zzekqVar);

    void zzam(int i);

    void zzan(com.google.android.gms.ads.internal.overlay.zzm zzmVar);

    void zzao(boolean z);

    void zzap();

    void zzaq(zzbkw zzbkwVar);

    zzbkw zzar();

    void zzas(boolean z);

    void zzat();

    void zzau(String str, String str2, String str3);

    void zzav();

    void zzaw(boolean z);

    void zzax(zzbkt zzbktVar);

    void zzay(zzbfi zzbfiVar);

    zzbfi zzaz();

    @Override // com.google.android.gms.internal.ads.zzcgs
    zzclf zzh();

    @Override // com.google.android.gms.internal.ads.zzcll, com.google.android.gms.internal.ads.zzcgs
    Activity zzj();

    @Override // com.google.android.gms.internal.ads.zzcgs
    com.google.android.gms.ads.internal.zza zzk();

    @Override // com.google.android.gms.internal.ads.zzcgs
    zzbii zzq();

    @Override // com.google.android.gms.internal.ads.zzclt, com.google.android.gms.internal.ads.zzcgs
    VersionInfoParcel zzs();

    @Override // com.google.android.gms.internal.ads.zzcgs
    void zzt(String str, zzcif zzcifVar);

    @Override // com.google.android.gms.internal.ads.zzcgs
    void zzw(zzclf zzclfVar);
}
