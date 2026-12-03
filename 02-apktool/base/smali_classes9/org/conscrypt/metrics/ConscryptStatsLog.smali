.class public final Lorg/conscrypt/metrics/ConscryptStatsLog;
.super Ljava/lang/Object;
.source "ConscryptStatsLog.java"


# static fields
.field public static final CERTIFICATE_BLOCKLIST_BLOCK_REPORTED:I = 0x477

.field public static final CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_SHA1_BUILT_IN:I = 0x2

.field public static final CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_SHA1_FILE:I = 0x3

.field public static final CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_SHA1_TEST:I = 0x1

.field public static final CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_SHA256_BUILT_IN:I = 0x5

.field public static final CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_SHA256_FILE:I = 0x6

.field public static final CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_SHA256_TEST:I = 0x4

.field public static final CERTIFICATE_BLOCKLIST_BLOCK_REPORTED__SOURCE__BLOCKLIST_SOURCE_UNKNOWN:I = 0x0

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED:I = 0x3a6

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__LOADED_COMPAT_VERSION__COMPAT_VERSION_UNKNOWN:I = 0x0

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__LOADED_COMPAT_VERSION__COMPAT_VERSION_V1:I = 0x1

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__LOADED_COMPAT_VERSION__COMPAT_VERSION_V2:I = 0x2

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__LOADED_COMPAT_VERSION__COMPAT_VERSION_V3:I = 0x3

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__MIN_COMPAT_VERSION__COMPAT_VERSION_UNKNOWN:I = 0x0

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__MIN_COMPAT_VERSION__COMPAT_VERSION_V1:I = 0x1

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__MIN_COMPAT_VERSION__COMPAT_VERSION_V2:I = 0x2

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__MIN_COMPAT_VERSION__COMPAT_VERSION_V3:I = 0x3

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__STATUS__STATUS_EXPIRED:I = 0x4

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__STATUS__STATUS_NOT_FOUND:I = 0x2

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__STATUS__STATUS_PARSING_FAILED:I = 0x3

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__STATUS__STATUS_SUCCESS:I = 0x1

.field public static final CERTIFICATE_TRANSPARENCY_LOG_LIST_STATE_CHANGED__STATUS__STATUS_UNKNOWN:I = 0x0

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED:I = 0x3dd

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__POLICY_COMPATIBILITY_VERSION__COMPAT_VERSION_UNKNOWN:I = 0x0

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__POLICY_COMPATIBILITY_VERSION__COMPAT_VERSION_V1:I = 0x1

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__POLICY_COMPATIBILITY_VERSION__COMPAT_VERSION_V2:I = 0x2

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__POLICY_COMPATIBILITY_VERSION__COMPAT_VERSION_V3:I = 0x3

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__REASON__REASON_DEVICE_WIDE_ENABLED:I = 0x1

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__REASON__REASON_DRY_RUN:I = 0x5

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__REASON__REASON_NSCONFIG_APP_OPT_IN:I = 0x3

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__REASON__REASON_NSCONFIG_DOMAIN_OPT_IN:I = 0x4

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__REASON__REASON_SDK_TARGET_DEFAULT_ENABLED:I = 0x2

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__REASON__REASON_UNKNOWN:I = 0x0

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_FAILURE_NO_SCTS_FOUND:I = 0x3

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_FAILURE_SCTS_NOT_COMPLIANT:I = 0x4

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_FAIL_OPEN_LOG_LIST_DATE_EXPIRED:I = 0x8

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_FAIL_OPEN_LOG_LIST_DATE_INVALID:I = 0x7

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_FAIL_OPEN_LOG_LIST_NOT_COMPLIANT:I = 0x6

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_FAIL_OPEN_NO_LOG_LIST_AVAILABLE:I = 0x5

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_GENERIC_FAILURE:I = 0x2

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_SUCCESS:I = 0x1

.field public static final CERTIFICATE_TRANSPARENCY_VERIFICATION_REPORTED__RESULT__RESULT_UNKNOWN:I = 0x0

.field public static final CERTIFICATE_VALIDATION_FAILURE_REPORTED:I = 0x52e

.field public static final CERTIFICATE_VALIDATION_FAILURE_REPORTED__REASON__CERTIFICATE_VALIDATION_FAILURE_REASON_NO_TRUST_ANCHOR:I = 0x1

.field public static final CERTIFICATE_VALIDATION_FAILURE_REPORTED__REASON__CERTIFICATE_VALIDATION_FAILURE_REASON_UNKNOWN:I = 0x0

.field public static final CONSCRYPT_SERVICE_USED:I = 0x3c5

