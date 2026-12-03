package com.google.android.gms.internal.ads;

import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
abstract class zziat implements Iterator {
    zziau zza;
    zziau zzb;
    int zzc;
    final /* synthetic */ zziav zzd;

    zziat(zziav zziavVar) {
        Objects.requireNonNull(zziavVar);
        this.zzd = zziavVar;
        this.zza = zziavVar.zzd.zzd;
        this.zzb = null;
        this.zzc = zziavVar.zzc;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.zza != this.zzd.zzd;
    }

    @Override // java.util.Iterator
    public final void remove() {
        zziau zziauVar = this.zzb;
        if (zziauVar == null) {
            throw new IllegalStateException();
        }
        zziav zziavVar = this.zzd;
        zziavVar.zzd(zziauVar, true);
        this.zzb = null;
        this.zzc = zziavVar.zzc;
    }

    final zziau zza() {
        zziav zziavVar = this.zzd;
        zziau zziauVar = this.zza;
        if (zziauVar == zziavVar.zzd) {
            throw new NoSuchElementException();
        }
        if (zziavVar.zzc != this.zzc) {
            throw new ConcurrentModificationException();
        }
        this.zza = zziauVar.zzd;
        this.zzb = zziauVar;
        return zziauVar;
    }
}
