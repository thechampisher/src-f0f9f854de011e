.class public final synthetic Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:I

.field public final synthetic f$10:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Ljava/lang/String;

.field public final synthetic f$8:Ljava/lang/String;

.field public final synthetic f$9:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$0:Ljava/lang/String;

    iput p2, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$1:I

    iput-object p3, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$6:Ljava/lang/String;

    iput-object p8, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$7:Ljava/lang/String;

    iput-object p9, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$8:Ljava/lang/String;

    iput-object p10, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$9:Ljava/lang/String;

    iput p11, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$10:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$0:Ljava/lang/String;

    iget v1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$1:I

    iget-object v2, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$6:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$7:Ljava/lang/String;

    iget-object v8, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$8:Ljava/lang/String;

    iget-object v9, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$9:Ljava/lang/String;

    iget v10, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda60;->f$10:I

    move-object v11, p1

    check-cast v11, Landroidx/sqlite/SQLiteConnection;

    invoke-static/range {v0 .. v11}, Lcom/gunes/tv/VodDao_Impl;->$r8$lambda$OCMrHvaY3DhqlNLdxJEAy1Zthw4(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroidx/sqlite/SQLiteConnection;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
