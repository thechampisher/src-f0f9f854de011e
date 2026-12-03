.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
.super Ljava/lang/Object;
.source "FormatHolder.java"


# instance fields
.field public drmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession<",
            "*>;"
        }
    .end annotation
.end field

.field public format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field public includesDrmSession:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->includesDrmSession:Z

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->drmSession:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSession;

    .line 41
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-void
.end method