.field public static final CONSCRYPT_SERVICE_USED__ALGORITHM__CIPHER:I = 0x1

.field public static final CONSCRYPT_SERVICE_USED__ALGORITHM__SIGNATURE:I = 0x2

.field public static final CONSCRYPT_SERVICE_USED__ALGORITHM__UNKNOWN_ALGORITHM:I = 0x0

.field public static final CONSCRYPT_SERVICE_USED__CIPHER__AES:I = 0x1

.field public static final CONSCRYPT_SERVICE_USED__CIPHER__ARC4:I = 0x8

.field public static final CONSCRYPT_SERVICE_USED__CIPHER__BLOWFISH:I = 0x5

.field public static final CONSCRYPT_SERVICE_USED__CIPHER__CHACHA20:I = 0x6

.field public static final CONSCRYPT_SERVICE_USED__CIPHER__DES:I = 0x2

.field public static final CONSCRYPT_SERVICE_USED__CIPHER__DESEDE:I = 0x3

.field public static final CONSCRYPT_SERVICE_USED__CIPHER__DSA:I = 0x4

.field public static final CONSCRYPT_SERVICE_USED__CIPHER__RSA:I = 0x7

.field public static final CONSCRYPT_SERVICE_USED__CIPHER__UNKNOWN_CIPHER:I = 0x0

.field public static final CONSCRYPT_SERVICE_USED__MODE__CBC:I = 0x1

.field public static final CONSCRYPT_SERVICE_USED__MODE__CFB:I = 0x4

.field public static final CONSCRYPT_SERVICE_USED__MODE__CTR:I = 0x2

.field public static final CONSCRYPT_SERVICE_USED__MODE__CTS:I = 0x5

.field public static final CONSCRYPT_SERVICE_USED__MODE__ECB:I = 0x3

.field public static final CONSCRYPT_SERVICE_USED__MODE__GCM:I = 0x6

.field public static final CONSCRYPT_SERVICE_USED__MODE__GCM_SIV:I = 0x7

.field public static final CONSCRYPT_SERVICE_USED__MODE__NO_MODE:I = 0x0

.field public static final CONSCRYPT_SERVICE_USED__MODE__OFB:I = 0x8

.field public static final CONSCRYPT_SERVICE_USED__MODE__POLY1305:I = 0x9

.field public static final CONSCRYPT_SERVICE_USED__PADDING__ISO10126:I = 0x8

.field public static final CONSCRYPT_SERVICE_USED__PADDING__NO_PADDING:I = 0x0

.field public static final CONSCRYPT_SERVICE_USED__PADDING__OAEP_SHA1:I = 0x5

.field public static final CONSCRYPT_SERVICE_USED__PADDING__OAEP_SHA224:I = 0x4

.field public static final CONSCRYPT_SERVICE_USED__PADDING__OAEP_SHA256:I = 0x3

.field public static final CONSCRYPT_SERVICE_USED__PADDING__OAEP_SHA384:I = 0x2

.field public static final CONSCRYPT_SERVICE_USED__PADDING__OAEP_SHA512:I = 0x1

.field public static final CONSCRYPT_SERVICE_USED__PADDING__PKCS1:I = 0x6

.field public static final CONSCRYPT_SERVICE_USED__PADDING__PKCS5:I = 0x7

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED:I = 0x52f

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__FAILURE_REASON__ECH_FAILURE_REASON_INCONSISTENT_NEGOTIATION:I = 0x3

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__FAILURE_REASON__ECH_FAILURE_REASON_INVALID_CONFIG:I = 0x2

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__FAILURE_REASON__ECH_FAILURE_REASON_NO_RETRY_CONFIGS:I = 0x4

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__FAILURE_REASON__ECH_FAILURE_REASON_SERVER_REJECTION:I = 0x1

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__FAILURE_REASON__ECH_FAILURE_REASON_UNKNOWN:I = 0x0

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__RESULT__ECH_RESULT_FAILURE:I = 0x3

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__RESULT__ECH_RESULT_SKIPPED:I = 0x4

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__RESULT__ECH_RESULT_SUCCESS:I = 0x1

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__RESULT__ECH_RESULT_SUCCESS_GREASE:I = 0x2

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__RESULT__ECH_RESULT_UNKNOWN:I = 0x0

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__SKIP_REASON__ECH_SKIP_REASON_NO_CONFIG:I = 0x4

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__SKIP_REASON__ECH_SKIP_REASON_NSC_APP_OPT_OUT:I = 0x2

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__SKIP_REASON__ECH_SKIP_REASON_NSC_DOMAIN_OPT_OUT:I = 0x3

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__SKIP_REASON__ECH_SKIP_REASON_SDK_TARGET:I = 0x1

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__SKIP_REASON__ECH_SKIP_REASON_SERVER_SNI_MISMATCH:I = 0x5

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__SKIP_REASON__ECH_SKIP_REASON_UNKNOWN:I = 0x0

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__SKIP_REASON__ECH_SKIP_REASON_UNSUPPORTED_TLS_VERSION:I = 0x6

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__USAGE_REASON__ECH_REASON_DEFAULT:I = 0x1

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__USAGE_REASON__ECH_REASON_NSC_APP_OPT_IN:I = 0x3

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__USAGE_REASON__ECH_REASON_NSC_DOMAIN_OPT_IN:I = 0x4

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__USAGE_REASON__ECH_REASON_SDK_TARGET:I = 0x2

