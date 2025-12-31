.class Lio/flutter/plugins/googlemaps/GoogleMapController$1;
.super Ljava/lang/Object;
.source "GoogleMapController.java"

# interfaces
.implements Lcom/google/android/gms/maps/GoogleMap$OnMapLoadedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/flutter/plugins/googlemaps/GoogleMapController;->invalidateMapIfNeeded()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/flutter/plugins/googlemaps/GoogleMapController;


# direct methods
.method constructor <init>(Lio/flutter/plugins/googlemaps/GoogleMapController;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lio/flutter/plugins/googlemaps/GoogleMapController$1;->this$0:Lio/flutter/plugins/googlemaps/GoogleMapController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onMapLoaded$0$io-flutter-plugins-googlemaps-GoogleMapController$1()V
    .locals 1

    .line 169
    iget-object v0, p0, Lio/flutter/plugins/googlemaps/GoogleMapController$1;->this$0:Lio/flutter/plugins/googlemaps/GoogleMapController;

    invoke-static {v0}, Lio/flutter/plugins/googlemaps/GoogleMapController;->access$200(Lio/flutter/plugins/googlemaps/GoogleMapController;)Lcom/google/android/gms/maps/MapView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 170
    iget-object v0, p0, Lio/flutter/plugins/googlemaps/GoogleMapController$1;->this$0:Lio/flutter/plugins/googlemaps/GoogleMapController;

    invoke-static {v0}, Lio/flutter/plugins/googlemaps/GoogleMapController;->access$200(Lio/flutter/plugins/googlemaps/GoogleMapController;)Lcom/google/android/gms/maps/MapView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/maps/MapView;->invalidate()V

    :cond_0
    return-void
.end method

.method public synthetic lambda$onMapLoaded$1$io-flutter-plugins-googlemaps-GoogleMapController$1()V
    .locals 1

    .line 167
    new-instance v0, Lio/flutter/plugins/googlemaps/GoogleMapController$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lio/flutter/plugins/googlemaps/GoogleMapController$1$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugins/googlemaps/GoogleMapController$1;)V

    invoke-static {v0}, Lio/flutter/plugins/googlemaps/GoogleMapController;->access$100(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onMapLoaded()V
    .locals 2

    .line 164
    iget-object v0, p0, Lio/flutter/plugins/googlemaps/GoogleMapController$1;->this$0:Lio/flutter/plugins/googlemaps/GoogleMapController;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/flutter/plugins/googlemaps/GoogleMapController;->access$002(Lio/flutter/plugins/googlemaps/GoogleMapController;Z)Z

    .line 165
    new-instance v0, Lio/flutter/plugins/googlemaps/GoogleMapController$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lio/flutter/plugins/googlemaps/GoogleMapController$1$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugins/googlemaps/GoogleMapController$1;)V

    invoke-static {v0}, Lio/flutter/plugins/googlemaps/GoogleMapController;->access$100(Ljava/lang/Runnable;)V

    return-void
.end method
