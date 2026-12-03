.class final Lorg/mozilla/geckoview/Autofill$Support;
.super Ljava/lang/Object;
.source "Autofill.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Support"
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "AutofillSupport"


# instance fields
.field private final mAutofillSession:Lorg/mozilla/geckoview/Autofill$Session;

.field private mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

.field private final mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 992
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 993
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 994
    new-instance v0, Lorg/mozilla/geckoview/Autofill$Session;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/Autofill$Session;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mAutofillSession:Lorg/mozilla/geckoview/Autofill$Session;

    return-void
.end method

.method private addValues(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

    .line 1064
    const-string/jumbo v0, "uuid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1069
    :cond_0
    const-string/jumbo v1, "value"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1070
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v2

    if-nez v2, :cond_1

    .line 1072
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Cannot find node uuid="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSupport"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1075
    :cond_1
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1076
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    .line 1077
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1078
    iput-object v1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->value:Ljava/lang/String;

    .line 1080
    const-string v0, "children"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1082
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    .line 1083
    invoke-direct {p0, v2}, Lorg/mozilla/geckoview/Autofill$Support;->addValues(Lorg/mozilla/gecko/util/GeckoBundle;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method addNode(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 1052
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    .line 1053
    new-instance v1, Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->getDefaultDimensions()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, p1, v2, v3}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Landroid/graphics/Rect;Ljava/lang/String;)V

    .line 1055
    invoke-virtual {v0, v1, p2}, Lorg/mozilla/geckoview/Autofill$Session;->addRoot(Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 1056
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->addValues(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1058
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_0

    .line 1059
    iget-object p2, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    invoke-interface {p1, p2, v1, v0}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeAdd(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    :cond_0
    return-void
.end method

.method clear()V
    .locals 2

    .line 1153
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1161
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->clear(Ljava/lang/String;)V

    .line 1162
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz v0, :cond_1

    .line 1163
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, v1}, Lorg/mozilla/geckoview/Autofill$Delegate;->onSessionCancel(Lorg/mozilla/geckoview/GeckoSession;)V

    :cond_1
    :goto_0
    return-void
.end method

.method commit(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

    .line 1097
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 1101
    :cond_0
    const-string/jumbo v0, "uuid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1102
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1104
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot find node uuid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSupport"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1112
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_2

    .line 1113
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    invoke-interface {p1, v1, v0, v2}, Lorg/mozilla/geckoview/Autofill$Delegate;->onSessionCommit(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;
    .locals 1

    .line 1045
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1047
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mAutofillSession:Lorg/mozilla/geckoview/Autofill$Session;

    return-object v0
.end method

.method public getDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;
    .locals 1

    .line 1038
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1040
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    return-object v0
.end method

.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1013
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleMessage "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AutofillSupport"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1014
    const-string v0, "GeckoView:AddAutofill"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "node"

    if-eqz v0, :cond_0

    .line 1015
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lorg/mozilla/geckoview/Autofill$Support;->addNode(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void

    .line 1016
    :cond_0
    const-string p3, "GeckoView:StartAutofill"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 1017
    const-string p1, "sessionId"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->start(Ljava/lang/String;)V

    return-void

    .line 1018
    :cond_1
    const-string p3, "GeckoView:ClearAutofill"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 1019
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->clear()V

    return-void

    .line 1020
    :cond_2
    const-string p3, "GeckoView:OnAutofillFocus"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 1021
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->onFocusChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1022
    :cond_3
    const-string p3, "GeckoView:CommitAutofill"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    .line 1023
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->commit(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void

    .line 1024
    :cond_4
    const-string p3, "GeckoView:UpdateAutofill"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1025
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->update(Lorg/mozilla/gecko/util/GeckoBundle;)V

    :cond_5
    return-void
.end method

.method public onActiveChanged(Z)V
    .locals 3

    .line 1217
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1219
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1225
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz v1, :cond_2

    if-eqz p1, :cond_1

    .line 1227
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    invoke-interface {v1, p1, v0, v2}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeFocus(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    return-void

    .line 1229
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    invoke-interface {v1, p1, v0, v2}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeBlur(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    :cond_2
    :goto_0
    return-void
.end method

.method onFocusChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 6

    .line 1168
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    .line 1169
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 1173
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 1174
    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    move-object v3, v2

    :goto_0
    if-eqz p1, :cond_2

    .line 1175
    const-string/jumbo v4, "uuid"

    invoke-virtual {p1, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_2
    move-object v4, v2

    :goto_1
    if-nez v4, :cond_3

    goto :goto_2

    .line 1181
    :cond_3
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v2

    if-nez v2, :cond_4

    .line 1183
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Cannot find node uuid="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSupport"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    if-eqz p1, :cond_5

    .line 1187
    const-string v5, "screenRect"

    invoke-virtual {p1, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getRectF(Ljava/lang/String;)Landroid/graphics/RectF;

    move-result-object p1

    .line 1188
    invoke-virtual {v2, p1}, Lorg/mozilla/geckoview/Autofill$Node;->setScreenRect(Landroid/graphics/RectF;)V

    .line 1198
    :cond_5
    :goto_2
    invoke-static {v4, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_3

    .line 1203
    :cond_6
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/Autofill$Session;->setFocus(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 1205
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_8

    if-eqz v1, :cond_7

    .line 1207
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v3

    invoke-virtual {v3, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v3

    invoke-interface {p1, v0, v1, v3}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeBlur(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    :cond_7
    if-eqz v4, :cond_8

    .line 1210
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v1

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v1

    invoke-interface {p1, v0, v2, v1}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeFocus(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    :cond_8
    :goto_3
    return-void
.end method

.method public registerListeners()V
    .locals 7

    .line 998
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 999
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v5, "GeckoView:OnAutofillFocus"

    const-string v6, "GeckoView:UpdateAutofill"

    const-string v1, "GeckoView:StartAutofill"

    const-string v2, "GeckoView:AddAutofill"

    const-string v3, "GeckoView:ClearAutofill"

    const-string v4, "GeckoView:CommitAutofill"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    .line 1000
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    return-void
.end method

.method public setDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V
    .locals 0

    .line 1031
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1033
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    return-void
.end method

.method start(Ljava/lang/String;)V
    .locals 1

    .line 1090
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->clear(Ljava/lang/String;)V

    .line 1091
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_0

    .line 1092
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/Autofill$Delegate;->onSessionStart(Lorg/mozilla/geckoview/GeckoSession;)V

    :cond_0
    return-void
.end method

.method update(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 4

    .line 1118
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 1122
    :cond_0
    const-string/jumbo v0, "uuid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1128
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    .line 1129
    const-string/jumbo v2, "value"

    const-string v3, ""

    invoke-virtual {p1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez v1, :cond_1

    .line 1132
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "could not find node "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSupport"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1145
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    iput-object p1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->value:Ljava/lang/String;

    .line 1147
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_2

    .line 1148
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    invoke-interface {p1, v0, v1, v2}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeUpdate(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    :cond_2
    :goto_0
    return-void
.end method
