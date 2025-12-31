.class public Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;
.super Ljava/lang/Object;
.source "Pigeon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flutter/pigeon/Pigeon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UpdateTextureMessage"
.end annotation


# instance fields
.field private allowAntiAliasing:Ljava/lang/Boolean;

.field private backgroundColor:Ljava/lang/String;

.field private destinationX:Ljava/lang/Long;

.field private destinationY:Ljava/lang/Long;

.field private documentId:Ljava/lang/String;

.field private fullHeight:Ljava/lang/Double;

.field private fullWidth:Ljava/lang/Double;

.field private height:Ljava/lang/Long;

.field private pageId:Ljava/lang/String;

.field private pageNumber:Ljava/lang/Long;

.field private sourceX:Ljava/lang/Long;

.field private sourceY:Ljava/lang/Long;

.field private textureHeight:Ljava/lang/Long;

.field private textureId:Ljava/lang/Long;

.field private textureWidth:Ljava/lang/Long;

.field private width:Ljava/lang/Long;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 517
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;"
        }
    .end annotation

    .line 700
    new-instance v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;

    invoke-direct {v0}, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;-><init>()V

    const-string v1, "documentId"

    .line 701
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 702
    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->documentId:Ljava/lang/String;

    const-string v1, "pageNumber"

    .line 703
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_1

    .line 707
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
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->pageNumber:Ljava/lang/Long;

    const-string v1, "pageId"

    .line 708
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 709
    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->pageId:Ljava/lang/String;

    const-string v1, "textureId"

    .line 710
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    move-object v1, v2

    goto :goto_3

    .line 714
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
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->textureId:Ljava/lang/Long;

    const-string v1, "width"

    .line 715
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_4

    move-object v1, v2

    goto :goto_5

    .line 717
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
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->width:Ljava/lang/Long;

    const-string v1, "height"

    .line 718
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_6

    move-object v1, v2

    goto :goto_7

    .line 722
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
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->height:Ljava/lang/Long;

    const-string v1, "backgroundColor"

    .line 723
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 724
    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->backgroundColor:Ljava/lang/String;

    const-string v1, "sourceX"

    .line 725
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_8

    move-object v1, v2

    goto :goto_9

    .line 729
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
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->sourceX:Ljava/lang/Long;

    const-string v1, "sourceY"

    .line 730
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_a

    move-object v1, v2

    goto :goto_b

    .line 734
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
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->sourceY:Ljava/lang/Long;

    const-string v1, "destinationX"

    .line 735
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_c

    move-object v1, v2

    goto :goto_d

    .line 739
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
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->destinationX:Ljava/lang/Long;

    const-string v1, "destinationY"

    .line 740
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_e

    move-object v1, v2

    goto :goto_f

    .line 744
    :cond_e
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_f

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v3, v1

    goto :goto_e

    :cond_f
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :goto_e
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_f
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->destinationY:Ljava/lang/Long;

    const-string v1, "fullWidth"

    .line 745
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 746
    check-cast v1, Ljava/lang/Double;

    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->fullWidth:Ljava/lang/Double;

    const-string v1, "fullHeight"

    .line 747
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 748
    check-cast v1, Ljava/lang/Double;

    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->fullHeight:Ljava/lang/Double;

    const-string v1, "textureWidth"

    .line 749
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_10

    move-object v1, v2

    goto :goto_11

    .line 753
    :cond_10
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_11

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v3, v1

    goto :goto_10

    :cond_11
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :goto_10
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_11
    iput-object v1, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->textureWidth:Ljava/lang/Long;

    const-string v1, "textureHeight"

    .line 754
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_12

    goto :goto_13

    .line 758
    :cond_12
    instance-of v2, v1, Ljava/lang/Integer;

    if-eqz v2, :cond_13

    .line 759
    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v1, v1

    goto :goto_12

    .line 760
    :cond_13
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 758
    :goto_12
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    :goto_13
    iput-object v2, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->textureHeight:Ljava/lang/Long;

    const-string v1, "allowAntiAliasing"

    .line 761
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 762
    check-cast p0, Ljava/lang/Boolean;

    iput-object p0, v0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->allowAntiAliasing:Ljava/lang/Boolean;

    return-object v0
.end method


# virtual methods
.method public getAllowAntiAliasing()Ljava/lang/Boolean;
    .locals 1

    .line 671
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->allowAntiAliasing:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getBackgroundColor()Ljava/lang/String;
    .locals 1

    .line 581
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->backgroundColor:Ljava/lang/String;

    return-object v0
.end method

.method public getDestinationX()Ljava/lang/Long;
    .locals 1

    .line 611
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->destinationX:Ljava/lang/Long;

    return-object v0
.end method

.method public getDestinationY()Ljava/lang/Long;
    .locals 1

    .line 621
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->destinationY:Ljava/lang/Long;

    return-object v0
.end method

.method public getDocumentId()Ljava/lang/String;
    .locals 1

    .line 521
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->documentId:Ljava/lang/String;

    return-object v0
.end method

.method public getFullHeight()Ljava/lang/Double;
    .locals 1

    .line 641
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->fullHeight:Ljava/lang/Double;

    return-object v0
.end method

.method public getFullWidth()Ljava/lang/Double;
    .locals 1

    .line 631
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->fullWidth:Ljava/lang/Double;

    return-object v0
.end method

.method public getHeight()Ljava/lang/Long;
    .locals 1

    .line 571
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->height:Ljava/lang/Long;

    return-object v0
