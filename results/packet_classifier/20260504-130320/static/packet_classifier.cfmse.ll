; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/packet_classifier/static/packet_classifier.cfmse.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Packet = type { i32, i32, i16, i16, i8, i8, i16 }

@.str = private unnamed_addr constant [6 x i8] c"%llu\0A\00", align 1
@.str.1 = private unnamed_addr constant [26 x i8] c"PACKET_CLASSIFIER_PACKETS\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @classify_packet(%struct.Packet* %pkt) #0 !dbg !29 {
entry:
  call void @llvm.dbg.value(metadata %struct.Packet* %pkt, metadata !46, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.value(metadata i32 0, metadata !48, metadata !DIExpression()), !dbg !47
  %protocol = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 4, !dbg !49
  %0 = load i8, i8* %protocol, align 4, !dbg !49
  %conv = zext i8 %0 to i32, !dbg !51
  %cmp = icmp eq i32 %conv, 0, !dbg !52
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 1, i32 0, i64 -1), !dbg !53
  br i1 %cmp, label %land.lhs.true, label %if.else, !dbg !53

land.lhs.true:                                    ; preds = %entry
  %dst_port = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 3, !dbg !54
  %1 = load i16, i16* %dst_port, align 2, !dbg !54
  %conv2 = zext i16 %1 to i32, !dbg !55
  %cmp3 = icmp eq i32 %conv2, 80, !dbg !56
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 2, i32 0, i64 -1), !dbg !57
  br i1 %cmp3, label %if.then, label %if.else, !dbg !57

if.then:                                          ; preds = %land.lhs.true
  call void @llvm.dbg.value(metadata i32 10, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end73, !dbg !58

if.else:                                          ; preds = %land.lhs.true, %entry
  %protocol5 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 4, !dbg !60
  %2 = load i8, i8* %protocol5, align 4, !dbg !60
  %conv6 = zext i8 %2 to i32, !dbg !62
  %cmp7 = icmp eq i32 %conv6, 0, !dbg !63
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 3, i32 0, i64 -1), !dbg !64
  br i1 %cmp7, label %land.lhs.true9, label %if.else15, !dbg !64

land.lhs.true9:                                   ; preds = %if.else
  %dst_port10 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 3, !dbg !65
  %3 = load i16, i16* %dst_port10, align 2, !dbg !65
  %conv11 = zext i16 %3 to i32, !dbg !66
  %cmp12 = icmp eq i32 %conv11, 443, !dbg !67
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 4, i32 0, i64 -1), !dbg !68
  br i1 %cmp12, label %if.then14, label %if.else15, !dbg !68

if.then14:                                        ; preds = %land.lhs.true9
  call void @llvm.dbg.value(metadata i32 20, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end72, !dbg !69

if.else15:                                        ; preds = %land.lhs.true9, %if.else
  %protocol16 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 4, !dbg !71
  %4 = load i8, i8* %protocol16, align 4, !dbg !71
  %conv17 = zext i8 %4 to i32, !dbg !73
  %cmp18 = icmp eq i32 %conv17, 1, !dbg !74
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 5, i32 0, i64 -1), !dbg !75
  br i1 %cmp18, label %land.lhs.true20, label %if.else26, !dbg !75

land.lhs.true20:                                  ; preds = %if.else15
  %dst_port21 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 3, !dbg !76
  %5 = load i16, i16* %dst_port21, align 2, !dbg !76
  %conv22 = zext i16 %5 to i32, !dbg !77
  %cmp23 = icmp eq i32 %conv22, 53, !dbg !78
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 6, i32 0, i64 -1), !dbg !79
  br i1 %cmp23, label %if.then25, label %if.else26, !dbg !79

if.then25:                                        ; preds = %land.lhs.true20
  call void @llvm.dbg.value(metadata i32 30, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end71, !dbg !80

if.else26:                                        ; preds = %land.lhs.true20, %if.else15
  %src_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 0, !dbg !82
  %6 = load i32, i32* %src_ip, align 4, !dbg !82
  %and = and i32 %6, -16777216, !dbg !84
  %cmp27 = icmp eq i32 %and, 167772160, !dbg !85
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 7, i32 0, i64 -1), !dbg !86
  br i1 %cmp27, label %if.then29, label %if.else30, !dbg !86

if.then29:                                        ; preds = %if.else26
  call void @llvm.dbg.value(metadata i32 40, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end70, !dbg !87

if.else30:                                        ; preds = %if.else26
  %dst_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 1, !dbg !89
  %7 = load i32, i32* %dst_ip, align 4, !dbg !89
  %and31 = and i32 %7, -65536, !dbg !91
  %cmp32 = icmp eq i32 %and31, -1062731776, !dbg !92
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 8, i32 0, i64 -1), !dbg !93
  br i1 %cmp32, label %if.then34, label %if.else35, !dbg !93

if.then34:                                        ; preds = %if.else30
  call void @llvm.dbg.value(metadata i32 50, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end69, !dbg !94

if.else35:                                        ; preds = %if.else30
  %flags = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 5, !dbg !96
  %8 = load i8, i8* %flags, align 1, !dbg !96
  %conv36 = zext i8 %8 to i32, !dbg !98
  %and37 = and i32 %conv36, 18, !dbg !99
  %cmp38 = icmp eq i32 %and37, 18, !dbg !100
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 9, i32 0, i64 -1), !dbg !101
  br i1 %cmp38, label %if.then40, label %if.else41, !dbg !101

