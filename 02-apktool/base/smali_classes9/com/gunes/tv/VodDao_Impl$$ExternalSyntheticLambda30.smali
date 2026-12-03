.class public final synthetic Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/gunes/tv/VodDao_Impl;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;ILcom/gunes/tv/VodDao_Impl;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda30;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda30;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda30;->f$2:I

    iput-object p4, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda30;->f$3:Lcom/gunes/tv/VodDao_Impl;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda30;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda30;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda30;->f$2:I

    iget-object v3, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda30;->f$3:Lcom/gunes/tv/VodDao_Impl;

    check-cast p1, Landroidx/sqlite/SQLiteConnection;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/gunes/tv/VodDao_Impl;->$r8$lambda$W6yQz9qGgB-kZPvcTUUdD153OKY(Ljava/lang/String;Ljava/lang/String;ILcom/gunes/tv/VodDao_Impl;Landroidx/sqlite/SQLiteConnection;)Lcom/gunes/tv/VodItemWithSource;

    move-result-object p1

    return-object p1
.end method
