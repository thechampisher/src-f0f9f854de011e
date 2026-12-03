package com.google.android.gms.internal.ads;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgoa implements zzgnx {
    private final zzgph zza;
    private final long zzb;

    zzgoa(zzgbo zzgboVar, zzgph zzgphVar, long j) {
        this.zza = zzgphVar;
        this.zzb = j;
    }

    private static boolean zzc(zzgeu zzgeuVar) {
        int iZza = zzgeuVar.zzb().zza().zza();
        int iZzb = zzgeuVar.zzb().zza().zzb();
        byte[] versionArray = zzauk.zza();
        Intrinsics.checkNotNullParameter(versionArray, "versionArray");
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(6);
        Intrinsics.checkNotNullExpressionValue(byteBufferAllocate, "allocate(...)");
        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
        byteBufferAllocate.putShort((short) iZza);
        byteBufferAllocate.putInt(iZzb);
        byte[] bArrArray = byteBufferAllocate.array();
        Intrinsics.checkNotNullExpressionValue(bArrArray, "array(...)");
        return Arrays.equals(bArrArray, versionArray);
    }

    @Override // com.google.android.gms.internal.ads.zzgnx
    public final boolean zza(zzgeu zzgeuVar) {
        if (zzgeuVar == null || zzgeuVar.equals(zzgeu.zzg())) {
            this.zza.zzb(20202);
            return true;
        }
        if (!zzc(zzgeuVar)) {
            this.zza.zzb(20205);
            return true;
        }
        boolean z = zzgeuVar.zzb().zzc() - System.currentTimeMillis() <= this.zzb;
        if (z) {
            this.zza.zzb(20203);
        }
        return z;
    }

    @Override // com.google.android.gms.internal.ads.zzgnx
    public final boolean zzb(zzgeu zzgeuVar) {
        if (zzgeuVar == null || zzgeuVar.equals(zzgeu.zzg())) {
            this.zza.zzb(20204);
            return false;
        }
        if (zzc(zzgeuVar)) {
            return true;
        }
        this.zza.zzb(20206);
        return false;
    }
}
