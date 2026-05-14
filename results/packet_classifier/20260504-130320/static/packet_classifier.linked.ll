; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/packet_classifier/static/packet_classifier.linked.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Packet = type { i32, i32, i16, i16, i8, i8, i16 }

@.str = private unnamed_addr constant [6 x i8] c"%llu\0A\00", align 1
@.str.1 = private unnamed_addr constant [26 x i8] c"PACKET_CLASSIFIER_PACKETS\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @classify_packet(%struct.Packet* %pkt) #0 !dbg !26 {
entry:
  %pkt.addr = alloca %struct.Packet*, align 8
  %action = alloca i32, align 4
  store %struct.Packet* %pkt, %struct.Packet** %pkt.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Packet** %pkt.addr, metadata !43, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.declare(metadata i32* %action, metadata !45, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %action, align 4, !dbg !46
  %0 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !47
  %protocol = getelementptr inbounds %struct.Packet, %struct.Packet* %0, i32 0, i32 4, !dbg !49
  %1 = load i8, i8* %protocol, align 4, !dbg !49
  %conv = zext i8 %1 to i32, !dbg !47
  %cmp = icmp eq i32 %conv, 0, !dbg !50
  br i1 %cmp, label %land.lhs.true, label %if.else, !dbg !51

land.lhs.true:                                    ; preds = %entry
  %2 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !52
  %dst_port = getelementptr inbounds %struct.Packet, %struct.Packet* %2, i32 0, i32 3, !dbg !53
  %3 = load i16, i16* %dst_port, align 2, !dbg !53
  %conv2 = zext i16 %3 to i32, !dbg !52
  %cmp3 = icmp eq i32 %conv2, 80, !dbg !54
  br i1 %cmp3, label %if.then, label %if.else, !dbg !55

if.then:                                          ; preds = %land.lhs.true
  store i32 10, i32* %action, align 4, !dbg !56
  br label %if.end73, !dbg !58

if.else:                                          ; preds = %land.lhs.true, %entry
  %4 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !59
  %protocol5 = getelementptr inbounds %struct.Packet, %struct.Packet* %4, i32 0, i32 4, !dbg !61
  %5 = load i8, i8* %protocol5, align 4, !dbg !61
  %conv6 = zext i8 %5 to i32, !dbg !59
  %cmp7 = icmp eq i32 %conv6, 0, !dbg !62
  br i1 %cmp7, label %land.lhs.true9, label %if.else15, !dbg !63

land.lhs.true9:                                   ; preds = %if.else
  %6 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !64
  %dst_port10 = getelementptr inbounds %struct.Packet, %struct.Packet* %6, i32 0, i32 3, !dbg !65
  %7 = load i16, i16* %dst_port10, align 2, !dbg !65
  %conv11 = zext i16 %7 to i32, !dbg !64
  %cmp12 = icmp eq i32 %conv11, 443, !dbg !66
  br i1 %cmp12, label %if.then14, label %if.else15, !dbg !67

if.then14:                                        ; preds = %land.lhs.true9
  store i32 20, i32* %action, align 4, !dbg !68
  br label %if.end72, !dbg !70

if.else15:                                        ; preds = %land.lhs.true9, %if.else
  %8 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !71
  %protocol16 = getelementptr inbounds %struct.Packet, %struct.Packet* %8, i32 0, i32 4, !dbg !73
  %9 = load i8, i8* %protocol16, align 4, !dbg !73
  %conv17 = zext i8 %9 to i32, !dbg !71
  %cmp18 = icmp eq i32 %conv17, 1, !dbg !74
  br i1 %cmp18, label %land.lhs.true20, label %if.else26, !dbg !75

land.lhs.true20:                                  ; preds = %if.else15
  %10 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !76
  %dst_port21 = getelementptr inbounds %struct.Packet, %struct.Packet* %10, i32 0, i32 3, !dbg !77
  %11 = load i16, i16* %dst_port21, align 2, !dbg !77
  %conv22 = zext i16 %11 to i32, !dbg !76
  %cmp23 = icmp eq i32 %conv22, 53, !dbg !78
  br i1 %cmp23, label %if.then25, label %if.else26, !dbg !79

if.then25:                                        ; preds = %land.lhs.true20
  store i32 30, i32* %action, align 4, !dbg !80
  br label %if.end71, !dbg !82

if.else26:                                        ; preds = %land.lhs.true20, %if.else15
  %12 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !83
  %src_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %12, i32 0, i32 0, !dbg !85
  %13 = load i32, i32* %src_ip, align 4, !dbg !85
  %and = and i32 %13, -16777216, !dbg !86
  %cmp27 = icmp eq i32 %and, 167772160, !dbg !87
  br i1 %cmp27, label %if.then29, label %if.else30, !dbg !88

if.then29:                                        ; preds = %if.else26
  store i32 40, i32* %action, align 4, !dbg !89
  br label %if.end70, !dbg !91

if.else30:                                        ; preds = %if.else26
  %14 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !92
  %dst_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %14, i32 0, i32 1, !dbg !94
  %15 = load i32, i32* %dst_ip, align 4, !dbg !94
  %and31 = and i32 %15, -65536, !dbg !95
  %cmp32 = icmp eq i32 %and31, -1062731776, !dbg !96
  br i1 %cmp32, label %if.then34, label %if.else35, !dbg !97

if.then34:                                        ; preds = %if.else30
  store i32 50, i32* %action, align 4, !dbg !98
  br label %if.end69, !dbg !100

if.else35:                                        ; preds = %if.else30
  %16 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !101
  %flags = getelementptr inbounds %struct.Packet, %struct.Packet* %16, i32 0, i32 5, !dbg !103
  %17 = load i8, i8* %flags, align 1, !dbg !103
  %conv36 = zext i8 %17 to i32, !dbg !101
  %and37 = and i32 %conv36, 18, !dbg !104
  %cmp38 = icmp eq i32 %and37, 18, !dbg !105
  br i1 %cmp38, label %if.then40, label %if.else41, !dbg !106

if.then40:                                        ; preds = %if.else35
  store i32 60, i32* %action, align 4, !dbg !107
  br label %if.end68, !dbg !109

if.else41:                                        ; preds = %if.else35
  %18 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !110
  %flags42 = getelementptr inbounds %struct.Packet, %struct.Packet* %18, i32 0, i32 5, !dbg !112
  %19 = load i8, i8* %flags42, align 1, !dbg !112
  %conv43 = zext i8 %19 to i32, !dbg !110
  %and44 = and i32 %conv43, 4, !dbg !113
  %cmp45 = icmp ne i32 %and44, 0, !dbg !114
  br i1 %cmp45, label %if.then47, label %if.else48, !dbg !115

if.then47:                                        ; preds = %if.else41
  store i32 70, i32* %action, align 4, !dbg !116
  br label %if.end67, !dbg !118

if.else48:                                        ; preds = %if.else41
  %20 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !119
  %length = getelementptr inbounds %struct.Packet, %struct.Packet* %20, i32 0, i32 6, !dbg !121
  %21 = load i16, i16* %length, align 2, !dbg !121
  %conv49 = zext i16 %21 to i32, !dbg !119
  %cmp50 = icmp slt i32 %conv49, 128, !dbg !122
  br i1 %cmp50, label %if.then52, label %if.else53, !dbg !123

if.then52:                                        ; preds = %if.else48
  store i32 80, i32* %action, align 4, !dbg !124
  br label %if.end66, !dbg !126

if.else53:                                        ; preds = %if.else48
  %22 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !127
  %src_port = getelementptr inbounds %struct.Packet, %struct.Packet* %22, i32 0, i32 2, !dbg !129
  %23 = load i16, i16* %src_port, align 4, !dbg !129
  %conv54 = zext i16 %23 to i32, !dbg !127
  %cmp55 = icmp slt i32 %conv54, 1024, !dbg !130
  br i1 %cmp55, label %if.then57, label %if.else58, !dbg !131

if.then57:                                        ; preds = %if.else53
  store i32 90, i32* %action, align 4, !dbg !132
  br label %if.end65, !dbg !134

if.else58:                                        ; preds = %if.else53
  %24 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !135
  %dst_port59 = getelementptr inbounds %struct.Packet, %struct.Packet* %24, i32 0, i32 3, !dbg !137
  %25 = load i16, i16* %dst_port59, align 2, !dbg !137
  %conv60 = zext i16 %25 to i32, !dbg !135
  %cmp61 = icmp sgt i32 %conv60, 49151, !dbg !138
  br i1 %cmp61, label %if.then63, label %if.else64, !dbg !139

if.then63:                                        ; preds = %if.else58
  store i32 100, i32* %action, align 4, !dbg !140
  br label %if.end, !dbg !142

if.else64:                                        ; preds = %if.else58
  store i32 110, i32* %action, align 4, !dbg !143
  br label %if.end

if.end:                                           ; preds = %if.else64, %if.then63
  br label %if.end65

if.end65:                                         ; preds = %if.end, %if.then57
  br label %if.end66

if.end66:                                         ; preds = %if.end65, %if.then52
  br label %if.end67

if.end67:                                         ; preds = %if.end66, %if.then47
  br label %if.end68

if.end68:                                         ; preds = %if.end67, %if.then40
  br label %if.end69

if.end69:                                         ; preds = %if.end68, %if.then34
  br label %if.end70

if.end70:                                         ; preds = %if.end69, %if.then29
  br label %if.end71

if.end71:                                         ; preds = %if.end70, %if.then25
  br label %if.end72

if.end72:                                         ; preds = %if.end71, %if.then14
  br label %if.end73

if.end73:                                         ; preds = %if.end72, %if.then
  %26 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !145
  %src_ip74 = getelementptr inbounds %struct.Packet, %struct.Packet* %26, i32 0, i32 0, !dbg !147
  %27 = load i32, i32* %src_ip74, align 4, !dbg !147
  %28 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !148
  %dst_ip75 = getelementptr inbounds %struct.Packet, %struct.Packet* %28, i32 0, i32 1, !dbg !149
  %29 = load i32, i32* %dst_ip75, align 4, !dbg !149
  %xor = xor i32 %27, %29, !dbg !150
  %and76 = and i32 %xor, 65536, !dbg !151
  %tobool = icmp ne i32 %and76, 0, !dbg !151
  br i1 %tobool, label %if.then77, label %if.else78, !dbg !152

if.then77:                                        ; preds = %if.end73
  %30 = load i32, i32* %action, align 4, !dbg !153
  %add = add nsw i32 %30, 3, !dbg !153
  store i32 %add, i32* %action, align 4, !dbg !153
  br label %if.end80, !dbg !155

if.else78:                                        ; preds = %if.end73
  %31 = load i32, i32* %action, align 4, !dbg !156
  %add79 = add nsw i32 %31, 7, !dbg !156
  store i32 %add79, i32* %action, align 4, !dbg !156
  br label %if.end80

if.end80:                                         ; preds = %if.else78, %if.then77
  %32 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !158
  %src_port81 = getelementptr inbounds %struct.Packet, %struct.Packet* %32, i32 0, i32 2, !dbg !160
  %33 = load i16, i16* %src_port81, align 4, !dbg !160
  %conv82 = zext i16 %33 to i32, !dbg !158
  %34 = load %struct.Packet*, %struct.Packet** %pkt.addr, align 8, !dbg !161
  %dst_port83 = getelementptr inbounds %struct.Packet, %struct.Packet* %34, i32 0, i32 3, !dbg !162
  %35 = load i16, i16* %dst_port83, align 2, !dbg !162
  %conv84 = zext i16 %35 to i32, !dbg !161
  %xor85 = xor i32 %conv82, %conv84, !dbg !163
  %and86 = and i32 %xor85, 32, !dbg !164
  %tobool87 = icmp ne i32 %and86, 0, !dbg !164
  br i1 %tobool87, label %if.then88, label %if.else90, !dbg !165

if.then88:                                        ; preds = %if.end80
  %36 = load i32, i32* %action, align 4, !dbg !166
  %add89 = add nsw i32 %36, 11, !dbg !166
  store i32 %add89, i32* %action, align 4, !dbg !166
  br label %if.end92, !dbg !168

if.else90:                                        ; preds = %if.end80
  %37 = load i32, i32* %action, align 4, !dbg !169
  %add91 = add nsw i32 %37, 13, !dbg !169
  store i32 %add91, i32* %action, align 4, !dbg !169
  br label %if.end92

if.end92:                                         ; preds = %if.else90, %if.then88
  %38 = load i32, i32* %action, align 4, !dbg !171
  ret i32 %38, !dbg !172
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !173 {
entry:
  %retval = alloca i32, align 4
  %packets = alloca i64, align 8
  %state = alloca i32, align 4
  %checksum = alloca i64, align 8
  %i = alloca i64, align 8
  %pkt = alloca %struct.Packet, align 4
  store i32 0, i32* %retval, align 4
  call void @llvm.dbg.declare(metadata i64* %packets, metadata !176, metadata !DIExpression()), !dbg !178
  %call = call i64 @read_packet_count(), !dbg !179
  store i64 %call, i64* %packets, align 8, !dbg !178
  call void @llvm.dbg.declare(metadata i32* %state, metadata !180, metadata !DIExpression()), !dbg !181
  store i32 2135587861, i32* %state, align 4, !dbg !181
  call void @llvm.dbg.declare(metadata i64* %checksum, metadata !182, metadata !DIExpression()), !dbg !183
  store i64 0, i64* %checksum, align 8, !dbg !183
  call void @llvm.dbg.declare(metadata i64* %i, metadata !184, metadata !DIExpression()), !dbg !186
  store i64 0, i64* %i, align 8, !dbg !186
  br label %for.cond, !dbg !187

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i64, i64* %i, align 8, !dbg !188
  %1 = load i64, i64* %packets, align 8, !dbg !190
  %cmp = icmp slt i64 %0, %1, !dbg !191
  br i1 %cmp, label %for.body, label %for.end, !dbg !192

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata %struct.Packet* %pkt, metadata !193, metadata !DIExpression()), !dbg !195
  %call1 = call { i64, i64 } @make_packet(i32* %state), !dbg !196
  %2 = bitcast %struct.Packet* %pkt to { i64, i64 }*, !dbg !196
  %3 = getelementptr inbounds { i64, i64 }, { i64, i64 }* %2, i32 0, i32 0, !dbg !196
  %4 = extractvalue { i64, i64 } %call1, 0, !dbg !196
  store i64 %4, i64* %3, align 4, !dbg !196
  %5 = getelementptr inbounds { i64, i64 }, { i64, i64 }* %2, i32 0, i32 1, !dbg !196
  %6 = extractvalue { i64, i64 } %call1, 1, !dbg !196
  store i64 %6, i64* %5, align 4, !dbg !196
  %call2 = call i32 @classify_packet(%struct.Packet* %pkt), !dbg !197
  %conv = zext i32 %call2 to i64, !dbg !198
  %7 = load i64, i64* %checksum, align 8, !dbg !199
  %add = add i64 %7, %conv, !dbg !199
  store i64 %add, i64* %checksum, align 8, !dbg !199
  %8 = load i32, i32* %state, align 4, !dbg !200
  %conv3 = zext i32 %8 to i64, !dbg !201
  %9 = load i64, i64* %i, align 8, !dbg !202
  %and = and i64 %9, 7, !dbg !203
  %shl = shl i64 %conv3, %and, !dbg !204
  %10 = load i64, i64* %checksum, align 8, !dbg !205
  %xor = xor i64 %10, %shl, !dbg !205
  store i64 %xor, i64* %checksum, align 8, !dbg !205
  br label %for.inc, !dbg !206

for.inc:                                          ; preds = %for.body
  %11 = load i64, i64* %i, align 8, !dbg !207
  %inc = add nsw i64 %11, 1, !dbg !207
  store i64 %inc, i64* %i, align 8, !dbg !207
  br label %for.cond, !dbg !208, !llvm.loop !209

for.end:                                          ; preds = %for.cond
  %12 = load i64, i64* %checksum, align 8, !dbg !212
  %call4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str, i64 0, i64 0), i64 %12), !dbg !213
  ret i32 0, !dbg !214
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @read_packet_count() #0 !dbg !215 {
entry:
  %retval = alloca i64, align 8
  %raw = alloca i8*, align 8
  %end = alloca i8*, align 8
  %value = alloca i64, align 8
  call void @llvm.dbg.declare(metadata i8** %raw, metadata !218, metadata !DIExpression()), !dbg !222
  %call = call i8* @getenv(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @.str.1, i64 0, i64 0)) #4, !dbg !223
  store i8* %call, i8** %raw, align 8, !dbg !222
  %0 = load i8*, i8** %raw, align 8, !dbg !224
  %cmp = icmp eq i8* %0, null, !dbg !226
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !227

