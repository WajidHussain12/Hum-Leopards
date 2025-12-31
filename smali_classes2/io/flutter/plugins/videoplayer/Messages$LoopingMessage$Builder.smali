.class public Lio/flutter/plugins/videoplayer/Messages$LoopingMessage$Builder;
.super Ljava/lang/Object;
.source "Messages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/videoplayer/Messages$LoopingMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private isLooping:Ljava/lang/Boolean;

.field private textureId:Ljava/lang/Long;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lio/flutter/plugins/videoplayer/Messages$LoopingMessage;
    .locals 2

    .line 124
    new-instance v0, Lio/flutter/plugins/videoplayer/Messages$LoopingMessage;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/flutter/plugins/videoplayer/Messages$LoopingMessage;-><init>(Lio/flutter/plugins/videoplayer/Messages$1;)V

    .line 125
    iget-object v1, p0, Lio/flutter/plugins/videoplayer/Messages$LoopingMessage$Builder;->textureId:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/videoplayer/Messages$LoopingMessage;->setTextureId(Ljava/lang/Long;)V

    .line 126
    iget-object v1, p0, Lio/flutter/plugins/videoplayer/Messages$LoopingMessage$Builder;->isLooping:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/videoplayer/Messages$LoopingMessage;->setIsLooping(Ljava/lang/Boolean;)V

    return-object v0
.end method

.method public setIsLooping(Ljava/lang/Boolean;)Lio/flutter/plugins/videoplayer/Messages$LoopingMessage$Builder;
    .locals 0

    .line 119
    iput-object p1, p0, Lio/flutter/plugins/videoplayer/Messages$LoopingMessage$Builder;->isLooping:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setTextureId(Ljava/lang/Long;)Lio/flutter/plugins/videoplayer/Messages$LoopingMessage$Builder;
    .locals 0

    .line 112
    iput-object p1, p0, Lio/flutter/plugins/videoplayer/Messages$LoopingMessage$Builder;->textureId:Ljava/lang/Long;

    return-object p0
.end method
