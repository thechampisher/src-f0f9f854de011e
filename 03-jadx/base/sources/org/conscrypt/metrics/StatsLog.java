package org.conscrypt.metrics;

import org.conscrypt.CertBlocklistEntry;
import org.conscrypt.ct.LogStore;
import org.conscrypt.ct.PolicyCompliance;
import org.conscrypt.ct.VerificationResult;

/* JADX INFO: loaded from: classes9.dex */
public interface StatsLog {
    void countTlsHandshake(boolean z, String str, String str2, long j);

    void reportBlocklistHit(CertBlocklistEntry certBlocklistEntry);

    void reportCTVerificationResult(LogStore logStore, VerificationResult verificationResult, PolicyCompliance policyCompliance, CertificateTransparencyVerificationReason certificateTransparencyVerificationReason);

    void reportCertificationValidationFailure(CertificateValidationFailureReason certificateValidationFailureReason, int i);

    void reportTlsEchHandshake(TlsEncryptedClientHelloHandshake tlsEncryptedClientHelloHandshake);

    void updateCTLogListStatusChanged(LogStore logStore);
}
