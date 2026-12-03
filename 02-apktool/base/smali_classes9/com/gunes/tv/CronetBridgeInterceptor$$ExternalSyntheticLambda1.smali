.class public final synthetic Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/CronetBridgeInterceptor;

.field public final synthetic f$1:Lorg/chromium/net/CronetEngine;

.field public final synthetic f$2:Lokhttp3/Request;

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/CronetBridgeInterceptor;Lorg/chromium/net/CronetEngine;Lokhttp3/Request;IILjava/util/concurrent/atomic/AtomicReference;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/CronetBridgeInterceptor;

    iput-object p2, p0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;->f$1:Lorg/chromium/net/CronetEngine;

    iput-object p3, p0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;->f$2:Lokhttp3/Request;

    iput p4, p0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;->f$3:I

    iput p5, p0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;->f$4:I

    iput-object p6, p0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;->f$5:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/CronetBridgeInterceptor;

    iget-object v1, p0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;->f$1:Lorg/chromium/net/CronetEngine;

    iget-object v2, p0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;->f$2:Lokhttp3/Request;

    iget v3, p0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;->f$3:I

    iget v4, p0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;->f$4:I

    iget-object v5, p0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;->f$5:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/CronetBridgeInterceptor;->$r8$lambda$p-YhuDRvn11V-tyvgbEUyp2B79w(Lcom/gunes/tv/CronetBridgeInterceptor;Lorg/chromium/net/CronetEngine;Lokhttp3/Request;IILjava/util/concurrent/atomic/AtomicReference;)Lokhttp3/Response;

    move-result-object v0

    return-object v0
.end method
