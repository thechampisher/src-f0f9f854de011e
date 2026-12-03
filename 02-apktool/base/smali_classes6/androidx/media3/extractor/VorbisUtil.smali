.class public final Landroidx/media3/extractor/VorbisUtil;
.super Ljava/lang/Object;
.source "VorbisUtil.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "VorbisUtil"

.field private static final VORBIS_MAPPING_3:Lcom/google/common/primitives/ImmutableIntArray;

.field private static final VORBIS_MAPPING_5:Lcom/google/common/primitives/ImmutableIntArray;

.field private static final VORBIS_MAPPING_6:Lcom/google/common/primitives/ImmutableIntArray;

.field private static final VORBIS_MAPPING_7:Lcom/google/common/primitives/ImmutableIntArray;

.field private static final VORBIS_MAPPING_8:Lcom/google/common/primitives/ImmutableIntArray;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    .line 39
    invoke-static {v0, v1, v2}, Lcom/google/common/primitives/ImmutableIntArray;->of(III)Lcom/google/common/primitives/ImmutableIntArray;

    move-result-object v3

    sput-object v3, Landroidx/media3/extractor/VorbisUtil;->VORBIS_MAPPING_3:Lcom/google/common/primitives/ImmutableIntArray;

    const/4 v3, 0x3

    const/4 v4, 0x4

    .line 40
    invoke-static {v0, v1, v2, v3, v4}, Lcom/google/common/primitives/ImmutableIntArray;->of(IIIII)Lcom/google/common/primitives/ImmutableIntArray;

    move-result-object v1

    sput-object v1, Landroidx/media3/extractor/VorbisUtil;->VORBIS_MAPPING_5:Lcom/google/common/primitives/ImmutableIntArray;

    const/4 v6, 0x3

    const/4 v7, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x5

    .line 41
    invoke-static/range {v2 .. v7}, Lcom/google/common/primitives/ImmutableIntArray;->of(IIIIII)Lcom/google/common/primitives/ImmutableIntArray;

    move-result-object v1

    sput-object v1, Landroidx/media3/extractor/VorbisUtil;->VORBIS_MAPPING_6:Lcom/google/common/primitives/ImmutableIntArray;

    const/4 v1, 0x6

    .line 42
    new-array v1, v1, [I

    fill-array-data v1, :array_0

    .line 43
    invoke-static {v0, v1}, Lcom/google/common/primitives/ImmutableIntArray;->of(I[I)Lcom/google/common/primitives/ImmutableIntArray;

    move-result-object v1

    sput-object v1, Landroidx/media3/extractor/VorbisUtil;->VORBIS_MAPPING_7:Lcom/google/common/primitives/ImmutableIntArray;

    const/4 v1, 0x7

    .line 44
    new-array v1, v1, [I

    fill-array-data v1, :array_1

    .line 45
    invoke-static {v0, v1}, Lcom/google/common/primitives/ImmutableIntArray;->of(I[I)Lcom/google/common/primitives/ImmutableIntArray;

    move-result-object v0

    sput-object v0, Landroidx/media3/extractor/VorbisUtil;->VORBIS_MAPPING_8:Lcom/google/common/primitives/ImmutableIntArray;

    return-void

    :array_0
    .array-data 4
        0x2
        0x1
        0x6
        0x5
        0x3
        0x4
    .end array-data

    :array_1
    .array-data 4
        0x2
        0x1
        0x7
        0x5
        0x6
        0x3
        0x4
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getVorbisToAndroidChannelLayoutMapping(I)Lcom/google/common/primitives/ImmutableIntArray;
    .locals 1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_4

    const/4 v0, 0x5

    if-eq p0, v0, :cond_3

    const/4 v0, 0x6

    if-eq p0, v0, :cond_2

    const/4 v0, 0x7

    if-eq p0, v0, :cond_1

    const/16 v0, 0x8

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 66
    :cond_0
    sget-object p0, Landroidx/media3/extractor/VorbisUtil;->VORBIS_MAPPING_8:Lcom/google/common/primitives/ImmutableIntArray;

    return-object p0

    .line 64
    :cond_1
    sget-object p0, Landroidx/media3/extractor/VorbisUtil;->VORBIS_MAPPING_7:Lcom/google/common/primitives/ImmutableIntArray;

    return-object p0

    .line 62
    :cond_2
    sget-object p0, Landroidx/media3/extractor/VorbisUtil;->VORBIS_MAPPING_6:Lcom/google/common/primitives/ImmutableIntArray;

    return-object p0

    .line 60
    :cond_3
    sget-object p0, Landroidx/media3/extractor/VorbisUtil;->VORBIS_MAPPING_5:Lcom/google/common/primitives/ImmutableIntArray;

    return-object p0

    .line 58
    :cond_4
    sget-object p0, Landroidx/media3/extractor/VorbisUtil;->VORBIS_MAPPING_3:Lcom/google/common/primitives/ImmutableIntArray;

    return-object p0
.end method

.method public static parseVorbisComments(Ljava/util/List;)Landroidx/media3/common/Metadata;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Landroidx/media3/common/Metadata;"
        }
    .end annotation

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 134
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 135
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 136
    const-string v4, "="

    invoke-static {v3, v4}, Landroidx/media3/common/util/Util;->splitAtFirst(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 137
    array-length v5, v4

    const/4 v6, 0x2

    const-string v7, "VorbisUtil"

    if-eq v5, v6, :cond_0

    .line 138
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failed to parse Vorbis comment: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 142
    :cond_0
    aget-object v3, v4, v1

    const-string v5, "METADATA_BLOCK_PICTURE"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v5, 0x1

    if-eqz v3, :cond_1

    .line 147
    :try_start_0
    aget-object v3, v4, v5

    invoke-static {v3, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    .line 148
    new-instance v4, Landroidx/media3/common/util/ParsableByteArray;

    invoke-direct {v4, v3}, Landroidx/media3/common/util/ParsableByteArray;-><init>([B)V

    invoke-static {v4}, Landroidx/media3/extractor/metadata/flac/PictureFrame;->fromPictureBlock(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/extractor/metadata/flac/PictureFrame;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 150
    const-string v4, "Failed to parse vorbis picture"

    invoke-static {v7, v4, v3}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    .line 153
    :cond_1
    new-instance v3, Landroidx/media3/extractor/metadata/vorbis/VorbisComment;

    aget-object v6, v4, v1

    aget-object v4, v4, v5

    invoke-direct {v3, v6, v4}, Landroidx/media3/extractor/metadata/vorbis/VorbisComment;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 158
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    goto :goto_2

    :cond_3
    new-instance p0, Landroidx/media3/common/Metadata;

    invoke-direct {p0, v0}, Landroidx/media3/common/Metadata;-><init>(Ljava/util/List;)V

    :goto_2
    return-object p0
.end method

.method public static parseVorbisCsdFromEsdsInitializationData([B)Lcom/google/common/collect/ImmutableList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lcom/google/common/collect/ImmutableList<",
            "[B>;"
        }
    .end annotation

    .line 80
    new-instance v0, Landroidx/media3/common/util/ParsableByteArray;

    invoke-direct {v0, p0}, Landroidx/media3/common/util/ParsableByteArray;-><init>([B)V

    const/4 v1, 0x1

    .line 81
    invoke-virtual {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    const/4 v2, 0x0

    move v3, v2

    .line 84
    :goto_0
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v4

    const/16 v5, 0xff

    if-lez v4, :cond_0

    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->peekUnsignedByte()I

    move-result v4

    if-ne v4, v5, :cond_0

    add-int/lit16 v3, v3, 0xff

    .line 86
    invoke-virtual {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    goto :goto_0

    .line 88
    :cond_0
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    add-int/2addr v3, v4

    move v4, v2

    .line 91
    :goto_1
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v6

    if-lez v6, :cond_1

    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->peekUnsignedByte()I

    move-result v6

    if-ne v6, v5, :cond_1

    add-int/lit16 v4, v4, 0xff

    .line 93
    invoke-virtual {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    goto :goto_1

    .line 95
    :cond_1
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    add-int/2addr v4, v1

    .line 98
    new-array v1, v3, [B

    .line 99
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 100
    invoke-static {p0, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v0, v3

    add-int/2addr v0, v4

    .line 111
    array-length v3, p0

    sub-int/2addr v3, v0

    .line 112
    new-array v4, v3, [B

    .line 113
    invoke-static {p0, v0, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 119
    invoke-static {v1, v4}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method
