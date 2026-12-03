.class public final Lcom/gunes/tv/GunesTvApp$Companion;
.super Ljava/lang/Object;
.source "GunesTvApp.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GunesTvApp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0005R\"\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\t\u001a\u00020\nX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082T\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/gunes/tv/GunesTvApp$Companion;",
        "",
        "<init>",
        "()V",
        "value",
        "Landroid/content/Context;",
        "appContext",
        "getAppContext",
        "()Landroid/content/Context;",
        "PREFS_NAME",
        "",
        "THEME_KEY",
        "processScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "getProcessScope",
        "()Lkotlinx/coroutines/CoroutineScope;",
        "applyThemeFromPrefs",
        "",
        "context",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/GunesTvApp$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyThemeFromPrefs(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    const-string v0, "AppSettings"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 82
    const-string/jumbo v0, "theme_mode"

    const/4 v1, -0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 83
    invoke-static {p1}, Landroidx/appcompat/app/AppCompatDelegate;->setDefaultNightMode(I)V

    return-void
.end method

.method public final getAppContext()Landroid/content/Context;
    .locals 1

    .line 69
    invoke-static {}, Lcom/gunes/tv/GunesTvApp;->access$getAppContext$cp()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public final getProcessScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 1

    .line 74
    invoke-static {}, Lcom/gunes/tv/GunesTvApp;->access$getProcessScope$cp()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    return-object v0
.end method
