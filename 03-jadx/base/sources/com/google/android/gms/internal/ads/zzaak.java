package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaak {
    public final zzbg zza;
    public final int[] zzb;

    public zzaak(zzbg zzbgVar, int[] iArr, int i) {
        if (iArr.length == 0) {
            zzef.zzf("ETSDefinition", "Empty tracks are not allowed", new IllegalArgumentException());
        }
        this.zza = zzbgVar;
        this.zzb = iArr;
    }
}
