.class public final synthetic Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iput-wide p2, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda0;->f$1:J

    iput-object p4, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iget-wide v1, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda0;->f$1:J

    iget-object v3, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/UserChannelListDao_Impl$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    move-object v5, p1

    check-cast v5, Landroidx/sqlite/SQLiteConnection;

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/UserChannelListDao_Impl;->$r8$lambda$S1h7I9bpBg2swaZq8ve7KenJGjQ(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Landroidx/sqlite/SQLiteConnection;)Lcom/gunes/tv/UserChannelListItemEntity;

    move-result-object p1

    return-object p1
.end method
