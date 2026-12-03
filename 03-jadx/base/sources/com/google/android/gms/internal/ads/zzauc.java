package com.google.android.gms.internal.ads;

import java.nio.ByteBuffer;
import java.util.Date;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzauc extends zzild {
    private Date zzg;
    private Date zzh;
    private long zzi;
    private long zzj;
    private double zzk;
    private float zzl;
    private zziln zzm;
    private long zzn;

    public zzauc() {
        super("mvhd");
        this.zzk = 1.0d;
        this.zzl = 1.0f;
        this.zzm = zziln.zzj;
    }

    public final String toString() {
        return "MovieHeaderBox[creationTime=" + this.zzg + ";modificationTime=" + this.zzh + ";timescale=" + this.zzi + ";duration=" + this.zzj + ";rate=" + this.zzk + ";volume=" + this.zzl + ";matrix=" + this.zzm + ";nextTrackId=" + this.zzn + "]";
    }

    public final long zzc() {
        return this.zzi;
    }

    public final long zzd() {
        return this.zzj;
    }

    @Override // com.google.android.gms.internal.ads.zzilb
    public final void zze(ByteBuffer byteBuffer) {
        zzh(byteBuffer);
        if (zzg() == 1) {
            this.zzg = zzili.zza(zzaty.zzd(byteBuffer));
            this.zzh = zzili.zza(zzaty.zzd(byteBuffer));
            this.zzi = zzaty.zza(byteBuffer);
            this.zzj = zzaty.zzd(byteBuffer);
        } else {
            this.zzg = zzili.zza(zzaty.zza(byteBuffer));
            this.zzh = zzili.zza(zzaty.zza(byteBuffer));
            this.zzi = zzaty.zza(byteBuffer);
            this.zzj = zzaty.zza(byteBuffer);
        }
        this.zzk = zzaty.zze(byteBuffer);
        byte[] bArr = new byte[2];
        byteBuffer.get(bArr);
        this.zzl = ((short) ((bArr[1] & 255) | ((short) (65280 & (bArr[0] << 8))))) / 256.0f;
        zzaty.zzb(byteBuffer);
        zzaty.zza(byteBuffer);
        zzaty.zza(byteBuffer);
        this.zzm = new zziln(zzaty.zze(byteBuffer), zzaty.zze(byteBuffer), zzaty.zze(byteBuffer), zzaty.zze(byteBuffer), zzaty.zzf(byteBuffer), zzaty.zzf(byteBuffer), zzaty.zzf(byteBuffer), zzaty.zze(byteBuffer), zzaty.zze(byteBuffer));
        byteBuffer.getInt();
        byteBuffer.getInt();
        byteBuffer.getInt();
        byteBuffer.getInt();
        byteBuffer.getInt();
        byteBuffer.getInt();
        this.zzn = zzaty.zza(byteBuffer);
    }
}
