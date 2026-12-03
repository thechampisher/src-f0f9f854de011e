.class public abstract Lcom/gunes/tv/VodDatabase;
.super Landroidx/room/RoomDatabase;
.source "Database.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VodDatabase$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\'\u0018\u0000 \u00062\u00020\u0001:\u0001\u0006B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H&\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/gunes/tv/VodDatabase;",
        "Landroidx/room/RoomDatabase;",
        "<init>",
        "()V",
        "vodDao",
        "Lcom/gunes/tv/VodDao;",
        "Companion",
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
.field public static final $stable:I

.field public static final Companion:Lcom/gunes/tv/VodDatabase$Companion;

.field private static volatile INSTANCE:Lcom/gunes/tv/VodDatabase;

.field private static final MIGRATION_11_12:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_11_12$1;

.field private static final MIGRATION_12_13:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_12_13$1;

.field private static final MIGRATION_13_14:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_13_14$1;

.field private static final MIGRATION_14_15:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_14_15$1;

.field private static final MIGRATION_15_16:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_15_16$1;

.field private static final MIGRATION_16_17:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/VodDatabase$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/VodDatabase$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/VodDatabase;->Companion:Lcom/gunes/tv/VodDatabase$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/VodDatabase;->$stable:I

    .line 974
    new-instance v0, Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_11_12$1;

    invoke-direct {v0}, Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_11_12$1;-><init>()V

    sput-object v0, Lcom/gunes/tv/VodDatabase;->MIGRATION_11_12:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_11_12$1;

    .line 985
    new-instance v0, Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_12_13$1;

    invoke-direct {v0}, Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_12_13$1;-><init>()V

    sput-object v0, Lcom/gunes/tv/VodDatabase;->MIGRATION_12_13:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_12_13$1;

    .line 991
    new-instance v0, Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_13_14$1;

    invoke-direct {v0}, Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_13_14$1;-><init>()V

    sput-object v0, Lcom/gunes/tv/VodDatabase;->MIGRATION_13_14:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_13_14$1;

    .line 1014
    new-instance v0, Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_14_15$1;

    invoke-direct {v0}, Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_14_15$1;-><init>()V

    sput-object v0, Lcom/gunes/tv/VodDatabase;->MIGRATION_14_15:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_14_15$1;

    .line 1023
    new-instance v0, Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_15_16$1;

    invoke-direct {v0}, Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_15_16$1;-><init>()V

    sput-object v0, Lcom/gunes/tv/VodDatabase;->MIGRATION_15_16:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_15_16$1;

    .line 1029
    new-instance v0, Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1;

    invoke-direct {v0}, Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1;-><init>()V

    sput-object v0, Lcom/gunes/tv/VodDatabase;->MIGRATION_16_17:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 965
    invoke-direct {p0}, Landroidx/room/RoomDatabase;-><init>()V

    return-void
.end method

.method public static final synthetic access$getINSTANCE$cp()Lcom/gunes/tv/VodDatabase;
    .locals 1

    .line 965
    sget-object v0, Lcom/gunes/tv/VodDatabase;->INSTANCE:Lcom/gunes/tv/VodDatabase;

    return-object v0
.end method

.method public static final synthetic access$getMIGRATION_11_12$cp()Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_11_12$1;
    .locals 1

    .line 965
    sget-object v0, Lcom/gunes/tv/VodDatabase;->MIGRATION_11_12:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_11_12$1;

    return-object v0
.end method

.method public static final synthetic access$getMIGRATION_12_13$cp()Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_12_13$1;
    .locals 1

    .line 965
    sget-object v0, Lcom/gunes/tv/VodDatabase;->MIGRATION_12_13:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_12_13$1;

    return-object v0
.end method

.method public static final synthetic access$getMIGRATION_13_14$cp()Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_13_14$1;
    .locals 1

    .line 965
    sget-object v0, Lcom/gunes/tv/VodDatabase;->MIGRATION_13_14:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_13_14$1;

    return-object v0
.end method

.method public static final synthetic access$getMIGRATION_14_15$cp()Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_14_15$1;
    .locals 1

    .line 965
    sget-object v0, Lcom/gunes/tv/VodDatabase;->MIGRATION_14_15:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_14_15$1;

    return-object v0
.end method

.method public static final synthetic access$getMIGRATION_15_16$cp()Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_15_16$1;
    .locals 1

    .line 965
    sget-object v0, Lcom/gunes/tv/VodDatabase;->MIGRATION_15_16:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_15_16$1;

    return-object v0
.end method

.method public static final synthetic access$getMIGRATION_16_17$cp()Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1;
    .locals 1

    .line 965
    sget-object v0, Lcom/gunes/tv/VodDatabase;->MIGRATION_16_17:Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1;

    return-object v0
.end method

.method public static final synthetic access$setINSTANCE$cp(Lcom/gunes/tv/VodDatabase;)V
    .locals 0

    .line 965
    sput-object p0, Lcom/gunes/tv/VodDatabase;->INSTANCE:Lcom/gunes/tv/VodDatabase;

    return-void
.end method


# virtual methods
.method public abstract vodDao()Lcom/gunes/tv/VodDao;
.end method
