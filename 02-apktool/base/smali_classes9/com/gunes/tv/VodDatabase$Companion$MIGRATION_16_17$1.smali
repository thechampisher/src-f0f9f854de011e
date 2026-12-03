.class public final Lcom/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1;
.super Landroidx/room/migration/Migration;
.source "Database.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/gunes/tv/VodDatabase$Companion$MIGRATION_16_17$1",
        "Landroidx/room/migration/Migration;",
        "migrate",
        "",
        "database",
        "Landroidx/sqlite/db/SupportSQLiteDatabase;",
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
.method constructor <init>()V
    .locals 2

    const/16 v0, 0x10

    const/16 v1, 0x11

    .line 1029
    invoke-direct {p0, v0, v1}, Landroidx/room/migration/Migration;-><init>(II)V

    return-void
.end method


# virtual methods
.method public migrate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    .locals 1

    const-string v0, "database"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1031
    const-string v0, "ALTER TABLE vod_items ADD COLUMN search_normalized_name TEXT"

    invoke-interface {p1, v0}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 1036
    const-string v0, "CREATE INDEX IF NOT EXISTS index_vod_items_search_norm\nON vod_items(source_id, search_normalized_name)"

    .line 1032
    invoke-interface {p1, v0}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 1048
    const-string v0, "UPDATE vod_items\nSET search_normalized_name = lower(\n    replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(\n        name,\n        \'\u0130\', \'i\'), \'I\', \'i\'), \'\u0131\', \'i\'), \'\u011f\', \'g\'), \'\u011e\', \'g\'), \'\u00fc\', \'u\'), \'\u00dc\', \'u\'),\n        \'\u015f\', \'s\'), \'\u015e\', \'s\'), \'\u00f6\', \'o\'), \'\u00d6\', \'o\'), \'\u00e7\', \'c\'), \'\u00c7\', \'c\'), \'\u00e2\', \'a\')\n)\nWHERE search_normalized_name IS NULL"

    .line 1038
    invoke-interface {p1, v0}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method
