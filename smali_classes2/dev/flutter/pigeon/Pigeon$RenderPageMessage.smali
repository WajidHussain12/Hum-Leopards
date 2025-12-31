.class public Ldev/flutter/pigeon/Pigeon$RenderPageMessage;
.super Ljava/lang/Object;
.source "Pigeon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flutter/pigeon/Pigeon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RenderPageMessage"
.end annotation


# instance fields
.field private backgroundColor:Ljava/lang/String;

.field private crop:Ljava/lang/Boolean;

.field private cropHeight:Ljava/lang/Long;

.field private cropWidth:Ljava/lang/Long;

.field private cropX:Ljava/lang/Long;

.field private cropY:Ljava/lang/Long;

.field private format:Ljava/lang/Long;

.field private height:Ljava/lang/Long;

.field private pageId:Ljava/lang/String;

.field private quality:Ljava/lang/Long;

.field private width:Ljava/lang/Long;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$RenderPageMessage;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ldev/flutter/pigeon/Pigeon$RenderPageMessage;"
        }
    .end annotation

    .line 376
    new-instance v0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;

    invoke-direct {v0}, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;-><init>()V

    const-string v1, "pageId"

    .line 377
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 378
    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->pageId:Ljava/lang/String;

    const-string v1, "width"

    .line 379
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_1

    .line 381
    :cond_0
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v3, v1

    goto :goto_0

    :cond_1
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :goto_0
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_1
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->width:Ljava/lang/Long;

    const-string v1, "height"

    .line 382
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    move-object v1, v2

    goto :goto_3

    .line 386
    :cond_2
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_3

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v3, v1

    goto :goto_2

    :cond_3
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :goto_2
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_3
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->height:Ljava/lang/Long;

    const-string v1, "format"

    .line 387
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_4

    move-object v1, v2

    goto :goto_5

    .line 391
    :cond_4
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_5

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v3, v1

    goto :goto_4

    :cond_5
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :goto_4
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_5
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->format:Ljava/lang/Long;

    const-string v1, "backgroundColor"

    .line 392
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 393
    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->backgroundColor:Ljava/lang/String;

    const-string v1, "crop"

    .line 394
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 395
    check-cast v1, Ljava/lang/Boolean;

    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->crop:Ljava/lang/Boolean;

    const-string v1, "cropX"

    .line 396
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_6

    move-object v1, v2

    goto :goto_7

    .line 398
    :cond_6
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_7

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v3, v1

    goto :goto_6

    :cond_7
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :goto_6
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_7
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropX:Ljava/lang/Long;

    const-string v1, "cropY"

    .line 399
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_8

    move-object v1, v2

    goto :goto_9

    .line 401
    :cond_8
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_9

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v3, v1

    goto :goto_8

    :cond_9
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :goto_8
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_9
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropY:Ljava/lang/Long;

    const-string v1, "cropHeight"

    .line 402
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_a

    move-object v1, v2

    goto :goto_b

    .line 406
    :cond_a
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_b

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v3, v1

    goto :goto_a

    :cond_b
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :goto_a
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_b
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropHeight:Ljava/lang/Long;

    const-string v1, "cropWidth"

    .line 407
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_c

    move-object v1, v2

    goto :goto_d

    .line 411
    :cond_c
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_d

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v3, v1

    goto :goto_c

    :cond_d
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :goto_c
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_d
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropWidth:Ljava/lang/Long;

    const-string v1, "quality"

    .line 412
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_e

    goto :goto_f

    .line 416
    :cond_e
    instance-of v1, p0, Ljava/lang/Integer;

    if-eqz v1, :cond_f

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    int-to-long v1, p0

    goto :goto_e

    :cond_f
    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    :goto_e
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    :goto_f
    iput-object v2, v0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->quality:Ljava/lang/Long;

    return-object v0
.end method


# virtual methods
.method public getBackgroundColor()Ljava/lang/String;
    .locals 1

    .line 292
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->backgroundColor:Ljava/lang/String;

    return-object v0
.end method

