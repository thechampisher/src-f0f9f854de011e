package com.google.android.gms.internal.ads;

import androidx.media3.exoplayer.audio.SilenceSkippingAudioProcessor;
import java.io.EOFException;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzaly implements zzamf {
    private final zzame zza;
    private final long zzb;
    private final long zzc;
    private final zzamj zzd;
    private int zze;
    private long zzf;
    private long zzg;
    private long zzh;
    private long zzi;
    private long zzj;
    private long zzk;
    private long zzl;

    public zzaly(zzamj zzamjVar, long j, long j2, long j3, long j4, boolean z) {
        zzgsj.zza(j >= 0 && j2 > j);
        this.zzd = zzamjVar;
        this.zzb = j;
        this.zzc = j2;
        if (j3 == j2 - j || z) {
            this.zzf = j4;
            this.zze = 4;
        } else {
            this.zze = 0;
        }
        this.zza = new zzame();
    }

    @Override // com.google.android.gms.internal.ads.zzamf
    public final void zzb(long j) {
        long j2 = this.zzf - 1;
        String str = zzfk.zza;
        this.zzh = Math.max(0L, Math.min(j, j2));
        this.zze = 2;
        this.zzi = this.zzb;
        this.zzj = this.zzc;
        this.zzk = 0L;
        this.zzl = this.zzf;
    }

    @Override // com.google.android.gms.internal.ads.zzamf
    public final /* bridge */ /* synthetic */ zzagj zzc() {
        byte[] bArr = null;
        if (this.zzf != 0) {
            return new zzalx(this, bArr);
        }
        return null;
    }

    final /* synthetic */ long zzd() {
        return this.zzb;
    }

    final /* synthetic */ long zze() {
        return this.zzc;
    }

    final /* synthetic */ zzamj zzf() {
        return this.zzd;
    }

    final /* synthetic */ long zzg() {
        return this.zzf;
    }

    /* JADX WARN: Code duplicated, block: B:39:0x00bb A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:40:0x00bc  */
    @Override // com.google.android.gms.internal.ads.zzamf
    public final long zza(zzafg zzafgVar) throws IOException {
        long j;
        long j2;
        long jMax;
        int i = this.zze;
        if (i == 0) {
            long jZzn = zzafgVar.zzn();
            this.zzg = jZzn;
            this.zze = 1;
            long j3 = this.zzc - 65307;
            if (j3 > jZzn) {
                return j3;
            }
        } else if (i != 1) {
            if (i == 2) {
                long j4 = this.zzi;
                long j5 = this.zzj;
                if (j4 == j5) {
                    jMax = -1;
                    j2 = -1;
                } else {
                    long jZzn2 = zzafgVar.zzn();
                    zzame zzameVar = this.zza;
                    if (zzameVar.zzb(zzafgVar, j5)) {
                        zzameVar.zzc(zzafgVar, false);
                        zzafgVar.zzl();
                        long j6 = this.zzh;
                        j = 2;
                        long j7 = zzameVar.zzb;
                        long j8 = j6 - j7;
                        int i2 = zzameVar.zzd + zzameVar.zze;
                        if (j8 < 0 || j8 >= 72000) {
                            if (j8 < 0) {
                                this.zzj = jZzn2;
                                this.zzl = j7;
                            } else {
                                this.zzi = zzafgVar.zzn() + ((long) i2);
                                this.zzk = j7;
                            }
                            long j9 = this.zzj;
                            long j10 = this.zzi;
                            long j11 = j9 - j10;
                            if (j11 < SilenceSkippingAudioProcessor.DEFAULT_MINIMUM_SILENCE_DURATION_US) {
                                this.zzj = j10;
                                j2 = -1;
                                jMax = j10;
                            } else {
                                long jZzn3 = zzafgVar.zzn() - (((long) i2) * (j8 <= 0 ? 2L : 1L));
                                j2 = -1;
                                String str = zzfk.zza;
                                jMax = Math.max(j10, Math.min(jZzn3 + ((j8 * j11) / (this.zzl - this.zzk)), j9 - 1));
                            }
                        } else {
                            jMax = -1;
                            j2 = -1;
                        }
                    } else {
                        jMax = this.zzi;
                        if (jMax == jZzn2) {
                            throw new IOException("No ogg page can be found.");
                        }
                        j2 = -1;
                    }
                    if (jMax != j2) {
                        return jMax;
                    }
                    this.zze = 3;
                }
                j = 2;
                if (jMax != j2) {
                    return jMax;
                }
                this.zze = 3;
            } else {
                if (i != 3) {
                    return -1L;
                }
                j2 = -1;
                j = 2;
            }
            while (true) {
                zzame zzameVar2 = this.zza;
                zzameVar2.zzb(zzafgVar, j2);
                zzameVar2.zzc(zzafgVar, false);
                if (zzameVar2.zzb > this.zzh) {
                    zzafgVar.zzl();
                    this.zze = 4;
                    return -(this.zzk + j);
                }
                zzafgVar.zzf(zzameVar2.zzd + zzameVar2.zze);
                this.zzi = zzafgVar.zzn();
                this.zzk = zzameVar2.zzb;
                j2 = -1;
            }
        }
        zzame zzameVar3 = this.zza;
        zzameVar3.zza();
        if (!zzameVar3.zzb(zzafgVar, -1L)) {
            throw new EOFException();
        }
        zzameVar3.zzc(zzafgVar, false);
        zzafgVar.zzf(zzameVar3.zzd + zzameVar3.zze);
        long j12 = zzameVar3.zzb;
        while ((zzameVar3.zza & 4) != 4 && zzameVar3.zzb(zzafgVar, -1L) && zzafgVar.zzn() < this.zzc && zzameVar3.zzc(zzafgVar, true) && zzafj.zzd(zzafgVar, zzameVar3.zzd + zzameVar3.zze)) {
            j12 = zzameVar3.zzb;
        }
        this.zzf = j12;
        this.zze = 4;
        return this.zzg;
    }
}
