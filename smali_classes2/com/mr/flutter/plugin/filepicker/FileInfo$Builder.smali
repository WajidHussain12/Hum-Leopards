.class public Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;
.super Ljava/lang/Object;
.source "FileInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mr/flutter/plugin/filepicker/FileInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private bytes:[B

.field private name:Ljava/lang/String;

.field private path:Ljava/lang/String;

.field private size:J

.field private uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/mr/flutter/plugin/filepicker/FileInfo;
    .locals 8

    .line 57
    new-instance v7, Lcom/mr/flutter/plugin/filepicker/FileInfo;

    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;->path:Ljava/lang/String;

    iget-object v2, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;->name:Ljava/lang/String;

    iget-object v3, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;->uri:Landroid/net/Uri;

    iget-wide v4, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;->size:J

    iget-object v6, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;->bytes:[B

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/mr/flutter/plugin/filepicker/FileInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;J[B)V

    return-object v7
.end method

.method public withData([B)Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;->bytes:[B

    return-object p0
.end method

.method public withName(Ljava/lang/String;)Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;->name:Ljava/lang/String;

    return-object p0
.end method

.method public withPath(Ljava/lang/String;)Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;->path:Ljava/lang/String;

    return-object p0
.end method

.method public withSize(J)Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;
    .locals 0

    .line 42
    iput-wide p1, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;->size:J

    return-object p0
.end method

.method public withUri(Landroid/net/Uri;)Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;->uri:Landroid/net/Uri;

    return-object p0
.end method
