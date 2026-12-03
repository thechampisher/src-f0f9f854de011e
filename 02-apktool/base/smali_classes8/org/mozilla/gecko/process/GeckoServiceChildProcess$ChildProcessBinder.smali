.class public Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;
.super Lorg/mozilla/gecko/process/IChildProcess$Stub;
.source "GeckoServiceChildProcess.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoServiceChildProcess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "ChildProcessBinder"
.end annotation


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 71
    invoke-direct {p0}, Lorg/mozilla/gecko/process/IChildProcess$Stub;-><init>()V

    return-void
.end method

.method private closeFds([Landroid/os/ParcelFileDescriptor;)V
    .locals 5

    .line 173
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 175
    :try_start_0
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 177
    const-string v3, "ServiceChildProcess"

    const-string v4, "Failed to close File Descriptors."

    invoke-static {v3, v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public crash()V
    .locals 0

    .line 154
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->crash()V

    return-void
.end method

.method public getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;
    .locals 2

    .line 159
    const-string v0, "ServiceChildProcess"

    const-string v1, "Invalid call to IChildProcess.getCompositorSurfaceManager for non-GPU process"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Invalid call to IChildProcess.getCompositorSurfaceManager for non-GPU process."

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public getPid()I
    .locals 1

    .line 74
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    return v0
.end method

.method public getSurfaceAllocator(I)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 1

    .line 167
    const-string p1, "ServiceChildProcess"

    const-string v0, "Invalid call to IChildProcess.getSurfaceAllocator for non-GPU process"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    new-instance p1, Ljava/lang/AssertionError;

    const-string v0, "Invalid call to IChildProcess.getSurfaceAllocator for non-GPU process."

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method

.method public start(Lorg/mozilla/gecko/process/IProcessManager;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;[Landroid/os/ParcelFileDescriptor;)I
    .locals 8

    move-object/from16 v0, p8

    const-string v1, "This process belongs to a different GeckoRuntime owner: "

    .line 88
    const-class v2, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;

    monitor-enter v2

    .line 89
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfgetsOwnerProcessId()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfgetsOwnerProcessId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 90
    const-string p1, "ServiceChildProcess"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfgetsOwnerProcessId()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " process: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;->closeFds([Landroid/os/ParcelFileDescriptor;)V

    const/4 p1, 0x2

    .line 99
    monitor-exit v2

    return p1

    .line 101
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfgetsProcessManager()Lorg/mozilla/gecko/process/IProcessManager;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 102
    const-string p1, "ServiceChildProcess"

    const-string p2, "Child process already started"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;->closeFds([Landroid/os/ParcelFileDescriptor;)V

    const/4 p1, 0x1

    .line 104
    monitor-exit v2

    return p1

    .line 106
    :cond_1
    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfputsProcessManager(Lorg/mozilla/gecko/process/IProcessManager;)V

    .line 107
    invoke-static {p2}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfputsOwnerProcessId(Ljava/lang/String;)V

    .line 108
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 110
    array-length p1, v0

    new-array v7, p1, [I

    const/4 p1, 0x0

    move p2, p1

    .line 111
    :goto_0
    array-length v1, v0

    if-ge p2, v1, :cond_2

    .line 112
    aget-object v1, v0, p2

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v1

    aput v1, v7, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 115
    :cond_2
    new-instance v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;

    move-object v1, p0

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move-object v6, p6

    move-object v2, p7

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;-><init>(Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;[I)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 148
    sget-object p2, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->STARTED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    invoke-static {p2}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfputsState(Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;)V

    return p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 108
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
