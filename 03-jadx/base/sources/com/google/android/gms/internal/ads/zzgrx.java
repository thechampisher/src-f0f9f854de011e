package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzgrx implements zzgsk {
    protected zzgrx() {
    }

    public static zzgrx zzc(char c) {
        return new zzgru(c);
    }

    @Override // com.google.android.gms.internal.ads.zzgsk
    @Deprecated
    public final /* synthetic */ boolean zza(Object obj) {
        return zzb(((Character) obj).charValue());
    }

    public abstract boolean zzb(char c);
}
