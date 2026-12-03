package com.google.android.gms.internal.ads;

import android.content.Context;
import android.view.Surface;
import androidx.collection.SieveCacheKt;
import java.util.List;
import java.util.Objects;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzacs implements zzaec {
    final /* synthetic */ zzacy zza;
    private zzgvm zzb;
    private zzv zzc;
    private long zzd;
    private long zze;
    private int zzf;

    public zzacs(zzacy zzacyVar, Context context, int i) {
        Objects.requireNonNull(zzacyVar);
        this.zza = zzacyVar;
        zzfk.zzR(context);
        this.zzb = zzgvm.zzi();
        this.zze = -9223372036854775807L;
        zzadz zzadzVar = zzadz.zzb;
    }

    private static final void zzy(zzv zzvVar) {
        zzt zztVarZza = zzvVar.zza();
        zztVarZza.zzD(zzacy.zzC(zzvVar.zzE));
        zztVarZza.zzN();
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zza() {
        zzacy zzacyVar = this.zza;
        if (zzacyVar.zzt()) {
            zzacyVar.zze();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzb() {
        zzacy zzacyVar = this.zza;
        if (zzacyVar.zzt()) {
            zzacyVar.zzf();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzc(zzadz zzadzVar, Executor executor) {
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final boolean zzd(zzv zzvVar) throws zzaeb {
        return this.zza.zzi(zzvVar, 0);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final boolean zze() {
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzf() {
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzg(boolean z) {
        this.zze = -9223372036854775807L;
        this.zza.zzm(z);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final boolean zzh(boolean z) {
        return this.zza.zzj(false);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzi() {
        zzacy zzacyVar = this.zza;
        zzacyVar.zzA(this.zze);
        if (zzacyVar.zzy() >= zzacyVar.zzz()) {
            zzacyVar.zzk();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final boolean zzj() {
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final Surface zzk() {
        zzgsj.zzi(false);
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzl(zzacz zzaczVar) {
        this.zza.zzp(zzaczVar);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzm(float f) {
        this.zza.zzq(f);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzn(List list) {
        if (this.zzb.equals(list)) {
            return;
        }
        this.zzb = zzgvm.zzq(list);
        zzv zzvVar = this.zzc;
        if (zzvVar != null) {
            zzy(zzvVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzo(long j) {
        this.zzd = j;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzp(Surface surface, zzet zzetVar) {
        this.zza.zzc(surface, zzetVar);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzq() {
        this.zza.zzd();
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzr(int i) {
        this.zza.zzr(i);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzs(int i, zzv zzvVar, long j, int i2, List list) {
        zzgsj.zzi(false);
        this.zzb = zzgvm.zzq(list);
        this.zzc = zzvVar;
        zzacy zzacyVar = this.zza;
        zzacyVar.zzA(-9223372036854775807L);
        zzy(zzvVar);
        long j2 = this.zze;
        boolean zZzt = zzacyVar.zzt();
        long j3 = SieveCacheKt.NodeMetaMask;
        if (zZzt) {
            if (j2 != -9223372036854775807L) {
                j3 = j2 + 1;
            }
        } else if (j2 != -9223372036854775807L) {
            return;
        }
        long j4 = j3;
        zzacyVar.zzw().zza(j4, new zzacx(j + this.zzd, i2, j4));
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzt() {
        zzacy zzacyVar = this.zza;
        if (zzacyVar.zzw().zzc() == 0) {
            zzacyVar.zzo();
            return;
        }
        zzfg zzfgVar = new zzfg(10);
        boolean z = true;
        while (zzacyVar.zzw().zzc() > 0) {
            zzacx zzacxVar = (zzacx) zzacyVar.zzw().zzd();
            zzacxVar.getClass();
            if (z) {
                int i = zzacxVar.zzb;
                if (i == 0 || i == 1) {
                    zzacxVar = new zzacx(zzacxVar.zza, 0, zzacxVar.zzc);
                } else {
                    zzacyVar.zzo();
                }
            }
            zzfgVar.zza(zzacxVar.zzc, zzacxVar);
            z = false;
        }
        zzacyVar.zzx(zzfgVar);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final boolean zzu(long j, zzaea zzaeaVar) {
        int i;
        zzgsj.zzi(false);
        long j2 = j + this.zzd;
        zzacy zzacyVar = this.zza;
        long jZzb = zzacyVar.zzv().zzb(j2);
        if (jZzb == -9223372036854775807L || jZzb >= zzacyVar.zzu() || (i = this.zzf) >= 2) {
            if (zzacyVar.zzs()) {
                throw null;
            }
            return false;
        }
        this.zzf = i + 1;
        zzaeaVar.zzb();
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzv(long j, long j2) throws zzaeb {
        this.zza.zzl(j + this.zzd, j2);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzw(boolean z) {
        zzacy zzacyVar = this.zza;
        if (zzacyVar.zzt()) {
            zzacyVar.zzn(z);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzx() {
        this.zza.zzg();
    }
}
