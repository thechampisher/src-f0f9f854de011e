.class Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;
.super Ljava/lang/Object;
.source "GeckoView.java"

# interfaces
.implements Lorg/mozilla/geckoview/Autofill$Delegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AndroidAutofillDelegate"
.end annotation


# instance fields
.field mAutofillManager:Landroid/view/autofill/AutofillManager;

.field mDisabled:Z

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0

    .line 1064
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1066
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mDisabled:Z

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    return-void
.end method

.method private displayRectForId(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;)Landroid/graphics/Rect;
    .locals 2

    if-nez p2, :cond_0

    .line 1084
    new-instance p1, Landroid/graphics/Rect;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2, p2, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p1

    .line 1087
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Node;->getScreenRect()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1088
    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Node;->getScreenRect()Landroid/graphics/Rect;

    move-result-object p1

    return-object p1

    .line 1091
    :cond_1
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 1092
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    move-result-object p2

    invoke-direct {v1, p2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 1093
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->getPageToScreenMatrix(Landroid/graphics/Matrix;)V

    .line 1094
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 1096
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 1097
    invoke-virtual {v1, p1}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    return-object p1
.end method

.method private ensureAutofillManager()V
    .locals 2

    .line 1069
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mDisabled:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1074
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m$8()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/view/autofill/AutofillManager;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 1077
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mDisabled:Z

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onNodeAdd(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 3

    .line 1122
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    iget-object p3, p3, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object p3

    invoke-virtual {p3, p2}, Lorg/mozilla/geckoview/Autofill$Session;->isVisible(Lorg/mozilla/geckoview/Autofill$Node;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 1125
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object p2

    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object p2

    .line 1127
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1129
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    iget-object p3, p3, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object p3

    invoke-virtual {p3, p2}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object p3

    .line 1130
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1132
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1133
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 1137
    :cond_1
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result v2

    invoke-static {v0, v1, v2}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/autofill/AutofillManager;Landroid/view/View;I)V

    .line 1138
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 1139
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result p3

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->displayRectForId(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;)Landroid/graphics/Rect;

    move-result-object p1

    .line 1138
    invoke-static {v0, v1, p3, p1}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/autofill/AutofillManager;Landroid/view/View;ILandroid/graphics/Rect;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1141
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.notifyViewExited or AutofillManager.notifyViewEntered: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onNodeBlur(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    .line 1106
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1107
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    return-void

    .line 1111
    :cond_0
    :try_start_0
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result p3

    invoke-static {p1, p2, p3}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/autofill/AutofillManager;Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1113
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.notifyViewExited: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onNodeFocus(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 2

    .line 1153
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1154
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez v0, :cond_0

    return-void

    .line 1158
    :cond_0
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 1159
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result p3

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->displayRectForId(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;)Landroid/graphics/Rect;

    move-result-object p1

    .line 1158
    invoke-static {v0, v1, p3, p1}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/autofill/AutofillManager;Landroid/view/View;ILandroid/graphics/Rect;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1161
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.notifyViewEntered: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onNodeRemove(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    return-void
.end method

.method public onNodeUpdate(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 1

    .line 1176
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1177
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    return-void

    .line 1181
    :cond_0
    :try_start_0
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 1182
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result v0

    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getValue()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    move-result-object p3

    .line 1181
    invoke-static {p1, p2, v0, p3}, Landroidx/compose/ui/graphics/Api26Bitmap$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/autofill/AutofillManager;Landroid/view/View;ILandroid/view/autofill/AutofillValue;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1184
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.notifyValueChanged: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onSessionCancel(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1190
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1191
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    return-void

    .line 1196
    :cond_0
    :try_start_0
    invoke-static {p1}, Landroidx/compose/ui/graphics/Api26Bitmap$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/autofill/AutofillManager;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1198
    const-string v0, "GeckoView"

    const-string v1, "Failed to call AutofillManager.cancel: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onSessionCommit(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    .line 1207
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1208
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    return-void

    .line 1212
    :cond_0
    :try_start_0
    invoke-static {p1}, Landroidx/compose/ui/graphics/Api26Bitmap$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/autofill/AutofillManager;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1214
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.commit: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onSessionStart(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1220
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1221
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    return-void

    .line 1226
    :cond_0
    :try_start_0
    invoke-static {p1}, Landroidx/compose/ui/graphics/Api26Bitmap$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/autofill/AutofillManager;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1228
    const-string v0, "GeckoView"

    const-string v1, "Failed to call AutofillManager.cancel: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
