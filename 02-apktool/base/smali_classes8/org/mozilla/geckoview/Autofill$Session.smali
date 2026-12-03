.class public final Lorg/mozilla/geckoview/Autofill$Session;
.super Ljava/lang/Object;
.source "Autofill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Session"
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "AutofillSession"


# instance fields
.field private mCurrentIndex:I

.field private mFocusedUuid:Ljava/lang/String;

.field private final mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mId:Ljava/lang/String;

.field private mIdToNode:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/geckoview/Autofill$Node;",
            ">;"
        }
    .end annotation
.end field

.field private mRoot:Lorg/mozilla/geckoview/Autofill$Node;

.field private mUuidToNodeData:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/Autofill$NodeData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 152
    iput v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mCurrentIndex:I

    const/4 v0, 0x0

    .line 153
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 156
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 159
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 161
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->clear(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method addNode(Lorg/mozilla/geckoview/Autofill$Node;)V
    .locals 3

    .line 265
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/Autofill$NodeData;

    if-nez v0, :cond_0

    .line 267
    iget v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mCurrentIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mCurrentIndex:I

    .line 268
    new-instance v1, Lorg/mozilla/geckoview/Autofill$NodeData;

    invoke-direct {v1, v0, p1}, Lorg/mozilla/geckoview/Autofill$NodeData;-><init>(ILorg/mozilla/geckoview/Autofill$Node;)V

    .line 269
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v1

    goto :goto_0

    .line 271
    :cond_0
    iput-object p1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->node:Lorg/mozilla/geckoview/Autofill$Node;

    .line 274
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mIdToNode:Landroid/util/SparseArray;

    iget v0, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    invoke-virtual {v1, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 275
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getChildren()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/Autofill$Node;

    .line 276
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->addNode(Lorg/mozilla/geckoview/Autofill$Node;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method addRoot(Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 255
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Node;->addChild(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$Node;

    .line 256
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->addNode(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 257
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object p1

    iput-object p2, p1, Lorg/mozilla/geckoview/Autofill$NodeData;->callback:Lorg/mozilla/gecko/util/EventCallback;

    return-void
.end method

.method public autofill(Landroid/util/SparseArray;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    .line 206
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 208
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 212
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    .line 214
    :goto_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 215
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 216
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(I)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v3

    .line 217
    const-string v4, "AutofillSession"

    if-nez v3, :cond_1

    .line 218
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Could not find node id="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 222
    :cond_1
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 228
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v5

    if-ne v3, v5, :cond_2

    .line 231
    const-string v2, "Ignoring autofill on session root."

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 235
    :cond_2
    invoke-virtual {v3}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v4

    .line 236
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 237
    new-instance v5, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v5}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    :cond_3
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 242
    :cond_4
    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/Autofill$Node;

    .line 243
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    .line 244
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    iget-object v2, v2, Lorg/mozilla/geckoview/Autofill$NodeData;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 246
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    goto :goto_2

    :cond_5
    :goto_3
    return-void
.end method

.method clear(Ljava/lang/String;)V
    .locals 1

    .line 173
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    const/4 v0, 0x0

    .line 174
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 175
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getDefaultDimensions()Landroid/graphics/Rect;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/Autofill$Node;->newDummyRoot(Landroid/graphics/Rect;Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 176
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mIdToNode:Landroid/util/SparseArray;

    .line 177
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    .line 178
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->addNode(Lorg/mozilla/geckoview/Autofill$Node;)V

    return-void
.end method

.method public dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;
    .locals 1

    .line 194
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 195
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public fillViewStructure(Landroid/view/View;Landroid/view/ViewStructure;I)V
    .locals 1

    .line 391
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 392
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/mozilla/geckoview/Autofill$Session;->fillViewStructure(Lorg/mozilla/geckoview/Autofill$Node;Landroid/view/View;Landroid/view/ViewStructure;I)V

    return-void
.end method

.method public fillViewStructure(Lorg/mozilla/geckoview/Autofill$Node;Landroid/view/View;Landroid/view/ViewStructure;I)V
    .locals 10

    .line 403
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 409
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 414
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    .line 415
    invoke-static {p2}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/View;)Landroid/view/autofill/AutofillId;

    move-result-object v1

    iget v3, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    invoke-static {p3, v1, v3}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/ViewStructure;Landroid/view/autofill/AutofillId;I)V

    .line 416
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDomain()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/ViewStructure;Ljava/lang/String;)V

    .line 417
    iget-object v1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->value:Ljava/lang/String;

    invoke-static {v1}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    move-result-object v1

    invoke-static {p3, v1}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/ViewStructure;Landroid/view/autofill/AutofillValue;)V

    .line 420
    :cond_1
    iget v0, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1, v1, v1}, Landroid/view/ViewStructure;->setId(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v8

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v9

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p3

    invoke-virtual/range {v3 .. v9}, Landroid/view/ViewStructure;->setDimens(IIIIII)V

    .line 424
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p3, v2, :cond_3

    .line 426
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getTag()Ljava/lang/String;

    move-result-object p3

    invoke-static {v3, p3}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/ViewStructure;Ljava/lang/String;)Landroid/view/ViewStructure$HtmlInfo$Builder;

    move-result-object p3

    .line 427
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getAttributes()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 428
    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/Autofill$Node;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p3, v1, v4}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/ViewStructure$HtmlInfo$Builder;Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewStructure$HtmlInfo$Builder;

    goto :goto_0

    .line 431
    :cond_2
    invoke-static {p3}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/ViewStructure$HtmlInfo$Builder;)Landroid/view/ViewStructure$HtmlInfo;

    move-result-object p3

    invoke-static {v3, p3}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/ViewStructure;Landroid/view/ViewStructure$HtmlInfo;)V

    .line 434
    :cond_3
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getChildren()Ljava/util/Collection;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Collection;->size()I

    move-result p3

    invoke-virtual {v3, p3}, Landroid/view/ViewStructure;->setChildCount(I)V

    .line 437
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getChildren()Ljava/util/Collection;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const/4 v0, 0x0

    move v1, v0

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/geckoview/Autofill$Node;

    .line 438
    invoke-virtual {v3, v1}, Landroid/view/ViewStructure;->newChild(I)Landroid/view/ViewStructure;

    move-result-object v5

    .line 439
    invoke-virtual {p0, v4, p2, v5, p4}, Lorg/mozilla/geckoview/Autofill$Session;->fillViewStructure(Lorg/mozilla/geckoview/Autofill$Node;Landroid/view/View;Landroid/view/ViewStructure;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 443
    :cond_4
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getTag()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    const-string p3, "textarea"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const-string p4, "input"

    const/4 v4, 0x1

    if-nez p3, :cond_6

    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    if-lez v1, :cond_5

    .line 458
    const-string p2, "android.view.ViewGroup"

    invoke-virtual {v3, p2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    goto :goto_3

    .line 460
    :cond_5
    const-string p2, "android.view.View"

    invoke-virtual {v3, p2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    goto :goto_3

    .line 446
    :cond_6
    const-string p2, "android.widget.EditText"

    invoke-virtual {v3, p2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    .line 447
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getEnabled()Z

    move-result p2

    invoke-virtual {v3, p2}, Landroid/view/ViewStructure;->setEnabled(Z)V

    .line 448
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getFocusable()Z

    move-result p2

    invoke-virtual {v3, p2}, Landroid/view/ViewStructure;->setFocusable(Z)V

    .line 449
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    invoke-virtual {v3, p2}, Landroid/view/ViewStructure;->setFocused(Z)V

    .line 450
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->isVisible(Lorg/mozilla/geckoview/Autofill$Node;)Z

    move-result p2

    if-eqz p2, :cond_7

    goto :goto_2

    :cond_7
    const/4 v0, 0x4

    :goto_2
    invoke-virtual {v3, v0}, Landroid/view/ViewStructure;->setVisibility(I)V

    .line 452
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p2, v2, :cond_8

    .line 453
    invoke-static {v3, v4}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/ViewStructure;I)V

    .line 465
    :cond_8
    :goto_3
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p2, v2, :cond_10

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getTag()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    goto :goto_5

    .line 470
    :cond_9
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getHint()I

    move-result p2

    const/4 p3, 0x3

    const/4 p4, 0x2

    if-eqz p2, :cond_d

    if-eq p2, v4, :cond_c

    if-eq p2, p4, :cond_b

    if-eq p2, p3, :cond_a

    goto :goto_4

    .line 496
    :cond_a
    const-string/jumbo p2, "username"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/ViewStructure;[Ljava/lang/String;)V

    const/16 p2, 0xa1

    .line 497
    invoke-static {v3, p2}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/ViewStructure;I)V

    goto :goto_4

    :cond_b
    const/16 p2, 0x11

    .line 489
    invoke-static {v3, p2}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/ViewStructure;I)V

    goto :goto_4

    .line 481
    :cond_c
    const-string p2, "password"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/ViewStructure;[Ljava/lang/String;)V

    const/16 p2, 0xe1

    .line 482
    invoke-static {v3, p2}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/ViewStructure;I)V

    goto :goto_4

    .line 473
    :cond_d
    const-string p2, "emailAddress"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/ViewStructure;[Ljava/lang/String;)V

    const/16 p2, 0x21

    .line 474
    invoke-static {v3, p2}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/ViewStructure;I)V

    .line 509
    :goto_4
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getInputType()I

    move-result p1

    if-eq p1, v4, :cond_f

    if-eq p1, p4, :cond_e

    goto :goto_5

    .line 517
    :cond_e
    const-string p1, "phone"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/ViewStructure;[Ljava/lang/String;)V

    .line 518
    invoke-static {v3, p3}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/ViewStructure;I)V

    return-void

    .line 512
    :cond_f
    invoke-static {v3, p4}, Landroidx/compose/material3/internal/Listener$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/ViewStructure;I)V

    :cond_10
    :goto_5
    return-void
