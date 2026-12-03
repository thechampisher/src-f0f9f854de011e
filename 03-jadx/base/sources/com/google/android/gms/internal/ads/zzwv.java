package com.google.android.gms.internal.ads;

import android.os.Handler;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzwv {
    default void zzA(zzak zzakVar) {
    }

    void zzD(zzwr zzwrVar);

    zzwr zzG(zzwt zzwtVar, zzaaw zzaawVar, long j);

    default zzbf zzH() {
        return null;
    }

    default boolean zzI() {
        return true;
    }

    zzak zzJ();

    void zzl(Handler handler, zzxe zzxeVar);

    void zzm(zzxe zzxeVar);

    void zzn(Handler handler, zzts zztsVar);

    void zzo(zzts zztsVar);

    void zzp(zzwu zzwuVar, zzig zzigVar, zzpy zzpyVar);

    void zzq(zzwu zzwuVar);

    void zzr(zzwu zzwuVar);

    void zzs(zzwu zzwuVar);

    void zzt() throws IOException;
}
