.class public final synthetic Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/WebWatchAdapter;

.field public final synthetic f$1:Lcom/gunes/tv/WebWatchItem;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/WebWatchAdapter;Lcom/gunes/tv/WebWatchItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/WebWatchAdapter;

    iput-object p2, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/WebWatchItem;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/WebWatchAdapter;

    iget-object v1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/WebWatchItem;

    check-cast p1, Landroid/view/View;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->$r8$lambda$nZuibsViTvt-CGODye1LIo3Ku0g(Lcom/gunes/tv/WebWatchAdapter;Lcom/gunes/tv/WebWatchItem;Landroid/view/View;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
