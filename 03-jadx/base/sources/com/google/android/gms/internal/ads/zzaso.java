package com.google.android.gms.internal.ads;

import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import java.util.Collections;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzaso implements Comparable {
    private final zzasz zza;
    private final int zzb;
    private final String zzc;
    private final int zzd;
    private final Object zze;
    private final zzass zzf;
    private Integer zzg;
    private zzasr zzh;
    private boolean zzi;
    private zzarx zzj;
    private zzasn zzk;
    private final zzasc zzl;

    public zzaso(int i, String str, zzass zzassVar) {
        Uri uri;
        String host;
        this.zza = zzasz.zza ? new zzasz() : null;
        this.zze = new Object();
        int iHashCode = 0;
        this.zzi = false;
        this.zzj = null;
        this.zzb = i;
        this.zzc = str;
        this.zzf = zzassVar;
        this.zzl = new zzasc();
        if (!TextUtils.isEmpty(str) && (uri = Uri.parse(str)) != null && (host = uri.getHost()) != null) {
            iHashCode = host.hashCode();
        }
        this.zzd = iHashCode;
    }

    @Override // java.lang.Comparable
    public final /* bridge */ /* synthetic */ int compareTo(Object obj) {
        return this.zzg.intValue() - ((zzaso) obj).zzg.intValue();
    }

    public final String toString() {
        String hexString = Integer.toHexString(this.zzd);
        String.valueOf(hexString);
        String strValueOf = String.valueOf(hexString);
        zzl();
        Integer num = this.zzg;
        String str = this.zzc;
        int length = String.valueOf(str).length();
        int length2 = String.valueOf(num).length();
        String strConcat = "0x".concat(strValueOf);
        StringBuilder sb = new StringBuilder(length + 5 + strConcat.length() + 8 + length2);
        sb.append("[ ] ");
        sb.append(str);
        sb.append(" ");
        sb.append(strConcat);
        sb.append(" NORMAL ");
        sb.append(num);
        return sb.toString();
    }

    public final int zza() {
        return this.zzb;
    }

    public final int zzb() {
        return this.zzd;
    }

    public final void zzc(String str) {
        if (zzasz.zza) {
            this.zza.zza(str, Thread.currentThread().getId());
        }
    }

    final void zzd(String str) {
        zzasr zzasrVar = this.zzh;
        if (zzasrVar != null) {
            zzasrVar.zzc(this);
        }
        if (zzasz.zza) {
            long id = Thread.currentThread().getId();
            if (Looper.myLooper() != Looper.getMainLooper()) {
                new Handler(Looper.getMainLooper()).post(new zzasm(this, str, id));
                return;
            }
            zzasz zzaszVar = this.zza;
            zzaszVar.zza(str, id);
            zzaszVar.zzb(toString());
        }
    }

    final void zze(int i) {
        zzasr zzasrVar = this.zzh;
        if (zzasrVar != null) {
            zzasrVar.zzd(this, i);
        }
    }

    public final zzaso zzf(zzasr zzasrVar) {
        this.zzh = zzasrVar;
        return this;
    }

    public final zzaso zzg(int i) {
        this.zzg = Integer.valueOf(i);
        return this;
    }

    public final String zzh() {
        return this.zzc;
    }

    public final String zzi() {
        int i = this.zzb;
        String str = this.zzc;
        if (i == 0) {
            return str;
        }
        String string = Integer.toString(1);
        StringBuilder sb = new StringBuilder(String.valueOf(string).length() + 1 + String.valueOf(str).length());
        sb.append(string);
        sb.append("-");
        sb.append(str);
        return sb.toString();
    }

    public final zzaso zzj(zzarx zzarxVar) {
        this.zzj = zzarxVar;
        return this;
    }

    public final zzarx zzk() {
        return this.zzj;
    }

    public final boolean zzl() {
        synchronized (this.zze) {
        }
        return false;
    }

    public Map zzm() throws zzarw {
        return Collections.EMPTY_MAP;
    }

    public byte[] zzn() throws zzarw {
        return null;
    }

    public final int zzo() {
        return this.zzl.zza();
    }

    public final void zzp() {
        synchronized (this.zze) {
            this.zzi = true;
        }
    }

    public final boolean zzq() {
        boolean z;
        synchronized (this.zze) {
            z = this.zzi;
        }
        return z;
    }

    protected abstract zzasu zzr(zzask zzaskVar);

    protected abstract void zzs(Object obj);

    public final void zzt(zzasx zzasxVar) {
        zzass zzassVar;
        synchronized (this.zze) {
            zzassVar = this.zzf;
        }
        zzassVar.zza(zzasxVar);
    }

    final void zzu(zzasn zzasnVar) {
        synchronized (this.zze) {
            this.zzk = zzasnVar;
        }
    }

    final void zzv(zzasu zzasuVar) {
        zzasn zzasnVar;
        synchronized (this.zze) {
            zzasnVar = this.zzk;
        }
        if (zzasnVar != null) {
            zzasnVar.zza(this, zzasuVar);
        }
    }

    final void zzw() {
        zzasn zzasnVar;
        synchronized (this.zze) {
            zzasnVar = this.zzk;
        }
        if (zzasnVar != null) {
            zzasnVar.zzb(this);
        }
    }

    final /* synthetic */ zzasz zzx() {
        return this.zza;
    }

    public final zzasc zzy() {
        return this.zzl;
    }
}
