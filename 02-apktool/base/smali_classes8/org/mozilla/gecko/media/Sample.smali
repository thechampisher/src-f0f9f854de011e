.class public final Lorg/mozilla/gecko/media/Sample;
.super Ljava/lang/Object;
.source "Sample.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/gecko/media/Sample;",
            ">;"
        }
    .end annotation
.end field

.field public static final EOS:Lorg/mozilla/gecko/media/Sample;

.field public static final NO_BUFFER:I = -0x1

.field private static sPool:Lorg/mozilla/gecko/media/Sample;

.field private static sPoolSize:I


# instance fields
.field public bufferId:I

.field public cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

.field public info:Landroid/media/MediaCodec$BufferInfo;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private mNext:Lorg/mozilla/gecko/media/Sample;

.field public session:J
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$mreadCrypto(Lorg/mozilla/gecko/media/Sample;Landroid/os/Parcel;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Sample;->readCrypto(Landroid/os/Parcel;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadInfo(Lorg/mozilla/gecko/media/Sample;Landroid/os/Parcel;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Sample;->readInfo(Landroid/os/Parcel;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 7

    .line 24
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 25
    new-instance v0, Lorg/mozilla/gecko/media/Sample;

    invoke-direct {v0}, Lorg/mozilla/gecko/media/Sample;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/media/Sample;->EOS:Lorg/mozilla/gecko/media/Sample;

    .line 26
    iget-object v1, v0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    const-wide/high16 v4, -0x8000000000000000L

    const/4 v6, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 40
    new-instance v0, Lorg/mozilla/gecko/media/Sample;

    invoke-direct {v0}, Lorg/mozilla/gecko/media/Sample;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/media/Sample;->sPool:Lorg/mozilla/gecko/media/Sample;

    const/4 v0, 0x1

    .line 41
    sput v0, Lorg/mozilla/gecko/media/Sample;->sPoolSize:I

    .line 161
    new-instance v0, Lorg/mozilla/gecko/media/Sample$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/media/Sample$1;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 33
    iput v0, p0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    .line 34
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    return-void
.end method

.method public static byteArrayFromBuffer(Ljava/nio/ByteBuffer;II)[B
    .locals 1

    if-eqz p0, :cond_2

    .line 230
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    if-eqz v0, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 233
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    array-length v0, v0

    if-ne v0, p2, :cond_1

    .line 234
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0

    :cond_1
    add-int/2addr p2, p1

    .line 236
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    sub-int/2addr p2, p1

    .line 237
    new-array p2, p2, [B

    .line 238
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 239
    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object p2

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getCryptoPatternCompat(Landroid/media/MediaCodec$CryptoInfo;)Landroid/media/MediaCodec$CryptoInfo$Pattern;
    .locals 3

    .line 275
    invoke-static {}, Lorg/mozilla/gecko/media/Sample;->supportsCryptoPattern()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 280
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_1

    .line 281
    invoke-static {p0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/media/MediaCodec$CryptoInfo;)Landroid/media/MediaCodec$CryptoInfo$Pattern;

    move-result-object p0

    return-object p0

    .line 290
    :cond_1
    :try_start_0
    const-class v0, Landroid/media/MediaCodec$CryptoInfo;

    const-string v2, "pattern"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v2, 0x1

    .line 291
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 292
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/MediaCodec$CryptoInfo$Pattern;
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v1
.end method

.method public static obtain()Lorg/mozilla/gecko/media/Sample;
    .locals 4

    .line 147
    sget-object v0, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    monitor-enter v0

    .line 149
    :try_start_0
    sget v1, Lorg/mozilla/gecko/media/Sample;->sPoolSize:I

    if-lez v1, :cond_0

    .line 150
    sget-object v2, Lorg/mozilla/gecko/media/Sample;->sPool:Lorg/mozilla/gecko/media/Sample;

    .line 151
    iget-object v3, v2, Lorg/mozilla/gecko/media/Sample;->mNext:Lorg/mozilla/gecko/media/Sample;

    sput-object v3, Lorg/mozilla/gecko/media/Sample;->sPool:Lorg/mozilla/gecko/media/Sample;

    const/4 v3, 0x0

    .line 152
    iput-object v3, v2, Lorg/mozilla/gecko/media/Sample;->mNext:Lorg/mozilla/gecko/media/Sample;

    add-int/lit8 v1, v1, -0x1

    .line 153
    sput v1, Lorg/mozilla/gecko/media/Sample;->sPoolSize:I

    goto :goto_0

    .line 155
    :cond_0
    new-instance v2, Lorg/mozilla/gecko/media/Sample;

    invoke-direct {v2}, Lorg/mozilla/gecko/media/Sample;-><init>()V

    .line 157
    :goto_0
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception v1

    .line 158
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private readCrypto(Landroid/os/Parcel;)V
    .locals 7

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 57
    iput-object p1, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    return-void

    .line 61
    :cond_0
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 68
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    if-nez v0, :cond_1

    .line 69
    new-instance v0, Landroid/media/MediaCodec$CryptoInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$CryptoInfo;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    .line 71
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    invoke-virtual/range {v0 .. v6}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    .line 72
    invoke-static {}, Lorg/mozilla/gecko/media/Sample;->supportsCryptoPattern()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 75
    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    new-instance v2, Landroid/media/MediaCodec$CryptoInfo$Pattern;

    invoke-direct {v2, v0, p1}, Landroid/media/MediaCodec$CryptoInfo$Pattern;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/media/MediaCodec$CryptoInfo;->setPattern(Landroid/media/MediaCodec$CryptoInfo$Pattern;)V

    :cond_2
    return-void
.end method

.method private readInfo(Landroid/os/Parcel;)V
    .locals 6

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 51
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    return-void
.end method

.method public static supportsCryptoPattern()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method private writeCrypto(Landroid/os/Parcel;)V
    .locals 2

    .line 204
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    .line 205
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 206
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget-object v0, v0, Landroid/media/MediaCodec$CryptoInfo;->iv:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 207
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget-object v0, v0, Landroid/media/MediaCodec$CryptoInfo;->key:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 208
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget v0, v0, Landroid/media/MediaCodec$CryptoInfo;->mode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 209
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget-object v0, v0, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 210
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget-object v0, v0, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfEncryptedData:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 211
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget v0, v0, Landroid/media/MediaCodec$CryptoInfo;->numSubSamples:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 212
    invoke-static {}, Lorg/mozilla/gecko/media/Sample;->supportsCryptoPattern()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 213
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Sample;->getCryptoPatternCompat(Landroid/media/MediaCodec$CryptoInfo;)Landroid/media/MediaCodec$CryptoInfo$Pattern;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 215
    invoke-virtual {v0}, Landroid/media/MediaCodec$CryptoInfo$Pattern;->getEncryptBlocks()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 216
    invoke-virtual {v0}, Landroid/media/MediaCodec$CryptoInfo$Pattern;->getSkipBlocks()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    return-void

    .line 219
    :cond_0
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 220
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    :cond_1
    return-void

    .line 224
    :cond_2
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method private writeInfo(Landroid/os/Parcel;)V
    .locals 2

    .line 197
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 198
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 199
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v0, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 200
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public dispose()V
    .locals 14
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 124
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/Sample;->isEOS()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, -0x1

    .line 128
    iput v0, p0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    .line 129
    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 130
    iget-object v7, p0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    if-eqz v7, :cond_1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 131
    invoke-virtual/range {v7 .. v13}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    .line 135
    :cond_1
    sget-object v1, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    monitor-enter v1

    .line 136
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/media/Sample;->sPool:Lorg/mozilla/gecko/media/Sample;

    iput-object v0, p0, Lorg/mozilla/gecko/media/Sample;->mNext:Lorg/mozilla/gecko/media/Sample;

    .line 137
    sput-object p0, Lorg/mozilla/gecko/media/Sample;->sPool:Lorg/mozilla/gecko/media/Sample;

    .line 138
    sget v0, Lorg/mozilla/gecko/media/Sample;->sPoolSize:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lorg/mozilla/gecko/media/Sample;->sPoolSize:I

    .line 139
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public isEOS()Z
    .locals 1

    .line 143
    sget-object v0, Lorg/mozilla/gecko/media/Sample;->EOS:Lorg/mozilla/gecko/media/Sample;

    if-eq p0, v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public set(Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;)Lorg/mozilla/gecko/media/Sample;
    .locals 0

    .line 80
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/Sample;->setBufferInfo(Landroid/media/MediaCodec$BufferInfo;)V

    .line 81
    invoke-virtual {p0, p2}, Lorg/mozilla/gecko/media/Sample;->setCryptoInfo(Landroid/media/MediaCodec$CryptoInfo;)V

    return-object p0
.end method

.method public setBufferInfo(Landroid/media/MediaCodec$BufferInfo;)V
    .locals 6

    .line 86
    iget-object v0, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v2, p1, Landroid/media/MediaCodec$BufferInfo;->size:I

    iget-wide v3, p1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget v5, p1, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/4 v1, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    return-void
.end method

.method public setCryptoInfo(Landroid/media/MediaCodec$CryptoInfo;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 91
    iput-object v1, v0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    return-void

    .line 95
    :cond_0
    iget-object v2, v0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    if-nez v2, :cond_1

    .line 96
    new-instance v2, Landroid/media/MediaCodec$CryptoInfo;

    invoke-direct {v2}, Landroid/media/MediaCodec$CryptoInfo;-><init>()V

    iput-object v2, v0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    .line 98
    :cond_1
    iget v2, v1, Landroid/media/MediaCodec$CryptoInfo;->numSubSamples:I

    if-lez v2, :cond_2

    .line 99
    iget-object v3, v0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    iget v4, v1, Landroid/media/MediaCodec$CryptoInfo;->numSubSamples:I

    iget-object v5, v1, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    iget-object v6, v1, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfEncryptedData:[I

    iget-object v7, v1, Landroid/media/MediaCodec$CryptoInfo;->key:[B

    iget-object v8, v1, Landroid/media/MediaCodec$CryptoInfo;->iv:[B

    iget v9, v1, Landroid/media/MediaCodec$CryptoInfo;->mode:I

    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    goto :goto_0

    .line 111
    :cond_2
    iget-object v10, v0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    const/4 v2, 0x0

    filled-new-array {v2}, [I

    move-result-object v12

    iget-object v2, v0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v2, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    filled-new-array {v2}, [I

    move-result-object v13

    iget-object v14, v1, Landroid/media/MediaCodec$CryptoInfo;->key:[B

    iget-object v15, v1, Landroid/media/MediaCodec$CryptoInfo;->iv:[B

    iget v2, v1, Landroid/media/MediaCodec$CryptoInfo;->mode:I

    const/4 v11, 0x1

    move/from16 v16, v2

    invoke-virtual/range {v10 .. v16}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    .line 113
    :goto_0
    invoke-static {}, Lorg/mozilla/gecko/media/Sample;->supportsCryptoPattern()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 114
    invoke-static {v1}, Lorg/mozilla/gecko/media/Sample;->getCryptoPatternCompat(Landroid/media/MediaCodec$CryptoInfo;)Landroid/media/MediaCodec$CryptoInfo$Pattern;

    move-result-object v1

    if-nez v1, :cond_3

    goto :goto_1

    .line 118
    :cond_3
    iget-object v2, v0, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    invoke-virtual {v2, v1}, Landroid/media/MediaCodec$CryptoInfo;->setPattern(Landroid/media/MediaCodec$CryptoInfo$Pattern;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 245
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/Sample;->isEOS()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 246
    const-string v0, "EOS sample"

    return-object v0

    .line 249
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{ session#:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 250
    iget-wide v1, p0, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 251
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", buffer#"

    .line 252
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    .line 253
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", info={ offset="

    .line 254
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v1, v1, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 256
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", size="

    .line 257
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v1, v1, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 258
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", pts="

    .line 259
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v1, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 260
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", flags="

    .line 261
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v1, v1, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 262
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " } }"

    .line 263
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 190
    iget-wide v0, p0, Lorg/mozilla/gecko/media/Sample;->session:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 191
    iget p2, p0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 192
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Sample;->writeInfo(Landroid/os/Parcel;)V

    .line 193
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Sample;->writeCrypto(Landroid/os/Parcel;)V

    return-void
.end method
