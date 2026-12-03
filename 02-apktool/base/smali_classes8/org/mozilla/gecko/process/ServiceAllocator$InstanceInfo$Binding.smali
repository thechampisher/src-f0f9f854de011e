.class Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;
.super Ljava/lang/Object;
.source "ServiceAllocator.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Binding"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;


# direct methods
.method public static synthetic $r8$lambda$6979CLCQbET99uL9oR_zf7KTqgo(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;Landroid/os/IBinder;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;->lambda$onServiceConnected$0(Landroid/os/IBinder;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UFAcdfl21CbjvLt19mwn1H9tTL4(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;->lambda$onServiceDisconnected$1()V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;->this$0:Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;Lorg/mozilla/gecko/process/ServiceAllocator-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)V

    return-void
.end method

.method private synthetic lambda$onServiceConnected$0(Landroid/os/IBinder;)V
    .locals 1

    .line 85
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;->this$0:Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->-$$Nest$monBinderConnectedInternal(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;Landroid/os/IBinder;)V

    return-void
.end method

.method private synthetic lambda$onServiceDisconnected$1()V
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;->this$0:Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;

    invoke-static {v0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->-$$Nest$monBinderConnectionLostInternal(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)V

    return-void
.end method


# virtual methods
.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 83
    new-instance p1, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, p2}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;Landroid/os/IBinder;)V

    invoke-static {p1}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    .line 95
    new-instance p1, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;)V

    invoke-static {p1}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    return-void
.end method
