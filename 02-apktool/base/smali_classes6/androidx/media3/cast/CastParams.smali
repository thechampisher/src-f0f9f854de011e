.class public final Landroidx/media3/cast/CastParams;
.super Ljava/lang/Object;
.source "CastParams.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/cast/CastParams$Builder;
    }
.end annotation


# static fields
.field public static final DEFAULT:Landroidx/media3/cast/CastParams;

.field static final SDK_VERSION_MIN_SHOW_OUTPUT_SWITCHER_IN_APP:I = 0x25

.field static sdkVersionForTesting:I


# instance fields
.field private final receiverApplicationId:Ljava/lang/String;

.field private final remoteToLocalEnabled:Ljava/lang/Boolean;

.field private final showSystemOutputSwitcherOnCastButtonClick:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 58
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    sput v0, Landroidx/media3/cast/CastParams;->sdkVersionForTesting:I

    .line 60
    new-instance v0, Landroidx/media3/cast/CastParams$Builder;

    invoke-direct {v0}, Landroidx/media3/cast/CastParams$Builder;-><init>()V

    invoke-virtual {v0}, Landroidx/media3/cast/CastParams$Builder;->build()Landroidx/media3/cast/CastParams;

    move-result-object v0

    sput-object v0, Landroidx/media3/cast/CastParams;->DEFAULT:Landroidx/media3/cast/CastParams;

    return-void
.end method

.method private constructor <init>(Landroidx/media3/cast/CastParams$Builder;)V
    .locals 1

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iget-object v0, p1, Landroidx/media3/cast/CastParams$Builder;->receiverApplicationId:Ljava/lang/String;

    iput-object v0, p0, Landroidx/media3/cast/CastParams;->receiverApplicationId:Ljava/lang/String;

    .line 104
    iget-object v0, p1, Landroidx/media3/cast/CastParams$Builder;->remoteToLocalEnabled:Ljava/lang/Boolean;

    iput-object v0, p0, Landroidx/media3/cast/CastParams;->remoteToLocalEnabled:Ljava/lang/Boolean;

    .line 105
    iget-object p1, p1, Landroidx/media3/cast/CastParams$Builder;->showSystemOutputSwitcherOnCastButtonClick:Ljava/lang/Boolean;

    iput-object p1, p0, Landroidx/media3/cast/CastParams;->showSystemOutputSwitcherOnCastButtonClick:Ljava/lang/Boolean;

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/cast/CastParams$Builder;Landroidx/media3/cast/CastParams$1;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Landroidx/media3/cast/CastParams;-><init>(Landroidx/media3/cast/CastParams$Builder;)V

    return-void
.end method


# virtual methods
.method public getReceiverApplicationId()Ljava/lang/String;
    .locals 1

    .line 118
    iget-object v0, p0, Landroidx/media3/cast/CastParams;->receiverApplicationId:Ljava/lang/String;

    return-object v0
.end method

.method public getRemoteToLocalEnabled()Ljava/lang/Boolean;
    .locals 1

    .line 132
    iget-object v0, p0, Landroidx/media3/cast/CastParams;->remoteToLocalEnabled:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getShowSystemOutputSwitcherOnCastButtonClick()Ljava/lang/Boolean;
    .locals 1

    .line 158
    iget-object v0, p0, Landroidx/media3/cast/CastParams;->showSystemOutputSwitcherOnCastButtonClick:Ljava/lang/Boolean;

    return-object v0
.end method

.method toCastOptionsModifier(Landroid/content/Context;)Lcom/google/android/gms/cast/framework/CastOptions$Modifier;
    .locals 3

    .line 168
    new-instance v0, Lcom/google/android/gms/cast/framework/CastOptions$Modifier$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/cast/framework/CastOptions$Modifier$Builder;-><init>()V

    .line 169
    iget-object v1, p0, Landroidx/media3/cast/CastParams;->receiverApplicationId:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 171
    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/framework/CastOptions$Modifier$Builder;->setReceiverApplicationId(Ljava/lang/String;)Lcom/google/android/gms/cast/framework/CastOptions$Modifier$Builder;

    .line 173
    :cond_0
    iget-object v1, p0, Landroidx/media3/cast/CastParams;->remoteToLocalEnabled:Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    .line 175
    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/framework/CastOptions$Modifier$Builder;->setRemoteToLocalEnabled(Ljava/lang/Boolean;)Lcom/google/android/gms/cast/framework/CastOptions$Modifier$Builder;

    .line 177
    :cond_1
    sget v1, Landroidx/media3/cast/CastParams;->sdkVersionForTesting:I

    const/16 v2, 0x25

    if-lt v1, v2, :cond_5

    if-eqz p1, :cond_2

    .line 178
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    .line 180
    :goto_0
    iget-object v1, p0, Landroidx/media3/cast/CastParams;->showSystemOutputSwitcherOnCastButtonClick:Ljava/lang/Boolean;

    if-eqz v1, :cond_3

    .line 181
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_1

    :cond_3
    if-lt p1, v2, :cond_4

    const/4 p1, 0x1

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    .line 185
    :goto_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 184
    invoke-virtual {v0, p1}, Lcom/google/android/gms/cast/framework/CastOptions$Modifier$Builder;->setShowSystemOutputSwitcherOnCastIconClick(Ljava/lang/Boolean;)Lcom/google/android/gms/cast/framework/CastOptions$Modifier$Builder;

    .line 187
    :cond_5
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastOptions$Modifier$Builder;->build()Lcom/google/android/gms/cast/framework/CastOptions$Modifier;

    move-result-object p1

    return-object p1
.end method
