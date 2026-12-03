package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzchs extends zzatv {
    static final zzchs zzb = new zzchs();

    zzchs() {
    }

    @Override // com.google.android.gms.internal.ads.zzatv
    public final zzatz zza(String str, byte[] bArr, String str2) {
        if ("moov".equals(str)) {
            return new zzaub();
        }
        return "mvhd".equals(str) ? new zzauc() : new zzaud(str);
    }
}
