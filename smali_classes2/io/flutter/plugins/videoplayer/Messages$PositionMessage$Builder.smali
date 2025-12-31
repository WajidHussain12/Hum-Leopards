.class public Lio/flutter/plugins/videoplayer/Messages$PositionMessage$Builder;
.super Ljava/lang/Object;
.source "Messages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/videoplayer/Messages$PositionMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private position:Ljava/lang/Long;

.field private textureId:Ljava/lang/Long;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 333
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lio/flutter/plugins/videoplayer/Messages$PositionMessage;
    .locals 2

    .line 349
    new-instance v0, Lio/flutter/plugins/videoplayer/Messages$PositionMessage;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/flutter/plugins/videoplayer/Messages$PositionMessage;-><init>(Lio/flutter/plugins/videoplayer/Messages$1;)V

    .line 350
    iget-object v1, p0, Lio/flutter/plugins/videoplayer/Messages$PositionMessage$Builder;->textureId:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/videoplayer/Messages$PositionMessage;->setTextureId(Ljava/lang/Long;)V

    .line 351
    iget-object v1, p0, Lio/flutter/plugins/videoplayer/Messages$PositionMessage$Builder;->position:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/videoplayer/Messages$PositionMessage;->setPosition(Ljava/lang/Long;)V

    return-object v0
.end method

.method public setPosition(Ljava/lang/Long;)Lio/flutter/plugins/videoplayer/Messages$PositionMessage$Builder;
    .locals 0

    .line 344
    iput-object p1, p0, Lio/flutter/plugins/videoplayer/Messages$PositionMessage$Builder;->position:Ljava/lang/Long;

    return-object p0
.end method

.method public setTextureId(Ljava/lang/Long;)Lio/flutter/plugins/videoplayer/Messages$PositionMessage$Builder;
    .locals 0

    .line 337
    iput-object p1, p0, Lio/flutter/plugins/videoplayer/Messages$PositionMessage$Builder;->textureId:Ljava/lang/Long;

    return-object p0
.end method
