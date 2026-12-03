package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.google.android.gms.common.internal.safeparcel.SafeParcelWriter;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzflz extends AbstractSafeParcelable {
    public static final Parcelable.Creator<zzflz> CREATOR = new zzfma();

    @Nullable
    public final Context zza;
    public final zzflw zzb;
    public final int zzc;
    public final int zzd;
    public final int zze;
    public final String zzf;
    public final int zzg;
    private final zzflw[] zzh;
    private final int zzi;
    private final int zzj;
    private final int zzk;
    private final int[] zzl;
    private final int[] zzm;

    public zzflz(int i, int i2, int i3, int i4, String str, int i5, int i6) {
        zzflw[] zzflwVarArrValues = zzflw.values();
        this.zzh = zzflwVarArrValues;
        int[] iArrZza = zzflx.zza();
        this.zzl = iArrZza;
        int[] iArrZza2 = zzfly.zza();
        this.zzm = iArrZza2;
        this.zza = null;
        this.zzi = i;
        this.zzb = zzflwVarArrValues[i];
        this.zzc = i2;
        this.zzd = i3;
        this.zze = i4;
        this.zzf = str;
        this.zzj = i5;
        this.zzg = iArrZza[i5];
        this.zzk = i6;
        int i7 = iArrZza2[i6];
    }

    @Nullable
    public static zzflz zza(zzflw zzflwVar, Context context) {
        if (zzflwVar == zzflw.Rewarded) {
            return new zzflz(context, zzflwVar, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzho)).intValue(), ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhu)).intValue(), ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhw)).intValue(), (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhy), (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhq), (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhs));
        }
        if (zzflwVar == zzflw.Interstitial) {
            return new zzflz(context, zzflwVar, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhp)).intValue(), ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhv)).intValue(), ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhx)).intValue(), (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhz), (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhr), (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzht));
        }
        if (zzflwVar != zzflw.AppOpen) {
            return null;
        }
        return new zzflz(context, zzflwVar, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhC)).intValue(), ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhE)).intValue(), ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhF)).intValue(), (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhA), (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhB), (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhD));
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int i2 = this.zzi;
        int iBeginObjectHeader = SafeParcelWriter.beginObjectHeader(parcel);
        SafeParcelWriter.writeInt(parcel, 1, i2);
        SafeParcelWriter.writeInt(parcel, 2, this.zzc);
        SafeParcelWriter.writeInt(parcel, 3, this.zzd);
        SafeParcelWriter.writeInt(parcel, 4, this.zze);
        SafeParcelWriter.writeString(parcel, 5, this.zzf, false);
        SafeParcelWriter.writeInt(parcel, 6, this.zzj);
        SafeParcelWriter.writeInt(parcel, 7, this.zzk);
        SafeParcelWriter.finishObjectHeader(parcel, iBeginObjectHeader);
    }

    private zzflz(@Nullable Context context, zzflw zzflwVar, int i, int i2, int i3, String str, String str2, String str3) {
        this.zzh = zzflw.values();
        this.zzl = zzflx.zza();
        this.zzm = zzfly.zza();
        this.zza = context;
        this.zzi = zzflwVar.ordinal();
        this.zzb = zzflwVar;
        this.zzc = i;
        this.zzd = i2;
        this.zze = i3;
        this.zzf = str;
        int i4 = "oldest".equals(str2) ? 1 : (!"lru".equals(str2) && "lfu".equals(str2)) ? 3 : 2;
        this.zzg = i4;
        this.zzj = i4 - 1;
        this.zzk = 0;
    }
}
