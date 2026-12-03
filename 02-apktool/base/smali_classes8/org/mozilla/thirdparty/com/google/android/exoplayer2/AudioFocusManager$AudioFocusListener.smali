.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;
.super Ljava/lang/Object;
.source "AudioFocusManager.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AudioFocusListener"
.end annotation


# instance fields
.field private final eventHandler:Landroid/os/Handler;

.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;Landroid/os/Handler;)V
    .locals 0

    .line 388
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 389
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;->eventHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method synthetic lambda$onAudioFocusChange$0$org-mozilla-thirdparty-com-google-android-exoplayer2-AudioFocusManager$AudioFocusListener(I)V
    .locals 1

    .line 394
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;I)V

    return-void
.end method

.method public onAudioFocusChange(I)V
    .locals 2

    .line 394
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;->eventHandler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