if.then40:                                        ; preds = %if.else35
  call void @llvm.dbg.value(metadata i32 60, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end68, !dbg !102

if.else41:                                        ; preds = %if.else35
  %flags42 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 5, !dbg !104
  %9 = load i8, i8* %flags42, align 1, !dbg !104
  %conv43 = zext i8 %9 to i32, !dbg !106
  %and44 = and i32 %conv43, 4, !dbg !107
  %cmp45 = icmp ne i32 %and44, 0, !dbg !108
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 10, i32 0, i64 -1), !dbg !109
  br i1 %cmp45, label %if.then47, label %if.else48, !dbg !109

if.then47:                                        ; preds = %if.else41
  call void @llvm.dbg.value(metadata i32 70, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end67, !dbg !110

if.else48:                                        ; preds = %if.else41
  %length = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 6, !dbg !112
  %10 = load i16, i16* %length, align 2, !dbg !112
  %conv49 = zext i16 %10 to i32, !dbg !114
  %cmp50 = icmp slt i32 %conv49, 128, !dbg !115
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 11, i32 0, i64 -1), !dbg !116
  br i1 %cmp50, label %if.then52, label %if.else53, !dbg !116

if.then52:                                        ; preds = %if.else48
  call void @llvm.dbg.value(metadata i32 80, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end66, !dbg !117

if.else53:                                        ; preds = %if.else48
  %src_port = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 2, !dbg !119
  %11 = load i16, i16* %src_port, align 4, !dbg !119
  %conv54 = zext i16 %11 to i32, !dbg !121
  %cmp55 = icmp slt i32 %conv54, 1024, !dbg !122
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 12, i32 0, i64 -1), !dbg !123
  br i1 %cmp55, label %if.then57, label %if.else58, !dbg !123

if.then57:                                        ; preds = %if.else53
  call void @llvm.dbg.value(metadata i32 90, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end65, !dbg !124

if.else58:                                        ; preds = %if.else53
  %dst_port59 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 3, !dbg !126
  %12 = load i16, i16* %dst_port59, align 2, !dbg !126
  %conv60 = zext i16 %12 to i32, !dbg !128
  %cmp61 = icmp sgt i32 %conv60, 49151, !dbg !129
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 13, i32 0, i64 -1), !dbg !130
  br i1 %cmp61, label %if.then63, label %if.else64, !dbg !130

