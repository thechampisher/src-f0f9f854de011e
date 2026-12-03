.class final Landroidx/media3/cast/CastUtils;
.super Ljava/lang/Object;
.source "CastUtils.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLogString(I)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_6

    const/16 v0, 0x834

    if-eq p0, v0, :cond_5

    const/16 v0, 0x837

    if-eq p0, v0, :cond_4

    const/4 v0, 0x7

    if-eq p0, v0, :cond_3

    const/16 v0, 0x8

    if-eq p0, v0, :cond_2

    const/16 v0, 0x898

    if-eq p0, v0, :cond_1

    const/16 v0, 0x899

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    .line 108
    invoke-static {p0}, Lcom/google/android/gms/cast/CastStatusCodes;->getStatusCodeString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 90
    :pswitch_0
    const-string p0, "A message could not be sent because there is not enough room in the send buffer at this time."

    return-object p0

    .line 93
    :pswitch_1
    const-string p0, "A message could not be sent because it is too large."

    return-object p0

    .line 71
    :pswitch_2
    const-string p0, "A requested application is not currently running."

    return-object p0

    .line 69
    :pswitch_3
    const-string p0, "A requested application could not be found."

    return-object p0

    .line 97
    :pswitch_4
    const-string p0, "The request was disallowed and could not be completed."

    return-object p0

    .line 75
    :pswitch_5
    const-string p0, "An in-progress request has been canceled, most likely because another action has preempted it."

    return-object p0

    .line 88
    :pswitch_6
    const-string p0, "An invalid request was made."

    return-object p0

    .line 73
    :pswitch_7
    const-string p0, "Authentication failure."

    return-object p0

    .line 104
    :pswitch_8
    const-string p0, "An operation has timed out."

    return-object p0

    .line 86
    :pswitch_9
    const-string p0, "A blocking call was interrupted while waiting and did not run to completion."

    return-object p0

    .line 106
    :pswitch_a
    const-string p0, "An unknown, unexpected error has occurred."

    return-object p0

    .line 80
    :cond_0
    const-string p0, "The Cast Remote Display service was disconnected."

    return-object p0

    .line 78
    :cond_1
    const-string p0, "The Cast Remote Display service could not be created."

    return-object p0

    .line 84
    :cond_2
    const-string p0, "An internal error has occurred."

    return-object p0

    .line 95
    :cond_3
    const-string p0, "Network I/O error."

    return-object p0

    .line 99
    :cond_4
    const-string p0, "The request\'s progress is no longer being tracked because another request of the same type has been made before the first request completed."

    return-object p0

    .line 82
    :cond_5
    const-string p0, "The in-progress request failed."

    return-object p0

    .line 102
    :cond_6
    const-string p0, "Success."

    return-object p0

    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x7d0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getStreamDurationUs(Lcom/google/android/gms/cast/MediaInfo;)J
    .locals 6

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    if-nez p0, :cond_0

    return-wide v0

    .line 54
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/cast/MediaInfo;->getStreamDuration()J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long p0, v2, v4

    if-eqz p0, :cond_1

    .line 55
    invoke-static {v2, v3}, Landroidx/media3/common/util/Util;->msToUs(J)J

    move-result-wide v0

    :cond_1
    return-wide v0
.end method

.method private static getUnknownMimeTypeForTrackType(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 168
    :cond_0
    const-string/jumbo p0, "text/x-unknown"

    return-object p0

    .line 170
    :cond_1
    const-string/jumbo p0, "video/x-unknown"

    return-object p0

    .line 166
    :cond_2
    const-string p0, "audio/x-unknown"

    return-object p0
.end method

.method public static mediaTrackToTrackGroup(ILcom/google/android/gms/cast/MediaTrack;)Landroidx/media3/common/TrackGroup;
    .locals 3

    .line 120
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1}, Lcom/google/android/gms/cast/MediaTrack;->getId()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "item=%d,track=%d"

    invoke-static {v0, p0}, Landroidx/media3/common/util/Util;->formatInvariant(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 121
    invoke-virtual {p1}, Lcom/google/android/gms/cast/MediaTrack;->getContentType()Ljava/lang/String;

    move-result-object v0

    .line 122
    invoke-virtual {p1}, Lcom/google/android/gms/cast/MediaTrack;->getType()I

    move-result v1

    invoke-static {v1}, Landroidx/media3/cast/CastUtils;->toMedia3TrackType(I)I

    move-result v1

    .line 123
    invoke-static {v0}, Landroidx/media3/common/MimeTypes;->getTrackType(Ljava/lang/String;)I

    move-result v2

    if-eq v1, v2, :cond_0

    .line 126
    invoke-static {v1}, Landroidx/media3/cast/CastUtils;->getUnknownMimeTypeForTrackType(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    move-object v0, v1

    .line 131
    :cond_0
    new-instance v1, Landroidx/media3/common/Format$Builder;

    invoke-direct {v1}, Landroidx/media3/common/Format$Builder;-><init>()V

    .line 133
    invoke-virtual {p1}, Lcom/google/android/gms/cast/MediaTrack;->getContentId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/media3/common/Format$Builder;->setId(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 134
    invoke-virtual {v1, v0}, Landroidx/media3/common/Format$Builder;->setContainerMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    .line 135
    invoke-virtual {p1}, Lcom/google/android/gms/cast/MediaTrack;->getLanguage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/media3/common/Format$Builder;->setLanguage(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    .line 136
    invoke-virtual {p1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object p1

    .line 137
    new-instance v0, Landroidx/media3/common/TrackGroup;

    const/4 v1, 0x1

    new-array v1, v1, [Landroidx/media3/common/Format;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-direct {v0, p0, v1}, Landroidx/media3/common/TrackGroup;-><init>(Ljava/lang/String;[Landroidx/media3/common/Format;)V

    return-object v0
.end method

.method private static toMedia3TrackType(I)I
    .locals 3

    const/4 v0, 0x3

    const/4 v1, 0x1

    if-eq p0, v1, :cond_2

    const/4 v2, 0x2

    if-eq p0, v2, :cond_1

    if-eq p0, v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    return v2

    :cond_1
    return v1

    :cond_2
    return v0
.end method

.method public static verifyMainThread()V
    .locals 2

    .line 40
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Landroidx/core/util/Preconditions;->checkState(Z)V

    return-void
.end method
