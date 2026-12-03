.class public final Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;
.super Ljava/lang/Object;
.source "DefaultHardwareBufferEffectsPipeline.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0008\u0005\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001f\u0010\t\u001a\u00020\u00082\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0006H\u0007\u00a2\u0006\u0004\u0008\t\u0010\nJ3\u0010\t\u001a\u00020\u00082\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u00062\u0012\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000bH\u0007\u00a2\u0006\u0004\u0008\t\u0010\u000fR\u0014\u0010\u0011\u001a\u00020\u00108\u0002X\u0082T\u00a2\u0006\u0006\n\u0004\u0008\u0011\u0010\u0012R\u001c\u0010\u0015\u001a\n \u0014*\u0004\u0018\u00010\u00130\u00138\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008\u0015\u0010\u0016\u00a8\u0006\u0017"
    }
    d2 = {
        "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;",
        "",
        "<init>",
        "()V",
        "Landroid/content/Context;",
        "context",
        "Landroidx/media3/effect/HardwareBufferJniWrapper;",
        "hardwareBufferJniWrapper",
        "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;",
        "create",
        "(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;",
        "Lkotlin/Function1;",
        "Landroidx/media3/effect/HardwareBufferFrame;",
        "Landroidx/media3/common/OverlaySettings;",
        "overlaySettingsProvider",
        "(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;",
        "",
        "TIMEOUT_MS",
        "J",
        "j$/time/Duration",
        "kotlin.jvm.PlatformType",
        "FENCE_TIMEOUT",
        "Lj$/time/Duration;",
        "lib-effect"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic $r8$lambda$NVnNilcCyFxlSPOqTFby1iS1deU(Landroidx/media3/effect/HardwareBufferFrame;)Landroidx/media3/effect/StaticOverlaySettings;
    .locals 0

    invoke-static {p0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;->create$lambda$0(Landroidx/media3/effect/HardwareBufferFrame;)Landroidx/media3/effect/StaticOverlaySettings;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>()V
    .locals 0

    .line 501
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;-><init>()V

    return-void
.end method

.method private static final create$lambda$0(Landroidx/media3/effect/HardwareBufferFrame;)Landroidx/media3/effect/StaticOverlaySettings;
    .locals 1

    const-string v0, "<unused var>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 517
    new-instance p0, Landroidx/media3/effect/StaticOverlaySettings$Builder;

    invoke-direct {p0}, Landroidx/media3/effect/StaticOverlaySettings$Builder;-><init>()V

    invoke-virtual {p0}, Landroidx/media3/effect/StaticOverlaySettings$Builder;->build()Landroidx/media3/effect/StaticOverlaySettings;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final create(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hardwareBufferJniWrapper"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion$$ExternalSyntheticLambda0;-><init>()V

    .line 519
    invoke-virtual {p0, p1, p2, v0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;->create(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    move-result-object p1

    return-object p1
.end method

.method public final create(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/media3/effect/HardwareBufferJniWrapper;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            "+",
            "Landroidx/media3/common/OverlaySettings;",
            ">;)",
            "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hardwareBufferJniWrapper"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "overlaySettingsProvider"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 532
    new-instance v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, p3, v1}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;-><init>(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method
