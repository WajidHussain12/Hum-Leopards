.class final Lcom/tekartik/sqflite/DatabaseWorker;
.super Ljava/lang/Object;
.source "DatabaseWorker.java"


# instance fields
.field private database:Lcom/tekartik/sqflite/Database;

.field private handler:Landroid/os/Handler;

.field private handlerThread:Landroid/os/HandlerThread;

.field private final name:Ljava/lang/String;

.field private numberOfRunningTask:I

.field private onIdle:Ljava/lang/Runnable;

.field private final priority:I

.field private transactionAllowList:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->transactionAllowList:Ljava/util/HashSet;

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->numberOfRunningTask:I

    .line 35
    iput-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorker;->name:Ljava/lang/String;

    .line 36
    iput p2, p0, Lcom/tekartik/sqflite/DatabaseWorker;->priority:I

    return-void
.end method

.method private postTask(Lcom/tekartik/sqflite/DatabaseTask;)V
    .locals 2

    .line 75
    monitor-enter p0

    .line 76
    :try_start_0
    iget-object v0, p1, Lcom/tekartik/sqflite/DatabaseTask;->database:Lcom/tekartik/sqflite/Database;

    iput-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->database:Lcom/tekartik/sqflite/Database;

    .line 77
    iget v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->numberOfRunningTask:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->numberOfRunningTask:I

    .line 78
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 79
    iget-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/tekartik/sqflite/DatabaseWorker$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/tekartik/sqflite/DatabaseWorker$$ExternalSyntheticLambda0;-><init>(Lcom/tekartik/sqflite/DatabaseWorker;Lcom/tekartik/sqflite/DatabaseTask;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_0
    move-exception p1

    .line 78
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method


# virtual methods
.method declared-synchronized accept(Lcom/tekartik/sqflite/DatabaseTask;)Z
    .locals 2

    monitor-enter p0

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->transactionAllowList:Ljava/util/HashSet;

    invoke-virtual {p1, v0}, Lcom/tekartik/sqflite/DatabaseTask;->isExcludedFrom(Ljava/util/HashSet;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 65
    monitor-exit p0

    return v1

    .line 67
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lcom/tekartik/sqflite/DatabaseWorker;->isIdle()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->database:Lcom/tekartik/sqflite/Database;

    invoke-virtual {p1, v0}, Lcom/tekartik/sqflite/DatabaseTask;->isMatchedWith(Lcom/tekartik/sqflite/Database;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 71
    :cond_1
    monitor-exit p0

    return v1

    .line 68
    :cond_2
    :goto_0
    :try_start_2
    invoke-direct {p0, p1}, Lcom/tekartik/sqflite/DatabaseWorker;->postTask(Lcom/tekartik/sqflite/DatabaseTask;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 p1, 0x1

    .line 69
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized isBusy()Z
    .locals 1

    monitor-enter p0

    .line 59
    :try_start_0
    iget v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->numberOfRunningTask:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized isIdle()Z
    .locals 1

    monitor-enter p0

    .line 55
    :try_start_0
    iget v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->numberOfRunningTask:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public synthetic lambda$postTask$0$com-tekartik-sqflite-DatabaseWorker(Lcom/tekartik/sqflite/DatabaseTask;)V
    .locals 1

    .line 81
    iget-object p1, p1, Lcom/tekartik/sqflite/DatabaseTask;->runnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 82
    monitor-enter p0

    .line 83
    :try_start_0
    iget p1, p0, Lcom/tekartik/sqflite/DatabaseWorker;->numberOfRunningTask:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/tekartik/sqflite/DatabaseWorker;->numberOfRunningTask:I

    .line 84
    iget-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorker;->database:Lcom/tekartik/sqflite/Database;

    if-eqz p1, :cond_1

    .line 85
    invoke-virtual {p1}, Lcom/tekartik/sqflite/Database;->isInTransaction()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 86
    iget-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorker;->transactionAllowList:Ljava/util/HashSet;

    iget-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->database:Lcom/tekartik/sqflite/Database;

    iget v0, v0, Lcom/tekartik/sqflite/Database;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 88
    :cond_0
    iget-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorker;->transactionAllowList:Ljava/util/HashSet;

    iget-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->database:Lcom/tekartik/sqflite/Database;

    iget v0, v0, Lcom/tekartik/sqflite/Database;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 91
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/tekartik/sqflite/DatabaseWorker;->isIdle()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    .line 92
    iput-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorker;->database:Lcom/tekartik/sqflite/Database;

    .line 94
    :cond_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 95
    invoke-virtual {p0}, Lcom/tekartik/sqflite/DatabaseWorker;->isIdle()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 96
    iget-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorker;->onIdle:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    .line 94
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method declared-synchronized quit()V
    .locals 1

    monitor-enter p0

    .line 47
    :try_start_0
    iget-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->handlerThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    const/4 v0, 0x0

    .line 49
    iput-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->handlerThread:Landroid/os/HandlerThread;

    .line 50
    iput-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->handler:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized start(Ljava/lang/Runnable;)V
    .locals 3

    monitor-enter p0

    .line 40
    :try_start_0
    new-instance v0, Landroid/os/HandlerThread;

    iget-object v1, p0, Lcom/tekartik/sqflite/DatabaseWorker;->name:Ljava/lang/String;

    iget v2, p0, Lcom/tekartik/sqflite/DatabaseWorker;->priority:I

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->handlerThread:Landroid/os/HandlerThread;

    .line 41
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 42
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/tekartik/sqflite/DatabaseWorker;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorker;->handler:Landroid/os/Handler;

    .line 43
    iput-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorker;->onIdle:Ljava/lang/Runnable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
