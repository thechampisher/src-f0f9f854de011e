.class public final synthetic Lcom/gunes/tv/LiveTvFragment$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/LiveTvFragment;

.field public final synthetic f$1:Lcom/gunes/tv/Service;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/LiveTvFragment;Lcom/gunes/tv/Service;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/LiveTvFragment$$ExternalSyntheticLambda12;->f$0:Lcom/gunes/tv/LiveTvFragment;

    iput-object p2, p0, Lcom/gunes/tv/LiveTvFragment$$ExternalSyntheticLambda12;->f$1:Lcom/gunes/tv/Service;

    iput-wide p3, p0, Lcom/gunes/tv/LiveTvFragment$$ExternalSyntheticLambda12;->f$2:J

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/LiveTvFragment$$ExternalSyntheticLambda12;->f$0:Lcom/gunes/tv/LiveTvFragment;

    iget-object v1, p0, Lcom/gunes/tv/LiveTvFragment$$ExternalSyntheticLambda12;->f$1:Lcom/gunes/tv/Service;

    iget-wide v2, p0, Lcom/gunes/tv/LiveTvFragment$$ExternalSyntheticLambda12;->f$2:J

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/LiveTvFragment;->$r8$lambda$zK5bO21QHCPyPNL2TyMxANI5upg(Lcom/gunes/tv/LiveTvFragment;Lcom/gunes/tv/Service;JLandroid/content/DialogInterface;I)V

    return-void
.end method
