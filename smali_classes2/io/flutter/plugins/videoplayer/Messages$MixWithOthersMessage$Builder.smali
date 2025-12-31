.class public Lio/flutter/plugins/videoplayer/Messages$MixWithOthersMessage$Builder;
.super Ljava/lang/Object;
.source "Messages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/videoplayer/Messages$MixWithOthersMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mixWithOthers:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 530
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lio/flutter/plugins/videoplayer/Messages$MixWithOthersMessage;
    .locals 2

    .line 539
    new-instance v0, Lio/flutter/plugins/videoplayer/Messages$MixWithOthersMessage;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/flutter/plugins/videoplayer/Messages$MixWithOthersMessage;-><init>(Lio/flutter/plugins/videoplayer/Messages$1;)V

    .line 540
    iget-object v1, p0, Lio/flutter/plugins/videoplayer/Messages$MixWithOthersMessage$Builder;->mixWithOthers:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/videoplayer/Messages$MixWithOthersMessage;->setMixWithOthers(Ljava/lang/Boolean;)V

    return-object v0
.end method

.method public setMixWithOthers(Ljava/lang/Boolean;)Lio/flutter/plugins/videoplayer/Messages$MixWithOthersMessage$Builder;
    .locals 0

    .line 534
    iput-object p1, p0, Lio/flutter/plugins/videoplayer/Messages$MixWithOthersMessage$Builder;->mixWithOthers:Ljava/lang/Boolean;

    return-object p0
.end method
