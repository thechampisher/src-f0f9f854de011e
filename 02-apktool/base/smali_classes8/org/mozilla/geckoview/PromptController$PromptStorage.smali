.class Lorg/mozilla/geckoview/PromptController$PromptStorage;
.super Ljava/lang/Object;
.source "PromptController.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PromptController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PromptStorage"
.end annotation


# instance fields
.field private final mPrompts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/PromptController-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/PromptController$PromptStorage;-><init>()V

    return-void
.end method


# virtual methods
.method public addPrompt(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V
    .locals 2

    .line 49
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Prompt already exists! id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Prompts"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public contains(Ljava/lang/String;)Z
    .locals 1

    .line 77
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public dismiss(Ljava/lang/String;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;

    if-nez p1, :cond_0

    return-void

    .line 69
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 71
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;->onPromptDismiss(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 73
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onPromptCompleted(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V
    .locals 1

    .line 61
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public update(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V
    .locals 2

    .line 81
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;

    if-nez v0, :cond_0

    goto :goto_0

    .line 85
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;

    move-result-object v0

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 89
    :cond_1
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->setDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;)V

    .line 90
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;->onPromptUpdate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 91
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
