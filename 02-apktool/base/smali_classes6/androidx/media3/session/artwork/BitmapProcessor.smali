.class final Landroidx/media3/session/artwork/BitmapProcessor;
.super Ljava/lang/Object;
.source "BitmapProcessor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    .locals 3

    .line 163
    iget v0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 164
    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/4 v1, 0x1

    if-gt v0, p2, :cond_1

    if-le p0, p1, :cond_0

    goto :goto_0

    :cond_0
    return v1

    .line 168
    :cond_1
    :goto_0
    div-int/lit8 v0, v0, 0x2

    .line 169
    div-int/lit8 p0, p0, 0x2

    .line 170
    :goto_1
    div-int v2, v0, v1

    if-lt v2, p2, :cond_2

    div-int v2, p0, v1

    if-lt v2, p1, :cond_2

    mul-int/lit8 v1, v1, 0x2

    goto :goto_1

    :cond_2
    return v1
.end method

.method public static scaleAndCompress(Landroid/graphics/Bitmap;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException;
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-gt v0, p1, :cond_1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-le v0, p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, p0

    goto :goto_1

    :cond_1
    :goto_0
    int-to-float p1, p1

    .line 131
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v0, p1, v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p1, v1

    .line 130
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 135
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 136
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v1, 0x1

    .line 133
    invoke-static {p0, v0, p1, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 141
    :goto_1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 142
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    .line 144
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 146
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    goto :goto_2

    :cond_2
    const/16 v2, 0x55

    .line 149
    :goto_2
    invoke-virtual {p1, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 152
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    if-eq p1, p0, :cond_3

    .line 155
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    return-object v0

    .line 150
    :cond_4
    new-instance p0, Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException;

    const-string p1, "Failed to compress bitmap."

    invoke-direct {p0, p1}, Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static scaleDownIfExceedsLimit(Landroid/content/Context;[B)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException;
        }
    .end annotation

    .line 61
    invoke-static {p0}, Landroidx/media3/session/MediaSession;->getBitmapDimensionLimit(Landroid/content/Context;)I

    move-result p0

    invoke-static {p1, p0}, Landroidx/media3/session/artwork/BitmapProcessor;->scaleDownIfExceedsLimit([BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static scaleDownIfExceedsLimit([BI)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException;
        }
    .end annotation

    .line 79
    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 80
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 81
    array-length v1, p0

    const/4 v2, 0x0

    invoke-static {p0, v2, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 83
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v1, :cond_3

    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v1, :cond_3

    .line 88
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-gt v1, p1, :cond_0

    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gt v1, p1, :cond_0

    return-object p0

    .line 93
    :cond_0
    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 95
    iget-object v1, v0, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    const-string v3, "image/jpeg"

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 96
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    goto :goto_0

    .line 97
    :cond_1
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :goto_0
    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 98
    invoke-static {v0, p1, p1}, Landroidx/media3/session/artwork/BitmapProcessor;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I

    move-result v1

    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 99
    array-length v1, p0

    invoke-static {p0, v2, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 104
    invoke-static {p0, p1}, Landroidx/media3/session/artwork/BitmapProcessor;->scaleAndCompress(Landroid/graphics/Bitmap;I)[B

    move-result-object p1

    .line 105
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return-object p1

    .line 101
    :cond_2
    new-instance p0, Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException;

    const-string p1, "Failed to decode bitmap."

    invoke-direct {p0, p1}, Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 84
    :cond_3
    new-instance p0, Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException;

    const-string p1, "Failed to decode bitmap bounds. Invalid or unsupported bitmap data."

    invoke-direct {p0, p1}, Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p0

    .line 110
    new-instance p1, Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException;

    const-string v0, "Bitmap processing failed"

    invoke-direct {p1, v0, p0}, Landroidx/media3/session/artwork/BitmapProcessor$BitmapProcessingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_0
    move-exception p0

    .line 108
    throw p0
.end method
