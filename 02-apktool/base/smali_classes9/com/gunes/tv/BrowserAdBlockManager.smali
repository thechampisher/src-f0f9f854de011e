.class public final Lcom/gunes/tv/BrowserAdBlockManager;
.super Ljava/lang/Object;
.source "BrowserAdBlockManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;,
        Lcom/gunes/tv/BrowserAdBlockManager$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0007\u0018\u0000 \u00132\u00020\u0001:\u0002\u0012\u0013B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u000f\u001a\u00020\u0010J\u0006\u0010\u0011\u001a\u00020\u0010R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R$\u0010\n\u001a\u00020\t2\u0006\u0010\u0008\u001a\u00020\t8F@FX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000e\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/gunes/tv/BrowserAdBlockManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "value",
        "Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;",
        "currentLevel",
        "getCurrentLevel",
        "()Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;",
        "setCurrentLevel",
        "(Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;)V",
        "isNetworkAdBlockingEnabled",
        "",
        "isPopUpShieldEnabled",
        "AdBlockLevel",
        "Companion",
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
.field public static final $stable:I

.field public static final Companion:Lcom/gunes/tv/BrowserAdBlockManager$Companion;

.field private static final KEY_ADBLOCK_LEVEL:Ljava/lang/String; = "saved_adblock_level"

.field private static final PREFS_NAME:Ljava/lang/String; = "browser_adblock_prefs"


# instance fields
.field private final prefs:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/BrowserAdBlockManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/BrowserAdBlockManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/BrowserAdBlockManager;->Companion:Lcom/gunes/tv/BrowserAdBlockManager$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/BrowserAdBlockManager;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const-string v0, "browser_adblock_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "getSharedPreferences(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/gunes/tv/BrowserAdBlockManager;->prefs:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final getCurrentLevel()Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;
    .locals 4

    .line 57
    sget-object v0, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->Companion:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel$Companion;

    iget-object v1, p0, Lcom/gunes/tv/BrowserAdBlockManager;->prefs:Landroid/content/SharedPreferences;

    sget-object v2, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->STANDARD:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    invoke-virtual {v2}, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->getPrefValue()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "saved_adblock_level"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel$Companion;->fromPrefValue(Ljava/lang/String;)Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    move-result-object v0

    return-object v0
.end method

.method public final isNetworkAdBlockingEnabled()Z
    .locals 2

    .line 63
    invoke-virtual {p0}, Lcom/gunes/tv/BrowserAdBlockManager;->getCurrentLevel()Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    move-result-object v0

    sget-object v1, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->STANDARD:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final isPopUpShieldEnabled()Z
    .locals 2

    .line 67
    invoke-virtual {p0}, Lcom/gunes/tv/BrowserAdBlockManager;->getCurrentLevel()Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    move-result-object v0

    sget-object v1, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->OFF:Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final setCurrentLevel(Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;)V
    .locals 2

    const-string/jumbo v0, "value"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Lcom/gunes/tv/BrowserAdBlockManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string/jumbo v1, "saved_adblock_level"

    invoke-virtual {p1}, Lcom/gunes/tv/BrowserAdBlockManager$AdBlockLevel;->getPrefValue()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
