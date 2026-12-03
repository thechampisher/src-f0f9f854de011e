.class public Landroidx/leanback/tab/LeanbackViewPager;
.super Landroidx/viewpager/widget/ViewPager;
.source "LeanbackViewPager.java"


# instance fields
.field private mEnableKeyEvent:Z

.field private mTouchEnabled:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Landroidx/viewpager/widget/ViewPager;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 39
    iput-boolean p1, p0, Landroidx/leanback/tab/LeanbackViewPager;->mTouchEnabled:Z

    .line 40
    iput-boolean p1, p0, Landroidx/leanback/tab/LeanbackViewPager;->mEnableKeyEvent:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2}, Landroidx/viewpager/widget/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 39
    iput-boolean p1, p0, Landroidx/leanback/tab/LeanbackViewPager;->mTouchEnabled:Z

    .line 40
    iput-boolean p1, p0, Landroidx/leanback/tab/LeanbackViewPager;->mEnableKeyEvent:Z

    return-void
.end method


# virtual methods
.method public executeKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 72
    iget-boolean v0, p0, Landroidx/leanback/tab/LeanbackViewPager;->mEnableKeyEvent:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroidx/viewpager/widget/ViewPager;->executeKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 67
    iget-boolean v0, p0, Landroidx/leanback/tab/LeanbackViewPager;->mTouchEnabled:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroidx/viewpager/widget/ViewPager;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Landroidx/leanback/tab/LeanbackViewPager;->mTouchEnabled:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroidx/viewpager/widget/ViewPager;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setKeyEventsEnabled(Z)V
    .locals 0

    .line 88
    iput-boolean p1, p0, Landroidx/leanback/tab/LeanbackViewPager;->mEnableKeyEvent:Z

    return-void
.end method

.method public setTouchEnabled(Z)V
    .locals 0

    .line 80
    iput-boolean p1, p0, Landroidx/leanback/tab/LeanbackViewPager;->mTouchEnabled:Z

    return-void
.end method
