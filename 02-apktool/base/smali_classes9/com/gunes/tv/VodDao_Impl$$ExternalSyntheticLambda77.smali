.class public final synthetic Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;->f$0:Ljava/lang/String;

    iput p2, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;->f$1:I

    iput-object p3, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;->f$4:Ljava/lang/String;

    iput p6, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;->f$5:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;->f$0:Ljava/lang/String;

    iget v1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;->f$1:I

    iget-object v2, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;->f$4:Ljava/lang/String;

    iget v5, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda77;->f$5:I

    move-object v6, p1

    check-cast v6, Landroidx/sqlite/SQLiteConnection;

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/VodDao_Impl;->$r8$lambda$L1i--2nI6MkIocXdwbbec7fq8PA(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroidx/sqlite/SQLiteConnection;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
