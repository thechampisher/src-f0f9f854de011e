package com.google.android.gms.internal.ads;

import libcore.io.Memory;
import sun.misc.Unsafe;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzify extends zzifz {
    zzify(Unsafe unsafe) {
        super(unsafe);
    }

    @Override // com.google.android.gms.internal.ads.zzifz
    public final void zza(Object obj, long j, byte b) {
        if (zziga.zzb) {
            zziga.zzF(obj, j, b);
        } else {
            zziga.zzG(obj, j, b);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzifz
    public final boolean zzb(Object obj, long j) {
        return zziga.zzb ? zziga.zzw(obj, j) : zziga.zzx(obj, j);
    }

    /* JADX WARN: Failed to inline method: com.google.android.gms.internal.ads.zziga.zzy(java.lang.Object, long, boolean):void */
    /* JADX WARN: Failed to inline method: com.google.android.gms.internal.ads.zziga.zzz(java.lang.Object, long, boolean):void */
    /* JADX WARN: Unknown register number '(r5v0 'z' boolean)' in method call: com.google.android.gms.internal.ads.zziga.zzy(java.lang.Object, long, boolean):void */
    /* JADX WARN: Unknown register number '(r5v0 'z' boolean)' in method call: com.google.android.gms.internal.ads.zziga.zzz(java.lang.Object, long, boolean):void */
    @Override // com.google.android.gms.internal.ads.zzifz
    public final void zzc(Object obj, long j, boolean z) {
        if (zziga.zzb) {
            zziga.zzy(obj, j, z);
        } else {
            zziga.zzz(obj, j, z);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzifz
    public final float zzd(Object obj, long j) {
        return Float.intBitsToFloat(this.zza.getInt(obj, j));
    }

    @Override // com.google.android.gms.internal.ads.zzifz
    public final void zze(Object obj, long j, float f) {
        this.zza.putInt(obj, j, Float.floatToIntBits(f));
    }

    @Override // com.google.android.gms.internal.ads.zzifz
    public final double zzf(Object obj, long j) {
        return Double.longBitsToDouble(this.zza.getLong(obj, j));
    }

    @Override // com.google.android.gms.internal.ads.zzifz
    public final void zzg(Object obj, long j, double d) {
        this.zza.putLong(obj, j, Double.doubleToLongBits(d));
    }

    @Override // com.google.android.gms.internal.ads.zzifz
    public final byte zzh(long j) {
        return Memory.peekByte(j);
    }
}
