.class public final Lcom/google/android/gms/internal/cast/zzvc;
.super Lcom/google/android/gms/internal/cast/zzyd;
.source "com.google.android.gms:play-services-cast@@22.3.1"

# interfaces
.implements Lcom/google/android/gms/internal/cast/zzzj;


# static fields
.field private static final zzi:Lcom/google/android/gms/internal/cast/zzvc;


# instance fields
.field private zzb:I

.field private zzd:I

.field private zze:Z

.field private zzf:Lcom/google/android/gms/internal/cast/zzyl;

.field private zzg:Lcom/google/android/gms/internal/cast/zzyl;

.field private zzh:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/cast/zzvc;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/zzvc;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/zzvc;->zzi:Lcom/google/android/gms/internal/cast/zzvc;

    const-class v1, Lcom/google/android/gms/internal/cast/zzvc;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cast/zzyd;->zzG(Ljava/lang/Class;Lcom/google/android/gms/internal/cast/zzyd;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/cast/zzyd;-><init>()V

    invoke-static {}, Lcom/google/android/gms/internal/cast/zzvc;->zzM()Lcom/google/android/gms/internal/cast/zzyl;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/zzvc;->zzf:Lcom/google/android/gms/internal/cast/zzyl;

    invoke-static {}, Lcom/google/android/gms/internal/cast/zzvc;->zzM()Lcom/google/android/gms/internal/cast/zzyl;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/zzvc;->zzg:Lcom/google/android/gms/internal/cast/zzyl;

    return-void
.end method

.method static synthetic zza()Lcom/google/android/gms/internal/cast/zzvc;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/cast/zzvc;->zzi:Lcom/google/android/gms/internal/cast/zzvc;

    return-object v0
.end method


# virtual methods
.method protected final zzb(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    add-int/lit8 p1, p1, -0x1

    if-eqz p1, :cond_4

    const/4 p2, 0x2

    if-eq p1, p2, :cond_3

    const/4 p2, 0x3

    if-eq p1, p2, :cond_2

    const/4 p2, 0x4

    const/4 p3, 0x0

    if-eq p1, p2, :cond_1

    const/4 p2, 0x5

    if-ne p1, p2, :cond_0

    sget-object p1, Lcom/google/android/gms/internal/cast/zzvc;->zzi:Lcom/google/android/gms/internal/cast/zzvc;

    return-object p1

    :cond_0
    throw p3

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/cast/zzvb;

    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/cast/zzvb;-><init>([B)V

    return-object p1

    :cond_2
    new-instance p1, Lcom/google/android/gms/internal/cast/zzvc;

    invoke-direct {p1}, Lcom/google/android/gms/internal/cast/zzvc;-><init>()V

    return-object p1

    :cond_3
    invoke-static {}, Lcom/google/android/gms/internal/cast/zzok;->zza()Lcom/google/android/gms/internal/cast/zzyh;

    move-result-object v2

    const-class v5, Lcom/google/android/gms/internal/cast/zzuy;

    const-class v7, Lcom/google/android/gms/internal/cast/zzva;

    const-string v8, "zzh"

    const-string v0, "zzb"

    const-string v1, "zzd"

    const-string v3, "zze"

    const-string v4, "zzf"

    const-string v6, "zzg"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/cast/zzvc;->zzi:Lcom/google/android/gms/internal/cast/zzvc;

    const-string p3, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0002\u0000\u0001\u180c\u0000\u0002\u1007\u0001\u0003\u001b\u0004\u001b\u0005\u1007\u0002"

    invoke-static {p2, p3, p1}, Lcom/google/android/gms/internal/cast/zzvc;->zzH(Lcom/google/android/gms/internal/cast/zzzi;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
