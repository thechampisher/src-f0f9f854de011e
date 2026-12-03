.class public final Lorg/mozilla/gecko/GeckoEditableChild;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "GeckoEditableChild.java"

# interfaces
.implements Lorg/mozilla/gecko/IGeckoEditableChild;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field public static final FLAG_KEEP_CURRENT_COMPOSITION:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoEditableChild"

.field private static final NOTIFY_IME_TO_CANCEL_COMPOSITION:I = 0x9


# instance fields
.field private mCurrentTextLength:I

.field private final mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

.field private mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

.field private final mIsDefault:Z


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/IGeckoEditableParent;Z)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 125
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 126
    iput-boolean p2, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mIsDefault:Z

    if-eqz p1, :cond_0

    .line 129
    invoke-interface {p1}, Lorg/mozilla/gecko/IGeckoEditableParent;->asBinder()Landroid/os/IBinder;

    move-result-object p2

    const-class v0, Lorg/mozilla/gecko/IGeckoEditableParent;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 132
    iput-object p0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    goto :goto_0

    .line 135
    :cond_0
    new-instance p2, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;-><init>(Lorg/mozilla/gecko/GeckoEditableChild;Lorg/mozilla/gecko/GeckoEditableChild-IA;)V

    iput-object p2, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    :goto_0
    if-eqz p1, :cond_1

    .line 139
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoEditableChild;->setParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V

    :cond_1
    return-void
.end method

.method private hasEditableParent()Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 224
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 227
    :cond_0
    const-string v0, "GeckoEditableChild"

    const-string v1, "No editable parent"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method

.method private notifyIME(I)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 245
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x9

    if-ne p1, v0, :cond_1

    :goto_0
    return-void

    .line 257
    :cond_1
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0, v1, p1}, Lorg/mozilla/gecko/IGeckoEditableParent;->notifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 259
    const-string v0, "GeckoEditableChild"

    const-string v1, "Remote call failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private notifyIMEContext(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 10
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 292
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 297
    :cond_0
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 298
    invoke-interface {v0}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    .line 297
    invoke-interface/range {v1 .. v9}, Lorg/mozilla/gecko/IGeckoEditableParent;->notifyIMEContext(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 307
    const-string p2, "GeckoEditableChild"

    const-string p3, "Remote call failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private onDefaultKeyEvent(Landroid/view/KeyEvent;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 438
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 443
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v1}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lorg/mozilla/gecko/IGeckoEditableParent;->onDefaultKeyEvent(Landroid/os/IBinder;Landroid/view/KeyEvent;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 445
    const-string v0, "GeckoEditableChild"

    const-string v1, "Remote call failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private onSelectionChange(IIZ)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
        exceptionMode = "ignore"
    .end annotation

    .line 326
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 330
    :cond_0
    iget v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mCurrentTextLength:I

    if-ltz p1, :cond_1

    if-gt p1, v0, :cond_1

    if-ltz p2, :cond_1

    if-gt p2, v0, :cond_1

    .line 343
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 344
    invoke-interface {v1}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 343
    invoke-interface {v0, v1, p1, p2, p3}, Lorg/mozilla/gecko/IGeckoEditableParent;->onSelectionChange(Landroid/os/IBinder;IIZ)V

    return-void

    .line 332
    :cond_1
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "invalid selection notification range: "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " to "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", length: "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "GeckoEditableChild"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "invalid selection notification range"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private onTextChange(Ljava/lang/CharSequence;IIIZ)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
        exceptionMode = "ignore"
    .end annotation

    .line 370
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 374
    :cond_0
    const-string v0, "GeckoEditableChild"

    if-ltz p2, :cond_6

    if-gt p2, p3, :cond_6

    .line 381
    iget v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mCurrentTextLength:I

    if-le p3, v1, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    move v2, p3

    :goto_0
    if-gt p3, v1, :cond_3

    .line 384
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    add-int/2addr v1, p2

    if-ne p4, v1, :cond_2

    goto :goto_1

    .line 385
    :cond_2
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p5, "newEnd does not match text: "

    invoke-direct {p3, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, " vs "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 387
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    add-int/2addr p2, p1

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 385
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "newEnd does not match text"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 391
    :cond_3
    :goto_1
    iget p4, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mCurrentTextLength:I

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    add-int/2addr v0, p2

    sub-int/2addr v0, v2

    add-int/2addr p4, v0

    iput p4, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mCurrentTextLength:I

    .line 393
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p4

    if-nez p4, :cond_4

    .line 395
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object p4, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 396
    invoke-interface {p4}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p5

    .line 395
    invoke-interface/range {v0 .. v5}, Lorg/mozilla/gecko/IGeckoEditableParent;->onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V

    return-void

    :cond_4
    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p5

    const/4 p1, 0x0

    move v8, v4

    .line 402
    :goto_2
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-ge p1, p2, :cond_5

    const/high16 p2, 0x10000

    add-int/2addr p2, p1

    .line 403
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 404
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object p3, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 405
    invoke-interface {p3}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object p3

    .line 406
    invoke-interface {v2, p1, p2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v6

    add-int v7, v3, p1

    move v9, v5

    move-object v5, p3

    .line 404
    invoke-interface/range {v4 .. v9}, Lorg/mozilla/gecko/IGeckoEditableParent;->onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V

    move v5, v9

    add-int v8, v3, p2

    move p1, p2

    goto :goto_2

    :cond_5
    :goto_3
    return-void

    :cond_6
    move v3, p2

    move v4, p3

    .line 375
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "invalid text notification range: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " to "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "invalid text notification range"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private setParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 145
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 147
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mIsDefault:Z

    if-eqz v0, :cond_0

    .line 150
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/IGeckoEditableParent;->setDefaultChild(Lorg/mozilla/gecko/IGeckoEditableChild;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 152
    const-string v0, "GeckoEditableChild"

    const-string v1, "Failed to set default child"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    return-void
.end method

.method private updateCompositionRects([Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 456
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 461
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v1}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v0, v1, p1, p2}, Lorg/mozilla/gecko/IGeckoEditableParent;->updateCompositionRects(Landroid/os/IBinder;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 463
    const-string p2, "GeckoEditableChild"

    const-string v0, "Remote call failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 234
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eq v0, p0, :cond_0

    .line 235
    invoke-interface {v0}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0

    .line 236
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    invoke-interface {v0}, Lorg/mozilla/gecko/IGeckoEditableParent;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method protected disposeNative()V
    .locals 1

    .line 219
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public native onImeAddCompositionRange(IIIIIZIII)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onImeInsertImage([BLjava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onImeReplaceText(IILjava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onImeRequestCommit()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onImeRequestCursorUpdates(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onImeSynchronize()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onImeUpdateComposition(III)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onKeyEvent(IIIIIJIIIZLandroid/view/KeyEvent;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method
