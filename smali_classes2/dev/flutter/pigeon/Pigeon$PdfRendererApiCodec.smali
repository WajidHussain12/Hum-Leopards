.class Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;
.super Lio/flutter/plugin/common/StandardMessageCodec;
.source "Pigeon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flutter/pigeon/Pigeon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PdfRendererApiCodec"
.end annotation


# static fields
.field public static final INSTANCE:Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 859
    new-instance v0, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;

    invoke-direct {v0}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;-><init>()V

    sput-object v0, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->INSTANCE:Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 861
    invoke-direct {p0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-void
.end method


# virtual methods
.method protected readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;
    .locals 0

    packed-switch p1, :pswitch_data_0

    .line 903
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->readValueOfType(BLjava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 900
    :pswitch_0
    invoke-virtual {p0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;

    move-result-object p1

    return-object p1

    .line 897
    :pswitch_1
    invoke-virtual {p0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon$UnregisterTextureMessage;->fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$UnregisterTextureMessage;

    move-result-object p1

    return-object p1

    .line 894
    :pswitch_2
    invoke-virtual {p0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon$ResizeTextureMessage;->fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$ResizeTextureMessage;

    move-result-object p1

    return-object p1

    .line 891
    :pswitch_3
    invoke-virtual {p0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon$RenderPageReply;->fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$RenderPageReply;

    move-result-object p1

    return-object p1

    .line 888
    :pswitch_4
    invoke-virtual {p0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$RenderPageMessage;

    move-result-object p1

    return-object p1

    .line 885
    :pswitch_5
    invoke-virtual {p0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon$RegisterTextureReply;->fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$RegisterTextureReply;

    move-result-object p1

    return-object p1

    .line 882
    :pswitch_6
    invoke-virtual {p0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon$OpenReply;->fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$OpenReply;

    move-result-object p1

    return-object p1

    .line 879
    :pswitch_7
    invoke-virtual {p0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon$OpenPathMessage;->fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$OpenPathMessage;

    move-result-object p1

    return-object p1

    .line 876
    :pswitch_8
    invoke-virtual {p0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon$OpenDataMessage;->fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$OpenDataMessage;

    move-result-object p1

    return-object p1

    .line 873
    :pswitch_9
    invoke-virtual {p0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon$IdMessage;->fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$IdMessage;

    move-result-object p1

    return-object p1

    .line 870
    :pswitch_a
    invoke-virtual {p0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon$GetPageReply;->fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$GetPageReply;

    move-result-object p1

    return-object p1

    .line 867
    :pswitch_b
    invoke-virtual {p0, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->readValue(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->fromMap(Ljava/util/Map;)Ldev/flutter/pigeon/Pigeon$GetPageMessage;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch -0x80
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V
    .locals 1

    .line 909
    instance-of v0, p2, Ldev/flutter/pigeon/Pigeon$GetPageMessage;

    if-eqz v0, :cond_0

    const/16 v0, 0x80

    .line 910
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 911
    check-cast p2, Ldev/flutter/pigeon/Pigeon$GetPageMessage;

    invoke-virtual {p2}, Ldev/flutter/pigeon/Pigeon$GetPageMessage;->toMap()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 912
    :cond_0
    instance-of v0, p2, Ldev/flutter/pigeon/Pigeon$GetPageReply;

    if-eqz v0, :cond_1

    const/16 v0, 0x81

    .line 913
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 914
    check-cast p2, Ldev/flutter/pigeon/Pigeon$GetPageReply;

    invoke-virtual {p2}, Ldev/flutter/pigeon/Pigeon$GetPageReply;->toMap()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 915
    :cond_1
    instance-of v0, p2, Ldev/flutter/pigeon/Pigeon$IdMessage;

    if-eqz v0, :cond_2

    const/16 v0, 0x82

    .line 916
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 917
    check-cast p2, Ldev/flutter/pigeon/Pigeon$IdMessage;

    invoke-virtual {p2}, Ldev/flutter/pigeon/Pigeon$IdMessage;->toMap()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 918
    :cond_2
    instance-of v0, p2, Ldev/flutter/pigeon/Pigeon$OpenDataMessage;

    if-eqz v0, :cond_3

    const/16 v0, 0x83

    .line 919
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 920
    check-cast p2, Ldev/flutter/pigeon/Pigeon$OpenDataMessage;

    invoke-virtual {p2}, Ldev/flutter/pigeon/Pigeon$OpenDataMessage;->toMap()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 921
    :cond_3
    instance-of v0, p2, Ldev/flutter/pigeon/Pigeon$OpenPathMessage;

    if-eqz v0, :cond_4

    const/16 v0, 0x84

    .line 922
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 923
    check-cast p2, Ldev/flutter/pigeon/Pigeon$OpenPathMessage;

    invoke-virtual {p2}, Ldev/flutter/pigeon/Pigeon$OpenPathMessage;->toMap()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 924
    :cond_4
    instance-of v0, p2, Ldev/flutter/pigeon/Pigeon$OpenReply;

    if-eqz v0, :cond_5

    const/16 v0, 0x85

    .line 925
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 926
    check-cast p2, Ldev/flutter/pigeon/Pigeon$OpenReply;

    invoke-virtual {p2}, Ldev/flutter/pigeon/Pigeon$OpenReply;->toMap()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 927
    :cond_5
    instance-of v0, p2, Ldev/flutter/pigeon/Pigeon$RegisterTextureReply;

    if-eqz v0, :cond_6

    const/16 v0, 0x86

    .line 928
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 929
    check-cast p2, Ldev/flutter/pigeon/Pigeon$RegisterTextureReply;

    invoke-virtual {p2}, Ldev/flutter/pigeon/Pigeon$RegisterTextureReply;->toMap()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 930
    :cond_6
    instance-of v0, p2, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;

    if-eqz v0, :cond_7

    const/16 v0, 0x87

    .line 931
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 932
    check-cast p2, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;

    invoke-virtual {p2}, Ldev/flutter/pigeon/Pigeon$RenderPageMessage;->toMap()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 933
    :cond_7
    instance-of v0, p2, Ldev/flutter/pigeon/Pigeon$RenderPageReply;

    if-eqz v0, :cond_8

    const/16 v0, 0x88

    .line 934
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 935
    check-cast p2, Ldev/flutter/pigeon/Pigeon$RenderPageReply;

    invoke-virtual {p2}, Ldev/flutter/pigeon/Pigeon$RenderPageReply;->toMap()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 936
    :cond_8
    instance-of v0, p2, Ldev/flutter/pigeon/Pigeon$ResizeTextureMessage;

    if-eqz v0, :cond_9

    const/16 v0, 0x89

    .line 937
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 938
    check-cast p2, Ldev/flutter/pigeon/Pigeon$ResizeTextureMessage;

    invoke-virtual {p2}, Ldev/flutter/pigeon/Pigeon$ResizeTextureMessage;->toMap()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 939
    :cond_9
    instance-of v0, p2, Ldev/flutter/pigeon/Pigeon$UnregisterTextureMessage;

    if-eqz v0, :cond_a

    const/16 v0, 0x8a

    .line 940
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 941
    check-cast p2, Ldev/flutter/pigeon/Pigeon$UnregisterTextureMessage;

    invoke-virtual {p2}, Ldev/flutter/pigeon/Pigeon$UnregisterTextureMessage;->toMap()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    goto :goto_0

    .line 942
    :cond_a
    instance-of v0, p2, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;

    if-eqz v0, :cond_b

    const/16 v0, 0x8b

    .line 943
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 944
    check-cast p2, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;

    invoke-virtual {p2}, Ldev/flutter/pigeon/Pigeon$UpdateTextureMessage;->toMap()Ljava/util/Map;

    move-result-object p2

    :try_start_0
    invoke-virtual {p0, p1, p2}, Ldev/flutter/pigeon/Pigeon$PdfRendererApiCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 946
    :cond_b
    invoke-super {p0, p1, p2}, Lio/flutter/plugin/common/StandardMessageCodec;->writeValue(Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;)V

    :goto_0
    return-void

    :catchall_0
    move-exception p1

    .line 944
    throw p1
.end method
