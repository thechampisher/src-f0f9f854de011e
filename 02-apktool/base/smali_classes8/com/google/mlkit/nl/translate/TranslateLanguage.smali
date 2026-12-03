.class public Lcom/google/mlkit/nl/translate/TranslateLanguage;
.super Ljava/lang/Object;
.source "com.google.mlkit:translate@@17.0.3"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/mlkit/nl/translate/TranslateLanguage$Language;
    }
.end annotation


# static fields
.field public static final AFRIKAANS:Ljava/lang/String; = "af"

.field public static final ALBANIAN:Ljava/lang/String; = "sq"

.field public static final ARABIC:Ljava/lang/String; = "ar"

.field public static final BELARUSIAN:Ljava/lang/String; = "be"

.field public static final BENGALI:Ljava/lang/String; = "bn"

.field public static final BULGARIAN:Ljava/lang/String; = "bg"

.field public static final CATALAN:Ljava/lang/String; = "ca"

.field public static final CHINESE:Ljava/lang/String; = "zh"

.field public static final CROATIAN:Ljava/lang/String; = "hr"

.field public static final CZECH:Ljava/lang/String; = "cs"

.field public static final DANISH:Ljava/lang/String; = "da"

.field public static final DUTCH:Ljava/lang/String; = "nl"

.field public static final ENGLISH:Ljava/lang/String; = "en"

.field public static final ESPERANTO:Ljava/lang/String; = "eo"

.field public static final ESTONIAN:Ljava/lang/String; = "et"

.field public static final FINNISH:Ljava/lang/String; = "fi"

.field public static final FRENCH:Ljava/lang/String; = "fr"

.field public static final GALICIAN:Ljava/lang/String; = "gl"

.field public static final GEORGIAN:Ljava/lang/String; = "ka"

.field public static final GERMAN:Ljava/lang/String; = "de"

.field public static final GREEK:Ljava/lang/String; = "el"

.field public static final GUJARATI:Ljava/lang/String; = "gu"

.field public static final HAITIAN_CREOLE:Ljava/lang/String; = "ht"

.field public static final HEBREW:Ljava/lang/String; = "he"

.field public static final HINDI:Ljava/lang/String; = "hi"

.field public static final HUNGARIAN:Ljava/lang/String; = "hu"

.field public static final ICELANDIC:Ljava/lang/String; = "is"

.field public static final INDONESIAN:Ljava/lang/String; = "id"

.field public static final IRISH:Ljava/lang/String; = "ga"

.field public static final ITALIAN:Ljava/lang/String; = "it"

.field public static final JAPANESE:Ljava/lang/String; = "ja"

.field public static final KANNADA:Ljava/lang/String; = "kn"

.field public static final KOREAN:Ljava/lang/String; = "ko"

.field public static final LATVIAN:Ljava/lang/String; = "lv"

.field public static final LITHUANIAN:Ljava/lang/String; = "lt"

.field public static final MACEDONIAN:Ljava/lang/String; = "mk"

.field public static final MALAY:Ljava/lang/String; = "ms"

.field public static final MALTESE:Ljava/lang/String; = "mt"

.field public static final MARATHI:Ljava/lang/String; = "mr"

.field public static final NORWEGIAN:Ljava/lang/String; = "no"

.field public static final PERSIAN:Ljava/lang/String; = "fa"

.field public static final POLISH:Ljava/lang/String; = "pl"

.field public static final PORTUGUESE:Ljava/lang/String; = "pt"

.field public static final ROMANIAN:Ljava/lang/String; = "ro"

.field public static final RUSSIAN:Ljava/lang/String; = "ru"

.field public static final SLOVAK:Ljava/lang/String; = "sk"

.field public static final SLOVENIAN:Ljava/lang/String; = "sl"

.field public static final SPANISH:Ljava/lang/String; = "es"

.field public static final SWAHILI:Ljava/lang/String; = "sw"

