.class public final Lorg/conscrypt/ByteArray;
.super Ljava/lang/Object;
.source "ByteArray.java"


# instance fields
.field private final bytes:[B

.field private final hashCode:I


# direct methods
.method public constructor <init>([B)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lorg/conscrypt/ByteArray;->bytes:[B

    .line 31
    invoke-static {p1}, Ljava/util/Arrays;->hashCode([B)I

    move-result p1

    iput p1, p0, Lorg/conscrypt/ByteArray;->hashCode:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p1, p0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 44
    :cond_0
    instance-of v0, p1, Lorg/conscrypt/ByteArray;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    .line 47
    :cond_1
    check-cast p1, Lorg/conscrypt/ByteArray;

    .line 48
    iget v0, p0, Lorg/conscrypt/ByteArray;->hashCode:I

    iget v2, p1, Lorg/conscrypt/ByteArray;->hashCode:I

    if-eq v0, v2, :cond_2

    return v1

    .line 51
    :cond_2
    iget-object v0, p0, Lorg/conscrypt/ByteArray;->bytes:[B

    iget-object p1, p1, Lorg/conscrypt/ByteArray;->bytes:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    return p1
.end method

.method public hashCode()I
    .locals 1

    .line 36
    iget v0, p0, Lorg/conscrypt/ByteArray;->hashCode:I

    return v0
.end method
