.class public Ldev/flutter/pigeon/Pigeon$GetPageMessage;
.super Ljava/lang/Object;
.source "Pigeon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flutter/pigeon/Pigeon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GetPageMessage"
.end annotation


# instance fields
.field private autoCloseAndroid:Ljava/lang/Boolean;

.field private documentId:Ljava/lang/String;

.field private pageNumber:Ljava/lang/Long;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$GetPageMessage;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ldev/flutter/pigeon/Pigeon$GetPageMessage;"
        }
    .end annotation

    .line 181
    new-instance v0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;

    invoke-direct {v0}, Ldev/flutter/pigeon/Pigeon$GetPageMessage;-><init>()V

    const-string v1, "documentId"

    .line 182
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 183
    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->documentId:Ljava/lang/String;

    const-string v1, "pageNumber"

    .line 184
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    .line 188
    :cond_0
    instance-of v2, v1, Ljava/lang/Integer;

    if-eqz v2, :cond_1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v1, v1

    goto :goto_0

    :cond_1
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    :goto_0
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_1
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->pageNumber:Ljava/lang/Long;

    const-string v1, "autoCloseAndroid"

    .line 189
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 190
    check-cast p0, Ljava/lang/Boolean;

    iput-object p0, v0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->autoCloseAndroid:Ljava/lang/Boolean;

    return-object v0
.end method


# virtual methods
.method public getAutoCloseAndroid()Ljava/lang/Boolean;
    .locals 1

    .line 165
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->autoCloseAndroid:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getDocumentId()Ljava/lang/String;
    .locals 1

    .line 145
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->documentId:Ljava/lang/String;

    return-object v0
.end method

.method public getPageNumber()Ljava/lang/Long;
    .locals 1

    .line 155
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->pageNumber:Ljava/lang/Long;

    return-object v0
.end method

.method public setAutoCloseAndroid(Ljava/lang/Boolean;)V
    .locals 0

    .line 169
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->autoCloseAndroid:Ljava/lang/Boolean;

    return-void
.end method

.method public setDocumentId(Ljava/lang/String;)V
    .locals 0

    .line 149
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->documentId:Ljava/lang/String;

    return-void
.end method

.method public setPageNumber(Ljava/lang/Long;)V
    .locals 0

    .line 159
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->pageNumber:Ljava/lang/Long;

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

    .line 173
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 174
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->documentId:Ljava/lang/String;

    const-string v2, "documentId"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->pageNumber:Ljava/lang/Long;

    const-string v2, "pageNumber"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->autoCloseAndroid:Ljava/lang/Boolean;

    const-string v2, "autoCloseAndroid"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
