.class public Lorg/mozilla/gecko/EventDispatcher$QueryException;
.super Ljava/lang/Exception;
.source "EventDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/EventDispatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "QueryException"
.end annotation


# instance fields
.field public final data:Ljava/lang/Object;

.field final synthetic this$0:Lorg/mozilla/gecko/EventDispatcher;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/EventDispatcher;Ljava/lang/Object;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->this$0:Lorg/mozilla/gecko/EventDispatcher;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 234
    iput-object p2, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    return-void
.end method
