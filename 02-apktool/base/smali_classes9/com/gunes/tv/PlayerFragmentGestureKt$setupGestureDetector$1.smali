.class public final Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "PlayerFragmentGesture.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentGestureKt;->setupGestureDetector(Lcom/gunes/tv/PlayerFragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000)\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0007\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J*\u0010\n\u001a\u00020\u00032\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000c\u001a\u00020\u00052\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000eH\u0016\u00a8\u0006\u0010"
    }
    d2 = {
        "com/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1",
        "Landroid/view/GestureDetector$SimpleOnGestureListener;",
        "onDown",
        "",
        "e",
        "Landroid/view/MotionEvent;",
        "onSingleTapConfirmed",
        "onLongPress",
        "",
        "onDoubleTap",
        "onScroll",
        "e1",
        "e2",
        "distanceX",
        "",
        "distanceY",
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


# instance fields
.field final synthetic $fragment:Lcom/gunes/tv/PlayerFragment;

.field final synthetic $this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    .line 97
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 3

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 149
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isScreenLocked$app_release()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isTouchSpeedBoostHolding$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 150
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "vod"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    const-string v2, "live"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    const-string v2, "iframe"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object v0

    const-string v2, "direct"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 151
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentGestureKt;->access$activeGestureView(Lcom/gunes/tv/PlayerFragment;)Landroid/view/View;

    move-result-object v0

    .line 152
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/4 v2, 0x0

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_2

    return v1

    .line 154
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    const/4 v2, 0x2

    int-to-float v2, v2

    div-float/2addr v0, v2

    cmpl-float p1, p1, v0

    const/4 v0, 0x1

    if-lez p1, :cond_3

    move v1, v0

    .line 155
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getSmartSeekManager$app_release()Lcom/gunes/tv/SmartSeekManager;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1, v1}, Lcom/gunes/tv/SmartSeekManager;->onDoubleTapSeek(Z)V

    :cond_4
    return v0

    :cond_5
    :goto_0
    return v1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 3

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAudioManager$app_release()Landroid/media/AudioManager;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/PlayerFragment;->setGestureStartVolume$app_release(I)V

    .line 100
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 101
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    const/high16 p1, 0x3f000000    # 0.5f

    goto :goto_0

    :cond_0
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    :goto_0
    invoke-virtual {v0, p1}, Lcom/gunes/tv/PlayerFragment;->setGestureStartBrightness$app_release(F)V

    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isScreenLocked$app_release()Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->isSpeedBoostEligible(Lcom/gunes/tv/PlayerFragment;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isTouchSpeedBoostHolding$app_release()Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 140
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isEpgOverlayOpen$app_release()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 141
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/gunes/tv/PlayerFragment;->setTouchSpeedBoostHolding$app_release(Z)V

    .line 142
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isChannelListUserActive$app_release()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 143
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->hideControls(Lcom/gunes/tv/PlayerFragment;)V

    .line 145
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->startSpeedBoost(Lcom/gunes/tv/PlayerFragment;Z)V

    :cond_5
    :goto_0
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 6

    const-string v0, "e2"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 160
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isTouchSpeedBoostHolding$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    if-nez p1, :cond_1

    return v1

    .line 162
    :cond_1
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/PlayerFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    const-string/jumbo v3, "requireContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/gunes/tv/PlayerSettingsManager;->isGesturesEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isScreenLocked$app_release()Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_2

    .line 163
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0}, Lcom/gunes/tv/PlayerFragmentGestureKt;->access$activeGestureView(Lcom/gunes/tv/PlayerFragment;)Landroid/view/View;

    move-result-object v0

    .line 164
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    .line 165
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v3, 0x0

    cmpg-float v4, v0, v3

    if-lez v4, :cond_10

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_3

    goto/16 :goto_2

    :cond_3
    const v3, 0x3ca3d70a    # 0.02f

    mul-float/2addr v3, v2

    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v0

    .line 172
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    cmpg-float v5, v5, v3

    if-ltz v5, :cond_10

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    sub-float v3, v2, v3

    cmpl-float v3, v5, v3

    if-lez v3, :cond_4

    goto/16 :goto_2

    .line 173
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    cmpg-float v3, v3, v4

    if-ltz v3, :cond_10

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    sub-float v4, v0, v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_5

    goto/16 :goto_2

    .line 175
    :cond_5
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p4

    cmpl-float p3, p3, p4

    if-lez p3, :cond_6

    return v1

    .line 177
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    sub-float/2addr p3, p2

    div-float/2addr p3, v0

    const/high16 p2, 0x40400000    # 3.0f

    mul-float/2addr p3, p2

    .line 179
    iget-object p2, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/PlayerFragment;->getGestureFeedbackContainer$app_release()Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_7

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 181
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    const/4 p2, 0x2

    int-to-float p2, p2

    div-float/2addr v2, p2

    cmpg-float p1, p1, v2

    const-string p2, "%"

    const/16 p4, 0x64

    if-gez p1, :cond_b

    .line 182
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getGestureStartBrightness$app_release()F

    move-result p1

    add-float/2addr p1, p3

    const/high16 p3, 0x3f800000    # 1.0f

    cmpl-float v0, p1, p3

    if-lez v0, :cond_8

    move p1, p3

    :cond_8
    const p3, 0x3c23d70a    # 0.01f

    cmpg-float v0, p1, p3

    if-gez v0, :cond_9

    move p1, p3

    .line 185
    :cond_9
    iget-object p3, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p3}, Lcom/gunes/tv/PlayerFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/fragment/app/FragmentActivity;->getWindow()Landroid/view/Window;

    move-result-object p3

    .line 186
    invoke-virtual {p3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 187
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 188
    invoke-virtual {p3, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 189
    iget-object p3, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p3}, Lcom/gunes/tv/PlayerFragment;->getGestureIcon$app_release()Landroid/widget/ImageView;

    move-result-object p3

    if-eqz p3, :cond_a

    sget v0, Lcom/gunes/tv/R$drawable;->ic_brightness:I

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_a
    int-to-float p3, p4

    mul-float/2addr p1, p3

    float-to-int p1, p1

    .line 191
    iget-object p3, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p3}, Lcom/gunes/tv/PlayerFragment;->getGestureText$app_release()Landroid/widget/TextView;

    move-result-object p3

    if-eqz p3, :cond_f

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 193
    :cond_b
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAudioManager$app_release()Landroid/media/AudioManager;

    move-result-object p1

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result p1

    int-to-float v2, p1

    mul-float/2addr p3, v2

    float-to-int p3, p3

    .line 195
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/PlayerFragment;->getGestureStartVolume$app_release()I

    move-result v3

    add-int/2addr v3, p3

    if-le v3, p1, :cond_c

    goto :goto_0

    :cond_c
    move p1, v3

    :goto_0
    if-gez p1, :cond_d

    move p1, v1

    .line 198
    :cond_d
    iget-object p3, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p3}, Lcom/gunes/tv/PlayerFragment;->getAudioManager$app_release()Landroid/media/AudioManager;

    move-result-object p3

    invoke-virtual {p3, v0, p1, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 199
    iget-object p3, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p3}, Lcom/gunes/tv/PlayerFragment;->getGestureIcon$app_release()Landroid/widget/ImageView;

    move-result-object p3

    if-eqz p3, :cond_e

    const v0, 0x1080032

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_e
    int-to-float p1, p1

    div-float/2addr p1, v2

    int-to-float p3, p4

    mul-float/2addr p1, p3

    float-to-int p1, p1

    .line 201
    iget-object p3, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p3}, Lcom/gunes/tv/PlayerFragment;->getGestureText$app_release()Landroid/widget/TextView;

    move-result-object p3

    if-eqz p3, :cond_f

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_f
    :goto_1
    const/4 p1, 0x1

    return p1

    :cond_10
    :goto_2
    return v1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 3

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isSpeedBoostActive$app_release()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isTouchSpeedBoostHolding$app_release()Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_1

    .line 109
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isScreenLocked$app_release()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 110
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->showLockCenterButtonTemporarily(Lcom/gunes/tv/PlayerFragment;)V

    return v0

    .line 113
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isEpgOverlayOpen$app_release()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 114
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->toggleEpgOverlay(Lcom/gunes/tv/PlayerFragment;)V

    return v0

    .line 117
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getVisionStudioOverlay$app_release()Lcom/gunes/tv/GunesVisionStudioOverlay;

    move-result-object p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->isStudioOpen()Z

    move-result p1

    if-ne p1, v0, :cond_4

    .line 118
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getVisionStudioOverlay$app_release()Lcom/gunes/tv/GunesVisionStudioOverlay;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-static {p1, v2, v0, v1}, Lcom/gunes/tv/GunesVisionStudioOverlay;->hideStudioDrawer$default(Lcom/gunes/tv/GunesVisionStudioOverlay;ZILjava/lang/Object;)V

    :cond_3
    return v0

    .line 121
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAudioStudioOverlay$app_release()Lcom/gunes/tv/GunesAudioStudioOverlay;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->isStudioOpen()Z

    move-result p1

    if-ne p1, v0, :cond_6

    .line 122
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAudioStudioOverlay$app_release()Lcom/gunes/tv/GunesAudioStudioOverlay;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-static {p1, v2, v0, v1}, Lcom/gunes/tv/GunesAudioStudioOverlay;->hideStudioDrawer$default(Lcom/gunes/tv/GunesAudioStudioOverlay;ZILjava/lang/Object;)V

    :cond_5
    return v0

    .line 125
    :cond_6
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isControllerVisible$app_release()Z

    move-result p1

    if-nez p1, :cond_8

    .line 126
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isChannelListUserActive$app_release()Z

    move-result p1

    if-nez p1, :cond_8

    .line 127
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/media3/ui/PlayerView;->isControllerFullyVisible()Z

    move-result p1

    if-nez p1, :cond_8

    .line 128
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$this_setupGestureDetector:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getAnimationPlayerView$app_release()Landroidx/media3/ui/PlayerView;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/media3/ui/PlayerView;->isControllerFullyVisible()Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_0

    .line 132
    :cond_7
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->showControls(Lcom/gunes/tv/PlayerFragment;)V

    goto :goto_1

    .line 130
    :cond_8
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentGestureKt$setupGestureDetector$1;->$fragment:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->hideControls(Lcom/gunes/tv/PlayerFragment;)V

    :cond_9
    :goto_1
    return v0
.end method
