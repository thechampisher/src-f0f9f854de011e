package com.google.android.gms.internal.ads;

import android.media.MediaCodec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzuy extends Exception {
    public final String zza;
    public final boolean zzb;
    public final zzuv zzc;
    public final String zzd;

    public zzuy(zzv zzvVar, Throwable th, boolean z, int i) {
        String string = zzvVar.toString();
        StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 25 + string.length());
        sb.append("Decoder init failed: [");
        sb.append(i);
        sb.append("], ");
        sb.append(string);
        String string2 = sb.toString();
        String str = zzvVar.zzo;
        int iAbs = Math.abs(i);
        StringBuilder sb2 = new StringBuilder(String.valueOf(iAbs).length() + 60);
        sb2.append("androidx.media3.exoplayer.mediacodec.MediaCodecRenderer_neg_");
        sb2.append(iAbs);
        this(string2, th, str, false, null, sb2.toString(), null);
    }

    final /* synthetic */ zzuy zza(zzuy zzuyVar) {
        return new zzuy(getMessage(), getCause(), this.zza, false, this.zzc, this.zzd, zzuyVar);
    }

    public zzuy(zzv zzvVar, Throwable th, boolean z, zzuv zzuvVar) {
        String str = zzuvVar.zza;
        int length = str.length();
        String string = zzvVar.toString();
        StringBuilder sb = new StringBuilder(length + 23 + string.length());
        sb.append("Decoder init failed: ");
        sb.append(str);
        sb.append(", ");
        sb.append(string);
        this(sb.toString(), th, zzvVar.zzo, false, zzuvVar, th instanceof MediaCodec.CodecException ? ((MediaCodec.CodecException) th).getDiagnosticInfo() : null, null);
    }

    private zzuy(String str, Throwable th, String str2, boolean z, zzuv zzuvVar, String str3, zzuy zzuyVar) {
        super(str, th);
        this.zza = str2;
        this.zzb = false;
        this.zzc = zzuvVar;
        this.zzd = str3;
    }
}
