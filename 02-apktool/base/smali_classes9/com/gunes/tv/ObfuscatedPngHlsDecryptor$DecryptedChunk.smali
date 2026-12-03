.class final Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;
.super Ljava/lang/Object;
.source "ObfuscatedPngHlsDecryptor.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DecryptedChunk"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u000b\u0008\u0002\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000bR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000b\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;",
        "",
        "seq",
        "",
        "payload",
        "",
        "payloadOffset",
        "payloadLength",
        "<init>",
        "(I[BII)V",
        "getSeq",
        "()I",
        "getPayload",
        "()[B",
        "getPayloadOffset",
        "getPayloadLength",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final payload:[B

.field private final payloadLength:I

.field private final payloadOffset:I

.field private final seq:I


# direct methods
.method public constructor <init>(I[BII)V
    .locals 1

    const-string v0, "payload"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput p1, p0, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;->seq:I

    .line 79
    iput-object p2, p0, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;->payload:[B

    .line 80
    iput p3, p0, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;->payloadOffset:I

    .line 81
    iput p4, p0, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;->payloadLength:I

    return-void
.end method


# virtual methods
.method public final getPayload()[B
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;->payload:[B

    return-object v0
.end method

.method public final getPayloadLength()I
    .locals 1

    .line 81
    iget v0, p0, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;->payloadLength:I

    return v0
.end method

.method public final getPayloadOffset()I
    .locals 1

    .line 80
    iget v0, p0, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;->payloadOffset:I

    return v0
.end method

.method public final getSeq()I
    .locals 1

    .line 78
    iget v0, p0, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor$DecryptedChunk;->seq:I

    return v0
.end method