.field public static final TLS_ENCRYPTED_CLIENT_HELLO_HANDSHAKE_REPORTED__USAGE_REASON__ECH_REASON_UNKNOWN:I = 0x0

.field public static final TLS_HANDSHAKE_REPORTED:I = 0x13d

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_AES_128_GCM_SHA256:I = 0x1301

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_AES_256_GCM_SHA384:I = 0x1302

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_CHACHA20_POLY1305_SHA256:I = 0x1303

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_CIPHER_FAILED:I = 0xffff

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA:I = 0xc009

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256:I = 0xc02b

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA:I = 0xc00a

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384:I = 0xc02c

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256:I = 0xcca9

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_PSK_WITH_AES_128_CBC_SHA:I = 0xc035

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_PSK_WITH_AES_256_CBC_SHA:I = 0xc036

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_PSK_WITH_CHACHA20_POLY1305_SHA256:I = 0xccac

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA:I = 0xc013

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256:I = 0xc02f

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA:I = 0xc014

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384:I = 0xc030

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256:I = 0xcca8

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA:I = 0x8c

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_256_CBC_SHA:I = 0x8d

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_3DES_EDE_CBC_SHA:I = 0xa

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_AES_128_CBC_SHA:I = 0x2f

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_AES_128_GCM_SHA256:I = 0x9c

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_AES_256_CBC_SHA:I = 0x35

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_AES_256_GCM_SHA384:I = 0x9d

.field public static final TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__UNKNOWN_CIPHER_SUITE:I = 0x0

.field public static final TLS_HANDSHAKE_REPORTED__PROTOCOL__SSL_V3:I = 0x1

.field public static final TLS_HANDSHAKE_REPORTED__PROTOCOL__TLS_PROTO_FAILED:I = 0xffff

.field public static final TLS_HANDSHAKE_REPORTED__PROTOCOL__TLS_V1:I = 0x2

.field public static final TLS_HANDSHAKE_REPORTED__PROTOCOL__TLS_V1_1:I = 0x3

.field public static final TLS_HANDSHAKE_REPORTED__PROTOCOL__TLS_V1_2:I = 0x4

.field public static final TLS_HANDSHAKE_REPORTED__PROTOCOL__TLS_V1_3:I = 0x5

.field public static final TLS_HANDSHAKE_REPORTED__PROTOCOL__UNKNOWN_PROTO:I = 0x0

.field public static final TLS_HANDSHAKE_REPORTED__SOURCE__SOURCE_GMS:I = 0x2

.field public static final TLS_HANDSHAKE_REPORTED__SOURCE__SOURCE_MAINLINE:I = 0x1

.field public static final TLS_HANDSHAKE_REPORTED__SOURCE__SOURCE_UNBUNDLED:I = 0x3

