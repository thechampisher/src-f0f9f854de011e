.class public final synthetic Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/UserChannelListDao_Impl;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/UserChannelListDao_Impl;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda16;->f$0:Lcom/gunes/tv/UserChannelListDao_Impl;

    iput-object p2, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda16;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda16;->f$0:Lcom/gunes/tv/UserChannelListDao_Impl;

    iget-object v1, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda16;->f$1:Ljava/util/List;

    check-cast p1, Landroidx/sqlite/SQLiteConnection;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/UserChannelListDao_Impl;->$r8$lambda$zm9MtxE3abB5spmi9AJEgXv3pKg(Lcom/gunes/tv/UserChannelListDao_Impl;Ljava/util/List;Landroidx/sqlite/SQLiteConnection;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
