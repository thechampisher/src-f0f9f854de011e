.class final Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;
.super Ljava/lang/Object;
.source "GeckoHlsPlayer.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoHlsPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SourceEventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Lorg/mozilla/gecko/media/GeckoHlsPlayer-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    return-void
.end method


# virtual methods
.method public onLoadStarted(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;)V
    .locals 0

    .line 236
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$misPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$smassertTrue(Z)V

    .line 238
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    monitor-enter p1

    .line 239
    :try_start_0
    iget p2, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$MediaLoadData;->dataType:I

    const/4 p4, 0x1

    if-eq p2, p4, :cond_0

    .line 241
    monitor-exit p1

    return-void

    .line 243
    :cond_0
    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmResourceCallbacks(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    move-result-object p2

    if-eqz p2, :cond_2

    iget-object p2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;->uri:Landroid/net/Uri;

    if-eqz p2, :cond_2

    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmReleasing(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    .line 250
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$SourceEventListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmResourceCallbacks(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    move-result-object p2

    iget-object p3, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$LoadEventInfo;->uri:Landroid/net/Uri;

    invoke-virtual {p3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onLoad(Ljava/lang/String;)V

    .line 251
    monitor-exit p1

    return-void

    .line 244
    :cond_2
    :goto_0
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    .line 251
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method
