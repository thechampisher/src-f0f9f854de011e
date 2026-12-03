.class public final synthetic Lcom/gunes/tv/TvHomeScreenManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/TvHomeScreenManager;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/TvHomeScreenManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/TvHomeScreenManager$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/TvHomeScreenManager;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/TvHomeScreenManager$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/TvHomeScreenManager;

    invoke-static {v0}, Lcom/gunes/tv/TvHomeScreenManager;->$r8$lambda$UkJSRnKPV3oe6J2KbI27Nkx83OY(Lcom/gunes/tv/TvHomeScreenManager;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method
