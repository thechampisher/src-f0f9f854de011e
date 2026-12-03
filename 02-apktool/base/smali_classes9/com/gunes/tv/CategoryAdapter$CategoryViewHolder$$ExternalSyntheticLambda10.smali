.class public final synthetic Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/CategoryAdapter;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/CategoryAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda10;->f$0:Lcom/gunes/tv/CategoryAdapter;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda10;->f$0:Lcom/gunes/tv/CategoryAdapter;

    check-cast p1, Lcom/gunes/tv/Channel;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-static {v0, p1, p2}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->$r8$lambda$_nZ9JCXOYXK2VrBqgtcPJqj7SEM(Lcom/gunes/tv/CategoryAdapter;Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
