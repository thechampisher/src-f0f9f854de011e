.class public final synthetic Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/DiscoveredDevice;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/DiscoveredDevice;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda13;->f$0:Lcom/gunes/tv/DiscoveredDevice;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda13;->f$0:Lcom/gunes/tv/DiscoveredDevice;

    check-cast p1, Lcom/gunes/tv/DiscoveredDevice;

    invoke-static {v0, p1}, Lcom/gunes/tv/WifiTransferDialog;->$r8$lambda$SA-tG4RiUahuR9qfFWUMw4fgfmo(Lcom/gunes/tv/DiscoveredDevice;Lcom/gunes/tv/DiscoveredDevice;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
