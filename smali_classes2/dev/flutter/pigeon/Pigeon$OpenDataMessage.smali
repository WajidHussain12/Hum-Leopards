.class public Ldev/flutter/pigeon/Pigeon$OpenDataMessage;
.super Ljava/lang/Object;
.source "Pigeon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flutter/pigeon/Pigeon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "OpenDataMessage"
.end annotation


# instance fields
.field private data:[B


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$OpenDataMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ldev/flutter/pigeon/Pigeon$OpenDataMessage;"
        }
    .end annotation

    .line 39
    new-instance v0, Ldev/flutter/pigeon/Pigeon$OpenDataMessage;

    invoke-direct {v0}, Ldev/flutter/pigeon/Pigeon$OpenDataMessage;-><init>()V

    const-string v1, "data"

    .line 40
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 41
    check-cast p0, [B

    iput-object p0, v0, Ldev/flutter/pigeon/Pigeon$OpenDataMessage;->data:[B

    return-object v0
.end method


# virtual methods
.method public getData()[B
    .locals 1

    .line 25
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$OpenDataMessage;->data:[B

    return-object v0
.end method

.method public setData([B)V
    .locals 0

    .line 29
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$OpenDataMessage;->data:[B

    return-void
.end method

.method toMap()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 34
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$OpenDataMessage;->data:[B

    const-string v2, "data"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
