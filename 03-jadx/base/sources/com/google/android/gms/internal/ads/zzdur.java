package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import java.lang.ref.WeakReference;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdur extends zzcwy {
    private final Context zzc;
    private final WeakReference zzd;
    private final zzdmt zze;
    private final zzdjh zzf;
    private final zzdcj zzg;
    private final zzddq zzh;
    private final zzcxt zzi;
    private final zzcbk zzj;
    private final zzfwr zzk;
    private final zzfjx zzl;
    private final zzdyq zzm;
    private boolean zzn;

    zzdur(zzcwx zzcwxVar, Context context, zzcjz zzcjzVar, zzdmt zzdmtVar, zzdjh zzdjhVar, zzdcj zzdcjVar, zzddq zzddqVar, zzcxt zzcxtVar, zzfjk zzfjkVar, zzfwr zzfwrVar, zzfjx zzfjxVar, zzdyq zzdyqVar) {
        super(zzcwxVar);
        this.zzn = false;
        this.zzc = context;
        this.zze = zzdmtVar;
        this.zzd = new WeakReference(zzcjzVar);
        this.zzf = zzdjhVar;
        this.zzg = zzdcjVar;
        this.zzh = zzddqVar;
        this.zzi = zzcxtVar;
        this.zzk = zzfwrVar;
        zzcbg zzcbgVar = zzfjkVar.zzl;
        this.zzj = new zzcce(zzcbgVar != null ? zzcbgVar.zza : "", zzcbgVar != null ? zzcbgVar.zzb : 1);
        this.zzl = zzfjxVar;
        this.zzm = zzdyqVar;
    }

    public final void finalize() throws Throwable {
        try {
            final zzcjz zzcjzVar = (zzcjz) this.zzd.get();
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhG)).booleanValue()) {
                if (!this.zzn && zzcjzVar != null) {
                    zzhbf zzhbfVar = zzcew.zzf;
                    Objects.requireNonNull(zzcjzVar);
                    zzhbfVar.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzduq
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            zzcjzVar.destroy();
                        }
                    });
                }
            } else if (zzcjzVar != null) {
                zzcjzVar.destroy();
            }
        } finally {
            super.finalize();
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final boolean zza(boolean z, Activity activity) {
        com.google.android.gms.ads.internal.zzt.zzc();
        zzdmt zzdmtVar = this.zze;
        if (!com.google.android.gms.ads.internal.util.zzs.zzR(zzdmtVar.zzb())) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpa)).booleanValue()) {
                com.google.android.gms.ads.internal.zzt.zzc();
                com.google.android.gms.ads.internal.util.zzs.zzQ(this.zzc, this.zzb, this.zzm);
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbn)).booleanValue()) {
                com.google.android.gms.ads.internal.zzt.zzc();
                if (com.google.android.gms.ads.internal.util.zzs.zzJ(this.zzc)) {
                    int i = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzi("Rewarded ads that show when your app is in the background are a violation of AdMob policies and may lead to blocked ad serving. To learn more, visit https://goo.gle/admob-interstitial-policies");
                    this.zzg.zze();
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbo)).booleanValue()) {
                        this.zzk.zza(this.zza.zzb.zzb.zzb);
                    }
                    return false;
                }
            }
        }
        if (this.zzn) {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("The rewarded ad have been showed.");
            this.zzg.zzc(zzflf.zzd(10, null, null));
            return false;
        }
        this.zzn = true;
        zzdjh zzdjhVar = this.zzf;
        zzdjhVar.zza();
        Context context = activity;
        if (activity == null) {
            context = this.zzc;
        }
        try {
            zzdmtVar.zza(z, context, this.zzg);
            zzdjhVar.zzb();
            return true;
        } catch (zzdms e) {
            this.zzg.zzd(e);
            return false;
        }
    }

    public final boolean zzb() {
        return this.zzn;
    }

    public final zzcbk zzc() {
        return this.zzj;
    }

    public final boolean zze() {
        return this.zzi.zzl();
    }

    public final boolean zzf() {
        zzcjz zzcjzVar = (zzcjz) this.zzd.get();
        return (zzcjzVar == null || zzcjzVar.zzaB()) ? false : true;
    }

    public final Bundle zzg() {
        return this.zzh.zzb();
    }

    public final zzfjx zzh() {
        return this.zzl;
    }
}
