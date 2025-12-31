.class Ldev/flutter/pigeon/Pigeon$PdfRendererApi$4;
.super Ljava/lang/Object;
.source "Pigeon.java"

# interfaces
.implements Ldev/flutter/pigeon/Pigeon$Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;->setup(Lio/flutter/plugin/common/BinaryMessenger;Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldev/flutter/pigeon/Pigeon$Result<",
        "Ldev/flutter/pigeon/Pigeon$GetPageReply;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$reply:Lio/flutter/plugin/common/BasicMessageChannel$Reply;

.field final synthetic val$wrapped:Ljava/util/Map;


# direct methods
.method constructor <init>(Ljava/util/Map;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1133
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$4;->val$wrapped:Ljava/util/Map;

    iput-object p2, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$4;->val$reply:Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/Throwable;)V
    .locals 2

    .line 1140
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$4;->val$wrapped:Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p1

    const-string v1, "error"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1141
    iget-object p1, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$4;->val$reply:Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$4;->val$wrapped:Ljava/util/Map;

    invoke-interface {p1, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method

.method public success(Ldev/flutter/pigeon/Pigeon$GetPageReply;)V
    .locals 2

    .line 1135
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$4;->val$wrapped:Ljava/util/Map;

    const-string v1, "result"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1136
    iget-object p1, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$4;->val$reply:Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$4;->val$wrapped:Ljava/util/Map;

    invoke-interface {p1, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic success(Ljava/lang/Object;)V
    .locals 0

    .line 1133
    check-cast p1, Ldev/flutter/pigeon/Pigeon$GetPageReply;

    invoke-virtual {p0, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$4;->success(Ldev/flutter/pigeon/Pigeon$GetPageReply;)V

    return-void
.end method
