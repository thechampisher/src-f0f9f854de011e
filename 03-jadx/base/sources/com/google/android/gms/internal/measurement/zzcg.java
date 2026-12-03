package com.google.android.gms.internal.measurement;

import android.os.Build;
import androidx.compose.runtime.composer.linkbuffer.GroupFlagsKt;

/* JADX INFO: compiled from: com.google.android.gms:play-services-measurement@@23.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcg {
    public static final int zza;

    static {
        zza = Build.VERSION.SDK_INT >= 31 ? GroupFlagsKt.HasAuxSlotFlag : 0;
    }
}
