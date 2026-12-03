.class public final synthetic Lcom/gunes/tv/MainActivityDeepLinkKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/MainActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Lcom/gunes/tv/ExternalOpenKind;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$$ExternalSyntheticLambda0;->f$2:Lcom/gunes/tv/ExternalOpenKind;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/MainActivity;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$$ExternalSyntheticLambda0;->f$2:Lcom/gunes/tv/ExternalOpenKind;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/MainActivityDeepLinkKt;->$r8$lambda$9zHYJb_ouCh_Ki5FhE0Q_dECoh4(Lcom/gunes/tv/MainActivity;Landroid/net/Uri;Lcom/gunes/tv/ExternalOpenKind;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
