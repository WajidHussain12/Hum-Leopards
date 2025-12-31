.class Lio/flutter/plugins/pathprovider/Messages$PathProviderApiCodec;
.super Lio/flutter/plugin/common/StandardMessageCodec;
.source "Messages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/pathprovider/Messages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PathProviderApiCodec"
.end annotation


# static fields
.field public static final INSTANCE:Lio/flutter/plugins/pathprovider/Messages$PathProviderApiCodec;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    new-instance v0, Lio/flutter/plugins/pathprovider/Messages$PathProviderApiCodec;

    invoke-direct {v0}, Lio/flutter/plugins/pathprovider/Messages$PathProviderApiCodec;-><init>()V

    sput-object v0, Lio/flutter/plugins/pathprovider/Messages$PathProviderApiCodec;->INSTANCE:Lio/flutter/plugins/pathprovider/Messages$PathProviderApiCodec;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-void
.end method