lor.lhs.false:                                    ; preds = %entry
  %1 = load i8*, i8** %raw, align 8, !dbg !228
  %arrayidx = getelementptr inbounds i8, i8* %1, i64 0, !dbg !228
  %2 = load i8, i8* %arrayidx, align 1, !dbg !228
  %conv = sext i8 %2 to i32, !dbg !228
  %cmp1 = icmp eq i32 %conv, 0, !dbg !229
  br i1 %cmp1, label %if.then, label %if.end, !dbg !230

if.then:                                          ; preds = %lor.lhs.false, %entry
  store i64 20000000, i64* %retval, align 8, !dbg !231
  br label %return, !dbg !231

if.end:                                           ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i8** %end, metadata !233, metadata !DIExpression()), !dbg !235
  store i8* null, i8** %end, align 8, !dbg !235
  call void @llvm.dbg.declare(metadata i64* %value, metadata !236, metadata !DIExpression()), !dbg !237
  %3 = load i8*, i8** %raw, align 8, !dbg !238
  %call3 = call i64 @strtol(i8* %3, i8** %end, i32 10) #4, !dbg !239
  store i64 %call3, i64* %value, align 8, !dbg !237
  %4 = load i8*, i8** %end, align 8, !dbg !240
  %5 = load i8*, i8** %raw, align 8, !dbg !242
  %cmp4 = icmp eq i8* %4, %5, !dbg !243
  br i1 %cmp4, label %if.then9, label %lor.lhs.false6, !dbg !244

