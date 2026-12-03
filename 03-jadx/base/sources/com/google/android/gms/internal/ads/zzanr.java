package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import androidx.media3.extractor.text.ttml.TtmlNode;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzanr {
    private static final Pattern zzd = Pattern.compile("\\s+");
    private static final zzgvw zze = zzgvw.zzj("auto", "none");
    private static final zzgvw zzf = zzgvw.zzk(TtmlNode.TEXT_EMPHASIS_MARK_DOT, TtmlNode.TEXT_EMPHASIS_MARK_SESAME, TtmlNode.TEXT_EMPHASIS_MARK_CIRCLE);
    private static final zzgvw zzg = zzgvw.zzj(TtmlNode.TEXT_EMPHASIS_MARK_FILLED, TtmlNode.TEXT_EMPHASIS_MARK_OPEN);
    private static final zzgvw zzh = zzgvw.zzk(TtmlNode.ANNOTATION_POSITION_AFTER, TtmlNode.ANNOTATION_POSITION_BEFORE, TtmlNode.ANNOTATION_POSITION_OUTSIDE);
    public final int zza;
    public final int zzb;
    public final int zzc;

    private zzanr(int i, int i2, int i3) {
        this.zza = i;
        this.zzb = i2;
        this.zzc = i3;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x004d  */
    /* JADX WARN: Code duplicated, block: B:30:0x0093  */
    /* JADX WARN: Code duplicated, block: B:49:0x00dc  */
    public static zzanr zza(String str) {
        int i;
        if (str == null) {
            return null;
        }
        String strZza = zzgrs.zza(str.trim());
        if (strZza.isEmpty()) {
            return null;
        }
        zzgvw zzgvwVarZzp = zzgvw.zzp(TextUtils.split(strZza, zzd));
        String str2 = (String) zzgwa.zzb(zzgxw.zza(zzh, zzgvwVarZzp), TtmlNode.ANNOTATION_POSITION_OUTSIDE);
        int iHashCode = str2.hashCode();
        int i2 = 2;
        if (iHashCode != -1106037339) {
            if (iHashCode == 92734940 && str2.equals(TtmlNode.ANNOTATION_POSITION_AFTER)) {
                i = 2;
            } else {
                i = 1;
            }
        } else if (str2.equals(TtmlNode.ANNOTATION_POSITION_OUTSIDE)) {
            i = -2;
        } else {
            i = 1;
        }
        zzgxv zzgxvVarZza = zzgxw.zza(zze, zzgvwVarZzp);
        int i3 = 0;
        if (zzgxvVarZza.isEmpty()) {
            zzgxv zzgxvVarZza2 = zzgxw.zza(zzg, zzgvwVarZzp);
            zzgxv zzgxvVarZza3 = zzgxw.zza(zzf, zzgvwVarZzp);
            if (zzgxvVarZza2.isEmpty() && zzgxvVarZza3.isEmpty()) {
                i2 = -1;
            } else {
                String str3 = (String) zzgwa.zzb(zzgxvVarZza2, TtmlNode.TEXT_EMPHASIS_MARK_FILLED);
                i3 = (str3.hashCode() == 3417674 && str3.equals(TtmlNode.TEXT_EMPHASIS_MARK_OPEN)) ? 2 : 1;
                String str4 = (String) zzgwa.zzb(zzgxvVarZza3, TtmlNode.TEXT_EMPHASIS_MARK_CIRCLE);
                int iHashCode2 = str4.hashCode();
                if (iHashCode2 != -905816648) {
                    if (iHashCode2 != 99657 || !str4.equals(TtmlNode.TEXT_EMPHASIS_MARK_DOT)) {
                        i2 = 1;
                    }
                } else if (str4.equals(TtmlNode.TEXT_EMPHASIS_MARK_SESAME)) {
                    i2 = 3;
                } else {
                    i2 = 1;
                }
            }
        } else {
            String str5 = (String) zzgxvVarZza.iterator().next();
            if (str5.hashCode() == 3387192 && str5.equals("none")) {
                i2 = 0;
            } else {
                i2 = -1;
            }
        }
        return new zzanr(i2, i3, i);
    }
}