.method public getCrop()Ljava/lang/Boolean;
    .locals 1

    .line 302
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->crop:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getCropHeight()Ljava/lang/Long;
    .locals 1

    .line 332
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropHeight:Ljava/lang/Long;

    return-object v0
.end method

.method public getCropWidth()Ljava/lang/Long;
    .locals 1

    .line 342
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropWidth:Ljava/lang/Long;

    return-object v0
.end method

.method public getCropX()Ljava/lang/Long;
    .locals 1

    .line 312
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropX:Ljava/lang/Long;

    return-object v0
.end method

.method public getCropY()Ljava/lang/Long;
    .locals 1

    .line 322
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropY:Ljava/lang/Long;

    return-object v0
.end method

.method public getFormat()Ljava/lang/Long;
    .locals 1

    .line 282
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->format:Ljava/lang/Long;

    return-object v0
.end method

.method public getHeight()Ljava/lang/Long;
    .locals 1

    .line 272
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->height:Ljava/lang/Long;

    return-object v0
.end method

.method public getPageId()Ljava/lang/String;
    .locals 1

    .line 252
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->pageId:Ljava/lang/String;

    return-object v0
.end method

.method public getQuality()Ljava/lang/Long;
    .locals 1

    .line 352
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->quality:Ljava/lang/Long;

    return-object v0
.end method

.method public getWidth()Ljava/lang/Long;
    .locals 1

    .line 262
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->width:Ljava/lang/Long;

    return-object v0
.end method

.method public setBackgroundColor(Ljava/lang/String;)V
    .locals 0

    .line 296
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->backgroundColor:Ljava/lang/String;

    return-void
.end method

.method public setCrop(Ljava/lang/Boolean;)V
    .locals 0

    .line 306
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->crop:Ljava/lang/Boolean;

    return-void
.end method

.method public setCropHeight(Ljava/lang/Long;)V
    .locals 0

    .line 336
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropHeight:Ljava/lang/Long;

    return-void
.end method

.method public setCropWidth(Ljava/lang/Long;)V
    .locals 0

    .line 346
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropWidth:Ljava/lang/Long;

    return-void
.end method

.method public setCropX(Ljava/lang/Long;)V
    .locals 0

    .line 316
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropX:Ljava/lang/Long;

    return-void
.end method

.method public setCropY(Ljava/lang/Long;)V
    .locals 0

    .line 326
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropY:Ljava/lang/Long;

    return-void
.end method

.method public setFormat(Ljava/lang/Long;)V
    .locals 0

    .line 286
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->format:Ljava/lang/Long;

    return-void
.end method

.method public setHeight(Ljava/lang/Long;)V
    .locals 0

    .line 276
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->height:Ljava/lang/Long;

    return-void
.end method

.method public setPageId(Ljava/lang/String;)V
    .locals 0

    .line 256
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->pageId:Ljava/lang/String;

    return-void
.end method

.method public setQuality(Ljava/lang/Long;)V
    .locals 0

    .line 356
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->quality:Ljava/lang/Long;

    return-void
.end method

.method public setWidth(Ljava/lang/Long;)V
    .locals 0

    .line 266
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->width:Ljava/lang/Long;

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

    .line 360
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 361
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->pageId:Ljava/lang/String;

    const-string v2, "pageId"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 362
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->width:Ljava/lang/Long;

    const-string v2, "width"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->height:Ljava/lang/Long;

    const-string v2, "height"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->format:Ljava/lang/Long;

    const-string v2, "format"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->backgroundColor:Ljava/lang/String;

    const-string v2, "backgroundColor"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->crop:Ljava/lang/Boolean;

    const-string v2, "crop"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropX:Ljava/lang/Long;

    const-string v2, "cropX"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropY:Ljava/lang/Long;

    const-string v2, "cropY"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropHeight:Ljava/lang/Long;

    const-string v2, "cropHeight"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->cropWidth:Ljava/lang/Long;

    const-string v2, "cropWidth"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 371
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->quality:Ljava/lang/Long;

    const-string v2, "quality"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
