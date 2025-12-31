.class public final enum Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;
.super Ljava/lang/Enum;
.source "Messages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/pathprovider/Messages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "StorageDirectory"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

.field public static final enum alarms:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

.field public static final enum dcim:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

.field public static final enum documents:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

.field public static final enum downloads:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

.field public static final enum movies:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

.field public static final enum music:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

.field public static final enum notifications:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

.field public static final enum pictures:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

.field public static final enum podcasts:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

.field public static final enum ringtones:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

.field public static final enum root:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;


# instance fields
.field private index:I


# direct methods
.method private static synthetic $values()[Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;
    .locals 3

    const/16 v0, 0xb

    new-array v0, v0, [Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    .line 25
    sget-object v1, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->root:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->music:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->podcasts:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->ringtones:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->alarms:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->notifications:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->pictures:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->movies:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sget-object v1, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->downloads:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    sget-object v1, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->dcim:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const/16 v2, 0x9

    aput-object v1, v0, v2

    sget-object v1, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->documents:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const/16 v2, 0xa

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 26
    new-instance v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const-string v1, "root"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->root:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    .line 27
    new-instance v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const-string v1, "music"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->music:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    .line 28
    new-instance v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const-string v1, "podcasts"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->podcasts:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    .line 29
    new-instance v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const-string v1, "ringtones"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->ringtones:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    .line 30
    new-instance v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const-string v1, "alarms"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->alarms:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    .line 31
    new-instance v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const-string v1, "notifications"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->notifications:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    .line 32
    new-instance v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const-string v1, "pictures"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->pictures:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    .line 33
    new-instance v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const-string v1, "movies"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->movies:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    .line 34
    new-instance v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const-string v1, "downloads"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->downloads:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    .line 35
    new-instance v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const-string v1, "dcim"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->dcim:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    .line 36
    new-instance v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    const-string v1, "documents"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2, v2}, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->documents:Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    .line 25
    invoke-static {}, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->$values()[Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    move-result-object v0

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->$VALUES:[Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 40
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 41
    iput p3, p0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->index:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;
    .locals 1

    .line 25
    const-class v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    return-object p0
.end method

.method public static values()[Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;
    .locals 1

    .line 25
    sget-object v0, Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->$VALUES:[Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    invoke-virtual {v0}, [Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/flutter/plugins/pathprovider/Messages$StorageDirectory;

    return-object v0
.end method
