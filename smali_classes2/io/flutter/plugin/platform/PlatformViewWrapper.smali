.class Lio/flutter/plugin/platform/PlatformViewWrapper;
.super Landroid/widget/FrameLayout;
.source "PlatformViewWrapper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "PlatformViewWrapper"


# instance fields
.field activeFocusListener:Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;

.field private bufferHeight:I

.field private bufferWidth:I

.field private final frameConsumedListener:Lio/flutter/view/TextureRegistry$OnFrameConsumedListener;

.field private left:I

.field private final pendingFramesCount:Ljava/util/concurrent/atomic/AtomicLong;

.field private prevLeft:I

.field private prevTop:I

.field private shouldRecreateSurfaceForLowMemory:Z

.field private surface:Landroid/view/Surface;

.field private top:I

.field private touchProcessor:Lio/flutter/embedding/android/AndroidTouchProcessor;

.field private final trimMemoryListener:Lio/flutter/view/TextureRegistry$OnTrimMemoryListener;

.field private tx:Landroid/graphics/SurfaceTexture;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 114
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 60
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v0, 0x0

    invoke-direct {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->pendingFramesCount:Ljava/util/concurrent/atomic/AtomicLong;

    .line 62
    new-instance p1, Lio/flutter/plugin/platform/PlatformViewWrapper$1;

    invoke-direct {p1, p0}, Lio/flutter/plugin/platform/PlatformViewWrapper$1;-><init>(Lio/flutter/plugin/platform/PlatformViewWrapper;)V

    iput-object p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->frameConsumedListener:Lio/flutter/view/TextureRegistry$OnFrameConsumedListener;

    const/4 p1, 0x0

    .line 72
    iput-boolean p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->shouldRecreateSurfaceForLowMemory:Z

    .line 73
    new-instance v0, Lio/flutter/plugin/platform/PlatformViewWrapper$2;

    invoke-direct {v0, p0}, Lio/flutter/plugin/platform/PlatformViewWrapper$2;-><init>(Lio/flutter/plugin/platform/PlatformViewWrapper;)V

    iput-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->trimMemoryListener:Lio/flutter/view/TextureRegistry$OnTrimMemoryListener;

    .line 115
    invoke-virtual {p0, p1}, Lio/flutter/plugin/platform/PlatformViewWrapper;->setWillNotDraw(Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/flutter/view/TextureRegistry$SurfaceTextureEntry;)V
    .locals 0

    .line 120
    invoke-direct {p0, p1}, Lio/flutter/plugin/platform/PlatformViewWrapper;-><init>(Landroid/content/Context;)V

    .line 121
    iget-object p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->frameConsumedListener:Lio/flutter/view/TextureRegistry$OnFrameConsumedListener;

    invoke-interface {p2, p1}, Lio/flutter/view/TextureRegistry$SurfaceTextureEntry;->setOnFrameConsumedListener(Lio/flutter/view/TextureRegistry$OnFrameConsumedListener;)V

    .line 122
    iget-object p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->trimMemoryListener:Lio/flutter/view/TextureRegistry$OnTrimMemoryListener;

    invoke-interface {p2, p1}, Lio/flutter/view/TextureRegistry$SurfaceTextureEntry;->setOnTrimMemoryListener(Lio/flutter/view/TextureRegistry$OnTrimMemoryListener;)V

    .line 123
    invoke-interface {p2}, Lio/flutter/view/TextureRegistry$SurfaceTextureEntry;->surfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/flutter/plugin/platform/PlatformViewWrapper;->setTexture(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method

.method static synthetic access$000(Lio/flutter/plugin/platform/PlatformViewWrapper;)Ljava/util/concurrent/atomic/AtomicLong;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->pendingFramesCount:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static synthetic access$102(Lio/flutter/plugin/platform/PlatformViewWrapper;Z)Z
    .locals 0

    .line 46
    iput-boolean p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->shouldRecreateSurfaceForLowMemory:Z

    return p1
.end method

.method private onFrameProduced()V
    .locals 2

    .line 91
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ne v0, v1, :cond_0

    .line 92
    iget-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->pendingFramesCount:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    :cond_0
    return-void
.end method

.method private recreateSurfaceIfNeeded()V
    .locals 1

    .line 97
    iget-boolean v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->shouldRecreateSurfaceForLowMemory:Z

    if-eqz v0, :cond_1

    .line 98
    iget-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_0

    .line 99
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 101
    :cond_0
    iget-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->tx:Landroid/graphics/SurfaceTexture;

    invoke-virtual {p0, v0}, Lio/flutter/plugin/platform/PlatformViewWrapper;->createSurface(Landroid/graphics/SurfaceTexture;)Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->surface:Landroid/view/Surface;

    const/4 v0, 0x0

    .line 102
    iput-boolean v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->shouldRecreateSurfaceForLowMemory:Z

    :cond_1
    return-void
.end method

.method private shouldDrawToSurfaceNow()Z
    .locals 6

    .line 107
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x1d

    if-ne v0, v2, :cond_1

    .line 108
    iget-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->pendingFramesCount:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method


# virtual methods
.method protected createSurface(Landroid/graphics/SurfaceTexture;)Landroid/view/Surface;
    .locals 1

    .line 182
    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    return-object v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 274
    iget-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->surface:Landroid/view/Surface;

    const-string v1, "PlatformViewWrapper"

    if-nez v0, :cond_0

    .line 275
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V

    const-string p1, "Platform view cannot be composed without a surface."

    .line 276
    invoke-static {v1, p1}, Lio/flutter/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 279
    :cond_0
    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "Invalid surface. The platform view cannot be displayed."

    .line 280
    invoke-static {v1, p1}, Lio/flutter/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 283
    :cond_1
    iget-object p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->tx:Landroid/graphics/SurfaceTexture;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->isReleased()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    .line 291
    :cond_2
    invoke-direct {p0}, Lio/flutter/plugin/platform/PlatformViewWrapper;->shouldDrawToSurfaceNow()Z

    move-result p1

    if-nez p1, :cond_3

    .line 293
    invoke-virtual {p0}, Lio/flutter/plugin/platform/PlatformViewWrapper;->invalidate()V

    goto :goto_0

    .line 297
    :cond_3
    invoke-direct {p0}, Lio/flutter/plugin/platform/PlatformViewWrapper;->recreateSurfaceIfNeeded()V

    .line 300
    iget-object p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->surface:Landroid/view/Surface;

    invoke-virtual {p1}, Landroid/view/Surface;->lockHardwareCanvas()Landroid/graphics/Canvas;

    move-result-object p1

    const/4 v0, 0x0

    .line 304
    :try_start_0
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 305
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V

    .line 306
    invoke-direct {p0}, Lio/flutter/plugin/platform/PlatformViewWrapper;->onFrameProduced()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 308
    iget-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->surface:Landroid/view/Surface;

    invoke-virtual {v0, p1}, Landroid/view/Surface;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :goto_0
    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->surface:Landroid/view/Surface;

    invoke-virtual {v1, p1}, Landroid/view/Surface;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    .line 309
    throw v0

    :cond_4
    :goto_1
    const-string p1, "Invalid texture. The platform view cannot be displayed."

    .line 284
    invoke-static {v1, p1}, Lio/flutter/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getBufferHeight()I
    .locals 1

    .line 224
    iget v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->bufferHeight:I

    return v0
.end method

.method public getBufferWidth()I
    .locals 1

    .line 219
    iget v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->bufferWidth:I

    return v0
.end method

.method public getTexture()Landroid/graphics/SurfaceTexture;
    .locals 1

    .line 188
    iget-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->tx:Landroid/graphics/SurfaceTexture;

    return-object v0
.end method

.method public invalidateChildInParent([ILandroid/graphics/Rect;)Landroid/view/ViewParent;
    .locals 0

    .line 267
    invoke-virtual {p0}, Lio/flutter/plugin/platform/PlatformViewWrapper;->invalidate()V

    .line 268
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->invalidateChildInParent([ILandroid/graphics/Rect;)Landroid/view/ViewParent;

    move-result-object p1

    return-object p1
.end method

.method public onDescendantInvalidated(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 261
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onDescendantInvalidated(Landroid/view/View;Landroid/view/View;)V

    .line 262
    invoke-virtual {p0}, Lio/flutter/plugin/platform/PlatformViewWrapper;->invalidate()V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 316
    iget-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->touchProcessor:Lio/flutter/embedding/android/AndroidTouchProcessor;

    if-nez v0, :cond_0

    .line 317
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 319
    :cond_0
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 320
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    .line 335
    iget v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->left:I

    int-to-float v1, v1

    iget v2, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->top:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    .line 329
    :cond_1
    iget v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->prevLeft:I

    int-to-float v1, v1

    iget v2, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->prevTop:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 330
    iget v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->left:I

    iput v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->prevLeft:I

    .line 331
    iget v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->top:I

    iput v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->prevTop:I

    goto :goto_0

    .line 322
    :cond_2
    iget v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->left:I

    iput v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->prevLeft:I

    .line 323
    iget v2, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->top:I

    iput v2, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->prevTop:I

    int-to-float v1, v1

    int-to-float v2, v2

    .line 324
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 338
    :goto_0
    iget-object v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->touchProcessor:Lio/flutter/embedding/android/AndroidTouchProcessor;

    invoke-virtual {v1, p1, v0}, Lio/flutter/embedding/android/AndroidTouchProcessor;->onTouchEvent(Landroid/view/MotionEvent;Landroid/graphics/Matrix;)Z

    move-result p1

    return p1
.end method

.method public release()V
    .locals 2

    const/4 v0, 0x0

    .line 230
    iput-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->tx:Landroid/graphics/SurfaceTexture;

    .line 231
    iget-object v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->surface:Landroid/view/Surface;

    if-eqz v1, :cond_0

    .line 232
    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    .line 233
    iput-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->surface:Landroid/view/Surface;

    :cond_0
    return-void
.end method

.method public requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 3

    const/4 v0, 0x0

    .line 244
    invoke-virtual {p0, v0}, Lio/flutter/plugin/platform/PlatformViewWrapper;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 246
    invoke-virtual {v1}, Landroid/view/View;->getImportantForAccessibility()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    return v0

    .line 254
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1
.end method

.method public setBufferSize(II)V
    .locals 1

    .line 210
    iput p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->bufferWidth:I

    .line 211
    iput p2, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->bufferHeight:I

    .line 212
    iget-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->tx:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_0

    .line 213
    invoke-virtual {v0, p1, p2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    :cond_0
    return-void
.end method

.method public setLayoutParams(Landroid/widget/FrameLayout$LayoutParams;)V
    .locals 1

    .line 197
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    iget v0, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->left:I

    .line 200
    iget p1, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->top:I

    return-void
.end method

.method public setOnDescendantFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V
    .locals 2

    .line 342
    invoke-virtual {p0}, Lio/flutter/plugin/platform/PlatformViewWrapper;->unsetOnDescendantFocusChangeListener()V

    .line 343
    invoke-virtual {p0}, Lio/flutter/plugin/platform/PlatformViewWrapper;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 344
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->activeFocusListener:Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;

    if-nez v1, :cond_0

    .line 345
    new-instance v1, Lio/flutter/plugin/platform/PlatformViewWrapper$3;

    invoke-direct {v1, p0, p1}, Lio/flutter/plugin/platform/PlatformViewWrapper$3;-><init>(Lio/flutter/plugin/platform/PlatformViewWrapper;Landroid/view/View$OnFocusChangeListener;)V

    iput-object v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->activeFocusListener:Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;

    .line 353
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalFocusChangeListener(Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;)V

    :cond_0
    return-void
.end method

.method public setTexture(Landroid/graphics/SurfaceTexture;)V
    .locals 2

    .line 148
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    const-string p1, "PlatformViewWrapper"

    const-string v0, "Platform views cannot be displayed below API level 23. You can prevent this issue by setting `minSdkVersion: 23` in build.gradle."

    .line 149
    invoke-static {p1, v0}, Lio/flutter/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 156
    :cond_0
    iput-object p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->tx:Landroid/graphics/SurfaceTexture;

    .line 158
    iget v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->bufferWidth:I

    if-lez v0, :cond_1

    iget v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->bufferHeight:I

    if-lez v1, :cond_1

    .line 159
    invoke-virtual {p1, v0, v1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 162
    :cond_1
    iget-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_2

    .line 163
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 165
    :cond_2
    invoke-virtual {p0, p1}, Lio/flutter/plugin/platform/PlatformViewWrapper;->createSurface(Landroid/graphics/SurfaceTexture;)Landroid/view/Surface;

    move-result-object p1

    iput-object p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->surface:Landroid/view/Surface;

    .line 170
    invoke-virtual {p1}, Landroid/view/Surface;->lockHardwareCanvas()Landroid/graphics/Canvas;

    move-result-object p1

    const/4 v0, 0x0

    .line 172
    :try_start_0
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 173
    invoke-direct {p0}, Lio/flutter/plugin/platform/PlatformViewWrapper;->onFrameProduced()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 175
    iget-object v0, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->surface:Landroid/view/Surface;

    invoke-virtual {v0, p1}, Landroid/view/Surface;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->surface:Landroid/view/Surface;

    invoke-virtual {v1, p1}, Landroid/view/Surface;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    .line 176
    throw v0
.end method

.method public setTouchProcessor(Lio/flutter/embedding/android/AndroidTouchProcessor;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->touchProcessor:Lio/flutter/embedding/android/AndroidTouchProcessor;

    return-void
.end method

.method public unsetOnDescendantFocusChangeListener()V
    .locals 3

    .line 358
    invoke-virtual {p0}, Lio/flutter/plugin/platform/PlatformViewWrapper;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 359
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->activeFocusListener:Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    .line 361
    iput-object v2, p0, Lio/flutter/plugin/platform/PlatformViewWrapper;->activeFocusListener:Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;

    .line 362
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalFocusChangeListener(Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;)V

    :cond_0
    return-void
.end method
