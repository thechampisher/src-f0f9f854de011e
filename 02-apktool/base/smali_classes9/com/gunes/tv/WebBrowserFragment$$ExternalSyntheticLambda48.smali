.class public final synthetic Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda48;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/internal/Ref$ObjectRef;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda48;->f$0:Lkotlin/jvm/internal/Ref$ObjectRef;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda48;->f$0:Lkotlin/jvm/internal/Ref$ObjectRef;

    check-cast p1, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-static {v0, p1}, Lcom/gunes/tv/WebBrowserFragment;->$r8$lambda$OaYBtXk2DTNxH3uB9TnkGF1ppWk(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
