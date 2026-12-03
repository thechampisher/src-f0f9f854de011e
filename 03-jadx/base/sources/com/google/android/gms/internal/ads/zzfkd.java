package com.google.android.gms.internal.ads;

import android.os.Bundle;
import com.google.android.gms.ads.formats.AdManagerAdViewOptions;
import com.google.android.gms.ads.formats.NativeAdOptions;
import com.google.android.gms.ads.formats.PublisherAdViewOptions;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicLong;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfkd {
    public final com.google.android.gms.ads.internal.client.zzfw zza;
    public final zzbrg zzb;
    public final zzesh zzc;
    public final com.google.android.gms.ads.internal.client.zzm zzd;
    public final Bundle zze;
    public final com.google.android.gms.ads.internal.client.zzr zzf;
    public final String zzg;
    public final ArrayList zzh;
    public final ArrayList zzi;
    public final zzbky zzj;
    public final com.google.android.gms.ads.internal.client.zzx zzk;
    public final int zzl;
    public final AdManagerAdViewOptions zzm;
    public final PublisherAdViewOptions zzn;
    public final com.google.android.gms.ads.internal.client.zzcl zzo;
    public final zzfjr zzp;
    public final boolean zzq;
    public final boolean zzr;
    public final boolean zzs;
    public final Bundle zzt;
    public final AtomicLong zzu;
    public final boolean zzv;
    public final com.google.android.gms.ads.internal.client.zzcp zzw;

    /* synthetic */ zzfkd(zzfkc zzfkcVar, byte[] bArr) {
        this.zzf = zzfkcVar.zzE();
        this.zzg = zzfkcVar.zzF();
        this.zzw = zzfkcVar.zzaa();
        this.zze = zzfkcVar.zzD().zzB;
        com.google.android.gms.ads.internal.client.zzm zzmVarZzD = zzfkcVar.zzD();
        com.google.android.gms.ads.internal.client.zzm zzmVarZzD2 = zzfkcVar.zzD();
        com.google.android.gms.ads.internal.client.zzm zzmVarZzD3 = zzfkcVar.zzD();
        com.google.android.gms.ads.internal.client.zzm zzmVarZzD4 = zzfkcVar.zzD();
        com.google.android.gms.ads.internal.client.zzm zzmVarZzD5 = zzfkcVar.zzD();
        com.google.android.gms.ads.internal.client.zzm zzmVarZzD6 = zzfkcVar.zzD();
        com.google.android.gms.ads.internal.client.zzm zzmVarZzD7 = zzfkcVar.zzD();
        int i = zzfkcVar.zzD().zza;
        long j = zzmVarZzD7.zzb;
        Bundle bundle = zzmVarZzD6.zzc;
        int i2 = zzmVarZzD5.zzd;
        List list = zzmVarZzD4.zze;
        boolean z = zzmVarZzD3.zzf;
        int i3 = zzmVarZzD2.zzg;
        boolean z2 = true;
        if (!zzmVarZzD.zzh && !zzfkcVar.zzH()) {
            z2 = false;
        }
        com.google.android.gms.ads.internal.client.zzm zzmVar = new com.google.android.gms.ads.internal.client.zzm(i, j, bundle, i2, list, z, i3, z2, zzfkcVar.zzD().zzi, zzfkcVar.zzD().zzj, zzfkcVar.zzD().zzk, zzfkcVar.zzD().zzl, zzfkcVar.zzD().zzm, zzfkcVar.zzD().zzn, zzfkcVar.zzD().zzo, zzfkcVar.zzD().zzp, zzfkcVar.zzD().zzq, zzfkcVar.zzD().zzr, zzfkcVar.zzD().zzs, zzfkcVar.zzD().zzt, zzfkcVar.zzD().zzu, zzfkcVar.zzD().zzv, com.google.android.gms.ads.internal.util.zzs.zza(zzfkcVar.zzD().zzw), zzfkcVar.zzD().zzx, zzfkcVar.zzD().zzy, zzfkcVar.zzD().zzz, zzfkcVar.zzD().zzA);
        this.zzd = zzmVar;
        this.zza = zzfkcVar.zzG() != null ? zzfkcVar.zzG() : zzfkcVar.zzK() != null ? zzfkcVar.zzK().zzf : null;
        this.zzh = zzfkcVar.zzI();
        this.zzi = zzfkcVar.zzJ();
        this.zzj = zzfkcVar.zzI() == null ? null : zzfkcVar.zzK() == null ? new zzbky(new NativeAdOptions.Builder().build()) : zzfkcVar.zzK();
        this.zzk = zzfkcVar.zzL();
        this.zzl = zzfkcVar.zzP();
        this.zzm = zzfkcVar.zzM();
        this.zzn = zzfkcVar.zzN();
        this.zzo = zzfkcVar.zzO();
        this.zzb = zzfkcVar.zzQ();
        this.zzp = new zzfjr(zzfkcVar.zzR(), null);
        this.zzq = zzfkcVar.zzS();
        this.zzr = zzfkcVar.zzT();
        this.zzc = zzfkcVar.zzU();
        this.zzs = zzfkcVar.zzV();
        this.zzt = zzfkcVar.zzW();
        this.zzu = zzmVar.zzA != 0 ? new AtomicLong(zzmVar.zzA) : zzfkcVar.zzX();
        this.zzv = zzfkcVar.zzY();
    }

    public final boolean zza() {
        return this.zzg.matches((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzef));
    }
}