.field public static final TLS_HANDSHAKE_REPORTED__SOURCE__SOURCE_UNKNOWN:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static write(IIII)V
    .locals 1

    .line 299
    invoke-static {}, Lorg/conscrypt/metrics/ReflexiveStatsEvent;->newBuilder()Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    move-result-object v0

    .line 300
    invoke-virtual {v0, p0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->setAtomId(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 301
    invoke-virtual {v0, p1}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 302
    invoke-virtual {v0, p2}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 303
    invoke-virtual {v0, p3}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 305
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->usePooledBuffer()V

    .line 306
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->build()Lorg/conscrypt/metrics/ReflexiveStatsEvent;

    move-result-object p0

    invoke-static {p0}, Lorg/conscrypt/metrics/ReflexiveStatsLog;->write(Lorg/conscrypt/metrics/ReflexiveStatsEvent;)V

    return-void
.end method

.method public static write(IIIII)V
    .locals 1

    .line 274
    invoke-static {}, Lorg/conscrypt/metrics/ReflexiveStatsEvent;->newBuilder()Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    move-result-object v0

    .line 275
    invoke-virtual {v0, p0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->setAtomId(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 276
    invoke-virtual {v0, p1}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 277
    invoke-virtual {v0, p2}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 278
    invoke-virtual {v0, p3}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 279
    invoke-virtual {v0, p4}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 281
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->usePooledBuffer()V

    .line 282
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->build()Lorg/conscrypt/metrics/ReflexiveStatsEvent;

    move-result-object p0

    invoke-static {p0}, Lorg/conscrypt/metrics/ReflexiveStatsLog;->write(Lorg/conscrypt/metrics/ReflexiveStatsEvent;)V

    return-void
.end method

.method public static write(IIIIII)V
    .locals 1

    .line 286
    invoke-static {}, Lorg/conscrypt/metrics/ReflexiveStatsEvent;->newBuilder()Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    move-result-object v0

    .line 287
    invoke-virtual {v0, p0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->setAtomId(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 288
    invoke-virtual {v0, p1}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 289
    invoke-virtual {v0, p2}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 290
    invoke-virtual {v0, p3}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 291
    invoke-virtual {v0, p4}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 292
    invoke-virtual {v0, p5}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 294
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->usePooledBuffer()V

    .line 295
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->build()Lorg/conscrypt/metrics/ReflexiveStatsEvent;

    move-result-object p0

    invoke-static {p0}, Lorg/conscrypt/metrics/ReflexiveStatsLog;->write(Lorg/conscrypt/metrics/ReflexiveStatsEvent;)V

    return-void
.end method

.method public static write(IIIIIII)V
    .locals 1

    .line 310
    invoke-static {}, Lorg/conscrypt/metrics/ReflexiveStatsEvent;->newBuilder()Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    move-result-object v0

    .line 311
    invoke-virtual {v0, p0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->setAtomId(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 312
    invoke-virtual {v0, p1}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 313
    invoke-virtual {v0, p2}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 314
    invoke-virtual {v0, p3}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 315
    invoke-virtual {v0, p4}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 316
    invoke-virtual {v0, p5}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 317
    invoke-virtual {v0, p6}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 319
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->usePooledBuffer()V

    .line 320
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->build()Lorg/conscrypt/metrics/ReflexiveStatsEvent;

    move-result-object p0

    invoke-static {p0}, Lorg/conscrypt/metrics/ReflexiveStatsLog;->write(Lorg/conscrypt/metrics/ReflexiveStatsEvent;)V

    return-void
.end method

.method public static write(IIIIIIIIIIJ)V
    .locals 1

    .line 325
    invoke-static {}, Lorg/conscrypt/metrics/ReflexiveStatsEvent;->newBuilder()Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    move-result-object v0

    .line 326
    invoke-virtual {v0, p0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->setAtomId(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 327
    invoke-virtual {v0, p1}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 328
    invoke-virtual {v0, p2}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 329
    invoke-virtual {v0, p3}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 330
    invoke-virtual {v0, p4}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 331
    invoke-virtual {v0, p5}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 332
    invoke-virtual {v0, p6}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 333
    invoke-virtual {v0, p7}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 334
    invoke-virtual {v0, p8}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 335
    invoke-virtual {v0, p9}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 336
    invoke-virtual {v0, p10, p11}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeLong(J)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 338
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->usePooledBuffer()V

    .line 339
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->build()Lorg/conscrypt/metrics/ReflexiveStatsEvent;

    move-result-object p0

    invoke-static {p0}, Lorg/conscrypt/metrics/ReflexiveStatsLog;->write(Lorg/conscrypt/metrics/ReflexiveStatsEvent;)V

    return-void
.end method

.method public static write(IZIIII[I)V
    .locals 1

    .line 260
    invoke-static {}, Lorg/conscrypt/metrics/ReflexiveStatsEvent;->newBuilder()Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    move-result-object v0

    .line 261
    invoke-virtual {v0, p0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->setAtomId(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 262
    invoke-virtual {v0, p1}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeBoolean(Z)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 263
    invoke-virtual {v0, p2}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 264
    invoke-virtual {v0, p3}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 265
    invoke-virtual {v0, p4}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 266
    invoke-virtual {v0, p5}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    if-nez p6, :cond_0

    const/4 p0, 0x0

    .line 267
    new-array p6, p0, [I

    :cond_0
    invoke-virtual {v0, p6}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeIntArray([I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 269
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->usePooledBuffer()V

    .line 270
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->build()Lorg/conscrypt/metrics/ReflexiveStatsEvent;

    move-result-object p0

    invoke-static {p0}, Lorg/conscrypt/metrics/ReflexiveStatsLog;->write(Lorg/conscrypt/metrics/ReflexiveStatsEvent;)V

    return-void
.end method
