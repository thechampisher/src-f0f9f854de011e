package com.google.android.gms.internal.ads;

import java.util.Collection;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgxc extends zzgtl {
    final transient zzgtb zza;

    zzgxc(Map map, zzgtb zzgtbVar) {
        super(map);
        this.zza = zzgtbVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgtl, com.google.android.gms.internal.ads.zzguc
    protected final /* bridge */ /* synthetic */ Collection zzc() {
        return (List) this.zza.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzguc, com.google.android.gms.internal.ads.zzguf
    final Set zzh() {
        return zzi();
    }

    @Override // com.google.android.gms.internal.ads.zzguc, com.google.android.gms.internal.ads.zzguf
    final Map zzl() {
        return zzm();
    }
}
