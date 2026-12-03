.class Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;
.super Landroid/os/AsyncTask;
.source "GeckoMediaDrmBridgeV21.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PostRequestTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "PostRequestTask"


# instance fields
.field private mDrmRequest:[B

.field private mPromiseId:I

.field private mResponseBody:[B

.field private mURL:Ljava/lang/String;

.field final synthetic this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;ILjava/lang/String;[B)V
    .locals 0

    .line 518
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 519
    iput p2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mPromiseId:I

    .line 520
    iput-object p3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mURL:Ljava/lang/String;

    .line 521
    iput-object p4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mDrmRequest:[B

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 510
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 8

    .line 526
    const-string p1, "Exception during closing in ..."

    const-string v0, "PostRequestTask"

    .line 0
    const-string v1, "Provisioning, server returned HTTP error code :"

    const/4 v2, 0x0

    .line 529
    :try_start_0
    new-instance v3, Ljava/net/URI;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mURL:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "&signedRequest="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v5, Ljava/lang/String;

    iget-object v6, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mDrmRequest:[B

    invoke-direct {v5, v6}, Ljava/lang/String;-><init>([B)V

    const-string v6, "UTF-8"

    .line 530
    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 531
    invoke-static {v3}, Lorg/mozilla/gecko/util/ProxySelector;->openConnectionWithProxy(Ljava/net/URI;)Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 532
    :try_start_1
    const-string v4, "POST"

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 536
    const-string v4, "Accept"

    const-string v5, "*/*"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 537
    const-string v4, "User-Agent"

    iget-object v5, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {v5}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$mgetCDMUserAgent(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 538
    const-string v4, "Content-Type"

    const-string v5, "application/json"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 541
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->connect()V

    .line 543
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0xc8

    if-ne v4, v5, :cond_1

    .line 545
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    sget-object v6, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 547
    :try_start_2
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    .line 549
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 550
    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 552
    :cond_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 553
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    iput-object v4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mResponseBody:[B

    if-eqz v4, :cond_2

    .line 555
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "response length="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mResponseBody:[B

    array-length v5, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/net/URISyntaxException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catch_0
    move-exception v4

    goto :goto_3

    :catch_1
    move-exception v4

    goto :goto_5

    .line 557
    :cond_1
    :try_start_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/net/URISyntaxException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v1, v2

    :cond_2
    :goto_1
    if-eqz v3, :cond_3

    .line 565
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3
    if-eqz v1, :cond_6

    .line 569
    :goto_2
    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_6

    goto :goto_6

    :catchall_0
    move-exception v1

    move-object v7, v2

    move-object v2, v1

    move-object v1, v7

    goto :goto_7

    :catch_2
    move-exception v4

    move-object v1, v2

    goto :goto_3

    :catch_3
    move-exception v4

    move-object v1, v2

    goto :goto_5

    :catchall_1
    move-exception v1

    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    goto :goto_7

    :catch_4
    move-exception v4

    move-object v1, v2

    move-object v3, v1

    .line 562
    :goto_3
    :try_start_5
    const-string v5, "Got exception during creating uri ..."

    invoke-static {v0, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz v3, :cond_4

    .line 565
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    if-eqz v1, :cond_6

    :goto_4
    goto :goto_2

    :catch_5
    move-exception v4

    move-object v1, v2

    move-object v3, v1

    .line 560
    :goto_5
    :try_start_6
    const-string v5, "Got exception during posting provisioning request ..."

    invoke-static {v0, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz v3, :cond_5

    .line 565
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    if-eqz v1, :cond_6

    goto :goto_4

    :catch_6
    move-exception v1

    .line 572
    invoke-static {v0, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_6
    :goto_6
    return-object v2

    :catchall_2
    move-exception v2

    :goto_7
    if-eqz v3, :cond_7

    .line 565
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_7
    if-eqz v1, :cond_8

    .line 569
    :try_start_7
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_8

    :catch_7
    move-exception v1

    .line 572
    invoke-static {v0, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 574
    :cond_8
    :goto_8
    throw v2
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 510
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 2

    .line 580
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mPromiseId:I

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mResponseBody:[B

    invoke-static {p1, v0, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$monProvisionResponse(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;I[B)V

    return-void
.end method
