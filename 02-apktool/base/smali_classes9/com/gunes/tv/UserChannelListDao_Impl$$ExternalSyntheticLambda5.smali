.class public final synthetic Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/UserChannelListDao_Impl;

.field public final synthetic f$1:Lcom/gunes/tv/UserChannelListEntity;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/UserChannelListDao_Impl;Lcom/gunes/tv/UserChannelListEntity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda5;->f$0:Lcom/gunes/tv/UserChannelListDao_Impl;

    iput-object p2, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda5;->f$1:Lcom/gunes/tv/UserChannelListEntity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda5;->f$0:Lcom/gunes/tv/UserChannelListDao_Impl;

    iget-object v1, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda5;->f$1:Lcom/gunes/tv/UserChannelListEntity;

    check-cast p1, Landroidx/sqlite/SQLiteConnection;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/UserChannelListDao_Impl;->$r8$lambda$hH4tTP520S_Zheo4zdTCWAnCqDE(Lcom/gunes/tv/UserChannelListDao_Impl;Lcom/gunes/tv/UserChannelListEntity;Landroidx/sqlite/SQLiteConnection;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
