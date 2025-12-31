.class final Lio/scer/pdfx/Messages$updateTexture$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Messages.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/scer/pdfx/Messages;->updateTexture(Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;Ldev/flutter/pigeon/Pigeon$Result;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroid/view/Surface;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroid/view/Surface;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $bmp:Landroid/graphics/Bitmap;

.field final synthetic $destX:I

.field final synthetic $destY:I

.field final synthetic $height:I

.field final synthetic $width:I


# direct methods
.method constructor <init>(IIIILandroid/graphics/Bitmap;)V
    .locals 0

    iput p1, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$destX:I

    iput p2, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$destY:I

    iput p3, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$width:I

    iput p4, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$height:I

    iput-object p5, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$bmp:Landroid/graphics/Bitmap;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 258
    check-cast p1, Landroid/view/Surface;

    invoke-virtual {p0, p1}, Lio/scer/pdfx/Messages$updateTexture$1$1;->invoke(Landroid/view/Surface;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Landroid/view/Surface;)V
    .locals 5

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 259
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$destX:I

    iget v2, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$destY:I

    iget v3, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$width:I

    iget v4, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$height:I

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p1, v0}, Landroid/view/Surface;->lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;

    move-result-object v0

    .line 261
    iget-object v1, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$bmp:Landroid/graphics/Bitmap;

    iget v2, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$destX:I

    int-to-float v2, v2

    iget v3, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$destY:I

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 262
    iget-object v1, p0, Lio/scer/pdfx/Messages$updateTexture$1$1;->$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 264
    invoke-virtual {p1, v0}, Landroid/view/Surface;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    return-void
.end method