.end method

.method public getPageId()Ljava/lang/String;
    .locals 1

    .line 541
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->pageId:Ljava/lang/String;

    return-object v0
.end method

.method public getPageNumber()Ljava/lang/Long;
    .locals 1

    .line 531
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->pageNumber:Ljava/lang/Long;

    return-object v0
.end method

.method public getSourceX()Ljava/lang/Long;
    .locals 1

    .line 591
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->sourceX:Ljava/lang/Long;

    return-object v0
.end method

.method public getSourceY()Ljava/lang/Long;
    .locals 1

    .line 601
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->sourceY:Ljava/lang/Long;

    return-object v0
.end method

.method public getTextureHeight()Ljava/lang/Long;
    .locals 1

    .line 661
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->textureHeight:Ljava/lang/Long;

    return-object v0
.end method

.method public getTextureId()Ljava/lang/Long;
    .locals 1

    .line 551
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->textureId:Ljava/lang/Long;

    return-object v0
.end method

.method public getTextureWidth()Ljava/lang/Long;
    .locals 1

    .line 651
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->textureWidth:Ljava/lang/Long;

    return-object v0
.end method

.method public getWidth()Ljava/lang/Long;
    .locals 1

    .line 561
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->width:Ljava/lang/Long;

    return-object v0
.end method

.method public setAllowAntiAliasing(Ljava/lang/Boolean;)V
    .locals 0

    .line 675
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->allowAntiAliasing:Ljava/lang/Boolean;

    return-void
.end method

.method public setBackgroundColor(Ljava/lang/String;)V
    .locals 0

    .line 585
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->backgroundColor:Ljava/lang/String;

    return-void
.end method

.method public setDestinationX(Ljava/lang/Long;)V
    .locals 0

    .line 615
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->destinationX:Ljava/lang/Long;

    return-void
.end method

.method public setDestinationY(Ljava/lang/Long;)V
    .locals 0

    .line 625
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->destinationY:Ljava/lang/Long;

    return-void
.end method

.method public setDocumentId(Ljava/lang/String;)V
    .locals 0

    .line 525
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->documentId:Ljava/lang/String;

    return-void
.end method

.method public setFullHeight(Ljava/lang/Double;)V
    .locals 0

    .line 645
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->fullHeight:Ljava/lang/Double;

    return-void
.end method

.method public setFullWidth(Ljava/lang/Double;)V
    .locals 0

    .line 635
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->fullWidth:Ljava/lang/Double;

    return-void
.end method

.method public setHeight(Ljava/lang/Long;)V
    .locals 0

    .line 575
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->height:Ljava/lang/Long;

    return-void
.end method

.method public setPageId(Ljava/lang/String;)V
    .locals 0

    .line 545
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->pageId:Ljava/lang/String;

    return-void
.end method

.method public setPageNumber(Ljava/lang/Long;)V
    .locals 0

    .line 535
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->pageNumber:Ljava/lang/Long;

    return-void
.end method

.method public setSourceX(Ljava/lang/Long;)V
    .locals 0

    .line 595
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->sourceX:Ljava/lang/Long;

    return-void
.end method

.method public setSourceY(Ljava/lang/Long;)V
    .locals 0

    .line 605
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->sourceY:Ljava/lang/Long;

    return-void
.end method

.method public setTextureHeight(Ljava/lang/Long;)V
    .locals 0

    .line 665
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->textureHeight:Ljava/lang/Long;

    return-void
.end method

.method public setTextureId(Ljava/lang/Long;)V
    .locals 0

    .line 555
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->textureId:Ljava/lang/Long;

    return-void
.end method

.method public setTextureWidth(Ljava/lang/Long;)V
    .locals 0

    .line 655
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->textureWidth:Ljava/lang/Long;

    return-void
.end method

.method public setWidth(Ljava/lang/Long;)V
    .locals 0

    .line 565
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->width:Ljava/lang/Long;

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

    .line 679
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 680
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->documentId:Ljava/lang/String;

    const-string v2, "documentId"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 681
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->pageNumber:Ljava/lang/Long;

    const-string v2, "pageNumber"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 682
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->pageId:Ljava/lang/String;

    const-string v2, "pageId"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 683
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->textureId:Ljava/lang/Long;

    const-string v2, "textureId"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 684
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->width:Ljava/lang/Long;

    const-string v2, "width"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 685
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->height:Ljava/lang/Long;

    const-string v2, "height"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 686
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->backgroundColor:Ljava/lang/String;

    const-string v2, "backgroundColor"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 687
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->sourceX:Ljava/lang/Long;

    const-string v2, "sourceX"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 688
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->sourceY:Ljava/lang/Long;

    const-string v2, "sourceY"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 689
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->destinationX:Ljava/lang/Long;

    const-string v2, "destinationX"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 690
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->destinationY:Ljava/lang/Long;

    const-string v2, "destinationY"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 691
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->fullWidth:Ljava/lang/Double;

    const-string v2, "fullWidth"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 692
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->fullHeight:Ljava/lang/Double;

    const-string v2, "fullHeight"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 693
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->textureWidth:Ljava/lang/Long;

    const-string v2, "textureWidth"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 694
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->textureHeight:Ljava/lang/Long;

    const-string v2, "textureHeight"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 695
    iget-object v1, p0, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->allowAntiAliasing:Ljava/lang/Boolean;

    const-string v2, "allowAntiAliasing"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
