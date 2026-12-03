package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgcu implements zzggb {
    private final zzgcl zza;
    private final zzgcr zzb;
    private Context zzc;
    private View zzd;
    private Activity zze;
    private String zzf;
    private Map zzg;
    private zzaww zzh;
    private zzgdc zzi;

    /* synthetic */ zzgcu(zzgcl zzgclVar, zzgcr zzgcrVar, byte[] bArr) {
        this.zza = zzgclVar;
        this.zzb = zzgcrVar;
    }

    @Override // com.google.android.gms.internal.ads.zzggb
    public final zzggc zza() {
        zzimc.zzc(this.zzc, Context.class);
        zzimc.zzc(this.zzg, Map.class);
        zzimc.zzc(this.zzh, zzaww.class);
        zzimc.zzc(this.zzi, zzgdc.class);
        return new zzgcv(this.zza, this.zzb, this.zzc, this.zzd, this.zze, this.zzf, this.zzg, this.zzh, this.zzi);
    }

    @Override // com.google.android.gms.internal.ads.zzggb
    public final /* bridge */ /* synthetic */ zzggb zzd(Map map) {
        this.zzg = map;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzggb
    public final /* synthetic */ zzggb zze(String str) {
        this.zzf = str;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzggb
    public final /* synthetic */ zzggb zzf(Activity activity) {
        this.zze = activity;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzggb
    public final /* synthetic */ zzggb zzg(View view) {
        this.zzd = view;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzggb
    public final /* bridge */ /* synthetic */ zzggb zzb(zzgdc zzgdcVar) {
        zzgdcVar.getClass();
        this.zzi = zzgdcVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzggb
    public final /* bridge */ /* synthetic */ zzggb zzc(zzaww zzawwVar) {
        zzawwVar.getClass();
        this.zzh = zzawwVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzggb
    public final /* bridge */ /* synthetic */ zzggb zzh(Context context) {
        context.getClass();
        this.zzc = context;
        return this;
    }
}
