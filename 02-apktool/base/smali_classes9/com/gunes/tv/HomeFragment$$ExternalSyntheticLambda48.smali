.class public final synthetic Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda48;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/HomeFragment;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/HomeFragment;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda48;->f$0:Lcom/gunes/tv/HomeFragment;

    iput-boolean p2, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda48;->f$1:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda48;->f$0:Lcom/gunes/tv/HomeFragment;

    iget-boolean v1, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda48;->f$1:Z

    check-cast p1, Lcom/gunes/tv/Channel;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/HomeFragment;->$r8$lambda$2KqV68qdGyd31AWYDtGgV9XZzD0(Lcom/gunes/tv/HomeFragment;ZLcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
