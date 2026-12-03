package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.io.Serializable;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;
import java.util.Collection;
import java.util.Iterator;
import java.util.Locale;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzibz implements Iterable<Byte>, Serializable {
    public static final zzibz zza = new zzibx(zzidq.zzb);
    private int zzb = 0;

    static {
        int i = zzibm.zza;
    }

    zzibz() {
    }

    public static zziby zzB() {
        return new zziby(128);
    }

    static /* synthetic */ boolean zzD(byte[] bArr, int i, byte[] bArr2, int i2, int i3) {
        int i4 = i + i3;
        zzC(i, i4, bArr.length);
        zzC(i2, i3 + i2, bArr2.length);
        while (i < i4) {
            if (bArr[i] != bArr2[i2]) {
                return false;
            }
            i++;
            i2++;
        }
        return true;
    }

    public static zzibz zzs(byte[] bArr, int i, int i2) {
        try {
            return zzt(bArr, i, i2, false);
        } catch (zzids e) {
            throw new AssertionError("Expected no InvalidProtocolBufferException as data UTF8 validity is not checked.", e);
        }
    }

    static zzibz zzt(byte[] bArr, int i, int i2, boolean z) throws zzids {
        if (i2 == 0) {
            return zza;
        }
        zzC(i, i + i2, bArr.length);
        byte[] bArr2 = new byte[i2];
        System.arraycopy(bArr, i, bArr2, 0, i2);
        return new zzibx(bArr2);
    }

    static zzibz zzu(byte[] bArr) {
        try {
            return zzv(bArr, false);
        } catch (zzids e) {
            throw new AssertionError("Expected no InvalidProtocolBufferException as data UTF8 validity is not checked.", e);
        }
    }

    static zzibz zzv(byte[] bArr, boolean z) throws zzids {
        return bArr.length == 0 ? zza : new zzibx(bArr);
    }

    public static zzibz zzw(String str) {
        return str.isEmpty() ? zza : new zzibx(str.getBytes(zzidq.zza));
    }

    public static zzibz zzx(Iterable iterable) {
        int size;
        if (iterable instanceof Collection) {
            size = ((Collection) iterable).size();
        } else {
            Iterator it = iterable.iterator();
            size = 0;
            while (it.hasNext()) {
                it.next();
                size++;
            }
        }
        return size == 0 ? zza : zzj(iterable.iterator(), size);
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof zzibz)) {
            return false;
        }
        zzibz zzibzVar = (zzibz) obj;
        int iZzb = zzb();
        if (iZzb != zzibzVar.zzb()) {
            return false;
        }
        if (iZzb == 0) {
            return true;
        }
        int i = this.zzb;
        int i2 = zzibzVar.zzb;
        if (i == 0 || i2 == 0 || i == i2) {
            return zzi(zzibzVar);
        }
        return false;
    }

    public final int hashCode() {
        int iZzk = this.zzb;
        if (iZzk == 0) {
            int iZzb = zzb();
            iZzk = zzk(iZzb, 0, iZzb);
            if (iZzk == 0) {
                iZzk = 1;
            }
            this.zzb = iZzk;
        }
        return iZzk;
    }

    public final String toString() {
        return String.format(Locale.ROOT, "<ByteString@%s size=%d contents=\"%s\">", Integer.toHexString(System.identityHashCode(this)), Integer.valueOf(zzb()), zzb() <= 50 ? zzifp.zza(zzz()) : zzifp.zza(zzc(0, 47).zzz()).concat("..."));
    }

    public final String zzA() {
        return zzr() ? "" : zzg(zzidq.zza);
    }

    abstract byte zza(int i);

    public abstract int zzb();

    public abstract zzibz zzc(int i, int i2);

    protected abstract void zzd(byte[] bArr, int i, int i2, int i3);

    public abstract ByteBuffer zze();

    abstract void zzf(zzibq zzibqVar) throws IOException;

    protected abstract String zzg(Charset charset);

    public abstract boolean zzh();

    protected abstract boolean zzi(zzibz zzibzVar);

    protected abstract int zzk(int i, int i2, int i3);

    public abstract zzicd zzl();

    protected abstract int zzo();

    protected abstract boolean zzp();

    @Override // java.lang.Iterable
    /* JADX INFO: renamed from: zzq, reason: merged with bridge method [inline-methods] */
    public zzibu iterator() {
        return new zzibr(this);
    }

    public final boolean zzr() {
        return zzb() == 0;
    }

    @Deprecated
    public final void zzy(byte[] bArr, int i, int i2, int i3) {
        zzC(0, i3, zzb());
        zzC(i2, i2 + i3, bArr.length);
        if (i3 > 0) {
            zzd(bArr, 0, i2, i3);
        }
    }

    public final byte[] zzz() {
        int iZzb = zzb();
        if (iZzb == 0) {
            return zzidq.zzb;
        }
        byte[] bArr = new byte[iZzb];
        zzd(bArr, 0, 0, iZzb);
        return bArr;
    }

    private static zzibz zzj(Iterator it, int i) {
        if (i <= 0) {
            throw new IllegalArgumentException(String.format(Locale.ROOT, "length (%s) must be >= 1", Integer.valueOf(i)));
        }
        if (i == 1) {
            return (zzibz) it.next();
        }
        int i2 = i >>> 1;
        zzibz zzibzVarZzj = zzj(it, i2);
        zzibz zzibzVarZzj2 = zzj(it, i - i2);
        if (Integer.MAX_VALUE - zzibzVarZzj.zzb() >= zzibzVarZzj2.zzb()) {
            return zziff.zzj(zzibzVarZzj, zzibzVarZzj2);
        }
        int iZzb = zzibzVarZzj.zzb();
        int iZzb2 = zzibzVarZzj2.zzb();
        StringBuilder sb = new StringBuilder(String.valueOf(iZzb).length() + 31 + String.valueOf(iZzb2).length());
        sb.append("ByteString would be too long: ");
        sb.append(iZzb);
        sb.append("+");
        sb.append(iZzb2);
        throw new IllegalArgumentException(sb.toString());
    }

    static int zzC(int i, int i2, int i3) {
        int i4 = i2 - i;
        if ((i | i2 | i4 | (i3 - i2)) >= 0) {
            return i4;
        }
        if (i < 0) {
            StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 21);
            sb.append("Beginning index: ");
            sb.append(i);
            sb.append(" < 0");
            throw new IndexOutOfBoundsException(sb.toString());
        }
        if (i2 < i) {
            StringBuilder sb2 = new StringBuilder(String.valueOf(i).length() + 44 + String.valueOf(i2).length());
            sb2.append("Beginning index larger than ending index: ");
            sb2.append(i);
            sb2.append(", ");
            sb2.append(i2);
            throw new IndexOutOfBoundsException(sb2.toString());
        }
        StringBuilder sb3 = new StringBuilder(String.valueOf(i2).length() + 15 + String.valueOf(i3).length());
        sb3.append("End index: ");
        sb3.append(i2);
        sb3.append(" >= ");
        sb3.append(i3);
        throw new IndexOutOfBoundsException(sb3.toString());
    }
}