lor.lhs.false6:                                   ; preds = %if.end
  %6 = load i64, i64* %value, align 8, !dbg !245
  %cmp7 = icmp sle i64 %6, 0, !dbg !246
  br i1 %cmp7, label %if.then9, label %if.end10, !dbg !247

if.then9:                                         ; preds = %lor.lhs.false6, %if.end
  store i64 20000000, i64* %retval, align 8, !dbg !248
  br label %return, !dbg !248

if.end10:                                         ; preds = %lor.lhs.false6
  %7 = load i64, i64* %value, align 8, !dbg !250
  store i64 %7, i64* %retval, align 8, !dbg !251
  br label %return, !dbg !251

return:                                           ; preds = %if.end10, %if.then9, %if.then
  %8 = load i64, i64* %retval, align 8, !dbg !252
  ret i64 %8, !dbg !252
}

; Function Attrs: noinline nounwind uwtable
define internal { i64, i64 } @make_packet(i32* %state) #0 !dbg !253 {
entry:
  %retval = alloca %struct.Packet, align 4
  %state.addr = alloca i32*, align 8
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  %c = alloca i32, align 4
  store i32* %state, i32** %state.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %state.addr, metadata !257, metadata !DIExpression()), !dbg !258
  call void @llvm.dbg.declare(metadata %struct.Packet* %retval, metadata !259, metadata !DIExpression()), !dbg !260
  call void @llvm.dbg.declare(metadata i32* %a, metadata !261, metadata !DIExpression()), !dbg !262
  %0 = load i32*, i32** %state.addr, align 8, !dbg !263
  %call = call i32 @next_u32(i32* %0), !dbg !264
  store i32 %call, i32* %a, align 4, !dbg !262
  call void @llvm.dbg.declare(metadata i32* %b, metadata !265, metadata !DIExpression()), !dbg !266
  %1 = load i32*, i32** %state.addr, align 8, !dbg !267
  %call1 = call i32 @next_u32(i32* %1), !dbg !268
  store i32 %call1, i32* %b, align 4, !dbg !266
  call void @llvm.dbg.declare(metadata i32* %c, metadata !269, metadata !DIExpression()), !dbg !270
  %2 = load i32*, i32** %state.addr, align 8, !dbg !271
  %call2 = call i32 @next_u32(i32* %2), !dbg !272
  store i32 %call2, i32* %c, align 4, !dbg !270
  %3 = load i32, i32* %a, align 4, !dbg !273
  %src_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 0, !dbg !274
  store i32 %3, i32* %src_ip, align 4, !dbg !275
  %4 = load i32, i32* %b, align 4, !dbg !276
  %dst_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 1, !dbg !277
  store i32 %4, i32* %dst_ip, align 4, !dbg !278
  %5 = load i32, i32* %c, align 4, !dbg !279
  %and = and i32 %5, 65535, !dbg !280
  %conv = trunc i32 %and to i16, !dbg !281
  %src_port = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 2, !dbg !282
  store i16 %conv, i16* %src_port, align 4, !dbg !283
  %6 = load i32, i32* %c, align 4, !dbg !284
  %shr = lshr i32 %6, 16, !dbg !285
  %and3 = and i32 %shr, 65535, !dbg !286
  %conv4 = trunc i32 %and3 to i16, !dbg !287
  %dst_port = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 3, !dbg !288
  store i16 %conv4, i16* %dst_port, align 2, !dbg !289
  %7 = load i32, i32* %a, align 4, !dbg !290
  %shr5 = lshr i32 %7, 24, !dbg !291
  %rem = urem i32 %shr5, 3, !dbg !292
  %conv6 = trunc i32 %rem to i8, !dbg !293
  %protocol = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 4, !dbg !294
  store i8 %conv6, i8* %protocol, align 4, !dbg !295
  %8 = load i32, i32* %b, align 4, !dbg !296
  %shr7 = lshr i32 %8, 16, !dbg !297
  %and8 = and i32 %shr7, 63, !dbg !298
  %conv9 = trunc i32 %and8 to i8, !dbg !299
  %flags = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 5, !dbg !300
  store i8 %conv9, i8* %flags, align 1, !dbg !301
  %9 = load i32*, i32** %state.addr, align 8, !dbg !302
  %call10 = call i32 @next_u32(i32* %9), !dbg !303
  %and11 = and i32 %call10, 1535, !dbg !304
  %add = add i32 64, %and11, !dbg !305
  %conv12 = trunc i32 %add to i16, !dbg !306
  %length = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 6, !dbg !307
  store i16 %conv12, i16* %length, align 2, !dbg !308
  %10 = bitcast %struct.Packet* %retval to { i64, i64 }*, !dbg !309
  %11 = load { i64, i64 }, { i64, i64 }* %10, align 4, !dbg !309
  ret { i64, i64 } %11, !dbg !309
}

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @next_u32(i32* %state) #0 !dbg !310 {
entry:
  %state.addr = alloca i32*, align 8
  %x = alloca i32, align 4
  store i32* %state, i32** %state.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %state.addr, metadata !313, metadata !DIExpression()), !dbg !314
  call void @llvm.dbg.declare(metadata i32* %x, metadata !315, metadata !DIExpression()), !dbg !316
  %0 = load i32*, i32** %state.addr, align 8, !dbg !317
  %1 = load i32, i32* %0, align 4, !dbg !318
  store i32 %1, i32* %x, align 4, !dbg !316
  %2 = load i32, i32* %x, align 4, !dbg !319
  %shl = shl i32 %2, 13, !dbg !320
  %3 = load i32, i32* %x, align 4, !dbg !321
  %xor = xor i32 %3, %shl, !dbg !321
  store i32 %xor, i32* %x, align 4, !dbg !321
  %4 = load i32, i32* %x, align 4, !dbg !322
  %shr = lshr i32 %4, 17, !dbg !323
  %5 = load i32, i32* %x, align 4, !dbg !324
  %xor1 = xor i32 %5, %shr, !dbg !324
  store i32 %xor1, i32* %x, align 4, !dbg !324
  %6 = load i32, i32* %x, align 4, !dbg !325
  %shl2 = shl i32 %6, 5, !dbg !326
  %7 = load i32, i32* %x, align 4, !dbg !327
  %xor3 = xor i32 %7, %shl2, !dbg !327
  store i32 %xor3, i32* %x, align 4, !dbg !327
  %8 = load i32, i32* %x, align 4, !dbg !328
  %9 = load i32*, i32** %state.addr, align 8, !dbg !329
  store i32 %8, i32* %9, align 4, !dbg !330
  %10 = load i32, i32* %x, align 4, !dbg !331
  ret i32 %10, !dbg !332
}

