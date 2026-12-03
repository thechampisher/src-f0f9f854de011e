.class final synthetic Lcom/google/android/gms/internal/cast/zzgs;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-cast-framework@@22.3.1"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# instance fields
.field private final synthetic zza:Lcom/google/android/gms/internal/cast/zzgt;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/internal/cast/zzgt;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/zzgs;->zza:Lcom/google/android/gms/internal/cast/zzgt;

    return-void
.end method


# virtual methods
.method public final synthetic doFrame(J)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/zzgs;->zza:Lcom/google/android/gms/internal/cast/zzgt;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/cast/zzgt;->zza(J)V

    return-void
.end method
