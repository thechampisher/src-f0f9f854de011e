.class public final synthetic Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda57;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/media3/common/Tracks$Group;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/common/Tracks$Group;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda57;->f$0:Landroidx/media3/common/Tracks$Group;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda57;->f$0:Landroidx/media3/common/Tracks$Group;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/gunes/tv/PlayerFragmentUIKt;->$r8$lambda$HcUjA222ReYfBiNahnBCmTIlsBM(Landroidx/media3/common/Tracks$Group;I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
