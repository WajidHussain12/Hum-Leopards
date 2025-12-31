.class Lio/endigo/plugins/pdfviewflutter/FlutterPDFView$3;
.super Ljava/lang/Object;
.source "FlutterPDFView.java"

# interfaces
.implements Lcom/github/barteksc/pdfviewer/listener/OnErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;-><init>(Landroid/content/Context;Lio/flutter/plugin/common/BinaryMessenger;ILjava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;


# direct methods
.method constructor <init>(Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView$3;->this$0:Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/Throwable;)V
    .locals 2

    .line 84
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 85
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "error"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    iget-object p1, p0, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView$3;->this$0:Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;

    invoke-static {p1}, Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;->access$000(Lio/endigo/plugins/pdfviewflutter/FlutterPDFView;)Lio/flutter/plugin/common/MethodChannel;

    move-result-object p1

    const-string v1, "onError"

    invoke-virtual {p1, v1, v0}, Lio/flutter/plugin/common/MethodChannel;->invokeMethod(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
