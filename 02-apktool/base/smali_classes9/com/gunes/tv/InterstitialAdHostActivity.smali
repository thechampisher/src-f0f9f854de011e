.class public final Lcom/gunes/tv/InterstitialAdHostActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "InterstitialAdHostActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u0008\u001a\u00020\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0014J\u0008\u0010\u000c\u001a\u00020\tH\u0014J\u0008\u0010\r\u001a\u00020\tH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/gunes/tv/InterstitialAdHostActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "<init>",
        "()V",
        "showAttempted",
        "",
        "activeAd",
        "Lcom/gunes/tv/HostedInterstitialAd;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onResume",
        "finishAndReturnToPlayer",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private activeAd:Lcom/gunes/tv/HostedInterstitialAd;

.field private showAttempted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method public static final synthetic access$finishAndReturnToPlayer(Lcom/gunes/tv/InterstitialAdHostActivity;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/gunes/tv/InterstitialAdHostActivity;->finishAndReturnToPlayer()V

    return-void
.end method

.method public static final synthetic access$setActiveAd$p(Lcom/gunes/tv/InterstitialAdHostActivity;Lcom/gunes/tv/HostedInterstitialAd;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/gunes/tv/InterstitialAdHostActivity;->activeAd:Lcom/gunes/tv/HostedInterstitialAd;

    return-void
.end method

.method private final finishAndReturnToPlayer()V
    .locals 4

    .line 103
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/InterstitialAdHostActivity;

    .line 105
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/gunes/tv/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x30020000

    .line 106
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 104
    invoke-virtual {p0, v0}, Lcom/gunes/tv/InterstitialAdHostActivity;->startActivity(Landroid/content/Intent;)V

    .line 113
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 103
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 113
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 114
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MainActivity geri getirilemedi: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "InterstitialAdHost"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 116
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/InterstitialAdHostActivity;->finish()V

    .line 117
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    const/4 v0, 0x1

    .line 118
    invoke-virtual {p0, v0, v2, v2}, Lcom/gunes/tv/InterstitialAdHostActivity;->overrideActivityTransition(III)V

    goto :goto_1

    .line 121
    :cond_1
    invoke-virtual {p0, v2, v2}, Lcom/gunes/tv/InterstitialAdHostActivity;->overridePendingTransition(II)V

    :goto_1
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 48
    move-object v0, p0

    check-cast v0, Landroidx/activity/ComponentActivity;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-static {v0, v1, v1, v2, v1}, Landroidx/activity/EdgeToEdge;->enable$default(Landroidx/activity/ComponentActivity;Landroidx/activity/SystemBarStyle;Landroidx/activity/SystemBarStyle;ILjava/lang/Object;)V

    .line 49
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 51
    new-instance p1, Landroid/view/View;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v0, -0x1000000

    .line 52
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 50
    invoke-virtual {p0, p1}, Lcom/gunes/tv/InterstitialAdHostActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method protected onResume()V
    .locals 6

    .line 58
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 59
    iget-boolean v0, p0, Lcom/gunes/tv/InterstitialAdHostActivity;->showAttempted:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    .line 61
    iput-boolean v0, p0, Lcom/gunes/tv/InterstitialAdHostActivity;->showAttempted:Z

    .line 62
    sget-object v0, Lcom/gunes/tv/HostedInterstitialAdBridge;->INSTANCE:Lcom/gunes/tv/HostedInterstitialAdBridge;

    invoke-virtual {v0}, Lcom/gunes/tv/HostedInterstitialAdBridge;->consume()Lcom/gunes/tv/HostedInterstitialAd;

    move-result-object v0

    .line 63
    iput-object v0, p0, Lcom/gunes/tv/InterstitialAdHostActivity;->activeAd:Lcom/gunes/tv/HostedInterstitialAd;

    .line 64
    const-string v1, "InterstitialAdHost"

    if-nez v0, :cond_1

    .line 65
    const-string v0, "Host acildi ama bekleyen reklam bulunamadi"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    invoke-direct {p0}, Lcom/gunes/tv/InterstitialAdHostActivity;->finishAndReturnToPlayer()V

    return-void

    .line 70
    :cond_1
    invoke-virtual {v0}, Lcom/gunes/tv/HostedInterstitialAd;->getAd()Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    move-result-object v2

    new-instance v3, Lcom/gunes/tv/InterstitialAdHostActivity$onResume$1;

    invoke-direct {v3, v0, p0}, Lcom/gunes/tv/InterstitialAdHostActivity$onResume$1;-><init>(Lcom/gunes/tv/HostedInterstitialAd;Lcom/gunes/tv/InterstitialAdHostActivity;)V

    check-cast v3, Lcom/google/android/gms/ads/FullScreenContentCallback;

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/interstitial/InterstitialAd;->setFullScreenContentCallback(Lcom/google/android/gms/ads/FullScreenContentCallback;)V

    .line 91
    const-string v2, "Host reklam show cagrisi yapiyor"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/InterstitialAdHostActivity;

    .line 93
    invoke-virtual {v0}, Lcom/gunes/tv/HostedInterstitialAd;->getAd()Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    move-result-object v2

    move-object v3, p0

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/interstitial/InterstitialAd;->show(Landroid/app/Activity;)V

    .line 94
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 92
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 94
    :goto_0
    invoke-static {v2}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 95
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Host show cagrisi hata verdi: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 96
    invoke-virtual {v0}, Lcom/gunes/tv/HostedInterstitialAd;->getOnShowCallFailed()Lkotlin/jvm/functions/Function1;

    move-result-object v0

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 97
    iput-object v0, p0, Lcom/gunes/tv/InterstitialAdHostActivity;->activeAd:Lcom/gunes/tv/HostedInterstitialAd;

    .line 98
    invoke-direct {p0}, Lcom/gunes/tv/InterstitialAdHostActivity;->finishAndReturnToPlayer()V

    :cond_2
    :goto_1
    return-void
.end method
