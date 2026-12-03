.class public final synthetic Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda62;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodDao_Impl;

.field public final synthetic f$1:Lcom/gunes/tv/VodSource;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodDao_Impl;Lcom/gunes/tv/VodSource;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda62;->f$0:Lcom/gunes/tv/VodDao_Impl;

    iput-object p2, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda62;->f$1:Lcom/gunes/tv/VodSource;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda62;->f$0:Lcom/gunes/tv/VodDao_Impl;

    iget-object v1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda62;->f$1:Lcom/gunes/tv/VodSource;

    check-cast p1, Landroidx/sqlite/SQLiteConnection;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/VodDao_Impl;->$r8$lambda$27mBfzf9dOjVxtfzJhN74DgYGPs(Lcom/gunes/tv/VodDao_Impl;Lcom/gunes/tv/VodSource;Landroidx/sqlite/SQLiteConnection;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
