package org.conscrypt;

import org.conscrypt.metrics.CertificateTransparencyVerificationReason;

/* JADX INFO: loaded from: classes9.dex */
public class ConscryptNetworkSecurityPolicy implements NetworkSecurityPolicy {
    @Override // org.conscrypt.NetworkSecurityPolicy
    public boolean isCertificateTransparencyVerificationRequired(String str) {
        return false;
    }

    public static ConscryptNetworkSecurityPolicy getDefault() {
        return new ConscryptNetworkSecurityPolicy();
    }

    @Override // org.conscrypt.NetworkSecurityPolicy
    public CertificateTransparencyVerificationReason getCertificateTransparencyVerificationReason(String str) {
        return CertificateTransparencyVerificationReason.UNKNOWN;
    }

    @Override // org.conscrypt.NetworkSecurityPolicy
    public DomainEncryptionMode getDomainEncryptionMode(String str) {
        return DomainEncryptionMode.UNKNOWN;
    }
}
