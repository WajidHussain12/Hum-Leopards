.class Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;
.super Ljava/lang/Object;
.source "WebViewHostApiImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ReleasableValue"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lio/flutter/plugins/webviewflutter/Releasable;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private value:Lio/flutter/plugins/webviewflutter/Releasable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(Lio/flutter/plugins/webviewflutter/Releasable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->value:Lio/flutter/plugins/webviewflutter/Releasable;

    return-void
.end method


# virtual methods
.method get()Lio/flutter/plugins/webviewflutter/Releasable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->value:Lio/flutter/plugins/webviewflutter/Releasable;

    return-object v0
.end method

.method release()V
    .locals 1

    .line 93
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->value:Lio/flutter/plugins/webviewflutter/Releasable;

    if-eqz v0, :cond_0

    .line 94
    invoke-interface {v0}, Lio/flutter/plugins/webviewflutter/Releasable;->release()V

    :cond_0
    const/4 v0, 0x0

    .line 96
    iput-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->value:Lio/flutter/plugins/webviewflutter/Releasable;

    return-void
.end method

.method set(Lio/flutter/plugins/webviewflutter/Releasable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 83
    invoke-virtual {p0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    .line 84
    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->value:Lio/flutter/plugins/webviewflutter/Releasable;

    return-void
.end method
