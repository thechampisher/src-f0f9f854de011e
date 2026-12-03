.class public final synthetic Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:I

.field public final synthetic f$10:Ljava/lang/String;

.field public final synthetic f$11:Ljava/lang/String;

.field public final synthetic f$12:Ljava/lang/String;

.field public final synthetic f$13:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Ljava/lang/String;

.field public final synthetic f$8:Ljava/lang/String;

.field public final synthetic f$9:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$0:Ljava/lang/String;

    iput p2, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$1:I

    iput-object p3, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$6:Ljava/lang/String;

    iput-object p8, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$7:Ljava/lang/String;

    iput-object p9, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$8:Ljava/lang/String;

    iput-object p10, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$9:Ljava/lang/String;

    iput-object p11, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$10:Ljava/lang/String;

    iput-object p12, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$11:Ljava/lang/String;

    iput-object p13, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$12:Ljava/lang/String;

    iput-object p14, p0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$13:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    .line 0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$0:Ljava/lang/String;

    iget v2, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$1:I

    iget-object v3, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    iget-object v4, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$3:Ljava/lang/String;

    iget-object v5, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$4:Ljava/lang/String;

    iget-object v6, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$5:Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$6:Ljava/lang/String;

    iget-object v8, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$7:Ljava/lang/String;

    iget-object v9, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$8:Ljava/lang/String;

    iget-object v10, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$9:Ljava/lang/String;

    iget-object v11, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$10:Ljava/lang/String;

    iget-object v12, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$11:Ljava/lang/String;

    iget-object v13, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$12:Ljava/lang/String;

    iget-object v14, v0, Lcom/gunes/tv/VodDao_Impl$$ExternalSyntheticLambda8;->f$13:Ljava/lang/String;

    move-object/from16 v15, p1

    check-cast v15, Landroidx/sqlite/SQLiteConnection;

    invoke-static/range {v1 .. v15}, Lcom/gunes/tv/VodDao_Impl;->$r8$lambda$2YXYACd44vqQMd9d19BBUPkR8sE(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroidx/sqlite/SQLiteConnection;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method
