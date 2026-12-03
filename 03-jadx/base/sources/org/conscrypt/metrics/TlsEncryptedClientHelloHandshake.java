package org.conscrypt.metrics;

import org.conscrypt.DomainEncryptionMode;
import org.conscrypt.EchOptions;
import org.conscrypt.NetworkSecurityPolicy;

/* JADX INFO: loaded from: classes9.dex */
public class TlsEncryptedClientHelloHandshake {
    private final FailureReason failureReason;
    private final int handshakeDurationMillis;
    private final Result result;
    private final SkipReason skipReason;
    private final UsageReason usageReason;

    enum Result {
        UNKNOWN(0),
        SUCCESS(1),
        SUCCESS_WITH_GREASE(2),
        FAILURE(3),
        SKIPPED(4);

        private final int metricsValue;

        public int getMetricsValue() {
            return this.metricsValue;
        }

        Result(int i) {
            this.metricsValue = i;
        }
    }

    enum UsageReason {
        UNKNOWN(0),
        DEFAULT(1),
        SDK_TARGET(2),
        NSC_APP_OPT_IN(3),
        NSC_DOMAIN_OPT_IN(4);

        private final int metricsValue;

        public int getMetricsValue() {
            return this.metricsValue;
        }

        UsageReason(int i) {
            this.metricsValue = i;
        }
    }

    enum SkipReason {
        UNKNOWN(0),
        SDK_TARGET(1),
        NSC_APP_OPT_OUT(2),
        NSC_DOMAIN_OPT_OUT(3),
        NO_CONFIG(4),
        SERVER_SNI_MISMATCH(5),
        UNSUPPORTED_TLS_VERSION(6);

        private final int metricsValue;

        public int getMetricsValue() {
            return this.metricsValue;
        }

        SkipReason(int i) {
            this.metricsValue = i;
        }
    }

    public enum FailureReason {
        UNKNOWN(0),
        SERVER_REJECTION(1),
        INVALID_CONFIG(2),
        INCONSISTENT_NEGOTIATION(3),
        NO_RETRY_CONFIG(4);

        private final int metricsValue;

        public int getMetricsValue() {
            return this.metricsValue;
        }

        FailureReason(int i) {
            this.metricsValue = i;
        }
    }

    private TlsEncryptedClientHelloHandshake(Result result, UsageReason usageReason, SkipReason skipReason, FailureReason failureReason, int i) {
        this.result = result;
        this.usageReason = usageReason;
        this.skipReason = skipReason;
        this.failureReason = failureReason;
        this.handshakeDurationMillis = i;
    }

    public static final class Builder {
        private int handshakeDurationMillis;
        private boolean handshakeSuccess;
        private String hostname;
        private EchOptions opts;
        private NetworkSecurityPolicy policy;
        private byte[] retryConfigs;
        private Result result = Result.UNKNOWN;
        private FailureReason failureReason = FailureReason.UNKNOWN;

        public Builder setEchOptions(EchOptions echOptions) {
            this.opts = echOptions;
            return this;
        }

        public Builder setFailureReason(FailureReason failureReason) {
            this.failureReason = failureReason;
            return this;
        }

        public Builder setPolicy(NetworkSecurityPolicy networkSecurityPolicy) {
            this.policy = networkSecurityPolicy;
            return this;
        }

        public Builder setHostname(String str) {
            this.hostname = str;
            return this;
        }

        public Builder setRetryConfigs(byte[] bArr) {
            FailureReason failureReason;
            this.retryConfigs = bArr;
            if (bArr == null || bArr.length == 0) {
                failureReason = FailureReason.NO_RETRY_CONFIG;
            } else {
                failureReason = FailureReason.SERVER_REJECTION;
            }
            this.failureReason = failureReason;
            return this;
        }

        public Builder setHandshakeDurationMillis(int i) {
            this.handshakeDurationMillis = i;
            return this;
        }

        public Builder setHandshakeSuccess(boolean z) {
            this.handshakeSuccess = z;
            return this;
        }

        private Result calculateResult() {
            if (!this.handshakeSuccess || this.failureReason != FailureReason.UNKNOWN) {
                return Result.FAILURE;
            }
            if (calculateSkipReason() != SkipReason.UNKNOWN) {
                EchOptions echOptions = this.opts;
                return (echOptions == null || !echOptions.isGreaseEnabled()) ? Result.SKIPPED : Result.SUCCESS_WITH_GREASE;
            }
            return Result.SUCCESS;
        }

        private UsageReason calculateUsageReason() {
            NetworkSecurityPolicy networkSecurityPolicy = this.policy;
            if (networkSecurityPolicy == null || this.opts == null) {
                return UsageReason.UNKNOWN;
            }
            if (networkSecurityPolicy.getDomainEncryptionMode("") != DomainEncryptionMode.OPPORTUNISTIC && this.policy.getDomainEncryptionMode(this.hostname) != DomainEncryptionMode.OPPORTUNISTIC && this.policy.getDomainEncryptionMode("") != DomainEncryptionMode.ENABLED && this.policy.getDomainEncryptionMode(this.hostname) != DomainEncryptionMode.ENABLED) {
                if (this.policy.getDomainEncryptionMode("") == DomainEncryptionMode.REQUIRED) {
                    return UsageReason.NSC_APP_OPT_IN;
                }
                return UsageReason.NSC_DOMAIN_OPT_IN;
            }
            return UsageReason.DEFAULT;
        }

        private SkipReason calculateSkipReason() {
            NetworkSecurityPolicy networkSecurityPolicy = this.policy;
            if (networkSecurityPolicy == null) {
                return SkipReason.UNKNOWN;
            }
            EchOptions echOptions = this.opts;
            if (echOptions == null) {
                if (networkSecurityPolicy.getDomainEncryptionMode("") == DomainEncryptionMode.DISABLED) {
                    return SkipReason.NSC_APP_OPT_OUT;
                }
                return SkipReason.NSC_DOMAIN_OPT_OUT;
            }
            if (echOptions.getConfigList() == null) {
                return SkipReason.NO_CONFIG;
            }
            return SkipReason.UNKNOWN;
        }

        public TlsEncryptedClientHelloHandshake build() {
            return new TlsEncryptedClientHelloHandshake(calculateResult(), calculateUsageReason(), calculateSkipReason(), this.failureReason, this.handshakeDurationMillis);
        }
    }

    public Result getResult() {
        return this.result;
    }

    public UsageReason getUsageReason() {
        return this.usageReason;
    }

    public SkipReason getSkipReason() {
        return this.skipReason;
    }

    public FailureReason getFailureReason() {
        return this.failureReason;
    }

    public int getHandshakeDurationMillis() {
        return this.handshakeDurationMillis;
    }

    public boolean shouldReportEchHandshake() {
        return (this.result == Result.SKIPPED && this.skipReason == SkipReason.NO_CONFIG) ? false : true;
    }
}
