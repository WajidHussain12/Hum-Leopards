.class public final synthetic Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;
.super Ljava/lang/Object;
.source "Pigeon.java"


# direct methods
.method public static getCodec()Lio/flutter/plugin/common/MessageCodec;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/flutter/plugin/common/MessageCodec<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 977
    sget-object v0, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->INSTANCE:Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;

    return-object v0
.end method

.method public static synthetic lambda$setup$0(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 2

    .line 989
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 991
    :try_start_0
    check-cast p1, Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 992
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flutter/pigeon/Pigeon$OpenDataMessage;

    if-eqz p1, :cond_0

    .line 996
    new-instance v1, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$1;

    invoke-direct {v1, v0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$1;-><init>(Ljava/util/Map;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 1009
    invoke-interface {p0, p1, v1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi;->openDocumentData(Ldev/flutter/pigeon/Pigeon$OpenDataMessage;Ldev/flutter/pigeon/Pigeon$Result;)V

    goto :goto_1

    .line 994
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "messageArg unexpectedly null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1011
    :goto_0
    invoke-static {p0}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "error"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1012
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public static synthetic lambda$setup$1(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 2

    .line 1026
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1028
    :try_start_0
    check-cast p1, Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 1029
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flutter/pigeon/Pigeon$OpenPathMessage;

    if-eqz p1, :cond_0

    .line 1033
    new-instance v1, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$2;

    invoke-direct {v1, v0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$2;-><init>(Ljava/util/Map;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 1046
    invoke-interface {p0, p1, v1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi;->openDocumentFile(Ldev/flutter/pigeon/Pigeon$OpenPathMessage;Ldev/flutter/pigeon/Pigeon$Result;)V

    goto :goto_1

    .line 1031
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "messageArg unexpectedly null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1048
    :goto_0
    invoke-static {p0}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "error"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1049
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public static synthetic lambda$setup$10(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 2

    .line 1318
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1320
    :try_start_0
    check-cast p1, Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 1321
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flutter/pigeon/Pigeon$UnregisterTextureMessage;

    if-eqz p1, :cond_0

    .line 1325
    invoke-interface {p0, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi;->unregisterTexture(Ldev/flutter/pigeon/Pigeon$UnregisterTextureMessage;)V

    const-string p0, "result"

    const/4 p1, 0x0

    .line 1326
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1323
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "messageArg unexpectedly null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1328
    :goto_0
    invoke-static {p0}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "error"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1330
    :goto_1
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$setup$2(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 2

    .line 1063
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1065
    :try_start_0
    check-cast p1, Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 1066
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flutter/pigeon/Pigeon$OpenPathMessage;

    if-eqz p1, :cond_0

    .line 1070
    new-instance v1, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$3;

    invoke-direct {v1, v0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$3;-><init>(Ljava/util/Map;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 1083
    invoke-interface {p0, p1, v1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi;->openDocumentAsset(Ldev/flutter/pigeon/Pigeon$OpenPathMessage;Ldev/flutter/pigeon/Pigeon$Result;)V

    goto :goto_1

    .line 1068
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "messageArg unexpectedly null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1085
    :goto_0
    invoke-static {p0}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "error"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1086
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public static synthetic lambda$setup$3(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 2

    .line 1100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1102
    :try_start_0
    check-cast p1, Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 1103
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flutter/pigeon/Pigeon$IdMessage;

    if-eqz p1, :cond_0

    .line 1107
    invoke-interface {p0, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi;->closeDocument(Ldev/flutter/pigeon/Pigeon$IdMessage;)V

    const-string p0, "result"

    const/4 p1, 0x0

    .line 1108
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1105
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "messageArg unexpectedly null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1110
    :goto_0
    invoke-static {p0}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "error"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1112
    :goto_1
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$setup$4(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 2

    .line 1125
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1127
    :try_start_0
    check-cast p1, Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 1128
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flutter/pigeon/Pigeon$GetPageMessage;

    if-eqz p1, :cond_0

    .line 1132
    new-instance v1, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$4;

    invoke-direct {v1, v0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$4;-><init>(Ljava/util/Map;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 1145
    invoke-interface {p0, p1, v1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi;->getPage(Ldev/flutter/pigeon/Pigeon$GetPageMessage;Ldev/flutter/pigeon/Pigeon$Result;)V

    goto :goto_1

    .line 1130
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "messageArg unexpectedly null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1147
    :goto_0
    invoke-static {p0}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "error"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1148
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public static synthetic lambda$setup$5(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 2

    .line 1162
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1164
    :try_start_0
    check-cast p1, Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 1165
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;

    if-eqz p1, :cond_0

    .line 1169
    new-instance v1, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$5;

    invoke-direct {v1, v0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$5;-><init>(Ljava/util/Map;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 1182
    invoke-interface {p0, p1, v1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi;->renderPage(Ldev/flutter/pigeon/Pigeon$RenderPageMessage;Ldev/flutter/pigeon/Pigeon$Result;)V

    goto :goto_1

    .line 1167
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "messageArg unexpectedly null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1184
    :goto_0
    invoke-static {p0}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "error"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1185
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public static synthetic lambda$setup$6(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 2

    .line 1199
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1201
    :try_start_0
    check-cast p1, Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 1202
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flutter/pigeon/Pigeon$IdMessage;

    if-eqz p1, :cond_0

    .line 1206
    invoke-interface {p0, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi;->closePage(Ldev/flutter/pigeon/Pigeon$IdMessage;)V

    const-string p0, "result"

    const/4 p1, 0x0

    .line 1207
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1204
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "messageArg unexpectedly null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1209
    :goto_0
    invoke-static {p0}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "error"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1211
    :goto_1
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$setup$7(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 1

    .line 1224
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 1226
    :try_start_0
    invoke-interface {p0}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi;->registerTexture()Ldev/flutter/pigeon/Pigeon$RegisterTextureReply;

    move-result-object p0

    const-string v0, "result"

    .line 1227
    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1229
    :goto_0
    invoke-static {p0}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    const-string v0, "error"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1231
    :goto_1
    invoke-interface {p2, p1}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$setup$8(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 2

    .line 1244
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1246
    :try_start_0
    check-cast p1, Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 1247
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;

    if-eqz p1, :cond_0

    .line 1251
    new-instance v1, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$6;

    invoke-direct {v1, v0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$6;-><init>(Ljava/util/Map;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 1264
    invoke-interface {p0, p1, v1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi;->updateTexture(Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;Ldev/flutter/pigeon/Pigeon$Result;)V

    goto :goto_1

    .line 1249
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "messageArg unexpectedly null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1266
    :goto_0
    invoke-static {p0}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "error"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1267
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public static synthetic lambda$setup$9(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;Ljava/lang/Object;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V
    .locals 2

    .line 1281
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1283
    :try_start_0
    check-cast p1, Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 1284
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flutter/pigeon/Pigeon$ResizeTextureMessage;

    if-eqz p1, :cond_0

    .line 1288
    new-instance v1, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$7;

    invoke-direct {v1, v0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$7;-><init>(Ljava/util/Map;Lio/flutter/plugin/common/BasicMessageChannel$Reply;)V

    .line 1301
    invoke-interface {p0, p1, v1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi;->resizeTexture(Ldev/flutter/pigeon/Pigeon$ResizeTextureMessage;Ldev/flutter/pigeon/Pigeon$Result;)V

    goto :goto_1

    .line 1286
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "messageArg unexpectedly null."

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1303
    :goto_0
    invoke-static {p0}, Ldev/flutter/pigeon/Pigeon;->access$000(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "error"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1304
    invoke-interface {p2, v0}, Lio/flutter/plugin/common/BasicMessageChannel$Reply;->reply(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public static setup(Lio/flutter/plugin/common/BinaryMessenger;Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V
    .locals 4

    .line 983
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 985
    invoke-static {}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v1

    const-string v2, "dev.flutter.pigeon.PdfRendererApi.openDocumentData"

    invoke-direct {v0, p0, v2, v1}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 987
    new-instance v2, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda0;-><init>(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_0

    .line 1016
    :cond_0
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1020
    :goto_0
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1022
    invoke-static {}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PdfRendererApi.openDocumentFile"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    if-eqz p1, :cond_1

    .line 1024
    new-instance v2, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda2;-><init>(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_1

    .line 1053
    :cond_1
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1057
    :goto_1
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1059
    invoke-static {}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PdfRendererApi.openDocumentAsset"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    if-eqz p1, :cond_2

    .line 1061
    new-instance v2, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda4;

    invoke-direct {v2, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda4;-><init>(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_2

    .line 1090
    :cond_2
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1094
    :goto_2
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1096
    invoke-static {}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PdfRendererApi.closeDocument"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    if-eqz p1, :cond_3

    .line 1098
    new-instance v2, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda5;

    invoke-direct {v2, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda5;-><init>(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_3

    .line 1115
    :cond_3
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1119
    :goto_3
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1121
    invoke-static {}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PdfRendererApi.getPage"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    if-eqz p1, :cond_4

    .line 1123
    new-instance v2, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda6;

    invoke-direct {v2, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda6;-><init>(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_4

    .line 1152
    :cond_4
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1156
    :goto_4
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1158
    invoke-static {}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PdfRendererApi.renderPage"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    if-eqz p1, :cond_5

    .line 1160
    new-instance v2, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda7;

    invoke-direct {v2, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda7;-><init>(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_5

    .line 1189
    :cond_5
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1193
    :goto_5
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1195
    invoke-static {}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PdfRendererApi.closePage"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    if-eqz p1, :cond_6

    .line 1197
    new-instance v2, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda8;

    invoke-direct {v2, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda8;-><init>(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_6

    .line 1214
    :cond_6
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1218
    :goto_6
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1220
    invoke-static {}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PdfRendererApi.registerTexture"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    if-eqz p1, :cond_7

    .line 1222
    new-instance v2, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda9;

    invoke-direct {v2, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda9;-><init>(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_7

    .line 1234
    :cond_7
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1238
    :goto_7
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1240
    invoke-static {}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PdfRendererApi.updateTexture"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    if-eqz p1, :cond_8

    .line 1242
    new-instance v2, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda10;

    invoke-direct {v2, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda10;-><init>(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_8

    .line 1271
    :cond_8
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1275
    :goto_8
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1277
    invoke-static {}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PdfRendererApi.resizeTexture"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    if-eqz p1, :cond_9

    .line 1279
    new-instance v2, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda1;-><init>(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V

    invoke-virtual {v0, v2}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_9

    .line 1308
    :cond_9
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    .line 1312
    :goto_9
    new-instance v0, Lio/flutter/plugin/common/BasicMessageChannel;

    .line 1314
    invoke-static {}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$-CC;->getCodec()Lio/flutter/plugin/common/MessageCodec;

    move-result-object v2

    const-string v3, "dev.flutter.pigeon.PdfRendererApi.unregisterTexture"

    invoke-direct {v0, p0, v3, v2}, Lio/flutter/plugin/common/BasicMessageChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;Lio/flutter/plugin/common/MessageCodec;)V

    if-eqz p1, :cond_a

    .line 1316
    new-instance p0, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda3;

    invoke-direct {p0, p1}, Ldev/flutter/pigeon/Pigeon$PdfRendererApi$$ExternalSyntheticLambda3;-><init>(Ldev/flutter/pigeon/Pigeon$PdfRendererApi;)V

    invoke-virtual {v0, p0}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    goto :goto_a

    .line 1333
    :cond_a
    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/BasicMessageChannel;->setMessageHandler(Lio/flutter/plugin/common/BasicMessageChannel$MessageHandler;)V

    :goto_a
    return-void
.end method
