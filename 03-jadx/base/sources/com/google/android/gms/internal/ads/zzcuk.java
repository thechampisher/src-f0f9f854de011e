package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcuk extends zzcwy {
    private final zzcjz zzc;
    private final int zzd;
    private final Context zze;
    private final zzcty zzf;
    private final zzdmt zzg;
    private final zzdjh zzh;
    private final zzdcj zzi;
    private final boolean zzj;
    private final zzcen zzk;
    private final zzdyq zzl;
    private boolean zzm;

    zzcuk(zzcwx zzcwxVar, Context context, zzcjz zzcjzVar, int i, zzcty zzctyVar, zzdmt zzdmtVar, zzdjh zzdjhVar, zzdcj zzdcjVar, zzcen zzcenVar, zzdyq zzdyqVar) {
        super(zzcwxVar);
        this.zzm = false;
        this.zzc = zzcjzVar;
        this.zze = context;
        this.zzd = i;
        this.zzf = zzctyVar;
        this.zzg = zzdmtVar;
        this.zzh = zzdjhVar;
        this.zzi = zzdcjVar;
        this.zzj = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgv)).booleanValue();
        this.zzk = zzcenVar;
        this.zzl = zzdyqVar;
    }

    public final void zza(zzbfi zzbfiVar) {
        zzcjz zzcjzVar = this.zzc;
        if (zzcjzVar != null) {
            zzcjzVar.zzay(zzbfiVar);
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
    public final void zzb(Activity activity, zzbfv zzbfvVar, boolean z) throws RemoteException {
        zzcjz zzcjzVar;
        zzfjk zzfjkVarZzC;
        Context context = activity;
        if (activity == null) {
            context = this.zze;
        }
        boolean z2 = this.zzj;
        if (z2) {
            this.zzh.zza();
        }
        com.google.android.gms.ads.internal.zzt.zzc();
        zzdmt zzdmtVar = this.zzg;
        if (!com.google.android.gms.ads.internal.util.zzs.zzR(zzdmtVar.zzb())) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpa)).booleanValue()) {
                com.google.android.gms.ads.internal.zzt.zzc();
                com.google.android.gms.ads.internal.util.zzs.zzQ(context, this.zzb, this.zzl);
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbn)).booleanValue()) {
                com.google.android.gms.ads.internal.zzt.zzc();
                if (com.google.android.gms.ads.internal.util.zzs.zzJ(context)) {
                    int i = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzi("Interstitials that show when your app is in the background are a violation of AdMob policies and may lead to blocked ad serving. To learn more, visit https://goo.gle/admob-interstitial-policies");
                    this.zzi.zze();
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbo)).booleanValue()) {
                        new zzfwr(context.getApplicationContext(), com.google.android.gms.ads.internal.zzt.zzs().zza()).zza(this.zza.zzb.zzb.zzb);
                        return;
                    }
                    return;
                }
            }
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznp)).booleanValue() && (zzcjzVar = this.zzc) != null && (zzfjkVarZzC = zzcjzVar.zzC()) != null && zzfjkVarZzC.zzar && zzfjkVarZzC.zzas != this.zzk.zzj()) {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("The app open consent form has been shown.");
            this.zzi.zzc(zzflf.zzd(12, "The consent form has already been shown.", null));
            return;
        }
        if (this.zzm) {
            int i3 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("App open interstitial ad is already visible.");
            this.zzi.zzc(zzflf.zzd(10, null, null));
        }
        if (this.zzm) {
            return;
        }
        try {
            zzdmtVar.zza(z, context, this.zzi);
            if (z2) {
                this.zzh.zzb();
            }
            this.zzm = true;
        } catch (zzdms e) {
            this.zzi.zzd(e);
        }
    }

    public final int zzc() {
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzcwy
    public final void zzd() {
        super.zzd();
        zzcjz zzcjzVar = this.zzc;
        if (zzcjzVar != null) {
            zzcjzVar.destroy();
        }
    }

    public final void zze(long j, int i) {
        this.zzf.zza(j, i);
    }
}
