.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper$1;
.super Ljava/lang/Object;
.source "OfflineLicenseHelper.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DefaultDrmSessionEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;-><init>(Ljava/util/UUID;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/ExoMediaDrm$Provider;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/MediaDrmCallback;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;


# direct methods
.method constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper$1;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDrmKeysLoaded()V
    .locals 1

    .line 135
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper$1;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;)Landroid/os/ConditionVariable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method public onDrmKeysRemoved()V
    .locals 1

    .line 150
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper$1;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;)Landroid/os/ConditionVariable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method public onDrmKeysRestored()V
    .locals 1

    .line 145
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper$1;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;)Landroid/os/ConditionVariable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method public onDrmSessionManagerError(Ljava/lang/Exception;)V
    .locals 0

    .line 140
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper$1;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/OfflineLicenseHelper;)Landroid/os/ConditionVariable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method
