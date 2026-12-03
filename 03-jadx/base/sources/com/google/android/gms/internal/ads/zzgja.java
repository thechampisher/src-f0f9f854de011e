package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.view.InputEvent;
import android.view.View;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgja implements zzgev {
    private final zzilo zza;
    private final zzilo zzb;
    private final zzilo zzc;
    private final boolean zzd;
    private final long zze;

    zzgja(zzilo zziloVar, zzilo zziloVar2, zzilo zziloVar3, boolean z, long j) {
        this.zza = zziloVar;
        this.zzb = zziloVar2;
        this.zzc = zziloVar3;
        this.zzd = z;
        this.zze = j;
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final String zza() {
        return ((zzgkf) this.zzb.zzb()).zza();
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final ListenableFuture zzb() {
        if (this.zzd) {
            return (zzhan) zzhav.zzj((zzhan) zzhav.zzj((zzhan) zzhav.zzg(zzhan.zzw(((zzgjs) this.zza.zzb()).zzb()), Throwable.class, zzgiw.zza, zzhbm.zza()), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgix
                @Override // com.google.android.gms.internal.ads.zzhad
                public final /* synthetic */ ListenableFuture zza(Object obj) {
                    return this.zza.zzj((zzgjr) obj);
                }
            }, zzhbm.zza()), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgiy
                @Override // com.google.android.gms.internal.ads.zzhad
                public final /* synthetic */ ListenableFuture zza(Object obj) {
                    return this.zza.zzk((Boolean) obj);
                }
            }, zzhbm.zza());
        }
        zzhan zzhanVar = (zzhan) zzhav.zzj((zzhan) zzhav.zzg(zzhan.zzw(((zzglz) this.zzc.zzb()).zza()), Throwable.class, zzgiz.zza, zzhbm.zza()), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgiu
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzh((Boolean) obj);
            }
        }, zzhbm.zza());
        zzhanVar.addListener(new Runnable() { // from class: com.google.android.gms.internal.ads.zzgiv
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzi();
            }
        }, zzhbm.zza());
        return zzhanVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final ListenableFuture zzc(Context context) {
        return ((zzgkf) this.zzb.zzb()).zzc(context);
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final ListenableFuture zzd(Context context, String str, View view, Activity activity) {
        return ((zzgkf) this.zzb.zzb()).zzd(context, null, view, activity);
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final ListenableFuture zze(Context context, String str, View view, Activity activity) {
        return ((zzgkf) this.zzb.zzb()).zze(context, str, view, null);
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final void zzf(InputEvent inputEvent) {
        ((zzgkf) this.zzb.zzb()).zzf(inputEvent);
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final int zzg() {
        return ((zzgkf) this.zzb.zzb()).zzg();
    }

    final /* synthetic */ ListenableFuture zzh(Boolean bool) {
        return ((zzgkf) this.zzb.zzb()).zzb();
    }

    final /* synthetic */ void zzi() {
        ((zzgjs) this.zza.zzb()).zza(this.zze);
    }

    final /* synthetic */ ListenableFuture zzj(zzgjr zzgjrVar) {
        return ((zzglz) this.zzc.zzb()).zza();
    }

    final /* synthetic */ ListenableFuture zzk(Boolean bool) {
        return ((zzgkf) this.zzb.zzb()).zzb();
    }
}
