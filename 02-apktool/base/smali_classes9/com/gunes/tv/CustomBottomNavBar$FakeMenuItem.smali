.class public final Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;
.super Ljava/lang/Object;
.source "CustomBottomNavBar.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/CustomBottomNavBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FakeMenuItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0005\u0008\u0007\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR$\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\n\u001a\u00020\u000b8F@FX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;",
        "",
        "bar",
        "Lcom/gunes/tv/CustomBottomNavBar;",
        "itemId",
        "",
        "<init>",
        "(Lcom/gunes/tv/CustomBottomNavBar;I)V",
        "getItemId",
        "()I",
        "value",
        "",
        "isChecked",
        "()Z",
        "setChecked",
        "(Z)V",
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

.field private final itemId:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/CustomBottomNavBar;I)V
    .locals 1

    const-string v0, "bar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;->bar:Lcom/gunes/tv/CustomBottomNavBar;

    iput p2, p0, Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;->itemId:I

    return-void
.end method


# virtual methods
.method public final getItemId()I
    .locals 1

    .line 234
    iget v0, p0, Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;->itemId:I

    return v0
.end method

.method public final isChecked()Z
    .locals 2

    .line 236
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;->bar:Lcom/gunes/tv/CustomBottomNavBar;

    invoke-virtual {v0}, Lcom/gunes/tv/CustomBottomNavBar;->getSelectedItemId()I

    move-result v0

    iget v1, p0, Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;->itemId:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final setChecked(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 238
    iget-object p1, p0, Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;->bar:Lcom/gunes/tv/CustomBottomNavBar;

    iget v0, p0, Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;->itemId:I

    invoke-virtual {p1, v0}, Lcom/gunes/tv/CustomBottomNavBar;->setSelectedItemId(I)V

    :cond_0
    return-void
.end method
