.class public Ldev/flutter/pigeon/Pigeon;
.super Ljava/lang/Object;
.source "Pigeon.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flutter/pigeon/Pigeon$PdfRendererApi;,
        Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;,
        Ldev/flutter/pigeon/Pigeon$Result;,
        Ldev/flutter/pigeon/Pigeon$UnregisterTextureMessage;,
        Ldev/flutter/pigeon/Pigeon$ResizeTextureMessage;,
        Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;,
        Ldev/flutter/pigeon/Pigeon$RegisterTextureReply;,
        Ldev/flutter/pigeon/Pigeon$RenderPageReply;,
        Ldev/flutter/pigeon/Pigeon$RenderPageMessage;,
        Ldev/flutter/pigeon/Pigeon$GetPageReply;,
        Ldev/flutter/pigeon/Pigeon$GetPageMessage;,
        Ldev/flutter/pigeon/Pigeon$IdMessage;,
        Ldev/flutter/pigeon/Pigeon$OpenReply;,
        Ldev/flutter/pigeon/Pigeon$OpenPathMessage;,
        Ldev/flutter/pigeon/Pigeon$OpenDataMessage;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Throwable;)Ljava/util/Map;
    .locals 0

    .line 18
    invoke-static {p0}, Ldev/flutter/pigeon/Pigeon;->wrapError(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private static wrapError(Ljava/lang/Throwable;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1340
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1341
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "message"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1342
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "code"

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "details"

    const/4 v1, 0x0

    .line 1343
    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
