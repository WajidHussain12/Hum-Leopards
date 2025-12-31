.class public final Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;
.super Ljava/lang/Object;
.source "MethodCallHandlerImpl.kt"

# interfaces
.implements Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0004R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;",
        "Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "getContext",
        "()Landroid/content/Context;",
        "setContext",
        "mToast",
        "Landroid/widget/Toast;",
        "onMethodCall",
        "",
        "call",
        "Lio/flutter/plugin/common/MethodCall;",
        "result",
        "Lio/flutter/plugin/common/MethodChannel$Result;",
        "fluttertoast_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private mToast:Landroid/widget/Toast;


# direct methods
.method public static synthetic $r8$lambda$26QSoSGgH2ZT3SYObjPtRkSG9_E(Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;)V
    .locals 0

    invoke-static {p0}, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->onMethodCall$lambda$0(Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->context:Landroid/content/Context;

    return-void
.end method

.method public static final synthetic access$setMToast$p(Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;Landroid/widget/Toast;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    return-void
.end method

.method private static final onMethodCall$lambda$0(Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 100
    iget-object p0, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 1

    .line 22
    iget-object v0, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->context:Landroid/content/Context;

    return-object v0
.end method

.method public onMethodCall(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 12

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "result"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    iget-object v0, p1, Lio/flutter/plugin/common/MethodCall;->method:Ljava/lang/String;

    const-string v1, "showToast"

    .line 28
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    .line 119
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v1, :cond_10

    const-string v0, "msg"

    .line 29
    invoke-virtual {p1, v0}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "length"

    .line 30
    invoke-virtual {p1, v1}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "gravity"

    .line 31
    invoke-virtual {p1, v4}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "bgcolor"

    .line 32
    invoke-virtual {p1, v5}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    const-string v6, "textcolor"

    .line 33
    invoke-virtual {p1, v6}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    const-string v7, "fontSize"

    .line 34
    invoke-virtual {p1, v7}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    const-string v7, "top"

    .line 37
    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    const/16 v8, 0x11

    const/16 v9, 0x30

    if-eqz v7, :cond_0

    const/16 v4, 0x30

    goto :goto_0

    :cond_0
    const-string v7, "center"

    .line 38
    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/16 v4, 0x11

    goto :goto_0

    :cond_1
    const/16 v4, 0x50

    :goto_0
    const-string v7, "long"

    .line 42
    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/16 v7, 0x1f

    if-eqz v5, :cond_6

    .line 48
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v10, v7, :cond_6

    .line 49
    iget-object v10, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->context:Landroid/content/Context;

    const-string v11, "layout_inflater"

    invoke-virtual {v10, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    const-string v11, "null cannot be cast to non-null type android.view.LayoutInflater"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Landroid/view/LayoutInflater;

    sget v11, Lio/github/ponnamkarthik/toast/fluttertoast/R$layout;->toast_custom:I

    invoke-virtual {v10, v11, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 50
    sget v10, Lio/github/ponnamkarthik/toast/fluttertoast/R$id;->text:I

    invoke-virtual {v3, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    .line 51
    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x15

    if-lt v0, v11, :cond_2

    .line 54
    iget-object v0, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->context:Landroid/content/Context;

    sget v11, Lio/github/ponnamkarthik/toast/fluttertoast/R$drawable;->corner:I

    invoke-virtual {v0, v11}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v11, "{\n                      \u2026)!!\n                    }"

    .line 53
    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    .line 56
    :cond_2
    iget-object v0, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v11, Lio/github/ponnamkarthik/toast/fluttertoast/R$drawable;->corner:I

    invoke-virtual {v0, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v11, "{\n                      \u2026er)\n                    }"

    .line 55
    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    :goto_1
    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    sget-object v11, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v5, v11}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 59
    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p1, :cond_3

    .line 61
    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-virtual {v10, p1}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_3
    if-eqz v6, :cond_4

    .line 64
    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {v10, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 66
    :cond_4
    new-instance p1, Landroid/widget/Toast;

    iget-object v0, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    .line 67
    invoke-virtual {p1, v1}, Landroid/widget/Toast;->setDuration(I)V

    .line 68
    iget-object p1, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    if-nez p1, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {p1, v3}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    goto :goto_2

    .line 70
    :cond_6
    iget-object v5, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->context:Landroid/content/Context;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v5, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    .line 71
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v0, v7, :cond_9

    .line 73
    :try_start_0
    iget-object v0, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/widget/Toast;->getView()Landroid/view/View;

    move-result-object v3

    :cond_7
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v0, 0x102000b

    invoke-virtual {v3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "mToast?.view!!.findViewById(android.R.id.message)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    if-eqz p1, :cond_8

    .line 75
    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_8
    if-eqz v6, :cond_9

    .line 78
    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    nop

    .line 85
    :cond_9
    :goto_2
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt p1, v7, :cond_c

    const/4 p1, 0x0

    if-eq v4, v8, :cond_b

    const/16 v0, 0x64

    if-eq v4, v9, :cond_a

    .line 94
    iget-object v1, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    if-eqz v1, :cond_c

    invoke-virtual {v1, v4, p1, v0}, Landroid/widget/Toast;->setGravity(III)V

    goto :goto_3

    .line 91
    :cond_a
    iget-object v1, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    if-eqz v1, :cond_c

    invoke-virtual {v1, v4, p1, v0}, Landroid/widget/Toast;->setGravity(III)V

    goto :goto_3

    .line 88
    :cond_b
    iget-object v0, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    if-eqz v0, :cond_c

    invoke-virtual {v0, v4, p1, p1}, Landroid/widget/Toast;->setGravity(III)V

    .line 99
    :cond_c
    :goto_3
    iget-object p1, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->context:Landroid/content/Context;

    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_d

    const-string v0, "null cannot be cast to non-null type android.app.Activity"

    .line 100
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl$$ExternalSyntheticLambda0;-><init>(Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_4

    .line 102
    :cond_d
    iget-object p1, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 104
    :cond_e
    :goto_4
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_f

    .line 105
    iget-object p1, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    if-eqz p1, :cond_f

    new-instance v0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl$onMethodCall$2;

    invoke-direct {v0, p0}, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl$onMethodCall$2;-><init>(Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;)V

    check-cast v0, Landroid/widget/Toast$Callback;

    invoke-virtual {p1, v0}, Landroid/widget/Toast;->addCallback(Landroid/widget/Toast$Callback;)V

    .line 112
    :cond_f
    invoke-interface {p2, v2}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    goto :goto_5

    :cond_10
    const-string p1, "cancel"

    .line 114
    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 115
    iget-object p1, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    if-eqz p1, :cond_12

    if-eqz p1, :cond_11

    .line 116
    invoke-virtual {p1}, Landroid/widget/Toast;->cancel()V

    .line 117
    :cond_11
    iput-object v3, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->mToast:Landroid/widget/Toast;

    .line 119
    :cond_12
    invoke-interface {p2, v2}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    goto :goto_5

    .line 121
    :cond_13
    invoke-interface {p2}, Lio/flutter/plugin/common/MethodChannel$Result;->notImplemented()V

    :goto_5
    return-void
.end method

.method public final setContext(Landroid/content/Context;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    iput-object p1, p0, Lio/github/ponnamkarthik/toast/fluttertoast/MethodCallHandlerImpl;->context:Landroid/content/Context;

    return-void
.end method
