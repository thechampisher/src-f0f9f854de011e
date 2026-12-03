.class public Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ScrollPositionUpdate"
.end annotation


# static fields
.field public static final SOURCE_OTHER:I = 0x1

.field public static final SOURCE_USER_INTERACTION:I


# instance fields
.field public scrollX:F

.field public scrollY:F

.field public source:I

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;

.field public zoom:F


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 6962
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
