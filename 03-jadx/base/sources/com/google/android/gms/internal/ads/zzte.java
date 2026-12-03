package com.google.android.gms.internal.ads;

import android.content.Context;
import android.media.AudioDeviceInfo;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.math.RoundingMode;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayDeque;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzte implements zzrr {
    private static final AtomicInteger zza = new AtomicInteger();
    private long zzA;
    private long zzB;
    private int zzC;
    private boolean zzD;
    private boolean zzE;
    private long zzF;
    private float zzG;
    private ByteBuffer zzH;
    private int zzI;
    private ByteBuffer zzJ;
    private boolean zzK;
    private boolean zzL;
    private boolean zzM;
    private boolean zzN;
    private int zzO;
    private boolean zzP;
    private zze zzQ;
    private AudioDeviceInfo zzR;
    private int zzS;
    private long zzT;
    private boolean zzU;
    private boolean zzV;
    private long zzW;
    private long zzX;
    private Handler zzY;
    private final zzsz zzZ;
    private final Context zzb;
    private final zzst zzc;
    private final zztm zzd;
    private final zzcv zze;
    private final zztl zzf;
    private final zzgvm zzg;
    private final ArrayDeque zzh;
    private zzsv zzi;
    private final zztd zzj;
    private final zztd zzk;
    private zzpy zzl;
    private zzro zzm;
    private zzsy zzn;
    private zzsy zzo;
    private zzck zzp;
    private final zzqu zzq;
    private zzqr zzr;
    private zzqk zzs;
    private zzd zzt;
    private zztc zzu;
    private zztc zzv;
    private zzav zzw;
    private boolean zzx;
    private long zzy;
    private long zzz;

    static /* synthetic */ boolean zzG() {
        return zza.get() > 0;
    }

    private final void zzP() {
        zzck zzckVarZzl = this.zzo.zzl();
        this.zzp = zzckVarZzl;
        zzckVarZzl.zzb(zzcm.zza);
    }

    private final zzqk zzQ(zzqt zzqtVar) throws zzrn {
        try {
            return ((zzsq) this.zzq).zzf(zzqtVar);
        } catch (zzqq e) {
            zzrn zzrnVar = new zzrn(0, zzqtVar.zzb, zzqtVar.zzc, zzqtVar.zza, zzqtVar.zze, this.zzo.zzg(), false, e);
            zzro zzroVar = this.zzm;
            if (zzroVar == null) {
                throw zzrnVar;
            }
            zzroVar.zza(zzrnVar);
            throw zzrnVar;
        }
    }

    private final void zzR(long j) throws Exception {
        zzU(j);
        if (this.zzJ != null) {
            return;
        }
        if (!this.zzp.zzc()) {
            ByteBuffer byteBuffer = this.zzH;
            if (byteBuffer != null) {
                zzT(byteBuffer);
                zzU(j);
                return;
            }
            return;
        }
        while (!this.zzp.zzg()) {
            do {
                ByteBuffer byteBufferZze = this.zzp.zze();
                if (byteBufferZze.hasRemaining()) {
                    zzT(byteBufferZze);
                    zzU(j);
                } else {
                    ByteBuffer byteBuffer2 = this.zzH;
                    if (byteBuffer2 == null || !byteBuffer2.hasRemaining()) {
                        return;
                    } else {
                        this.zzp.zzd(this.zzH);
                    }
                }
            } while (this.zzJ == null);
            return;
        }
    }

    private final boolean zzS() throws Exception {
        if (!this.zzp.zzc()) {
            zzU(Long.MIN_VALUE);
            return this.zzJ == null;
        }
        this.zzp.zzf();
        zzR(Long.MIN_VALUE);
        if (!this.zzp.zzg()) {
            return false;
        }
        ByteBuffer byteBuffer = this.zzJ;
        return byteBuffer == null || !byteBuffer.hasRemaining();
    }

    /* JADX WARN: Code duplicated, block: B:45:0x014d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:46:0x014f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:47:0x0151  */
    /* JADX WARN: Code duplicated, block: B:49:0x0155  */
    /* JADX WARN: Code duplicated, block: B:51:0x0159  */
    /* JADX WARN: Code duplicated, block: B:53:0x015d  */
    /* JADX WARN: Code duplicated, block: B:55:0x0161  */
    /* JADX WARN: Code duplicated, block: B:57:0x0165  */
    /* JADX WARN: Code duplicated, block: B:60:0x0183  */
    /* JADX WARN: Code duplicated, block: B:61:0x0196  */
    /* JADX WARN: Code duplicated, block: B:62:0x01a3  */
    /* JADX WARN: Code duplicated, block: B:63:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:64:0x01cd A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:65:0x01cf  */
    /* JADX WARN: Code duplicated, block: B:66:0x01d7  */
    /* JADX WARN: Code duplicated, block: B:67:0x01de  */
    /* JADX WARN: Code duplicated, block: B:68:0x01e5  */
    /* JADX WARN: Code duplicated, block: B:73:0x020b  */
    /* JADX WARN: Code duplicated, block: B:79:0x017d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:80:0x01f9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:82:0x0059 A[SYNTHETIC] */
    private final void zzT(ByteBuffer byteBuffer) {
        ByteBuffer byteBuffer2;
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        int i8;
        int i9;
        int i10;
        int i11;
        zzgsj.zzi(this.zzJ == null);
        if (byteBuffer.hasRemaining()) {
            if (this.zzo.zzf()) {
                int iZzs = (int) zzfk.zzs(zzfk.zzq(20L), this.zzo.zzk().zzb);
                long jZzac = zzac();
                long j = iZzs;
                if (jZzac < j) {
                    int i12 = this.zzo.zzk().zza;
                    int iZzj = this.zzo.zzj();
                    ByteBuffer byteBufferOrder = ByteBuffer.allocateDirect(byteBuffer.remaining()).order(ByteOrder.nativeOrder());
                    int iPosition = byteBuffer.position();
                    int i13 = (int) jZzac;
                    while (byteBuffer.hasRemaining() && i13 < iZzs) {
                        if (i12 != 2) {
                            if (i12 == 3) {
                                i3 = (byteBuffer.get() & 255) << 24;
                            } else if (i12 != 4) {
                                if (i12 != 21) {
                                    if (i12 == 22) {
                                        i8 = byteBuffer.get() & 255;
                                        i9 = (byteBuffer.get() & 255) << 8;
                                        i10 = (byteBuffer.get() & 255) << 16;
                                        i11 = (byteBuffer.get() & 255) << 24;
                                    } else if (i12 == 268435456) {
                                        i = (byteBuffer.get() & 255) << 24;
                                        i2 = (byteBuffer.get() & 255) << 16;
                                    } else if (i12 == 1342177280) {
                                        i5 = (byteBuffer.get() & 255) << 24;
                                        i6 = (byteBuffer.get() & 255) << 16;
                                        i7 = (byteBuffer.get() & 255) << 8;
                                    } else {
                                        if (i12 != 1610612736) {
                                            throw new IllegalStateException();
                                        }
                                        i8 = (byteBuffer.get() & 255) << 24;
                                        i9 = (byteBuffer.get() & 255) << 16;
                                        i10 = (byteBuffer.get() & 255) << 8;
                                        i11 = byteBuffer.get() & 255;
                                    }
                                    i3 = i8 | i9 | i10 | i11;
                                } else {
                                    i5 = (byteBuffer.get() & 255) << 8;
                                    i6 = (byteBuffer.get() & 255) << 16;
                                    i7 = (byteBuffer.get() & 255) << 24;
                                }
                                i3 = i5 | i6 | i7;
                            } else {
                                float fMax = Math.max(-1.0f, Math.min(byteBuffer.getFloat(), 1.0f));
                                i3 = (int) (fMax < 0.0f ? (-fMax) * (-2.1474836E9f) : fMax * 2.1474836E9f);
                            }
                            i4 = (int) ((((long) i3) * ((long) i13)) / j);
                            if (i12 != 2) {
                                byteBufferOrder.put((byte) (i4 >> 16));
                                byteBufferOrder.put((byte) (i4 >> 24));
                            } else if (i12 != 3) {
                                byteBufferOrder.put((byte) (i4 >> 24));
                            } else if (i12 != 4) {
                                if (i12 != 21) {
                                    byteBufferOrder.put((byte) (i4 >> 8));
                                    byteBufferOrder.put((byte) (i4 >> 16));
                                    byteBufferOrder.put((byte) (i4 >> 24));
                                } else if (i12 != 22) {
                                    byteBufferOrder.put((byte) i4);
                                    byteBufferOrder.put((byte) (i4 >> 8));
                                    byteBufferOrder.put((byte) (i4 >> 16));
                                    byteBufferOrder.put((byte) (i4 >> 24));
                                } else if (i12 != 268435456) {
                                    byteBufferOrder.put((byte) (i4 >> 24));
                                    byteBufferOrder.put((byte) (i4 >> 16));
                                } else if (i12 != 1342177280) {
                                    byteBufferOrder.put((byte) (i4 >> 24));
                                    byteBufferOrder.put((byte) (i4 >> 16));
                                    byteBufferOrder.put((byte) (i4 >> 8));
                                } else {
                                    if (i12 == 1610612736) {
                                        throw new IllegalStateException();
                                    }
                                    byteBufferOrder.put((byte) (i4 >> 24));
                                    byteBufferOrder.put((byte) (i4 >> 16));
                                    byteBufferOrder.put((byte) (i4 >> 8));
                                    byteBufferOrder.put((byte) i4);
                                }
                            } else if (i4 < 0) {
                                byteBufferOrder.putFloat((-i4) / (-2.1474836E9f));
                            } else {
                                byteBufferOrder.putFloat(i4 / 2.1474836E9f);
                            }
                            if (byteBuffer.position() == iPosition + iZzj) {
                                i13++;
                                iPosition = byteBuffer.position();
                            }
                        } else {
                            i = (byteBuffer.get() & 255) << 16;
                            i2 = (byteBuffer.get() & 255) << 24;
                        }
                        i3 = i | i2;
                        i4 = (int) ((((long) i3) * ((long) i13)) / j);
                        if (i12 != 2) {
                            byteBufferOrder.put((byte) (i4 >> 16));
                            byteBufferOrder.put((byte) (i4 >> 24));
                        } else if (i12 != 3) {
                            byteBufferOrder.put((byte) (i4 >> 24));
                        } else if (i12 != 4) {
                            if (i12 != 21) {
                                byteBufferOrder.put((byte) (i4 >> 8));
                                byteBufferOrder.put((byte) (i4 >> 16));
                                byteBufferOrder.put((byte) (i4 >> 24));
                            } else if (i12 != 22) {
                                byteBufferOrder.put((byte) i4);
                                byteBufferOrder.put((byte) (i4 >> 8));
                                byteBufferOrder.put((byte) (i4 >> 16));
                                byteBufferOrder.put((byte) (i4 >> 24));
                            } else if (i12 != 268435456) {
                                byteBufferOrder.put((byte) (i4 >> 24));
                                byteBufferOrder.put((byte) (i4 >> 16));
                            } else if (i12 != 1342177280) {
                                byteBufferOrder.put((byte) (i4 >> 24));
                                byteBufferOrder.put((byte) (i4 >> 16));
                                byteBufferOrder.put((byte) (i4 >> 8));
                            } else {
                                if (i12 == 1610612736) {
                                    throw new IllegalStateException();
                                }
                                byteBufferOrder.put((byte) (i4 >> 24));
                                byteBufferOrder.put((byte) (i4 >> 16));
                                byteBufferOrder.put((byte) (i4 >> 8));
                                byteBufferOrder.put((byte) i4);
                            }
                        } else if (i4 < 0) {
                            byteBufferOrder.putFloat((-i4) / (-2.1474836E9f));
                        } else {
                            byteBufferOrder.putFloat(i4 / 2.1474836E9f);
                        }
                        if (byteBuffer.position() == iPosition + iZzj) {
                            i13++;
                            iPosition = byteBuffer.position();
                        }
                    }
                    byteBufferOrder.put(byteBuffer);
                    byteBufferOrder.flip();
                    byteBuffer2 = byteBufferOrder;
                } else {
                    byteBuffer2 = byteBuffer;
                }
            } else {
                byteBuffer2 = byteBuffer;
            }
            this.zzJ = byteBuffer2;
        }
    }

    /* JADX WARN: Code duplicated, block: B:42:0x009d  */
    private final void zzU(long j) throws Exception {
        zzro zzroVar;
        if (this.zzJ == null || this.zzk.zzb()) {
            return;
        }
        int iRemaining = this.zzJ.remaining();
        boolean z = true;
        try {
            boolean zZzc = this.zzs.zzc(this.zzJ, this.zzI, j);
            this.zzT = SystemClock.elapsedRealtime();
            this.zzk.zzc();
            if (this.zzs.zzg()) {
                if (this.zzB > 0) {
                    this.zzV = false;
                }
                if (this.zzN && (zzroVar = this.zzm) != null && !zZzc) {
                }
            }
            if (this.zzo.zzf()) {
                this.zzA += (long) (iRemaining - this.zzJ.remaining());
            }
            if (zZzc) {
                if (!this.zzo.zzf()) {
                    zzgsj.zzi(this.zzJ == this.zzH);
                    this.zzB += ((long) this.zzC) * ((long) this.zzI);
                }
                this.zzJ = null;
            }
        } catch (zzqj e) {
            boolean z2 = e.zzb;
            if (!z2) {
                z = false;
            } else if (zzac() <= 0) {
                if (this.zzs.zzg()) {
                    zzV();
                } else {
                    z = false;
                }
            }
            zzrq zzrqVar = new zzrq(e.zza, this.zzo.zzg(), z);
            zzro zzroVar2 = this.zzm;
            if (zzroVar2 != null) {
                zzroVar2.zza(zzrqVar);
            }
            if (z2) {
                throw zzrqVar;
            }
            this.zzk.zza(zzrqVar);
        }
    }

    private final void zzV() {
        this.zzo.zzk();
    }

    private final void zzW() {
        if (zzab()) {
            this.zzs.zzf(this.zzG);
        }
    }

    private final void zzX() {
        if (this.zzo != null) {
            zzsy zzsyVar = this.zzn;
            if (zzsyVar != null) {
                this.zzo = zzsyVar;
                this.zzn = null;
            }
            try {
                this.zzo = new zzsy(this.zzo.zzg(), this.zzo.zzh(), this.zzo.zzi(), this.zzo.zzj(), this.zzq.zzb(zzad(this.zzo.zzh(), -1)), this.zzo.zzl(), null);
            } catch (zzql e) {
                throw new IllegalStateException(new zzrm(e, this.zzo.zzg()));
            }
        }
        zzA();
    }

    private final void zzY(zzav zzavVar) {
        zztc zztcVar = new zztc(zzavVar, -9223372036854775807L, -9223372036854775807L, null);
        if (zzab()) {
            this.zzu = zztcVar;
        } else {
            this.zzv = zztcVar;
        }
    }

    private final void zzZ(long j) {
        zzav zzavVar;
        boolean z;
        if (zzaa()) {
            zzsz zzszVar = this.zzZ;
            zzavVar = this.zzw;
            zzszVar.zzb(zzavVar);
        } else {
            zzavVar = zzav.zza;
        }
        zzav zzavVar2 = zzavVar;
        this.zzw = zzavVar2;
        if (zzaa()) {
            zzsz zzszVar2 = this.zzZ;
            z = this.zzx;
            zzszVar2.zzc(z);
        } else {
            z = false;
        }
        this.zzx = z;
        this.zzh.add(new zztc(zzavVar2, Math.max(0L, j), this.zzo.zzd(zzac()), null));
        zzP();
        zzro zzroVar = this.zzm;
        if (zzroVar != null) {
            ((zzth) zzroVar).zza.zzaz().zzh(this.zzx);
        }
    }

    private final boolean zzaa() {
        if (!this.zzo.zzf()) {
            return false;
        }
        int i = this.zzo.zzg().zzI;
        return true;
    }

    private final boolean zzab() {
        return this.zzs != null;
    }

    private final long zzac() {
        if (!this.zzo.zzf()) {
            return this.zzB;
        }
        long j = this.zzA;
        long jZzj = this.zzo.zzj();
        String str = zzfk.zza;
        return ((j + jZzj) - 1) / jZzj;
    }

    private final zzqn zzad(zzv zzvVar, int i) {
        zzqm zzqmVar = new zzqm(zzvVar);
        zzqmVar.zza(this.zzt);
        zzqmVar.zzb(this.zzR);
        zzqmVar.zzc(this.zzO);
        zzqmVar.zze(-1);
        zzqmVar.zzd(this.zzS);
        return new zzqn(zzqmVar, null);
    }

    private final void zzae() {
        if (this.zzL) {
            return;
        }
        this.zzL = true;
        if (this.zzs.zzg()) {
            this.zzM = false;
        }
        this.zzs.zzd();
    }

    private static int zzaf(int i) {
        if (i == 0 || i == -1) {
            return -1;
        }
        return i;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzA() {
        if (zzab()) {
            this.zzy = 0L;
            this.zzz = 0L;
            this.zzA = 0L;
            this.zzB = 0L;
            this.zzV = false;
            this.zzC = 0;
            this.zzv = new zztc(this.zzw, 0L, 0L, null);
            this.zzF = 0L;
            this.zzu = null;
            this.zzh.clear();
            this.zzH = null;
            this.zzI = 0;
            this.zzJ = null;
            this.zzL = false;
            this.zzK = false;
            this.zzM = false;
            this.zzd.zzr();
            zzP();
            this.zzi = null;
            zzsy zzsyVar = this.zzn;
            if (zzsyVar != null) {
                this.zzo = zzsyVar;
                this.zzn = null;
            }
            zza.incrementAndGet();
            this.zzs.zze();
            this.zzs = null;
        }
        this.zzk.zzc();
        this.zzj.zzc();
        this.zzW = 0L;
        this.zzX = 0L;
        Handler handler = this.zzY;
        if (handler != null) {
            handler.removeCallbacksAndMessages(null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzB() {
        zzA();
        zzgvm zzgvmVar = this.zzg;
        int size = zzgvmVar.size();
        for (int i = 0; i < size; i++) {
            ((zzco) zzgvmVar.get(i)).zzj();
        }
        this.zze.zzj();
        this.zzf.zzj();
        zzck zzckVar = this.zzp;
        if (zzckVar != null) {
            zzckVar.zzh();
        }
        this.zzN = false;
        this.zzU = false;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzC() {
        this.zzq.zze();
    }

    final /* synthetic */ void zzE() {
        if (this.zzX >= 300000) {
            ((zzth) this.zzm).zza.zzaB(true);
            this.zzX = 0L;
        }
    }

    final /* synthetic */ void zzF() {
        zzro zzroVar = this.zzm;
        if (zzroVar != null) {
            ((zzth) zzroVar).zza.zzT();
        }
    }

    final /* synthetic */ zzsv zzI() {
        return this.zzi;
    }

    final /* synthetic */ zzro zzJ() {
        return this.zzm;
    }

    final /* synthetic */ zzsy zzK() {
        return this.zzo;
    }

    final /* synthetic */ zzqk zzL() {
        return this.zzs;
    }

    final /* synthetic */ void zzM(boolean z) {
        this.zzM = true;
    }

    final /* synthetic */ boolean zzN() {
        return this.zzN;
    }

    final /* synthetic */ long zzO() {
        return this.zzT;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zza(zzro zzroVar) {
        this.zzm = zzroVar;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzb(zzpy zzpyVar) {
        this.zzl = zzpyVar;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzc(zzdo zzdoVar) {
        this.zzq.zzd(zzdoVar);
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final boolean zzd(zzv zzvVar) {
        return zze(zzvVar) != 0;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final int zze(zzv zzvVar) {
        boolean z;
        int i = zzvVar.zzI;
        if (!zzfk.zzA(i) || i == 2) {
            z = false;
        } else {
            zzt zztVarZza = zzvVar.zza();
            zztVarZza.zzH(2);
            zzvVar = zztVarZza.zzN();
            z = true;
        }
        int i2 = this.zzq.zza(zzad(zzvVar, -1)).zzd;
        if (i2 == 1) {
            return 1;
        }
        if (i2 != 2) {
            return 0;
        }
        return z ? 1 : 2;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final zzqh zzf(zzv zzvVar) {
        if (this.zzU) {
            return zzqh.zza;
        }
        zzqp zzqpVarZza = this.zzq.zza(zzad(zzvVar, -1));
        zzqg zzqgVar = new zzqg();
        zzqgVar.zza(zzqpVarZza.zza);
        zzqgVar.zzb(zzqpVarZza.zzb);
        zzqgVar.zzc(zzqpVarZza.zzc);
        return zzqgVar.zzd();
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final long zzg(boolean z) {
        ArrayDeque arrayDeque;
        long j;
        if (!zzab() || this.zzE) {
            return Long.MIN_VALUE;
        }
        long jMin = Math.min(this.zzs.zzk(), this.zzo.zzd(zzac()));
        while (true) {
            arrayDeque = this.zzh;
            if (arrayDeque.isEmpty() || jMin < ((zztc) arrayDeque.getFirst()).zzc) {
                break;
            }
            this.zzv = (zztc) arrayDeque.remove();
        }
        zztc zztcVar = this.zzv;
        long j2 = jMin - zztcVar.zzc;
        long jZzv = zzfk.zzv(j2, zztcVar.zza.zzb);
        if (arrayDeque.isEmpty()) {
            long jZzd = this.zzZ.zzd(j2);
            zztc zztcVar2 = this.zzv;
            j = zztcVar2.zzb + jZzd;
            zztcVar2.zzd = jZzd - jZzv;
        } else {
            zztc zztcVar3 = this.zzv;
            j = zztcVar3.zzb + jZzv + zztcVar3.zzd;
        }
        long jZze = this.zzZ.zze();
        long jZzd2 = j + this.zzo.zzd(jZze);
        long j3 = this.zzW;
        if (jZze > j3) {
            long jZzd3 = this.zzo.zzd(jZze - j3);
            this.zzW = jZze;
            this.zzX += jZzd3;
            if (this.zzY == null) {
                this.zzY = new Handler(Looper.myLooper());
            }
            this.zzY.removeCallbacksAndMessages(null);
            this.zzY.postDelayed(new Runnable() { // from class: com.google.android.gms.internal.ads.zztb
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzE();
                }
            }, 100L);
        }
        return jZzd2;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzh(zzv zzvVar, int i, int[] iArr) throws zzrm {
        zzck zzckVar;
        zzv zzvVarZzN;
        int iZzD;
        int iZzD2;
        if (this.zzr == null && this.zzb != null) {
            zzqr zzqrVar = new zzqr() { // from class: com.google.android.gms.internal.ads.zzta
                @Override // com.google.android.gms.internal.ads.zzqr
                public final /* synthetic */ void zza() {
                    this.zza.zzF();
                }
            };
            this.zzr = zzqrVar;
            this.zzq.zzc(zzqrVar);
        }
        if ("audio/raw".equals(zzvVar.zzo)) {
            int i2 = zzvVar.zzI;
            zzgsj.zza(zzfk.zzA(i2));
            int i3 = zzvVar.zzG;
            iZzD = zzfk.zzD(i2) * i3;
            zzgvj zzgvjVar = new zzgvj();
            zzgvjVar.zzh(this.zzg);
            zzgvjVar.zzf(this.zze);
            zzgvjVar.zzg(this.zzZ.zza());
            zzckVar = new zzck(zzgvjVar.zzi());
            if (zzckVar.equals(this.zzp)) {
                zzckVar = this.zzp;
            }
            this.zzd.zzq(zzvVar.zzJ, zzvVar.zzK);
            this.zzc.zzq(iArr);
            try {
                zzcl zzclVarZza = zzckVar.zza(new zzcl(zzvVar.zzH, i3, i2));
                zzt zztVarZza = zzvVar.zza();
                int i4 = zzclVarZza.zzd;
                zztVarZza.zzH(i4);
                zztVarZza.zzG(zzclVarZza.zzb);
                int i5 = zzclVarZza.zzc;
                zztVarZza.zzF(i5);
                zzvVarZzN = zztVarZza.zzN();
                iZzD2 = zzfk.zzD(i4) * i5;
            } catch (zzcn e) {
                throw new zzrm(e, zzvVar);
            }
        } else {
            zzckVar = new zzck(zzgvm.zzi());
            zzvVarZzN = zzvVar;
            iZzD = -1;
            iZzD2 = -1;
        }
        zzck zzckVar2 = zzckVar;
        zzqn zzqnVarZzad = zzad(zzvVarZzN, -1);
        try {
            zzqt zzqtVarZzb = this.zzq.zzb(zzqnVarZzad);
            if (zzqtVarZzb.zza == 0) {
                StringBuilder sb = new StringBuilder(String.valueOf(false).length() + 36);
                sb.append("Invalid output encoding (isOffload=false)");
                throw new zzrm(sb.toString(), zzqnVarZzad.zza);
            }
            if (zzqtVarZzb.zzc == 0) {
                StringBuilder sb2 = new StringBuilder(String.valueOf(false).length() + 42);
                sb2.append("Invalid output channel config (isOffload=false)");
                throw new zzrm(sb2.toString(), zzqnVarZzad.zza);
            }
            this.zzU = false;
            zzsy zzsyVar = new zzsy(zzvVar, zzvVarZzN, iZzD, iZzD2, zzqtVarZzb, zzckVar2, null);
            if (zzab()) {
                this.zzn = zzsyVar;
            } else {
                this.zzo = zzsyVar;
            }
        } catch (zzql e2) {
            throw new zzrm(e2, zzvVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzi() {
        this.zzN = true;
        if (zzab()) {
            this.zzs.zza();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzj() {
        this.zzD = true;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final boolean zzk(ByteBuffer byteBuffer, long j, int i) throws Exception {
        zzqk zzqkVarZzQ;
        ByteBuffer byteBuffer2 = this.zzH;
        zzgsj.zza(byteBuffer2 == null || byteBuffer == byteBuffer2);
        byte[] bArr = null;
        if (this.zzn != null) {
            if (!zzS()) {
                return false;
            }
            if (this.zzn.zzb(this.zzo)) {
                this.zzo = this.zzn;
                this.zzn = null;
                zzqk zzqkVar = this.zzs;
                if (zzqkVar != null && zzqkVar.zzg()) {
                    this.zzo.zzk();
                }
            } else {
                zzae();
                if (zzn()) {
                    return false;
                }
                zzA();
            }
            zzZ(j);
        }
        if (!zzab()) {
            try {
                if (this.zzj.zzb()) {
                    return false;
                }
                try {
                    zzqkVarZzQ = zzQ(this.zzo.zzk());
                } catch (zzrn e) {
                    if (this.zzo.zzk().zze > 1000000) {
                        zzqs zzqsVar = new zzqs(this.zzo.zzk(), null);
                        zzqsVar.zze(1000000);
                        zzqt zzqtVar = new zzqt(zzqsVar, null);
                        try {
                            zzqk zzqkVarZzQ2 = zzQ(zzqtVar);
                            this.zzo = this.zzo.zza(zzqtVar);
                            zzqkVarZzQ = zzqkVarZzQ2;
                        } catch (zzrn e2) {
                            e.addSuppressed(e2);
                            zzV();
                            throw e;
                        }
                    }
                    zzV();
                    throw e;
                }
                this.zzs = zzqkVarZzQ;
                zzsv zzsvVar = new zzsv(this, this.zzo.zzk(), bArr);
                this.zzi = zzsvVar;
                this.zzs.zzm(zzsvVar);
                if (this.zzs.zzg()) {
                    this.zzo.zzk();
                }
                zzpy zzpyVar = this.zzl;
                if (zzpyVar != null) {
                    this.zzs.zzn(zzpyVar);
                }
                zzW();
                int i2 = this.zzQ.zza;
                AudioDeviceInfo audioDeviceInfo = this.zzR;
                if (audioDeviceInfo != null) {
                    this.zzs.zzo(audioDeviceInfo);
                }
                this.zzE = true;
                int iZzh = this.zzs.zzh();
                int i3 = this.zzO;
                this.zzO = iZzh;
                zzro zzroVar = this.zzm;
                if (zzroVar != null) {
                    ((zzth) zzroVar).zza.zzaz().zzk(this.zzo.zze());
                    if (iZzh != i3) {
                        this.zzP = true;
                        zzsy zzsyVar = this.zzo;
                        zzqs zzqsVar2 = new zzqs(zzsyVar.zzk(), null);
                        zzqsVar2.zzg(this.zzO);
                        this.zzo = zzsyVar.zza(new zzqt(zzqsVar2, null));
                        zzsy zzsyVar2 = this.zzn;
                        if (zzsyVar2 != null) {
                            zzqs zzqsVar3 = new zzqs(zzsyVar2.zzk(), null);
                            zzqsVar3.zzg(this.zzO);
                            this.zzn = zzsyVar2.zza(new zzqt(zzqsVar3, null));
                        }
                        zzro zzroVar2 = this.zzm;
                        int i4 = this.zzO;
                        if (Build.VERSION.SDK_INT >= 35) {
                            zzti zztiVar = ((zzth) zzroVar2).zza;
                            if (zztiVar.zzaA() != null) {
                                zztiVar.zzaA().zza(i4);
                            }
                        }
                        ((zzth) zzroVar2).zza.zzaz().zzm(i4);
                    }
                }
            } catch (zzrn e3) {
                this.zzj.zza(e3);
                return false;
            }
        }
        this.zzj.zzc();
        if (this.zzE) {
            this.zzF = Math.max(0L, j);
            this.zzD = false;
            this.zzE = false;
            zzZ(j);
            if (this.zzN) {
                zzi();
            }
        }
        if (this.zzH == null) {
            zzgsj.zza(byteBuffer.order() == ByteOrder.LITTLE_ENDIAN);
            if (!byteBuffer.hasRemaining()) {
                return true;
            }
            if (!this.zzo.zzf() && this.zzC == 0) {
                int iZzD = zzD(this.zzo.zzk().zza, byteBuffer);
                this.zzC = iZzD;
                if (iZzD == 0) {
                    return true;
                }
            }
            if (this.zzu != null) {
                if (!zzS()) {
                    return false;
                }
                zzZ(j);
                this.zzu = null;
            }
            long j2 = this.zzF;
            zzsy zzsyVar3 = this.zzo;
            long jZzc = j2 + zzsyVar3.zzc((zzsyVar3.zzf() ? this.zzy / ((long) this.zzo.zzi()) : this.zzz) - this.zzd.zzs());
            if (!this.zzD && Math.abs(jZzc - j) > 200000) {
                zzro zzroVar3 = this.zzm;
                if (zzroVar3 != null) {
                    zzroVar3.zza(new zzrp(j, jZzc));
                }
                this.zzD = true;
            }
            if (this.zzD) {
                if (!zzS()) {
                    return false;
                }
                long j3 = j - jZzc;
                this.zzF += j3;
                this.zzD = false;
                zzZ(j);
                zzro zzroVar4 = this.zzm;
                if (zzroVar4 != null && j3 != 0) {
                    ((zzth) zzroVar4).zza.zzaq();
                }
            }
            if (this.zzo.zzf()) {
                this.zzy += (long) byteBuffer.remaining();
            } else {
                this.zzz += ((long) this.zzC) * ((long) i);
            }
            this.zzH = byteBuffer;
            this.zzI = i;
        }
        zzR(j);
        if (!this.zzH.hasRemaining()) {
            this.zzH = null;
            this.zzI = 0;
            return true;
        }
        if (!this.zzs.zzl()) {
            return false;
        }
        zzef.zzc("DefaultAudioSink", "Resetting stalled audio output");
        zzA();
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzl() throws zzrq {
        if (!this.zzK && zzab() && zzS()) {
            zzae();
            this.zzK = true;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final boolean zzm() {
        if (zzab()) {
            return this.zzK && !zzn();
        }
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final boolean zzn() {
        if (!zzab()) {
            return false;
        }
        if (Build.VERSION.SDK_INT >= 29 && this.zzs.zzg() && this.zzM) {
            return false;
        }
        long jZzac = zzac();
        long jZzk = this.zzs.zzk();
        zzqk zzqkVar = this.zzs;
        zzqkVar.getClass();
        return jZzac > zzfk.zzs(jZzk, zzqkVar.zzi());
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzo(zzav zzavVar) {
        float f = zzavVar.zzb;
        String str = zzfk.zza;
        this.zzw = new zzav(Math.max(0.1f, Math.min(f, 8.0f)), Math.max(0.1f, Math.min(zzavVar.zzc, 8.0f)));
        zzY(zzavVar);
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final zzav zzp() {
        return this.zzw;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzq(boolean z) {
        this.zzx = z;
        zzY(this.zzw);
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzr(zzd zzdVar) {
        if (this.zzt.equals(zzdVar)) {
            return;
        }
        this.zzt = zzdVar;
        zzX();
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzs(int i) {
        if (this.zzP) {
            if (this.zzO != i) {
                return;
            } else {
                this.zzP = false;
            }
        }
        if (this.zzO != i) {
            this.zzO = i;
            zzX();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzt(zze zzeVar) {
        if (this.zzQ.equals(zzeVar)) {
            return;
        }
        if (this.zzs != null) {
            int i = this.zzQ.zza;
        }
        this.zzQ = zzeVar;
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzu(AudioDeviceInfo audioDeviceInfo) {
        this.zzR = audioDeviceInfo;
        zzqk zzqkVar = this.zzs;
        if (zzqkVar != null) {
            zzqkVar.zzo(audioDeviceInfo);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzv(int i) {
        int i2 = this.zzS;
        int iZzaf = zzaf(i);
        if (i2 == iZzaf) {
            return;
        }
        this.zzS = iZzaf;
        zzX();
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final long zzw() {
        if (!zzab()) {
            return -9223372036854775807L;
        }
        if (this.zzo.zzf()) {
            return this.zzo.zzd(this.zzs.zzj());
        }
        long jZzj = this.zzs.zzj();
        int iZzf = zzafj.zzf(this.zzo.zzk().zza);
        zzgsj.zzi(iZzf != -2147483647);
        return zzfk.zzt(jZzj, 1000000L, iZzf, RoundingMode.DOWN);
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzx(int i, int i2) {
        zzqk zzqkVar = this.zzs;
        if (zzqkVar != null) {
            zzqkVar.zzg();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzy(float f) {
        if (this.zzG != f) {
            this.zzG = f;
            zzW();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzrr
    public final void zzz() {
        this.zzN = false;
        if (zzab()) {
            this.zzs.zzb();
        }
    }

    /* synthetic */ zzte(zzsx zzsxVar, byte[] bArr) {
        this.zzb = zzsxVar.zzb() == null ? null : zzsxVar.zzb().getApplicationContext();
        this.zzt = zzd.zza;
        this.zzZ = zzsxVar.zzd();
        this.zzq = zzsxVar.zzc();
        zzst zzstVar = new zzst();
        this.zzc = zzstVar;
        zztm zztmVar = new zztm();
        this.zzd = zztmVar;
        this.zze = new zzcv();
        this.zzf = new zztl();
        this.zzg = zzgvm.zzk(zztmVar, zzstVar);
        this.zzG = 1.0f;
        this.zzO = 0;
        this.zzQ = new zze(0, 0.0f);
        zzav zzavVar = zzav.zza;
        this.zzv = new zztc(zzavVar, 0L, 0L, null);
        this.zzw = zzavVar;
        this.zzx = false;
        this.zzh = new ArrayDeque();
        this.zzj = new zztd();
        this.zzk = new zztd();
        int iZzaf = -1;
        if (Build.VERSION.SDK_INT >= 34 && zzsxVar.zzb() != null) {
            iZzaf = zzaf(zzsxVar.zzb().getDeviceId());
        }
        this.zzS = iZzaf;
    }

    static int zzD(int i, ByteBuffer byteBuffer) {
        int i2;
        int i3;
        byte b;
        int i4;
        int i5;
        if (i == 20) {
            return zzagf.zzb(byteBuffer);
        }
        if (i != 30) {
            switch (i) {
                case 5:
                case 6:
                    break;
                case 7:
                case 8:
                    break;
                case 9:
                    int iZzb = zzagd.zzb(zzfk.zzJ(byteBuffer, byteBuffer.position()));
                    if (iZzb != -1) {
                        return iZzb;
                    }
                    throw new IllegalArgumentException();
                case 10:
                    return 1024;
                case 11:
                case 12:
                    return 2048;
                default:
                    switch (i) {
                        case 14:
                            int i6 = zzaeg.zza;
                            int iPosition = byteBuffer.position();
                            int iLimit = byteBuffer.limit() - 10;
                            int i7 = iPosition;
                            while (true) {
                                if (i7 > iLimit) {
                                    i5 = -1;
                                } else if ((zzfk.zzJ(byteBuffer, i7 + 4) & (-2)) == -126718022) {
                                    i5 = i7 - iPosition;
                                } else {
                                    i7++;
                                }
                            }
                            if (i5 == -1) {
                                return 0;
                            }
                            return (40 << ((byteBuffer.get((byteBuffer.position() + i5) + ((byteBuffer.get((byteBuffer.position() + i5) + 7) & 255) == 187 ? 9 : 8)) >> 4) & 7)) * 16;
                        case 15:
                            return 512;
                        case 16:
                            return 1024;
                        case 17:
                            int i8 = zzaej.zza;
                            byte[] bArr = new byte[16];
                            int iPosition2 = byteBuffer.position();
                            byteBuffer.get(bArr);
                            byteBuffer.position(iPosition2);
                            return zzaej.zzb(new zzer(bArr, 16)).zzc;
                        case 18:
                            break;
                        default:
                            StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 27);
                            sb.append("Unexpected audio encoding: ");
                            sb.append(i);
                            throw new IllegalStateException(sb.toString());
                    }
                    break;
            }
            return zzaeg.zze(byteBuffer);
        }
        int i9 = zzafe.zza;
        if (byteBuffer.getInt(0) == -233094848 || byteBuffer.getInt(0) == -398277519) {
            return 1024;
        }
        if (byteBuffer.getInt(0) == 622876772) {
            return 4096;
        }
        int iPosition3 = byteBuffer.position();
        byte b2 = byteBuffer.get(iPosition3);
        if (b2 != -2) {
            if (b2 != -1) {
                if (b2 != 31) {
                    i3 = (byteBuffer.get(iPosition3 + 4) & 1) << 6;
                    i4 = byteBuffer.get(iPosition3 + 5) & 252;
                } else {
                    i3 = (byteBuffer.get(iPosition3 + 5) & 7) << 4;
                    b = byteBuffer.get(iPosition3 + 6);
                }
                i2 = (i4 >> 2) | i3;
            } else {
                i3 = (byteBuffer.get(iPosition3 + 4) & 7) << 4;
                b = byteBuffer.get(iPosition3 + 7);
            }
            i4 = b & 60;
            i2 = (i4 >> 2) | i3;
        } else {
            i2 = ((byteBuffer.get(iPosition3 + 5) & 1) << 6) | ((byteBuffer.get(iPosition3 + 4) & 252) >> 2);
        }
        return (i2 + 1) * 32;
    }
}
