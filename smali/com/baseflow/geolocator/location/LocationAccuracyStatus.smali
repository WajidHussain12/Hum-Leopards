.class public final enum Lcom/baseflow/geolocator/location/LocationAccuracyStatus;
.super Ljava/lang/Enum;
.source "LocationAccuracyStatus.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/baseflow/geolocator/location/LocationAccuracyStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

.field public static final enum precise:Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

.field public static final enum reduced:Lcom/baseflow/geolocator/location/LocationAccuracyStatus;


# direct methods
.method private static synthetic $values()[Lcom/baseflow/geolocator/location/LocationAccuracyStatus;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    .line 3
    sget-object v1, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;->reduced:Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;->precise:Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5
    new-instance v0, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    const-string v1, "reduced"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;->reduced:Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    .line 8
    new-instance v0, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    const-string v1, "precise"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;->precise:Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    .line 3
    invoke-static {}, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;->$values()[Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    move-result-object v0

    sput-object v0, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;->$VALUES:[Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/baseflow/geolocator/location/LocationAccuracyStatus;
    .locals 1

    .line 3
    const-class v0, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    return-object p0
.end method

.method public static values()[Lcom/baseflow/geolocator/location/LocationAccuracyStatus;
    .locals 1

    .line 3
    sget-object v0, Lcom/baseflow/geolocator/location/LocationAccuracyStatus;->$VALUES:[Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    invoke-virtual {v0}, [Lcom/baseflow/geolocator/location/LocationAccuracyStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/baseflow/geolocator/location/LocationAccuracyStatus;

    return-object v0
.end method
