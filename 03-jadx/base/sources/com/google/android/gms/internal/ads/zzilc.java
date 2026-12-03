package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.nio.ByteBuffer;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzilc extends zzilf implements zzatz {
    protected final String zza = "moov";

    public zzilc(String str) {
    }

    @Override // com.google.android.gms.internal.ads.zzatz
    public final String zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzatz
    public final void zzb(zzilg zzilgVar, ByteBuffer byteBuffer, long j, zzatw zzatwVar) throws IOException {
        zzilgVar.zzc();
        byteBuffer.remaining();
        byteBuffer.remaining();
        this.zzc = zzilgVar;
        this.zze = zzilgVar.zzc();
        zzilgVar.zzd(zzilgVar.zzc() + j);
        this.zzf = zzilgVar.zzc();
        this.zzb = zzatwVar;
    }
}
