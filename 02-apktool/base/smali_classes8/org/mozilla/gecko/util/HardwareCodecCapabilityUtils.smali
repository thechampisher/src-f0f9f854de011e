.class public final Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;
.super Ljava/lang/Object;
.source "HardwareCodecCapabilityUtils.java"


# static fields
.field private static final COLOR_FORMAT_NOT_SUPPORTED:I = -0x1

.field private static final COLOR_QCOM_FORMATYUV420PackedSemiPlanar32m:I = 0x7fa30c04

.field private static final H264_MIME_TYPE:Ljava/lang/String; = "video/avc"

.field private static final LOGTAG:Ljava/lang/String; = "HardwareCodecCapability"

.field private static final VP8_MIME_TYPE:Ljava/lang/String; = "video/x-vnd.on2.vp8"

.field private static final VP9_MIME_TYPE:Ljava/lang/String; = "video/x-vnd.on2.vp9"

.field private static final adaptivePlaybackBlocklist:[Ljava/lang/String;

.field private static final supportedColorList:[I

.field private static final supportedH264HwCodecPrefixes:[Ljava/lang/String;

.field private static final supportedVp8HwDecCodecPrefixes:[Ljava/lang/String;

.field private static final supportedVp8HwEncCodecPrefixes:[Ljava/lang/String;

.field private static final supportedVp9HwCodecPrefixes:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 27
    const-string v0, "OMX.qcom."

    const-string v1, "OMX.Intel."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedVp8HwEncCodecPrefixes:[Ljava/lang/String;

    .line 29
    const-string v2, "OMX.Nvidia."

    const-string v3, "OMX.Exynos."

    const-string v4, "c2.exynos"

    filled-new-array {v0, v2, v3, v4, v1}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedVp8HwDecCodecPrefixes:[Ljava/lang/String;

    .line 34
    filled-new-array {v0, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedVp9HwCodecPrefixes:[Ljava/lang/String;

    .line 39
    const-string v10, "OMX.TI."

    const-string v11, "OMX.MTK."

    const-string v1, "OMX.qcom."

    const-string v2, "OMX.Intel."

    const-string v3, "OMX.Exynos."

    const-string v4, "c2.exynos"

    const-string v5, "OMX.Nvidia"

    const-string v6, "OMX.SEC."

    const-string v7, "OMX.IMG."

    const-string v8, "OMX.k3."

    const-string v9, "OMX.hisi."

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedH264HwCodecPrefixes:[Ljava/lang/String;

    const v0, 0x7fa30c00

    const v1, 0x7fa30c04

    const/16 v2, 0x13

    const/16 v3, 0x15

    .line 57
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedColorList:[I

    .line 64
    const-string v13, "300E5EV/300E4EV/270E5EV/270E4EV/2470EV/2470EE"

    const-string v14, "LG-D605"

    const-string v1, "GT-I9300"

    const-string v2, "SCH-I535"

    const-string v3, "SGH-T999"

    const-string v4, "SAMSUNG-SGH-T999"

    const-string v5, "SGH-M919"

    const-string v6, "GT-I9505"

    const-string v7, "GT-I9515"

    const-string v8, "SCH-R970"

    const-string v9, "SGH-I337"

    const-string v10, "SPH-L720"

    const-string v11, "SAMSUNG-SGH-I337"

    const-string v12, "GT-I9195"

    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->adaptivePlaybackBlocklist:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkSupportsAdaptivePlayback(Landroid/media/MediaCodec;Ljava/lang/String;)Z
    .locals 2

    .line 194
    invoke-static {p1}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->isAdaptivePlaybackBlocklisted(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 199
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/media/MediaCodec;->getCodecInfo()Landroid/media/MediaCodecInfo;

    move-result-object p0

    .line 200
    invoke-virtual {p0, p1}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 201
    const-string p1, "adaptive-playback"

    .line 202
    invoke-virtual {p0, p1}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureSupported(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1

    :catch_0
    move-exception p0

    .line 205
    const-string p1, "HardwareCodecCapability"

    const-string v0, "Retrieve codec information failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method public static decodes10Bit(Ljava/lang/String;)Z
    .locals 10
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 349
    new-instance v0, Landroid/media/MediaCodecList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/media/MediaCodecList;-><init>(I)V

    .line 350
    invoke-virtual {v0}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v0

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v4, v0, v3

    .line 351
    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_2

    .line 356
    :cond_0
    :try_start_0
    invoke-virtual {v4, p0}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v4

    iget-object v4, v4, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    array-length v5, v4

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_4

    aget-object v7, v4, v6

    .line 357
    const-string/jumbo v8, "video/avc"

    invoke-virtual {p0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    iget v8, v7, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    const/16 v9, 0x10

    if-eq v8, v9, :cond_2

    :cond_1
    const-string/jumbo v8, "video/x-vnd.on2.vp9"

    .line 359
    invoke-virtual {p0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    iget v7, v7, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    invoke-static {v7}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->is10BitVP9Profile(I)Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v7, :cond_3

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :catch_0
    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    return v1
.end method

.method private static getAllSupportedHWCodecPrefixes(Z)[Ljava/lang/String;
    .locals 5

    .line 312
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 313
    const-string/jumbo v1, "video/x-vnd.on2.vp8"

    const-string/jumbo v2, "video/x-vnd.on2.vp9"

    const-string/jumbo v3, "video/avc"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_0

    .line 314
    aget-object v4, v1, v3

    .line 315
    invoke-static {v4, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getSupportedHWCodecPrefixes(Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 317
    :cond_0
    new-array p0, v2, [Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method private static getCodecList()[Landroid/media/MediaCodecInfo;
    .locals 4

    const/4 v0, 0x0

    .line 104
    :try_start_0
    new-instance v1, Landroid/media/MediaCodecList;

    invoke-direct {v1, v0}, Landroid/media/MediaCodecList;-><init>(I)V

    .line 105
    invoke-virtual {v1}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 107
    const-string v2, "HardwareCodecCapability"

    const-string v3, "Failed to retrieve media codec support list"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 108
    new-array v0, v0, [Landroid/media/MediaCodecInfo;

    return-object v0
.end method

.method private static getCodecListWithOldAPI()[Landroid/media/MediaCodecInfo;
    .locals 4

    const/4 v0, 0x0

    .line 84
    :try_start_0
    invoke-static {}, Landroid/media/MediaCodecList;->getCodecCount()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 90
    new-array v2, v1, [Landroid/media/MediaCodecInfo;

    :goto_0
    if-ge v0, v1, :cond_0

    .line 93
    invoke-static {v0}, Landroid/media/MediaCodecList;->getCodecInfoAt(I)Landroid/media/MediaCodecInfo;

    move-result-object v3

    .line 94
    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object v2

    :catch_0
    move-exception v1

    .line 86
    const-string v2, "HardwareCodecCapability"

    const-string v3, "Failed to retrieve media codec count"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 87
    new-array v0, v0, [Landroid/media/MediaCodecInfo;

    return-object v0
.end method

.method private static getDecoderInfos()[Landroid/media/MediaCodecInfo;
    .locals 7

    .line 115
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 116
    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getCodecList()[Landroid/media/MediaCodecInfo;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 117
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v6

    if-nez v6, :cond_0

    .line 118
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 121
    :cond_1
    new-array v1, v3, [Landroid/media/MediaCodecInfo;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/media/MediaCodecInfo;

    return-object v0
.end method

.method public static getDecoderSupportedMimeTypes()[Ljava/lang/String;
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 139
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 140
    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getDecoderInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v1, v4

    .line 141
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 143
    :cond_0
    new-array v1, v3, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public static getDecoderSupportedMimeTypesWithAccelInfo()[Ljava/lang/String;
    .locals 14
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 150
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    .line 151
    invoke-static {v1}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getAllSupportedHWCodecPrefixes(Z)[Ljava/lang/String;

    move-result-object v2

    .line 153
    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getDecoderInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, v3, v5

    .line 154
    invoke-static {v6, v2}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->isHardwareAccelerated(Landroid/media/MediaCodecInfo;[Ljava/lang/String;)Z

    move-result v7

    .line 155
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    .line 156
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v8

    array-length v9, v8

    move v10, v1

    :goto_1
    if-ge v10, v9, :cond_2

    aget-object v11, v8, v10

    if-nez v7, :cond_0

    .line 158
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "SW "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v0, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 161
    :cond_0
    invoke-virtual {v6, v11}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v12

    .line 162
    invoke-static {v12}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getSupportsYUV420orNV12(Landroid/media/MediaCodecInfo$CodecCapabilities;)I

    move-result v12

    const/4 v13, -0x1

    if-eq v12, v13, :cond_1

    .line 163
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "HW "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v0, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 167
    :cond_3
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 168
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "MIME support: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "HardwareCodecCapability"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 170
    :cond_4
    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private static getEncoderInfos()[Landroid/media/MediaCodecInfo;
    .locals 7

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 127
    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getCodecList()[Landroid/media/MediaCodecInfo;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 128
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 129
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 132
    :cond_1
    new-array v1, v3, [Landroid/media/MediaCodecInfo;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/media/MediaCodecInfo;

    return-object v0
.end method

.method public static getHWCodecCapability(Ljava/lang/String;Z)Z
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 232
    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getCodecList()[Landroid/media/MediaCodecInfo;

    move-result-object v2

    array-length v3, v2

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_a

    aget-object v6, v2, v5

    .line 233
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v7

    if-eq v7, v1, :cond_0

    :goto_1
    const/16 v16, 0x0

    goto/16 :goto_8

    .line 237
    :cond_0
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v8, :cond_2

    aget-object v10, v7, v9

    .line 238
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 239
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v7

    goto :goto_3

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_2
    const/4 v7, 0x0

    :goto_3
    if-nez v7, :cond_3

    goto :goto_1

    .line 246
    :cond_3
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Found candidate"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, " encoder "

    const-string v10, " decoder "

    if-eqz v1, :cond_4

    move-object v11, v9

    goto :goto_4

    :cond_4
    move-object v11, v10

    :goto_4
    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v11, "HardwareCodecCapability"

    invoke-static {v11, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    invoke-static/range {p0 .. p1}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getSupportedHWCodecPrefixes(Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->isHardwareAccelerated(Landroid/media/MediaCodecInfo;[Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_5

    goto :goto_1

    .line 253
    :cond_5
    invoke-virtual {v6, v0}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v6

    .line 254
    iget-object v8, v6, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    array-length v12, v8

    const/4 v13, 0x0

    :goto_5
    if-ge v13, v12, :cond_6

    aget v14, v8, v13

    .line 255
    new-instance v15, Ljava/lang/StringBuilder;

    const/16 v16, 0x0

    const-string v4, "   Color: 0x"

    invoke-direct {v15, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v14}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v13, v13, 0x1

    goto :goto_5

    :cond_6
    const/16 v16, 0x0

    .line 258
    iget-object v4, v6, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    array-length v8, v4

    move/from16 v12, v16

    :goto_6
    if-ge v12, v8, :cond_7

    aget-object v13, v4, v12

    .line 259
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "   Profile: 0x"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v15, v13, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    .line 262
    invoke-static {v15}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "/Level=0x"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v13, v13, Landroid/media/MediaCodecInfo$CodecProfileLevel;->level:I

    .line 264
    invoke-static {v13}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 259
    invoke-static {v11, v13}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v12, v12, 0x1

    goto :goto_6

    .line 267
    :cond_7
    invoke-static {v6}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getSupportsYUV420orNV12(Landroid/media/MediaCodecInfo$CodecCapabilities;)I

    move-result v4

    const/4 v6, -0x1

    if-eq v4, v6, :cond_9

    .line 269
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Found target"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_8

    goto :goto_7

    :cond_8
    move-object v9, v10

    .line 272
    :goto_7
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ". Color: 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 269
    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    return v0

    :cond_9
    :goto_8
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_a
    const/16 v16, 0x0

    return v16
.end method

.method private static getSupportedHWCodecPrefixes(Ljava/lang/String;Z)[Ljava/lang/String;
    .locals 1

    .line 298
    const-string/jumbo v0, "video/avc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 299
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedH264HwCodecPrefixes:[Ljava/lang/String;

    return-object p0

    .line 301
    :cond_0
    const-string/jumbo v0, "video/x-vnd.on2.vp9"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 302
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedVp9HwCodecPrefixes:[Ljava/lang/String;

    return-object p0

    .line 304
    :cond_1
    const-string/jumbo v0, "video/x-vnd.on2.vp8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_2

    .line 305
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedVp8HwEncCodecPrefixes:[Ljava/lang/String;

    return-object p0

    :cond_2
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedVp8HwDecCodecPrefixes:[Ljava/lang/String;

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getSupportsYUV420orNV12(Landroid/media/MediaCodecInfo$CodecCapabilities;)I
    .locals 9

    .line 285
    sget-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedColorList:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget v4, v0, v3

    .line 286
    iget-object v5, p0, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    array-length v6, v5

    move v7, v2

    :goto_1
    if-ge v7, v6, :cond_1

    aget v8, v5, v7

    if-ne v8, v4, :cond_0

    return v8

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public static hasHWH264()Z
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 337
    const-string/jumbo v0, "video/avc"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getHWCodecCapability(Ljava/lang/String;Z)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 338
    invoke-static {v0, v3}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getHWCodecCapability(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    return v3
.end method

.method public static hasHWH264(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 332
    const-string/jumbo v0, "video/avc"

    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getHWCodecCapability(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static hasHWVP8(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 322
    const-string/jumbo v0, "video/x-vnd.on2.vp8"

    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getHWCodecCapability(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static hasHWVP9(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 327
    const-string/jumbo v0, "video/x-vnd.on2.vp9"

    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getHWCodecCapability(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static is10BitVP9Profile(I)Z
    .locals 3

    const/4 v0, 0x4

    const/4 v1, 0x1

    if-eq p0, v0, :cond_3

    const/16 v0, 0x8

    if-eq p0, v0, :cond_3

    const/16 v0, 0x1000

    if-eq p0, v0, :cond_3

    const/16 v0, 0x2000

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 386
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_2

    const/16 v0, 0x4000

    if-eq p0, v0, :cond_1

    const v0, 0x8000

    if-ne p0, v0, :cond_2

    :cond_1
    return v1

    :cond_2
    const/4 p0, 0x0

    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method private static isAdaptivePlaybackBlocklisted(Ljava/lang/String;)Z
    .locals 5

    .line 213
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The device ModelID is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HardwareCodecCapability"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    const-string/jumbo v0, "video/avc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string/jumbo v0, "video/avc1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    return v1

    .line 218
    :cond_0
    sget-object p0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "samsung"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    .line 222
    :cond_1
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->adaptivePlaybackBlocklist:[Ljava/lang/String;

    array-length v0, p0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    .line 223
    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method private static isHardwareAccelerated(Landroid/media/MediaCodecInfo;[Ljava/lang/String;)Z
    .locals 5

    .line 177
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    .line 178
    invoke-static {p0}, Landroidx/media3/exoplayer/drm/FrameworkMediaDrm$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/media/MediaCodecInfo;)Z

    move-result p0

    return p0

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    .line 184
    :cond_1
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    .line 185
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method
