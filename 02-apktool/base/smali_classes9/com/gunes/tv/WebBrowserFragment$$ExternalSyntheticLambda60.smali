.class public final synthetic Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda60;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda60;->f$0:Lcom/gunes/tv/WebBrowserFragment;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda60;->f$0:Lcom/gunes/tv/WebBrowserFragment;

    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntime;

    check-cast p2, Lorg/mozilla/geckoview/WebExtension;

    invoke-static {v0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment;->$r8$lambda$lTmNxeZD_o77MnH07B134gUcr-I(Lcom/gunes/tv/WebBrowserFragment;Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebExtension;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
