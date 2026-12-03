.class public final synthetic Landroidx/media3/cast/Cast$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/cast/Cast$CastContextInitializer;


# instance fields
.field public final synthetic f$0:Landroidx/media3/cast/Cast;

.field public final synthetic f$1:Landroidx/media3/cast/CastParams;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/cast/Cast;Landroidx/media3/cast/CastParams;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/cast/Cast$$ExternalSyntheticLambda2;->f$0:Landroidx/media3/cast/Cast;

    iput-object p2, p0, Landroidx/media3/cast/Cast$$ExternalSyntheticLambda2;->f$1:Landroidx/media3/cast/CastParams;

    return-void
.end method


# virtual methods
.method public final init()Lcom/google/android/gms/tasks/Task;
    .locals 2

    .line 0
    iget-object v0, p0, Landroidx/media3/cast/Cast$$ExternalSyntheticLambda2;->f$0:Landroidx/media3/cast/Cast;

    iget-object v1, p0, Landroidx/media3/cast/Cast$$ExternalSyntheticLambda2;->f$1:Landroidx/media3/cast/CastParams;

    invoke-virtual {v0, v1}, Landroidx/media3/cast/Cast;->lambda$initialize$0$androidx-media3-cast-Cast(Landroidx/media3/cast/CastParams;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    return-object v0
.end method
