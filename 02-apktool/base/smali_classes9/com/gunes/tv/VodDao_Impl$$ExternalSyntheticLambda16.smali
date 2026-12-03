.class public final synthetic Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodDao_Impl;

.field public final synthetic f$1:Landroidx/sqlite/SQLiteConnection;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodDao_Impl;Landroidx/sqlite/SQLiteConnection;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda16;->f$0:Lcom/gunes/tv/VodDao_Impl;

    iput-object p2, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda16;->f$1:Landroidx/sqlite/SQLiteConnection;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda16;->f$0:Lcom/gunes/tv/VodDao_Impl;

    iget-object v1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda16;->f$1:Landroidx/sqlite/SQLiteConnection;

    check-cast p1, Landroidx/collection/LongSparseArray;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/VodDao_Impl;->$r8$lambda$6hgiFyIhZgAJru7nqQkOktbvGa8(Lcom/gunes/tv/VodDao_Impl;Landroidx/sqlite/SQLiteConnection;Landroidx/collection/LongSparseArray;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
