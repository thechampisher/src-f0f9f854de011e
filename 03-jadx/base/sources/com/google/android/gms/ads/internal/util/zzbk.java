package com.google.android.gms.ads.internal.util;

import androidx.browser.trusted.sharing.ShareTarget;
import com.google.android.gms.internal.ads.zzask;
import com.google.android.gms.internal.ads.zzaso;
import com.google.android.gms.internal.ads.zzasu;
import com.google.android.gms.internal.ads.zzatl;
import com.google.android.gms.internal.ads.zzcfb;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbk extends zzaso {
    private final zzcfb zza;
    private final com.google.android.gms.ads.internal.util.client.zzl zzb;

    public zzbk(String str, Map map, zzcfb zzcfbVar) {
        super(0, str, new zzbj(zzcfbVar));
        this.zza = zzcfbVar;
        com.google.android.gms.ads.internal.util.client.zzl zzlVar = new com.google.android.gms.ads.internal.util.client.zzl(null);
        this.zzb = zzlVar;
        zzlVar.zzb(str, ShareTarget.METHOD_GET, null, null);
    }

    @Override // com.google.android.gms.internal.ads.zzaso
    protected final zzasu zzr(zzask zzaskVar) {
        return zzasu.zza(zzaskVar, zzatl.zza(zzaskVar));
    }

    @Override // com.google.android.gms.internal.ads.zzaso
    protected final /* bridge */ /* synthetic */ void zzs(Object obj) {
        zzask zzaskVar = (zzask) obj;
        Map map = zzaskVar.zzc;
        int i = zzaskVar.zza;
        com.google.android.gms.ads.internal.util.client.zzl zzlVar = this.zzb;
        zzlVar.zzd(map, i);
        byte[] bArr = zzaskVar.zzb;
        if (com.google.android.gms.ads.internal.util.client.zzl.zzj() && bArr != null) {
            zzlVar.zzf(bArr);
        }
        this.zza.zzc(zzaskVar);
    }
}
