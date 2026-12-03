.class public final synthetic Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

.field public final synthetic f$1:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    iput-object p2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda2;->f$1:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda2;->f$1:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->$r8$lambda$XTCo-KtcEJYyUvEAagtRb2NxtLA(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    return-void
.end method
