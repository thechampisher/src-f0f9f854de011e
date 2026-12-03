.class public final synthetic Lcom/gunes/tv/LiveChannelCacheDao_Impl$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/LiveChannelCacheDao_Impl;

.field public final synthetic f$1:Lcom/gunes/tv/LiveChannelCacheMetaEntity;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/LiveChannelCacheDao_Impl;Lcom/gunes/tv/LiveChannelCacheMetaEntity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/LiveChannelCacheDao_Impl$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/LiveChannelCacheDao_Impl;

    iput-object p2, p0, Lcom/gunes/tv/LiveChannelCacheDao_Impl$$ExternalSyntheticLambda3;->f$1:Lcom/gunes/tv/LiveChannelCacheMetaEntity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/LiveChannelCacheDao_Impl$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/LiveChannelCacheDao_Impl;

    iget-object v1, p0, Lcom/gunes/tv/LiveChannelCacheDao_Impl$$ExternalSyntheticLambda3;->f$1:Lcom/gunes/tv/LiveChannelCacheMetaEntity;

    check-cast p1, Landroidx/sqlite/SQLiteConnection;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/LiveChannelCacheDao_Impl;->$r8$lambda$Uhi_e5YnaIb2wLLbkDQOnKgwnZU(Lcom/gunes/tv/LiveChannelCacheDao_Impl;Lcom/gunes/tv/LiveChannelCacheMetaEntity;Landroidx/sqlite/SQLiteConnection;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
