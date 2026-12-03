package org.conscrypt.metrics;

/* JADX INFO: loaded from: classes9.dex */
public enum CertificateTransparencyVerificationReason {
    UNKNOWN(0),
    APP_OPT_IN(3),
    DOMAIN_OPT_IN(4),
    SDK_TARGET_DEFAULT_ENABLED(2),
    DRY_RUN(5);

    final int id;

    public int getId() {
        return this.id;
    }

    CertificateTransparencyVerificationReason(int i) {
        this.id = i;
    }
}
