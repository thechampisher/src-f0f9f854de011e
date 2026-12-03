.class Lorg/mozilla/gecko/EventDispatcher$1;
.super Ljava/lang/Object;
.source "EventDispatcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/EventDispatcher;->dispose(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/EventDispatcher;

.field final synthetic val$force:Z


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/EventDispatcher;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 169
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher$1;->this$0:Lorg/mozilla/gecko/EventDispatcher;

    iput-boolean p2, p0, Lorg/mozilla/gecko/EventDispatcher$1;->val$force:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 172
    iget-boolean v0, p0, Lorg/mozilla/gecko/EventDispatcher$1;->val$force:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher$1;->this$0:Lorg/mozilla/gecko/EventDispatcher;

    invoke-static {v0}, Lorg/mozilla/gecko/EventDispatcher;->-$$Nest$fgetmAttachedToGecko(Lorg/mozilla/gecko/EventDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 173
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher$1;->this$0:Lorg/mozilla/gecko/EventDispatcher;

    invoke-virtual {v0}, Lorg/mozilla/gecko/EventDispatcher;->disposeNative()V

    return-void
.end method
