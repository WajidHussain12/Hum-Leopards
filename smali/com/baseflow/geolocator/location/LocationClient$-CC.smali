.class public final synthetic Lcom/baseflow/geolocator/location/LocationClient$-CC;
.super Ljava/lang/Object;
.source "LocationClient.java"


# direct methods
.method public static $default$checkLocationService(Lcom/baseflow/geolocator/location/LocationClient;Landroid/content/Context;)Z
    .locals 2
    .param p0, "_this"    # Lcom/baseflow/geolocator/location/LocationClient;

    const-string v0, "location"

    .line 25
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    const-string v0, "gps"

    .line 26
    invoke-virtual {p1, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "network"

    .line 27
    invoke-virtual {p1, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p1

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
