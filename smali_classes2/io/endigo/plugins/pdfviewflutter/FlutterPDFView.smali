.class public Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;
.super Ljava/lang/Object;
.source "FlutterPDFView.java"

# interfaces
.implements Lio/flutter/plugin/platform/PlatformView;
.implements Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;


# instance fields
.field private final linkHandler:Lcom/github/barteksc/pdfviewer/link/LinkHandler;

.field private final methodChannel:Lio/flutter/plugin/common/MethodChannel;

.field private final pdfView:Lcom/github/barteksc/pdfviewer/PDFView;


# direct methods
.method constructor <init>(Landroid/content/Context;Lio/flutter/plugin/common/BinaryMessenger;ILjava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lio/flutter/plugin/common/BinaryMessenger;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Lcom/github/barteksc/pdfviewer/PDFView;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/github/barteksc/pdfviewer/PDFView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v0, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->pdfView:Lcom/github/barteksc/pdfviewer/PDFView;

    const-string v2, "preventLinkNavigation"

    .line 35
    invoke-virtual {p0, p4, v2}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getBoolean(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v2

    .line 37
    new-instance v3, Lio/flutter/plugin/common/MethodChannel;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "plugins.endigo.io/pdfview_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {v3, p2, p3}, Lio/flutter/plugin/common/MethodChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;)V

    iput-object v3, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->methodChannel:Lio/flutter/plugin/common/MethodChannel;

    .line 38
    invoke-virtual {v3, p0}, Lio/flutter/plugin/common/MethodChannel;->setMethodCallHandler(Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;)V

    .line 40
    new-instance p2, Lio/endigo/plugins/pdfviewflutter/PDFLinkHandler;

    invoke-direct {p2, p1, v0, v3, v2}, Lio/endigo/plugins/pdfviewflutter/PDFLinkHandler;-><init>(Landroid/content/Context;Lcom/github/barteksc/pdfviewer/PDFView;Lio/flutter/plugin/common/MethodChannel;Z)V

    iput-object p2, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->linkHandler:Lcom/github/barteksc/pdfviewer/link/LinkHandler;

    const-string p1, "filePath"

    .line 43
    invoke-interface {p4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 44
    invoke-interface {p4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 45
    invoke-direct {p0, p1}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getURI(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/github/barteksc/pdfviewer/PDFView;->fromUri(Landroid/net/Uri;)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string p1, "pdfData"

    .line 47
    invoke-interface {p4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 48
    invoke-interface {p4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 49
    invoke-virtual {v0, p1}, Lcom/github/barteksc/pdfviewer/PDFView;->fromBytes([B)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object v1

    :cond_1
    :goto_0
    const-string p1, "hexBackgroundColor"

    .line 52
    invoke-interface {p4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 53
    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_2

    .line 55
    :try_start_0
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/github/barteksc/pdfviewer/PDFView;->setBackgroundColor(I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    const-string p1, "enableSwipe"

    .line 61
    invoke-virtual {p0, p4, p1}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getBoolean(Ljava/util/Map;Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {v1, p1}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->enableSwipe(Z)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    const-string p2, "swipeHorizontal"

    .line 62
    invoke-virtual {p0, p4, p2}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getBoolean(Ljava/util/Map;Ljava/lang/String;)Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->swipeHorizontal(Z)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    const-string p2, "password"

    .line 63
    invoke-virtual {p0, p4, p2}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getString(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->password(Ljava/lang/String;)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    const-string p2, "nightMode"

    .line 64
    invoke-virtual {p0, p4, p2}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getBoolean(Ljava/util/Map;Ljava/lang/String;)Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->nightMode(Z)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    const-string p2, "autoSpacing"

    .line 65
    invoke-virtual {p0, p4, p2}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getBoolean(Ljava/util/Map;Ljava/lang/String;)Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->autoSpacing(Z)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    const-string p2, "pageFling"

    .line 66
    invoke-virtual {p0, p4, p2}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getBoolean(Ljava/util/Map;Ljava/lang/String;)Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->pageFling(Z)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    const-string p2, "pageSnap"

    .line 67
    invoke-virtual {p0, p4, p2}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getBoolean(Ljava/util/Map;Ljava/lang/String;)Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->pageSnap(Z)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    .line 68
    invoke-virtual {p0, p4}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getFitPolicy(Ljava/util/Map;)Lcom/github/barteksc/pdfviewer/util/FitPolicy;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->pageFitPolicy(Lcom/github/barteksc/pdfviewer/util/FitPolicy;)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    const/4 p2, 0x1

    .line 69
    invoke-virtual {p1, p2}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->enableAnnotationRendering(Z)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    iget-object p3, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->linkHandler:Lcom/github/barteksc/pdfviewer/link/LinkHandler;

    .line 70
    invoke-virtual {p1, p3}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->linkHandler(Lcom/github/barteksc/pdfviewer/link/LinkHandler;)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    const/4 p3, 0x0

    .line 71
    invoke-virtual {p1, p3}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->enableAntialiasing(Z)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    new-instance p3, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView$4;

    invoke-direct {p3, p0}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView$4;-><init>(Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;)V

    .line 73
    invoke-virtual {p1, p3}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->onPageChange(Lcom/github/barteksc/pdfviewer/listener/OnPageChangeListener;)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    new-instance p3, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView$3;

    invoke-direct {p3, p0}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView$3;-><init>(Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;)V

    .line 81
    invoke-virtual {p1, p3}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->onError(Lcom/github/barteksc/pdfviewer/listener/OnErrorListener;)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    new-instance p3, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView$2;

    invoke-direct {p3, p0}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView$2;-><init>(Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;)V

    .line 88
    invoke-virtual {p1, p3}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->onPageError(Lcom/github/barteksc/pdfviewer/listener/OnPageErrorListener;)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    new-instance p3, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView$1;

    invoke-direct {p3, p0}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView$1;-><init>(Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;)V

    .line 96
    invoke-virtual {p1, p3}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->onRender(Lcom/github/barteksc/pdfviewer/listener/OnRenderListener;)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    .line 103
    invoke-virtual {p1, p2}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->enableDoubletap(Z)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    const-string p2, "defaultPage"

    invoke-virtual {p0, p4, p2}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getInt(Ljava/util/Map;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->defaultPage(I)Lcom/github/barteksc/pdfviewer/PDFView$Configurator;

    move-result-object p1

    invoke-virtual {p1}, Lcom/github/barteksc/pdfviewer/PDFView$Configurator;->load()V

    :cond_3
    return-void
.end method

.method static synthetic access$000(Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;)Lio/flutter/plugin/common/MethodChannel;
    .locals 0

    .line 27
    iget-object p0, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->methodChannel:Lio/flutter/plugin/common/MethodChannel;

    return-object p0
.end method

.method private applySettings(Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 157
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 158
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    const/4 v2, -0x1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v3, "nightMode"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, 0x4

    goto :goto_1

    :sswitch_1
    const-string v3, "pageFling"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x3

    goto :goto_1

    :sswitch_2
    const-string v3, "pageSnap"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x2

    goto :goto_1

    :sswitch_3
    const-string v3, "preventLinkNavigation"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x1

    goto :goto_1

    :sswitch_4
    const-string v3, "enableSwipe"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    packed-switch v2, :pswitch_data_0

    .line 176
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown PDFView setting: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 163
    :pswitch_0
    iget-object v2, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->pdfView:Lcom/github/barteksc/pdfviewer/PDFView;

    invoke-virtual {p0, p1, v1}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getBoolean(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v2, v1}, Lcom/github/barteksc/pdfviewer/PDFView;->setNightMode(Z)V

    goto :goto_0

    .line 166
    :pswitch_1
    iget-object v2, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->pdfView:Lcom/github/barteksc/pdfviewer/PDFView;

    invoke-virtual {p0, p1, v1}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getBoolean(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v2, v1}, Lcom/github/barteksc/pdfviewer/PDFView;->setPageFling(Z)V

    goto :goto_0

    .line 169
    :pswitch_2
    iget-object v2, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->pdfView:Lcom/github/barteksc/pdfviewer/PDFView;

    invoke-virtual {p0, p1, v1}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getBoolean(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v2, v1}, Lcom/github/barteksc/pdfviewer/PDFView;->setPageSnap(Z)V

    goto/16 :goto_0

    .line 172
    :pswitch_3
    iget-object v2, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->linkHandler:Lcom/github/barteksc/pdfviewer/link/LinkHandler;

    check-cast v2, Lio/endigo/plugins/pdfviewflutter/PDFLinkHandler;

    .line 173
    invoke-virtual {p0, p1, v1}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getBoolean(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v2, v1}, Lio/endigo/plugins/pdfviewflutter/PDFLinkHandler;->setPreventLinkNavigation(Z)V

    goto/16 :goto_0

    .line 160
    :pswitch_4
    iget-object v2, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->pdfView:Lcom/github/barteksc/pdfviewer/PDFView;

    invoke-virtual {p0, p1, v1}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getBoolean(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v2, v1}, Lcom/github/barteksc/pdfviewer/PDFView;->setSwipeEnabled(Z)V

    goto/16 :goto_0

    :cond_5
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x55d1dc89 -> :sswitch_4
        0x30eaeda6 -> :sswitch_3
        0x3339e6f9 -> :sswitch_2
        0x334afc0d -> :sswitch_1
        0x516445db -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getURI(Ljava/lang/String;)Landroid/net/Uri;
    .locals 2

    .line 212
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 214
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    .line 215
    :cond_1
    :goto_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method private updateSettings(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 0

    .line 152
    iget-object p1, p1, Lio/flutter/plugin/common/MethodCall;->arguments:Ljava/lang/Object;

    check-cast p1, Ljava/util/Map;

    invoke-direct {p0, p1}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->applySettings(Ljava/util/Map;)V

    const/4 p1, 0x0

    .line 153
    invoke-interface {p2, p1}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 2

    .line 183
    iget-object v0, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->methodChannel:Lio/flutter/plugin/common/MethodChannel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/flutter/plugin/common/MethodChannel;->setMethodCallHandler(Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;)V

    return-void
.end method

.method getBoolean(Ljava/util/Map;Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 187
    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method getCurrentPage(Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 1

    .line 138
    iget-object v0, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->pdfView:Lcom/github/barteksc/pdfviewer/PDFView;

    invoke-virtual {v0}, Lcom/github/barteksc/pdfviewer/PDFView;->getCurrentPage()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    return-void
.end method

.method getFitPolicy(Ljava/util/Map;)Lcom/github/barteksc/pdfviewer/util/FitPolicy;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/github/barteksc/pdfviewer/util/FitPolicy;"
        }
    .end annotation

    const-string v0, "fitPolicy"

    .line 199
    invoke-virtual {p0, p1, v0}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getString(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 200
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x609e5f85

    const/4 v2, 0x1

    if-eq v0, v1, :cond_2

    const v1, -0xb6965f4

    if-eq v0, v1, :cond_1

    const v1, 0x330374f2

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "FitPolicy.HEIGHT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const-string v0, "FitPolicy.BOTH"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x2

    goto :goto_1

    :cond_2
    const-string v0, "FitPolicy.WIDTH"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, -0x1

    :goto_1
    if-eqz p1, :cond_5

    if-eq p1, v2, :cond_4

    .line 207
    sget-object p1, Lcom/github/barteksc/pdfviewer/util/FitPolicy;->BOTH:Lcom/github/barteksc/pdfviewer/util/FitPolicy;

    return-object p1

    .line 204
    :cond_4
    sget-object p1, Lcom/github/barteksc/pdfviewer/util/FitPolicy;->HEIGHT:Lcom/github/barteksc/pdfviewer/util/FitPolicy;

    return-object p1

    .line 202
    :cond_5
    sget-object p1, Lcom/github/barteksc/pdfviewer/util/FitPolicy;->WIDTH:Lcom/github/barteksc/pdfviewer/util/FitPolicy;

    return-object p1
.end method

.method getInt(Ljava/util/Map;Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 195
    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method getPageCount(Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 1

    .line 134
    iget-object v0, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->pdfView:Lcom/github/barteksc/pdfviewer/PDFView;

    invoke-virtual {v0}, Lcom/github/barteksc/pdfviewer/PDFView;->getPageCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    return-void
.end method

.method getString(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 191
    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 109
    iget-object v0, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->pdfView:Lcom/github/barteksc/pdfviewer/PDFView;

    return-object v0
.end method

.method public synthetic onFlutterViewAttached(Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lio/flutter/plugin/platform/PlatformView$-CC;->$default$onFlutterViewAttached(Lio/flutter/plugin/platform/PlatformView;Landroid/view/View;)V

    return-void
.end method

.method public synthetic onFlutterViewDetached()V
    .locals 0

    invoke-static {p0}, Lio/flutter/plugin/platform/PlatformView$-CC;->$default$onFlutterViewDetached(Lio/flutter/plugin/platform/PlatformView;)V

    return-void
.end method

.method public synthetic onInputConnectionLocked()V
    .locals 0

    invoke-static {p0}, Lio/flutter/plugin/platform/PlatformView$-CC;->$default$onInputConnectionLocked(Lio/flutter/plugin/platform/PlatformView;)V

    return-void
.end method

.method public synthetic onInputConnectionUnlocked()V
    .locals 0

    invoke-static {p0}, Lio/flutter/plugin/platform/PlatformView$-CC;->$default$onInputConnectionUnlocked(Lio/flutter/plugin/platform/PlatformView;)V

    return-void
.end method

.method public onMethodCall(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 3

    .line 114
    iget-object v0, p1, Lio/flutter/plugin/common/MethodCall;->method:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "setPage"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_1
    const-string v1, "pageCount"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_2
    const-string v1, "currentPage"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_3
    const-string v1, "updateSettings"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 128
    invoke-interface {p2}, Lio/flutter/plugin/common/MethodChannel$Result;->notImplemented()V

    goto :goto_1

    .line 122
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->setPage(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    .line 116
    :pswitch_1
    invoke-virtual {p0, p2}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getPageCount(Lio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    .line 119
    :pswitch_2
    invoke-virtual {p0, p2}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->getCurrentPage(Lio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    .line 125
    :pswitch_3
    invoke-direct {p0, p1, p2}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->updateSettings(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V

    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x769f7ff4 -> :sswitch_3
        0x23d42fa8 -> :sswitch_2
        0x33223fc0 -> :sswitch_1
        0x764e9211 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method setPage(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 2

    const-string v0, "page"

    .line 142
    invoke-virtual {p1, v0}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 143
    invoke-virtual {p1, v0}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 144
    iget-object v0, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->pdfView:Lcom/github/barteksc/pdfviewer/PDFView;

    invoke-virtual {v0, p1}, Lcom/github/barteksc/pdfviewer/PDFView;->jumpTo(I)V

    :cond_0
    const/4 p1, 0x1

    .line 147
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p2, p1}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    return-void
.end method
