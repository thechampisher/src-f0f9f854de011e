.class public final synthetic Lcom/gunes/tv/VodListFragment$observeCategories$2$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodListFragment;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodListFragment;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/VodListFragment;

    iput-boolean p2, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1$$ExternalSyntheticLambda0;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/VodListFragment;

    iget-boolean v1, p0, Lcom/gunes/tv/VodListFragment$observeCategories$2$1$$ExternalSyntheticLambda0;->f$1:Z

    invoke-static {v0, v1}, Lcom/gunes/tv/VodListFragment$observeCategories$2$1;->$r8$lambda$Cukf1uk25HDDerHRUGn7xbfV8fs(Lcom/gunes/tv/VodListFragment;Z)V

    return-void
.end method
