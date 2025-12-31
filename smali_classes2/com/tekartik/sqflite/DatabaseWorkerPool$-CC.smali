.class public final synthetic Lcom/tekartik/sqflite/DatabaseWorkerPool$-CC;
.super Ljava/lang/Object;
.source "DatabaseWorkerPool.java"


# direct methods
.method public static create(Ljava/lang/String;II)Lcom/tekartik/sqflite/DatabaseWorkerPool;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 29
    new-instance p1, Lcom/tekartik/sqflite/SingleDatabaseWorkerPoolImpl;

    invoke-direct {p1, p0, p2}, Lcom/tekartik/sqflite/SingleDatabaseWorkerPoolImpl;-><init>(Ljava/lang/String;I)V

    return-object p1

    .line 31
    :cond_0
    new-instance v0, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;

    invoke-direct {v0, p0, p1, p2}, Lcom/tekartik/sqflite/DatabaseWorkerPoolImpl;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method
