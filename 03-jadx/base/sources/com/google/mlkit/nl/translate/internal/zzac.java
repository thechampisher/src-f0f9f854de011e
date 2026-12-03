package com.google.mlkit.nl.translate.internal;

import com.google.mlkit.nl.translate.TranslateLanguage;
import java.util.Arrays;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes8.dex */
public final class zzac {
    public static final /* synthetic */ int zza = 0;
    private static final com.google.android.gms.internal.mlkit_translate.zzt zzb = com.google.android.gms.internal.mlkit_translate.zzt.zzl("merged_dict_%1$s_%2$s_update.bin", "merged_dict_%1$s_%2$s_both.bin", "merged_dict_%1$s_%2$s_from_%3$s.bin", "merged_dict_%1$s_%2$s_from_%4$s.bin");

    public static com.google.android.gms.internal.mlkit_translate.zzt zza(String str) {
        String[] strArrZzd = zzd(str);
        int i = 0;
        String str2 = strArrZzd[0];
        String str3 = strArrZzd[1];
        String[] strArr = new String[zzb.size()];
        while (true) {
            com.google.android.gms.internal.mlkit_translate.zzt zztVar = zzb;
            if (i >= zztVar.size()) {
                return com.google.android.gms.internal.mlkit_translate.zzt.zzh(strArr);
            }
            strArr[i] = String.format((String) zztVar.get(i), str, "25", str2, str3);
            i++;
        }
    }

    public static String zzb(String str) {
        return zzc("en", TranslateLanguage.zza(str));
    }

    public static String zzc(String str, String str2) {
        if ((!str.equals("en") && !str2.equals("en")) || str.equals(str2)) {
            throw new IllegalArgumentException();
        }
        String[] strArr = {str, str2};
        Arrays.sort(strArr);
        return String.format("%s_%s", strArr[0], strArr[1]);
    }

    static String[] zzd(String str) {
        if (str.matches("[a-z]{2,3}_[a-z]{2,3}")) {
            return str.split("_", -1);
        }
        throw new IllegalArgumentException(String.format("Model name expected to be matching %s", "[a-z]{2,3}_[a-z]{2,3}"));
    }
}
