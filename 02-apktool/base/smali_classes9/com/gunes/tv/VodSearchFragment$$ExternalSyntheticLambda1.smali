.class public final synthetic Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodSearchFragment;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/VodSearchFragment;

    iput-object p2, p0, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/VodSearchFragment;

    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    check-cast p1, Landroid/view/View;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/VodSearchFragment;->$r8$lambda$Xek7jCALj7Pp2qY2EuySIWxjIw4(Lcom/gunes/tv/VodSearchFragment;Ljava/lang/String;Landroid/view/View;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
