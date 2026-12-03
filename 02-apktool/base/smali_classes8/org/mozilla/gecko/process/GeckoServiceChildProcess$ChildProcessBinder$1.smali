.class Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;
.super Ljava/lang/Object;
.source "GeckoServiceChildProcess.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;->start(Lorg/mozilla/gecko/process/IProcessManager;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;[Landroid/os/ParcelFileDescriptor;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;

.field final synthetic val$args:[Ljava/lang/String;

.field final synthetic val$crashHandlerService:Ljava/lang/String;

.field final synthetic val$extras:Landroid/os/Bundle;

.field final synthetic val$fds:[I

.field final synthetic val$flags:I

.field final synthetic val$userSerialNumber:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->this$0:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;

    iput-object p2, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$crashHandlerService:Ljava/lang/String;

    iput-object p3, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$args:[Ljava/lang/String;

    iput-object p4, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$extras:Landroid/os/Bundle;

    iput p5, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$flags:I

    iput-object p6, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$userSerialNumber:Ljava/lang/String;

    iput-object p7, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$fds:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 119
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$crashHandlerService:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 123
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 127
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoAppShell;->setCrashHandlerService(Ljava/lang/Class;)V

    .line 128
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoAppShell;->ensureCrashHandling(Ljava/lang/Class;)Lorg/mozilla/geckoview/CrashHandler;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 130
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Couldn\'t find crash handler service "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$crashHandlerService:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ServiceChildProcess"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    :cond_0
    :goto_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread$InitInfo;->builder()Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$args:[Ljava/lang/String;

    .line 136
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->args([Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$extras:Landroid/os/Bundle;

    .line 137
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->extras(Landroid/os/Bundle;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$flags:I

    .line 138
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->flags(I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$userSerialNumber:Ljava/lang/String;

    .line 139
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->userSerialNumber(Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;->val$fds:[I

    .line 140
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->fds([I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->build()Lorg/mozilla/gecko/GeckoThread$InitInfo;

    move-result-object v0

    .line 143
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->init(Lorg/mozilla/gecko/GeckoThread$InitInfo;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 144
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->launch()Z

    :cond_1
    return-void
.end method
