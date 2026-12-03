package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhgh {

    @Nullable
    private zzhgj zza;

    @Nullable
    private String zzb;

    @Nullable
    private zzhgi zzc;

    @Nullable
    private zzhdw zzd;

    private zzhgh() {
        throw null;
    }

    /* synthetic */ zzhgh(byte[] bArr) {
    }

    public final zzhgh zza(zzhgj zzhgjVar) {
        this.zza = zzhgjVar;
        return this;
    }

    public final zzhgh zzb(String str) {
        this.zzb = str;
        return this;
    }

    public final zzhgh zzc(zzhgi zzhgiVar) {
        this.zzc = zzhgiVar;
        return this;
    }

    public final zzhgh zzd(zzhdw zzhdwVar) {
        this.zzd = zzhdwVar;
        return this;
    }

    public final zzhgk zze() throws GeneralSecurityException {
        if (this.zza == null) {
            this.zza = zzhgj.zzb;
        }
        if (this.zzb == null) {
            throw new GeneralSecurityException("kekUri must be set");
        }
        zzhgi zzhgiVar = this.zzc;
        if (zzhgiVar == null) {
            throw new GeneralSecurityException("dekParsingStrategy must be set");
        }
        zzhdw zzhdwVar = this.zzd;
        if (zzhdwVar == null) {
            throw new GeneralSecurityException("dekParametersForNewKeys must be set");
        }
        if (zzhdwVar.zza()) {
            throw new GeneralSecurityException("dekParametersForNewKeys must not have ID Requirements");
        }
        if ((zzhgiVar.equals(zzhgi.zza) && (zzhdwVar instanceof zzhfb)) || ((zzhgiVar.equals(zzhgi.zzc) && (zzhdwVar instanceof zzhfq)) || ((zzhgiVar.equals(zzhgi.zzb) && (zzhdwVar instanceof zzhhm)) || ((zzhgiVar.equals(zzhgi.zzd) && (zzhdwVar instanceof zzhek)) || ((zzhgiVar.equals(zzhgi.zze) && (zzhdwVar instanceof zzhes)) || (zzhgiVar.equals(zzhgi.zzf) && (zzhdwVar instanceof zzhfk))))))) {
            return new zzhgk(this.zza, this.zzb, this.zzc, this.zzd, null);
        }
        String string = this.zzc.toString();
        String strValueOf = String.valueOf(this.zzd);
        StringBuilder sb = new StringBuilder(string.length() + 67 + String.valueOf(strValueOf).length() + 1);
        sb.append("Cannot use parsing strategy ");
        sb.append(string);
        sb.append(" when new keys are picked according to ");
        sb.append(strValueOf);
        sb.append(".");
        throw new GeneralSecurityException(sb.toString());
    }
}
