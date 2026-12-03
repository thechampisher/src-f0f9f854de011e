.class public final Lorg/mozilla/gecko/util/GeckoBundle;
.super Ljava/lang/Object;
.source "GeckoBundle.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEBUG:Z = false

.field private static final EMPTY_BOOLEAN_ARRAY:[Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation
.end field

.field private static final EMPTY_BUNDLE_ARRAY:[Lorg/mozilla/gecko/util/GeckoBundle;

.field private static final EMPTY_BYTE_ARRAY:[B

.field private static final EMPTY_DOUBLE_ARRAY:[D

.field private static final EMPTY_INT_ARRAY:[I

.field private static final EMPTY_LONG_ARRAY:[J

.field private static final EMPTY_STRING_ARRAY:[Ljava/lang/String;

.field private static final LOGTAG:Ljava/lang/String; = "GeckoBundle"


# instance fields
.field private mMap:Landroidx/collection/SimpleArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    .line 36
    new-array v1, v0, [Z

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BOOLEAN_ARRAY:[Z

    .line 38
    new-array v1, v0, [B

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BYTE_ARRAY:[B

    .line 39
    new-array v1, v0, [I

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_INT_ARRAY:[I

    .line 40
    new-array v1, v0, [J

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_LONG_ARRAY:[J

    .line 41
    new-array v1, v0, [D

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_DOUBLE_ARRAY:[D

    .line 42
    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    .line 43
    new-array v0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    sput-object v0, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BUNDLE_ARRAY:[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1180
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle$1;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/util/GeckoBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0}, Landroidx/collection/SimpleArrayMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0, p1}, Landroidx/collection/SimpleArrayMap;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    iget-object p1, p1, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0, p1}, Landroidx/collection/SimpleArrayMap;-><init>(Landroidx/collection/SimpleArrayMap;)V

    iput-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    return-void
.end method

.method private constructor <init>([Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    array-length v0, p1

    .line 73
    new-instance v1, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v1, v0}, Landroidx/collection/SimpleArrayMap;-><init>(I)V

    iput-object v1, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 75
    iget-object v2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    aget-object v3, p1, v1

    aget-object v4, p2, v1

    invoke-virtual {v2, v3, v4}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static fromBundle(Landroid/os/Bundle;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 9

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1034
    :cond_0
    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 1035
    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/Object;

    .line 1038
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1039
    invoke-virtual {p0, v5}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 1040
    aput-object v5, v0, v4

    .line 1042
    instance-of v5, v6, Landroid/os/Bundle;

    if-nez v5, :cond_c

    if-nez v6, :cond_1

    goto/16 :goto_6

    .line 1044
    :cond_1
    instance-of v5, v6, [Landroid/os/Parcelable;

    if-eqz v5, :cond_3

    .line 1045
    check-cast v6, [Landroid/os/Parcelable;

    .line 1046
    array-length v5, v6

    new-array v5, v5, [Lorg/mozilla/gecko/util/GeckoBundle;

    move v7, v3

    .line 1047
    :goto_1
    array-length v8, v6

    if-ge v7, v8, :cond_2

    .line 1048
    aget-object v8, v6, v7

    check-cast v8, Landroid/os/Bundle;

    invoke-static {v8}, Lorg/mozilla/gecko/util/GeckoBundle;->fromBundle(Landroid/os/Bundle;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v8

    aput-object v8, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 1050
    :cond_2
    aput-object v5, v1, v4

    goto/16 :goto_7

    .line 1051
    :cond_3
    instance-of v5, v6, Ljava/lang/Boolean;

    if-nez v5, :cond_b

    instance-of v5, v6, Ljava/lang/Integer;

    if-nez v5, :cond_b

    instance-of v5, v6, Ljava/lang/Double;

    if-nez v5, :cond_b

    instance-of v5, v6, Ljava/lang/String;

    if-nez v5, :cond_b

    instance-of v5, v6, [Z

    if-nez v5, :cond_b

    instance-of v5, v6, [I

    if-nez v5, :cond_b

    instance-of v5, v6, [D

    if-nez v5, :cond_b

    instance-of v5, v6, [Ljava/lang/String;

    if-eqz v5, :cond_4

    goto :goto_5

    .line 1060
    :cond_4
    instance-of v5, v6, Ljava/lang/Byte;

    if-nez v5, :cond_a

    instance-of v5, v6, Ljava/lang/Short;

    if-eqz v5, :cond_5

    goto :goto_4

    .line 1062
    :cond_5
    instance-of v5, v6, Ljava/lang/Float;

    if-nez v5, :cond_9

    instance-of v5, v6, Ljava/lang/Long;

    if-eqz v5, :cond_6

    goto :goto_3

    .line 1064
    :cond_6
    instance-of v5, v6, Ljava/lang/CharSequence;

    if-nez v5, :cond_8

    instance-of v5, v6, Ljava/lang/Character;

    if-eqz v5, :cond_7

    goto :goto_2

    .line 1067
    :cond_7
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    .line 1065
    :cond_8
    :goto_2
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v4

    goto :goto_7

    .line 1063
    :cond_9
    :goto_3
    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v1, v4

    goto :goto_7

    .line 1061
    :cond_a
    :goto_4
    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v4

    goto :goto_7

    .line 1059
    :cond_b
    :goto_5
    aput-object v6, v1, v4

    goto :goto_7

    .line 1043
    :cond_c
    :goto_6
    check-cast v6, Landroid/os/Bundle;

    invoke-static {v6}, Lorg/mozilla/gecko/util/GeckoBundle;->fromBundle(Landroid/os/Bundle;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v5

    aput-object v5, v1, v4

    :goto_7
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 1072
    :cond_d
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>([Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0
.end method

.method public static fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    if-eqz p0, :cond_2

    .line 1128
    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne p0, v0, :cond_0

    goto :goto_1

    .line 1132
    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 1133
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v1

    new-array v1, v1, [Ljava/lang/Object;

    .line 1135
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    .line 1136
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1137
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1138
    aput-object v4, v0, v3

    .line 1139
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1141
    :cond_1
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>([Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static fromJSONValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_11

    .line 1076
    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne p0, v1, :cond_0

    goto/16 :goto_6

    .line 1078
    :cond_0
    instance-of v1, p0, Lorg/json/JSONObject;

    if-eqz v1, :cond_1

    .line 1079
    check-cast p0, Lorg/json/JSONObject;

    invoke-static {p0}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    return-object p0

    .line 1081
    :cond_1
    instance-of v1, p0, Lorg/json/JSONArray;

    if-eqz v1, :cond_a

    .line 1082
    check-cast p0, Lorg/json/JSONArray;

    .line 1083
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_2

    .line 1085
    sget-object p0, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BOOLEAN_ARRAY:[Z

    return-object p0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_8

    .line 1089
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_3

    goto :goto_2

    :cond_3
    if-nez v0, :cond_7

    .line 1094
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 1095
    const-class v4, Ljava/lang/Boolean;

    if-ne v0, v4, :cond_4

    .line 1096
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    goto :goto_1

    .line 1097
    :cond_4
    const-class v4, Ljava/lang/Integer;

    if-ne v0, v4, :cond_5

    .line 1098
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    goto :goto_1

    .line 1099
    :cond_5
    const-class v4, Ljava/lang/Double;

    if-ne v0, v4, :cond_6

    .line 1100
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    .line 1102
    :cond_6
    :goto_1
    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v0

    .line 1104
    :cond_7
    invoke-static {v0, v2, v3}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_8
    if-nez v0, :cond_9

    .line 1108
    new-array p0, v1, [Ljava/lang/String;

    return-object p0

    :cond_9
    return-object v0

    .line 1112
    :cond_a
    instance-of v0, p0, Ljava/lang/Boolean;

    if-nez v0, :cond_10

    instance-of v0, p0, Ljava/lang/Integer;

    if-nez v0, :cond_10

    instance-of v0, p0, Ljava/lang/Double;

    if-nez v0, :cond_10

    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_b

    goto :goto_5

    .line 1118
    :cond_b
    instance-of v0, p0, Ljava/lang/Byte;

    if-nez v0, :cond_f

    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_c

    goto :goto_4

    .line 1121
    :cond_c
    instance-of v0, p0, Ljava/lang/Float;

    if-nez v0, :cond_e

    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_d

    goto :goto_3

    .line 1124
    :cond_d
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1122
    :cond_e
    :goto_3
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    .line 1119
    :cond_f
    :goto_4
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    :cond_10
    :goto_5
    return-object p0

    :cond_11
    :goto_6
    return-object v0
.end method

.method private static getDoubleArray([I)[D
    .locals 5

    .line 188
    array-length v0, p0

    .line 189
    new-array v1, v0, [D

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 191
    aget v3, p0, v2

    int-to-double v3, v3

    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static getIntArray([D)[I
    .locals 5

    .line 284
    array-length v0, p0

    .line 285
    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 287
    aget-wide v3, p0, v2

    double-to-int v3, v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static getLongArray(Ljava/lang/Object;)[J
    .locals 5

    .line 343
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    .line 344
    new-array v1, v0, [J

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 346
    invoke-static {p0, v2}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static getNullArrayLength(Ljava/lang/Object;)I
    .locals 3

    .line 394
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 396
    invoke-static {p0, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 397
    :cond_0
    new-instance p0, Ljava/lang/ClassCastException;

    const-string v0, "Cannot cast array type"

    invoke-direct {p0, v0}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return v0
.end method

.method private static normalizeValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 858
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 860
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    .line 862
    :cond_0
    instance-of v0, p0, [I

    if-eqz v0, :cond_2

    .line 864
    check-cast p0, [I

    .line 865
    array-length v0, p0

    if-nez v0, :cond_1

    sget-object p0, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    return-object p0

    :cond_1
    invoke-static {p0}, Lorg/mozilla/gecko/util/GeckoBundle;->getDoubleArray([I)[D

    move-result-object p0

    return-object p0

    :cond_2
    if-eqz p0, :cond_6

    .line 867
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 869
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    .line 871
    invoke-static {p0, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    if-nez v0, :cond_5

    .line 875
    sget-object p0, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    return-object p0

    :cond_5
    new-array p0, v0, [Ljava/lang/String;

    :cond_6
    :goto_1
    return-object p0
.end method

.method private put(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 546
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method private values()[Ljava/lang/Object;
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 524
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v0

    .line 525
    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 527
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3, v2}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 81
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->clear()V

    return-void
.end method

.method public containsKey(Ljava/lang/String;)Z
    .locals 1

    .line 91
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 9

    .line 882
    instance-of v0, p1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 887
    :cond_0
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    .line 888
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v2, 0x1

    if-ne v0, p1, :cond_1

    return v2

    .line 891
    :cond_1
    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v0

    invoke-virtual {p1}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v3

    if-eq v0, v3, :cond_2

    return v1

    :cond_2
    move v0, v1

    .line 895
    :goto_0
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v3

    if-ge v0, v3, :cond_d

    .line 896
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3, v0}, Landroidx/collection/SimpleArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 897
    invoke-virtual {p1, v3}, Landroidx/collection/SimpleArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_3

    return v1

    .line 901
    :cond_3
    iget-object v4, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v4, v0}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/gecko/util/GeckoBundle;->normalizeValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 902
    invoke-virtual {p1, v3}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/gecko/util/GeckoBundle;->normalizeValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v4, v3, :cond_4

    goto :goto_2

    :cond_4
    if-eqz v4, :cond_c

    if-nez v3, :cond_5

    goto :goto_3

    .line 909
    :cond_5
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    .line 910
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    if-eq v5, v6, :cond_6

    .line 911
    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    return v1

    .line 913
    :cond_6
    invoke-virtual {v5}, Ljava/lang/Class;->isArray()Z

    move-result v5

    if-nez v5, :cond_7

    .line 914
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    return v1

    .line 921
    :cond_7
    invoke-static {v4}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v5

    .line 922
    invoke-static {v3}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v6

    if-eq v5, v6, :cond_8

    return v1

    :cond_8
    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_b

    .line 927
    invoke-static {v4, v6}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v7

    .line 928
    invoke-static {v3, v6}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v8

    if-eq v7, v8, :cond_a

    if-eqz v7, :cond_9

    if-eqz v8, :cond_9

    .line 930
    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a

    :cond_9
    return v1

    :cond_a
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_b
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_c
    :goto_3
    return v1

    :cond_d
    return v2
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 101
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getBoolean(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    .line 124
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public getBoolean(Ljava/lang/String;Z)Z
    .locals 1

    .line 113
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return p2

    .line 114
    :cond_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public getBooleanArray(Ljava/lang/String;)[Z
    .locals 1

    .line 158
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 161
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BOOLEAN_ARRAY:[Z

    return-object p1

    :cond_1
    check-cast p1, [Z

    return-object p1
.end method

.method public getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    const/4 v0, 0x0

    .line 147
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getBooleanObject(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 1

    .line 136
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p2

    .line 137
    :cond_0
    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 1

    .line 477
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p1
.end method

.method public getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 1

    .line 488
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 491
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    .line 492
    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BUNDLE_ARRAY:[Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p1

    .line 493
    :cond_1
    instance-of v0, p1, [Lorg/mozilla/gecko/util/GeckoBundle;

    if-nez v0, :cond_2

    .line 494
    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getNullArrayLength(Ljava/lang/Object;)I

    move-result p1

    new-array p1, p1, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p1

    .line 495
    :cond_2
    check-cast p1, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p1
.end method

.method public getByteArray(Ljava/lang/String;)[B
    .locals 1

    .line 314
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 315
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BYTE_ARRAY:[B

    return-object p1

    :cond_1
    check-cast p1, [B

    return-object p1
.end method

.method public getDouble(Ljava/lang/String;)D
    .locals 2

    const-wide/16 v0, 0x0

    .line 184
    invoke-virtual {p0, p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v0

    return-wide v0
.end method

.method public getDouble(Ljava/lang/String;D)D
    .locals 1

    .line 173
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return-wide p2

    .line 174
    :cond_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p1

    return-wide p1
.end method

.method public getDoubleArray(Ljava/lang/String;)[D
    .locals 1

    .line 204
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 207
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    .line 208
    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_DOUBLE_ARRAY:[D

    return-object p1

    .line 209
    :cond_1
    instance-of v0, p1, [I

    if-eqz v0, :cond_2

    check-cast p1, [I

    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getDoubleArray([I)[D

    move-result-object p1

    return-object p1

    :cond_2
    check-cast p1, [D

    return-object p1
.end method

.method public getDoubleObject(Ljava/lang/String;)Ljava/lang/Double;
    .locals 1

    const/4 v0, 0x0

    .line 219
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getDoubleObject(Ljava/lang/String;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public getDoubleObject(Ljava/lang/String;Ljava/lang/Double;)Ljava/lang/Double;
    .locals 1

    .line 230
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p2

    .line 234
    :cond_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public getInt(Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x0

    .line 257
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getInt(Ljava/lang/String;I)I
    .locals 1

    .line 246
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return p2

    .line 247
    :cond_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    return p1
.end method

.method public getIntArray(Ljava/lang/String;)[I
    .locals 1

    .line 299
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 302
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    .line 303
    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_INT_ARRAY:[I

    return-object p1

    .line 304
    :cond_1
    instance-of v0, p1, [D

    if-eqz v0, :cond_2

    check-cast p1, [D

    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getIntArray([D)[I

    move-result-object p1

    return-object p1

    :cond_2
    check-cast p1, [I

    return-object p1
.end method

.method public getInteger(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1

    const/4 v0, 0x0

    .line 280
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInteger(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getInteger(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;
    .locals 1

    .line 269
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p2

    .line 270
    :cond_0
    check-cast p1, Ljava/lang/Integer;

    return-object p1
.end method

.method public getLong(Ljava/lang/String;)J
    .locals 2

    const-wide/16 v0, 0x0

    .line 339
    invoke-virtual {p0, p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getLong(Ljava/lang/String;J)J
    .locals 1

    .line 327
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return-wide p2

    .line 328
    :cond_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    return-wide p1
.end method

.method public getLongArray(Ljava/lang/String;)[J
    .locals 1

    .line 359
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 362
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_LONG_ARRAY:[J

    return-object p1

    :cond_1
    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getLongArray(Ljava/lang/Object;)[J

    move-result-object p1

    return-object p1
.end method

.method public getPoint(Ljava/lang/String;)Landroid/graphics/Point;
    .locals 3

    .line 447
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 452
    :cond_0
    new-instance v0, Landroid/graphics/Point;

    const-string/jumbo v1, "x"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string/jumbo v2, "y"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public getPointF(Ljava/lang/String;)Landroid/graphics/PointF;
    .locals 4

    .line 462
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 467
    :cond_0
    new-instance v0, Landroid/graphics/PointF;

    const-string/jumbo v1, "x"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    const-string/jumbo v2, "y"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float p1, v2

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public getRectF(Ljava/lang/String;)Landroid/graphics/RectF;
    .locals 6

    .line 428
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 433
    :cond_0
    new-instance v0, Landroid/graphics/RectF;

    const-string v1, "left"

    .line 434
    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    const-string v2, "top"

    .line 435
    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v2, v2

    const-string v3, "right"

    .line 436
    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-float v3, v3

    const-string v4, "bottom"

    .line 437
    invoke-virtual {p1, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v4

    double-to-float p1, v4

    invoke-direct {v0, v1, v2, v3, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 388
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 377
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p2

    .line 378
    :cond_0
    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getStringArray(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    .line 411
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 414
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    .line 415
    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    return-object p1

    .line 416
    :cond_1
    instance-of v0, p1, [Ljava/lang/String;

    if-nez v0, :cond_2

    .line 417
    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getNullArrayLength(Ljava/lang/Object;)I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    return-object p1

    .line 418
    :cond_2
    check-cast p1, [Ljava/lang/String;

    return-object p1
.end method

.method public hashCode()I
    .locals 1

    .line 940
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->hashCode()I

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 504
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public keys()[Ljava/lang/String;
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 514
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v0

    .line 515
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 517
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3, v2}, Landroidx/collection/SimpleArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public putBoolean(Ljava/lang/String;Z)V
    .locals 1

    .line 556
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putBooleanArray(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    .line 595
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 598
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Z

    .line 600
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    add-int/lit8 v3, v1, 0x1

    .line 601
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    aput-boolean v2, v0, v1

    move v1, v3

    goto :goto_0

    .line 603
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putBooleanArray(Ljava/lang/String;[Ljava/lang/Boolean;)V
    .locals 3

    if-nez p2, :cond_0

    .line 577
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 580
    :cond_0
    array-length v0, p2

    new-array v0, v0, [Z

    const/4 v1, 0x0

    .line 581
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_1

    .line 582
    aget-object v2, p2, v1

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    aput-boolean v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 584
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putBooleanArray(Ljava/lang/String;[Z)V
    .locals 1

    .line 566
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 807
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putBundleArray(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ">;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    .line 828
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 831
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 833
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/util/GeckoBundle;

    add-int/lit8 v3, v1, 0x1

    .line 834
    aput-object v2, v0, v1

    move v1, v3

    goto :goto_0

    .line 836
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putBundleArray(Ljava/lang/String;[Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 817
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putDouble(Ljava/lang/String;D)V
    .locals 1

    .line 613
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putDoubleArray(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    .line 644
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 647
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [D

    .line 649
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    add-int/lit8 v3, v1, 0x1

    .line 650
    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    aput-wide v4, v0, v1

    move v1, v3

    goto :goto_0

    .line 652
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putDoubleArray(Ljava/lang/String;[D)V
    .locals 1

    .line 623
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putDoubleArray(Ljava/lang/String;[Ljava/lang/Double;)V
    .locals 0

    .line 633
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putDoubleArray(Ljava/lang/String;Ljava/util/Collection;)V

    return-void
.end method

.method public putInt(Ljava/lang/String;I)V
    .locals 1

    .line 662
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putIntArray(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    .line 693
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 696
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 698
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    add-int/lit8 v3, v1, 0x1

    .line 699
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    move v1, v3

    goto :goto_0

    .line 701
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putIntArray(Ljava/lang/String;[I)V
    .locals 1

    .line 672
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putIntArray(Ljava/lang/String;[Ljava/lang/Integer;)V
    .locals 0

    .line 682
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putIntArray(Ljava/lang/String;Ljava/util/Collection;)V

    return-void
.end method

.method public putLong(Ljava/lang/String;J)V
    .locals 1

    .line 711
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    long-to-double p2, p2

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putLongArray(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    .line 750
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 753
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [D

    .line 755
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    add-int/lit8 v3, v1, 0x1

    .line 756
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    long-to-double v4, v4

    aput-wide v4, v0, v1

    move v1, v3

    goto :goto_0

    .line 758
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putLongArray(Ljava/lang/String;[J)V
    .locals 4

    if-nez p2, :cond_0

    .line 722
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 725
    :cond_0
    array-length v0, p2

    new-array v0, v0, [D

    const/4 v1, 0x0

    .line 726
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_1

    .line 727
    aget-wide v2, p2, v1

    long-to-double v2, v2

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 729
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putLongArray(Ljava/lang/String;[Ljava/lang/Long;)V
    .locals 0

    .line 739
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putLongArray(Ljava/lang/String;Ljava/util/Collection;)V

    return-void
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 768
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putStringArray(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    .line 789
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 792
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 794
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    .line 795
    aput-object v2, v0, v1

    move v1, v3

    goto :goto_0

    .line 797
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putStringArray(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 778
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 7

    .line 1162
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 1163
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1164
    iget-object v2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v2}, Landroidx/collection/SimpleArrayMap;->clear()V

    .line 1165
    iget-object v2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v2, v1}, Landroidx/collection/SimpleArrayMap;->ensureCapacity(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 1168
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1169
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v4

    .line 1171
    instance-of v5, v4, [Landroid/os/Parcelable;

    if-eqz v5, :cond_0

    .line 1172
    check-cast v4, [Landroid/os/Parcelable;

    .line 1173
    array-length v5, v4

    const-class v6, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-static {v4, v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v4

    .line 1176
    :cond_0
    iget-object v5, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v5, v3, v4}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public remove(Ljava/lang/String;)V
    .locals 1

    .line 845
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public size()I
    .locals 1

    .line 854
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v0

    return v0
.end method

.method public toBundle()Landroid/os/Bundle;
    .locals 8

    .line 988
    new-instance v0, Landroid/os/Bundle;

    iget-object v1, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v1}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    const/4 v1, 0x0

    move v2, v1

    .line 989
    :goto_0
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v3

    if-ge v2, v3, :cond_10

    .line 990
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3, v2}, Landroidx/collection/SimpleArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 991
    iget-object v4, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v4, v2}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_0

    const/4 v4, 0x0

    .line 994
    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 995
    :cond_0
    instance-of v5, v4, Lorg/mozilla/gecko/util/GeckoBundle;

    if-eqz v5, :cond_1

    .line 996
    check-cast v4, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v4}, Lorg/mozilla/gecko/util/GeckoBundle;->toBundle()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto/16 :goto_5

    .line 997
    :cond_1
    instance-of v5, v4, [Lorg/mozilla/gecko/util/GeckoBundle;

    if-eqz v5, :cond_4

    .line 998
    check-cast v4, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 999
    array-length v5, v4

    new-array v5, v5, [Landroid/os/Parcelable;

    move v6, v1

    .line 1000
    :goto_1
    array-length v7, v4

    if-ge v6, v7, :cond_3

    .line 1001
    aget-object v7, v4, v6

    if-eqz v7, :cond_2

    .line 1002
    invoke-virtual {v7}, Lorg/mozilla/gecko/util/GeckoBundle;->toBundle()Landroid/os/Bundle;

    move-result-object v7

    aput-object v7, v5, v6

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1005
    :cond_3
    invoke-virtual {v0, v3, v5}, Landroid/os/Bundle;->putParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)V

    goto/16 :goto_5

    .line 1006
    :cond_4
    instance-of v5, v4, Ljava/lang/Boolean;

    if-eqz v5, :cond_5

    .line 1007
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto/16 :goto_5

    .line 1008
    :cond_5
    instance-of v5, v4, [Z

    if-eqz v5, :cond_6

    .line 1009
    check-cast v4, [Z

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBooleanArray(Ljava/lang/String;[Z)V

    goto/16 :goto_5

    .line 1010
    :cond_6
    instance-of v5, v4, Ljava/lang/Byte;

    if-nez v5, :cond_f

    instance-of v5, v4, Ljava/lang/Short;

    if-nez v5, :cond_f

    instance-of v5, v4, Ljava/lang/Integer;

    if-eqz v5, :cond_7

    goto :goto_4

    .line 1012
    :cond_7
    instance-of v5, v4, [I

    if-eqz v5, :cond_8

    .line 1013
    check-cast v4, [I

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    goto :goto_5

    .line 1014
    :cond_8
    instance-of v5, v4, Ljava/lang/Float;

    if-nez v5, :cond_e

    instance-of v5, v4, Ljava/lang/Double;

    if-nez v5, :cond_e

    instance-of v5, v4, Ljava/lang/Long;

    if-eqz v5, :cond_9

    goto :goto_3

    .line 1016
    :cond_9
    instance-of v5, v4, [D

    if-eqz v5, :cond_a

    .line 1017
    check-cast v4, [D

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putDoubleArray(Ljava/lang/String;[D)V

    goto :goto_5

    .line 1018
    :cond_a
    instance-of v5, v4, Ljava/lang/CharSequence;

    if-nez v5, :cond_d

    instance-of v5, v4, Ljava/lang/Character;

    if-eqz v5, :cond_b

    goto :goto_2

    .line 1020
    :cond_b
    instance-of v5, v4, [Ljava/lang/String;

    if-eqz v5, :cond_c

    .line 1021
    check-cast v4, [Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_5

    .line 1023
    :cond_c
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .line 1019
    :cond_d
    :goto_2
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 1015
    :cond_e
    :goto_3
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    goto :goto_5

    .line 1011
    :cond_f
    :goto_4
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_10
    return-object v0
.end method

.method public toJSONObject()Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 949
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 950
    :goto_0
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 951
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3, v2}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    .line 954
    instance-of v4, v3, Lorg/mozilla/gecko/util/GeckoBundle;

    if-eqz v4, :cond_0

    .line 955
    check-cast v3, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v3}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v3

    goto :goto_4

    .line 956
    :cond_0
    instance-of v4, v3, [Lorg/mozilla/gecko/util/GeckoBundle;

    if-eqz v4, :cond_3

    .line 957
    check-cast v3, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 958
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 959
    array-length v5, v3

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_2

    aget-object v7, v3, v6

    if-nez v7, :cond_1

    .line 960
    sget-object v7, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_2

    :cond_1
    invoke-virtual {v7}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v7

    :goto_2
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    :goto_3
    move-object v3, v4

    goto :goto_4

    .line 966
    :cond_3
    invoke-static {v3}, Lorg/json/JSONObject;->wrap(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_4

    goto :goto_3

    .line 967
    :cond_4
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 982
    :goto_4
    iget-object v4, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v4, v2}, Landroidx/collection/SimpleArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 945
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 1151
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result p2

    .line 1152
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 1155
    iget-object v1, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v1, v0}, Landroidx/collection/SimpleArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1156
    iget-object v1, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v1, v0}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