if.then63:                                        ; preds = %if.else58
  call void @llvm.dbg.value(metadata i32 100, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end, !dbg !131

if.else64:                                        ; preds = %if.else58
  call void @llvm.dbg.value(metadata i32 110, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end

if.end:                                           ; preds = %if.else64, %if.then63
  %action.0 = phi i32 [ 100, %if.then63 ], [ 110, %if.else64 ], !dbg !133
  call void @llvm.dbg.value(metadata i32 %action.0, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end65

if.end65:                                         ; preds = %if.end, %if.then57
  %action.1 = phi i32 [ 90, %if.then57 ], [ %action.0, %if.end ], !dbg !134
  call void @llvm.dbg.value(metadata i32 %action.1, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end66

if.end66:                                         ; preds = %if.end65, %if.then52
  %action.2 = phi i32 [ 80, %if.then52 ], [ %action.1, %if.end65 ], !dbg !135
  call void @llvm.dbg.value(metadata i32 %action.2, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end67

if.end67:                                         ; preds = %if.end66, %if.then47
  %action.3 = phi i32 [ 70, %if.then47 ], [ %action.2, %if.end66 ], !dbg !136
  call void @llvm.dbg.value(metadata i32 %action.3, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end68

if.end68:                                         ; preds = %if.end67, %if.then40
  %action.4 = phi i32 [ 60, %if.then40 ], [ %action.3, %if.end67 ], !dbg !137
  call void @llvm.dbg.value(metadata i32 %action.4, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end69

if.end69:                                         ; preds = %if.end68, %if.then34
  %action.5 = phi i32 [ 50, %if.then34 ], [ %action.4, %if.end68 ], !dbg !138
  call void @llvm.dbg.value(metadata i32 %action.5, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end70

if.end70:                                         ; preds = %if.end69, %if.then29
  %action.6 = phi i32 [ 40, %if.then29 ], [ %action.5, %if.end69 ], !dbg !139
  call void @llvm.dbg.value(metadata i32 %action.6, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end71

if.end71:                                         ; preds = %if.end70, %if.then25
  %action.7 = phi i32 [ 30, %if.then25 ], [ %action.6, %if.end70 ], !dbg !140
  call void @llvm.dbg.value(metadata i32 %action.7, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end72

if.end72:                                         ; preds = %if.end71, %if.then14
  %action.8 = phi i32 [ 20, %if.then14 ], [ %action.7, %if.end71 ], !dbg !141
  call void @llvm.dbg.value(metadata i32 %action.8, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end73

if.end73:                                         ; preds = %if.end72, %if.then
  %action.9 = phi i32 [ 10, %if.then ], [ %action.8, %if.end72 ], !dbg !142
  call void @llvm.dbg.value(metadata i32 %action.9, metadata !48, metadata !DIExpression()), !dbg !47
  %src_ip74 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 0, !dbg !143
  %13 = load i32, i32* %src_ip74, align 4, !dbg !143
  %dst_ip75 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 1, !dbg !145
  %14 = load i32, i32* %dst_ip75, align 4, !dbg !145
  %xor = xor i32 %13, %14, !dbg !146
  %and76 = and i32 %xor, 65536, !dbg !147
  %tobool = icmp ne i32 %and76, 0, !dbg !147
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 14, i32 0, i64 -1), !dbg !148
  br i1 %tobool, label %if.then77, label %if.else78, !dbg !148

if.then77:                                        ; preds = %if.end73
  %add = add nsw i32 %action.9, 3, !dbg !149
  call void @llvm.dbg.value(metadata i32 %add, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end80, !dbg !151

if.else78:                                        ; preds = %if.end73
  %add79 = add nsw i32 %action.9, 7, !dbg !152
  call void @llvm.dbg.value(metadata i32 %add79, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end80

if.end80:                                         ; preds = %if.else78, %if.then77
  %action.10 = phi i32 [ %add, %if.then77 ], [ %add79, %if.else78 ], !dbg !154
  call void @llvm.dbg.value(metadata i32 %action.10, metadata !48, metadata !DIExpression()), !dbg !47
  %src_port81 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 2, !dbg !155
  %15 = load i16, i16* %src_port81, align 4, !dbg !155
  %conv82 = zext i16 %15 to i32, !dbg !157
  %dst_port83 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 3, !dbg !158
  %16 = load i16, i16* %dst_port83, align 2, !dbg !158
  %conv84 = zext i16 %16 to i32, !dbg !159
  %xor85 = xor i32 %conv82, %conv84, !dbg !160
  %and86 = and i32 %xor85, 32, !dbg !161
  %tobool87 = icmp ne i32 %and86, 0, !dbg !161
  call void @llvm.pseudoprobe(i64 3686822062696123399, i64 15, i32 0, i64 -1), !dbg !162
  br i1 %tobool87, label %if.then88, label %if.else90, !dbg !162

if.then88:                                        ; preds = %if.end80
  %add89 = add nsw i32 %action.10, 11, !dbg !163
  call void @llvm.dbg.value(metadata i32 %add89, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end92, !dbg !165

if.else90:                                        ; preds = %if.end80
  %add91 = add nsw i32 %action.10, 13, !dbg !166
  call void @llvm.dbg.value(metadata i32 %add91, metadata !48, metadata !DIExpression()), !dbg !47
  br label %if.end92

if.end92:                                         ; preds = %if.else90, %if.then88
  %action.11 = phi i32 [ %add89, %if.then88 ], [ %add91, %if.else90 ], !dbg !168
  call void @llvm.dbg.value(metadata i32 %action.11, metadata !48, metadata !DIExpression()), !dbg !47
  ret i32 %action.11, !dbg !169
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !170 {
entry:
  %state = alloca i32, align 4
  %pkt = alloca %struct.Packet, align 4
  %call = call i64 @read_packet_count(), !dbg !173
  call void @llvm.dbg.value(metadata i64 %call, metadata !174, metadata !DIExpression()), !dbg !176
  call void @llvm.dbg.declare(metadata i32* %state, metadata !177, metadata !DIExpression()), !dbg !178
  store i32 2135587861, i32* %state, align 4, !dbg !178
  call void @llvm.dbg.value(metadata i64 0, metadata !179, metadata !DIExpression()), !dbg !176
  call void @llvm.dbg.value(metadata i64 0, metadata !180, metadata !DIExpression()), !dbg !182
  br label %for.cond, !dbg !183

for.cond:                                         ; preds = %for.inc, %entry
  %checksum.0 = phi i64 [ 0, %entry ], [ %xor, %for.inc ], !dbg !176
  %i.0 = phi i64 [ 0, %entry ], [ %inc, %for.inc ], !dbg !182
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !180, metadata !DIExpression()), !dbg !182
  call void @llvm.dbg.value(metadata i64 %checksum.0, metadata !179, metadata !DIExpression()), !dbg !176
  %cmp = icmp slt i64 %i.0, %call, !dbg !184
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1), !dbg !186
  br i1 %cmp, label %for.body, label %for.end, !dbg !186

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata %struct.Packet* %pkt, metadata !187, metadata !DIExpression()), !dbg !189
  %call1 = call { i64, i64 } @make_packet(i32* %state), !dbg !190
  %0 = bitcast %struct.Packet* %pkt to { i64, i64 }*, !dbg !190
  %1 = getelementptr inbounds { i64, i64 }, { i64, i64 }* %0, i32 0, i32 0, !dbg !190
  %2 = extractvalue { i64, i64 } %call1, 0, !dbg !190
  store i64 %2, i64* %1, align 4, !dbg !190
  %3 = getelementptr inbounds { i64, i64 }, { i64, i64 }* %0, i32 0, i32 1, !dbg !190
  %4 = extractvalue { i64, i64 } %call1, 1, !dbg !190
  store i64 %4, i64* %3, align 4, !dbg !190
  %call2 = call i32 @classify_packet(%struct.Packet* %pkt), !dbg !191
  %conv = zext i32 %call2 to i64, !dbg !192
  %add = add i64 %checksum.0, %conv, !dbg !193
  call void @llvm.dbg.value(metadata i64 %add, metadata !179, metadata !DIExpression()), !dbg !176
  %5 = load i32, i32* %state, align 4, !dbg !194
  %conv3 = zext i32 %5 to i64, !dbg !195
  %and = and i64 %i.0, 7, !dbg !196
  %shl = shl i64 %conv3, %and, !dbg !197
  %xor = xor i64 %add, %shl, !dbg !198
  call void @llvm.dbg.value(metadata i64 %xor, metadata !179, metadata !DIExpression()), !dbg !176
  br label %for.inc, !dbg !199

for.inc:                                          ; preds = %for.body
  %inc = add nsw i64 %i.0, 1, !dbg !200
  call void @llvm.dbg.value(metadata i64 %inc, metadata !180, metadata !DIExpression()), !dbg !182
  br label %for.cond, !dbg !201, !llvm.loop !202

for.end:                                          ; preds = %for.cond
  %call4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str, i64 0, i64 0), i64 %checksum.0), !dbg !205
  ret i32 0, !dbg !206
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @read_packet_count() #0 !dbg !207 {
entry:
  %end = alloca i8*, align 8
  %call = call i8* @getenv(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @.str.1, i64 0, i64 0)) #5, !dbg !210
  call void @llvm.dbg.value(metadata i8* %call, metadata !211, metadata !DIExpression()), !dbg !215
  %cmp = icmp eq i8* %call, null, !dbg !216
  call void @llvm.pseudoprobe(i64 2962492835188646873, i64 1, i32 0, i64 -1), !dbg !218
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !218

lor.lhs.false:                                    ; preds = %entry
  %arrayidx = getelementptr inbounds i8, i8* %call, i64 0, !dbg !219
  %0 = load i8, i8* %arrayidx, align 1, !dbg !219
  %conv = sext i8 %0 to i32, !dbg !219
  %cmp1 = icmp eq i32 %conv, 0, !dbg !220
  call void @llvm.pseudoprobe(i64 2962492835188646873, i64 2, i32 0, i64 -1), !dbg !221
  br i1 %cmp1, label %if.then, label %if.end, !dbg !221

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return, !dbg !222

if.end:                                           ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i8** %end, metadata !224, metadata !DIExpression()), !dbg !226
  store i8* null, i8** %end, align 8, !dbg !226
  %call3 = call i64 @strtol(i8* %call, i8** %end, i32 10) #5, !dbg !227
  call void @llvm.dbg.value(metadata i64 %call3, metadata !228, metadata !DIExpression()), !dbg !215
  %1 = load i8*, i8** %end, align 8, !dbg !229
  %cmp4 = icmp eq i8* %1, %call, !dbg !231
  call void @llvm.pseudoprobe(i64 2962492835188646873, i64 3, i32 0, i64 -1), !dbg !232
  br i1 %cmp4, label %if.then9, label %lor.lhs.false6, !dbg !232

lor.lhs.false6:                                   ; preds = %if.end
  %cmp7 = icmp sle i64 %call3, 0, !dbg !233
  call void @llvm.pseudoprobe(i64 2962492835188646873, i64 4, i32 0, i64 -1), !dbg !234
  br i1 %cmp7, label %if.then9, label %if.end10, !dbg !234

if.then9:                                         ; preds = %lor.lhs.false6, %if.end
  br label %return, !dbg !235

if.end10:                                         ; preds = %lor.lhs.false6
  br label %return, !dbg !237

return:                                           ; preds = %if.end10, %if.then9, %if.then
  %retval.0 = phi i64 [ 20000000, %if.then ], [ 20000000, %if.then9 ], [ %call3, %if.end10 ], !dbg !215
  ret i64 %retval.0, !dbg !238
}

; Function Attrs: noinline nounwind uwtable
define internal { i64, i64 } @make_packet(i32* %state) #0 !dbg !239 {
entry:
  %retval = alloca %struct.Packet, align 4
  call void @llvm.dbg.value(metadata i32* %state, metadata !243, metadata !DIExpression()), !dbg !244
  call void @llvm.dbg.declare(metadata %struct.Packet* %retval, metadata !245, metadata !DIExpression()), !dbg !246
  %call = call i32 @next_u32(i32* %state), !dbg !247
  call void @llvm.dbg.value(metadata i32 %call, metadata !248, metadata !DIExpression()), !dbg !244
  %call1 = call i32 @next_u32(i32* %state), !dbg !249
  call void @llvm.dbg.value(metadata i32 %call1, metadata !250, metadata !DIExpression()), !dbg !244
  %call2 = call i32 @next_u32(i32* %state), !dbg !251
  call void @llvm.dbg.value(metadata i32 %call2, metadata !252, metadata !DIExpression()), !dbg !244
  %src_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 0, !dbg !253
  store i32 %call, i32* %src_ip, align 4, !dbg !254
  %dst_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 1, !dbg !255
  store i32 %call1, i32* %dst_ip, align 4, !dbg !256
  %and = and i32 %call2, 65535, !dbg !257
  %conv = trunc i32 %and to i16, !dbg !258
  %src_port = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 2, !dbg !259
  store i16 %conv, i16* %src_port, align 4, !dbg !260
  %shr = lshr i32 %call2, 16, !dbg !261
  %and3 = and i32 %shr, 65535, !dbg !262
  %conv4 = trunc i32 %and3 to i16, !dbg !263
  %dst_port = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 3, !dbg !264
  store i16 %conv4, i16* %dst_port, align 2, !dbg !265
  %shr5 = lshr i32 %call, 24, !dbg !266
  %rem = urem i32 %shr5, 3, !dbg !267
  %conv6 = trunc i32 %rem to i8, !dbg !268
  %protocol = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 4, !dbg !269
  store i8 %conv6, i8* %protocol, align 4, !dbg !270
  %shr7 = lshr i32 %call1, 16, !dbg !271
  %and8 = and i32 %shr7, 63, !dbg !272
  %conv9 = trunc i32 %and8 to i8, !dbg !273
  %flags = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 5, !dbg !274
  store i8 %conv9, i8* %flags, align 1, !dbg !275
  %call10 = call i32 @next_u32(i32* %state), !dbg !276
  %and11 = and i32 %call10, 1535, !dbg !277
  %add = add i32 64, %and11, !dbg !278
  %conv12 = trunc i32 %add to i16, !dbg !279
  %length = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 6, !dbg !280
  store i16 %conv12, i16* %length, align 2, !dbg !281
  %0 = bitcast %struct.Packet* %retval to { i64, i64 }*, !dbg !282
  %1 = load { i64, i64 }, { i64, i64 }* %0, align 4, !dbg !282
  ret { i64, i64 } %1, !dbg !282
}

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @next_u32(i32* %state) #0 !dbg !283 {
entry:
  call void @llvm.dbg.value(metadata i32* %state, metadata !286, metadata !DIExpression()), !dbg !287
  %0 = load i32, i32* %state, align 4, !dbg !288
  call void @llvm.dbg.value(metadata i32 %0, metadata !289, metadata !DIExpression()), !dbg !287
  %shl = shl i32 %0, 13, !dbg !290
  %xor = xor i32 %0, %shl, !dbg !291
  call void @llvm.dbg.value(metadata i32 %xor, metadata !289, metadata !DIExpression()), !dbg !287
  %shr = lshr i32 %xor, 17, !dbg !292
  %xor1 = xor i32 %xor, %shr, !dbg !293
  call void @llvm.dbg.value(metadata i32 %xor1, metadata !289, metadata !DIExpression()), !dbg !287
  %shl2 = shl i32 %xor1, 5, !dbg !294
  %xor3 = xor i32 %xor1, %shl2, !dbg !295
  call void @llvm.dbg.value(metadata i32 %xor3, metadata !289, metadata !DIExpression()), !dbg !287
  store i32 %xor3, i32* %state, align 4, !dbg !296
  ret i32 %xor3, !dbg !297
}

; Function Attrs: nounwind
declare dso_local i8* @getenv(i8*) #3

; Function Attrs: nounwind
declare dso_local i64 @strtol(i8*, i8**, i32) #3

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

; Function Attrs: inaccessiblememonly nounwind willreturn
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #4

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { inaccessiblememonly nounwind willreturn }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.ident = !{!20}
!llvm.module.flags = !{!21, !22, !23, !24, !25}
!llvm.pseudo_probe_desc = !{!26, !27, !28}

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
!26 = !{i64 3686822062696123399, i64 930609498919, !"classify_packet"}
!27 = !{i64 -2624081020897602054, i64 88680961901, !"main"}
!28 = !{i64 2962492835188646873, i64 189875178440, !"read_packet_count"}
!29 = distinct !DISubprogram(name: "classify_packet", scope: !30, file: !30, line: 56, type: !31, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!30 = !DIFile(filename: "packet_classifier.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/packet_classifier")
!31 = !DISubroutineType(types: !32)
!32 = !{!33, !34}
!33 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!35 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !36)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "Packet", file: !30, line: 15, baseType: !37)
!37 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !30, line: 7, size: 128, elements: !38)
!38 = !{!39, !40, !41, !42, !43, !44, !45}
!39 = !DIDerivedType(tag: DW_TAG_member, name: "src_ip", scope: !37, file: !30, line: 8, baseType: !4, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "dst_ip", scope: !37, file: !30, line: 9, baseType: !4, size: 32, offset: 32)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "src_port", scope: !37, file: !30, line: 10, baseType: !14, size: 16, offset: 64)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "dst_port", scope: !37, file: !30, line: 11, baseType: !14, size: 16, offset: 80)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "protocol", scope: !37, file: !30, line: 12, baseType: !17, size: 8, offset: 96)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !37, file: !30, line: 13, baseType: !17, size: 8, offset: 104)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !37, file: !30, line: 14, baseType: !14, size: 16, offset: 112)
!46 = !DILocalVariable(name: "pkt", arg: 1, scope: !29, file: !30, line: 56, type: !34)
!47 = !DILocation(line: 0, scope: !29)
!48 = !DILocalVariable(name: "action", scope: !29, file: !30, line: 57, type: !33)
!49 = !DILocation(line: 59, column: 14, scope: !50)
!50 = distinct !DILexicalBlock(scope: !29, file: !30, line: 59, column: 9)
!51 = !DILocation(line: 59, column: 9, scope: !50)
!52 = !DILocation(line: 59, column: 23, scope: !50)
!53 = !DILocation(line: 59, column: 28, scope: !50)
!54 = !DILocation(line: 59, column: 36, scope: !50)
!55 = !DILocation(line: 59, column: 31, scope: !50)
!56 = !DILocation(line: 59, column: 45, scope: !50)
!57 = !DILocation(line: 59, column: 9, scope: !29)
!58 = !DILocation(line: 61, column: 5, scope: !59)
!59 = distinct !DILexicalBlock(scope: !50, file: !30, line: 59, column: 52)
!60 = !DILocation(line: 61, column: 21, scope: !61)
!61 = distinct !DILexicalBlock(scope: !50, file: !30, line: 61, column: 16)
!62 = !DILocation(line: 61, column: 16, scope: !61)
!63 = !DILocation(line: 61, column: 30, scope: !61)
!64 = !DILocation(line: 61, column: 35, scope: !61)
!65 = !DILocation(line: 61, column: 43, scope: !61)
!66 = !DILocation(line: 61, column: 38, scope: !61)
!67 = !DILocation(line: 61, column: 52, scope: !61)
!68 = !DILocation(line: 61, column: 16, scope: !50)
!69 = !DILocation(line: 63, column: 5, scope: !70)
!70 = distinct !DILexicalBlock(scope: !61, file: !30, line: 61, column: 60)
!71 = !DILocation(line: 63, column: 21, scope: !72)
!72 = distinct !DILexicalBlock(scope: !61, file: !30, line: 63, column: 16)
!73 = !DILocation(line: 63, column: 16, scope: !72)
!74 = !DILocation(line: 63, column: 30, scope: !72)
!75 = !DILocation(line: 63, column: 35, scope: !72)
!76 = !DILocation(line: 63, column: 43, scope: !72)
!77 = !DILocation(line: 63, column: 38, scope: !72)
!78 = !DILocation(line: 63, column: 52, scope: !72)
!79 = !DILocation(line: 63, column: 16, scope: !61)
!80 = !DILocation(line: 65, column: 5, scope: !81)
!81 = distinct !DILexicalBlock(scope: !72, file: !30, line: 63, column: 59)
!82 = !DILocation(line: 65, column: 22, scope: !83)
!83 = distinct !DILexicalBlock(scope: !72, file: !30, line: 65, column: 16)
!84 = !DILocation(line: 65, column: 29, scope: !83)
!85 = !DILocation(line: 65, column: 44, scope: !83)
!86 = !DILocation(line: 65, column: 16, scope: !72)
!87 = !DILocation(line: 67, column: 5, scope: !88)
!88 = distinct !DILexicalBlock(scope: !83, file: !30, line: 65, column: 60)
!89 = !DILocation(line: 67, column: 22, scope: !90)
!90 = distinct !DILexicalBlock(scope: !83, file: !30, line: 67, column: 16)
!91 = !DILocation(line: 67, column: 29, scope: !90)
!92 = !DILocation(line: 67, column: 44, scope: !90)
!93 = !DILocation(line: 67, column: 16, scope: !83)
!94 = !DILocation(line: 69, column: 5, scope: !95)
!95 = distinct !DILexicalBlock(scope: !90, file: !30, line: 67, column: 60)
!96 = !DILocation(line: 69, column: 22, scope: !97)
!97 = distinct !DILexicalBlock(scope: !90, file: !30, line: 69, column: 16)
!98 = !DILocation(line: 69, column: 17, scope: !97)
!99 = !DILocation(line: 69, column: 28, scope: !97)
!100 = !DILocation(line: 69, column: 37, scope: !97)
!101 = !DILocation(line: 69, column: 16, scope: !90)
!102 = !DILocation(line: 71, column: 5, scope: !103)
!103 = distinct !DILexicalBlock(scope: !97, file: !30, line: 69, column: 47)
!104 = !DILocation(line: 71, column: 22, scope: !105)
!105 = distinct !DILexicalBlock(scope: !97, file: !30, line: 71, column: 16)
!106 = !DILocation(line: 71, column: 17, scope: !105)
!107 = !DILocation(line: 71, column: 28, scope: !105)
!108 = !DILocation(line: 71, column: 37, scope: !105)
!109 = !DILocation(line: 71, column: 16, scope: !97)
!110 = !DILocation(line: 73, column: 5, scope: !111)
!111 = distinct !DILexicalBlock(scope: !105, file: !30, line: 71, column: 43)
!112 = !DILocation(line: 73, column: 21, scope: !113)
!113 = distinct !DILexicalBlock(scope: !105, file: !30, line: 73, column: 16)
!114 = !DILocation(line: 73, column: 16, scope: !113)
!115 = !DILocation(line: 73, column: 28, scope: !113)
!116 = !DILocation(line: 73, column: 16, scope: !105)
!117 = !DILocation(line: 75, column: 5, scope: !118)
!118 = distinct !DILexicalBlock(scope: !113, file: !30, line: 73, column: 35)
!119 = !DILocation(line: 75, column: 21, scope: !120)
!120 = distinct !DILexicalBlock(scope: !113, file: !30, line: 75, column: 16)
!121 = !DILocation(line: 75, column: 16, scope: !120)
!122 = !DILocation(line: 75, column: 30, scope: !120)
!123 = !DILocation(line: 75, column: 16, scope: !113)
!124 = !DILocation(line: 77, column: 5, scope: !125)
!125 = distinct !DILexicalBlock(scope: !120, file: !30, line: 75, column: 38)
!126 = !DILocation(line: 77, column: 21, scope: !127)
!127 = distinct !DILexicalBlock(scope: !120, file: !30, line: 77, column: 16)
!128 = !DILocation(line: 77, column: 16, scope: !127)
!129 = !DILocation(line: 77, column: 30, scope: !127)
!130 = !DILocation(line: 77, column: 16, scope: !120)
!131 = !DILocation(line: 79, column: 5, scope: !132)
!132 = distinct !DILexicalBlock(scope: !127, file: !30, line: 77, column: 39)
!133 = !DILocation(line: 0, scope: !127)
!134 = !DILocation(line: 0, scope: !120)
!135 = !DILocation(line: 0, scope: !113)
!136 = !DILocation(line: 0, scope: !105)
!137 = !DILocation(line: 0, scope: !97)
!138 = !DILocation(line: 0, scope: !90)
!139 = !DILocation(line: 0, scope: !83)
!140 = !DILocation(line: 0, scope: !72)
!141 = !DILocation(line: 0, scope: !61)
!142 = !DILocation(line: 0, scope: !50)
!143 = !DILocation(line: 83, column: 15, scope: !144)
!144 = distinct !DILexicalBlock(scope: !29, file: !30, line: 83, column: 9)
!145 = !DILocation(line: 83, column: 29, scope: !144)
!146 = !DILocation(line: 83, column: 22, scope: !144)
!147 = !DILocation(line: 83, column: 37, scope: !144)
!148 = !DILocation(line: 83, column: 9, scope: !29)
!149 = !DILocation(line: 84, column: 16, scope: !150)
!150 = distinct !DILexicalBlock(scope: !144, file: !30, line: 83, column: 52)
!151 = !DILocation(line: 85, column: 5, scope: !150)
!152 = !DILocation(line: 86, column: 16, scope: !153)
!153 = distinct !DILexicalBlock(scope: !144, file: !30, line: 85, column: 12)
!154 = !DILocation(line: 0, scope: !144)
!155 = !DILocation(line: 89, column: 15, scope: !156)
!156 = distinct !DILexicalBlock(scope: !29, file: !30, line: 89, column: 9)
!157 = !DILocation(line: 89, column: 10, scope: !156)
!158 = !DILocation(line: 89, column: 31, scope: !156)
!159 = !DILocation(line: 89, column: 26, scope: !156)
!160 = !DILocation(line: 89, column: 24, scope: !156)
!161 = !DILocation(line: 89, column: 41, scope: !156)
!162 = !DILocation(line: 89, column: 9, scope: !29)
!163 = !DILocation(line: 90, column: 16, scope: !164)
!164 = distinct !DILexicalBlock(scope: !156, file: !30, line: 89, column: 50)
!165 = !DILocation(line: 91, column: 5, scope: !164)
!166 = !DILocation(line: 92, column: 16, scope: !167)
!167 = distinct !DILexicalBlock(scope: !156, file: !30, line: 91, column: 12)
!168 = !DILocation(line: 0, scope: !156)
!169 = !DILocation(line: 95, column: 5, scope: !29)
!170 = distinct !DISubprogram(name: "main", scope: !30, file: !30, line: 98, type: !171, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!171 = !DISubroutineType(types: !172)
!172 = !{!33}
!173 = !DILocation(line: 99, column: 20, scope: !170)
!174 = !DILocalVariable(name: "packets", scope: !170, file: !30, line: 99, type: !175)
!175 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!176 = !DILocation(line: 0, scope: !170)
!177 = !DILocalVariable(name: "state", scope: !170, file: !30, line: 100, type: !4)
!178 = !DILocation(line: 100, column: 14, scope: !170)
!179 = !DILocalVariable(name: "checksum", scope: !170, file: !30, line: 101, type: !9)
!180 = !DILocalVariable(name: "i", scope: !181, file: !30, line: 103, type: !175)
!181 = distinct !DILexicalBlock(scope: !170, file: !30, line: 103, column: 5)
!182 = !DILocation(line: 0, scope: !181)
!183 = !DILocation(line: 103, column: 10, scope: !181)
!184 = !DILocation(line: 103, column: 24, scope: !185)
!185 = distinct !DILexicalBlock(scope: !181, file: !30, line: 103, column: 5)
!186 = !DILocation(line: 103, column: 5, scope: !181)
!187 = !DILocalVariable(name: "pkt", scope: !188, file: !30, line: 104, type: !36)
!188 = distinct !DILexicalBlock(scope: !185, file: !30, line: 103, column: 40)
!189 = !DILocation(line: 104, column: 16, scope: !188)
!190 = !DILocation(line: 104, column: 22, scope: !188)
!191 = !DILocation(line: 105, column: 31, scope: !188)
!192 = !DILocation(line: 105, column: 21, scope: !188)
!193 = !DILocation(line: 105, column: 18, scope: !188)
!194 = !DILocation(line: 106, column: 31, scope: !188)
!195 = !DILocation(line: 106, column: 21, scope: !188)
!196 = !DILocation(line: 106, column: 43, scope: !188)
!197 = !DILocation(line: 106, column: 37, scope: !188)
!198 = !DILocation(line: 106, column: 18, scope: !188)
!199 = !DILocation(line: 107, column: 5, scope: !188)
!200 = !DILocation(line: 103, column: 35, scope: !185)
!201 = !DILocation(line: 103, column: 5, scope: !185)
!202 = distinct !{!202, !186, !203, !204}
!203 = !DILocation(line: 107, column: 5, scope: !181)
!204 = !{!"llvm.loop.mustprogress"}
!205 = !DILocation(line: 109, column: 5, scope: !170)
!206 = !DILocation(line: 110, column: 5, scope: !170)
!207 = distinct !DISubprogram(name: "read_packet_count", scope: !30, file: !30, line: 26, type: !208, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!208 = !DISubroutineType(types: !209)
!209 = !{!175}
!210 = !DILocation(line: 27, column: 23, scope: !207)
!211 = !DILocalVariable(name: "raw", scope: !207, file: !30, line: 27, type: !212)
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !213, size: 64)
!213 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !214)
!214 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!215 = !DILocation(line: 0, scope: !207)
!216 = !DILocation(line: 28, column: 13, scope: !217)
!217 = distinct !DILexicalBlock(scope: !207, file: !30, line: 28, column: 9)
!218 = !DILocation(line: 28, column: 21, scope: !217)
!219 = !DILocation(line: 28, column: 24, scope: !217)
!220 = !DILocation(line: 28, column: 31, scope: !217)
!221 = !DILocation(line: 28, column: 9, scope: !207)
!222 = !DILocation(line: 29, column: 9, scope: !223)
!223 = distinct !DILexicalBlock(scope: !217, file: !30, line: 28, column: 40)
!224 = !DILocalVariable(name: "end", scope: !207, file: !30, line: 32, type: !225)
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !214, size: 64)
!226 = !DILocation(line: 32, column: 11, scope: !207)
!227 = !DILocation(line: 33, column: 18, scope: !207)
!228 = !DILocalVariable(name: "value", scope: !207, file: !30, line: 33, type: !175)
!229 = !DILocation(line: 34, column: 9, scope: !230)
!230 = distinct !DILexicalBlock(scope: !207, file: !30, line: 34, column: 9)
!231 = !DILocation(line: 34, column: 13, scope: !230)
!232 = !DILocation(line: 34, column: 20, scope: !230)
!233 = !DILocation(line: 34, column: 29, scope: !230)
!234 = !DILocation(line: 34, column: 9, scope: !207)
!235 = !DILocation(line: 35, column: 9, scope: !236)
!236 = distinct !DILexicalBlock(scope: !230, file: !30, line: 34, column: 35)
!237 = !DILocation(line: 37, column: 5, scope: !207)
!238 = !DILocation(line: 38, column: 1, scope: !207)
!239 = distinct !DISubprogram(name: "make_packet", scope: !30, file: !30, line: 40, type: !240, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!240 = !DISubroutineType(types: !241)
!241 = !{!36, !242}
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!243 = !DILocalVariable(name: "state", arg: 1, scope: !239, file: !30, line: 40, type: !242)
!244 = !DILocation(line: 0, scope: !239)
!245 = !DILocalVariable(name: "pkt", scope: !239, file: !30, line: 41, type: !36)
!246 = !DILocation(line: 41, column: 12, scope: !239)
!247 = !DILocation(line: 42, column: 18, scope: !239)
!248 = !DILocalVariable(name: "a", scope: !239, file: !30, line: 42, type: !4)
!249 = !DILocation(line: 43, column: 18, scope: !239)
!250 = !DILocalVariable(name: "b", scope: !239, file: !30, line: 43, type: !4)
!251 = !DILocation(line: 44, column: 18, scope: !239)
!252 = !DILocalVariable(name: "c", scope: !239, file: !30, line: 44, type: !4)
!253 = !DILocation(line: 46, column: 9, scope: !239)
!254 = !DILocation(line: 46, column: 16, scope: !239)
!255 = !DILocation(line: 47, column: 9, scope: !239)
!256 = !DILocation(line: 47, column: 16, scope: !239)
!257 = !DILocation(line: 48, column: 33, scope: !239)
!258 = !DILocation(line: 48, column: 20, scope: !239)
!259 = !DILocation(line: 48, column: 9, scope: !239)
!260 = !DILocation(line: 48, column: 18, scope: !239)
!261 = !DILocation(line: 49, column: 34, scope: !239)
!262 = !DILocation(line: 49, column: 41, scope: !239)
!263 = !DILocation(line: 49, column: 20, scope: !239)
!264 = !DILocation(line: 49, column: 9, scope: !239)
!265 = !DILocation(line: 49, column: 18, scope: !239)
!266 = !DILocation(line: 50, column: 33, scope: !239)
!267 = !DILocation(line: 50, column: 40, scope: !239)
!268 = !DILocation(line: 50, column: 20, scope: !239)
!269 = !DILocation(line: 50, column: 9, scope: !239)
!270 = !DILocation(line: 50, column: 18, scope: !239)
!271 = !DILocation(line: 51, column: 30, scope: !239)
!272 = !DILocation(line: 51, column: 37, scope: !239)
!273 = !DILocation(line: 51, column: 17, scope: !239)
!274 = !DILocation(line: 51, column: 9, scope: !239)
!275 = !DILocation(line: 51, column: 15, scope: !239)
!276 = !DILocation(line: 52, column: 36, scope: !239)
!277 = !DILocation(line: 52, column: 52, scope: !239)
!278 = !DILocation(line: 52, column: 33, scope: !239)
!279 = !DILocation(line: 52, column: 18, scope: !239)
!280 = !DILocation(line: 52, column: 9, scope: !239)
!281 = !DILocation(line: 52, column: 16, scope: !239)
!282 = !DILocation(line: 53, column: 5, scope: !239)
!283 = distinct !DISubprogram(name: "next_u32", scope: !30, file: !30, line: 17, type: !284, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!284 = !DISubroutineType(types: !285)
!285 = !{!4, !242}
!286 = !DILocalVariable(name: "state", arg: 1, scope: !283, file: !30, line: 17, type: !242)
!287 = !DILocation(line: 0, scope: !283)
!288 = !DILocation(line: 18, column: 18, scope: !283)
!289 = !DILocalVariable(name: "x", scope: !283, file: !30, line: 18, type: !4)
!290 = !DILocation(line: 19, column: 12, scope: !283)
!291 = !DILocation(line: 19, column: 7, scope: !283)
!292 = !DILocation(line: 20, column: 12, scope: !283)
!293 = !DILocation(line: 20, column: 7, scope: !283)
!294 = !DILocation(line: 21, column: 12, scope: !283)
!295 = !DILocation(line: 21, column: 7, scope: !283)
!296 = !DILocation(line: 22, column: 12, scope: !283)
!297 = !DILocation(line: 23, column: 5, scope: !283)
