.class Lio/flutter/plugins/googlemaps/TileProviderController;
.super Ljava/lang/Object;
.source "TileProviderController.java"

# interfaces
.implements Lcom/google/android/gms/maps/model/TileProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/googlemaps/TileProviderController$Worker;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "TileProviderController"


# instance fields
.field private final handler:Landroid/os/Handler;

.field private final methodChannel:Lio/flutter/plugin/common/MethodChannel;

.field private final tileOverlayId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/flutter/plugin/common/MethodChannel;Ljava/lang/String;)V
    .locals 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/flutter/plugins/googlemaps/TileProviderController;->handler:Landroid/os/Handler;

    .line 26
    iput-object p2, p0, Lio/flutter/plugins/googlemaps/TileProviderController;->tileOverlayId:Ljava/lang/String;

    .line 27
    iput-object p1, p0, Lio/flutter/plugins/googlemaps/TileProviderController;->methodChannel:Lio/flutter/plugin/common/MethodChannel;

    return-void
.end method

.method static synthetic access$000(Lio/flutter/plugins/googlemaps/TileProviderController;)Landroid/os/Handler;
    .locals 0

    .line 17
    iget-object p0, p0, Lio/flutter/plugins/googlemaps/TileProviderController;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$100(Lio/flutter/plugins/googlemaps/TileProviderController;)Ljava/lang/String;
    .locals 0

    .line 17
    iget-object p0, p0, Lio/flutter/plugins/googlemaps/TileProviderController;->tileOverlayId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lio/flutter/plugins/googlemaps/TileProviderController;)Lio/flutter/plugin/common/MethodChannel;
    .locals 0

    .line 17
    iget-object p0, p0, Lio/flutter/plugins/googlemaps/TileProviderController;->methodChannel:Lio/flutter/plugin/common/MethodChannel;

    return-object p0
.end method


# virtual methods
.method public getTile(III)Lcom/google/android/gms/maps/model/Tile;
    .locals 1

    .line 32
    new-instance v0, Lio/flutter/plugins/googlemaps/TileProviderController$Worker;

    invoke-direct {v0, p0, p1, p2, p3}, Lio/flutter/plugins/googlemaps/TileProviderController$Worker;-><init>(Lio/flutter/plugins/googlemaps/TileProviderController;III)V

    .line 33
    invoke-virtual {v0}, Lio/flutter/plugins/googlemaps/TileProviderController$Worker;->getTile()Lcom/google/android/gms/maps/model/Tile;

    move-result-object p1

    return-object p1
.end method
