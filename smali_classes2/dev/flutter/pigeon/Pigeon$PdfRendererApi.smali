.class public interface abstract Ldev/flutter/pigeon/Pigeon$PdfRendererApi;
.super Ljava/lang/Object;
.source "Pigeon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flutter/pigeon/Pigeon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PdfRendererApi"
.end annotation


# virtual methods
.method public abstract closeDocument(Ldev/flutter/pigeon/Pigeon$IdMessage;)V
.end method

.method public abstract closePage(Ldev/flutter/pigeon/Pigeon$IdMessage;)V
.end method

.method public abstract getPage(Ldev/flutter/pigeon/Pigeon$GetPageMessage;Ldev/flutter/pigeon/Pigeon$Result;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/flutter/pigeon/Pigeon$GetPageMessage;",
            "Ldev/flutter/pigeon/Pigeon$Result<",
            "Ldev/flutter/pigeon/Pigeon$GetPageReply;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract openDocumentAsset(Ldev/flutter/pigeon/Pigeon$OpenPathMessage;Ldev/flutter/pigeon/Pigeon$Result;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/flutter/pigeon/Pigeon$OpenPathMessage;",
            "Ldev/flutter/pigeon/Pigeon$Result<",
            "Ldev/flutter/pigeon/Pigeon$OpenReply;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract openDocumentData(Ldev/flutter/pigeon/Pigeon$OpenDataMessage;Ldev/flutter/pigeon/Pigeon$Result;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/flutter/pigeon/Pigeon$OpenDataMessage;",
            "Ldev/flutter/pigeon/Pigeon$Result<",
            "Ldev/flutter/pigeon/Pigeon$OpenReply;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract openDocumentFile(Ldev/flutter/pigeon/Pigeon$OpenPathMessage;Ldev/flutter/pigeon/Pigeon$Result;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/flutter/pigeon/Pigeon$OpenPathMessage;",
            "Ldev/flutter/pigeon/Pigeon$Result<",
            "Ldev/flutter/pigeon/Pigeon$OpenReply;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract registerTexture()Ldev/flutter/pigeon/Pigeon$RegisterTextureReply;
.end method

.method public abstract renderPage(Ldev/flutter/pigeon/Pigeon$RenderPageMessage;Ldev/flutter/pigeon/Pigeon$Result;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/flutter/pigeon/Pigeon$RenderPageMessage;",
            "Ldev/flutter/pigeon/Pigeon$Result<",
            "Ldev/flutter/pigeon/Pigeon$RenderPageReply;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract resizeTexture(Ldev/flutter/pigeon/Pigeon$ResizeTextureMessage;Ldev/flutter/pigeon/Pigeon$Result;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/flutter/pigeon/Pigeon$ResizeTextureMessage;",
            "Ldev/flutter/pigeon/Pigeon$Result<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract unregisterTexture(Ldev/flutter/pigeon/Pigeon$UnregisterTextureMessage;)V
.end method

.method public abstract updateTexture(Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;Ldev/flutter/pigeon/Pigeon$Result;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;",
            "Ldev/flutter/pigeon/Pigeon$Result<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation
.end method
