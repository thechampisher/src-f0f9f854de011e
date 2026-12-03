.class final Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "DefaultHardwareBufferEffectsPipeline.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->release(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDefaultHardwareBufferEffectsPipeline.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DefaultHardwareBufferEffectsPipeline.kt\nandroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,540:1\n1#2:541\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$release$2"
    f = "DefaultHardwareBufferEffectsPipeline.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;


# direct methods
.method constructor <init>(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;

    iget-object v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-direct {p1, v0, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;-><init>(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 140
    iget v0, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->label:I

    if-nez v0, :cond_5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 141
    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {p1}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getCompositorGlProgram$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/effect/DefaultCompositorGlProgram;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroidx/media3/effect/DefaultCompositorGlProgram;->release()V

    .line 142
    :cond_0
    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$setCompositorGlProgram$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroidx/media3/effect/DefaultCompositorGlProgram;)V

    .line 143
    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {p1}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getExternalCopyGlProgram$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/common/util/GlProgram;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroidx/media3/common/util/GlProgram;->delete()V

    .line 144
    :cond_1
    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {p1, v0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$setExternalCopyGlProgram$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroidx/media3/common/util/GlProgram;)V

    .line 145
    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {p1}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getEglSurface$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroid/opengl/EGLSurface;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object v1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v1}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getEglDisplay$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroid/opengl/EGLDisplay;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-static {v1, p1}, Landroidx/media3/common/util/GlUtil;->destroyEglSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)V

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Required value was null."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 146
    :cond_3
    :goto_0
    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {p1, v0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$setEglSurface$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroid/opengl/EGLSurface;)V

    .line 147
    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {p1}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getEglDisplay$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroid/opengl/EGLDisplay;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object v1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {v1}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$getGlObjectsProvider$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;)Landroidx/media3/common/GlObjectsProvider;

    move-result-object v1

    invoke-interface {v1, p1}, Landroidx/media3/common/GlObjectsProvider;->release(Landroid/opengl/EGLDisplay;)V

    .line 148
    :cond_4
    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {p1, v0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$setEglDisplay$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroid/opengl/EGLDisplay;)V

    .line 149
    iget-object p1, p0, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$release$2;->this$0:Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;

    invoke-static {p1, v0}, Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;->access$setEglContext$p(Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;Landroid/opengl/EGLContext;)V

    .line 150
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 140
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
