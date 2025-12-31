.class Ldev/flutter/pigeon/Pigeon$PdfRendererApi$7;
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
        "Ljava/lang/Void;",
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

    .line 1289
    iput-object p1, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$7;->val$wrapped:Ljava/util/Map;

    iput-object p2, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$7;->val$reply:Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/Throwable;)V
    .locals 2

    .line 1296
    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$7;->val$wrapped:Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p1

    const-string v1, "error"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1297
    iget-object p1, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$7;->val$reply:Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$7;->val$wrapped:Ljava/util/Map;

    invoke-interface {p1, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic success(Ljava/lang/Object;)V
    .locals 0

    .line 1289
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$7;->success(Ljava/lang/Void;)V

    return-void
.end method

.method public success(Ljava/lang/Void;)V
    .locals 2

    .line 1291
    iget-object p1, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$7;->val$wrapped:Ljava/util/Map;

    const-string v0, "result"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1292
    iget-object p1, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$7;->val$reply:Lio/flutter/plugin/common/BasicMessageChannel$Reply;

    iget-object v0, p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$7;->val$wrapped:Ljava/util/Map;

    invoke-interface {p1, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method
