.class public final Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;
.super Ljava/lang/Object;
.source "CustomBottomNavBar.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/CustomBottomNavBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FakeMenu"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\tR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;",
        "",
        "bar",
        "Lcom/gunes/tv/CustomBottomNavBar;",
        "<init>",
        "(Lcom/gunes/tv/CustomBottomNavBar;)V",
        "findItem",
        "Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;",
        "id",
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


# instance fields
.field private final bar:Lcom/gunes/tv/CustomBottomNavBar;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/CustomBottomNavBar;)V
    .locals 1

    const-string v0, "bar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 228
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;->bar:Lcom/gunes/tv/CustomBottomNavBar;

    return-void
.end method


# virtual methods
.method public final findItem(I)Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;
    .locals 2

    .line 230
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;->bar:Lcom/gunes/tv/CustomBottomNavBar;

    invoke-static {v0}, Lcom/gunes/tv/CustomBottomNavBar;->access$getItemViews$p(Lcom/gunes/tv/CustomBottomNavBar;)Ljava/util/Map;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;

    iget-object v1, p0, Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;->bar:Lcom/gunes/tv/CustomBottomNavBar;

    invoke-direct {v0, v1, p1}, Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;-><init>(Lcom/gunes/tv/CustomBottomNavBar;I)V

    return-object v0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
