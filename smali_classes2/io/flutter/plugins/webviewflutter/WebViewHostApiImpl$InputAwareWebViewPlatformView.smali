.class public Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;
.super Lio/flutter/plugins/webviewflutter/InputAwareWebView;
.source "WebViewHostApiImpl.java"

# interfaces
.implements Lio/flutter/plugin/platform/PlatformView;
.implements Lio/flutter/plugins/webviewflutter/Releasable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InputAwareWebViewPlatformView"
.end annotation


# instance fields
.field private final currentDownloadListener:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue<",
            "Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl;",
            ">;"
        }
    .end annotation
.end field

.field private final currentWebChromeClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue<",
            "Lio/flutter/plugins/webviewflutter/WebChromeClientHostApiImpl$WebChromeClientImpl;",
            ">;"
        }
    .end annotation
.end field

.field private final currentWebViewClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue<",
            "Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$ReleasableWebViewClient;",
            ">;"
        }
    .end annotation
.end field

.field private final javaScriptInterfaces:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue<",
            "Lio/flutter/plugins/webviewflutter/JavaScriptChannel;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    .line 208
    invoke-direct {p0, p1, p2}, Lio/flutter/plugins/webviewflutter/InputAwareWebView;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 193
    new-instance p1, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-direct {p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->currentWebViewClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    .line 195
    new-instance p1, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-direct {p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->currentDownloadListener:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    .line 197
    new-instance p1, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-direct {p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->currentWebChromeClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    .line 199
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2

    .line 268
    invoke-super {p0, p1, p2}, Lio/flutter/plugins/webviewflutter/InputAwareWebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 269
    instance-of v0, p1, Lio/flutter/plugins/webviewflutter/JavaScriptChannel;

    if-eqz v0, :cond_1

    .line 270
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    if-eqz v0, :cond_0

    .line 271
    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->get()Lio/flutter/plugins/webviewflutter/Releasable;

    move-result-object v1

    if-eq v1, p1, :cond_0

    .line 272
    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    .line 274
    :cond_0
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    new-instance v1, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    check-cast p1, Lio/flutter/plugins/webviewflutter/JavaScriptChannel;

    invoke-direct {v1, p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;-><init>(Lio/flutter/plugins/webviewflutter/Releasable;)V

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public bridge synthetic checkInputConnectionProxy(Landroid/view/View;)Z
    .locals 0

    .line 190
    invoke-super {p0, p1}, Lio/flutter/plugins/webviewflutter/InputAwareWebView;->checkInputConnectionProxy(Landroid/view/View;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic clearFocus()V
    .locals 0

    .line 190
    invoke-super {p0}, Lio/flutter/plugins/webviewflutter/InputAwareWebView;->clearFocus()V

    return-void
.end method

.method public dispose()V
    .locals 0

    .line 228
    invoke-super {p0}, Lio/flutter/plugins/webviewflutter/InputAwareWebView;->dispose()V

    .line 229
    invoke-virtual {p0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->destroy()V

    return-void
.end method

.method public getView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public onFlutterViewAttached(Landroid/view/View;)V
    .locals 0

    .line 218
    invoke-virtual {p0, p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->setContainerView(Landroid/view/View;)V

    return-void
.end method

.method public onFlutterViewDetached()V
    .locals 1

    const/4 v0, 0x0

    .line 223
    invoke-virtual {p0, v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->setContainerView(Landroid/view/View;)V

    return-void
.end method

.method public onInputConnectionLocked()V
    .locals 0

    .line 234
    invoke-virtual {p0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->lockInputConnection()V

    return-void
.end method

.method public onInputConnectionUnlocked()V
    .locals 0

    .line 239
    invoke-virtual {p0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->unlockInputConnection()V

    return-void
.end method

.method public release()V
    .locals 2

    .line 288
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->currentWebViewClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    .line 289
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->currentDownloadListener:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    .line 290
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->currentWebChromeClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    .line 291
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    .line 292
    invoke-virtual {v1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    goto :goto_0

    .line 294
    :cond_0
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public removeJavascriptInterface(Ljava/lang/String;)V
    .locals 1

    .line 280
    invoke-super {p0, p1}, Lio/flutter/plugins/webviewflutter/InputAwareWebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 281
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    .line 282
    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    .line 283
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setDownloadListener(Landroid/webkit/DownloadListener;)V
    .locals 1

    .line 255
    invoke-super {p0, p1}, Lio/flutter/plugins/webviewflutter/InputAwareWebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 256
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->currentDownloadListener:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    check-cast p1, Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl;

    invoke-virtual {v0, p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->set(Lio/flutter/plugins/webviewflutter/Releasable;)V

    return-void
.end method

.method public setWebChromeClient(Landroid/webkit/WebChromeClient;)V
    .locals 1

    .line 261
    invoke-super {p0, p1}, Lio/flutter/plugins/webviewflutter/InputAwareWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 262
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->currentWebChromeClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    check-cast p1, Lio/flutter/plugins/webviewflutter/WebChromeClientHostApiImpl$WebChromeClientImpl;

    invoke-virtual {v0, p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->set(Lio/flutter/plugins/webviewflutter/Releasable;)V

    return-void
.end method

.method public setWebViewClient(Landroid/webkit/WebViewClient;)V
    .locals 2

    .line 244
    invoke-super {p0, p1}, Lio/flutter/plugins/webviewflutter/InputAwareWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 245
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->currentWebViewClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    move-object v1, p1

    check-cast v1, Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$ReleasableWebViewClient;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->set(Lio/flutter/plugins/webviewflutter/Releasable;)V

    .line 247
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$InputAwareWebViewPlatformView;->currentWebChromeClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->get()Lio/flutter/plugins/webviewflutter/Releasable;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/webviewflutter/WebChromeClientHostApiImpl$WebChromeClientImpl;

    if-eqz v0, :cond_0

    .line 249
    invoke-virtual {v0, p1}, Lio/flutter/plugins/webviewflutter/WebChromeClientHostApiImpl$WebChromeClientImpl;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    :cond_0
    return-void
.end method
