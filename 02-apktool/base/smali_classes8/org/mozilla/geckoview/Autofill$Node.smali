.class public final Lorg/mozilla/geckoview/Autofill$Node;
.super Ljava/lang/Object;
.source "Autofill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Node"
.end annotation


# instance fields
.field private final mAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mChildren:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/Autofill$Node;",
            ">;"
        }
    .end annotation
.end field

.field private final mDimens:Landroid/graphics/Rect;

.field private final mDomain:Ljava/lang/String;

.field private final mEnabled:Z

.field private final mFocusable:Z

.field private final mHint:I

.field private final mInputType:I

.field private final mParent:Lorg/mozilla/geckoview/Autofill$Node;

.field private final mRoot:Lorg/mozilla/geckoview/Autofill$Node;

.field private final mScreenRect:Landroid/graphics/Rect;

.field private final mSessionId:Ljava/lang/String;

.field private final mTag:Ljava/lang/String;

.field private final mUuid:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmSessionId(Lorg/mozilla/geckoview/Autofill$Node;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    return-object p0
.end method

.method constructor <init>(Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 1

    .line 697
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 698
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 699
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    .line 700
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 701
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    .line 702
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    .line 703
    iput-object p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 704
    new-instance p1, Landroidx/collection/ArrayMap;

    invoke-direct {p1}, Landroidx/collection/ArrayMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    const/4 p1, 0x0

    .line 705
    iput-boolean p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 706
    iput-boolean p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    const/4 p1, -0x1

    .line 707
    iput p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    .line 708
    iput p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 709
    const-string p1, ""

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 710
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 711
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 6

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    .line 760
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$Node;Landroid/graphics/Rect;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$Node;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 10

    .line 768
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 769
    const-string v0, "bounds"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 771
    iput-object p5, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 772
    const-string/jumbo v1, "uuid"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 773
    const-string v1, "origin"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 774
    new-instance v1, Landroid/graphics/Rect;

    const-string v3, "left"

    .line 776
    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "top"

    .line 777
    invoke-virtual {v0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "right"

    .line 778
    invoke-virtual {v0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string v6, "bottom"

    .line 779
    invoke-virtual {v0, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {v1, v3, v4, v5, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 780
    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 783
    iput-object p4, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    goto :goto_0

    .line 785
    :cond_0
    iput-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    .line 787
    :goto_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    .line 789
    iput-object p3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    move-object p2, p0

    .line 791
    :goto_1
    iput-object p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 793
    const-string p2, "children"

    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    .line 794
    new-instance p3, Ljava/util/HashMap;

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    array-length v1, p2

    goto :goto_2

    :cond_2
    move v1, v0

    :goto_2
    invoke-direct {p3, v1}, Ljava/util/HashMap;-><init>(I)V

    if-eqz p2, :cond_3

    .line 797
    array-length v1, p2

    move v3, v0

    :goto_3
    if-ge v3, v1, :cond_3

    aget-object v5, p2, v3

    .line 798
    new-instance v4, Lorg/mozilla/geckoview/Autofill$Node;

    iget-object v6, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    move-object v7, p0

    move-object v8, p4

    move-object v9, p5

    invoke-direct/range {v4 .. v9}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$Node;Landroid/graphics/Rect;Ljava/lang/String;)V

    .line 799
    invoke-virtual {v4}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p4

    invoke-interface {p3, p4, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    move-object p4, v8

    goto :goto_3

    :cond_3
    move-object v7, p0

    .line 803
    iput-object p3, v7, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    .line 805
    const-string p2, "tag"

    invoke-virtual {p1, p2, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v7, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 807
    const-string p2, "attributes"

    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    .line 808
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    .line 810
    invoke-virtual {p2}, Lorg/mozilla/gecko/util/GeckoBundle;->keys()[Ljava/lang/String;

    move-result-object p4

    array-length p5, p4

    move v1, v0

    :goto_4
    if-ge v1, p5, :cond_4

    aget-object v3, p4, v1

    .line 811
    invoke-virtual {p2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p3, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 814
    :cond_4
    iput-object p3, v7, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 816
    iget-object p2, v7, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    const-string p3, "editable"

    .line 818
    invoke-virtual {p1, p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    const-string p4, "disabled"

    invoke-virtual {p1, p4, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p4

    .line 817
    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/Autofill$Node;->enabledFromBundle(Ljava/lang/String;ZZ)Z

    move-result p2

    iput-boolean p2, v7, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 819
    iput-boolean p2, v7, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    .line 821
    const-string p2, "type"

    const-string p3, "text"

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    .line 822
    const-string p3, "autofillhint"

    invoke-virtual {p1, p3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 823
    invoke-direct {p0, p2, p1}, Lorg/mozilla/geckoview/Autofill$Node;->typeFromBundle(Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    iput p3, v7, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 824
    invoke-direct {p0, p2, p1}, Lorg/mozilla/geckoview/Autofill$Node;->hintFromBundle(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, v7, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    return-void
.end method

.method private enabledFromBundle(Ljava/lang/String;ZZ)Z
    .locals 1

    .line 829
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "textarea"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "input"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-nez p2, :cond_1

    return v0

    :cond_1
    xor-int/lit8 p1, p3, 0x1

    return p1

    :cond_2
    xor-int/lit8 p1, p3, 0x1

    return p1
.end method

.method private hintFromBundle(Ljava/lang/String;Ljava/lang/String;)I
    .locals 6

    .line 846
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    sparse-switch v0, :sswitch_data_0

    :goto_0
    move p1, v5

    goto :goto_1

    :sswitch_0
    const-string v0, "password"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v1

    goto :goto_1

    :sswitch_1
    const-string v0, "email"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    move p1, v2

    goto :goto_1

    :sswitch_2
    const-string v0, "text"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    move p1, v3

    goto :goto_1

    :sswitch_3
    const-string/jumbo v0, "url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    move p1, v4

    :goto_1
    packed-switch p1, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    return v3

    :pswitch_1
    return v4

    .line 855
    :pswitch_2
    const-string/jumbo p1, "username"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    return v1

    :cond_4
    :goto_2
    return v5

    :pswitch_3
    return v2

    nop

    :sswitch_data_0
    .sparse-switch
        0x1c56f -> :sswitch_3
        0x36452d -> :sswitch_2
        0x5c24b9c -> :sswitch_1
        0x4889ba9b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static newDummyRoot(Landroid/graphics/Rect;Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 694
    new-instance v0, Lorg/mozilla/geckoview/Autofill$Node;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Landroid/graphics/Rect;Ljava/lang/String;)V

    return-object v0
.end method

.method private typeFromBundle(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    .line 866
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v0, :sswitch_data_0

    :goto_0
    move p1, v4

    goto :goto_1

    :sswitch_0
    const-string v0, "password"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x5

    goto :goto_1

    :sswitch_1
    const-string v0, "email"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x4

    goto :goto_1

    :sswitch_2
    const-string v0, "text"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x3

    goto :goto_1

    :sswitch_3
    const-string/jumbo v0, "url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    move p1, v1

    goto :goto_1

    :sswitch_4
    const-string v0, "tel"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    move p1, v2

    goto :goto_1

    :sswitch_5
    const-string v0, "number"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    move p1, v3

    :goto_1
    packed-switch p1, :pswitch_data_0

    goto :goto_2

    .line 877
    :pswitch_0
    const-string/jumbo p1, "username"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    return v3

    :cond_6
    :goto_2
    return v4

    :pswitch_1
    return v3

    :pswitch_2
    return v1

    :pswitch_3
    return v2

    :sswitch_data_0
    .sparse-switch
        -0x3da724b7 -> :sswitch_5
        0x1c01b -> :sswitch_4
        0x1c56f -> :sswitch_3
        0x36452d -> :sswitch_2
        0x5c24b9c -> :sswitch_1
        0x4889ba9b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method addChild(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 2

    .line 612
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public getAttribute(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 629
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getAttributes()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 623
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    return-object v0
.end method

.method public getChildren()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/mozilla/geckoview/Autofill$Node;",
            ">;"
        }
    .end annotation

    .line 606
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method getDimensions()Landroid/graphics/Rect;
    .locals 1

    .line 576
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getDomain()Ljava/lang/String;
    .locals 1

    .line 689
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    return-object v0
.end method

.method public getEnabled()Z
    .locals 1

    .line 639
    iget-boolean v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    return v0
.end method

.method public getFocusable()Z
    .locals 1

    .line 649
    iget-boolean v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    return v0
.end method

.method public getHint()I
    .locals 1

    .line 659
    iget v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    return v0
.end method

.method public getInputType()I
    .locals 1

    .line 669
    iget v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    return v0
.end method

.method getParent()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 564
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    return-object v0
.end method

.method getRoot()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 558
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    return-object v0
.end method

.method public getScreenRect()Landroid/graphics/Rect;
    .locals 1

    .line 587
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 679
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    return-object v0
.end method

.method getUuid()Ljava/lang/String;
    .locals 1

    .line 552
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    return-object v0
.end method

.method setScreenRect(Landroid/graphics/RectF;)V
    .locals 1

    .line 596
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 717
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Node {uuid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 719
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 720
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    .line 721
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 722
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", parent="

    .line 723
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 724
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", root="

    .line 725
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 726
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", dims="

    .line 727
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 728
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", screenRect="

    .line 729
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 730
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Node;->getScreenRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", children=["

    .line 731
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 733
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/geckoview/Autofill$Node;

    .line 734
    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 737
    :cond_2
    const-string v1, "], attrs="

    .line 738
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 739
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 740
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", enabled="

    .line 741
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 742
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", focusable="

    .line 743
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    .line 744
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", hint="

    .line 745
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    .line 746
    invoke-static {v1}, Lorg/mozilla/geckoview/Autofill$Hint;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", type="

    .line 747
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 748
    invoke-static {v1}, Lorg/mozilla/geckoview/Autofill$InputType;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tag="

    .line 749
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 750
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", domain="

    .line 751
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 752
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "}"

    .line 753
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 755
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
