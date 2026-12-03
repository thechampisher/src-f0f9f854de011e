package com.google.android.gms.internal.ads;

import android.os.Bundle;
import android.os.Parcelable;
import android.text.TextUtils;
import androidx.core.graphics.Insets;
import com.google.android.gms.common.internal.Preconditions;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.util.ArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeub implements zzfbn {
    public final com.google.android.gms.ads.internal.client.zzr zza;
    public final String zzb;
    public final boolean zzc;
    public final String zzd;
    public final float zze;
    public final int zzf;
    public final int zzg;
    public final String zzh;
    public final int zzi;
    public final boolean zzj;
    public final Insets zzk;
    public final zzety zzl;

    public zzeub(com.google.android.gms.ads.internal.client.zzr zzrVar, String str, boolean z, String str2, float f, int i, int i2, String str3, int i3, boolean z2, Insets insets, zzety zzetyVar) {
        Preconditions.checkNotNull(zzrVar, "the adSize must not be null");
        this.zza = zzrVar;
        this.zzb = str;
        this.zzc = z;
        this.zzd = str2;
        this.zze = f;
        this.zzf = i;
        this.zzg = i2;
        this.zzh = str3;
        this.zzi = i3;
        this.zzj = z2;
        this.zzk = insets;
        this.zzl = zzetyVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbn
    public final /* bridge */ /* synthetic */ void zza(Object obj) {
        com.google.android.gms.ads.internal.client.zzr zzrVar = this.zza;
        Bundle bundle = (Bundle) obj;
        int i = zzrVar.zze;
        zzfks.zzb(bundle, "smart_w", "full", i == -1);
        int i2 = zzrVar.zzb;
        zzfks.zzb(bundle, "smart_h", "auto", i2 == -2);
        zzfks.zzd(bundle, "ene", true, zzrVar.zzj);
        zzfks.zzb(bundle, "rafmt", "102", zzrVar.zzm);
        zzfks.zzb(bundle, "rafmt", "108", zzrVar.zzp);
        zzfks.zzb(bundle, "rafmt", "103", zzrVar.zzn);
        zzfks.zzb(bundle, "rafmt", "105", zzrVar.zzo);
        zzfks.zzd(bundle, "inline_adaptive_slot", true, this.zzj);
        zzfks.zzd(bundle, "interscroller_slot", true, zzrVar.zzo);
        zzfks.zze(bundle, "format", this.zzb);
        zzfks.zzb(bundle, "fluid", "height", this.zzc);
        String str = this.zzd;
        zzfks.zzb(bundle, "sz", str, !TextUtils.isEmpty(str));
        bundle.putFloat("u_sd", this.zze);
        bundle.putInt(TranslateLanguage.SWAHILI, this.zzf);
        bundle.putInt("sh", this.zzg);
        String str2 = this.zzh;
        zzfks.zzb(bundle, "sc", str2, true ^ TextUtils.isEmpty(str2));
        int i3 = this.zzi;
        if (i3 != -1) {
            bundle.putInt("u_mso", i3);
        }
        Insets insets = this.zzk;
        if (insets != null) {
            bundle.putInt("sam_t", insets.top);
            bundle.putInt("sam_b", insets.bottom);
            bundle.putInt("sam_l", insets.left);
            bundle.putInt("sam_r", insets.right);
        }
        zzety zzetyVar = this.zzl;
        if (zzetyVar != null) {
            bundle.putInt("rc_tl", zzetyVar.zza);
            bundle.putInt("rc_tr", zzetyVar.zzb);
            bundle.putInt("rc_bl", zzetyVar.zzc);
            bundle.putInt("rc_br", zzetyVar.zzd);
        }
        ArrayList<? extends Parcelable> arrayList = new ArrayList<>();
        com.google.android.gms.ads.internal.client.zzr[] zzrVarArr = zzrVar.zzg;
        if (zzrVarArr == null) {
            Bundle bundle2 = new Bundle();
            bundle2.putInt("height", i2);
            bundle2.putInt("width", i);
            bundle2.putBoolean("is_fluid_height", zzrVar.zzi);
            arrayList.add(bundle2);
        } else {
            for (com.google.android.gms.ads.internal.client.zzr zzrVar2 : zzrVarArr) {
                Bundle bundle3 = new Bundle();
                bundle3.putBoolean("is_fluid_height", zzrVar2.zzi);
                bundle3.putInt("height", zzrVar2.zzb);
                bundle3.putInt("width", zzrVar2.zze);
                arrayList.add(bundle3);
            }
        }
        bundle.putParcelableArrayList("valid_ad_sizes", arrayList);
    }
}
