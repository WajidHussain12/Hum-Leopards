.class public Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl;
.super Ljava/lang/Object;
.source "DownloadListenerHostApiImpl.java"

# interfaces
.implements Landroid/webkit/DownloadListener;
.implements Lio/flutter/plugins/webviewflutter/Releasable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadListenerImpl"
.end annotation


# instance fields
.field private flutterApi:Lio/flutter/plugins/webviewflutter/DownloadListenerFlutterApiImpl;


# direct methods
.method public constructor <init>(Lio/flutter/plugins/webviewflutter/DownloadListenerFlutterApiImpl;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl;->flutterApi:Lio/flutter/plugins/webviewflutter/DownloadListenerFlutterApiImpl;

    return-void
.end method

.method static synthetic lambda$onDownloadStart$0(Ljava/lang/Void;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$release$1(Ljava/lang/Void;)V
    .locals 0

    return-void
.end method


# virtual methods
.method public onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 9

    .line 46
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl;->flutterApi:Lio/flutter/plugins/webviewflutter/DownloadListenerFlutterApiImpl;

    if-eqz v0, :cond_0

    .line 47
    sget-object v8, Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl$$ExternalSyntheticLambda0;->INSTANCE:Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl$$ExternalSyntheticLambda0;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-wide v6, p5

    invoke-virtual/range {v0 .. v8}, Lio/flutter/plugins/webviewflutter/DownloadListenerFlutterApiImpl;->onDownloadStart(Landroid/webkit/DownloadListener;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$DownloadListenerFlutterApi$Reply;)V

    :cond_0
    return-void
.end method

.method public release()V
    .locals 2

    .line 54
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl;->flutterApi:Lio/flutter/plugins/webviewflutter/DownloadListenerFlutterApiImpl;

    if-eqz v0, :cond_0

    .line 55
    sget-object v1, Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl$$ExternalSyntheticLambda1;->INSTANCE:Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl$$ExternalSyntheticLambda1;

    invoke-virtual {v0, p0, v1}, Lio/flutter/plugins/webviewflutter/DownloadListenerFlutterApiImpl;->dispose(Landroid/webkit/DownloadListener;Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$DownloadListenerFlutterApi$Reply;)V

    :cond_0
    const/4 v0, 0x0

    .line 57
    iput-object v0, p0, Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl;->flutterApi:Lio/flutter/plugins/webviewflutter/DownloadListenerFlutterApiImpl;

    return-void
.end method
