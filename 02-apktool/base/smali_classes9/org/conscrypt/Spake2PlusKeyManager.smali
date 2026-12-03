.class public Lorg/conscrypt/Spake2PlusKeyManager;
.super Ljava/lang/Object;
.source "Spake2PlusKeyManager.java"

# interfaces
.implements Ljavax/net/ssl/KeyManager;


# instance fields
.field private final context:[B

.field private final handshakeLimit:I

.field private final idProver:[B

.field private final idVerifier:[B

.field private final isClient:Z

.field private final password:[B


# direct methods
.method constructor <init>([B[B[B[BZI)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 39
    new-array p1, v0, [B

    :cond_0
    iput-object p1, p0, Lorg/conscrypt/Spake2PlusKeyManager;->context:[B

    .line 40
    iput-object p2, p0, Lorg/conscrypt/Spake2PlusKeyManager;->password:[B

    if-nez p3, :cond_1

    .line 41
    new-array p3, v0, [B

    :cond_1
    iput-object p3, p0, Lorg/conscrypt/Spake2PlusKeyManager;->idProver:[B

    if-nez p4, :cond_2

    .line 42
    new-array p4, v0, [B

    :cond_2
    iput-object p4, p0, Lorg/conscrypt/Spake2PlusKeyManager;->idVerifier:[B

    .line 43
    iput-boolean p5, p0, Lorg/conscrypt/Spake2PlusKeyManager;->isClient:Z

    .line 44
    iput p6, p0, Lorg/conscrypt/Spake2PlusKeyManager;->handshakeLimit:I

    return-void
.end method


# virtual methods
.method public chooseEngineAlias(Ljava/lang/String;[Ljava/security/Principal;Ljavax/net/ssl/SSLEngine;)Ljava/lang/String;
    .locals 0

    .line 48
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Not implemented"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public chooseEngineClientAlias([Ljava/lang/String;[Ljava/security/Principal;Ljavax/net/ssl/SSLEngine;)Ljava/lang/String;
    .locals 0

    .line 52
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Not implemented"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getContext()[B
    .locals 1

    .line 56
    iget-object v0, p0, Lorg/conscrypt/Spake2PlusKeyManager;->context:[B

    return-object v0
.end method

.method public getHandshakeLimit()I
    .locals 1

    .line 76
    iget v0, p0, Lorg/conscrypt/Spake2PlusKeyManager;->handshakeLimit:I

    return v0
.end method

.method public getIdProver()[B
    .locals 1

    .line 64
    iget-object v0, p0, Lorg/conscrypt/Spake2PlusKeyManager;->idProver:[B

    return-object v0
.end method

.method public getIdVerifier()[B
    .locals 1

    .line 68
    iget-object v0, p0, Lorg/conscrypt/Spake2PlusKeyManager;->idVerifier:[B

    return-object v0
.end method

.method public getPassword()[B
    .locals 1

    .line 60
    iget-object v0, p0, Lorg/conscrypt/Spake2PlusKeyManager;->password:[B

    return-object v0
.end method

.method public isClient()Z
    .locals 1

    .line 72
    iget-boolean v0, p0, Lorg/conscrypt/Spake2PlusKeyManager;->isClient:Z

    return v0
.end method
