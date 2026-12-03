package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.view.MotionEvent;
import android.view.View;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import java.util.Arrays;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcmn implements zzazu {
    private final Context zza;
    private final zzgcb zzb;

    zzcmn(Context context, VersionInfoParcel versionInfoParcel) {
        this.zza = context;
        int iIntValue = ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdD)).intValue();
        int i = 2;
        if (iIntValue != 1) {
            i = (iIntValue == 2 || iIntValue != 3) ? 3 : 4;
        }
        zzgcw zzgcwVarZze = zzgcx.zze();
        zzgcwVarZze.zza(((Float) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdJ)).floatValue());
        zzgcx zzgcxVar = (zzgcx) zzgcwVarZze.zzbu();
        zzgcy zzgcyVarZzi = zzgcz.zzi();
        zzgcyVarZzi.zza(((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdK)).booleanValue());
        zzgcyVarZzi.zzb(((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdM)).longValue());
        zzgcz zzgczVar = (zzgcz) zzgcyVarZzi.zzbu();
        zzgce zzgceVarZzw = zzgcf.zzw();
        zzgceVarZzw.zzi(i);
        zzgceVarZzw.zzb(versionInfoParcel.afmaVersion);
        zzgceVarZzw.zza(((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdk)).booleanValue());
        zzgceVarZzw.zzh(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdA)).intValue() == -1);
        zzgceVarZzw.zzg(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdC)).intValue());
        zzgceVarZzw.zze(((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdL)).longValue());
        zzgceVarZzw.zzd(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdB)).intValue());
        zzgceVarZzw.zzc(zzgcxVar);
        zzgceVarZzw.zzf(zzgczVar);
        zzgcb zzgcbVarZza = zzgcb.zza(context, zzcew.zza, (zzgcf) zzgceVarZzw.zzbu());
        this.zzb = zzgcbVarZza;
        zzgcbVarZza.zzb();
    }

    public final String zza() {
        int iZzh = this.zzb.zzh() - 1;
        if (iZzh == 1) {
            return "1.0";
        }
        if (iZzh != 2) {
            return iZzh != 3 ? "uns" : "3.0";
        }
        return "2.0";
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final void zzd(MotionEvent motionEvent) {
        if (motionEvent == null) {
            return;
        }
        this.zzb.zzg(motionEvent);
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    @Deprecated
    public final void zze(int i, int i2, int i3) {
        com.google.android.gms.ads.internal.client.zzay.zza();
        Context context = this.zza;
        float fZzE = com.google.android.gms.ads.internal.util.client.zzf.zzE(context, i);
        com.google.android.gms.ads.internal.client.zzay.zza();
        float fZzE2 = com.google.android.gms.ads.internal.util.client.zzf.zzE(context, i2);
        zzgcb zzgcbVar = this.zzb;
        long j = i3;
        MotionEvent motionEventObtain = MotionEvent.obtain(0L, j, 0, fZzE, fZzE2, 0);
        zzgcbVar.zzg(motionEventObtain);
        motionEventObtain.recycle();
        com.google.android.gms.ads.internal.client.zzay.zza();
        float fZzE3 = com.google.android.gms.ads.internal.util.client.zzf.zzE(context, i);
        com.google.android.gms.ads.internal.client.zzay.zza();
        MotionEvent motionEventObtain2 = MotionEvent.obtain(0L, j, 2, fZzE3, com.google.android.gms.ads.internal.util.client.zzf.zzE(context, i2), 0);
        zzgcbVar.zzg(motionEventObtain2);
        motionEventObtain2.recycle();
        com.google.android.gms.ads.internal.client.zzay.zza();
        float fZzE4 = com.google.android.gms.ads.internal.util.client.zzf.zzE(context, i);
        com.google.android.gms.ads.internal.client.zzay.zza();
        MotionEvent motionEventObtain3 = MotionEvent.obtain(0L, j, 1, fZzE4, com.google.android.gms.ads.internal.util.client.zzf.zzE(context, i2), 0);
        zzgcbVar.zzg(motionEventObtain3);
        motionEventObtain3.recycle();
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzf(Context context, String str, View view, Activity activity) {
        return this.zzb.zze(context, str, view, null);
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzg(Context context, String str, View view) {
        return this.zzb.zze(context, str, view, null);
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final void zzh(View view) {
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final void zzi(StackTraceElement[] stackTraceElementArr) {
        this.zzb.zzf(Arrays.asList(stackTraceElementArr));
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzj(Context context, View view, Activity activity) {
        return this.zzb.zzd(context, null, view, activity);
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzk(Context context) {
        return this.zzb.zzc(context);
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzl(Context context) {
        return this.zzb.zzc(context);
    }
}