; Function Attrs: nounwind
declare dso_local i8* @getenv(i8*) #3

; Function Attrs: nounwind
declare dso_local i64 @strtol(i8*, i8**, i32) #3

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.ident = !{!20}
!llvm.module.flags = !{!21, !22, !23, !24, !25}

!0 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, producer: "clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !2, retainedTypes: !3, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/home/hassan/Desktop/systems-proj/benchmarks/packet_classifier/packet_classifier.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/packet_classifier")
!2 = !{}
!3 = !{!4, !9, !12, !13, !14, !17}
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !5, line: 26, baseType: !6)
!5 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "")
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !7, line: 42, baseType: !8)
!7 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "")
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !5, line: 27, baseType: !10)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !7, line: 45, baseType: !11)
!11 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!12 = !DIBasicType(name: "long long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint16_t", file: !5, line: 25, baseType: !15)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint16_t", file: !7, line: 40, baseType: !16)
!16 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !5, line: 24, baseType: !18)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint8_t", file: !7, line: 38, baseType: !19)
!19 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!20 = !{!"clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)"}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{i32 7, !"uwtable", i32 1}
!25 = !{i32 7, !"frame-pointer", i32 2}
!26 = distinct !DISubprogram(name: "classify_packet", scope: !27, file: !27, line: 56, type: !28, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!27 = !DIFile(filename: "packet_classifier.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/packet_classifier")
!28 = !DISubroutineType(types: !29)
!29 = !{!30, !31}
!30 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !33)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "Packet", file: !27, line: 15, baseType: !34)
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !27, line: 7, size: 128, elements: !35)
!35 = !{!36, !37, !38, !39, !40, !41, !42}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "src_ip", scope: !34, file: !27, line: 8, baseType: !4, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "dst_ip", scope: !34, file: !27, line: 9, baseType: !4, size: 32, offset: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "src_port", scope: !34, file: !27, line: 10, baseType: !14, size: 16, offset: 64)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "dst_port", scope: !34, file: !27, line: 11, baseType: !14, size: 16, offset: 80)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "protocol", scope: !34, file: !27, line: 12, baseType: !17, size: 8, offset: 96)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !34, file: !27, line: 13, baseType: !17, size: 8, offset: 104)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !34, file: !27, line: 14, baseType: !14, size: 16, offset: 112)
!43 = !DILocalVariable(name: "pkt", arg: 1, scope: !26, file: !27, line: 56, type: !31)
!44 = !DILocation(line: 56, column: 35, scope: !26)
!45 = !DILocalVariable(name: "action", scope: !26, file: !27, line: 57, type: !30)
!46 = !DILocation(line: 57, column: 9, scope: !26)
!47 = !DILocation(line: 59, column: 9, scope: !48)
!48 = distinct !DILexicalBlock(scope: !26, file: !27, line: 59, column: 9)
!49 = !DILocation(line: 59, column: 14, scope: !48)
!50 = !DILocation(line: 59, column: 23, scope: !48)
!51 = !DILocation(line: 59, column: 28, scope: !48)
!52 = !DILocation(line: 59, column: 31, scope: !48)
!53 = !DILocation(line: 59, column: 36, scope: !48)
!54 = !DILocation(line: 59, column: 45, scope: !48)
!55 = !DILocation(line: 59, column: 9, scope: !26)
!56 = !DILocation(line: 60, column: 16, scope: !57)
!57 = distinct !DILexicalBlock(scope: !48, file: !27, line: 59, column: 52)
!58 = !DILocation(line: 61, column: 5, scope: !57)
!59 = !DILocation(line: 61, column: 16, scope: !60)
!60 = distinct !DILexicalBlock(scope: !48, file: !27, line: 61, column: 16)
!61 = !DILocation(line: 61, column: 21, scope: !60)
!62 = !DILocation(line: 61, column: 30, scope: !60)
!63 = !DILocation(line: 61, column: 35, scope: !60)
!64 = !DILocation(line: 61, column: 38, scope: !60)
!65 = !DILocation(line: 61, column: 43, scope: !60)
!66 = !DILocation(line: 61, column: 52, scope: !60)
!67 = !DILocation(line: 61, column: 16, scope: !48)
!68 = !DILocation(line: 62, column: 16, scope: !69)
!69 = distinct !DILexicalBlock(scope: !60, file: !27, line: 61, column: 60)
!70 = !DILocation(line: 63, column: 5, scope: !69)
!71 = !DILocation(line: 63, column: 16, scope: !72)
!72 = distinct !DILexicalBlock(scope: !60, file: !27, line: 63, column: 16)
!73 = !DILocation(line: 63, column: 21, scope: !72)
!74 = !DILocation(line: 63, column: 30, scope: !72)
!75 = !DILocation(line: 63, column: 35, scope: !72)
!76 = !DILocation(line: 63, column: 38, scope: !72)
!77 = !DILocation(line: 63, column: 43, scope: !72)
!78 = !DILocation(line: 63, column: 52, scope: !72)
!79 = !DILocation(line: 63, column: 16, scope: !60)
!80 = !DILocation(line: 64, column: 16, scope: !81)
!81 = distinct !DILexicalBlock(scope: !72, file: !27, line: 63, column: 59)
!82 = !DILocation(line: 65, column: 5, scope: !81)
!83 = !DILocation(line: 65, column: 17, scope: !84)
!84 = distinct !DILexicalBlock(scope: !72, file: !27, line: 65, column: 16)
!85 = !DILocation(line: 65, column: 22, scope: !84)
!86 = !DILocation(line: 65, column: 29, scope: !84)
!87 = !DILocation(line: 65, column: 44, scope: !84)
!88 = !DILocation(line: 65, column: 16, scope: !72)
!89 = !DILocation(line: 66, column: 16, scope: !90)
!90 = distinct !DILexicalBlock(scope: !84, file: !27, line: 65, column: 60)
!91 = !DILocation(line: 67, column: 5, scope: !90)
!92 = !DILocation(line: 67, column: 17, scope: !93)
!93 = distinct !DILexicalBlock(scope: !84, file: !27, line: 67, column: 16)
!94 = !DILocation(line: 67, column: 22, scope: !93)
!95 = !DILocation(line: 67, column: 29, scope: !93)
!96 = !DILocation(line: 67, column: 44, scope: !93)
!97 = !DILocation(line: 67, column: 16, scope: !84)
!98 = !DILocation(line: 68, column: 16, scope: !99)
!99 = distinct !DILexicalBlock(scope: !93, file: !27, line: 67, column: 60)
!100 = !DILocation(line: 69, column: 5, scope: !99)
!101 = !DILocation(line: 69, column: 17, scope: !102)
!102 = distinct !DILexicalBlock(scope: !93, file: !27, line: 69, column: 16)
!103 = !DILocation(line: 69, column: 22, scope: !102)
!104 = !DILocation(line: 69, column: 28, scope: !102)
!105 = !DILocation(line: 69, column: 37, scope: !102)
!106 = !DILocation(line: 69, column: 16, scope: !93)
!107 = !DILocation(line: 70, column: 16, scope: !108)
!108 = distinct !DILexicalBlock(scope: !102, file: !27, line: 69, column: 47)
!109 = !DILocation(line: 71, column: 5, scope: !108)
!110 = !DILocation(line: 71, column: 17, scope: !111)
!111 = distinct !DILexicalBlock(scope: !102, file: !27, line: 71, column: 16)
!112 = !DILocation(line: 71, column: 22, scope: !111)
!113 = !DILocation(line: 71, column: 28, scope: !111)
!114 = !DILocation(line: 71, column: 37, scope: !111)
!115 = !DILocation(line: 71, column: 16, scope: !102)
!116 = !DILocation(line: 72, column: 16, scope: !117)
!117 = distinct !DILexicalBlock(scope: !111, file: !27, line: 71, column: 43)
!118 = !DILocation(line: 73, column: 5, scope: !117)
!119 = !DILocation(line: 73, column: 16, scope: !120)
!120 = distinct !DILexicalBlock(scope: !111, file: !27, line: 73, column: 16)
!121 = !DILocation(line: 73, column: 21, scope: !120)
!122 = !DILocation(line: 73, column: 28, scope: !120)
!123 = !DILocation(line: 73, column: 16, scope: !111)
!124 = !DILocation(line: 74, column: 16, scope: !125)
!125 = distinct !DILexicalBlock(scope: !120, file: !27, line: 73, column: 35)
!126 = !DILocation(line: 75, column: 5, scope: !125)
!127 = !DILocation(line: 75, column: 16, scope: !128)
!128 = distinct !DILexicalBlock(scope: !120, file: !27, line: 75, column: 16)
!129 = !DILocation(line: 75, column: 21, scope: !128)
!130 = !DILocation(line: 75, column: 30, scope: !128)
!131 = !DILocation(line: 75, column: 16, scope: !120)
!132 = !DILocation(line: 76, column: 16, scope: !133)
!133 = distinct !DILexicalBlock(scope: !128, file: !27, line: 75, column: 38)
!134 = !DILocation(line: 77, column: 5, scope: !133)
!135 = !DILocation(line: 77, column: 16, scope: !136)
!136 = distinct !DILexicalBlock(scope: !128, file: !27, line: 77, column: 16)
!137 = !DILocation(line: 77, column: 21, scope: !136)
!138 = !DILocation(line: 77, column: 30, scope: !136)
!139 = !DILocation(line: 77, column: 16, scope: !128)
!140 = !DILocation(line: 78, column: 16, scope: !141)
!141 = distinct !DILexicalBlock(scope: !136, file: !27, line: 77, column: 39)
!142 = !DILocation(line: 79, column: 5, scope: !141)
!143 = !DILocation(line: 80, column: 16, scope: !144)
!144 = distinct !DILexicalBlock(scope: !136, file: !27, line: 79, column: 12)
!145 = !DILocation(line: 83, column: 10, scope: !146)
!146 = distinct !DILexicalBlock(scope: !26, file: !27, line: 83, column: 9)
!147 = !DILocation(line: 83, column: 15, scope: !146)
!148 = !DILocation(line: 83, column: 24, scope: !146)
!149 = !DILocation(line: 83, column: 29, scope: !146)
!150 = !DILocation(line: 83, column: 22, scope: !146)
!151 = !DILocation(line: 83, column: 37, scope: !146)
!152 = !DILocation(line: 83, column: 9, scope: !26)
!153 = !DILocation(line: 84, column: 16, scope: !154)
!154 = distinct !DILexicalBlock(scope: !146, file: !27, line: 83, column: 52)
!155 = !DILocation(line: 85, column: 5, scope: !154)
!156 = !DILocation(line: 86, column: 16, scope: !157)
!157 = distinct !DILexicalBlock(scope: !146, file: !27, line: 85, column: 12)
!158 = !DILocation(line: 89, column: 10, scope: !159)
!159 = distinct !DILexicalBlock(scope: !26, file: !27, line: 89, column: 9)
!160 = !DILocation(line: 89, column: 15, scope: !159)
!161 = !DILocation(line: 89, column: 26, scope: !159)
!162 = !DILocation(line: 89, column: 31, scope: !159)
!163 = !DILocation(line: 89, column: 24, scope: !159)
!164 = !DILocation(line: 89, column: 41, scope: !159)
!165 = !DILocation(line: 89, column: 9, scope: !26)
!166 = !DILocation(line: 90, column: 16, scope: !167)
!167 = distinct !DILexicalBlock(scope: !159, file: !27, line: 89, column: 50)
!168 = !DILocation(line: 91, column: 5, scope: !167)
!169 = !DILocation(line: 92, column: 16, scope: !170)
!170 = distinct !DILexicalBlock(scope: !159, file: !27, line: 91, column: 12)
!171 = !DILocation(line: 95, column: 12, scope: !26)
!172 = !DILocation(line: 95, column: 5, scope: !26)
!173 = distinct !DISubprogram(name: "main", scope: !27, file: !27, line: 98, type: !174, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!174 = !DISubroutineType(types: !175)
!175 = !{!30}
!176 = !DILocalVariable(name: "packets", scope: !173, file: !27, line: 99, type: !177)
!177 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!178 = !DILocation(line: 99, column: 10, scope: !173)
!179 = !DILocation(line: 99, column: 20, scope: !173)
!180 = !DILocalVariable(name: "state", scope: !173, file: !27, line: 100, type: !4)
!181 = !DILocation(line: 100, column: 14, scope: !173)
!182 = !DILocalVariable(name: "checksum", scope: !173, file: !27, line: 101, type: !9)
!183 = !DILocation(line: 101, column: 14, scope: !173)
!184 = !DILocalVariable(name: "i", scope: !185, file: !27, line: 103, type: !177)
!185 = distinct !DILexicalBlock(scope: !173, file: !27, line: 103, column: 5)
!186 = !DILocation(line: 103, column: 15, scope: !185)
!187 = !DILocation(line: 103, column: 10, scope: !185)
!188 = !DILocation(line: 103, column: 22, scope: !189)
!189 = distinct !DILexicalBlock(scope: !185, file: !27, line: 103, column: 5)
!190 = !DILocation(line: 103, column: 26, scope: !189)
!191 = !DILocation(line: 103, column: 24, scope: !189)
!192 = !DILocation(line: 103, column: 5, scope: !185)
!193 = !DILocalVariable(name: "pkt", scope: !194, file: !27, line: 104, type: !33)
!194 = distinct !DILexicalBlock(scope: !189, file: !27, line: 103, column: 40)
!195 = !DILocation(line: 104, column: 16, scope: !194)
!196 = !DILocation(line: 104, column: 22, scope: !194)
!197 = !DILocation(line: 105, column: 31, scope: !194)
!198 = !DILocation(line: 105, column: 21, scope: !194)
!199 = !DILocation(line: 105, column: 18, scope: !194)
!200 = !DILocation(line: 106, column: 31, scope: !194)
!201 = !DILocation(line: 106, column: 21, scope: !194)
!202 = !DILocation(line: 106, column: 41, scope: !194)
!203 = !DILocation(line: 106, column: 43, scope: !194)
!204 = !DILocation(line: 106, column: 37, scope: !194)
!205 = !DILocation(line: 106, column: 18, scope: !194)
!206 = !DILocation(line: 107, column: 5, scope: !194)
!207 = !DILocation(line: 103, column: 35, scope: !189)
!208 = !DILocation(line: 103, column: 5, scope: !189)
!209 = distinct !{!209, !192, !210, !211}
!210 = !DILocation(line: 107, column: 5, scope: !185)
!211 = !{!"llvm.loop.mustprogress"}
!212 = !DILocation(line: 109, column: 42, scope: !173)
!213 = !DILocation(line: 109, column: 5, scope: !173)
!214 = !DILocation(line: 110, column: 5, scope: !173)
!215 = distinct !DISubprogram(name: "read_packet_count", scope: !27, file: !27, line: 26, type: !216, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!216 = !DISubroutineType(types: !217)
!217 = !{!177}
!218 = !DILocalVariable(name: "raw", scope: !215, file: !27, line: 27, type: !219)
!219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 64)
!220 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !221)
!221 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!222 = !DILocation(line: 27, column: 17, scope: !215)
!223 = !DILocation(line: 27, column: 23, scope: !215)
!224 = !DILocation(line: 28, column: 9, scope: !225)
!225 = distinct !DILexicalBlock(scope: !215, file: !27, line: 28, column: 9)
!226 = !DILocation(line: 28, column: 13, scope: !225)
!227 = !DILocation(line: 28, column: 21, scope: !225)
!228 = !DILocation(line: 28, column: 24, scope: !225)
!229 = !DILocation(line: 28, column: 31, scope: !225)
!230 = !DILocation(line: 28, column: 9, scope: !215)
!231 = !DILocation(line: 29, column: 9, scope: !232)
!232 = distinct !DILexicalBlock(scope: !225, file: !27, line: 28, column: 40)
!233 = !DILocalVariable(name: "end", scope: !215, file: !27, line: 32, type: !234)
!234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !221, size: 64)
!235 = !DILocation(line: 32, column: 11, scope: !215)
!236 = !DILocalVariable(name: "value", scope: !215, file: !27, line: 33, type: !177)
!237 = !DILocation(line: 33, column: 10, scope: !215)
!238 = !DILocation(line: 33, column: 25, scope: !215)
!239 = !DILocation(line: 33, column: 18, scope: !215)
!240 = !DILocation(line: 34, column: 9, scope: !241)
!241 = distinct !DILexicalBlock(scope: !215, file: !27, line: 34, column: 9)
!242 = !DILocation(line: 34, column: 16, scope: !241)
!243 = !DILocation(line: 34, column: 13, scope: !241)
!244 = !DILocation(line: 34, column: 20, scope: !241)
!245 = !DILocation(line: 34, column: 23, scope: !241)
!246 = !DILocation(line: 34, column: 29, scope: !241)
!247 = !DILocation(line: 34, column: 9, scope: !215)
!248 = !DILocation(line: 35, column: 9, scope: !249)
!249 = distinct !DILexicalBlock(scope: !241, file: !27, line: 34, column: 35)
!250 = !DILocation(line: 37, column: 12, scope: !215)
!251 = !DILocation(line: 37, column: 5, scope: !215)
!252 = !DILocation(line: 38, column: 1, scope: !215)
!253 = distinct !DISubprogram(name: "make_packet", scope: !27, file: !27, line: 40, type: !254, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!254 = !DISubroutineType(types: !255)
!255 = !{!33, !256}
!256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!257 = !DILocalVariable(name: "state", arg: 1, scope: !253, file: !27, line: 40, type: !256)
!258 = !DILocation(line: 40, column: 37, scope: !253)
!259 = !DILocalVariable(name: "pkt", scope: !253, file: !27, line: 41, type: !33)
!260 = !DILocation(line: 41, column: 12, scope: !253)
!261 = !DILocalVariable(name: "a", scope: !253, file: !27, line: 42, type: !4)
!262 = !DILocation(line: 42, column: 14, scope: !253)
!263 = !DILocation(line: 42, column: 27, scope: !253)
!264 = !DILocation(line: 42, column: 18, scope: !253)
!265 = !DILocalVariable(name: "b", scope: !253, file: !27, line: 43, type: !4)
!266 = !DILocation(line: 43, column: 14, scope: !253)
!267 = !DILocation(line: 43, column: 27, scope: !253)
!268 = !DILocation(line: 43, column: 18, scope: !253)
!269 = !DILocalVariable(name: "c", scope: !253, file: !27, line: 44, type: !4)
!270 = !DILocation(line: 44, column: 14, scope: !253)
!271 = !DILocation(line: 44, column: 27, scope: !253)
!272 = !DILocation(line: 44, column: 18, scope: !253)
!273 = !DILocation(line: 46, column: 18, scope: !253)
!274 = !DILocation(line: 46, column: 9, scope: !253)
!275 = !DILocation(line: 46, column: 16, scope: !253)
!276 = !DILocation(line: 47, column: 18, scope: !253)
!277 = !DILocation(line: 47, column: 9, scope: !253)
!278 = !DILocation(line: 47, column: 16, scope: !253)
!279 = !DILocation(line: 48, column: 31, scope: !253)
!280 = !DILocation(line: 48, column: 33, scope: !253)
!281 = !DILocation(line: 48, column: 20, scope: !253)
!282 = !DILocation(line: 48, column: 9, scope: !253)
!283 = !DILocation(line: 48, column: 18, scope: !253)
!284 = !DILocation(line: 49, column: 32, scope: !253)
!285 = !DILocation(line: 49, column: 34, scope: !253)
!286 = !DILocation(line: 49, column: 41, scope: !253)
!287 = !DILocation(line: 49, column: 20, scope: !253)
!288 = !DILocation(line: 49, column: 9, scope: !253)
!289 = !DILocation(line: 49, column: 18, scope: !253)
!290 = !DILocation(line: 50, column: 31, scope: !253)
!291 = !DILocation(line: 50, column: 33, scope: !253)
!292 = !DILocation(line: 50, column: 40, scope: !253)
!293 = !DILocation(line: 50, column: 20, scope: !253)
!294 = !DILocation(line: 50, column: 9, scope: !253)
!295 = !DILocation(line: 50, column: 18, scope: !253)
!296 = !DILocation(line: 51, column: 28, scope: !253)
!297 = !DILocation(line: 51, column: 30, scope: !253)
!298 = !DILocation(line: 51, column: 37, scope: !253)
!299 = !DILocation(line: 51, column: 17, scope: !253)
!300 = !DILocation(line: 51, column: 9, scope: !253)
!301 = !DILocation(line: 51, column: 15, scope: !253)
!302 = !DILocation(line: 52, column: 45, scope: !253)
!303 = !DILocation(line: 52, column: 36, scope: !253)
!304 = !DILocation(line: 52, column: 52, scope: !253)
!305 = !DILocation(line: 52, column: 33, scope: !253)
!306 = !DILocation(line: 52, column: 18, scope: !253)
!307 = !DILocation(line: 52, column: 9, scope: !253)
!308 = !DILocation(line: 52, column: 16, scope: !253)
!309 = !DILocation(line: 53, column: 5, scope: !253)
!310 = distinct !DISubprogram(name: "next_u32", scope: !27, file: !27, line: 17, type: !311, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!311 = !DISubroutineType(types: !312)
!312 = !{!4, !256}
!313 = !DILocalVariable(name: "state", arg: 1, scope: !310, file: !27, line: 17, type: !256)
!314 = !DILocation(line: 17, column: 36, scope: !310)
!315 = !DILocalVariable(name: "x", scope: !310, file: !27, line: 18, type: !4)
!316 = !DILocation(line: 18, column: 14, scope: !310)
!317 = !DILocation(line: 18, column: 19, scope: !310)
!318 = !DILocation(line: 18, column: 18, scope: !310)
!319 = !DILocation(line: 19, column: 10, scope: !310)
!320 = !DILocation(line: 19, column: 12, scope: !310)
!321 = !DILocation(line: 19, column: 7, scope: !310)
!322 = !DILocation(line: 20, column: 10, scope: !310)
!323 = !DILocation(line: 20, column: 12, scope: !310)
!324 = !DILocation(line: 20, column: 7, scope: !310)
!325 = !DILocation(line: 21, column: 10, scope: !310)
!326 = !DILocation(line: 21, column: 12, scope: !310)
!327 = !DILocation(line: 21, column: 7, scope: !310)
!328 = !DILocation(line: 22, column: 14, scope: !310)
!329 = !DILocation(line: 22, column: 6, scope: !310)
!330 = !DILocation(line: 22, column: 12, scope: !310)
!331 = !DILocation(line: 23, column: 12, scope: !310)
!332 = !DILocation(line: 23, column: 5, scope: !310)
