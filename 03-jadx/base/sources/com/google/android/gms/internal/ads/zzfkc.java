package com.google.android.gms.internal.ads;

import android.os.Bundle;
import com.google.android.gms.ads.formats.AdManagerAdViewOptions;
import com.google.android.gms.ads.formats.PublisherAdViewOptions;
import com.google.android.gms.common.internal.Preconditions;
import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicLong;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfkc {
    private com.google.android.gms.ads.internal.client.zzm zza;
    private com.google.android.gms.ads.internal.client.zzr zzb;
    private String zzc;
    private com.google.android.gms.ads.internal.client.zzfw zzd;
    private boolean zze;
    private ArrayList zzf;
    private ArrayList zzg;
    private zzbky zzh;
    private com.google.android.gms.ads.internal.client.zzx zzi;
    private AdManagerAdViewOptions zzj;
    private PublisherAdViewOptions zzk;
    private com.google.android.gms.ads.internal.client.zzcl zzl;
    private zzbrg zzn;
    private zzesh zzr;
    private Bundle zzt;
    private com.google.android.gms.ads.internal.client.zzcp zzw;
    private int zzm = 1;
    private final zzfjq zzo = new zzfjq();
    private boolean zzp = false;
    private boolean zzq = false;
    private boolean zzs = false;
    private final AtomicLong zzu = new AtomicLong();
    private boolean zzv = false;

    public final zzfkd zzA() {
        Preconditions.checkNotNull(this.zzc, "ad unit must not be null");
        Preconditions.checkNotNull(this.zzb, "ad size must not be null");
        Preconditions.checkNotNull(this.zza, "ad request must not be null");
        return new zzfkd(this, null);
    }

    public final boolean zzB() {
        return this.zzp;
    }

    public final boolean zzC() {
        return this.zzq;
    }

    final /* synthetic */ com.google.android.gms.ads.internal.client.zzm zzD() {
        return this.zza;
    }

    final /* synthetic */ com.google.android.gms.ads.internal.client.zzr zzE() {
        return this.zzb;
    }

    final /* synthetic */ String zzF() {
        return this.zzc;
    }

    final /* synthetic */ com.google.android.gms.ads.internal.client.zzfw zzG() {
        return this.zzd;
    }

    final /* synthetic */ boolean zzH() {
        return this.zze;
    }

    final /* synthetic */ ArrayList zzI() {
        return this.zzf;
    }

    final /* synthetic */ ArrayList zzJ() {
        return this.zzg;
    }

    final /* synthetic */ zzbky zzK() {
        return this.zzh;
    }

    final /* synthetic */ com.google.android.gms.ads.internal.client.zzx zzL() {
        return this.zzi;
    }

    final /* synthetic */ AdManagerAdViewOptions zzM() {
        return this.zzj;
    }

    final /* synthetic */ PublisherAdViewOptions zzN() {
        return this.zzk;
    }

    final /* synthetic */ com.google.android.gms.ads.internal.client.zzcl zzO() {
        return this.zzl;
    }

    final /* synthetic */ int zzP() {
        return this.zzm;
    }

    final /* synthetic */ zzbrg zzQ() {
        return this.zzn;
    }

    final /* synthetic */ zzfjq zzR() {
        return this.zzo;
    }

    final /* synthetic */ boolean zzS() {
        return this.zzp;
    }

    final /* synthetic */ boolean zzT() {
        return this.zzq;
    }

    final /* synthetic */ zzesh zzU() {
        return this.zzr;
    }

    final /* synthetic */ boolean zzV() {
        return this.zzs;
    }

    final /* synthetic */ Bundle zzW() {
        return this.zzt;
    }

    final /* synthetic */ AtomicLong zzX() {
        return this.zzu;
    }

    final /* synthetic */ boolean zzY() {
        return this.zzv;
    }

    public final zzfkc zzZ(com.google.android.gms.ads.internal.client.zzcp zzcpVar) {
        this.zzw = zzcpVar;
        return this;
    }

    public final zzfkc zza(com.google.android.gms.ads.internal.client.zzm zzmVar) {
        this.zza = zzmVar;
        return this;
    }

    final /* synthetic */ com.google.android.gms.ads.internal.client.zzcp zzaa() {
        return this.zzw;
    }

    public final com.google.android.gms.ads.internal.client.zzm zzb() {
        return this.zza;
    }

    public final zzfkc zzc(com.google.android.gms.ads.internal.client.zzr zzrVar) {
        this.zzb = zzrVar;
        return this;
    }

    public final zzfkc zzd(boolean z) {
        this.zzp = z;
        return this;
    }

    public final zzfkc zze(boolean z) {
        this.zzq = z;
        return this;
    }

    public final com.google.android.gms.ads.internal.client.zzr zzf() {
        return this.zzb;
    }

    public final zzfkc zzg(String str) {
        this.zzc = str;
        return this;
    }

    public final String zzh() {
        return this.zzc;
    }

    public final zzfkc zzi(com.google.android.gms.ads.internal.client.zzfw zzfwVar) {
        this.zzd = zzfwVar;
        return this;
    }

    public final zzfjq zzj() {
        return this.zzo;
    }

    public final zzfkc zzk(boolean z) {
        this.zze = z;
        return this;
    }

    public final zzfkc zzl(int i) {
        this.zzm = i;
        return this;
    }

    public final zzfkc zzm(ArrayList arrayList) {
        this.zzf = arrayList;
        return this;
    }

    public final zzfkc zzn(ArrayList arrayList) {
        this.zzg = arrayList;
        return this;
    }

    public final zzfkc zzo(zzbky zzbkyVar) {
        this.zzh = zzbkyVar;
        return this;
    }

    public final zzfkc zzp(com.google.android.gms.ads.internal.client.zzx zzxVar) {
        this.zzi = zzxVar;
        return this;
    }

    public final zzfkc zzq(zzbrg zzbrgVar) {
        this.zzn = zzbrgVar;
        this.zzd = new com.google.android.gms.ads.internal.client.zzfw(false, true, false);
        return this;
    }

    public final zzfkc zzr(PublisherAdViewOptions publisherAdViewOptions) {
        this.zzk = publisherAdViewOptions;
        if (publisherAdViewOptions != null) {
            this.zze = publisherAdViewOptions.zza();
            this.zzl = publisherAdViewOptions.zzb();
        }
        return this;
    }

    public final zzfkc zzs(AdManagerAdViewOptions adManagerAdViewOptions) {
        this.zzj = adManagerAdViewOptions;
        if (adManagerAdViewOptions != null) {
            this.zze = adManagerAdViewOptions.getManualImpressionsEnabled();
        }
        return this;
    }

    public final zzfkc zzt(zzesh zzeshVar) {
        this.zzr = zzeshVar;
        return this;
    }

    public final zzfkc zzu(boolean z) {
        this.zzs = true;
        return this;
    }

    public final zzfkc zzv(Bundle bundle) {
        this.zzt = bundle;
        return this;
    }

    public final long zzw() {
        return this.zzu.get();
    }

    public final zzfkc zzx(long j) {
        this.zzu.set(j);
        return this;
    }

    public final zzfkc zzy(boolean z) {
        this.zzv = true;
        return this;
    }

    public final zzfkc zzz(zzfkd zzfkdVar) {
        this.zzo.zza(zzfkdVar.zzp.zza);
        this.zza = zzfkdVar.zzd;
        this.zzb = zzfkdVar.zzf;
        this.zzw = zzfkdVar.zzw;
        this.zzc = zzfkdVar.zzg;
        this.zzd = zzfkdVar.zza;
        this.zzf = zzfkdVar.zzh;
        this.zzg = zzfkdVar.zzi;
        this.zzh = zzfkdVar.zzj;
        this.zzi = zzfkdVar.zzk;
        zzs(zzfkdVar.zzm);
        zzr(zzfkdVar.zzn);
        this.zzp = zzfkdVar.zzq;
        this.zzq = zzfkdVar.zzr;
        this.zzr = zzfkdVar.zzc;
        this.zzs = zzfkdVar.zzs;
        this.zzt = zzfkdVar.zzt;
        this.zzu.set(zzfkdVar.zzu.get());
        this.zzv = zzfkdVar.zzv;
        return this;
    }
}
