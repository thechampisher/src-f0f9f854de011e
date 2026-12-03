package com.google.android.gms.internal.ads;

import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzilf implements Iterator, Closeable, zzaua {
    private static final zzatz zza = new zzile("eof ");
    protected zzatw zzb;
    protected zzilg zzc;
    zzatz zzd = null;
    long zze = 0;
    long zzf = 0;
    private final List zzg = new ArrayList();

    static {
        zzilm.zzb(zzilf.class);
    }

    public void close() throws IOException {
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        zzatz zzatzVar = this.zzd;
        if (zzatzVar == zza) {
            return false;
        }
        if (zzatzVar != null) {
            return true;
        }
        try {
            this.zzd = next();
            return true;
        } catch (NoSuchElementException unused) {
            this.zzd = zza;
            return false;
        }
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException();
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append("[");
        int i = 0;
        while (true) {
            List list = this.zzg;
            if (i >= list.size()) {
                sb.append("]");
                return sb.toString();
            }
            if (i > 0) {
                sb.append(";");
            }
            sb.append(((zzatz) list.get(i)).toString());
            i++;
        }
    }

    public final List zzc() {
        return (this.zzc == null || this.zzd == zza) ? this.zzg : new zzill(this.zzg, this);
    }

    public final void zzd(zzilg zzilgVar, long j, zzatw zzatwVar) throws IOException {
        this.zzc = zzilgVar;
        this.zze = zzilgVar.zzc();
        zzilgVar.zzd(zzilgVar.zzc() + j);
        this.zzf = zzilgVar.zzc();
        this.zzb = zzatwVar;
    }

    @Override // java.util.Iterator
    /* JADX INFO: renamed from: zze, reason: merged with bridge method [inline-methods] */
    public final zzatz next() {
        zzatz zzatzVarZzb;
        zzatz zzatzVar = this.zzd;
        if (zzatzVar != null && zzatzVar != zza) {
            this.zzd = null;
            return zzatzVar;
        }
        zzilg zzilgVar = this.zzc;
        if (zzilgVar == null || this.zze >= this.zzf) {
            this.zzd = zza;
            throw new NoSuchElementException();
        }
        try {
            synchronized (zzilgVar) {
                this.zzc.zzd(this.zze);
                zzatzVarZzb = this.zzb.zzb(this.zzc, this);
                this.zze = this.zzc.zzc();
            }
            return zzatzVarZzb;
        } catch (EOFException unused) {
            throw new NoSuchElementException();
        } catch (IOException unused2) {
            throw new NoSuchElementException();
        }
    }
}
