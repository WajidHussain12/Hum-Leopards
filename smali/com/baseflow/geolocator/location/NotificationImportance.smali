.class public final enum Lcom/baseflow/geolocator/location/NotificationImportance;
.super Ljava/lang/Enum;
.source "NotificationImportance.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/baseflow/geolocator/location/NotificationImportance;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/baseflow/geolocator/location/NotificationImportance;

.field public static final enum Default:Lcom/baseflow/geolocator/location/NotificationImportance;

.field public static final enum High:Lcom/baseflow/geolocator/location/NotificationImportance;

.field public static final enum Max:Lcom/baseflow/geolocator/location/NotificationImportance;


# direct methods
.method private static synthetic $values()[Lcom/baseflow/geolocator/location/NotificationImportance;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/baseflow/geolocator/location/NotificationImportance;

    .line 3
    sget-object v1, Lcom/baseflow/geolocator/location/NotificationImportance;->Default:Lcom/baseflow/geolocator/location/NotificationImportance;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/baseflow/geolocator/location/NotificationImportance;->High:Lcom/baseflow/geolocator/location/NotificationImportance;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/baseflow/geolocator/location/NotificationImportance;->Max:Lcom/baseflow/geolocator/location/NotificationImportance;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 4
    new-instance v0, Lcom/baseflow/geolocator/location/NotificationImportance;

    const-string v1, "Default"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/baseflow/geolocator/location/NotificationImportance;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/baseflow/geolocator/location/NotificationImportance;->Default:Lcom/baseflow/geolocator/location/NotificationImportance;

    .line 5
    new-instance v0, Lcom/baseflow/geolocator/location/NotificationImportance;

    const-string v1, "High"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/baseflow/geolocator/location/NotificationImportance;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/baseflow/geolocator/location/NotificationImportance;->High:Lcom/baseflow/geolocator/location/NotificationImportance;

    .line 6
    new-instance v0, Lcom/baseflow/geolocator/location/NotificationImportance;

    const-string v1, "Max"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/baseflow/geolocator/location/NotificationImportance;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/baseflow/geolocator/location/NotificationImportance;->Max:Lcom/baseflow/geolocator/location/NotificationImportance;

    .line 3
    invoke-static {}, Lcom/baseflow/geolocator/location/NotificationImportance;->$values()[Lcom/baseflow/geolocator/location/NotificationImportance;

    move-result-object v0

    sput-object v0, Lcom/baseflow/geolocator/location/NotificationImportance;->$VALUES:[Lcom/baseflow/geolocator/location/NotificationImportance;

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

.method public static valueOf(Ljava/lang/String;)Lcom/baseflow/geolocator/location/NotificationImportance;
    .locals 1

    .line 3
    const-class v0, Lcom/baseflow/geolocator/location/NotificationImportance;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/baseflow/geolocator/location/NotificationImportance;

    return-object p0
.end method

.method public static values()[Lcom/baseflow/geolocator/location/NotificationImportance;
    .locals 1

    .line 3
    sget-object v0, Lcom/baseflow/geolocator/location/NotificationImportance;->$VALUES:[Lcom/baseflow/geolocator/location/NotificationImportance;

    invoke-virtual {v0}, [Lcom/baseflow/geolocator/location/NotificationImportance;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/baseflow/geolocator/location/NotificationImportance;

    return-object v0
.end method
