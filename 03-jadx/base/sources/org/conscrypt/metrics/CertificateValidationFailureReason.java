package org.conscrypt.metrics;

/* JADX INFO: loaded from: classes9.dex */
public enum CertificateValidationFailureReason {
    UNKNOWN(0),
    NO_TRUST_ANCHOR(1);

    final int id;

    public int getId() {
        return this.id;
    }

    CertificateValidationFailureReason(int i) {
        this.id = i;
    }
}
