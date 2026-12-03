.class final Lcom/google/android/gms/internal/ads/zzanr;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# static fields
.field private static final zzd:Ljava/util/regex/Pattern;

.field private static final zze:Lcom/google/android/gms/internal/ads/zzgvw;

.field private static final zzf:Lcom/google/android/gms/internal/ads/zzgvw;

.field private static final zzg:Lcom/google/android/gms/internal/ads/zzgvw;

.field private static final zzh:Lcom/google/android/gms/internal/ads/zzgvw;


# instance fields
.field public final zza:I

.field public final zzb:I

.field public final zzc:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    const-string v0, "\\s+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzanr;->zzd:Ljava/util/regex/Pattern;

    const-string v0, "auto"

    const-string v1, "none"

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzgvw;->zzj(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvw;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzanr;->zze:Lcom/google/android/gms/internal/ads/zzgvw;

    const-string v0, "sesame"

    const-string v1, "circle"

    .line 2
    const-string v2, "dot"

    invoke-static {v2, v0, v1}, Lcom/google/android/gms/internal/ads/zzgvw;->zzk(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvw;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzanr;->zzf:Lcom/google/android/gms/internal/ads/zzgvw;

    const-string v0, "filled"

    const-string v1, "open"

    .line 3
    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzgvw;->zzj(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvw;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzanr;->zzg:Lcom/google/android/gms/internal/ads/zzgvw;

    const-string v0, "before"

    const-string v1, "outside"

    .line 4
    const-string v2, "after"

    invoke-static {v2, v0, v1}, Lcom/google/android/gms/internal/ads/zzgvw;->zzk(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvw;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzanr;->zzh:Lcom/google/android/gms/internal/ads/zzgvw;

    return-void
.end method

.method private constructor <init>(III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzanr;->zza:I

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzanr;->zzb:I

    iput p3, p0, Lcom/google/android/gms/internal/ads/zzanr;->zzc:I

    return-void
.end method

.method public static zza(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzanr;
    .locals 7

    if-nez p0, :cond_0

    goto/16 :goto_7

    .line 1
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzgrs;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    sget-object v0, Lcom/google/android/gms/internal/ads/zzanr;->zzd:Ljava/util/regex/Pattern;

    .line 3
    invoke-static {p0, v0}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/util/regex/Pattern;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzgvw;->zzp([Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvw;

    move-result-object p0

    sget-object v0, Lcom/google/android/gms/internal/ads/zzanr;->zzh:Lcom/google/android/gms/internal/ads/zzgvw;

    .line 4
    invoke-static {v0, p0}, Lcom/google/android/gms/internal/ads/zzgxw;->zza(Ljava/util/Set;Ljava/util/Set;)Lcom/google/android/gms/internal/ads/zzgxv;

    move-result-object v0

    .line 5
    const-string v1, "outside"

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzgwa;->zzb(Ljava/lang/Iterable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v3, -0x41ecca5b

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq v2, v3, :cond_2

    const v1, 0x58705dc

    if-eq v2, v1, :cond_1

    goto :goto_0

    .line 12
    :cond_1
    const-string v1, "after"

    .line 5
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v4

    goto :goto_1

    :cond_2
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, -0x2

    goto :goto_1

    :cond_3
    :goto_0
    move v0, v5

    :goto_1
    sget-object v1, Lcom/google/android/gms/internal/ads/zzanr;->zze:Lcom/google/android/gms/internal/ads/zzgvw;

    .line 6
    invoke-static {v1, p0}, Lcom/google/android/gms/internal/ads/zzgxw;->zza(Ljava/util/Set;Ljava/util/Set;)Lcom/google/android/gms/internal/ads/zzgxv;

    move-result-object v1

    .line 7
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    const/4 v3, -0x1

    const/4 v6, 0x0

    if-nez v2, :cond_5

    .line 8
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, 0x33af38

    if-eq v1, v2, :cond_4

    goto :goto_2

    :cond_4
    const-string v1, "none"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    move v4, v6

    goto/16 :goto_6

    :cond_5
    sget-object v1, Lcom/google/android/gms/internal/ads/zzanr;->zzg:Lcom/google/android/gms/internal/ads/zzgvw;

    .line 9
    invoke-static {v1, p0}, Lcom/google/android/gms/internal/ads/zzgxw;->zza(Ljava/util/Set;Ljava/util/Set;)Lcom/google/android/gms/internal/ads/zzgxv;

    move-result-object v1

    sget-object v2, Lcom/google/android/gms/internal/ads/zzanr;->zzf:Lcom/google/android/gms/internal/ads/zzgvw;

    .line 10
    invoke-static {v2, p0}, Lcom/google/android/gms/internal/ads/zzgxw;->zza(Ljava/util/Set;Ljava/util/Set;)Lcom/google/android/gms/internal/ads/zzgxv;

    move-result-object p0

    .line 11
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    :cond_6
    :goto_2
    move v4, v3

    goto :goto_6

    :cond_7
    const-string v2, "filled"

    .line 12
    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzgwa;->zzb(Ljava/lang/Iterable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v3, 0x34264a

    if-eq v2, v3, :cond_8

    goto :goto_3

    .line 13
    :cond_8
    const-string v2, "open"

    .line 12
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    move v6, v4

    goto :goto_4

    :cond_9
    :goto_3
    move v6, v5

    :goto_4
    const-string v1, "circle"

    .line 13
    invoke-static {p0, v1}, Lcom/google/android/gms/internal/ads/zzgwa;->zzb(Ljava/lang/Iterable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x35fdaa48    # -2135406.0f

    if-eq v1, v2, :cond_b

    const v2, 0x18549

    if-eq v1, v2, :cond_a

    goto :goto_5

    :cond_a
    const-string v1, "dot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    goto :goto_6

    :cond_b
    const-string v1, "sesame"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 v4, 0x3

    goto :goto_6

    :cond_c
    :goto_5
    move v4, v5

    .line 8
    :goto_6
    new-instance p0, Lcom/google/android/gms/internal/ads/zzanr;

    invoke-direct {p0, v4, v6, v0}, Lcom/google/android/gms/internal/ads/zzanr;-><init>(III)V

    return-object p0

    :cond_d
    :goto_7
    const/4 p0, 0x0

    return-object p0
.end method
