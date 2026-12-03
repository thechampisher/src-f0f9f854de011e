.class public final Lcom/gunes/tv/AppHttpSecurityKt$buildTrustedResolverScopedCallFactory$1;
.super Ljava/lang/Object;
.source "AppHttpSecurity.kt"

# interfaces
.implements Lokhttp3/Call$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AppHttpSecurityKt;->buildTrustedResolverScopedCallFactory(Lkotlin/jvm/functions/Function1;)Lokhttp3/Call$Factory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/gunes/tv/AppHttpSecurityKt$buildTrustedResolverScopedCallFactory$1",
        "Lokhttp3/Call$Factory;",
        "newCall",
        "Lokhttp3/Call;",
        "request",
        "Lokhttp3/Request;",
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


# instance fields
.field final synthetic $safeClient:Lokhttp3/OkHttpClient;

.field final synthetic $unsafeClient:Lokhttp3/OkHttpClient;


# direct methods
.method constructor <init>(Lokhttp3/OkHttpClient;Lokhttp3/OkHttpClient;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/AppHttpSecurityKt$buildTrustedResolverScopedCallFactory$1;->$unsafeClient:Lokhttp3/OkHttpClient;

    iput-object p2, p0, Lcom/gunes/tv/AppHttpSecurityKt$buildTrustedResolverScopedCallFactory$1;->$safeClient:Lokhttp3/OkHttpClient;

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newCall(Lokhttp3/Request;)Lokhttp3/Call;
    .locals 1

    const-string/jumbo v0, "request"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 122
    invoke-virtual {p1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-static {v0}, Lcom/gunes/tv/AppHttpSecurityKt;->shouldBypassTlsValidation(Lokhttp3/HttpUrl;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/gunes/tv/AppHttpSecurityKt$buildTrustedResolverScopedCallFactory$1;->$unsafeClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    return-object p1

    .line 132
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/AppHttpSecurityKt$buildTrustedResolverScopedCallFactory$1;->$safeClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    return-object p1
.end method
