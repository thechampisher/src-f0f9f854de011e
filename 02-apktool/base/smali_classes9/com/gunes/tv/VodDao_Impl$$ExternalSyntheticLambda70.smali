.class public final synthetic Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda70;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodDao_Impl;

.field public final synthetic f$1:Lcom/gunes/tv/PlaybackState;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodDao_Impl;Lcom/gunes/tv/PlaybackState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda70;->f$0:Lcom/gunes/tv/VodDao_Impl;

    iput-object p2, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda70;->f$1:Lcom/gunes/tv/PlaybackState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda70;->f$0:Lcom/gunes/tv/VodDao_Impl;

    iget-object v1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda70;->f$1:Lcom/gunes/tv/PlaybackState;

    check-cast p1, Landroidx/sqlite/SQLiteConnection;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/VodDao_Impl;->$r8$lambda$wvH9j5-QNdspgdd_YreA_EFJ6us(Lcom/gunes/tv/VodDao_Impl;Lcom/gunes/tv/PlaybackState;Landroidx/sqlite/SQLiteConnection;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
