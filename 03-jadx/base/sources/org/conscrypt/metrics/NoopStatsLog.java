package org.conscrypt.metrics;

import org.conscrypt.CertBlocklistEntry;
import org.conscrypt.ct.LogStore;
import org.conscrypt.ct.PolicyCompliance;
import org.conscrypt.ct.VerificationResult;

/* JADX INFO: loaded from: classes9.dex */
public class NoopStatsLog implements StatsLog {
    private static final StatsLog INSTANCE = new NoopStatsLog();

    @Override // org.conscrypt.metrics.StatsLog
    public void countTlsHandshake(boolean z, String str, String str2, long j) {
    }

    @Override // org.conscrypt.metrics.StatsLog
    public void reportBlocklistHit(CertBlocklistEntry certBlocklistEntry) {
    }

    @Override // org.conscrypt.metrics.StatsLog
    public void reportCTVerificationResult(LogStore logStore, VerificationResult verificationResult, PolicyCompliance policyCompliance, CertificateTransparencyVerificationReason certificateTransparencyVerificationReason) {
    }

    @Override // org.conscrypt.metrics.StatsLog
    public void reportCertificationValidationFailure(CertificateValidationFailureReason certificateValidationFailureReason, int i) {
    }

    @Override // org.conscrypt.metrics.StatsLog
    public void reportTlsEchHandshake(TlsEncryptedClientHelloHandshake tlsEncryptedClientHelloHandshake) {
    }

    @Override // org.conscrypt.metrics.StatsLog
    public void updateCTLogListStatusChanged(LogStore logStore) {
    }

    public static StatsLog getInstance() {
        return INSTANCE;
    }
}
