.class public final synthetic Lcom/gunes/tv/IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/IframeVideoExtractor;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Landroid/webkit/WebChromeClient$CustomViewCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/IframeVideoExtractor;Landroid/view/View;Landroid/webkit/WebChromeClient$CustomViewCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda8;->f$0:Lcom/gunes/tv/IframeVideoExtractor;

    iput-object p2, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda8;->f$1:Landroid/view/View;

    iput-object p3, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda8;->f$2:Landroid/webkit/WebChromeClient$CustomViewCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda8;->f$0:Lcom/gunes/tv/IframeVideoExtractor;

    iget-object v1, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda8;->f$1:Landroid/view/View;

    iget-object v2, p0, Lcom/gunes/tv/IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda8;->f$2:Landroid/webkit/WebChromeClient$CustomViewCallback;

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/IframeVideoExtractorWebViewKt;->$r8$lambda$LZyoyMJ0V8lSngVd41eP_wveLes(Lcom/gunes/tv/IframeVideoExtractor;Landroid/view/View;Landroid/webkit/WebChromeClient$CustomViewCallback;)V

    return-void
.end method
