package org.conscrypt;

import org.conscrypt.metrics.CertificateTransparencyVerificationReason;

/* JADX INFO: loaded from: classes9.dex */
public interface NetworkSecurityPolicy {
    CertificateTransparencyVerificationReason getCertificateTransparencyVerificationReason(String str);

    DomainEncryptionMode getDomainEncryptionMode(String str);

    boolean isCertificateTransparencyVerificationRequired(String str);
}