.field public static final SWEDISH:Ljava/lang/String; = "sv"

.field public static final TAGALOG:Ljava/lang/String; = "tl"

.field public static final TAMIL:Ljava/lang/String; = "ta"

.field public static final TELUGU:Ljava/lang/String; = "te"

.field public static final THAI:Ljava/lang/String; = "th"

.field public static final TURKISH:Ljava/lang/String; = "tr"

.field public static final UKRAINIAN:Ljava/lang/String; = "uk"

.field public static final URDU:Ljava/lang/String; = "ur"

.field public static final VIETNAMESE:Ljava/lang/String; = "vi"

.field public static final WELSH:Ljava/lang/String; = "cy"

.field private static final zza:Lcom/google/android/gms/internal/mlkit_translate/zzw;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    const-string v4, "nb"

    const-string v5, "no"

    const-string v0, "iw"

    const-string v1, "he"

    const-string v2, "in"

    const-string v3, "id"

    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/mlkit_translate/zzw;->zze(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_translate/zzw;

    move-result-object v0

    sput-object v0, Lcom/google/mlkit/nl/translate/TranslateLanguage;->zza:Lcom/google/android/gms/internal/mlkit_translate/zzw;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromLanguageTag(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/google/mlkit/nl/translate/TranslateLanguage;->zza:Lcom/google/android/gms/internal/mlkit_translate/zzw;

    .line 2
    invoke-virtual {v0, p0}, Lcom/google/android/gms/internal/mlkit_translate/zzw;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    invoke-virtual {v0, p0}, Lcom/google/android/gms/internal/mlkit_translate/zzw;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 4
    :cond_0
    invoke-static {}, Lcom/google/mlkit/nl/translate/TranslateLanguage;->getAllLanguages()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    :cond_1
    return-object p0
.end method

.method public static getAllLanguages()Ljava/util/List;
    .locals 60
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    const-string/jumbo v58, "vi"

    const-string v59, "cy"

    const-string v1, "af"

    const-string v2, "sq"

    const-string v3, "ar"

    const-string v4, "be"

    const-string v5, "bg"

    const-string v6, "bn"

    const-string v7, "ca"

    const-string/jumbo v8, "zh"

    const-string v9, "hr"

    const-string v10, "cs"

    const-string v11, "da"

    const-string v12, "nl"

    const-string v13, "en"

    const-string v14, "eo"

    const-string v15, "et"

    const-string v16, "fi"

    const-string v17, "fr"

    const-string v18, "gl"

    const-string v19, "ka"

    const-string v20, "de"

    const-string v21, "el"

    const-string v22, "gu"

    const-string v23, "ht"

    const-string v24, "he"

    const-string v25, "hi"

    const-string v26, "hu"

    const-string v27, "is"

    const-string v28, "id"

    const-string v29, "ga"

    const-string v30, "it"

    const-string v31, "ja"

    const-string v32, "kn"

    const-string v33, "ko"

    const-string v34, "lt"

    const-string v35, "lv"

    const-string v36, "mk"

    const-string v37, "mr"

    const-string v38, "ms"

    const-string v39, "mt"

    const-string v40, "no"

    const-string v41, "fa"

    const-string v42, "pl"

    const-string v43, "pt"

    const-string v44, "ro"

    const-string v45, "ru"

    const-string v46, "sk"

    const-string v47, "sl"

    const-string v48, "es"

    const-string v49, "sv"

    const-string v50, "sw"

    const-string v51, "tl"

    const-string v52, "ta"

    const-string v53, "te"

    const-string v54, "th"

    const-string v55, "tr"

    const-string v56, "uk"

    const-string/jumbo v57, "ur"

    filled-new-array/range {v1 .. v59}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_translate/zzt;->zzh([Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_translate/zzt;

    move-result-object v0

    return-object v0
.end method

.method public static zza(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "he"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "iw"

    :cond_0
    return-object p0
.end method
