package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgdz implements zzgea {
    private final zzieo zza;

    public zzgdz(zzieo zzieoVar) {
        this.zza = zzieoVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgea
    public final /* synthetic */ void zza(Object obj, OutputStream outputStream) throws IOException {
        ((zzieo) obj).zzaO(outputStream);
    }

    @Override // com.google.android.gms.internal.ads.zzgea
    public final /* bridge */ /* synthetic */ Object zzb(InputStream inputStream) {
        try {
            return (zzieo) this.zza.zzbd().zza(inputStream, zzicn.zza());
        } catch (zzids e) {
            throw new zzgdw("Cannot read proto.", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgea
    public final /* synthetic */ Object zzc() {
        return this.zza;
    }
}
