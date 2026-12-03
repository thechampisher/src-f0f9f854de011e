.class public final Lcom/gunes/tv/SmartSeekManager;
.super Ljava/lang/Object;
.source "SmartSeekManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/SmartSeekManager$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSmartSeekManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SmartSeekManager.kt\ncom/gunes/tv/SmartSeekManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,856:1\n1#2:857\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00a3\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u00089*\u0001T\u0008\u0007\u0018\u0000 \u008b\u00012\u00020\u0001:\u0002\u008b\u0001Bu\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012H\u0008\u0002\u0010\u0008\u001aB\u0012\u0013\u0012\u00110\n\u00a2\u0006\u000c\u0008\u000b\u0012\u0008\u0008\u000c\u0012\u0004\u0008\u0008(\r\u0012!\u0012\u001f\u0012\u0006\u0012\u0004\u0018\u00010\u000f\u0012\u0004\u0012\u00020\u00100\u000e\u00a2\u0006\u000c\u0008\u000b\u0012\u0008\u0008\u000c\u0012\u0004\u0008\u0008(\u0011\u0012\u0004\u0012\u00020\u0010\u0018\u00010\t\u0012\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0013\u00a2\u0006\u0004\u0008\u0014\u0010\u0015J\u0010\u0010Z\u001a\u00020\u00102\u0008\u0010[\u001a\u0004\u0018\u00010NJ\u000e\u0010\\\u001a\u00020A2\u0006\u0010]\u001a\u00020AJ\u0006\u0010^\u001a\u00020AJ\u000e\u0010_\u001a\u00020\u00102\u0006\u0010]\u001a\u00020AJ\u000e\u0010`\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\nJ\u000e\u0010a\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\nJ\u0006\u0010b\u001a\u00020\u0010J\u0006\u0010c\u001a\u00020AJ\u0006\u0010d\u001a\u00020\u0010J\u0006\u0010e\u001a\u00020AJ\u0010\u0010f\u001a\u00020\u00102\u0006\u0010g\u001a\u00020>H\u0002J\u0010\u0010h\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\nH\u0002J\u0010\u0010i\u001a\u00020\u00102\u0006\u0010j\u001a\u00020\nH\u0002J\u0008\u0010k\u001a\u00020\u0010H\u0002J\u0010\u0010l\u001a\u00020>2\u0006\u0010m\u001a\u00020\nH\u0002J\u0008\u0010n\u001a\u00020AH\u0002J\u0010\u0010o\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\nH\u0002J\u0008\u0010p\u001a\u00020\u0010H\u0002J\u0010\u0010q\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\nH\u0002J\u0008\u0010r\u001a\u00020\u0010H\u0002J \u0010s\u001a\u00020\u00102\u0006\u0010t\u001a\u00020\n2\u0006\u0010u\u001a\u00020\n2\u0006\u0010v\u001a\u00020\nH\u0002J\u0008\u0010w\u001a\u00020\u0010H\u0002J\u0018\u0010x\u001a\u00020\u00102\u0006\u0010]\u001a\u00020A2\u0006\u0010y\u001a\u00020AH\u0002J\u0008\u0010z\u001a\u00020\u0010H\u0002J\u0008\u0010{\u001a\u00020\u0010H\u0002J\u0018\u0010|\u001a\u00020\u00102\u0006\u0010}\u001a\u00020\n2\u0006\u0010]\u001a\u00020AH\u0002J\u0010\u0010~\u001a\u00020\u00102\u0006\u0010\u007f\u001a\u00020\nH\u0002J\u0014\u0010\u0080\u0001\u001a\u00020\u00102\t\u0010\u0081\u0001\u001a\u0004\u0018\u00010\u001eH\u0002J\t\u0010\u0082\u0001\u001a\u00020\u0010H\u0002J\u0014\u0010\u0083\u0001\u001a\u00020\u00102\t\u0010\u0084\u0001\u001a\u0004\u0018\u00010!H\u0002J\u0012\u0010\u0085\u0001\u001a\u00020>2\u0007\u0010\u0086\u0001\u001a\u00020>H\u0002J\u0012\u0010\u0087\u0001\u001a\u00020N2\u0007\u0010\u0088\u0001\u001a\u00020\nH\u0002J\u0012\u0010\u0089\u0001\u001a\u00020N2\u0007\u0010\u0088\u0001\u001a\u00020\nH\u0002J\t\u0010\u008a\u0001\u001a\u00020NH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000RN\u0010\u0008\u001aB\u0012\u0013\u0012\u00110\n\u00a2\u0006\u000c\u0008\u000b\u0012\u0008\u0008\u000c\u0012\u0004\u0008\u0008(\r\u0012!\u0012\u001f\u0012\u0006\u0012\u0004\u0018\u00010\u000f\u0012\u0004\u0012\u00020\u00100\u000e\u00a2\u0006\u000c\u0008\u000b\u0012\u0008\u0008\u000c\u0012\u0004\u0008\u0008(\u0011\u0012\u0004\u0012\u00020\u0010\u0018\u00010\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0016\u001a\u00020\n8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0017\u0010\u0018R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010$\u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010%\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010&\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\'\u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010(\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010*\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010,X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010.\u001a\u0004\u0018\u00010/X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00102\u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00103\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00104\u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00105\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00106\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00107\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00108\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00109\u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020;X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020>X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020>X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010C\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010F\u001a\u00020>X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010G\u001a\u0004\u0018\u00010HX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010I\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010J\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010K\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010L\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010M\u001a\u0004\u0018\u00010NX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010O\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010P\u001a\u00020QX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010R\u001a\u00020QX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010S\u001a\u00020TX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010UR\u000e\u0010V\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010W\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010XR\u000e\u0010Y\u001a\u00020QX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u008c\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/SmartSeekManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "player",
        "Landroidx/media3/exoplayer/ExoPlayer;",
        "overlayContainer",
        "Landroid/view/ViewGroup;",
        "onThumbnailRequest",
        "Lkotlin/Function2;",
        "",
        "Lkotlin/ParameterName;",
        "name",
        "positionMs",
        "Lkotlin/Function1;",
        "Landroid/graphics/Bitmap;",
        "",
        "callback",
        "thumbnailProvider",
        "Lcom/gunes/tv/SeekThumbnailProvider;",
        "<init>",
        "(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/SeekThumbnailProvider;)V",
        "doubleTapSeekMs",
        "getDoubleTapSeekMs",
        "()J",
        "overlayRoot",
        "Landroid/view/View;",
        "rewindContainer",
        "forwardContainer",
        "rewindIcon",
        "Landroid/widget/ImageView;",
        "forwardIcon",
        "rewindSecondsText",
        "Landroid/widget/TextView;",
        "forwardSecondsText",
        "rewindPositionText",
        "forwardPositionText",
        "totalInfoContainer",
        "totalInfoIcon",
        "totalInfoText",
        "thumbnailContainer",
        "thumbnailFrameBox",
        "thumbnailPosterBg",
        "thumbnailTexture",
        "Landroid/view/TextureView;",
        "thumbnailImage",
        "thumbnailLoading",
        "Landroid/widget/ProgressBar;",
        "thumbnailPill",
        "thumbnailTime",
        "thumbnailDelta",
        "timelineContainer",
        "timelineCurrentTime",
        "timelineTrackContainer",
        "timelinePlayedBar",
        "timelineTargetBar",
        "timelineThumb",
        "timelineDurationTime",
        "handler",
        "Landroid/os/Handler;",
        "seekKeyDownTime",
        "currentSeekStep",
        "",
        "seekDirection",
        "isKeyHeld",
        "",
        "isTimeBarScrubbing",
        "accumulatedSeekMs",
        "sessionStartPosition",
        "currentTargetPosition",
        "tapCount",
        "currentActiveAnimator",
        "Landroid/animation/AnimatorSet;",
        "isOverlayHiding",
        "isSeekActive",
        "isPlayerPausedByUs",
        "hasRenderedFrameInSession",
        "currentPosterUrl",
        "",
        "shouldResumeAfterSeek",
        "hideOverlayRunnable",
        "Ljava/lang/Runnable;",
        "commitSeekRunnable",
        "repeatSeekRunnable",
        "com/gunes/tv/SmartSeekManager$repeatSeekRunnable$1",
        "Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;",
        "lastThumbnailRequestMs",
        "pendingThumbnailPositionMs",
        "Ljava/lang/Long;",
        "pendingThumbnailRunnable",
        "setPosterUrl",
        "posterUrl",
        "onSeekKeyDown",
        "forward",
        "onSeekKeyUp",
        "onDoubleTapSeek",
        "onTimeBarScrubStart",
        "onTimeBarScrubMove",
        "onTimeBarScrubStop",
        "isSeekRelatedError",
        "release",
        "isSeeking",
        "startNewSeekSession",
        "direction",
        "primeInitialPreviewFrame",
        "accumulateSeek",
        "amountMs",
        "doCommitSeek",
        "calculateSeekStep",
        "holdDurationMs",
        "canShowVisualPreviewBox",
        "updateThumbnailPreview",
        "flushPendingThumbnailRequest",
        "dispatchThumbnailRequest",
        "updateDeltaPill",
        "updateTimelineAndCardPosition",
        "targetPosMs",
        "startPosMs",
        "durationMs",
        "inflateOverlay",
        "showOverlay",
        "isScrubBarOnly",
        "cancelHideAnimation",
        "fadeOutOverlay",
        "updateOverlayUI",
        "seekStepMs",
        "updateTotalInfo",
        "currentPositionMs",
        "animateIcon",
        "iconView",
        "animateStepChange",
        "animateTextPop",
        "tv",
        "dpToPx",
        "dp",
        "formatTime",
        "ms",
        "formatSeekDuration",
        "formatTotalSeek",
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

