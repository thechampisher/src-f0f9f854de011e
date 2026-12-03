.class public final Lcom/gunes/tv/VoiceSearchRecognizer;
.super Ljava/lang/Object;
.source "VoiceSearchRecognizer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VoiceSearchRecognizer$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVoiceSearchRecognizer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VoiceSearchRecognizer.kt\ncom/gunes/tv/VoiceSearchRecognizer\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,151:1\n1#2:152\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006*\u0001!\u0008\u0007\u0018\u0000 *2\u00020\u0001:\u0001*B\u0088\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00126\u0010\u0007\u001a2\u0012\u0013\u0012\u00110\u0005\u00a2\u0006\u000c\u0008\t\u0012\u0008\u0008\n\u0012\u0004\u0008\u0008(\u000b\u0012\u0013\u0012\u00110\u000c\u00a2\u0006\u000c\u0008\t\u0012\u0008\u0008\n\u0012\u0004\u0008\u0008(\r\u0012\u0004\u0012\u00020\u000e0\u0008\u0012\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0010\u0012!\u0010\u0011\u001a\u001d\u0012\u0013\u0012\u00110\u000c\u00a2\u0006\u000c\u0008\t\u0012\u0008\u0008\n\u0012\u0004\u0008\u0008(\u0013\u0012\u0004\u0012\u00020\u000e0\u0012\u00a2\u0006\u0004\u0008\u0014\u0010\u0015J\u0006\u0010\u001e\u001a\u00020\u000eJ\u0006\u0010\u001f\u001a\u00020\u000eJ\u0012\u0010#\u001a\u00020\u00052\u0008\u0010$\u001a\u0004\u0018\u00010%H\u0002J\u0008\u0010&\u001a\u00020\u000eH\u0002J\u0008\u0010\'\u001a\u00020\u000eH\u0002J\u0010\u0010(\u001a\u00020\u000e2\u0006\u0010)\u001a\u00020\u000cH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R>\u0010\u0007\u001a2\u0012\u0013\u0012\u00110\u0005\u00a2\u0006\u000c\u0008\t\u0012\u0008\u0008\n\u0012\u0004\u0008\u0008(\u000b\u0012\u0013\u0012\u00110\u000c\u00a2\u0006\u000c\u0008\t\u0012\u0008\u0008\n\u0012\u0004\u0008\u0008(\r\u0012\u0004\u0012\u00020\u000e0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R)\u0010\u0011\u001a\u001d\u0012\u0013\u0012\u00110\u000c\u00a2\u0006\u000c\u0008\t\u0012\u0008\u0008\n\u0012\u0004\u0008\u0008(\u0013\u0012\u0004\u0012\u00020\u000e0\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u00020!X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\"\u00a8\u0006+"
    }
    d2 = {
        "Lcom/gunes/tv/VoiceSearchRecognizer;",
        "",
        "context",
        "Landroid/content/Context;",
        "prompt",
        "",
        "tag",
        "onQuery",
        "Lkotlin/Function2;",
        "Lkotlin/ParameterName;",
        "name",
        "query",
        "",
        "saveToHistory",
        "",
        "onUnavailable",
        "Lkotlin/Function0;",
        "onListeningChanged",
        "Lkotlin/Function1;",
        "listening",
        "<init>",
        "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V",
        "handler",
        "Landroid/os/Handler;",
        "recognizer",
        "Landroid/speech/SpeechRecognizer;",
        "bestQuery",
        "finished",
        "stopRunnable",
        "Ljava/lang/Runnable;",
        "start",
        "destroy",
        "listener",
        "com/gunes/tv/VoiceSearchRecognizer$listener$1",
        "Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;",
        "extractQuery",
        "bundle",
        "Landroid/os/Bundle;",
        "finishWithBestQuery",
        "cleanup",
        "setListening",
        "value",
        "Companion",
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
.field public static final $stable:I

.field private static final Companion:Lcom/gunes/tv/VoiceSearchRecognizer$Companion;

.field private static final FINALIZE_DELAY_MS:J = 0x96L

.field private static final PARTIAL_SETTLE_MS:J = 0x384L


# instance fields
.field private bestQuery:Ljava/lang/String;

.field private final context:Landroid/content/Context;

.field private finished:Z

.field private final handler:Landroid/os/Handler;

.field private final listener:Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;

.field private listening:Z

.field private final onListeningChanged:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onQuery:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onUnavailable:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final prompt:Ljava/lang/String;

.field private recognizer:Landroid/speech/SpeechRecognizer;

.field private final stopRunnable:Ljava/lang/Runnable;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$cCYf7j5HMxoF-rRC25foaPVHt54(Lcom/gunes/tv/VoiceSearchRecognizer;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VoiceSearchRecognizer;->stopRunnable$lambda$0(Lcom/gunes/tv/VoiceSearchRecognizer;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/VoiceSearchRecognizer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/VoiceSearchRecognizer$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/VoiceSearchRecognizer;->Companion:Lcom/gunes/tv/VoiceSearchRecognizer$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/VoiceSearchRecognizer;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/String;",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "prompt"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "tag"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onQuery"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onUnavailable"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onListeningChanged"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->context:Landroid/content/Context;

    .line 13
    iput-object p2, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->prompt:Ljava/lang/String;

    .line 14
    iput-object p3, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->tag:Ljava/lang/String;

    .line 15
    iput-object p4, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->onQuery:Lkotlin/jvm/functions/Function2;

    .line 16
    iput-object p5, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->onUnavailable:Lkotlin/jvm/functions/Function0;

    .line 17
    iput-object p6, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->onListeningChanged:Lkotlin/jvm/functions/Function1;

    .line 20
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->handler:Landroid/os/Handler;

    .line 22
    const-string p1, ""

    iput-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->bestQuery:Ljava/lang/String;

    .line 26
    new-instance p1, Lcom/gunes/tv/VoiceSearchRecognizer$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/gunes/tv/VoiceSearchRecognizer$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VoiceSearchRecognizer;)V

    iput-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->stopRunnable:Ljava/lang/Runnable;

    .line 61
    new-instance p1, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;-><init>(Lcom/gunes/tv/VoiceSearchRecognizer;)V

    iput-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->listener:Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;

    return-void
.end method

.method public static final synthetic access$cleanup(Lcom/gunes/tv/VoiceSearchRecognizer;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/gunes/tv/VoiceSearchRecognizer;->cleanup()V

    return-void
.end method

.method public static final synthetic access$extractQuery(Lcom/gunes/tv/VoiceSearchRecognizer;Landroid/os/Bundle;)Ljava/lang/String;
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lcom/gunes/tv/VoiceSearchRecognizer;->extractQuery(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$finishWithBestQuery(Lcom/gunes/tv/VoiceSearchRecognizer;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/gunes/tv/VoiceSearchRecognizer;->finishWithBestQuery()V

    return-void
.end method

.method public static final synthetic access$getBestQuery$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Ljava/lang/String;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->bestQuery:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getHandler$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Landroid/os/Handler;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$getOnQuery$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Lkotlin/jvm/functions/Function2;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->onQuery:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public static final synthetic access$getOnUnavailable$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Lkotlin/jvm/functions/Function0;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->onUnavailable:Lkotlin/jvm/functions/Function0;

    return-object p0
.end method

.method public static final synthetic access$getStopRunnable$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Ljava/lang/Runnable;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->stopRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static final synthetic access$getTag$p(Lcom/gunes/tv/VoiceSearchRecognizer;)Ljava/lang/String;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$setBestQuery$p(Lcom/gunes/tv/VoiceSearchRecognizer;Ljava/lang/String;)V
    .locals 0

    .line 11
    iput-object p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->bestQuery:Ljava/lang/String;

    return-void
.end method

.method private final cleanup()V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->stopRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    .line 134
    iput-boolean v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->finished:Z

    .line 135
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->recognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V

    :cond_0
    const/4 v0, 0x0

    .line 136
    iput-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->recognizer:Landroid/speech/SpeechRecognizer;

    const/4 v0, 0x0

    .line 137
    invoke-direct {p0, v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->setListening(Z)V

    return-void
.end method

.method private final extractQuery(Landroid/os/Bundle;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 119
    const-string/jumbo v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 118
    check-cast p1, Ljava/util/List;

    .line 120
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 118
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    .line 122
    const-string p1, ""

    :cond_1
    return-object p1
.end method

.method private final finishWithBestQuery()V
    .locals 3

    .line 126
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->bestQuery:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->onQuery:Lkotlin/jvm/functions/Function2;

    iget-object v1, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->bestQuery:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/VoiceSearchRecognizer;->cleanup()V

    return-void
.end method

.method private final setListening(Z)V
    .locals 1

    .line 141
    iget-boolean v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->listening:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 142
    :cond_0
    iput-boolean p1, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->listening:Z

    .line 143
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->onListeningChanged:Lkotlin/jvm/functions/Function1;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final stopRunnable$lambda$0(Lcom/gunes/tv/VoiceSearchRecognizer;)V
    .locals 3

    .line 27
    iget-boolean v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->finished:Z

    if-nez v0, :cond_1

    .line 28
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->recognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->stopListening()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 29
    :goto_1
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 30
    iget-object v1, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->tag:Ljava/lang/String;

    const-string v2, "Could not stop voice recognizer cleanly"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 31
    invoke-direct {p0}, Lcom/gunes/tv/VoiceSearchRecognizer;->finishWithBestQuery()V

    :cond_1
    return-void
.end method


# virtual methods
.method public final destroy()V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->stopRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    .line 54
    iput-boolean v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->finished:Z

    .line 55
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->recognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->cancel()V

    .line 56
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->recognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V

    :cond_1
    const/4 v0, 0x0

    .line 57
    iput-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->recognizer:Landroid/speech/SpeechRecognizer;

    const/4 v0, 0x0

    .line 58
    invoke-direct {p0, v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->setListening(Z)V

    return-void
.end method

.method public final start()V
    .locals 4

    .line 37
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->isRecognitionAvailable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 38
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->onUnavailable:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void

    .line 42
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/VoiceSearchRecognizer;->destroy()V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->finished:Z

    .line 44
    const-string v0, ""

    iput-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->bestQuery:Ljava/lang/String;

    .line 45
    iget-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->createSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    .line 46
    iget-object v1, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->listener:Lcom/gunes/tv/VoiceSearchRecognizer$listener$1;

    check-cast v1, Landroid/speech/RecognitionListener;

    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V

    .line 47
    sget-object v1, Lcom/gunes/tv/VoiceSearchIntentFactory;->INSTANCE:Lcom/gunes/tv/VoiceSearchIntentFactory;

    iget-object v2, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->prompt:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/VoiceSearchIntentFactory;->create(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->startListening(Landroid/content/Intent;)V

    .line 45
    iput-object v0, p0, Lcom/gunes/tv/VoiceSearchRecognizer;->recognizer:Landroid/speech/SpeechRecognizer;

    const/4 v0, 0x1

    .line 49
    invoke-direct {p0, v0}, Lcom/gunes/tv/VoiceSearchRecognizer;->setListening(Z)V

    return-void
.end method