.end method

.method public getDefaultDimensions()Landroid/graphics/Rect;
    .locals 2

    .line 167
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 168
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    return-object v0
.end method

.method public getFocused()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 318
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    return-object v0
.end method

.method public getFocusedData()Lorg/mozilla/geckoview/Autofill$NodeData;
    .locals 1

    .line 332
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 333
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method getId()Ljava/lang/String;
    .locals 1

    .line 364
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    return-object v0
.end method

.method getNode(I)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 349
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mIdToNode:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/Autofill$Node;

    return-object p1
.end method

.method getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 341
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/Autofill$NodeData;

    if-nez p1, :cond_1

    return-object v0

    .line 345
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/Autofill$NodeData;->node:Lorg/mozilla/geckoview/Autofill$Node;

    return-object p1
.end method

.method public getRoot()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 360
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    return-object v0
.end method

.method isEmpty()Z
    .locals 2

    .line 183
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isVisible(Lorg/mozilla/geckoview/Autofill$Node;)Z
    .locals 7

    .line 288
    invoke-static {p1}, Lorg/mozilla/geckoview/Autofill$Node;->-$$Nest$fgetmSessionId(Lorg/mozilla/geckoview/Autofill$Node;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 289
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Requesting visibility for older session "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/Autofill$Node;->-$$Nest$fgetmSessionId(Lorg/mozilla/geckoview/Autofill$Node;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSession"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 292
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    const/4 v2, 0x1

    if-ne v0, p1, :cond_1

    return v2

    .line 296
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    if-nez v0, :cond_2

    return v1

    .line 300
    :cond_2
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v3

    .line 301
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Node;->getParent()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    .line 303
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getParent()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getParent()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v4

    invoke-virtual {v4}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_3
    move-object v4, v5

    .line 304
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v5

    :cond_4
    if-eqz v0, :cond_5

    .line 306
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    :cond_5
    if-eqz v3, :cond_7

    .line 307
    invoke-virtual {v3}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    :cond_6
    return v2

    :cond_7
    return v1
.end method

.method setFocus(Lorg/mozilla/geckoview/Autofill$Node;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 322
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 370
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Session {id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 371
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    .line 373
    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 374
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", focused="

    .line 375
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 376
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", focusedRoot="

    .line 377
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_0

    .line 379
    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 378
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", root="

    .line 380
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 381
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "}"

    .line 382
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
