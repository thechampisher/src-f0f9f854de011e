.class final Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;
.super Lorg/mozilla/gecko/IGeckoEditableChild$Stub;
.source "GeckoEditableChild.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoEditableChild;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RemoteChild"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/GeckoEditableChild;


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/GeckoEditableChild;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-direct {p0}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/GeckoEditableChild;Lorg/mozilla/gecko/GeckoEditableChild-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;-><init>(Lorg/mozilla/gecko/GeckoEditableChild;)V

    return-void
.end method


# virtual methods
.method public onImeAddCompositionRange(IIIIIZIII)V
    .locals 10

    .line 89
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-virtual/range {v0 .. v9}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeAddCompositionRange(IIIIIZIII)V

    return-void
.end method

.method public onImeInsertImage([BLjava/lang/String;)V
    .locals 1

    .line 75
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeInsertImage([BLjava/lang/String;)V

    return-void
.end method

.method public onImeReplaceText(IILjava/lang/String;)V
    .locals 1

    .line 70
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeReplaceText(IILjava/lang/String;)V

    return-void
.end method

.method public onImeRequestCommit()V
    .locals 1

    .line 113
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeRequestCommit()V

    return-void
.end method

.method public onImeRequestCursorUpdates(I)V
    .locals 1

    .line 108
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeRequestCursorUpdates(I)V

    return-void
.end method

.method public onImeSynchronize()V
    .locals 1

    .line 65
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeSynchronize()V

    return-void
.end method

.method public onImeUpdateComposition(III)V
    .locals 1

    .line 103
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeUpdateComposition(III)V

    return-void
.end method

.method public onKeyEvent(IIIIIJIIIZLandroid/view/KeyEvent;)V
    .locals 13

    .line 49
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    move v1, p1

    move v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-wide/from16 v6, p6

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move-object/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/mozilla/gecko/GeckoEditableChild;->onKeyEvent(IIIIIJIIIZLandroid/view/KeyEvent;)V

    return-void
.end method

.method public transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .locals 1

    .line 33
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/GeckoEditableChild;->transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V

    return-void
.end method
