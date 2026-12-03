package com.google.android.gms.internal.ads;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.concurrent.CountDownLatch;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzayx implements Runnable {
    private zzayx() {
        throw null;
    }

    /* synthetic */ zzayx(byte[] bArr) {
    }

    @Override // java.lang.Runnable
    public final void run() {
        CountDownLatch countDownLatch;
        try {
            zzayy.zzd = MessageDigest.getInstance("MD5");
            countDownLatch = zzayy.zzb;
        } catch (NoSuchAlgorithmException unused) {
            countDownLatch = zzayy.zzb;
        } catch (Throwable th) {
            zzayy.zzb.countDown();
            throw th;
        }
        countDownLatch.countDown();
    }
}
