package com.google.android.gms.internal.ads;

import android.net.Uri;
import java.io.IOException;
import java.util.Collections;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzhi extends zzj {
    long zzb(zzhm zzhmVar) throws IOException;

    Uri zzc();

    void zzd() throws IOException;

    void zze(zzig zzigVar);

    default Map zzj() {
        return Collections.EMPTY_MAP;
    }
}
