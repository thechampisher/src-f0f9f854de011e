.class public final Lcom/gunes/tv/VodDatabase$Companion;
.super Ljava/lang/Object;
.source "Database.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0006\u0005\u0008\u000b\u000e\u0011\u0014\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0019\u001a\u00020\u001aR\u0010\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0006R\u0010\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\tR\u0010\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000cR\u0010\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000fR\u0010\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0012R\u0010\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0015R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/gunes/tv/VodDatabase$Companion;",
        "",
        "<init>",
        "()V",
        "MIGRATION_11_12",
        "com/gunes/tv/VodDatabase$Companion$MIGRATION_11_12$1",
        "Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_11_12$1;",
        "MIGRATION_12_13",
        "com/gunes/tv/VodDatabase$Companion$MIGRATION_12_13$1",
        "Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_12_13$1;",
        "MIGRATION_13_14",
        "com/gunes/tv/VodDatabase$Companion$MIGRATION_13_14$1",
        "Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_13_14$1;",
        "MIGRATION_14_15",
        "com/gunes/tv/VodDatabase$Companion$MIGRATION_14_15$1",
        "Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_14_15$1;",
        "MIGRATION_15_16",
        "com/gunes/tv/VodDatabase$Companion$MIGRATION_15_16$1",
        "Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_15_16$1;",
        "MIGRATION_16_17",
        "com/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1",
        "Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1;",
        "INSTANCE",
        "Lcom/gunes/tv/VodDatabase;",
        "getDatabase",
        "context",
        "Landroid/content/Context;",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 973
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/VodDatabase$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getDatabase(Landroid/content/Context;)Lcom/gunes/tv/VodDatabase;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1057
    invoke-static {}, Lcom/gunes/tv/VodDatabase;->access$getINSTANCE$cp()Lcom/gunes/tv/VodDatabase;

    move-result-object v0

    if-nez v0, :cond_0

    monitor-enter p0

    .line 1059
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "getApplicationContext(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1060
    const-class v0, Lcom/gunes/tv/VodDatabase;

    .line 1061
    const-string/jumbo v1, "vod_database"

    .line 1058
    invoke-static {p1, v0, v1}, Landroidx/room/Room;->databaseBuilder(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroidx/room/RoomDatabase$Builder;

    move-result-object p1

    const/4 v0, 0x6

    .line 1063
    new-array v0, v0, [Landroidx/room/migration/Migration;

    invoke-static {}, Lcom/gunes/tv/VodDatabase;->access$getMIGRATION_11_12$cp()Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_11_12$1;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {}, Lcom/gunes/tv/VodDatabase;->access$getMIGRATION_12_13$cp()Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_12_13$1;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {}, Lcom/gunes/tv/VodDatabase;->access$getMIGRATION_13_14$cp()Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_13_14$1;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {}, Lcom/gunes/tv/VodDatabase;->access$getMIGRATION_14_15$cp()Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_14_15$1;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-static {}, Lcom/gunes/tv/VodDatabase;->access$getMIGRATION_15_16$cp()Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_15_16$1;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    invoke-static {}, Lcom/gunes/tv/VodDatabase;->access$getMIGRATION_16_17$cp()Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Landroidx/room/RoomDatabase$Builder;->addMigrations([Landroidx/room/migration/Migration;)Landroidx/room/RoomDatabase$Builder;

    move-result-object p1

    .line 1064
    invoke-virtual {p1}, Landroidx/room/RoomDatabase$Builder;->fallbackToDestructiveMigration()Landroidx/room/RoomDatabase$Builder;

    move-result-object p1

    .line 1065
    invoke-virtual {p1}, Landroidx/room/RoomDatabase$Builder;->build()Landroidx/room/RoomDatabase;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodDatabase;

    .line 1066
    sget-object v0, Lcom/gunes/tv/VodDatabase;->Companion:Lcom/gunes/tv/VodDatabase$Companion;

    invoke-static {p1}, Lcom/gunes/tv/VodDatabase;->access$setINSTANCE$cp(Lcom/gunes/tv/VodDatabase;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1057
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_0
    return-object v0
.end method
