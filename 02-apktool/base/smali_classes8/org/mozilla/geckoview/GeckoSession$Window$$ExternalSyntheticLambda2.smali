.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/ProfilerController;

.field public final synthetic f$1:Ljava/lang/Double;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/ProfilerController;Ljava/lang/Double;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/ProfilerController;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Double;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/ProfilerController;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Double;

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Window;->lambda$onLoadRequest$0(Lorg/mozilla/geckoview/ProfilerController;Ljava/lang/Double;)V

    return-void
.end method
