.class public Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;
.super Ljava/lang/Object;
.source "ForegroundNotificationOptions.java"


# instance fields
.field private final enableWakeLock:Z

.field private final enableWifiLock:Z

.field private final notificationIcon:Lcom/baseflow/geolocator/location/AndroidIconResource;

.field private final notificationText:Ljava/lang/String;

.field private final notificationTitle:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/baseflow/geolocator/location/AndroidIconResource;ZZ)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->notificationTitle:Ljava/lang/String;

    .line 44
    iput-object p2, p0, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->notificationText:Ljava/lang/String;

    .line 45
    iput-object p3, p0, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->notificationIcon:Lcom/baseflow/geolocator/location/AndroidIconResource;

    .line 46
    iput-boolean p4, p0, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->enableWifiLock:Z

    .line 47
    iput-boolean p5, p0, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->enableWakeLock:Z

    return-void
.end method

.method public static parseArguments(Ljava/util/Map;)Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "notificationIcon"

    .line 28
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {v0}, Lcom/baseflow/geolocator/location/AndroidIconResource;->parseArguments(Ljava/util/Map;)Lcom/baseflow/geolocator/location/AndroidIconResource;

    move-result-object v4

    const-string v0, "notificationTitle"

    .line 29
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    const-string v0, "notificationText"

    .line 30
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    const-string v0, "enableWifiLock"

    .line 31
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    const-string v1, "enableWakeLock"

    .line 32
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    .line 34
    new-instance v7, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;

    .line 38
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    .line 39
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/baseflow/geolocator/location/AndroidIconResource;ZZ)V

    return-object v7
.end method


# virtual methods
.method public getNotificationIcon()Lcom/baseflow/geolocator/location/AndroidIconResource;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->notificationIcon:Lcom/baseflow/geolocator/location/AndroidIconResource;

    return-object v0
.end method

.method public getNotificationText()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->notificationText:Ljava/lang/String;

    return-object v0
.end method

.method public getNotificationTitle()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->notificationTitle:Ljava/lang/String;

    return-object v0
.end method

.method public isEnableWakeLock()Z
    .locals 1

    .line 67
    iget-boolean v0, p0, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->enableWakeLock:Z

    return v0
.end method

.method public isEnableWifiLock()Z
    .locals 1

    .line 63
    iget-boolean v0, p0, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->enableWifiLock:Z

    return v0
.end method
