.class public Lcom/mr/flutter/plugin/filepicker/FileInfo;
.super Ljava/lang/Object;
.source "FileInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mr/flutter/plugin/filepicker/FileInfo$Builder;
    }
.end annotation


# instance fields
.field final bytes:[B

.field final name:Ljava/lang/String;

.field final path:Ljava/lang/String;

.field final size:J

.field final uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;J[B)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo;->path:Ljava/lang/String;

    .line 17
    iput-object p2, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo;->name:Ljava/lang/String;

    .line 18
    iput-wide p4, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo;->size:J

    .line 19
    iput-object p6, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo;->bytes:[B

    .line 20
    iput-object p3, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo;->uri:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public toMap()Ljava/util/HashMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 64
    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo;->path:Ljava/lang/String;

    const-string v2, "path"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo;->name:Ljava/lang/String;

    const-string v2, "name"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    iget-wide v1, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo;->size:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "size"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo;->bytes:[B

    const-string v2, "bytes"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FileInfo;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "identifier"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