.field private static final COMMIT_DELAY_MS:J = 0x190L

.field public static final Companion:Lcom/gunes/tv/SmartSeekManager$Companion;

.field private static final OVERLAY_HIDE_DELAY:J = 0x3e8L

.field private static final REPEAT_SEEK_INTERVAL:J = 0x104L

.field private static final SEEK_STEPS_MS:[J

.field private static final STEP_THRESHOLDS_MS:[J

.field private static final TAG:Ljava/lang/String; = "SmartSeekDebug"

.field private static final THUMBNAIL_REQUEST_INTERVAL_MS:J = 0x32L


# instance fields
.field private accumulatedSeekMs:J

.field private final commitSeekRunnable:Ljava/lang/Runnable;

.field private final context:Landroid/content/Context;

.field private currentActiveAnimator:Landroid/animation/AnimatorSet;

.field private currentPosterUrl:Ljava/lang/String;

.field private currentSeekStep:I

.field private currentTargetPosition:J

.field private forwardContainer:Landroid/view/View;

.field private forwardIcon:Landroid/widget/ImageView;

.field private forwardPositionText:Landroid/widget/TextView;

.field private forwardSecondsText:Landroid/widget/TextView;

.field private final handler:Landroid/os/Handler;

.field private hasRenderedFrameInSession:Z

.field private final hideOverlayRunnable:Ljava/lang/Runnable;

.field private isKeyHeld:Z

.field private isOverlayHiding:Z

.field private isPlayerPausedByUs:Z

.field private isSeekActive:Z

.field private isTimeBarScrubbing:Z

.field private lastThumbnailRequestMs:J

.field private final onThumbnailRequest:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/Long;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final overlayContainer:Landroid/view/ViewGroup;

.field private overlayRoot:Landroid/view/View;

.field private pendingThumbnailPositionMs:Ljava/lang/Long;

.field private final pendingThumbnailRunnable:Ljava/lang/Runnable;

.field private final player:Landroidx/media3/exoplayer/ExoPlayer;

.field private final repeatSeekRunnable:Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;

.field private rewindContainer:Landroid/view/View;

.field private rewindIcon:Landroid/widget/ImageView;

.field private rewindPositionText:Landroid/widget/TextView;

.field private rewindSecondsText:Landroid/widget/TextView;

.field private seekDirection:I

.field private seekKeyDownTime:J

.field private sessionStartPosition:J

.field private shouldResumeAfterSeek:Z

.field private tapCount:I

.field private thumbnailContainer:Landroid/view/View;

.field private thumbnailDelta:Landroid/widget/TextView;

.field private thumbnailFrameBox:Landroid/view/View;

.field private thumbnailImage:Landroid/widget/ImageView;

.field private thumbnailLoading:Landroid/widget/ProgressBar;

.field private thumbnailPill:Landroid/view/View;

.field private thumbnailPosterBg:Landroid/widget/ImageView;

.field private final thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

.field private thumbnailTexture:Landroid/view/TextureView;

.field private thumbnailTime:Landroid/widget/TextView;

.field private timelineContainer:Landroid/view/View;

.field private timelineCurrentTime:Landroid/widget/TextView;

.field private timelineDurationTime:Landroid/widget/TextView;

.field private timelinePlayedBar:Landroid/view/View;

.field private timelineTargetBar:Landroid/view/View;

.field private timelineThumb:Landroid/view/View;

.field private timelineTrackContainer:Landroid/view/View;

.field private totalInfoContainer:Landroid/view/View;

.field private totalInfoIcon:Landroid/widget/ImageView;

.field private totalInfoText:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$5jj9E3nO8cx9C6dyghK1tyrADoc(Lcom/gunes/tv/SmartSeekManager;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SmartSeekManager;->dispatchThumbnailRequest$lambda$0$0(Lcom/gunes/tv/SmartSeekManager;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7Kq7IMda8w9gQydxHa1Q1f2qfp0(Lcom/gunes/tv/SmartSeekManager;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SmartSeekManager;->commitSeekRunnable$lambda$0(Lcom/gunes/tv/SmartSeekManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$AND5U2GtD0CVnfjRoVIxfZ7BvoM(Landroid/view/View;Lcom/gunes/tv/SmartSeekManager;FFLandroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SmartSeekManager;->updateTimelineAndCardPosition$lambda$0(Landroid/view/View;Lcom/gunes/tv/SmartSeekManager;FFLandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Il0QHTb9jgakB109Wr2OuNU14nw(Lcom/gunes/tv/SmartSeekManager;Landroid/graphics/Bitmap;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SmartSeekManager;->dispatchThumbnailRequest$lambda$0(Lcom/gunes/tv/SmartSeekManager;Landroid/graphics/Bitmap;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Zvg1Y2N8md2gMTDZpx0SPerv6jE(Lcom/gunes/tv/SmartSeekManager;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SmartSeekManager;->doCommitSeek$lambda$0(Lcom/gunes/tv/SmartSeekManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bmBgUXzQeVN9SMjTlra1saWRTvw(Lcom/gunes/tv/SmartSeekManager;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SmartSeekManager;->inflateOverlay$lambda$0$0$0(Lcom/gunes/tv/SmartSeekManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rGdBpstODaHqiONWTgbFvOcCYOs(Lcom/gunes/tv/SmartSeekManager;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SmartSeekManager;->pendingThumbnailRunnable$lambda$0(Lcom/gunes/tv/SmartSeekManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uEjkwKpPeeAsWP7OOeqHTsPS_bE(Lcom/gunes/tv/SmartSeekManager;J)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->primeInitialPreviewFrame$lambda$0(Lcom/gunes/tv/SmartSeekManager;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$wPDUYM8S6hORf-58J-TS6Xg6CVo(Lcom/gunes/tv/SmartSeekManager;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SmartSeekManager;->inflateOverlay$lambda$0$0(Lcom/gunes/tv/SmartSeekManager;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$wfkd95jgc1tpvwQcI8StCzfdxgY(Lcom/gunes/tv/SmartSeekManager;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SmartSeekManager;->hideOverlayRunnable$lambda$0(Lcom/gunes/tv/SmartSeekManager;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/SmartSeekManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/SmartSeekManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/SmartSeekManager;->Companion:Lcom/gunes/tv/SmartSeekManager$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/SmartSeekManager;->$stable:I

    .line 51
    new-array v1, v0, [J

    fill-array-data v1, :array_0

    .line 50
    sput-object v1, Lcom/gunes/tv/SmartSeekManager;->SEEK_STEPS_MS:[J

    .line 55
    new-array v0, v0, [J

    fill-array-data v0, :array_1

    .line 54
    sput-object v0, Lcom/gunes/tv/SmartSeekManager;->STEP_THRESHOLDS_MS:[J

    return-void

    nop

    :array_0
    .array-data 8
        0x1388
        0x2710
        0x3a98
        0x7530
        0xea60
        0x1d4c0
        0x2bf20
        0x493e0
    .end array-data

    :array_1
    .array-data 8
        0x0
        0x12c
        0x2bc
        0x4b0
        0x708
        0x9c4
        0xdac
        0x1388
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/media3/exoplayer/ExoPlayer;",
            "Landroid/view/ViewGroup;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Long;",
            "-",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/gunes/tv/SeekThumbnailProvider;",
            ")V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "player"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "overlayContainer"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->context:Landroid/content/Context;

    .line 41
    iput-object p2, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 42
    iput-object p3, p0, Lcom/gunes/tv/SmartSeekManager;->overlayContainer:Landroid/view/ViewGroup;

    .line 43
    iput-object p4, p0, Lcom/gunes/tv/SmartSeekManager;->onThumbnailRequest:Lkotlin/jvm/functions/Function2;

    .line 44
    iput-object p5, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    .line 102
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    .line 121
    new-instance p1, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/SmartSeekManager;)V

    iput-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->hideOverlayRunnable:Ljava/lang/Runnable;

    .line 124
    new-instance p1, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/SmartSeekManager;)V

    iput-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->commitSeekRunnable:Ljava/lang/Runnable;

    .line 126
    new-instance p1, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;-><init>(Lcom/gunes/tv/SmartSeekManager;)V

    iput-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->repeatSeekRunnable:Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;

    .line 149
    new-instance p1, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0}, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/SmartSeekManager;)V

    iput-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->pendingThumbnailRunnable:Ljava/lang/Runnable;

    .line 156
    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->inflateOverlay()V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/SeekThumbnailProvider;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p7, p6, 0x8

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    move-object p4, v0

    :cond_0
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_1

    move-object p6, v0

    goto :goto_0

    :cond_1
    move-object p6, p5

    :goto_0
    move-object p5, p4

    move-object p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    .line 39
    invoke-direct/range {p1 .. p6}, Lcom/gunes/tv/SmartSeekManager;-><init>(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/SeekThumbnailProvider;)V

    return-void
.end method

.method public static final synthetic access$accumulateSeek(Lcom/gunes/tv/SmartSeekManager;J)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->accumulateSeek(J)V

    return-void
.end method

.method public static final synthetic access$animateStepChange(Lcom/gunes/tv/SmartSeekManager;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->animateStepChange()V

    return-void
.end method

.method public static final synthetic access$calculateSeekStep(Lcom/gunes/tv/SmartSeekManager;J)I
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->calculateSeekStep(J)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getCurrentSeekStep$p(Lcom/gunes/tv/SmartSeekManager;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/gunes/tv/SmartSeekManager;->currentSeekStep:I

    return p0
.end method

.method public static final synthetic access$getForwardContainer$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/view/View;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/gunes/tv/SmartSeekManager;->forwardContainer:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getHandler$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/os/Handler;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$getRewindContainer$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/view/View;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/gunes/tv/SmartSeekManager;->rewindContainer:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getSEEK_STEPS_MS$cp()[J
    .locals 1

    .line 38
    sget-object v0, Lcom/gunes/tv/SmartSeekManager;->SEEK_STEPS_MS:[J

    return-object v0
.end method

.method public static final synthetic access$getSeekDirection$p(Lcom/gunes/tv/SmartSeekManager;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    return p0
.end method

.method public static final synthetic access$getSeekKeyDownTime$p(Lcom/gunes/tv/SmartSeekManager;)J
    .locals 2

    .line 38
    iget-wide v0, p0, Lcom/gunes/tv/SmartSeekManager;->seekKeyDownTime:J

    return-wide v0
.end method

.method public static final synthetic access$getThumbnailContainer$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/view/View;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailContainer:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getThumbnailDelta$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/widget/TextView;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailDelta:Landroid/widget/TextView;

    return-object p0
.end method

.method public static final synthetic access$getThumbnailLoading$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/widget/ProgressBar;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailLoading:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method public static final synthetic access$getThumbnailPill$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/view/View;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailPill:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getTimelineContainer$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/view/View;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/gunes/tv/SmartSeekManager;->timelineContainer:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getTotalInfoContainer$p(Lcom/gunes/tv/SmartSeekManager;)Landroid/view/View;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/gunes/tv/SmartSeekManager;->totalInfoContainer:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$isKeyHeld$p(Lcom/gunes/tv/SmartSeekManager;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lcom/gunes/tv/SmartSeekManager;->isKeyHeld:Z

    return p0
.end method

.method public static final synthetic access$isOverlayHiding$p(Lcom/gunes/tv/SmartSeekManager;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lcom/gunes/tv/SmartSeekManager;->isOverlayHiding:Z

    return p0
.end method

.method public static final synthetic access$setAccumulatedSeekMs$p(Lcom/gunes/tv/SmartSeekManager;J)V
    .locals 0

    .line 38
    iput-wide p1, p0, Lcom/gunes/tv/SmartSeekManager;->accumulatedSeekMs:J

    return-void
.end method

.method public static final synthetic access$setCurrentSeekStep$p(Lcom/gunes/tv/SmartSeekManager;I)V
    .locals 0

    .line 38
    iput p1, p0, Lcom/gunes/tv/SmartSeekManager;->currentSeekStep:I

    return-void
.end method

.method public static final synthetic access$setCurrentTargetPosition$p(Lcom/gunes/tv/SmartSeekManager;J)V
    .locals 0

    .line 38
    iput-wide p1, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    return-void
.end method

.method public static final synthetic access$setOverlayHiding$p(Lcom/gunes/tv/SmartSeekManager;Z)V
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/gunes/tv/SmartSeekManager;->isOverlayHiding:Z

    return-void
.end method

.method public static final synthetic access$setSeekActive$p(Lcom/gunes/tv/SmartSeekManager;Z)V
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/gunes/tv/SmartSeekManager;->isSeekActive:Z

    return-void
.end method

.method public static final synthetic access$setSeekDirection$p(Lcom/gunes/tv/SmartSeekManager;I)V
    .locals 0

    .line 38
    iput p1, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    return-void
.end method

.method public static final synthetic access$setSessionStartPosition$p(Lcom/gunes/tv/SmartSeekManager;J)V
    .locals 0

    .line 38
    iput-wide p1, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    return-void
.end method

.method public static final synthetic access$setTapCount$p(Lcom/gunes/tv/SmartSeekManager;I)V
    .locals 0

    .line 38
    iput p1, p0, Lcom/gunes/tv/SmartSeekManager;->tapCount:I

    return-void
.end method

.method private final accumulateSeek(J)V
    .locals 8

    .line 398
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v5

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v5, v0

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v0, v5, v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 401
    :cond_0
    iget-wide v0, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    add-long v1, v0, p1

    const-wide/16 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v0

    .line 402
    iput-wide v0, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    .line 403
    iget-wide v2, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    sub-long v2, v0, v2

    iput-wide v2, p0, Lcom/gunes/tv/SmartSeekManager;->accumulatedSeekMs:J

    .line 405
    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "accumulate: amount="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "ms \u2192 hedef="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SmartSeekDebug"

    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    iget-wide p1, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->updateTotalInfo(J)V

    .line 409
    iget-wide v2, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    move-wide v6, v5

    iget-wide v4, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/SmartSeekManager;->updateTimelineAndCardPosition(JJJ)V

    .line 410
    iget-wide p1, v1, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->updateThumbnailPreview(J)V

    return-void

    :cond_1
    :goto_0
    move-object v1, p0

    return-void
.end method

.method private final animateIcon(Landroid/widget/ImageView;)V
    .locals 10

    if-nez p1, :cond_0

    return-void

    .line 780
    :cond_0
    iget v0, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    if-lez v0, :cond_1

    const/high16 v0, 0x43b40000    # 360.0f

    goto :goto_0

    :cond_1
    const/high16 v0, -0x3c4c0000    # -360.0f

    .line 781
    :goto_0
    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->currentActiveAnimator:Landroid/animation/AnimatorSet;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->cancel()V

    .line 782
    :cond_2
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v2, 0x3

    .line 784
    new-array v3, v2, [Landroid/animation/Animator;

    const/4 v4, 0x2

    new-array v5, v4, [F

    const/4 v6, 0x0

    const/4 v7, 0x0

    aput v6, v5, v7

    const/4 v6, 0x1

    aput v0, v5, v6

    const-string/jumbo v0, "rotation"

    invoke-static {p1, v0, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v8, 0x190

    .line 785
    invoke-virtual {v0, v8, v9}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 786
    new-instance v5, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v5}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    check-cast v5, Landroid/animation/TimeInterpolator;

    invoke-virtual {v0, v5}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 787
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 784
    aput-object v0, v3, v7

    .line 788
    new-array v0, v2, [F

    fill-array-data v0, :array_0

    const-string/jumbo v5, "scaleX"

    invoke-static {p1, v5, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v7, 0x12c

    .line 789
    invoke-virtual {v0, v7, v8}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 790
    new-instance v5, Landroid/view/animation/OvershootInterpolator;

    invoke-direct {v5}, Landroid/view/animation/OvershootInterpolator;-><init>()V

    check-cast v5, Landroid/animation/TimeInterpolator;

    invoke-virtual {v0, v5}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 791
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 788
    aput-object v0, v3, v6

    .line 792
    new-array v0, v2, [F

    fill-array-data v0, :array_1

    const-string/jumbo v2, "scaleY"

    invoke-static {p1, v2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 793
    invoke-virtual {p1, v7, v8}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 794
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    invoke-direct {v0}, Landroid/view/animation/OvershootInterpolator;-><init>()V

    check-cast v0, Landroid/animation/TimeInterpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 795
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 792
    aput-object p1, v3, v4

    .line 783
    invoke-virtual {v1, v3}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 797
    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    .line 782
    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->currentActiveAnimator:Landroid/animation/AnimatorSet;

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3fa66666    # 1.3f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3fa66666    # 1.3f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final animateStepChange()V
    .locals 4

    .line 802
    iget v0, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 803
    :goto_0
    sget-object v1, Lcom/gunes/tv/SmartSeekManager;->SEEK_STEPS_MS:[J

    iget v2, p0, Lcom/gunes/tv/SmartSeekManager;->currentSeekStep:I

    aget-wide v2, v1, v2

    invoke-direct {p0, v2, v3}, Lcom/gunes/tv/SmartSeekManager;->formatSeekDuration(J)Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_2

    .line 805
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->forwardSecondsText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 806
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->forwardSecondsText:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lcom/gunes/tv/SmartSeekManager;->animateTextPop(Landroid/widget/TextView;)V

    return-void

    .line 808
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->rewindSecondsText:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 809
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->rewindSecondsText:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lcom/gunes/tv/SmartSeekManager;->animateTextPop(Landroid/widget/TextView;)V

    return-void
.end method

.method private final animateTextPop(Landroid/widget/TextView;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 815
    :cond_0
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const v0, 0x3fb33333    # 1.4f

    .line 816
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setScaleX(F)V

    .line 817
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setScaleY(F)V

    .line 818
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xfa

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 819
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    check-cast v0, Landroid/animation/TimeInterpolator;

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private final calculateSeekStep(J)I
    .locals 7

    .line 455
    sget-object v0, Lcom/gunes/tv/SmartSeekManager;->STEP_THRESHOLDS_MS:[J

    array-length v0, v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    .line 456
    sget-object v3, Lcom/gunes/tv/SmartSeekManager;->STEP_THRESHOLDS_MS:[J

    aget-wide v4, v3, v1

    cmp-long v3, p1, v4

    if-ltz v3, :cond_0

    add-int/lit8 v2, v1, 0x1

    move v6, v2

    move v2, v1

    move v1, v6

    goto :goto_0

    .line 458
    :cond_0
    sget-object p1, Lcom/gunes/tv/SmartSeekManager;->SEEK_STEPS_MS:[J

    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    invoke-static {v2, p1}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p1

    return p1
.end method

.method private final canShowVisualPreviewBox()Z
    .locals 1

    .line 464
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->canProvidePreview()Z

    move-result v0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->onThumbnailRequest:Lkotlin/jvm/functions/Function2;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private final cancelHideAnimation()V
    .locals 2

    .line 703
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->overlayRoot:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 704
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->overlayRoot:Landroid/view/View;

    if-eqz v0, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    const/4 v0, 0x0

    .line 705
    iput-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isOverlayHiding:Z

    return-void
.end method

.method private static final commitSeekRunnable$lambda$0(Lcom/gunes/tv/SmartSeekManager;)V
    .locals 0

    .line 124
    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->doCommitSeek()V

    return-void
.end method

.method private final dispatchThumbnailRequest(J)V
    .locals 3

    .line 518
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gunes/tv/SmartSeekManager;->lastThumbnailRequestMs:J

    .line 519
    iget v0, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 520
    :goto_0
    new-instance v1, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/SmartSeekManager;)V

    .line 532
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v2, :cond_1

    .line 533
    invoke-virtual {v2, p1, p2, v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->requestThumbnail(JILkotlin/jvm/functions/Function1;)V

    return-void

    .line 535
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->onThumbnailRequest:Lkotlin/jvm/functions/Function2;

    if-eqz v0, :cond_2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method private static final dispatchThumbnailRequest$lambda$0(Lcom/gunes/tv/SmartSeekManager;Landroid/graphics/Bitmap;)Lkotlin/Unit;
    .locals 2

    .line 521
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/SmartSeekManager;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 530
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final dispatchThumbnailRequest$lambda$0$0(Lcom/gunes/tv/SmartSeekManager;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 522
    iget v0, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isKeyHeld:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isTimeBarScrubbing:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isOverlayHiding:Z

    if-nez v0, :cond_4

    :cond_0
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x1

    .line 523
    iput-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->hasRenderedFrameInSession:Z

    .line 524
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailLoading:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 525
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 526
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz p1, :cond_3

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 527
    :cond_3
    iget-object p0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz p0, :cond_4

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_4
    return-void
.end method

.method private final doCommitSeek()V
    .locals 7

    .line 417
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v5

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v5, v0

    if-eqz v0, :cond_4

    const-wide/16 v0, 0x0

    cmp-long v0, v5, v0

    if-gtz v0, :cond_0

    goto/16 :goto_1

    .line 420
    :cond_0
    iget-wide v1, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    const-wide/16 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v0

    .line 424
    iget-wide v2, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    invoke-direct {p0, v2, v3}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->formatTotalSeek()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u2705 commitSeek: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2192 "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 422
    const-string v3, "SmartSeekDebug"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v2, v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(J)V

    .line 428
    iget-boolean v2, p0, Lcom/gunes/tv/SmartSeekManager;->shouldResumeAfterSeek:Z

    if-eqz v2, :cond_1

    .line 429
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v2}, Landroidx/media3/exoplayer/ExoPlayer;->play()V

    goto :goto_0

    .line 431
    :cond_1
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v2}, Landroidx/media3/exoplayer/ExoPlayer;->pause()V

    .line 434
    :goto_0
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    iget-boolean v4, p0, Lcom/gunes/tv/SmartSeekManager;->shouldResumeAfterSeek:Z

    invoke-interface {v2, v4}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    const/4 v2, 0x0

    .line 435
    iput-boolean v2, p0, Lcom/gunes/tv/SmartSeekManager;->isPlayerPausedByUs:Z

    .line 436
    iput v2, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    .line 437
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->onSeekSessionEnded()V

    .line 438
    :cond_2
    const-string/jumbo v2, "\u25b6\ufe0f Player devam ediyor"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 441
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v2, :cond_3

    invoke-virtual {v2, v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->schedulePreWarm(J)V

    .line 443
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->hideOverlayRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 444
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->hideOverlayRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 446
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/SmartSeekManager;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    :goto_1
    return-void
.end method

.method private static final doCommitSeek$lambda$0(Lcom/gunes/tv/SmartSeekManager;)V
    .locals 1

    .line 447
    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isKeyHeld:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isTimeBarScrubbing:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 448
    iput-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isSeekActive:Z

    :cond_0
    return-void
.end method

.method private final dpToPx(I)I
    .locals 1

    int-to-float p1, p1

    .line 825
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private final fadeOutOverlay()V
    .locals 4

    const/4 v0, 0x1

    .line 709
    iput-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isOverlayHiding:Z

    .line 710
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->overlayRoot:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 711
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const v2, 0x3b03126f    # 0.002f

    .line 712
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xf0

    .line 713
    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 714
    new-instance v2, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;

    invoke-direct {v2, p0, v0}, Lcom/gunes/tv/SmartSeekManager$fadeOutOverlay$1$1;-><init>(Lcom/gunes/tv/SmartSeekManager;Landroid/view/View;)V

    check-cast v2, Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 742
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_0
    return-void
.end method

.method private final flushPendingThumbnailRequest()V
    .locals 4

    .line 511
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->pendingThumbnailPositionMs:Ljava/lang/Long;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 512
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/gunes/tv/SmartSeekManager;->pendingThumbnailRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v2, 0x0

    .line 513
    iput-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->pendingThumbnailPositionMs:Ljava/lang/Long;

    .line 514
    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/SmartSeekManager;->dispatchThumbnailRequest(J)V

    :cond_0
    return-void
.end method

.method private final formatSeekDuration(J)Ljava/lang/String;
    .locals 4

    const/16 v0, 0x3e8

    int-to-long v0, v0

    .line 838
    div-long/2addr p1, v0

    const-wide/16 v0, 0x3c

    cmp-long v0, p1, v0

    if-ltz v0, :cond_1

    const/16 v0, 0x3c

    int-to-long v0, v0

    .line 840
    div-long v2, p1, v0

    .line 841
    rem-long/2addr p1, v0

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    .line 842
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " dk "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " sn"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " dk"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 843
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " saniye"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final formatTime(J)Ljava/lang/String;
    .locals 8

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    .line 828
    const-string p1, "00:00"

    return-object p1

    :cond_0
    const/16 v2, 0x3e8

    int-to-long v2, v2

    .line 829
    div-long/2addr p1, v2

    const/16 v2, 0xe10

    int-to-long v2, v2

    .line 830
    div-long v4, p1, v2

    .line 831
    rem-long v2, p1, v2

    const/16 v6, 0x3c

    int-to-long v6, v6

    div-long/2addr v2, v6

    .line 832
    rem-long/2addr p1, v6

    cmp-long v0, v4, v0

    .line 833
    const-string v1, "format(...)"

    if-lez v0, :cond_1

    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {v4, v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x3

    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%02d:%02d:%02d"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 834
    :cond_1
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x2

    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%02d:%02d"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final formatTotalSeek()Ljava/lang/String;
    .locals 11

    .line 847
    iget-wide v0, p0, Lcom/gunes/tv/SmartSeekManager;->accumulatedSeekMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    const-string v4, "+"

    goto :goto_0

    :cond_0
    const-string v4, "-"

    .line 848
    :goto_0
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const/16 v5, 0x3e8

    int-to-long v5, v5

    div-long/2addr v0, v5

    const-wide/16 v5, 0x3c

    cmp-long v5, v0, v5

    .line 849
    const-string/jumbo v6, "sn"

    if-ltz v5, :cond_2

    const/16 v5, 0x3c

    int-to-long v7, v5

    .line 850
    div-long v9, v0, v7

    .line 851
    rem-long/2addr v0, v7

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    .line 852
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "dk "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "dk"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 853
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final getDoubleTapSeekMs()J
    .locals 2

    .line 65
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/PlayerSettingsManager;->getDoubleTapMs(Landroid/content/Context;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static final hideOverlayRunnable$lambda$0(Lcom/gunes/tv/SmartSeekManager;)V
    .locals 0

    .line 121
    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->fadeOutOverlay()V

    return-void
.end method

.method private final inflateOverlay()V
    .locals 4

    .line 624
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 625
    sget v1, Lcom/gunes/tv/R$layout;->seek_overlay:I

    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->overlayContainer:Landroid/view/ViewGroup;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->overlayRoot:Landroid/view/View;

    .line 626
    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->overlayContainer:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 628
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->overlayRoot:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 629
    sget v1, Lcom/gunes/tv/R$id;->seek_rewind_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->rewindContainer:Landroid/view/View;

    .line 630
    sget v1, Lcom/gunes/tv/R$id;->seek_forward_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->forwardContainer:Landroid/view/View;

    .line 631
    sget v1, Lcom/gunes/tv/R$id;->seek_rewind_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->rewindIcon:Landroid/widget/ImageView;

    .line 632
    sget v1, Lcom/gunes/tv/R$id;->seek_forward_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->forwardIcon:Landroid/widget/ImageView;

    .line 633
    sget v1, Lcom/gunes/tv/R$id;->seek_rewind_seconds:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->rewindSecondsText:Landroid/widget/TextView;

    .line 634
    sget v1, Lcom/gunes/tv/R$id;->seek_forward_seconds:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->forwardSecondsText:Landroid/widget/TextView;

    .line 635
    sget v1, Lcom/gunes/tv/R$id;->seek_rewind_position:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->rewindPositionText:Landroid/widget/TextView;

    .line 636
    sget v1, Lcom/gunes/tv/R$id;->seek_forward_position:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->forwardPositionText:Landroid/widget/TextView;

    .line 637
    sget v1, Lcom/gunes/tv/R$id;->seek_total_info:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->totalInfoContainer:Landroid/view/View;

    .line 638
    sget v1, Lcom/gunes/tv/R$id;->seek_total_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->totalInfoIcon:Landroid/widget/ImageView;

    .line 639
    sget v1, Lcom/gunes/tv/R$id;->seek_total_text:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->totalInfoText:Landroid/widget/TextView;

    .line 641
    sget v1, Lcom/gunes/tv/R$id;->seek_thumbnail_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailContainer:Landroid/view/View;

    .line 642
    sget v1, Lcom/gunes/tv/R$id;->seek_thumbnail_frame_box:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailFrameBox:Landroid/view/View;

    .line 643
    sget v1, Lcom/gunes/tv/R$id;->seek_thumbnail_poster_bg:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailPosterBg:Landroid/widget/ImageView;

    .line 644
    sget v1, Lcom/gunes/tv/R$id;->seek_thumbnail_texture:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/TextureView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailTexture:Landroid/view/TextureView;

    .line 645
    sget v1, Lcom/gunes/tv/R$id;->seek_thumbnail_image:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    .line 646
    sget v1, Lcom/gunes/tv/R$id;->seek_thumbnail_loading:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailLoading:Landroid/widget/ProgressBar;

    .line 647
    sget v1, Lcom/gunes/tv/R$id;->seek_thumbnail_pill:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailPill:Landroid/view/View;

    .line 648
    sget v1, Lcom/gunes/tv/R$id;->seek_thumbnail_time:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailTime:Landroid/widget/TextView;

    .line 649
    sget v1, Lcom/gunes/tv/R$id;->seek_thumbnail_delta:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailDelta:Landroid/widget/TextView;

    .line 651
    sget v1, Lcom/gunes/tv/R$id;->seek_timeline_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->timelineContainer:Landroid/view/View;

    .line 652
    sget v1, Lcom/gunes/tv/R$id;->seek_timeline_current_time:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->timelineCurrentTime:Landroid/widget/TextView;

    .line 653
    sget v1, Lcom/gunes/tv/R$id;->seek_timeline_track_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->timelineTrackContainer:Landroid/view/View;

    .line 654
    sget v1, Lcom/gunes/tv/R$id;->seek_timeline_played_bar:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->timelinePlayedBar:Landroid/view/View;

    .line 655
    sget v1, Lcom/gunes/tv/R$id;->seek_timeline_target_bar:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->timelineTargetBar:Landroid/view/View;

    .line 656
    sget v1, Lcom/gunes/tv/R$id;->seek_timeline_thumb:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->timelineThumb:Landroid/view/View;

    .line 657
    sget v1, Lcom/gunes/tv/R$id;->seek_timeline_duration_time:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->timelineDurationTime:Landroid/widget/TextView;

    .line 659
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailTexture:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->bindPreviewTextureView(Landroid/view/TextureView;)V

    .line 660
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/SmartSeekManager;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->setOnLiveTextureFrameRendered(Lkotlin/jvm/functions/Function0;)V

    :cond_1
    return-void
.end method

.method private static final inflateOverlay$lambda$0$0(Lcom/gunes/tv/SmartSeekManager;)Lkotlin/Unit;
    .locals 2

    .line 661
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/SmartSeekManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 672
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final inflateOverlay$lambda$0$0$0(Lcom/gunes/tv/SmartSeekManager;)V
    .locals 2

    .line 662
    iget v0, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isKeyHeld:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isTimeBarScrubbing:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isOverlayHiding:Z

    if-nez v0, :cond_3

    :cond_0
    const/4 v0, 0x1

    .line 663
    iput-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->hasRenderedFrameInSession:Z

    .line 664
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailLoading:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 667
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_3

    .line 668
    iget-object p0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz p0, :cond_3

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_3
    return-void
.end method

.method private static final pendingThumbnailRunnable$lambda$0(Lcom/gunes/tv/SmartSeekManager;)V
    .locals 3

    .line 150
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->pendingThumbnailPositionMs:Ljava/lang/Long;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 151
    iput-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->pendingThumbnailPositionMs:Ljava/lang/Long;

    .line 152
    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/SmartSeekManager;->dispatchThumbnailRequest(J)V

    :cond_0
    return-void
.end method

.method private final primeInitialPreviewFrame(J)V
    .locals 2

    .line 371
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->getImmediateCachedOrNearestBitmap(J)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_5

    .line 372
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_5

    const/4 p1, 0x1

    .line 373
    iput-boolean p1, p0, Lcom/gunes/tv/SmartSeekManager;->hasRenderedFrameInSession:Z

    .line 374
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailLoading:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 375
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz p1, :cond_2

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 376
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz p1, :cond_3

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 377
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz p1, :cond_4

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_4
    return-void

    .line 379
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/SmartSeekManager;J)V

    const-wide/16 p1, 0xc

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static final primeInitialPreviewFrame$lambda$0(Lcom/gunes/tv/SmartSeekManager;J)V
    .locals 1

    .line 380
    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isSeekActive:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->hasRenderedFrameInSession:Z

    if-nez v0, :cond_4

    .line 381
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->getImmediateCachedOrNearestBitmap(J)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_4

    .line 382
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_4

    const/4 p2, 0x1

    .line 383
    iput-boolean p2, p0, Lcom/gunes/tv/SmartSeekManager;->hasRenderedFrameInSession:Z

    .line 384
    iget-object p2, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailLoading:Landroid/widget/ProgressBar;

    if-eqz p2, :cond_1

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 385
    :cond_1
    iget-object p2, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz p2, :cond_2

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 386
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz p1, :cond_3

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 387
    :cond_3
    iget-object p0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz p0, :cond_4

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_4
    return-void
.end method

.method private final showOverlay(ZZ)V
    .locals 2

    .line 677
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->overlayRoot:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 678
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->overlayRoot:Landroid/view/View;

    if-eqz v0, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 679
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->overlayRoot:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 680
    :cond_2
    iput-boolean v1, p0, Lcom/gunes/tv/SmartSeekManager;->isOverlayHiding:Z

    const/16 v0, 0x8

    if-eqz p2, :cond_6

    .line 683
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->forwardContainer:Landroid/view/View;

    if-eqz p1, :cond_3

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 684
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->rewindContainer:Landroid/view/View;

    if-eqz p1, :cond_4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 685
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->totalInfoContainer:Landroid/view/View;

    if-eqz p1, :cond_5

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 686
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->timelineContainer:Landroid/view/View;

    if-eqz p1, :cond_c

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_6
    if-eqz p1, :cond_8

    .line 689
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->forwardContainer:Landroid/view/View;

    if-eqz p1, :cond_7

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 690
    :cond_7
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->rewindContainer:Landroid/view/View;

    if-eqz p1, :cond_a

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 692
    :cond_8
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->rewindContainer:Landroid/view/View;

    if-eqz p1, :cond_9

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 693
    :cond_9
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->forwardContainer:Landroid/view/View;

    if-eqz p1, :cond_a

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 695
    :cond_a
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->totalInfoContainer:Landroid/view/View;

    if-eqz p1, :cond_b

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 696
    :cond_b
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->timelineContainer:Landroid/view/View;

    if-eqz p1, :cond_c

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 698
    :cond_c
    :goto_1
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailContainer:Landroid/view/View;

    if-eqz p1, :cond_d

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 699
    :cond_d
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailPill:Landroid/view/View;

    if-eqz p1, :cond_e

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_e
    return-void
.end method

.method private final startNewSeekSession(I)V
    .locals 5

    .line 341
    iput p1, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    const-wide/16 v0, 0x0

    .line 342
    iput-wide v0, p0, Lcom/gunes/tv/SmartSeekManager;->accumulatedSeekMs:J

    const/4 v0, 0x0

    .line 343
    iput v0, p0, Lcom/gunes/tv/SmartSeekManager;->currentSeekStep:I

    .line 344
    iput v0, p0, Lcom/gunes/tv/SmartSeekManager;->tapCount:I

    .line 345
    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    .line 346
    iput-wide v1, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    const/4 v1, 0x1

    .line 347
    iput-boolean v1, p0, Lcom/gunes/tv/SmartSeekManager;->isSeekActive:Z

    .line 348
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v2}, Landroidx/media3/exoplayer/ExoPlayer;->getPlayWhenReady()Z

    move-result v2

    iput-boolean v2, p0, Lcom/gunes/tv/SmartSeekManager;->shouldResumeAfterSeek:Z

    .line 351
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v2, :cond_0

    iget-wide v3, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    invoke-virtual {v2, v3, v4}, Lcom/gunes/tv/SeekThumbnailProvider;->onSeekSessionStarted(J)V

    .line 352
    :cond_0
    iget-wide v2, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    invoke-direct {p0, v2, v3}, Lcom/gunes/tv/SmartSeekManager;->primeInitialPreviewFrame(J)V

    .line 355
    iget-boolean v2, p0, Lcom/gunes/tv/SmartSeekManager;->isPlayerPausedByUs:Z

    const-string v3, "SmartSeekDebug"

    if-nez v2, :cond_1

    .line 356
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v2}, Landroidx/media3/exoplayer/ExoPlayer;->getPlayWhenReady()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 357
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v2, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 358
    iput-boolean v1, p0, Lcom/gunes/tv/SmartSeekManager;->isPlayerPausedByUs:Z

    .line 359
    const-string/jumbo v0, "\u23f8\ufe0f Player durduruldu (seek ba\u015fl\u0131yor)"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    :cond_1
    iget-wide v0, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Yeni Seek Seans\u0131: Y\u00f6n "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", Ba\u015flang\u0131\u00e7: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private final updateDeltaPill()V
    .locals 5

    .line 540
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailDelta:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 541
    :cond_0
    iget-wide v1, p0, Lcom/gunes/tv/SmartSeekManager;->accumulatedSeekMs:J

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    const/16 v1, 0x8

    .line 543
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_1
    const/4 v1, 0x0

    .line 546
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 547
    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->formatTotalSeek()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 549
    iget-wide v1, p0, Lcom/gunes/tv/SmartSeekManager;->accumulatedSeekMs:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_2

    const-string v1, "#FFFF5252"

    goto :goto_0

    :cond_2
    const-string v1, "#FF64B5F6"

    :goto_0
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 548
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private final updateOverlayUI(JZ)V
    .locals 2

    .line 747
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->formatSeekDuration(J)Ljava/lang/String;

    move-result-object p1

    .line 748
    iget-wide v0, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object p2

    if-eqz p3, :cond_2

    .line 751
    iget-object p3, p0, Lcom/gunes/tv/SmartSeekManager;->forwardSecondsText:Landroid/widget/TextView;

    if-eqz p3, :cond_0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 752
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->forwardPositionText:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 753
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->forwardIcon:Landroid/widget/ImageView;

    invoke-direct {p0, p1}, Lcom/gunes/tv/SmartSeekManager;->animateIcon(Landroid/widget/ImageView;)V

    return-void

    .line 755
    :cond_2
    iget-object p3, p0, Lcom/gunes/tv/SmartSeekManager;->rewindSecondsText:Landroid/widget/TextView;

    if-eqz p3, :cond_3

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 756
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->rewindPositionText:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 757
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->rewindIcon:Landroid/widget/ImageView;

    invoke-direct {p0, p1}, Lcom/gunes/tv/SmartSeekManager;->animateIcon(Landroid/widget/ImageView;)V

    return-void
.end method

.method private final updateThumbnailPreview(J)V
    .locals 6

    .line 468
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailContainer:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 469
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailTime:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 470
    :cond_1
    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->updateDeltaPill()V

    .line 472
    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->canShowVisualPreviewBox()Z

    move-result v0

    const/16 v2, 0x8

    if-nez v0, :cond_3

    .line 475
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailFrameBox:Landroid/view/View;

    if-eqz p1, :cond_2

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void

    .line 479
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailFrameBox:Landroid/view/View;

    if-eqz v0, :cond_4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 482
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    const/4 v3, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {v0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->getImmediateCachedOrNearestBitmap(J)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_5
    move-object v0, v3

    :goto_0
    if-eqz v0, :cond_9

    .line 483
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_9

    const/4 v4, 0x1

    .line 484
    iput-boolean v4, p0, Lcom/gunes/tv/SmartSeekManager;->hasRenderedFrameInSession:Z

    .line 485
    iget-object v4, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailLoading:Landroid/widget/ProgressBar;

    if-eqz v4, :cond_6

    invoke-virtual {v4, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 486
    :cond_6
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz v2, :cond_7

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 487
    :cond_7
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz v0, :cond_8

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 488
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailImage:Landroid/widget/ImageView;

    if-eqz v0, :cond_b

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 489
    :cond_9
    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->hasRenderedFrameInSession:Z

    if-nez v0, :cond_b

    .line 490
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailLoading:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_a

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 491
    :cond_a
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->currentPosterUrl:Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 492
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailPosterBg:Landroid/widget/ImageView;

    if-eqz v0, :cond_b

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 497
    :cond_b
    :goto_1
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->pendingThumbnailPositionMs:Ljava/lang/Long;

    .line 498
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 499
    iget-wide v4, p0, Lcom/gunes/tv/SmartSeekManager;->lastThumbnailRequestMs:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x32

    cmp-long v2, v0, v4

    if-ltz v2, :cond_c

    .line 501
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->pendingThumbnailRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 502
    iput-object v3, p0, Lcom/gunes/tv/SmartSeekManager;->pendingThumbnailPositionMs:Ljava/lang/Long;

    .line 503
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->dispatchThumbnailRequest(J)V

    return-void

    .line 505
    :cond_c
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/gunes/tv/SmartSeekManager;->pendingThumbnailRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 506
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/gunes/tv/SmartSeekManager;->pendingThumbnailRunnable:Ljava/lang/Runnable;

    sub-long/2addr v4, v0

    const-wide/16 v0, 0xc

    invoke-static {v4, v5, v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private final updateTimelineAndCardPosition(JJJ)V
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v0, p5, v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    long-to-float v0, p1

    long-to-float v1, p5

    div-float/2addr v0, v1

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    .line 560
    invoke-static {v0, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    long-to-float p3, p3

    div-float/2addr p3, v1

    .line 561
    invoke-static {p3, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p4

    .line 563
    iget-object p3, p0, Lcom/gunes/tv/SmartSeekManager;->timelineCurrentTime:Landroid/widget/TextView;

    if-eqz p3, :cond_1

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 564
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->timelineDurationTime:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    invoke-direct {p0, p5, p6}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 566
    :cond_2
    iget-object p2, p0, Lcom/gunes/tv/SmartSeekManager;->overlayRoot:Landroid/view/View;

    if-nez p2, :cond_3

    goto :goto_0

    .line 567
    :cond_3
    iget-object p6, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailContainer:Landroid/view/View;

    if-nez p6, :cond_4

    :goto_0
    return-void

    .line 569
    :cond_4
    new-instance p1, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda0;

    move-object p3, p0

    move p5, v0

    invoke-direct/range {p1 .. p6}, Lcom/gunes/tv/SmartSeekManager$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;Lcom/gunes/tv/SmartSeekManager;FFLandroid/view/View;)V

    .line 614
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p4

    if-lez p4, :cond_7

    invoke-virtual {p6}, Landroid/view/View;->getWidth()I

    move-result p4

    if-gtz p4, :cond_6

    iget-object p4, p3, Lcom/gunes/tv/SmartSeekManager;->timelineTrackContainer:Landroid/view/View;

    if-eqz p4, :cond_5

    invoke-virtual {p4}, Landroid/view/View;->getWidth()I

    move-result p4

    goto :goto_1

    :cond_5
    const/4 p4, 0x0

    :goto_1
    if-lez p4, :cond_7

    .line 615
    :cond_6
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 617
    :cond_7
    invoke-virtual {p2, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final updateTimelineAndCardPosition$lambda$0(Landroid/view/View;Lcom/gunes/tv/SmartSeekManager;FFLandroid/view/View;)V
    .locals 7

    .line 570
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_1

    :cond_1
    iget-object p0, p1, Lcom/gunes/tv/SmartSeekManager;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 573
    :goto_1
    iget-object v0, p1, Lcom/gunes/tv/SmartSeekManager;->timelineTrackContainer:Landroid/view/View;

    const/high16 v2, 0x40000000    # 2.0f

    if-eqz v0, :cond_a

    .line 574
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_a

    .line 575
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v4, v3

    mul-float/2addr p2, v4

    float-to-int p2, p2

    const/4 v5, 0x0

    .line 576
    invoke-static {p2, v5, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    mul-float/2addr v4, p3

    float-to-int v4, v4

    .line 577
    invoke-static {v4, v5, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    .line 579
    iget-object v5, p1, Lcom/gunes/tv/SmartSeekManager;->timelinePlayedBar:Landroid/view/View;

    if-eqz v5, :cond_3

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 580
    iput p2, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_2

    :cond_2
    move-object v6, v1

    .line 579
    :goto_2
    invoke-virtual {v5, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 582
    :cond_3
    iget-object p2, p1, Lcom/gunes/tv/SmartSeekManager;->timelinePlayedBar:Landroid/view/View;

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Landroid/view/View;->requestLayout()V

    .line 584
    :cond_4
    iget-object p2, p1, Lcom/gunes/tv/SmartSeekManager;->timelineTargetBar:Landroid/view/View;

    if-eqz p2, :cond_6

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 585
    iput v4, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_3

    :cond_5
    move-object v5, v1

    .line 584
    :goto_3
    invoke-virtual {p2, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 587
    :cond_6
    iget-object p2, p1, Lcom/gunes/tv/SmartSeekManager;->timelineTargetBar:Landroid/view/View;

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Landroid/view/View;->requestLayout()V

    .line 589
    :cond_7
    iget-object p2, p1, Lcom/gunes/tv/SmartSeekManager;->timelineThumb:Landroid/view/View;

    if-eqz p2, :cond_9

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    move-object v5, p2

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-lez v5, :cond_8

    goto :goto_4

    :cond_8
    move-object p2, v1

    :goto_4
    if-eqz p2, :cond_9

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_5

    :cond_9
    const/16 p2, 0xc

    invoke-direct {p1, p2}, Lcom/gunes/tv/SmartSeekManager;->dpToPx(I)I

    move-result p2

    .line 590
    :goto_5
    iget-object v5, p1, Lcom/gunes/tv/SmartSeekManager;->timelineThumb:Landroid/view/View;

    if-eqz v5, :cond_a

    int-to-float v4, v4

    int-to-float v6, p2

    div-float/2addr v6, v2

    sub-float/2addr v4, v6

    sub-int/2addr v3, p2

    int-to-float p2, v3

    const/4 v3, 0x0

    invoke-static {v4, v3, p2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p2

    invoke-virtual {v5, p2}, Landroid/view/View;->setTranslationX(F)V

    .line 594
    :cond_a
    invoke-virtual {p4}, Landroid/view/View;->getWidth()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    move-object v3, p2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-lez v3, :cond_b

    move-object v1, p2

    :cond_b
    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_7

    .line 595
    :cond_c
    invoke-direct {p1}, Lcom/gunes/tv/SmartSeekManager;->canShowVisualPreviewBox()Z

    move-result p2

    if-eqz p2, :cond_d

    const/16 p2, 0xd0

    goto :goto_6

    :cond_d
    const/16 p2, 0x78

    :goto_6
    invoke-direct {p1, p2}, Lcom/gunes/tv/SmartSeekManager;->dpToPx(I)I

    move-result p2

    :goto_7
    const/16 v1, 0x20

    .line 596
    invoke-direct {p1, v1}, Lcom/gunes/tv/SmartSeekManager;->dpToPx(I)I

    move-result v3

    int-to-float v3, v3

    if-eqz v0, :cond_f

    .line 600
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v4

    if-lez v4, :cond_f

    iget-object v4, p1, Lcom/gunes/tv/SmartSeekManager;->timelineContainer:Landroid/view/View;

    if-eqz v4, :cond_f

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_f

    .line 601
    iget-object v4, p1, Lcom/gunes/tv/SmartSeekManager;->timelineContainer:Landroid/view/View;

    if-eqz v4, :cond_e

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result p1

    goto :goto_8

    :cond_e
    invoke-direct {p1, v1}, Lcom/gunes/tv/SmartSeekManager;->dpToPx(I)I

    move-result p1

    :goto_8
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    add-int/2addr p1, v1

    int-to-float p1, p1

    .line 602
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p3

    add-float/2addr p1, v0

    goto :goto_9

    :cond_f
    int-to-float p1, p0

    mul-float v0, v3, v2

    sub-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 604
    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result p1

    mul-float/2addr p1, p3

    add-float/2addr p1, v3

    :goto_9
    sub-int/2addr p0, p2

    int-to-float p0, p0

    sub-float/2addr p0, v3

    .line 609
    invoke-static {p0, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result p0

    int-to-float p2, p2

    div-float/2addr p2, v2

    sub-float/2addr p1, p2

    .line 610
    invoke-static {p1, v3, p0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p0

    .line 611
    invoke-virtual {p4, p0}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method private final updateTotalInfo(J)V
    .locals 3

    .line 762
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->totalInfoIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 763
    iget v1, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    if-lez v1, :cond_0

    sget v1, Lcom/gunes/tv/R$drawable;->ic_seek_forward:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/gunes/tv/R$drawable;->ic_seek_rewind:I

    .line 762
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 765
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->totalInfoText:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->formatTotalSeek()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "[ "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ] \u2192 "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 767
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->totalInfoContainer:Landroid/view/View;

    if-eqz p1, :cond_3

    .line 768
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const p2, 0x3f8a3d71    # 1.08f

    .line 769
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    .line 770
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    .line 771
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 772
    new-instance p2, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    check-cast p2, Landroid/animation/TimeInterpolator;

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_3
    return-void
.end method


# virtual methods
.method public final isSeekRelatedError()Z
    .locals 1

    .line 325
    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isSeekActive:Z

    return v0
.end method

.method public final isSeeking()Z
    .locals 1

    .line 336
    iget v0, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isKeyHeld:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isTimeBarScrubbing:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public final onDoubleTapSeek(Z)V
    .locals 4

    .line 241
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v0

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v0, v2

    if-eqz v2, :cond_5

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    .line 245
    :goto_0
    iget-boolean v2, p0, Lcom/gunes/tv/SmartSeekManager;->isOverlayHiding:Z

    if-eqz v2, :cond_2

    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->cancelHideAnimation()V

    .line 246
    :cond_2
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/gunes/tv/SmartSeekManager;->commitSeekRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 248
    iget v2, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    if-eqz v2, :cond_3

    if-eq v2, v1, :cond_4

    :cond_3
    invoke-direct {p0, v1}, Lcom/gunes/tv/SmartSeekManager;->startNewSeekSession(I)V

    .line 250
    :cond_4
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/gunes/tv/SmartSeekManager;->hideOverlayRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 251
    iget v2, p0, Lcom/gunes/tv/SmartSeekManager;->tapCount:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/gunes/tv/SmartSeekManager;->tapCount:I

    const/4 v0, 0x0

    .line 253
    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/SmartSeekManager;->showOverlay(ZZ)V

    .line 254
    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->getDoubleTapSeekMs()J

    move-result-wide v2

    int-to-long v0, v1

    mul-long/2addr v2, v0

    invoke-direct {p0, v2, v3}, Lcom/gunes/tv/SmartSeekManager;->accumulateSeek(J)V

    .line 255
    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->getDoubleTapSeekMs()J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p1}, Lcom/gunes/tv/SmartSeekManager;->updateOverlayUI(JZ)V

    .line 258
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->commitSeekRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 259
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->commitSeekRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x190

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    :goto_1
    return-void
.end method

.method public final onSeekKeyDown(Z)Z
    .locals 7

    .line 184
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v0

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-eqz v2, :cond_6

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    .line 188
    :goto_0
    iget-boolean v2, p0, Lcom/gunes/tv/SmartSeekManager;->isKeyHeld:Z

    if-eqz v2, :cond_2

    return v0

    .line 190
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 193
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/gunes/tv/SmartSeekManager;->commitSeekRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 195
    iget-boolean v2, p0, Lcom/gunes/tv/SmartSeekManager;->isOverlayHiding:Z

    if-eqz v2, :cond_3

    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->cancelHideAnimation()V

    .line 198
    :cond_3
    iget v2, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    if-eqz v2, :cond_4

    if-eq v2, v1, :cond_5

    .line 199
    :cond_4
    invoke-direct {p0, v1}, Lcom/gunes/tv/SmartSeekManager;->startNewSeekSession(I)V

    .line 202
    :cond_5
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/gunes/tv/SmartSeekManager;->hideOverlayRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 203
    iget-object v2, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/gunes/tv/SmartSeekManager;->repeatSeekRunnable:Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;

    check-cast v6, Ljava/lang/Runnable;

    invoke-virtual {v2, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 205
    iput-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isKeyHeld:Z

    .line 206
    iput-wide v4, p0, Lcom/gunes/tv/SmartSeekManager;->seekKeyDownTime:J

    .line 207
    iput v3, p0, Lcom/gunes/tv/SmartSeekManager;->currentSeekStep:I

    .line 208
    iget v2, p0, Lcom/gunes/tv/SmartSeekManager;->tapCount:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/gunes/tv/SmartSeekManager;->tapCount:I

    .line 211
    sget-object v2, Lcom/gunes/tv/SmartSeekManager;->SEEK_STEPS_MS:[J

    aget-wide v4, v2, v3

    .line 212
    invoke-direct {p0, p1, v3}, Lcom/gunes/tv/SmartSeekManager;->showOverlay(ZZ)V

    int-to-long v1, v1

    mul-long/2addr v1, v4

    .line 213
    invoke-direct {p0, v1, v2}, Lcom/gunes/tv/SmartSeekManager;->accumulateSeek(J)V

    .line 214
    invoke-direct {p0, v4, v5, p1}, Lcom/gunes/tv/SmartSeekManager;->updateOverlayUI(JZ)V

    .line 216
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->repeatSeekRunnable:Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0x104

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v0

    :cond_6
    :goto_1
    return v3
.end method

.method public final onSeekKeyUp()Z
    .locals 4

    .line 222
    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isKeyHeld:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    if-nez v0, :cond_0

    return v1

    .line 224
    :cond_0
    iput-boolean v1, p0, Lcom/gunes/tv/SmartSeekManager;->isKeyHeld:Z

    .line 225
    iput v1, p0, Lcom/gunes/tv/SmartSeekManager;->currentSeekStep:I

    .line 226
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->repeatSeekRunnable:Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 229
    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->flushPendingThumbnailRequest()V

    .line 232
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->commitSeekRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 233
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->commitSeekRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 235
    iget-wide v0, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Tu\u015f b\u0131rak\u0131ld\u0131. Hedef: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (commit 400ms sonra)"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmartSeekDebug"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    return v0
.end method

.method public final onTimeBarScrubMove(J)V
    .locals 9

    .line 294
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v5

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v5, v0

    if-eqz v0, :cond_3

    const-wide/16 v0, 0x0

    cmp-long v0, v5, v0

    if-gtz v0, :cond_0

    goto :goto_1

    .line 296
    :cond_0
    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isTimeBarScrubbing:Z

    if-nez v0, :cond_1

    .line 297
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->onTimeBarScrubStart(J)V

    return-void

    .line 301
    :cond_1
    iget-wide v7, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    const-wide/16 v3, 0x0

    move-wide v1, p1

    .line 302
    invoke-static/range {v1 .. v6}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    move-wide p1, v7

    move-wide v6, v5

    .line 303
    iget-wide v4, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    sub-long v0, v2, v4

    iput-wide v0, p0, Lcom/gunes/tv/SmartSeekManager;->accumulatedSeekMs:J

    cmp-long p1, v2, p1

    if-ltz p1, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    .line 304
    :goto_0
    iput p1, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    move-object v1, p0

    .line 306
    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/SmartSeekManager;->updateTimelineAndCardPosition(JJJ)V

    .line 307
    iget-wide p1, v1, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->updateThumbnailPreview(J)V

    return-void

    :cond_3
    :goto_1
    move-object v1, p0

    return-void
.end method

.method public final onTimeBarScrubStart(J)V
    .locals 9

    .line 267
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v5

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v5, v0

    if-eqz v0, :cond_5

    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-gtz v0, :cond_0

    goto/16 :goto_2

    .line 270
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->commitSeekRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 271
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->hideOverlayRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 272
    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isOverlayHiding:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->cancelHideAnimation()V

    :cond_1
    const/4 v0, 0x1

    .line 274
    iput-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isTimeBarScrubbing:Z

    .line 275
    iput-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isSeekActive:Z

    .line 276
    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    const-wide/16 v3, 0x0

    move-wide v1, p1

    .line 277
    invoke-static/range {v1 .. v6}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    .line 278
    iget-wide v1, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    sub-long/2addr p1, v1

    iput-wide p1, p0, Lcom/gunes/tv/SmartSeekManager;->accumulatedSeekMs:J

    cmp-long p1, p1, v7

    if-ltz p1, :cond_2

    move p1, v0

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    .line 279
    :goto_0
    iput p1, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    .line 281
    invoke-direct {p0, v1, v2}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object p1

    iget-wide v1, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    invoke-direct {p0, v1, v2}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Scrub Ba\u015flad\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u2192 "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SmartSeekDebug"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    iget-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz p1, :cond_3

    iget-wide v1, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    invoke-virtual {p1, v1, v2}, Lcom/gunes/tv/SeekThumbnailProvider;->onSeekSessionStarted(J)V

    .line 284
    :cond_3
    iget-wide p1, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->primeInitialPreviewFrame(J)V

    .line 285
    iget-wide p1, p0, Lcom/gunes/tv/SmartSeekManager;->accumulatedSeekMs:J

    cmp-long p1, p1, v7

    if-ltz p1, :cond_4

    move p1, v0

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    :goto_1
    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/SmartSeekManager;->showOverlay(ZZ)V

    .line 286
    iget-wide v2, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    move-wide v6, v5

    iget-wide v4, p0, Lcom/gunes/tv/SmartSeekManager;->sessionStartPosition:J

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/SmartSeekManager;->updateTimelineAndCardPosition(JJJ)V

    .line 287
    iget-wide p1, v1, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SmartSeekManager;->updateThumbnailPreview(J)V

    return-void

    :cond_5
    :goto_2
    move-object v1, p0

    return-void
.end method

.method public final onTimeBarScrubStop()V
    .locals 4

    .line 314
    iget-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isTimeBarScrubbing:Z

    if-nez v0, :cond_0

    return-void

    .line 315
    :cond_0
    iget-wide v0, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/SmartSeekManager;->formatTime(J)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->formatTotalSeek()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Scrub Bitti: Hedef="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmartSeekDebug"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 316
    iput-boolean v0, p0, Lcom/gunes/tv/SmartSeekManager;->isTimeBarScrubbing:Z

    .line 317
    iput v0, p0, Lcom/gunes/tv/SmartSeekManager;->seekDirection:I

    .line 318
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->onSeekSessionEnded()V

    .line 319
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v0, :cond_2

    iget-wide v1, p0, Lcom/gunes/tv/SmartSeekManager;->currentTargetPosition:J

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/SeekThumbnailProvider;->schedulePreWarm(J)V

    .line 320
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/SmartSeekManager;->flushPendingThumbnailRequest()V

    .line 321
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->hideOverlayRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 322
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->hideOverlayRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1c2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final release()V
    .locals 2

    .line 328
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 329
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->currentActiveAnimator:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    .line 330
    :cond_0
    iput-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->currentActiveAnimator:Landroid/animation/AnimatorSet;

    .line 331
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->setOnLiveTextureFrameRendered(Lkotlin/jvm/functions/Function0;)V

    .line 332
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider;->onSeekSessionEnded()V

    .line 333
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailProvider:Lcom/gunes/tv/SeekThumbnailProvider;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->bindPreviewTextureView(Landroid/view/TextureView;)V

    :cond_3
    return-void
.end method

.method public final setPosterUrl(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 166
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/gunes/tv/SmartSeekManager;->currentPosterUrl:Ljava/lang/String;

    .line 167
    iget-object v1, p0, Lcom/gunes/tv/SmartSeekManager;->thumbnailPosterBg:Landroid/widget/ImageView;

    if-nez v1, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_2

    const/4 v0, 0x0

    .line 170
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 171
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/SmartSeekManager;

    .line 172
    iget-object v0, p0, Lcom/gunes/tv/SmartSeekManager;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 173
    invoke-virtual {v0, p1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    .line 174
    invoke-virtual {p1}, Lcom/bumptech/glide/RequestBuilder;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/bumptech/glide/RequestBuilder;

    .line 175
    invoke-virtual {p1, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    move-result-object p1

    .line 171
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_1
    invoke-static {p1}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    return-void

    .line 178
    :cond_2
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0x8

    .line 179
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
