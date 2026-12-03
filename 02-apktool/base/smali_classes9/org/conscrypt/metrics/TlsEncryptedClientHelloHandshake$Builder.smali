.class public final Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;
.super Ljava/lang/Object;
.source "TlsEncryptedClientHelloHandshake.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private failureReason:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

.field private handshakeDurationMillis:I

.field private handshakeSuccess:Z

.field private hostname:Ljava/lang/String;

.field private opts:Lorg/conscrypt/EchOptions;

.field private policy:Lorg/conscrypt/NetworkSecurityPolicy;

.field private result:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

.field private retryConfigs:[B


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    iput-object v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->result:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    .line 143
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    iput-object v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->failureReason:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    return-void
.end method

.method private calculateResult()Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;
    .locals 2

    .line 194
    iget-boolean v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->handshakeSuccess:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->failureReason:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    sget-object v1, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 198
    :cond_0
    invoke-direct {p0}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->calculateSkipReason()Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    move-result-object v0

    sget-object v1, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    if-eq v0, v1, :cond_2

    .line 199
    iget-object v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->opts:Lorg/conscrypt/EchOptions;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/conscrypt/EchOptions;->isGreaseEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 200
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->SUCCESS_WITH_GREASE:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    return-object v0

    :cond_1
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->SKIPPED:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    return-object v0

    .line 203
    :cond_2
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->SUCCESS:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    return-object v0

    .line 195
    :cond_3
    :goto_0
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->FAILURE:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    return-object v0
.end method

.method private calculateSkipReason()Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;
    .locals 2

    .line 228
    iget-object v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->policy:Lorg/conscrypt/NetworkSecurityPolicy;

    if-nez v0, :cond_0

    .line 231
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    return-object v0

    .line 234
    :cond_0
    iget-object v1, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->opts:Lorg/conscrypt/EchOptions;

    if-nez v1, :cond_2

    .line 235
    const-string v1, ""

    invoke-interface {v0, v1}, Lorg/conscrypt/NetworkSecurityPolicy;->getDomainEncryptionMode(Ljava/lang/String;)Lorg/conscrypt/DomainEncryptionMode;

    move-result-object v0

    sget-object v1, Lorg/conscrypt/DomainEncryptionMode;->DISABLED:Lorg/conscrypt/DomainEncryptionMode;

    if-ne v0, v1, :cond_1

    .line 236
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->NSC_APP_OPT_OUT:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    return-object v0

    .line 237
    :cond_1
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->NSC_DOMAIN_OPT_OUT:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    return-object v0

    .line 240
    :cond_2
    invoke-virtual {v1}, Lorg/conscrypt/EchOptions;->getConfigList()[B

    move-result-object v0

    if-nez v0, :cond_3

    .line 241
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->NO_CONFIG:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    return-object v0

    .line 244
    :cond_3
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    return-object v0
.end method

.method private calculateUsageReason()Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;
    .locals 3

    .line 207
    iget-object v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->policy:Lorg/conscrypt/NetworkSecurityPolicy;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->opts:Lorg/conscrypt/EchOptions;

    if-nez v1, :cond_0

    goto :goto_1

    .line 214
    :cond_0
    const-string v1, ""

    invoke-interface {v0, v1}, Lorg/conscrypt/NetworkSecurityPolicy;->getDomainEncryptionMode(Ljava/lang/String;)Lorg/conscrypt/DomainEncryptionMode;

    move-result-object v0

    sget-object v2, Lorg/conscrypt/DomainEncryptionMode;->OPPORTUNISTIC:Lorg/conscrypt/DomainEncryptionMode;

    if-eq v0, v2, :cond_3

    iget-object v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->policy:Lorg/conscrypt/NetworkSecurityPolicy;

    iget-object v2, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->hostname:Ljava/lang/String;

    .line 215
    invoke-interface {v0, v2}, Lorg/conscrypt/NetworkSecurityPolicy;->getDomainEncryptionMode(Ljava/lang/String;)Lorg/conscrypt/DomainEncryptionMode;

    move-result-object v0

    sget-object v2, Lorg/conscrypt/DomainEncryptionMode;->OPPORTUNISTIC:Lorg/conscrypt/DomainEncryptionMode;

    if-eq v0, v2, :cond_3

    iget-object v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->policy:Lorg/conscrypt/NetworkSecurityPolicy;

    .line 216
    invoke-interface {v0, v1}, Lorg/conscrypt/NetworkSecurityPolicy;->getDomainEncryptionMode(Ljava/lang/String;)Lorg/conscrypt/DomainEncryptionMode;

    move-result-object v0

    sget-object v2, Lorg/conscrypt/DomainEncryptionMode;->ENABLED:Lorg/conscrypt/DomainEncryptionMode;

    if-eq v0, v2, :cond_3

    iget-object v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->policy:Lorg/conscrypt/NetworkSecurityPolicy;

    iget-object v2, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->hostname:Ljava/lang/String;

    .line 217
    invoke-interface {v0, v2}, Lorg/conscrypt/NetworkSecurityPolicy;->getDomainEncryptionMode(Ljava/lang/String;)Lorg/conscrypt/DomainEncryptionMode;

    move-result-object v0

    sget-object v2, Lorg/conscrypt/DomainEncryptionMode;->ENABLED:Lorg/conscrypt/DomainEncryptionMode;

    if-ne v0, v2, :cond_1

    goto :goto_0

    .line 222
    :cond_1
    iget-object v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->policy:Lorg/conscrypt/NetworkSecurityPolicy;

    invoke-interface {v0, v1}, Lorg/conscrypt/NetworkSecurityPolicy;->getDomainEncryptionMode(Ljava/lang/String;)Lorg/conscrypt/DomainEncryptionMode;

    move-result-object v0

    sget-object v1, Lorg/conscrypt/DomainEncryptionMode;->REQUIRED:Lorg/conscrypt/DomainEncryptionMode;

    if-ne v0, v1, :cond_2

    .line 223
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->NSC_APP_OPT_IN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    return-object v0

    .line 224
    :cond_2
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->NSC_DOMAIN_OPT_IN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    return-object v0

    .line 219
    :cond_3
    :goto_0
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->DEFAULT:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    return-object v0

    .line 211
    :cond_4
    :goto_1
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    return-object v0
.end method


# virtual methods
.method public build()Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;
    .locals 7

    .line 248
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;

    .line 249
    invoke-direct {p0}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->calculateResult()Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    move-result-object v1

    invoke-direct {p0}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->calculateUsageReason()Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    move-result-object v2

    invoke-direct {p0}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->calculateSkipReason()Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    move-result-object v3

    iget-object v4, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->failureReason:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    iget v5, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->handshakeDurationMillis:I

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;-><init>(Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;ILorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$1;)V

    return-object v0
.end method

.method public setEchOptions(Lorg/conscrypt/EchOptions;)Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;
    .locals 0

    .line 154
    iput-object p1, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->opts:Lorg/conscrypt/EchOptions;

    return-object p0
.end method

.method public setFailureReason(Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;)Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;
    .locals 0

    .line 159
    iput-object p1, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->failureReason:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    return-object p0
.end method

.method public setHandshakeDurationMillis(I)Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;
    .locals 0

    .line 184
    iput p1, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->handshakeDurationMillis:I

    return-object p0
.end method

.method public setHandshakeSuccess(Z)Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;
    .locals 0

    .line 189
    iput-boolean p1, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->handshakeSuccess:Z

    return-object p0
.end method

.method public setHostname(Ljava/lang/String;)Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;
    .locals 0

    .line 169
    iput-object p1, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->hostname:Ljava/lang/String;

    return-object p0
.end method

.method public setPolicy(Lorg/conscrypt/NetworkSecurityPolicy;)Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;
    .locals 0

    .line 164
    iput-object p1, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->policy:Lorg/conscrypt/NetworkSecurityPolicy;

    return-object p0
.end method

.method public setRetryConfigs([B)Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;
    .locals 0

    .line 174
    iput-object p1, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->retryConfigs:[B

    if-eqz p1, :cond_1

    .line 176
    array-length p1, p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 178
    :cond_0
    sget-object p1, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->SERVER_REJECTION:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    goto :goto_1

    .line 177
    :cond_1
    :goto_0
    sget-object p1, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->NO_RETRY_CONFIG:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    .line 178
    :goto_1
    iput-object p1, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Builder;->failureReason:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    return-object p0
.end method
