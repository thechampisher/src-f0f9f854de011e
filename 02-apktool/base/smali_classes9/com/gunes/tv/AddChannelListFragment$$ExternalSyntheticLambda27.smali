.class public final synthetic Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/IptvnatorPlaylistEntry;

.field public final synthetic f$1:Lcom/gunes/tv/AddChannelListFragment;

.field public final synthetic f$2:Lcom/gunes/tv/MainActivity;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/IptvnatorPlaylistEntry;Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;->f$0:Lcom/gunes/tv/IptvnatorPlaylistEntry;

    iput-object p2, p0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;->f$1:Lcom/gunes/tv/AddChannelListFragment;

    iput-object p3, p0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;->f$2:Lcom/gunes/tv/MainActivity;

    iput-object p4, p0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;->f$0:Lcom/gunes/tv/IptvnatorPlaylistEntry;

    iget-object v1, p0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;->f$1:Lcom/gunes/tv/AddChannelListFragment;

    iget-object v2, p0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;->f$2:Lcom/gunes/tv/MainActivity;

    iget-object v3, p0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/AddChannelListFragment$$ExternalSyntheticLambda27;->f$5:Ljava/lang/String;

    move-object v6, p1

    move v7, p2

    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/AddChannelListFragment;->$r8$lambda$xPKyt5Bi25l91O4UsRE5ioTQ5vM(Lcom/gunes/tv/IptvnatorPlaylistEntry;Lcom/gunes/tv/AddChannelListFragment;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
