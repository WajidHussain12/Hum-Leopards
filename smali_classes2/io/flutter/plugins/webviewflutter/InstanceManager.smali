.class public Lio/flutter/plugins/webviewflutter/InstanceManager;
.super Ljava/lang/Object;
.source "InstanceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/webviewflutter/InstanceManager$FinalizationListener;
    }
.end annotation


# static fields
.field private static final CLEAR_FINALIZED_WEAK_REFERENCES_INTERVAL:J = 0x7530L

.field private static final MIN_HOST_CREATED_IDENTIFIER:J = 0x10000L


# instance fields
.field private final finalizationListener:Lio/flutter/plugins/webviewflutter/InstanceManager$FinalizationListener;

.field private final handler:Landroid/os/Handler;

.field private final identifiers:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private isClosed:Z

.field private nextIdentifier:J

.field private final referenceQueue:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final strongInstances:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final weakInstances:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private final weakReferencesToIdentifiers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$nCh9yewJlZAgsWRZ9JbNoNXCsi8(Lio/flutter/plugins/webviewflutter/InstanceManager;)V
    .locals 0

    invoke-direct {p0}, Lio/flutter/plugins/webviewflutter/InstanceManager;->releaseAllFinalizedInstances()V

    return-void
.end method

.method private constructor <init>(Lio/flutter/plugins/webviewflutter/InstanceManager$FinalizationListener;)V
    .locals 3

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->identifiers:Ljava/util/WeakHashMap;

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->weakInstances:Ljava/util/HashMap;

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->strongInstances:Ljava/util/HashMap;

    .line 48
    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->referenceQueue:Ljava/lang/ref/ReferenceQueue;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->weakReferencesToIdentifiers:Ljava/util/HashMap;

    .line 51
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->handler:Landroid/os/Handler;

    const-wide/32 v1, 0x10000

    .line 55
    iput-wide v1, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->nextIdentifier:J

    const/4 v1, 0x0

    .line 56
    iput-boolean v1, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->isClosed:Z

    .line 71
    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->finalizationListener:Lio/flutter/plugins/webviewflutter/InstanceManager$FinalizationListener;

    .line 72
    new-instance p1, Lio/flutter/plugins/webviewflutter/InstanceManager$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lio/flutter/plugins/webviewflutter/InstanceManager$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/webviewflutter/InstanceManager;)V

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private addInstance(Ljava/lang/Object;J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_0

    .line 196
    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->referenceQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0, p1, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    .line 197
    iget-object v1, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->identifiers:Ljava/util/WeakHashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    iget-object v1, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->weakInstances:Ljava/util/HashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    iget-object v1, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->weakReferencesToIdentifiers:Ljava/util/HashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->strongInstances:Ljava/util/HashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 194
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Identifier must be >= 0."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private assertManagerIsNotClosed()V
    .locals 2

    .line 204
    iget-boolean v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->isClosed:Z

    if-nez v0, :cond_0

    return-void

    .line 205
    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Manager has already been closed."

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public static open(Lio/flutter/plugins/webviewflutter/InstanceManager$FinalizationListener;)Lio/flutter/plugins/webviewflutter/InstanceManager;
    .locals 1

    .line 67
    new-instance v0, Lio/flutter/plugins/webviewflutter/InstanceManager;

    invoke-direct {v0, p0}, Lio/flutter/plugins/webviewflutter/InstanceManager;-><init>(Lio/flutter/plugins/webviewflutter/InstanceManager$FinalizationListener;)V

    return-object v0
.end method

.method private releaseAllFinalizedInstances()V
    .locals 4

    .line 180
    :cond_0
    :goto_0
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->referenceQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    .line 181
    iget-object v1, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->weakReferencesToIdentifiers:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_0

    .line 183
    iget-object v1, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->weakInstances:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    iget-object v1, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->strongInstances:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    iget-object v1, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->finalizationListener:Lio/flutter/plugins/webviewflutter/InstanceManager$FinalizationListener;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {v1, v2, v3}, Lio/flutter/plugins/webviewflutter/InstanceManager$FinalizationListener;->onFinalize(J)V

    goto :goto_0

    .line 188
    :cond_1
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->handler:Landroid/os/Handler;

    new-instance v1, Lio/flutter/plugins/webviewflutter/InstanceManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lio/flutter/plugins/webviewflutter/InstanceManager$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/webviewflutter/InstanceManager;)V

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public addDartCreatedInstance(Ljava/lang/Object;J)V
    .locals 0

    .line 121
    invoke-direct {p0}, Lio/flutter/plugins/webviewflutter/InstanceManager;->assertManagerIsNotClosed()V

    .line 122
    invoke-direct {p0, p1, p2, p3}, Lio/flutter/plugins/webviewflutter/InstanceManager;->addInstance(Ljava/lang/Object;J)V

    return-void
.end method

.method public addHostCreatedInstance(Ljava/lang/Object;)J
    .locals 4

    .line 132
    invoke-direct {p0}, Lio/flutter/plugins/webviewflutter/InstanceManager;->assertManagerIsNotClosed()V

    .line 133
    iget-wide v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->nextIdentifier:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->nextIdentifier:J

    .line 134
    invoke-direct {p0, p1, v0, v1}, Lio/flutter/plugins/webviewflutter/InstanceManager;->addInstance(Ljava/lang/Object;J)V

    return-wide v0
.end method

.method public close()V
    .locals 2

    .line 174
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->handler:Landroid/os/Handler;

    new-instance v1, Lio/flutter/plugins/webviewflutter/InstanceManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lio/flutter/plugins/webviewflutter/InstanceManager$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/webviewflutter/InstanceManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    .line 175
    iput-boolean v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->isClosed:Z

    return-void
.end method

.method public containsInstance(Ljava/lang/Object;)Z
    .locals 1

    .line 163
    invoke-direct {p0}, Lio/flutter/plugins/webviewflutter/InstanceManager;->assertManagerIsNotClosed()V

    .line 164
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->identifiers:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getIdentifierForStrongReference(Ljava/lang/Object;)Ljava/lang/Long;
    .locals 2

    .line 102
    invoke-direct {p0}, Lio/flutter/plugins/webviewflutter/InstanceManager;->assertManagerIsNotClosed()V

    .line 103
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->identifiers:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_0

    .line 105
    iget-object v1, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->strongInstances:Ljava/util/HashMap;

    invoke-virtual {v1, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method public getInstance(J)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(J)TT;"
        }
    .end annotation

    .line 148
    invoke-direct {p0}, Lio/flutter/plugins/webviewflutter/InstanceManager;->assertManagerIsNotClosed()V

    .line 149
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->weakInstances:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 151
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 153
    :cond_0
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->strongInstances:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public remove(J)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(J)TT;"
        }
    .end annotation

    .line 86
    invoke-direct {p0}, Lio/flutter/plugins/webviewflutter/InstanceManager;->assertManagerIsNotClosed()V

    .line 87
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/InstanceManager;->strongInstances:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
