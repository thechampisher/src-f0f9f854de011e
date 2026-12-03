package com.google.android.gms.internal.ads;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.media3.common.MimeTypes;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzamy implements zzags {
    private final zzags zza;
    private final zzamt zzb;
    private zzamv zzg;
    private zzv zzh;
    private boolean zzi;
    private int zzd = 0;
    private int zze = 0;
    private byte[] zzf = zzfk.zzb;
    private final zzes zzc = new zzes();

    public zzamy(zzags zzagsVar, zzamt zzamtVar) {
        this.zza = zzagsVar;
        this.zzb = zzamtVar;
    }

    private final void zzi(int i) {
        int length = this.zzf.length;
        int i2 = this.zze;
        if (length - i2 >= i) {
            return;
        }
        int i3 = i2 - this.zzd;
        int iMax = Math.max(i3 + i3, i + i3);
        byte[] bArr = this.zzf;
        byte[] bArr2 = iMax <= bArr.length ? bArr : new byte[iMax];
        System.arraycopy(bArr, this.zzd, bArr2, 0, i3);
        this.zzd = 0;
        this.zze = i3;
        this.zzf = bArr2;
    }

    @Override // com.google.android.gms.internal.ads.zzags
    public final int zzb(zzj zzjVar, int i, boolean z, int i2) throws IOException {
        if (this.zzg == null) {
            return this.zza.zzb(zzjVar, i, z, 0);
        }
        zzi(i);
        int iZza = zzjVar.zza(this.zzf, this.zze, i);
        if (iZza != -1) {
            this.zze += iZza;
            return iZza;
        }
        if (z) {
            return -1;
        }
        throw new EOFException();
    }

    @Override // com.google.android.gms.internal.ads.zzags
    public final void zzd(zzes zzesVar, int i, int i2) {
        if (this.zzg == null) {
            this.zza.zzd(zzesVar, i, i2);
            return;
        }
        zzi(i);
        zzesVar.zzm(this.zzf, this.zze, i);
        this.zze += i;
    }

    @Override // com.google.android.gms.internal.ads.zzags
    public final void zze(final long j, final int i, int i2, int i3, zzagr zzagrVar) {
        if (this.zzg == null) {
            this.zza.zze(j, i, i2, i3, zzagrVar);
            return;
        }
        zzgsj.zzb(zzagrVar == null, "DRM on subtitles is not supported");
        int i4 = (this.zze - i3) - i2;
        try {
            this.zzg.zza(this.zzf, i4, i2, zzamu.zza(), new zzds() { // from class: com.google.android.gms.internal.ads.zzamx
                @Override // com.google.android.gms.internal.ads.zzds
                public final /* synthetic */ void zza(Object obj) {
                    this.zza.zzh(j, i, (zzamn) obj);
                }
            });
        } catch (RuntimeException e) {
            if (!this.zzi) {
                throw e;
            }
            zzef.zzd("SubtitleTranscodingTO", "Parsing subtitles failed, ignoring sample.", e);
        }
        int i5 = i4 + i2;
        this.zzd = i5;
        if (i5 == this.zze) {
            this.zzd = 0;
            this.zze = 0;
        }
    }

    public final void zzf(boolean z) {
        this.zzi = true;
    }

    final /* synthetic */ void zzh(long j, int i, zzamn zzamnVar) {
        this.zzh.getClass();
        zzgvm zzgvmVar = zzamnVar.zza;
        long j2 = zzamnVar.zzc;
        ArrayList<? extends Parcelable> arrayList = new ArrayList<>(zzgvmVar.size());
        Iterator<E> it = zzgvmVar.iterator();
        while (it.hasNext()) {
            arrayList.add(((zzcx) it.next()).zzb());
        }
        Bundle bundle = new Bundle();
        bundle.putParcelableArrayList("c", arrayList);
        bundle.putLong("d", j2);
        Parcel parcelObtain = Parcel.obtain();
        parcelObtain.writeBundle(bundle);
        byte[] bArrMarshall = parcelObtain.marshall();
        parcelObtain.recycle();
        zzes zzesVar = this.zzc;
        int length = bArrMarshall.length;
        zzesVar.zzb(bArrMarshall, length);
        zzags zzagsVar = this.zza;
        zzagsVar.zzc(zzesVar, length);
        long j3 = zzamnVar.zzb;
        if (j3 == -9223372036854775807L) {
            zzgsj.zzi(this.zzh.zzt == Long.MAX_VALUE);
        } else {
            long j4 = this.zzh.zzt;
            j = j4 == Long.MAX_VALUE ? j + j3 : j3 + j4;
        }
        zzagsVar.zze(j, i | 1, length, 0, null);
    }

    @Override // com.google.android.gms.internal.ads.zzags
    public final void zzz(zzv zzvVar) {
        String str = zzvVar.zzo;
        str.getClass();
        zzgsj.zza(zzas.zzf(str) == 3);
        if (!zzvVar.equals(this.zzh)) {
            this.zzh = zzvVar;
            zzamt zzamtVar = this.zzb;
            this.zzg = zzamtVar.zza(zzvVar) ? zzamtVar.zzc(zzvVar) : null;
        }
        if (this.zzg == null) {
            this.zza.zzz(zzvVar);
            return;
        }
        zzags zzagsVar = this.zza;
        zzt zztVarZza = zzvVar.zza();
        zztVarZza.zzn(MimeTypes.APPLICATION_MEDIA3_CUES);
        zztVarZza.zzk(str);
        zztVarZza.zzs(Long.MAX_VALUE);
        zztVarZza.zzL(this.zzb.zzb(zzvVar));
        zzagsVar.zzz(zztVarZza.zzN());
    }
}
