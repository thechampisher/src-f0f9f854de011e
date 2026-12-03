.class public final Lcom/google/android/gms/internal/cast/zziw;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-cast-framework@@22.3.1"


# static fields
.field public static final zza:Lcom/google/android/gms/internal/cast/zzit;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const-string v0, "do_not_log_to_logcat"

    const-class v1, Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/cast/zzit;->zza(Ljava/lang/String;Ljava/lang/Class;)Lcom/google/android/gms/internal/cast/zzit;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/cast/zziw;->zza:Lcom/google/android/gms/internal/cast/zzit;

    return-void
.end method
