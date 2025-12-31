.class public Ldev/flutter/pigeon/Pigeon$GetPageReply;
.super Ljava/lang/Object;
.source "Pigeon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flutter/pigeon/Pigeon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GetPageReply"
.end annotation


# instance fields
.field private height:Ljava/lang/Double;

.field private id:Ljava/lang/String;

.field private width:Ljava/lang/Double;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$GetPageReply;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ldev/flutter/pigeon/Pigeon$GetPageReply;"
        }
    .end annotation

    .line 236
    new-instance v0, Ldev/flutter/pigeon/Pigeon$GetPageReply;

    invoke-direct {v0}, Ldev/flutter/pigeon/Pigeon$GetPageReply;-><init>()V

    const-string v1, "id"

    .line 237
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 238
    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$GetPageReply;->id:Ljava/lang/String;

    const-string v1, "width"

    .line 239
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 240
    check-cast v1, Ljava/lang/Double;

    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$GetPageReply;->width:Ljava/lang/Double;

    const-string v1, "height"

    .line 241
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 242
    check-cast p0, Ljava/lang/Double;

    iput-object p0, v0, Ldev/flutter/pigeon/Pigeon$GetPageReply;->height:Ljava/lang/Double;

    return-object v0
.end method


# virtual methods
.method public getHeight()Ljava/lang/Double;
    .locals 1

    .line 220
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$GetPageReply;->height:Ljava/lang/Double;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 200
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$GetPageReply;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getWidth()Ljava/lang/Double;
    .locals 1

    .line 210
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$GetPageReply;->width:Ljava/lang/Double;

    return-object v0
.end method

.method public setHeight(Ljava/lang/Double;)V
    .locals 0

    .line 224
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$GetPageReply;->height:Ljava/lang/Double;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 204
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$GetPageReply;->id:Ljava/lang/String;

    return-void
.end method

.method public setWidth(Ljava/lang/Double;)V
    .locals 0

    .line 214
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$GetPageReply;->width:Ljava/lang/Double;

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

    .line 228
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 229
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$GetPageReply;->id:Ljava/lang/String;

    const-string v2, "id"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$GetPageReply;->width:Ljava/lang/Double;

    const-string v2, "width"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$GetPageReply;->height:Ljava/lang/Double;

    const-string v2, "height"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
