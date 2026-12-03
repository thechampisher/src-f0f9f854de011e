.class public final Lcom/google/re2j/Pattern;
.super Ljava/lang/Object;
.source "Pattern.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final CASE_INSENSITIVE:I = 0x1

.field public static final DISABLE_UNICODE_GROUPS:I = 0x8

.field public static final DOTALL:I = 0x2

.field public static final LONGEST_MATCH:I = 0x10

.field public static final MULTILINE:I = 0x4

.field private static final serialVersionUID:J


# instance fields
.field private final flags:I

.field private final pattern:Ljava/lang/String;

.field private final transient re2:Lcom/google/re2j/RE2;


# direct methods
.method constructor <init>(Ljava/lang/String;ILcom/google/re2j/RE2;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    if-eqz p3, :cond_0

    .line 70
    iput-object p1, p0, Lcom/google/re2j/Pattern;->pattern:Ljava/lang/String;

    .line 71
    iput p2, p0, Lcom/google/re2j/Pattern;->flags:I

    .line 72
    iput-object p3, p0, Lcom/google/re2j/Pattern;->re2:Lcom/google/re2j/RE2;

    return-void

    .line 68
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "re2 is null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 65
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "pattern is null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static compile(Ljava/lang/String;)Lcom/google/re2j/Pattern;
    .locals 1

    const/4 v0, 0x0

    .line 109
    invoke-static {p0, p0, v0}, Lcom/google/re2j/Pattern;->compile(Ljava/lang/String;Ljava/lang/String;I)Lcom/google/re2j/Pattern;

    move-result-object p0

    return-object p0
.end method

.method public static compile(Ljava/lang/String;I)Lcom/google/re2j/Pattern;
    .locals 3

    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_0

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(?i)"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p0

    :goto_0
    and-int/lit8 v1, p1, 0x2

    if-eqz v1, :cond_1

    .line 128
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "(?s)"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    and-int/lit8 v1, p1, 0x4

    if-eqz v1, :cond_2

    .line 131
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "(?m)"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    and-int/lit8 v1, p1, -0x20

    if-nez v1, :cond_3

    .line 139
    invoke-static {v0, p0, p1}, Lcom/google/re2j/Pattern;->compile(Ljava/lang/String;Ljava/lang/String;I)Lcom/google/re2j/Pattern;

    move-result-object p0

    return-object p0

    .line 135
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Flags should only be a combination of MULTILINE, DOTALL, CASE_INSENSITIVE, DISABLE_UNICODE_GROUPS, LONGEST_MATCH"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static compile(Ljava/lang/String;Ljava/lang/String;I)Lcom/google/re2j/Pattern;
    .locals 3

    and-int/lit8 v0, p2, 0x8

    if-eqz v0, :cond_0

    const/16 v0, 0x54

    goto :goto_0

    :cond_0
    const/16 v0, 0xd4

    .line 150
    :goto_0
    new-instance v1, Lcom/google/re2j/Pattern;

    and-int/lit8 v2, p2, 0x10

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 151
    :goto_1
    invoke-static {p0, v0, v2}, Lcom/google/re2j/RE2;->compileImpl(Ljava/lang/String;IZ)Lcom/google/re2j/RE2;

    move-result-object p0

    invoke-direct {v1, p1, p2, p0}, Lcom/google/re2j/Pattern;-><init>(Ljava/lang/String;ILcom/google/re2j/RE2;)V

    return-object v1
.end method

.method public static matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    .locals 0

    .line 163
    invoke-static {p0}, Lcom/google/re2j/Pattern;->compile(Ljava/lang/String;)Lcom/google/re2j/Pattern;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/google/re2j/Pattern;->matcher(Ljava/lang/CharSequence;)Lcom/google/re2j/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/re2j/Matcher;->matches()Z

    move-result p0

    return p0
.end method

.method public static matches(Ljava/lang/String;[B)Z
    .locals 0

    .line 167
    invoke-static {p0}, Lcom/google/re2j/Pattern;->compile(Ljava/lang/String;)Lcom/google/re2j/Pattern;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/google/re2j/Pattern;->matcher([B)Lcom/google/re2j/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/re2j/Matcher;->matches()Z

    move-result p0

    return p0
.end method

.method public static quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 295
    invoke-static {p0}, Lcom/google/re2j/RE2;->quoteMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private split(Lcom/google/re2j/Matcher;I)[Ljava/lang/String;
    .locals 7

    .line 228
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    .line 232
    :goto_0
    invoke-virtual {p1}, Lcom/google/re2j/Matcher;->find()Z

    move-result v4

    const-string v5, ""

    if-eqz v4, :cond_4

    if-nez v2, :cond_0

    .line 233
    invoke-virtual {p1}, Lcom/google/re2j/Matcher;->end()I

    move-result v4

    if-nez v4, :cond_0

    .line 235
    invoke-virtual {p1}, Lcom/google/re2j/Matcher;->end()I

    move-result v2

    goto :goto_0

    :cond_0
    if-lez p2, :cond_1

    .line 239
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v6, p2, -0x1

    if-ne v4, v6, :cond_1

    goto :goto_2

    .line 244
    :cond_1
    invoke-virtual {p1}, Lcom/google/re2j/Matcher;->start()I

    move-result v4

    if-ne v2, v4, :cond_2

    if-nez p2, :cond_3

    add-int/lit8 v3, v3, 0x1

    .line 248
    invoke-virtual {p1}, Lcom/google/re2j/Matcher;->end()I

    move-result v2

    goto :goto_0

    :cond_2
    :goto_1
    if-lez v3, :cond_3

    .line 255
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    .line 260
    :cond_3
    invoke-virtual {p1}, Lcom/google/re2j/Matcher;->start()I

    move-result v4

    invoke-virtual {p1, v2, v4}, Lcom/google/re2j/Matcher;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 261
    invoke-virtual {p1}, Lcom/google/re2j/Matcher;->end()I

    move-result v2

    goto :goto_0

    :cond_4
    :goto_2
    if-nez p2, :cond_6

    .line 264
    invoke-virtual {p1}, Lcom/google/re2j/Matcher;->inputLength()I

    move-result v4

    if-eq v2, v4, :cond_6

    :goto_3
    if-lez v3, :cond_5

    .line 268
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, -0x1

    goto :goto_3

    .line 272
    :cond_5
    invoke-virtual {p1}, Lcom/google/re2j/Matcher;->inputLength()I

    move-result v3

    invoke-virtual {p1, v2, v3}, Lcom/google/re2j/Matcher;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    if-nez p2, :cond_7

    .line 275
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_8

    .line 276
    :cond_7
    invoke-virtual {p1}, Lcom/google/re2j/Matcher;->inputLength()I

    move-result p2

    invoke-virtual {p1, v2, p2}, Lcom/google/re2j/Matcher;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    :cond_8
    new-array p1, v1, [Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 346
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 350
    :cond_1
    check-cast p1, Lcom/google/re2j/Pattern;

    .line 351
    iget v2, p0, Lcom/google/re2j/Pattern;->flags:I

    iget v3, p1, Lcom/google/re2j/Pattern;->flags:I

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/google/re2j/Pattern;->pattern:Ljava/lang/String;

    iget-object p1, p1, Lcom/google/re2j/Pattern;->pattern:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public flags()I
    .locals 1

    .line 87
    iget v0, p0, Lcom/google/re2j/Pattern;->flags:I

    return v0
.end method

.method public groupCount()I
    .locals 1

    .line 324
    iget-object v0, p0, Lcom/google/re2j/Pattern;->re2:Lcom/google/re2j/RE2;

    invoke-virtual {v0}, Lcom/google/re2j/RE2;->numberOfCapturingGroups()I

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 356
    iget-object v0, p0, Lcom/google/re2j/Pattern;->pattern:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 357
    iget v1, p0, Lcom/google/re2j/Pattern;->flags:I

    add-int/2addr v0, v1

    return v0
.end method

.method matcher(Lcom/google/re2j/MatcherInput;)Lcom/google/re2j/Matcher;
    .locals 1

    .line 193
    new-instance v0, Lcom/google/re2j/Matcher;

    invoke-direct {v0, p0, p1}, Lcom/google/re2j/Matcher;-><init>(Lcom/google/re2j/Pattern;Lcom/google/re2j/MatcherInput;)V

    return-object v0
.end method

.method public matcher(Ljava/lang/CharSequence;)Lcom/google/re2j/Matcher;
    .locals 1

    .line 184
    new-instance v0, Lcom/google/re2j/Matcher;

    invoke-direct {v0, p0, p1}, Lcom/google/re2j/Matcher;-><init>(Lcom/google/re2j/Pattern;Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method public matcher([B)Lcom/google/re2j/Matcher;
    .locals 1

    .line 188
    new-instance v0, Lcom/google/re2j/Matcher;

    invoke-static {p1}, Lcom/google/re2j/MatcherInput;->utf8([B)Lcom/google/re2j/MatcherInput;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/google/re2j/Matcher;-><init>(Lcom/google/re2j/Pattern;Lcom/google/re2j/MatcherInput;)V

    return-object v0
.end method

.method public matches(Ljava/lang/String;)Z
    .locals 0

    .line 171
    invoke-virtual {p0, p1}, Lcom/google/re2j/Pattern;->matcher(Ljava/lang/CharSequence;)Lcom/google/re2j/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/re2j/Matcher;->matches()Z

    move-result p1

    return p1
.end method

.method public matches([B)Z
    .locals 0

    .line 175
    invoke-virtual {p0, p1}, Lcom/google/re2j/Pattern;->matcher([B)Lcom/google/re2j/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/re2j/Matcher;->matches()Z

    move-result p1

    return p1
.end method

.method public namedGroups()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 332
    iget-object v0, p0, Lcom/google/re2j/Pattern;->re2:Lcom/google/re2j/RE2;

    iget-object v0, v0, Lcom/google/re2j/RE2;->namedGroups:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public pattern()Ljava/lang/String;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/google/re2j/Pattern;->pattern:Ljava/lang/String;

    return-object v0
.end method

.method public programSize()I
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/google/re2j/Pattern;->re2:Lcom/google/re2j/RE2;

    invoke-virtual {v0}, Lcom/google/re2j/RE2;->numberOfInstructions()I

    move-result v0

    return v0
.end method

.method re2()Lcom/google/re2j/RE2;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/google/re2j/Pattern;->re2:Lcom/google/re2j/RE2;

    return-object v0
.end method

.method readResolve()Ljava/lang/Object;
    .locals 2

    .line 338
    iget-object v0, p0, Lcom/google/re2j/Pattern;->pattern:Ljava/lang/String;

    iget v1, p0, Lcom/google/re2j/Pattern;->flags:I

    invoke-static {v0, v1}, Lcom/google/re2j/Pattern;->compile(Ljava/lang/String;I)Lcom/google/re2j/Pattern;

    move-result-object v0

    return-object v0
.end method

.method public reset()V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/google/re2j/Pattern;->re2:Lcom/google/re2j/RE2;

    invoke-virtual {v0}, Lcom/google/re2j/RE2;->reset()V

    return-void
.end method

.method public split(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 205
    invoke-virtual {p0, p1, v0}, Lcom/google/re2j/Pattern;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public split(Ljava/lang/String;I)[Ljava/lang/String;
    .locals 1

    .line 223
    new-instance v0, Lcom/google/re2j/Matcher;

    invoke-direct {v0, p0, p1}, Lcom/google/re2j/Matcher;-><init>(Lcom/google/re2j/Pattern;Ljava/lang/CharSequence;)V

    invoke-direct {p0, v0, p2}, Lcom/google/re2j/Pattern;->split(Lcom/google/re2j/Matcher;I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 300
    iget-object v0, p0, Lcom/google/re2j/Pattern;->pattern:Ljava/lang/String;

    return-object v0
.end method
