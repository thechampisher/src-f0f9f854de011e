.class public final synthetic Lorg/conscrypt/metrics/StatsLogImpl$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/conscrypt/metrics/StatsLogImpl;


# direct methods
.method public synthetic constructor <init>(Lorg/conscrypt/metrics/StatsLogImpl;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/conscrypt/metrics/StatsLogImpl$$ExternalSyntheticLambda1;->f$0:Lorg/conscrypt/metrics/StatsLogImpl;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/conscrypt/metrics/StatsLogImpl$$ExternalSyntheticLambda1;->f$0:Lorg/conscrypt/metrics/StatsLogImpl;

    invoke-virtual {v0}, Lorg/conscrypt/metrics/StatsLogImpl;->lambda$startWriterThread$0$org-conscrypt-metrics-StatsLogImpl()V

    return-void
.end method
