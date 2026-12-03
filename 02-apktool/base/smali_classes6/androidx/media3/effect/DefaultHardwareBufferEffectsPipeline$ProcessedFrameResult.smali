.class final Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;
.super Ljava/lang/Object;
.source "DefaultHardwareBufferEffectsPipeline.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProcessedFrameResult"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000e\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\u0011\u0010\u000e\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005H\u00c6\u0003J%\u0010\u000f\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0010\u0008\u0002\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005H\u00c6\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0013\u001a\u00020\u0014H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0019\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0017"
    }
    d2 = {
        "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;",
        "",
        "outputFrame",
        "Landroidx/media3/effect/HardwareBufferFrame;",
        "inputReleaseFences",
        "",
        "Landroidx/media3/common/video/SyncFenceWrapper;",
        "<init>",
        "(Landroidx/media3/effect/HardwareBufferFrame;Ljava/util/List;)V",
        "getOutputFrame",
        "()Landroidx/media3/effect/HardwareBufferFrame;",
        "getInputReleaseFences",
        "()Ljava/util/List;",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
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


# instance fields
.field private final inputReleaseFences:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/common/video/SyncFenceWrapper;",
            ">;"
        }
    .end annotation
.end field

.field private final outputFrame:Landroidx/media3/effect/HardwareBufferFrame;


# direct methods
.method public constructor <init>(Landroidx/media3/effect/HardwareBufferFrame;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            "Ljava/util/List<",
            "Landroidx/media3/common/video/SyncFenceWrapper;",
            ">;)V"
        }
    .end annotation

    const-string v0, "outputFrame"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inputReleaseFences"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 496
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 497
    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    .line 498
    iput-object p2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->inputReleaseFences:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;Landroidx/media3/effect/HardwareBufferFrame;Ljava/util/List;ILjava/lang/Object;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->inputReleaseFences:Ljava/util/List;

    :cond_1
    invoke-virtual {p0, p1, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->copy(Landroidx/media3/effect/HardwareBufferFrame;Ljava/util/List;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroidx/media3/effect/HardwareBufferFrame;
    .locals 1

    iget-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    return-object v0
.end method

.method public final component2()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/media3/common/video/SyncFenceWrapper;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->inputReleaseFences:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Landroidx/media3/effect/HardwareBufferFrame;Ljava/util/List;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/effect/HardwareBufferFrame;",
            "Ljava/util/List<",
            "Landroidx/media3/common/video/SyncFenceWrapper;",
            ">;)",
            "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;"
        }
    .end annotation

    const-string v0, "outputFrame"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inputReleaseFences"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;

    invoke-direct {v0, p1, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;-><init>(Landroidx/media3/effect/HardwareBufferFrame;Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;

    iget-object v1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    iget-object v3, p1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->inputReleaseFences:Ljava/util/List;

    iget-object p1, p1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->inputReleaseFences:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getInputReleaseFences()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/media3/common/video/SyncFenceWrapper;",
            ">;"
        }
    .end annotation

    .line 498
    iget-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->inputReleaseFences:Ljava/util/List;

    return-object v0
.end method

.method public final getOutputFrame()Landroidx/media3/effect/HardwareBufferFrame;
    .locals 1

    .line 497
    iget-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    invoke-virtual {v0}, Landroidx/media3/effect/HardwareBufferFrame;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->inputReleaseFences:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ProcessedFrameResult(outputFrame="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->outputFrame:Landroidx/media3/effect/HardwareBufferFrame;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", inputReleaseFences="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;->inputReleaseFences:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
