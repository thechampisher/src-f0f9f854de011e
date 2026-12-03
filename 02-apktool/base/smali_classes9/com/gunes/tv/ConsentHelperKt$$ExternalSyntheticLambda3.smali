.class public final synthetic Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/ump/ConsentInformation$OnConsentInfoUpdateFailureListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/MainActivity;

.field public final synthetic f$1:Lcom/google/android/ump/ConsentInformation;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda3;->f$1:Lcom/google/android/ump/ConsentInformation;

    return-void
.end method


# virtual methods
.method public final onConsentInfoUpdateFailure(Lcom/google/android/ump/FormError;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/MainActivity;

    iget-object v1, p0, Lcom/gunes/tv/ConsentHelperKt$$ExternalSyntheticLambda3;->f$1:Lcom/google/android/ump/ConsentInformation;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/ConsentHelperKt;->$r8$lambda$kalFmvZKzgnBnI5NJ_CSJ_huUcA(Lcom/gunes/tv/MainActivity;Lcom/google/android/ump/ConsentInformation;Lcom/google/android/ump/FormError;)V

    return-void
.end method
