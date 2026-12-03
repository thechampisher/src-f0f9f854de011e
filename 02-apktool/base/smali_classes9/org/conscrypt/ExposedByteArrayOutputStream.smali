.class public final Lorg/conscrypt/ExposedByteArrayOutputStream;
.super Ljava/io/ByteArrayOutputStream;
.source "ExposedByteArrayOutputStream.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    return-void
.end method


# virtual methods
.method public array()[B
    .locals 1

    .line 33
    iget-object v0, p0, Lorg/conscrypt/ExposedByteArrayOutputStream;->buf:[B

    return-object v0
.end method

.method public setCountManually(I)V
    .locals 0

    .line 40
    iput p1, p0, Lorg/conscrypt/ExposedByteArrayOutputStream;->count:I

    return-void
.end method
