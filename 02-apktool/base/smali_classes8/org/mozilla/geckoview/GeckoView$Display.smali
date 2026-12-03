.class Lorg/mozilla/geckoview/GeckoView$Display;
.super Ljava/lang/Object;
.source "GeckoView.java"

# interfaces
.implements Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;
.implements Landroidx/core/view/OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Display"
.end annotation


# instance fields
.field private mClippingHeight:I

.field private mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

.field private mDynamicToolbarMaxHeight:I

.field private final mOrigin:[I

.field private mValid:Z

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x2

    .line 106
    new-array p1, p1, [I

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mOrigin:[I

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView$Display;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    return-void
.end method


# virtual methods
.method public acquire(Lorg/mozilla/geckoview/GeckoDisplay;)V
    .locals 3

    .line 115
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 117
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mValid:Z

    if-nez p1, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    iget p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mClippingHeight:I

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoView$Display;->setVerticalClipping(I)V

    .line 124
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView$Display;->onGlobalLayout()V

    .line 125
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 126
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object p1

    .line 128
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    new-instance v1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    .line 129
    invoke-virtual {p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;-><init>(Landroid/view/Surface;)V

    .line 130
    invoke-virtual {p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->surfaceControl(Landroid/view/SurfaceControl;)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 131
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->newSurfaceProvider(Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    move-result-object v1

    .line 132
    invoke-virtual {p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getHeight()I

    move-result p1

    invoke-virtual {v1, v2, p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->size(II)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    move-result-object p1

    .line 133
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->build()Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    move-result-object p1

    .line 128
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoDisplay;->surfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 134
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    iget v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDynamicToolbarMaxHeight:I

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoDisplay;->setDynamicToolbarMaxHeight(I)V

    .line 135
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoView;->setActive(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method capturePixels()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 249
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-nez v0, :cond_0

    .line 250
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Display must be created before pixels can be captured"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 254
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay;->capturePixels()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    .line 207
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-eqz p1, :cond_0

    .line 208
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoDisplay;->windowInsetsChanged(Landroidx/core/view/WindowInsetsCompat;)V

    :cond_0
    return-object p2
.end method

.method public onGlobalLayout()V
    .locals 5

    .line 183
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-nez v0, :cond_0

    goto :goto_0

    .line 186
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 187
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mOrigin:[I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 188
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mOrigin:[I

    const/4 v2, 0x0

    aget v2, v1, v2

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/geckoview/GeckoDisplay;->screenOriginChanged(II)V

    .line 190
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_1

    .line 191
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object v0

    .line 192
    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    invoke-static {v0}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowInsets;)Landroid/view/DisplayCutout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 194
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 195
    invoke-static {v0}, Lcom/android/billingclient/api/zzr$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/DisplayCutout;)I

    move-result v2

    .line 196
    invoke-static {v0}, Lcom/android/billingclient/api/zzr$$ExternalSyntheticApiModelOutline0;->m$3(Landroid/view/DisplayCutout;)I

    move-result v3

    .line 197
    invoke-static {v0}, Lcom/android/billingclient/api/zzr$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/view/DisplayCutout;)I

    move-result v4

    .line 198
    invoke-static {v0}, Lcom/android/billingclient/api/zzr$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/DisplayCutout;)I

    move-result v0

    .line 194
    invoke-virtual {v1, v2, v3, v4, v0}, Lorg/mozilla/geckoview/GeckoDisplay;->safeAreaInsetsChanged(IIII)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onSurfaceChanged(Landroid/view/Surface;Landroid/view/SurfaceControl;II)V
    .locals 3

    .line 158
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 159
    new-instance v2, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    invoke-direct {v2, p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;-><init>(Landroid/view/Surface;)V

    .line 161
    invoke-virtual {v2, p2}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->surfaceControl(Landroid/view/SurfaceControl;)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    move-result-object p1

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 162
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->newSurfaceProvider(Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    move-result-object p1

    .line 163
    invoke-virtual {p1, p3, p4}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->size(II)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    move-result-object p1

    .line 164
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->build()Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    move-result-object p1

    .line 159
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoDisplay;->surfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 165
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    iget p2, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDynamicToolbarMaxHeight:I

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoDisplay;->setDynamicToolbarMaxHeight(I)V

    .line 166
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mValid:Z

    if-nez p1, :cond_0

    .line 167
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/GeckoView;->setActive(Z)V

    .line 170
    :cond_0
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mValid:Z

    return-void
.end method

.method public onSurfaceDestroyed()V
    .locals 2

    .line 175
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 176
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay;->surfaceDestroyed()V

    .line 177
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->setActive(Z)V

    .line 179
    :cond_0
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mValid:Z

    return-void
.end method

.method public release()Lorg/mozilla/geckoview/GeckoDisplay;
    .locals 2

    .line 140
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mValid:Z

    if-eqz v0, :cond_1

    .line 141
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-eqz v0, :cond_0

    .line 142
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay;->surfaceDestroyed()V

    .line 144
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->setActive(Z)V

    .line 147
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    const/4 v1, 0x0

    .line 148
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    return-object v0
.end method

.method public setDynamicToolbarMaxHeight(I)V
    .locals 1

    .line 226
    iput p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDynamicToolbarMaxHeight:I

    const/4 v0, 0x0

    .line 233
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView$Display;->setVerticalClipping(I)V

    .line 235
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-eqz v0, :cond_0

    .line 236
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoDisplay;->setDynamicToolbarMaxHeight(I)V

    :cond_0
    return-void
.end method

.method public setVerticalClipping(I)V
    .locals 1

    .line 218
    iput p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mClippingHeight:I

    .line 220
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-eqz v0, :cond_0

    .line 221
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoDisplay;->setVerticalClipping(I)V

    :cond_0
    return-void
.end method

.method public shouldPinOnScreen()Z
    .locals 1

    .line 214
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay;->shouldPinOnScreen()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
