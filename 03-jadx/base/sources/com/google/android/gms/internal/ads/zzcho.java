package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcho {
    private long zza;

    public final long zza(ByteBuffer byteBuffer) {
        zzauc zzaucVar;
        zzaub zzaubVar;
        long j = this.zza;
        if (j > 0) {
            return j;
        }
        try {
            ByteBuffer byteBufferDuplicate = byteBuffer.duplicate();
            byteBufferDuplicate.flip();
            Iterator it = new zzatx(new zzchn(byteBufferDuplicate), zzchs.zzb).zzc().iterator();
            while (true) {
                zzaucVar = null;
                if (!it.hasNext()) {
                    zzaubVar = null;
                    break;
                }
                zzatz zzatzVar = (zzatz) it.next();
                if (zzatzVar instanceof zzaub) {
                    zzaubVar = (zzaub) zzatzVar;
                    break;
                }
            }
            for (zzatz zzatzVar2 : zzaubVar.zzc()) {
                if (zzatzVar2 instanceof zzauc) {
                    zzaucVar = (zzauc) zzatzVar2;
                    break;
                }
            }
            long jZzd = (zzaucVar.zzd() * 1000) / zzaucVar.zzc();
            this.zza = jZzd;
            return jZzd;
        } catch (IOException | RuntimeException unused) {
            return 0L;
        }
    }
}
