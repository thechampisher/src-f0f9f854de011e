.class public Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PermissionPromptResponse"
.end annotation


# instance fields
.field public final isPermissionsGranted:Ljava/lang/Boolean;

.field public final isPrivateModeGranted:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>(Ljava/lang/Boolean;Ljava/lang/Boolean;)V
    .locals 0

    .line 3007
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3008
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isPermissionsGranted:Ljava/lang/Boolean;

    .line 3009
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isPrivateModeGranted:Ljava/lang/Boolean;

    return-void
.end method
