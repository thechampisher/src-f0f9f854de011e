package com.google.android.gms.internal.ads;

import android.media.MediaCodec;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import androidx.compose.animation.core.MutatorMutex$$ExternalSyntheticBackportWithForwarding0;
import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzug implements zzut {
    private static final ArrayDeque zza = new ArrayDeque();
    private static final Object zzb = new Object();
    private final MediaCodec zzc;
    private final HandlerThread zzd;
    private Handler zze;
    private final AtomicReference zzf;
    private final zzdr zzg;
    private boolean zzh;

    public zzug(MediaCodec mediaCodec, HandlerThread handlerThread) {
        zzdr zzdrVar = new zzdr(zzdo.zza);
        this.zzc = mediaCodec;
        this.zzd = handlerThread;
        this.zzg = zzdrVar;
        this.zzf = new AtomicReference();
    }

    private static zzuf zzi() {
        ArrayDeque arrayDeque = zza;
        synchronized (arrayDeque) {
            if (arrayDeque.isEmpty()) {
                return new zzuf();
            }
            return (zzuf) arrayDeque.removeFirst();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zza() {
        if (this.zzh) {
            return;
        }
        HandlerThread handlerThread = this.zzd;
        handlerThread.start();
        this.zze = new zzue(this, handlerThread.getLooper());
        this.zzh = true;
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zzb(int i, int i2, int i3, long j, int i4) {
        zzg();
        zzuf zzufVarZzi = zzi();
        zzufVarZzi.zza(i, 0, i3, j, i4);
        Handler handler = this.zze;
        String str = zzfk.zza;
        handler.obtainMessage(1, zzufVarZzi).sendToTarget();
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zzc(int i, int i2, zzil zzilVar, long j, int i3) {
        zzg();
        zzuf zzufVarZzi = zzi();
        zzufVarZzi.zza(i, 0, 0, j, i3);
        MediaCodec.CryptoInfo cryptoInfo = zzufVarZzi.zzd;
        cryptoInfo.numSubSamples = zzilVar.zzf;
        cryptoInfo.numBytesOfClearData = zzj(zzilVar.zzd, cryptoInfo.numBytesOfClearData);
        cryptoInfo.numBytesOfEncryptedData = zzj(zzilVar.zze, cryptoInfo.numBytesOfEncryptedData);
        byte[] bArrZzk = zzk(zzilVar.zzb, cryptoInfo.key);
        bArrZzk.getClass();
        cryptoInfo.key = bArrZzk;
        byte[] bArrZzk2 = zzk(zzilVar.zza, cryptoInfo.iv);
        bArrZzk2.getClass();
        cryptoInfo.iv = bArrZzk2;
        cryptoInfo.mode = zzilVar.zzc;
        cryptoInfo.setPattern(new MediaCodec.CryptoInfo.Pattern(zzilVar.zzg, zzilVar.zzh));
        Handler handler = this.zze;
        String str = zzfk.zza;
        handler.obtainMessage(2, zzufVarZzi).sendToTarget();
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zzd(Bundle bundle) {
        zzg();
        Handler handler = this.zze;
        String str = zzfk.zza;
        handler.obtainMessage(4, bundle).sendToTarget();
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zze() {
        if (this.zzh) {
            try {
                Handler handler = this.zze;
                if (handler == null) {
                    throw null;
                }
                handler.removeCallbacksAndMessages(null);
                zzdr zzdrVar = this.zzg;
                zzdrVar.zzb();
                Handler handler2 = this.zze;
                if (handler2 == null) {
                    throw null;
                }
                handler2.obtainMessage(3).sendToTarget();
                zzdrVar.zzc();
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw new IllegalStateException(e);
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zzf() {
        if (this.zzh) {
            zze();
            this.zzd.quit();
        }
        this.zzh = false;
    }

    @Override // com.google.android.gms.internal.ads.zzut
    public final void zzg() {
        RuntimeException runtimeException = (RuntimeException) this.zzf.getAndSet(null);
        if (runtimeException != null) {
            throw runtimeException;
        }
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0079  */
    /* JADX WARN: Code duplicated, block: B:43:0x0084 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:46:0x007c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    final /* synthetic */ void zzh(Message message) {
        zzuf zzufVar;
        ArrayDeque arrayDeque;
        int i = message.what;
        zzuf zzufVar2 = null;
        if (i != 1) {
            if (i == 2) {
                zzufVar = (zzuf) message.obj;
                int i2 = zzufVar.zza;
                int i3 = zzufVar.zzb;
                MediaCodec.CryptoInfo cryptoInfo = zzufVar.zzd;
                long j = zzufVar.zze;
                int i4 = zzufVar.zzf;
                try {
                    synchronized (zzb) {
                        try {
                            this.zzc.queueSecureInputBuffer(i2, 0, cryptoInfo, j, i4);
                        } catch (Throwable th) {
                            throw th;
                        }
                    }
                } catch (RuntimeException e) {
                    MutatorMutex$$ExternalSyntheticBackportWithForwarding0.m(this.zzf, null, e);
                }
            } else if (i == 3) {
                this.zzg.zza();
            } else if (i != 4) {
                MutatorMutex$$ExternalSyntheticBackportWithForwarding0.m(this.zzf, null, new IllegalStateException(String.valueOf(message.what)));
            } else {
                try {
                    this.zzc.setParameters((Bundle) message.obj);
                } catch (RuntimeException e2) {
                    MutatorMutex$$ExternalSyntheticBackportWithForwarding0.m(this.zzf, null, e2);
                }
            }
            if (zzufVar2 != null) {
                arrayDeque = zza;
                synchronized (arrayDeque) {
                    arrayDeque.add(zzufVar2);
                }
            }
        }
        zzufVar = (zzuf) message.obj;
        int i5 = zzufVar.zza;
        int i6 = zzufVar.zzb;
        try {
            this.zzc.queueInputBuffer(i5, 0, zzufVar.zzc, zzufVar.zze, zzufVar.zzf);
        } catch (RuntimeException e3) {
            MutatorMutex$$ExternalSyntheticBackportWithForwarding0.m(this.zzf, null, e3);
        }
        zzufVar2 = zzufVar;
        if (zzufVar2 != null) {
            arrayDeque = zza;
            synchronized (arrayDeque) {
                arrayDeque.add(zzufVar2);
            }
        }
    }

    private static int[] zzj(int[] iArr, int[] iArr2) {
        int length;
        if (iArr == null) {
            return iArr2;
        }
        if (iArr2 == null || iArr2.length < (length = iArr.length)) {
            return Arrays.copyOf(iArr, iArr.length);
        }
        System.arraycopy(iArr, 0, iArr2, 0, length);
        return iArr2;
    }

    private static byte[] zzk(byte[] bArr, byte[] bArr2) {
        int length;
        if (bArr == null) {
            return bArr2;
        }
        if (bArr2 == null || bArr2.length < (length = bArr.length)) {
            return Arrays.copyOf(bArr, bArr.length);
        }
        System.arraycopy(bArr, 0, bArr2, 0, length);
        return bArr2;
    }
}
