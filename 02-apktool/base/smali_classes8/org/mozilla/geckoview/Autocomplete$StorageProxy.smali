.class final Lorg/mozilla/geckoview/Autocomplete$StorageProxy;
.super Ljava/lang/Object;
.source "Autocomplete.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "StorageProxy"
.end annotation


# static fields
.field private static final FETCH_ADDRESS_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Fetch:Address"

.field private static final FETCH_CREDIT_CARD_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Fetch:CreditCard"

.field private static final FETCH_LOGIN_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Fetch:Login"

.field private static final SAVE_ADDRESS_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Save:Address"

.field private static final SAVE_CREDIT_CARD_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Save:CreditCard"

.field private static final SAVE_LOGIN_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Save:Login"

.field private static final USED_LOGIN_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Used:Login"


# instance fields
.field private mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$handleMessage$0([Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1363
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0

    .line 1367
    :cond_0
    array-length v1, p0

    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1368
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 1369
    aget-object v2, p0, v0

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method static synthetic lambda$handleMessage$1([Lorg/mozilla/geckoview/Autocomplete$CreditCard;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1386
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0

    .line 1390
    :cond_0
    array-length v1, p0

    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1391
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 1392
    aget-object v2, p0, v0

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method static synthetic lambda$handleMessage$2([Lorg/mozilla/geckoview/Autocomplete$Address;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1409
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0

    .line 1413
    :cond_0
    array-length v1, p0

    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1414
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 1415
    aget-object v2, p0, v0

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autocomplete$Address;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method private registerListener()V
    .locals 8

    .line 1290
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:StorageDelegate:Attached"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1291
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v6, "GeckoView:Autocomplete:Save:Address"

    const-string v7, "GeckoView:Autocomplete:Used:Login"

    const-string v1, "GeckoView:Autocomplete:Fetch:Login"

    const-string v2, "GeckoView:Autocomplete:Fetch:CreditCard"

    const-string v3, "GeckoView:Autocomplete:Fetch:Address"

    const-string v4, "GeckoView:Autocomplete:Save:Login"

    const-string v5, "GeckoView:Autocomplete:Save:CreditCard"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 1292
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    return-void
.end method

.method private unregisterListener()V
    .locals 8

    .line 1304
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v6, "GeckoView:Autocomplete:Save:Address"

    const-string v7, "GeckoView:Autocomplete:Used:Login"

    const-string v1, "GeckoView:Autocomplete:Fetch:Login"

    const-string v2, "GeckoView:Autocomplete:Fetch:CreditCard"

    const-string v3, "GeckoView:Autocomplete:Fetch:Address"

    const-string v4, "GeckoView:Autocomplete:Save:Login"

    const-string v5, "GeckoView:Autocomplete:Save:CreditCard"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 1305
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public declared-synchronized getDelegate()Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    .locals 1

    monitor-enter p0

    .line 1332
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    monitor-enter p0

    .line 1342
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    if-nez v0, :cond_1

    if-eqz p3, :cond_0

    .line 1344
    const-string p1, "No StorageDelegate attached"

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1346
    :cond_0
    monitor-exit p0

    return-void

    .line 1349
    :cond_1
    :try_start_1
    const-string v0, "GeckoView:Autocomplete:Fetch:Login"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 1350
    const-string p1, "domain"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1352
    iget-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginFetch(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginFetch()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    :goto_0
    if-nez p1, :cond_3

    .line 1355
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1356
    monitor-exit p0

    return-void

    .line 1359
    :cond_3
    :try_start_2
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda0;-><init>()V

    .line 1360
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1359
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    goto/16 :goto_1

    .line 1374
    :cond_4
    const-string v0, "GeckoView:Autocomplete:Fetch:CreditCard"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1375
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onCreditCardFetch()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    if-nez p1, :cond_5

    .line 1378
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1379
    monitor-exit p0

    return-void

    .line 1382
    :cond_5
    :try_start_3
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda1;-><init>()V

    .line 1383
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1382
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    goto/16 :goto_1

    .line 1397
    :cond_6
    const-string v0, "GeckoView:Autocomplete:Fetch:Address"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1398
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onAddressFetch()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    if-nez p1, :cond_7

    .line 1401
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1402
    monitor-exit p0

    return-void

    .line 1405
    :cond_7
    :try_start_4
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda2;-><init>()V

    .line 1406
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1405
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    goto :goto_1

    .line 1420
    :cond_8
    const-string p3, "GeckoView:Autocomplete:Save:Login"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_9

    .line 1421
    const-string p1, "login"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1422
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;

    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1424
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginSave(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)V

    goto :goto_1

    .line 1425
    :cond_9
    const-string p3, "GeckoView:Autocomplete:Save:CreditCard"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_a

    .line 1426
    const-string p1, "creditCard"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1427
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1429
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onCreditCardSave(Lorg/mozilla/geckoview/Autocomplete$CreditCard;)V

    goto :goto_1

    .line 1430
    :cond_a
    const-string p3, "GeckoView:Autocomplete:Save:Address"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_b

    .line 1431
    const-string p1, "address"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1432
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$Address;

    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$Address;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1434
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onAddressSave(Lorg/mozilla/geckoview/Autocomplete$Address;)V

    goto :goto_1

    .line 1435
    :cond_b
    const-string p3, "GeckoView:Autocomplete:Used:Login"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 1436
    const-string p1, "login"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1437
    new-instance p3, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;

    invoke-direct {p3, p1}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1438
    const-string/jumbo p1, "usedFields"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 1440
    iget-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p2, p3, p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginUsed(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1442
    :cond_c
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method

.method public declared-synchronized setDelegate(Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;)V
    .locals 1

    monitor-enter p0

    .line 1317
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p1, :cond_0

    .line 1318
    monitor-exit p0

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 1321
    :try_start_1
    invoke-direct {p0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->unregisterListener()V

    .line 1324
    :cond_1
    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    if-eqz p1, :cond_2

    .line 1327
    invoke-direct {p0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->registerListener()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1329
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
