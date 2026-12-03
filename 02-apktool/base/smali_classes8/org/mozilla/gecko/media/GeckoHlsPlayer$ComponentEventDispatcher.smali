.class public final Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;
.super Ljava/lang/Object;
.source "GeckoHlsPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoHlsPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ComponentEventDispatcher"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;


# direct methods
.method public static synthetic $r8$lambda$-7adKzu3GqXoxIHFGJFuwCJmFdw(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->lambda$onVideoInputFormatChanged$1(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WJpeElhS4U6Wbbc0sD45xUMzKac(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;I)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->lambda$onDataArrived$0(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$XTCo-KtcEJYyUvEAagtRb2NxtLA(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->lambda$onAudioInputFormatChanged$2(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onAudioInputFormatChanged$2(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 1

    .line 280
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmComponentListener(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->onAudioInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    return-void
.end method

.method private synthetic lambda$onDataArrived$0(I)V
    .locals 1

    .line 262
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmComponentListener(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->onDataArrived(I)V

    return-void
.end method

.method private synthetic lambda$onVideoInputFormatChanged$1(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 1

    .line 271
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmComponentListener(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->onVideoInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    return-void
.end method


# virtual methods
.method public onAudioInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 2

    .line 277
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmComponentListener(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$smassertTrue(Z)V

    .line 279
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmComponentListener(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 280
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    invoke-static {v0, v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$mrunOnPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public onDataArrived(I)V
    .locals 2

    .line 259
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmComponentListener(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$smassertTrue(Z)V

    .line 261
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmComponentListener(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 262
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;I)V

    invoke-static {v0, v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$mrunOnPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public onVideoInputFormatChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 2

    .line 268
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmComponentListener(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$smassertTrue(Z)V

    .line 270
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmComponentListener(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 271
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    invoke-static {v0, v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$mrunOnPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method
