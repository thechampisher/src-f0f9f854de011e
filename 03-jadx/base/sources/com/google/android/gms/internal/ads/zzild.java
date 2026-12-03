package com.google.android.gms.internal.ads;

import java.nio.ByteBuffer;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzild extends zzilb implements zzatz {
    private int zzg;

    protected zzild(String str) {
        super("mvhd");
    }

    public final int zzg() {
        if (!this.zzb) {
            zzf();
        }
        return this.zzg;
    }

    protected final long zzh(ByteBuffer byteBuffer) {
        this.zzg = zzaty.zzc(byteBuffer.get());
        zzaty.zzb(byteBuffer);
        byteBuffer.get();
        return 4L;
    }
}
