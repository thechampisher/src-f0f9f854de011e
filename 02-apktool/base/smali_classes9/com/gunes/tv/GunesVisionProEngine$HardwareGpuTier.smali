.class public final enum Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;
.super Ljava/lang/Enum;
.source "GunesVisionProEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GunesVisionProEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HardwareGpuTier"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u000e\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B1\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\rR\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013j\u0002\u0008\u0014j\u0002\u0008\u0015j\u0002\u0008\u0016\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;",
        "",
        "maxProcessLongPx",
        "",
        "maxProcessShortPx",
        "useLiteShader",
        "",
        "fboPoolCapacity",
        "sharpnessScaleCompensation",
        "",
        "<init>",
        "(Ljava/lang/String;IIIZIF)V",
        "getMaxProcessLongPx",
        "()I",
        "getMaxProcessShortPx",
        "getUseLiteShader",
        "()Z",
        "getFboPoolCapacity",
        "getSharpnessScaleCompensation",
        "()F",
        "TV_ULTRA_LITE",
        "TV_BALANCED",
        "FULL_PRO",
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


# static fields
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

.field public static final enum FULL_PRO:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

.field public static final enum TV_BALANCED:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

.field public static final enum TV_ULTRA_LITE:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;


# instance fields
.field private final fboPoolCapacity:I

.field private final maxProcessLongPx:I

.field private final maxProcessShortPx:I

.field private final sharpnessScaleCompensation:F

.field private final useLiteShader:Z


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;
    .locals 3

    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->TV_ULTRA_LITE:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->TV_BALANCED:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->FULL_PRO:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    filled-new-array {v0, v1, v2}, [Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 10

    .line 261
    new-instance v0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    const/4 v6, 0x3

    const/high16 v7, 0x3f800000    # 1.0f

    const-string v1, "TV_ULTRA_LITE"

    const/4 v2, 0x0

    const/16 v3, 0x780

    const/16 v4, 0x438

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;-><init>(Ljava/lang/String;IIIZIF)V

    sput-object v0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->TV_ULTRA_LITE:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    .line 269
    new-instance v1, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    const/4 v7, 0x3

    const/high16 v8, 0x3f800000    # 1.0f

    const-string v2, "TV_BALANCED"

    const/4 v3, 0x1

    const/16 v4, 0x780

    const/16 v5, 0x438

    const/4 v6, 0x1

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;-><init>(Ljava/lang/String;IIIZIF)V

    sput-object v1, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->TV_BALANCED:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    .line 277
    new-instance v2, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    const/4 v8, 0x4

    const/high16 v9, 0x3f800000    # 1.0f

    const-string v3, "FULL_PRO"

    const/4 v4, 0x2

    const/16 v5, 0x780

    const/16 v6, 0x438

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v9}, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;-><init>(Ljava/lang/String;IIIZIF)V

    sput-object v2, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->FULL_PRO:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    invoke-static {}, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->$values()[Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->$VALUES:[Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIZIF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIZIF)V"
        }
    .end annotation

    .line 253
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 254
    iput p3, p0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->maxProcessLongPx:I

    .line 255
    iput p4, p0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->maxProcessShortPx:I

    .line 256
    iput-boolean p5, p0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->useLiteShader:Z

    .line 257
    iput p6, p0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->fboPoolCapacity:I

    .line 258
    iput p7, p0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->sharpnessScaleCompensation:F

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;
    .locals 1

    const-class v0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;
    .locals 1

    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->$VALUES:[Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    return-object v0
.end method


# virtual methods
.method public final getFboPoolCapacity()I
    .locals 1

    .line 257
    iget v0, p0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->fboPoolCapacity:I

    return v0
.end method

.method public final getMaxProcessLongPx()I
    .locals 1

    .line 254
    iget v0, p0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->maxProcessLongPx:I

    return v0
.end method

.method public final getMaxProcessShortPx()I
    .locals 1

    .line 255
    iget v0, p0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->maxProcessShortPx:I

    return v0
.end method

.method public final getSharpnessScaleCompensation()F
    .locals 1

    .line 258
    iget v0, p0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->sharpnessScaleCompensation:F

    return v0
.end method

.method public final getUseLiteShader()Z
    .locals 1

    .line 256
    iget-boolean v0, p0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->useLiteShader:Z

    return v0
.end method
