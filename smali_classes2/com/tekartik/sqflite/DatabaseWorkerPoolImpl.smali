.class Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;
.super Ljava/lang/Object;
.source "DatabaseWorkerPool.java"

# interfaces
.implements Lcom/tekartik/sqflite/DatabaseWorkerPool;


# instance fields
.field private final busyWorkers:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/tekartik/sqflite/DatabaseWorker;",
            ">;"
        }
    .end annotation
.end field

.field private final idleWorkers:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/tekartik/sqflite/DatabaseWorker;",
            ">;"
        }
    .end annotation
.end field

.field final name:Ljava/lang/String;

.field final numberOfWorkers:I

.field final priority:I

.field private final waitingList:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/tekartik/sqflite/DatabaseTask;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;II)V
    .locals 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->waitingList:Ljava/util/LinkedList;

    .line 77
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->idleWorkers:Ljava/util/LinkedList;

    .line 78
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->busyWorkers:Ljava/util/LinkedList;

    .line 81
    iput-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->name:Ljava/lang/String;

    .line 82
    iput p2, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->numberOfWorkers:I

    .line 83
    iput p3, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->priority:I

    return-void
.end method

.method private declared-synchronized findTasksForIdleWorker(Lcom/tekartik/sqflite/DatabaseWorker;)V
    .locals 2

    monitor-enter p0

    .line 147
    :try_start_0
    iget-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->waitingList:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    .line 150
    :cond_0
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 151
    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tekartik/sqflite/DatabaseTask;

    invoke-virtual {p1, v1}, Lcom/tekartik/sqflite/DatabaseWorker;->accept(Lcom/tekartik/sqflite/DatabaseTask;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 152
    invoke-interface {v0}, Ljava/util/ListIterator;->remove()V

    .line 158
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 159
    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tekartik/sqflite/DatabaseTask;

    invoke-virtual {p1, v1}, Lcom/tekartik/sqflite/DatabaseWorker;->accept(Lcom/tekartik/sqflite/DatabaseTask;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 160
    invoke-interface {v0}, Ljava/util/ListIterator;->remove()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 165
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onWorkerIdle(Lcom/tekartik/sqflite/DatabaseWorker;)V
    .locals 1

    monitor-enter p0

    .line 139
    :try_start_0
    invoke-direct {p0, p1}, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->findTasksForIdleWorker(Lcom/tekartik/sqflite/DatabaseWorker;)V

    .line 140
    invoke-virtual {p1}, Lcom/tekartik/sqflite/DatabaseWorker;->isIdle()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->busyWorkers:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 142
    iget-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->idleWorkers:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public synthetic lambda$start$0$com-tekartik-sqflite-DatabaseWorkerPoolImpl(Lcom/tekartik/sqflite/DatabaseWorker;)V
    .locals 0

    .line 92
    invoke-direct {p0, p1}, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->onWorkerIdle(Lcom/tekartik/sqflite/DatabaseWorker;)V

    return-void
.end method

.method public declared-synchronized post(Lcom/tekartik/sqflite/Database;Ljava/lang/Runnable;)V
    .locals 1

    monitor-enter p0

    .line 110
    :try_start_0
    new-instance v0, Lcom/tekartik/sqflite/DatabaseTask;

    invoke-direct {v0, p1, p2}, Lcom/tekartik/sqflite/DatabaseTask;-><init>(Lcom/tekartik/sqflite/Database;Ljava/lang/Runnable;)V

    .line 116
    iget-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->waitingList:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 117
    iget-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->busyWorkers:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/tekartik/sqflite/DatabaseWorker;

    .line 118
    invoke-virtual {p2, v0}, Lcom/tekartik/sqflite/DatabaseWorker;->accept(Lcom/tekartik/sqflite/DatabaseTask;)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p2, :cond_0

    .line 119
    monitor-exit p0

    return-void

    .line 125
    :cond_1
    :try_start_1
    iget-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->waitingList:Ljava/util/LinkedList;

    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 128
    iget-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->idleWorkers:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/tekartik/sqflite/DatabaseWorker;

    .line 129
    invoke-direct {p0, p2}, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->findTasksForIdleWorker(Lcom/tekartik/sqflite/DatabaseWorker;)V

    .line 130
    invoke-virtual {p2}, Lcom/tekartik/sqflite/DatabaseWorker;->isBusy()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 131
    iget-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->busyWorkers:Ljava/util/LinkedList;

    invoke-virtual {p1, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 132
    iget-object p1, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->idleWorkers:Ljava/util/LinkedList;

    invoke-virtual {p1, p2}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 133
    monitor-exit p0

    return-void

    .line 136
    :cond_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized quit()V
    .locals 2

    monitor-enter p0

    .line 100
    :try_start_0
    iget-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->idleWorkers:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tekartik/sqflite/DatabaseWorker;

    .line 101
    invoke-virtual {v1}, Lcom/tekartik/sqflite/DatabaseWorker;->quit()V

    goto :goto_0

    .line 103
    :cond_0
    iget-object v0, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->busyWorkers:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tekartik/sqflite/DatabaseWorker;

    .line 104
    invoke-virtual {v1}, Lcom/tekartik/sqflite/DatabaseWorker;->quit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 106
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized start()V
    .locals 4

    monitor-enter p0

    const/4 v0, 0x0

    .line 88
    :goto_0
    :try_start_0
    iget v1, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->numberOfWorkers:I

    if-ge v0, v1, :cond_0

    .line 89
    new-instance v1, Lcom/tekartik/sqflite/DatabaseWorker;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->priority:I

    invoke-direct {v1, v2, v3}, Lcom/tekartik/sqflite/DatabaseWorker;-><init>(Ljava/lang/String;I)V

    .line 90
    new-instance v2, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl$$ExternalSyntheticLambda0;-><init>(Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;Lcom/tekartik/sqflite/DatabaseWorker;)V

    invoke-virtual {v1, v2}, Lcom/tekartik/sqflite/DatabaseWorker;->start(Ljava/lang/Runnable;)V

    .line 94
    iget-object v2, p0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;->idleWorkers:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 96
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
