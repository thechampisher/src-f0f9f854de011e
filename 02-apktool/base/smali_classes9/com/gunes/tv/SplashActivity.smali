.class public final Lcom/gunes/tv/SplashActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SplashActivity.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSplashActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SplashActivity.kt\ncom/gunes/tv/SplashActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,64:1\n1#2:65\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0014J\u0008\u0010\u0008\u001a\u00020\u0005H\u0002J\u0010\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u000bH\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/gunes/tv/SplashActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "<init>",
        "()V",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "setupImmersiveMode",
        "onWindowFocusChanged",
        "hasFocus",
        "",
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


# direct methods
.method public static synthetic $r8$lambda$-yjXyJRKj1i5HwcP_WoOJWDFJMc(Lcom/gunes/tv/SplashActivity;Landroid/net/Uri;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SplashActivity;->onCreate$lambda$1(Lcom/gunes/tv/SplashActivity;Landroid/net/Uri;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private static final onCreate$lambda$1(Lcom/gunes/tv/SplashActivity;Landroid/net/Uri;)V
    .locals 3

    .line 39
    invoke-virtual {p0}, Lcom/gunes/tv/SplashActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 40
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/gunes/tv/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz p1, :cond_0

    .line 41
    const-string v1, "deep_link_uri"

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 42
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/SplashActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    sget v1, Lcom/gunes/tv/R$string;->app_name:I

    invoke-virtual {p0, v1}, Lcom/gunes/tv/SplashActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "getString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, p1, v1}, Lcom/gunes/tv/AnnouncementMessagingKt;->copyAnnouncementPayloadFrom(Landroid/content/Intent;Landroid/content/Intent;Ljava/lang/String;)Landroid/content/Intent;

    .line 40
    invoke-virtual {p0, v0}, Lcom/gunes/tv/SplashActivity;->startActivity(Landroid/content/Intent;)V

    .line 44
    invoke-virtual {p0}, Lcom/gunes/tv/SplashActivity;->finish()V

    :cond_1
    return-void
.end method

.method private final setupImmersiveMode()V
    .locals 2

    .line 51
    invoke-virtual {p0}, Lcom/gunes/tv/SplashActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/SplashActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/core/view/WindowCompat;->getInsetsController(Landroid/view/Window;Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;

    move-result-object v0

    const-string v1, "getInsetsController(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/core/view/WindowInsetsControllerCompat;->hide(I)V

    const/4 v1, 0x2

    .line 53
    invoke-virtual {v0, v1}, Landroidx/core/view/WindowInsetsControllerCompat;->setSystemBarsBehavior(I)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 17
    sget-object v0, Lcom/gunes/tv/AppLanguageManager;->INSTANCE:Lcom/gunes/tv/AppLanguageManager;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppLanguageManager;->applyFromPrefs(Landroid/content/Context;)V

    .line 18
    sget-object v0, Lcom/gunes/tv/GunesTvApp;->Companion:Lcom/gunes/tv/GunesTvApp$Companion;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/GunesTvApp$Companion;->applyThemeFromPrefs(Landroid/content/Context;)V

    .line 19
    sget-object v0, Lcom/gunes/tv/AppColorPaletteManager;->INSTANCE:Lcom/gunes/tv/AppColorPaletteManager;

    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppColorPaletteManager;->applyPalette(Landroid/app/Activity;)V

    .line 20
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 23
    invoke-virtual {p0, p1}, Lcom/gunes/tv/SplashActivity;->requestWindowFeature(I)Z

    .line 24
    move-object v0, p0

    check-cast v0, Landroidx/activity/ComponentActivity;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {v0, v2, v2, v1, v2}, Landroidx/activity/EdgeToEdge;->enable$default(Landroidx/activity/ComponentActivity;Landroidx/activity/SystemBarStyle;Landroidx/activity/SystemBarStyle;ILjava/lang/Object;)V

    .line 25
    invoke-direct {p0}, Lcom/gunes/tv/SplashActivity;->setupImmersiveMode()V

    .line 28
    sget v0, Lcom/gunes/tv/R$layout;->activity_splash:I

    invoke-virtual {p0, v0}, Lcom/gunes/tv/SplashActivity;->setContentView(I)V

    .line 31
    invoke-virtual {p0}, Lcom/gunes/tv/SplashActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v3, "gunestv"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v2

    .line 32
    :goto_0
    invoke-virtual {p0}, Lcom/gunes/tv/SplashActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 33
    sget v2, Lcom/gunes/tv/R$string;->app_name:I

    invoke-virtual {p0, v2}, Lcom/gunes/tv/SplashActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "getString(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-static {v1, v2, v3}, Lcom/gunes/tv/AnnouncementMessagingKt;->extractAnnouncementPayload(Landroid/content/Intent;Ljava/lang/String;Z)Lcom/gunes/tv/AnnouncementPayload;

    move-result-object v2

    :cond_1
    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move p1, v3

    :goto_1
    if-nez v0, :cond_4

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    const-wide/16 v1, 0xbb8

    goto :goto_3

    :cond_4
    :goto_2
    const-wide/16 v1, 0x0

    .line 38
    :goto_3
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {p1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/gunes/tv/SplashActivity$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0}, Lcom/gunes/tv/SplashActivity$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/SplashActivity;Landroid/net/Uri;)V

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 58
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 60
    invoke-direct {p0}, Lcom/gunes/tv/SplashActivity;->setupImmersiveMode()V

    :cond_0
    return-void
.end method
