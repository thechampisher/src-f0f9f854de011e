package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@Deprecated
public final class zznc {
    private final zzjm zza;

    @Deprecated
    public zznc(Context context, zzmy zzmyVar) {
        this.zza = new zzjm(context, zzmyVar);
    }

    @Deprecated
    public final zznc zza(final zzaas zzaasVar) {
        zzjm zzjmVar = this.zza;
        zzgsj.zzi(!zzjmVar.zzw);
        zzaasVar.getClass();
        zzjmVar.zze = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzjj
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                int i = zzjm.zzA;
                return zzaasVar;
            }
        };
        return this;
    }

    @Deprecated
    public final zznc zzb(final zzlr zzlrVar) {
        zzjm zzjmVar = this.zza;
        zzgsj.zzi(!zzjmVar.zzw);
        zzlrVar.getClass();
        zzjmVar.zzf = new zzgtb() { // from class: com.google.android.gms.internal.ads.zzjk
            @Override // com.google.android.gms.internal.ads.zzgtb
            public final /* synthetic */ Object zza() {
                int i = zzjm.zzA;
                return zzlrVar;
            }
        };
        return this;
    }

    @Deprecated
    public final zznd zzc() {
        zzjm zzjmVar = this.zza;
        zzgsj.zzi(!zzjmVar.zzw);
        zzjmVar.zzw = true;
        return new zznd(zzjmVar);
    }
}
