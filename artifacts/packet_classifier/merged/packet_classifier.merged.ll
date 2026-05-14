; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/packet_classifier/merged/packet_classifier.merged.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Packet = type { i32, i32, i16, i16, i8, i8, i16 }

@.str = private unnamed_addr constant [6 x i8] c"%llu\0A\00", align 1
@.str.1 = private unnamed_addr constant [26 x i8] c"PACKET_CLASSIFIER_PACKETS\00", align 1
@cfmse.dci_gv = private global [8 x i8] zeroinitializer

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @classify_packet(%struct.Packet* %pkt) #0 !dbg !26 {
entry:
  call void @llvm.dbg.value(metadata %struct.Packet* %pkt, metadata !43, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i32 0, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  %protocol = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 4, !dbg !48, !sourceFile !45, !mergedLineNum !50
  %0 = load i8, i8* %protocol, align 4, !dbg !48, !sourceFile !45, !mergedLineNum !50
  %conv = zext i8 %0 to i32, !dbg !51, !sourceFile !45, !mergedLineNum !50
  %cmp = icmp eq i32 %conv, 0, !dbg !52, !sourceFile !45, !mergedLineNum !50
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %land.lhs.true, label %if.else, !dbg !53, !sourceFile !45, !mergedLineNum !50

land.lhs.true:                                    ; preds = %entry
  %dst_port = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 3, !dbg !54, !sourceFile !45, !mergedLineNum !50
  %1 = load i16, i16* %dst_port, align 2, !dbg !54, !sourceFile !45, !mergedLineNum !50
  %conv2 = zext i16 %1 to i32, !dbg !55, !sourceFile !45, !mergedLineNum !50
  %cmp3 = icmp eq i32 %conv2, 80, !dbg !56, !sourceFile !45, !mergedLineNum !50
  br i1 %cmp3, label %if.then, label %if.else, !dbg !57, !sourceFile !45, !mergedLineNum !50

if.then:                                          ; preds = %land.lhs.true
  call void @llvm.dbg.value(metadata i32 10, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end73, !dbg !58, !sourceFile !45, !mergedLineNum !60

if.else:                                          ; preds = %land.lhs.true, %entry
  %protocol5 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 4, !dbg !61, !sourceFile !45, !mergedLineNum !60
  %2 = load i8, i8* %protocol5, align 4, !dbg !61, !sourceFile !45, !mergedLineNum !60
  %conv6 = zext i8 %2 to i32, !dbg !63, !sourceFile !45, !mergedLineNum !60
  %cmp7 = icmp eq i32 %conv6, 0, !dbg !64, !sourceFile !45, !mergedLineNum !60
  br i1 %cmp7, label %land.lhs.true9, label %if.else15, !dbg !65, !sourceFile !45, !mergedLineNum !60

land.lhs.true9:                                   ; preds = %if.else
  %dst_port10 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 3, !dbg !66, !sourceFile !45, !mergedLineNum !60
  %3 = load i16, i16* %dst_port10, align 2, !dbg !66, !sourceFile !45, !mergedLineNum !60
  %conv11 = zext i16 %3 to i32, !dbg !67, !sourceFile !45, !mergedLineNum !60
  %cmp12 = icmp eq i32 %conv11, 443, !dbg !68, !sourceFile !45, !mergedLineNum !60
  br i1 %cmp12, label %if.then14, label %if.else15, !dbg !69, !sourceFile !45, !mergedLineNum !60

if.then14:                                        ; preds = %land.lhs.true9
  call void @llvm.dbg.value(metadata i32 20, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end72, !dbg !70, !sourceFile !45, !mergedLineNum !72

if.else15:                                        ; preds = %land.lhs.true9, %if.else
  %protocol16 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 4, !dbg !73, !sourceFile !45, !mergedLineNum !72
  %4 = load i8, i8* %protocol16, align 4, !dbg !73, !sourceFile !45, !mergedLineNum !72
  %conv17 = zext i8 %4 to i32, !dbg !75, !sourceFile !45, !mergedLineNum !72
  %cmp18 = icmp eq i32 %conv17, 1, !dbg !76, !sourceFile !45, !mergedLineNum !72
  br i1 %cmp18, label %land.lhs.true20, label %if.else26, !dbg !77, !sourceFile !45, !mergedLineNum !72

land.lhs.true20:                                  ; preds = %if.else15
  %dst_port21 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 3, !dbg !78, !sourceFile !45, !mergedLineNum !72
  %5 = load i16, i16* %dst_port21, align 2, !dbg !78, !sourceFile !45, !mergedLineNum !72
  %conv22 = zext i16 %5 to i32, !dbg !79, !sourceFile !45, !mergedLineNum !72
  %cmp23 = icmp eq i32 %conv22, 53, !dbg !80, !sourceFile !45, !mergedLineNum !72
  br i1 %cmp23, label %if.then25, label %if.else26, !dbg !81, !sourceFile !45, !mergedLineNum !72

if.then25:                                        ; preds = %land.lhs.true20
  call void @llvm.dbg.value(metadata i32 30, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end71, !dbg !82, !sourceFile !45, !mergedLineNum !84

if.else26:                                        ; preds = %land.lhs.true20, %if.else15
  %src_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 0, !dbg !85, !sourceFile !45, !mergedLineNum !84
  %6 = load i32, i32* %src_ip, align 4, !dbg !85, !sourceFile !45, !mergedLineNum !84
  %and = and i32 %6, -16777216, !dbg !87, !sourceFile !45, !mergedLineNum !84
  %cmp27 = icmp eq i32 %and, 167772160, !dbg !88, !sourceFile !45, !mergedLineNum !84
  br i1 %cmp27, label %if.then29, label %if.else30, !dbg !89, !sourceFile !45, !mergedLineNum !84

if.then29:                                        ; preds = %if.else26
  call void @llvm.dbg.value(metadata i32 40, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end70, !dbg !90, !sourceFile !45, !mergedLineNum !92

if.else30:                                        ; preds = %if.else26
  %dst_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 1, !dbg !93, !sourceFile !45, !mergedLineNum !92
  %7 = load i32, i32* %dst_ip, align 4, !dbg !93, !sourceFile !45, !mergedLineNum !92
  %and31 = and i32 %7, -65536, !dbg !95, !sourceFile !45, !mergedLineNum !92
  %cmp32 = icmp eq i32 %and31, -1062731776, !dbg !96, !sourceFile !45, !mergedLineNum !92
  br i1 %cmp32, label %if.then34, label %if.else35, !dbg !97, !sourceFile !45, !mergedLineNum !92

if.then34:                                        ; preds = %if.else30
  call void @llvm.dbg.value(metadata i32 50, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end69, !dbg !98, !sourceFile !45, !mergedLineNum !100

if.else35:                                        ; preds = %if.else30
  %flags = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 5, !dbg !101, !sourceFile !45, !mergedLineNum !100
  %8 = load i8, i8* %flags, align 1, !dbg !101, !sourceFile !45, !mergedLineNum !100
  %conv36 = zext i8 %8 to i32, !dbg !103, !sourceFile !45, !mergedLineNum !100
  %and37 = and i32 %conv36, 18, !dbg !104, !sourceFile !45, !mergedLineNum !100
  %cmp38 = icmp eq i32 %and37, 18, !dbg !105, !sourceFile !45, !mergedLineNum !100
  %9 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 5, !dbg !106, !sourceFile !45, !mergedLineNum !108
  %10 = load i8, i8* %9, align 1, !dbg !106, !sourceFile !45, !mergedLineNum !108
  %11 = zext i8 %10 to i32, !dbg !109, !sourceFile !45, !mergedLineNum !108
  %12 = and i32 %11, 4, !dbg !110, !sourceFile !45, !mergedLineNum !108
  %13 = icmp ne i32 %12, 0, !dbg !111, !sourceFile !45, !mergedLineNum !108
  %14 = select i1 %cmp38, i1 true, i1 %13
  br i1 %14, label %merged.bb24, label %merged.bb15

if.end67:                                         ; preds = %merged.bb24
  call void @llvm.dbg.value(metadata i32 %41, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end68, !sourceFile !45, !mergedLineNum !112

if.end68:                                         ; preds = %replicated.bb1, %if.end67
  %action.4 = phi i32 [ 60, %replicated.bb1 ], [ %41, %if.end67 ], !dbg !113, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i32 %action.4, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end69, !sourceFile !45, !mergedLineNum !112

if.end69:                                         ; preds = %if.end68, %if.then34
  %action.5 = phi i32 [ 50, %if.then34 ], [ %action.4, %if.end68 ], !dbg !114, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i32 %action.5, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end70, !sourceFile !45, !mergedLineNum !112

if.end70:                                         ; preds = %if.end69, %if.then29
  %action.6 = phi i32 [ 40, %if.then29 ], [ %action.5, %if.end69 ], !dbg !115, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i32 %action.6, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end71, !sourceFile !45, !mergedLineNum !112

if.end71:                                         ; preds = %if.end70, %if.then25
  %action.7 = phi i32 [ 30, %if.then25 ], [ %action.6, %if.end70 ], !dbg !116, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i32 %action.7, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end72, !sourceFile !45, !mergedLineNum !112

if.end72:                                         ; preds = %if.end71, %if.then14
  %action.8 = phi i32 [ 20, %if.then14 ], [ %action.7, %if.end71 ], !dbg !117, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i32 %action.8, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end73, !sourceFile !45, !mergedLineNum !112

if.end73:                                         ; preds = %if.end72, %if.then
  %action.9 = phi i32 [ 10, %if.then ], [ %action.8, %if.end72 ], !dbg !118, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i32 %action.9, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  %src_ip74 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 0, !dbg !119, !sourceFile !45, !mergedLineNum !121
  %15 = load i32, i32* %src_ip74, align 4, !dbg !119, !sourceFile !45, !mergedLineNum !121
  %dst_ip75 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 1, !dbg !122, !sourceFile !45, !mergedLineNum !121
  %16 = load i32, i32* %dst_ip75, align 4, !dbg !122, !sourceFile !45, !mergedLineNum !121
  %xor = xor i32 %15, %16, !dbg !123, !sourceFile !45, !mergedLineNum !121
  %and76 = and i32 %xor, 65536, !dbg !124, !sourceFile !45, !mergedLineNum !121
  %tobool = icmp ne i32 %and76, 0, !dbg !124, !sourceFile !45, !mergedLineNum !121
  %merged.select = select i1 %tobool, i32 3, i32 7, !dbg !125
  %17 = add nsw i32 %action.9, %merged.select, !dbg !125, !sourceFile !45, !mergedLineNum !127
  %moved.sel28 = select i1 %tobool, i32 %17, i32 %17, !dbg !128
  br label %if.end80

if.end80:                                         ; preds = %if.end73
  call void @llvm.dbg.value(metadata i32 %moved.sel28, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  %src_port81 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 2, !dbg !129, !sourceFile !45, !mergedLineNum !131
  %18 = load i16, i16* %src_port81, align 4, !dbg !129, !sourceFile !45, !mergedLineNum !131
  %conv82 = zext i16 %18 to i32, !dbg !132, !sourceFile !45, !mergedLineNum !131
  %dst_port83 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 3, !dbg !133, !sourceFile !45, !mergedLineNum !131
  %19 = load i16, i16* %dst_port83, align 2, !dbg !133, !sourceFile !45, !mergedLineNum !131
  %conv84 = zext i16 %19 to i32, !dbg !134, !sourceFile !45, !mergedLineNum !131
  %xor85 = xor i32 %conv82, %conv84, !dbg !135, !sourceFile !45, !mergedLineNum !131
  %and86 = and i32 %xor85, 32, !dbg !136, !sourceFile !45, !mergedLineNum !131
  %tobool87 = icmp ne i32 %and86, 0, !dbg !136, !sourceFile !45, !mergedLineNum !131
  %merged.select30 = select i1 %tobool87, i32 11, i32 13, !dbg !137
  %20 = add nsw i32 %moved.sel28, %merged.select30, !dbg !137, !sourceFile !45, !mergedLineNum !139
  %moved.sel32 = select i1 %tobool87, i32 %20, i32 %20, !dbg !140
  br label %if.end92

if.end92:                                         ; preds = %if.end80
  call void @llvm.dbg.value(metadata i32 %moved.sel32, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  ret i32 %moved.sel32, !dbg !141, !sourceFile !45, !mergedLineNum !142

replicated.bb1:                                   ; preds = %merged.bb24
  br label %if.end68

merged.bb13:                                      ; preds = %merged.bb16
  br label %merged.bb14

merged.bb14:                                      ; preds = %merged.bb20, %merged.bb13
  %21 = phi i32 [ 90, %merged.bb20 ], [ %moved.sel26, %merged.bb13 ], !dbg !143, !sourceFile !45, !mergedLineNum !46
  %22 = phi i32 [ 90, %merged.bb20 ], [ %moved.sel26, %merged.bb13 ], !dbg !143, !sourceFile !45, !mergedLineNum !146
  br label %merged.bb21

merged.bb15:                                      ; preds = %if.else35
  %23 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 6, !dbg !147, !sourceFile !45, !mergedLineNum !148
  %24 = load i16, i16* %23, align 2, !dbg !147, !sourceFile !45, !mergedLineNum !148
  %25 = zext i16 %24 to i32, !dbg !149, !sourceFile !45, !mergedLineNum !148
  %26 = icmp slt i32 %25, 128, !dbg !150, !sourceFile !45, !mergedLineNum !148
  %27 = select i1 %cmp38, i1 true, i1 %26
  br i1 %27, label %merged.bb21, label %merged.bb20

merged.bb16:                                      ; preds = %merged.bb20
  %28 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 3, !dbg !151, !sourceFile !45, !mergedLineNum !153
  %29 = load i16, i16* %28, align 2, !dbg !151, !sourceFile !45, !mergedLineNum !153
  %30 = zext i16 %29 to i32, !dbg !154, !sourceFile !45, !mergedLineNum !153
  %31 = icmp sgt i32 %30, 49151, !dbg !155, !sourceFile !45, !mergedLineNum !153
  %32 = select i1 %cmp38, i1 true, i1 %31
  %moved.sel = select i1 %32, i32 100, i32 110, !dbg !156
  %moved.sel26 = select i1 %32, i32 100, i32 110, !dbg !156
  br label %merged.bb13

merged.bb20:                                      ; preds = %merged.bb15
  %33 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 2, !dbg !157, !sourceFile !45, !mergedLineNum !158
  %34 = load i16, i16* %33, align 4, !dbg !157, !sourceFile !45, !mergedLineNum !158
  %35 = zext i16 %34 to i32, !dbg !159, !sourceFile !45, !mergedLineNum !158
  %36 = icmp slt i32 %35, 1024, !dbg !160, !sourceFile !45, !mergedLineNum !158
  %37 = select i1 %cmp38, i1 true, i1 %36
  br i1 %37, label %merged.bb14, label %merged.bb16

merged.bb21:                                      ; preds = %merged.bb15, %merged.bb14
  %38 = phi i32 [ 80, %merged.bb15 ], [ %22, %merged.bb14 ], !dbg !161, !sourceFile !45, !mergedLineNum !46
  %39 = phi i32 [ 80, %merged.bb15 ], [ %22, %merged.bb14 ], !dbg !161, !sourceFile !45, !mergedLineNum !146
  br label %merged.bb24

merged.bb24:                                      ; preds = %if.else35, %merged.bb21
  %40 = phi i32 [ 70, %if.else35 ], [ %39, %merged.bb21 ]
  %41 = phi i32 [ 70, %if.else35 ], [ %39, %merged.bb21 ]
  br i1 %cmp38, label %replicated.bb1, label %if.end67
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !162 {
entry:
  %state = alloca i32, align 4, !sourceFile !45, !mergedLineNum !112
  %pkt = alloca %struct.Packet, align 4, !sourceFile !45, !mergedLineNum !112
  %call = call i64 @read_packet_count(), !dbg !165, !sourceFile !45, !mergedLineNum !166
  call void @llvm.dbg.value(metadata i64 %call, metadata !167, metadata !DIExpression()), !dbg !169, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.declare(metadata i32* %state, metadata !170, metadata !DIExpression()), !dbg !171, !sourceFile !45, !mergedLineNum !172
  store i32 2135587861, i32* %state, align 4, !dbg !171, !sourceFile !45, !mergedLineNum !172
  call void @llvm.dbg.value(metadata i64 0, metadata !173, metadata !DIExpression()), !dbg !169, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i64 0, metadata !174, metadata !DIExpression()), !dbg !176, !sourceFile !45, !mergedLineNum !46
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %for.cond, !dbg !177, !sourceFile !45, !mergedLineNum !178

for.cond:                                         ; preds = %for.inc, %entry
  %checksum.0 = phi i64 [ 0, %entry ], [ %xor, %for.inc ], !dbg !169, !sourceFile !45, !mergedLineNum !46
  %i.0 = phi i64 [ 0, %entry ], [ %inc, %for.inc ], !dbg !176, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !174, metadata !DIExpression()), !dbg !176, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i64 %checksum.0, metadata !173, metadata !DIExpression()), !dbg !169, !sourceFile !45, !mergedLineNum !46
  %cmp = icmp slt i64 %i.0, %call, !dbg !179, !sourceFile !45, !mergedLineNum !178
  br i1 %cmp, label %for.body, label %for.end, !dbg !181, !sourceFile !45, !mergedLineNum !178

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata %struct.Packet* %pkt, metadata !182, metadata !DIExpression()), !dbg !184, !sourceFile !45, !mergedLineNum !185
  %call1 = call { i64, i64 } @make_packet(i32* %state), !dbg !186, !sourceFile !45, !mergedLineNum !185
  %0 = bitcast %struct.Packet* %pkt to { i64, i64 }*, !dbg !186, !sourceFile !45, !mergedLineNum !185
  %1 = getelementptr inbounds { i64, i64 }, { i64, i64 }* %0, i32 0, i32 0, !dbg !186, !sourceFile !45, !mergedLineNum !185
  %2 = extractvalue { i64, i64 } %call1, 0, !dbg !186, !sourceFile !45, !mergedLineNum !185
  store i64 %2, i64* %1, align 4, !dbg !186, !sourceFile !45, !mergedLineNum !185
  %3 = getelementptr inbounds { i64, i64 }, { i64, i64 }* %0, i32 0, i32 1, !dbg !186, !sourceFile !45, !mergedLineNum !185
  %4 = extractvalue { i64, i64 } %call1, 1, !dbg !186, !sourceFile !45, !mergedLineNum !185
  store i64 %4, i64* %3, align 4, !dbg !186, !sourceFile !45, !mergedLineNum !185
  %call2 = call i32 @classify_packet(%struct.Packet* %pkt), !dbg !187, !sourceFile !45, !mergedLineNum !188
  %conv = zext i32 %call2 to i64, !dbg !189, !sourceFile !45, !mergedLineNum !188
  %add = add i64 %checksum.0, %conv, !dbg !190, !sourceFile !45, !mergedLineNum !188
  call void @llvm.dbg.value(metadata i64 %add, metadata !173, metadata !DIExpression()), !dbg !169, !sourceFile !45, !mergedLineNum !46
  %5 = load i32, i32* %state, align 4, !dbg !191, !sourceFile !45, !mergedLineNum !192
  %conv3 = zext i32 %5 to i64, !dbg !193, !sourceFile !45, !mergedLineNum !192
  %and = and i64 %i.0, 7, !dbg !194, !sourceFile !45, !mergedLineNum !192
  %shl = shl i64 %conv3, %and, !dbg !195, !sourceFile !45, !mergedLineNum !192
  %xor = xor i64 %add, %shl, !dbg !196, !sourceFile !45, !mergedLineNum !192
  call void @llvm.dbg.value(metadata i64 %xor, metadata !173, metadata !DIExpression()), !dbg !169, !sourceFile !45, !mergedLineNum !46
  br label %for.inc, !dbg !197, !sourceFile !45, !mergedLineNum !198

for.inc:                                          ; preds = %for.body
  %inc = add nsw i64 %i.0, 1, !dbg !199, !sourceFile !45, !mergedLineNum !178
  call void @llvm.dbg.value(metadata i64 %inc, metadata !174, metadata !DIExpression()), !dbg !176, !sourceFile !45, !mergedLineNum !46
  br label %for.cond, !dbg !200, !llvm.loop !201, !sourceFile !45, !mergedLineNum !178

for.end:                                          ; preds = %for.cond
  %call4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str, i64 0, i64 0), i64 %checksum.0), !dbg !204, !sourceFile !45, !mergedLineNum !205
  ret i32 0, !dbg !206, !sourceFile !45, !mergedLineNum !207
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @read_packet_count() #0 !dbg !208 {
entry:
  %end = alloca i8*, align 8, !sourceFile !45, !mergedLineNum !112
  %call = call i8* @getenv(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @.str.1, i64 0, i64 0)) #4, !dbg !211, !sourceFile !45, !mergedLineNum !212
  call void @llvm.dbg.value(metadata i8* %call, metadata !213, metadata !DIExpression()), !dbg !217, !sourceFile !45, !mergedLineNum !46
  %cmp = icmp eq i8* %call, null, !dbg !218, !sourceFile !45, !mergedLineNum !220
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !221, !sourceFile !45, !mergedLineNum !220

lor.lhs.false:                                    ; preds = %entry
  %arrayidx = getelementptr inbounds i8, i8* %call, i64 0, !dbg !222, !sourceFile !45, !mergedLineNum !220
  %0 = load i8, i8* %arrayidx, align 1, !dbg !222, !sourceFile !45, !mergedLineNum !220
  %conv = sext i8 %0 to i32, !dbg !222, !sourceFile !45, !mergedLineNum !220
  %cmp1 = icmp eq i32 %conv, 0, !dbg !223, !sourceFile !45, !mergedLineNum !220
  br i1 %cmp1, label %if.then, label %if.end, !dbg !224, !sourceFile !45, !mergedLineNum !220

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return, !dbg !225, !sourceFile !45, !mergedLineNum !227

if.end:                                           ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i8** %end, metadata !228, metadata !DIExpression()), !dbg !230, !sourceFile !45, !mergedLineNum !231
  store i8* null, i8** %end, align 8, !dbg !230, !sourceFile !45, !mergedLineNum !231
  %call3 = call i64 @strtol(i8* %call, i8** %end, i32 10) #4, !dbg !232, !sourceFile !45, !mergedLineNum !233
  call void @llvm.dbg.value(metadata i64 %call3, metadata !234, metadata !DIExpression()), !dbg !217, !sourceFile !45, !mergedLineNum !46
  %1 = load i8*, i8** %end, align 8, !dbg !235, !sourceFile !45, !mergedLineNum !237
  %cmp4 = icmp eq i8* %1, %call, !dbg !238, !sourceFile !45, !mergedLineNum !237
  br i1 %cmp4, label %if.then9, label %lor.lhs.false6, !dbg !239, !sourceFile !45, !mergedLineNum !237

lor.lhs.false6:                                   ; preds = %if.end
  %cmp7 = icmp sle i64 %call3, 0, !dbg !240, !sourceFile !45, !mergedLineNum !237
  br i1 %cmp7, label %if.then9, label %if.end10, !dbg !241, !sourceFile !45, !mergedLineNum !237

if.then9:                                         ; preds = %lor.lhs.false6, %if.end
  br label %return, !dbg !242, !sourceFile !45, !mergedLineNum !244

if.end10:                                         ; preds = %lor.lhs.false6
  br label %return, !dbg !245, !sourceFile !45, !mergedLineNum !246

return:                                           ; preds = %if.end10, %if.then9, %if.then
  %retval.0 = phi i64 [ 20000000, %if.then ], [ 20000000, %if.then9 ], [ %call3, %if.end10 ], !dbg !217, !sourceFile !45, !mergedLineNum !46
  ret i64 %retval.0, !dbg !247, !sourceFile !45, !mergedLineNum !248
}

; Function Attrs: noinline nounwind uwtable
define internal { i64, i64 } @make_packet(i32* %state) #0 !dbg !249 {
entry:
  %retval = alloca %struct.Packet, align 4, !sourceFile !45, !mergedLineNum !112
  call void @llvm.dbg.value(metadata i32* %state, metadata !253, metadata !DIExpression()), !dbg !254, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.declare(metadata %struct.Packet* %retval, metadata !255, metadata !DIExpression()), !dbg !256, !sourceFile !45, !mergedLineNum !257
  %call = call i32 @next_u32(i32* %state), !dbg !258, !sourceFile !45, !mergedLineNum !259
  call void @llvm.dbg.value(metadata i32 %call, metadata !260, metadata !DIExpression()), !dbg !254, !sourceFile !45, !mergedLineNum !46
  %call1 = call i32 @next_u32(i32* %state), !dbg !261, !sourceFile !45, !mergedLineNum !262
  call void @llvm.dbg.value(metadata i32 %call1, metadata !263, metadata !DIExpression()), !dbg !254, !sourceFile !45, !mergedLineNum !46
  %call2 = call i32 @next_u32(i32* %state), !dbg !264, !sourceFile !45, !mergedLineNum !265
  call void @llvm.dbg.value(metadata i32 %call2, metadata !266, metadata !DIExpression()), !dbg !254, !sourceFile !45, !mergedLineNum !46
  %src_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 0, !dbg !267, !sourceFile !45, !mergedLineNum !268
  store i32 %call, i32* %src_ip, align 4, !dbg !269, !sourceFile !45, !mergedLineNum !268
  %dst_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 1, !dbg !270, !sourceFile !45, !mergedLineNum !271
  store i32 %call1, i32* %dst_ip, align 4, !dbg !272, !sourceFile !45, !mergedLineNum !271
  %and = and i32 %call2, 65535, !dbg !273, !sourceFile !45, !mergedLineNum !274
  %conv = trunc i32 %and to i16, !dbg !275, !sourceFile !45, !mergedLineNum !274
  %src_port = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 2, !dbg !276, !sourceFile !45, !mergedLineNum !274
  store i16 %conv, i16* %src_port, align 4, !dbg !277, !sourceFile !45, !mergedLineNum !274
  %shr = lshr i32 %call2, 16, !dbg !278, !sourceFile !45, !mergedLineNum !279
  %and3 = and i32 %shr, 65535, !dbg !280, !sourceFile !45, !mergedLineNum !279
  %conv4 = trunc i32 %and3 to i16, !dbg !281, !sourceFile !45, !mergedLineNum !279
  %dst_port = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 3, !dbg !282, !sourceFile !45, !mergedLineNum !279
  store i16 %conv4, i16* %dst_port, align 2, !dbg !283, !sourceFile !45, !mergedLineNum !279
  %shr5 = lshr i32 %call, 24, !dbg !284, !sourceFile !45, !mergedLineNum !285
  %rem = urem i32 %shr5, 3, !dbg !286, !sourceFile !45, !mergedLineNum !285
  %conv6 = trunc i32 %rem to i8, !dbg !287, !sourceFile !45, !mergedLineNum !285
  %protocol = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 4, !dbg !288, !sourceFile !45, !mergedLineNum !285
  store i8 %conv6, i8* %protocol, align 4, !dbg !289, !sourceFile !45, !mergedLineNum !285
  %shr7 = lshr i32 %call1, 16, !dbg !290, !sourceFile !45, !mergedLineNum !291
  %and8 = and i32 %shr7, 63, !dbg !292, !sourceFile !45, !mergedLineNum !291
  %conv9 = trunc i32 %and8 to i8, !dbg !293, !sourceFile !45, !mergedLineNum !291
  %flags = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 5, !dbg !294, !sourceFile !45, !mergedLineNum !291
  store i8 %conv9, i8* %flags, align 1, !dbg !295, !sourceFile !45, !mergedLineNum !291
  %call10 = call i32 @next_u32(i32* %state), !dbg !296, !sourceFile !45, !mergedLineNum !297
  %and11 = and i32 %call10, 1535, !dbg !298, !sourceFile !45, !mergedLineNum !297
  %add = add i32 64, %and11, !dbg !299, !sourceFile !45, !mergedLineNum !297
  %conv12 = trunc i32 %add to i16, !dbg !300, !sourceFile !45, !mergedLineNum !297
  %length = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 6, !dbg !301, !sourceFile !45, !mergedLineNum !297
  store i16 %conv12, i16* %length, align 2, !dbg !302, !sourceFile !45, !mergedLineNum !297
  %0 = bitcast %struct.Packet* %retval to { i64, i64 }*, !dbg !303, !sourceFile !45, !mergedLineNum !304
  %1 = load { i64, i64 }, { i64, i64 }* %0, align 4, !dbg !303, !sourceFile !45, !mergedLineNum !304
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret { i64, i64 } %1, !dbg !303, !sourceFile !45, !mergedLineNum !304
}

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @next_u32(i32* %state) #0 !dbg !305 {
entry:
  call void @llvm.dbg.value(metadata i32* %state, metadata !308, metadata !DIExpression()), !dbg !309, !sourceFile !45, !mergedLineNum !46
  %0 = load i32, i32* %state, align 4, !dbg !310, !sourceFile !45, !mergedLineNum !311
  call void @llvm.dbg.value(metadata i32 %0, metadata !312, metadata !DIExpression()), !dbg !309, !sourceFile !45, !mergedLineNum !46
  %shl = shl i32 %0, 13, !dbg !313, !sourceFile !45, !mergedLineNum !314
  %xor = xor i32 %0, %shl, !dbg !315, !sourceFile !45, !mergedLineNum !314
  call void @llvm.dbg.value(metadata i32 %xor, metadata !312, metadata !DIExpression()), !dbg !309, !sourceFile !45, !mergedLineNum !46
  %shr = lshr i32 %xor, 17, !dbg !316, !sourceFile !45, !mergedLineNum !317
  %xor1 = xor i32 %xor, %shr, !dbg !318, !sourceFile !45, !mergedLineNum !317
  call void @llvm.dbg.value(metadata i32 %xor1, metadata !312, metadata !DIExpression()), !dbg !309, !sourceFile !45, !mergedLineNum !46
  %shl2 = shl i32 %xor1, 5, !dbg !319, !sourceFile !45, !mergedLineNum !320
  %xor3 = xor i32 %xor1, %shl2, !dbg !321, !sourceFile !45, !mergedLineNum !320
  call void @llvm.dbg.value(metadata i32 %xor3, metadata !312, metadata !DIExpression()), !dbg !309, !sourceFile !45, !mergedLineNum !46
  store i32 %xor3, i32* %state, align 4, !dbg !322, !sourceFile !45, !mergedLineNum !323
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 %xor3, !dbg !324, !sourceFile !45, !mergedLineNum !325
}

; Function Attrs: nounwind
declare dso_local i8* @getenv(i8*) #3

; Function Attrs: nounwind
declare dso_local i64 @strtol(i8*, i8**, i32) #3

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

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
!44 = !DILocation(line: 0, scope: !26)
!45 = !{!"packet_classifier.c"}
!46 = !{!"0"}
!47 = !DILocalVariable(name: "action", scope: !26, file: !27, line: 57, type: !30)
!48 = !DILocation(line: 59, column: 14, scope: !49)
!49 = distinct !DILexicalBlock(scope: !26, file: !27, line: 59, column: 9)
!50 = !{!"59"}
!51 = !DILocation(line: 59, column: 9, scope: !49)
!52 = !DILocation(line: 59, column: 23, scope: !49)
!53 = !DILocation(line: 59, column: 28, scope: !49)
!54 = !DILocation(line: 59, column: 36, scope: !49)
!55 = !DILocation(line: 59, column: 31, scope: !49)
!56 = !DILocation(line: 59, column: 45, scope: !49)
!57 = !DILocation(line: 59, column: 9, scope: !26)
!58 = !DILocation(line: 61, column: 5, scope: !59)
!59 = distinct !DILexicalBlock(scope: !49, file: !27, line: 59, column: 52)
!60 = !{!"61"}
!61 = !DILocation(line: 61, column: 21, scope: !62)
!62 = distinct !DILexicalBlock(scope: !49, file: !27, line: 61, column: 16)
!63 = !DILocation(line: 61, column: 16, scope: !62)
!64 = !DILocation(line: 61, column: 30, scope: !62)
!65 = !DILocation(line: 61, column: 35, scope: !62)
!66 = !DILocation(line: 61, column: 43, scope: !62)
!67 = !DILocation(line: 61, column: 38, scope: !62)
!68 = !DILocation(line: 61, column: 52, scope: !62)
!69 = !DILocation(line: 61, column: 16, scope: !49)
!70 = !DILocation(line: 63, column: 5, scope: !71)
!71 = distinct !DILexicalBlock(scope: !62, file: !27, line: 61, column: 60)
!72 = !{!"63"}
!73 = !DILocation(line: 63, column: 21, scope: !74)
!74 = distinct !DILexicalBlock(scope: !62, file: !27, line: 63, column: 16)
!75 = !DILocation(line: 63, column: 16, scope: !74)
!76 = !DILocation(line: 63, column: 30, scope: !74)
!77 = !DILocation(line: 63, column: 35, scope: !74)
!78 = !DILocation(line: 63, column: 43, scope: !74)
!79 = !DILocation(line: 63, column: 38, scope: !74)
!80 = !DILocation(line: 63, column: 52, scope: !74)
!81 = !DILocation(line: 63, column: 16, scope: !62)
!82 = !DILocation(line: 65, column: 5, scope: !83)
!83 = distinct !DILexicalBlock(scope: !74, file: !27, line: 63, column: 59)
!84 = !{!"65"}
!85 = !DILocation(line: 65, column: 22, scope: !86)
!86 = distinct !DILexicalBlock(scope: !74, file: !27, line: 65, column: 16)
!87 = !DILocation(line: 65, column: 29, scope: !86)
!88 = !DILocation(line: 65, column: 44, scope: !86)
!89 = !DILocation(line: 65, column: 16, scope: !74)
!90 = !DILocation(line: 67, column: 5, scope: !91)
!91 = distinct !DILexicalBlock(scope: !86, file: !27, line: 65, column: 60)
!92 = !{!"67"}
!93 = !DILocation(line: 67, column: 22, scope: !94)
!94 = distinct !DILexicalBlock(scope: !86, file: !27, line: 67, column: 16)
!95 = !DILocation(line: 67, column: 29, scope: !94)
!96 = !DILocation(line: 67, column: 44, scope: !94)
!97 = !DILocation(line: 67, column: 16, scope: !86)
!98 = !DILocation(line: 69, column: 5, scope: !99)
!99 = distinct !DILexicalBlock(scope: !94, file: !27, line: 67, column: 60)
!100 = !{!"69"}
!101 = !DILocation(line: 69, column: 22, scope: !102)
!102 = distinct !DILexicalBlock(scope: !94, file: !27, line: 69, column: 16)
!103 = !DILocation(line: 69, column: 17, scope: !102)
!104 = !DILocation(line: 69, column: 28, scope: !102)
!105 = !DILocation(line: 69, column: 37, scope: !102)
!106 = !DILocation(line: 71, column: 22, scope: !107)
!107 = distinct !DILexicalBlock(scope: !102, file: !27, line: 71, column: 16)
!108 = !{!"71,-2"}
!109 = !DILocation(line: 71, column: 17, scope: !107)
!110 = !DILocation(line: 71, column: 28, scope: !107)
!111 = !DILocation(line: 71, column: 37, scope: !107)
!112 = !{!"-1"}
!113 = !DILocation(line: 0, scope: !102)
!114 = !DILocation(line: 0, scope: !94)
!115 = !DILocation(line: 0, scope: !86)
!116 = !DILocation(line: 0, scope: !74)
!117 = !DILocation(line: 0, scope: !62)
!118 = !DILocation(line: 0, scope: !49)
!119 = !DILocation(line: 83, column: 15, scope: !120)
!120 = distinct !DILexicalBlock(scope: !26, file: !27, line: 83, column: 9)
!121 = !{!"83"}
!122 = !DILocation(line: 83, column: 29, scope: !120)
!123 = !DILocation(line: 83, column: 22, scope: !120)
!124 = !DILocation(line: 83, column: 37, scope: !120)
!125 = !DILocation(line: 84, column: 16, scope: !126)
!126 = distinct !DILexicalBlock(scope: !120, file: !27, line: 83, column: 52)
!127 = !{!"84,86"}
!128 = !DILocation(line: 0, scope: !120)
!129 = !DILocation(line: 89, column: 15, scope: !130)
!130 = distinct !DILexicalBlock(scope: !26, file: !27, line: 89, column: 9)
!131 = !{!"89"}
!132 = !DILocation(line: 89, column: 10, scope: !130)
!133 = !DILocation(line: 89, column: 31, scope: !130)
!134 = !DILocation(line: 89, column: 26, scope: !130)
!135 = !DILocation(line: 89, column: 24, scope: !130)
!136 = !DILocation(line: 89, column: 41, scope: !130)
!137 = !DILocation(line: 90, column: 16, scope: !138)
!138 = distinct !DILexicalBlock(scope: !130, file: !27, line: 89, column: 50)
!139 = !{!"90,92"}
!140 = !DILocation(line: 0, scope: !130)
!141 = !DILocation(line: 95, column: 5, scope: !26)
!142 = !{!"95"}
!143 = !DILocation(line: 0, scope: !144)
!144 = distinct !DILexicalBlock(scope: !145, file: !27, line: 75, column: 16)
!145 = distinct !DILexicalBlock(scope: !107, file: !27, line: 73, column: 16)
!146 = !{!"-2"}
!147 = !DILocation(line: 73, column: 21, scope: !145)
!148 = !{!"73,-2"}
!149 = !DILocation(line: 73, column: 16, scope: !145)
!150 = !DILocation(line: 73, column: 28, scope: !145)
!151 = !DILocation(line: 77, column: 21, scope: !152)
!152 = distinct !DILexicalBlock(scope: !144, file: !27, line: 77, column: 16)
!153 = !{!"77,-2"}
!154 = !DILocation(line: 77, column: 16, scope: !152)
!155 = !DILocation(line: 77, column: 30, scope: !152)
!156 = !DILocation(line: 0, scope: !152)
!157 = !DILocation(line: 75, column: 21, scope: !144)
!158 = !{!"75,-2"}
!159 = !DILocation(line: 75, column: 16, scope: !144)
!160 = !DILocation(line: 75, column: 30, scope: !144)
!161 = !DILocation(line: 0, scope: !145)
!162 = distinct !DISubprogram(name: "main", scope: !27, file: !27, line: 98, type: !163, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!163 = !DISubroutineType(types: !164)
!164 = !{!30}
!165 = !DILocation(line: 99, column: 20, scope: !162)
!166 = !{!"99"}
!167 = !DILocalVariable(name: "packets", scope: !162, file: !27, line: 99, type: !168)
!168 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!169 = !DILocation(line: 0, scope: !162)
!170 = !DILocalVariable(name: "state", scope: !162, file: !27, line: 100, type: !4)
!171 = !DILocation(line: 100, column: 14, scope: !162)
!172 = !{!"100"}
!173 = !DILocalVariable(name: "checksum", scope: !162, file: !27, line: 101, type: !9)
!174 = !DILocalVariable(name: "i", scope: !175, file: !27, line: 103, type: !168)
!175 = distinct !DILexicalBlock(scope: !162, file: !27, line: 103, column: 5)
!176 = !DILocation(line: 0, scope: !175)
!177 = !DILocation(line: 103, column: 10, scope: !175)
!178 = !{!"103"}
!179 = !DILocation(line: 103, column: 24, scope: !180)
!180 = distinct !DILexicalBlock(scope: !175, file: !27, line: 103, column: 5)
!181 = !DILocation(line: 103, column: 5, scope: !175)
!182 = !DILocalVariable(name: "pkt", scope: !183, file: !27, line: 104, type: !33)
!183 = distinct !DILexicalBlock(scope: !180, file: !27, line: 103, column: 40)
!184 = !DILocation(line: 104, column: 16, scope: !183)
!185 = !{!"104"}
!186 = !DILocation(line: 104, column: 22, scope: !183)
!187 = !DILocation(line: 105, column: 31, scope: !183)
!188 = !{!"105"}
!189 = !DILocation(line: 105, column: 21, scope: !183)
!190 = !DILocation(line: 105, column: 18, scope: !183)
!191 = !DILocation(line: 106, column: 31, scope: !183)
!192 = !{!"106"}
!193 = !DILocation(line: 106, column: 21, scope: !183)
!194 = !DILocation(line: 106, column: 43, scope: !183)
!195 = !DILocation(line: 106, column: 37, scope: !183)
!196 = !DILocation(line: 106, column: 18, scope: !183)
!197 = !DILocation(line: 107, column: 5, scope: !183)
!198 = !{!"107"}
!199 = !DILocation(line: 103, column: 35, scope: !180)
!200 = !DILocation(line: 103, column: 5, scope: !180)
!201 = distinct !{!201, !181, !202, !203}
!202 = !DILocation(line: 107, column: 5, scope: !175)
!203 = !{!"llvm.loop.mustprogress"}
!204 = !DILocation(line: 109, column: 5, scope: !162)
!205 = !{!"109"}
!206 = !DILocation(line: 110, column: 5, scope: !162)
!207 = !{!"110"}
!208 = distinct !DISubprogram(name: "read_packet_count", scope: !27, file: !27, line: 26, type: !209, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!209 = !DISubroutineType(types: !210)
!210 = !{!168}
!211 = !DILocation(line: 27, column: 23, scope: !208)
!212 = !{!"27"}
!213 = !DILocalVariable(name: "raw", scope: !208, file: !27, line: 27, type: !214)
!214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !215, size: 64)
!215 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !216)
!216 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!217 = !DILocation(line: 0, scope: !208)
!218 = !DILocation(line: 28, column: 13, scope: !219)
!219 = distinct !DILexicalBlock(scope: !208, file: !27, line: 28, column: 9)
!220 = !{!"28"}
!221 = !DILocation(line: 28, column: 21, scope: !219)
!222 = !DILocation(line: 28, column: 24, scope: !219)
!223 = !DILocation(line: 28, column: 31, scope: !219)
!224 = !DILocation(line: 28, column: 9, scope: !208)
!225 = !DILocation(line: 29, column: 9, scope: !226)
!226 = distinct !DILexicalBlock(scope: !219, file: !27, line: 28, column: 40)
!227 = !{!"29"}
!228 = !DILocalVariable(name: "end", scope: !208, file: !27, line: 32, type: !229)
!229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !216, size: 64)
!230 = !DILocation(line: 32, column: 11, scope: !208)
!231 = !{!"32"}
!232 = !DILocation(line: 33, column: 18, scope: !208)
!233 = !{!"33"}
!234 = !DILocalVariable(name: "value", scope: !208, file: !27, line: 33, type: !168)
!235 = !DILocation(line: 34, column: 9, scope: !236)
!236 = distinct !DILexicalBlock(scope: !208, file: !27, line: 34, column: 9)
!237 = !{!"34"}
!238 = !DILocation(line: 34, column: 13, scope: !236)
!239 = !DILocation(line: 34, column: 20, scope: !236)
!240 = !DILocation(line: 34, column: 29, scope: !236)
!241 = !DILocation(line: 34, column: 9, scope: !208)
!242 = !DILocation(line: 35, column: 9, scope: !243)
!243 = distinct !DILexicalBlock(scope: !236, file: !27, line: 34, column: 35)
!244 = !{!"35"}
!245 = !DILocation(line: 37, column: 5, scope: !208)
!246 = !{!"37"}
!247 = !DILocation(line: 38, column: 1, scope: !208)
!248 = !{!"38"}
!249 = distinct !DISubprogram(name: "make_packet", scope: !27, file: !27, line: 40, type: !250, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!250 = !DISubroutineType(types: !251)
!251 = !{!33, !252}
!252 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!253 = !DILocalVariable(name: "state", arg: 1, scope: !249, file: !27, line: 40, type: !252)
!254 = !DILocation(line: 0, scope: !249)
!255 = !DILocalVariable(name: "pkt", scope: !249, file: !27, line: 41, type: !33)
!256 = !DILocation(line: 41, column: 12, scope: !249)
!257 = !{!"41"}
!258 = !DILocation(line: 42, column: 18, scope: !249)
!259 = !{!"42"}
!260 = !DILocalVariable(name: "a", scope: !249, file: !27, line: 42, type: !4)
!261 = !DILocation(line: 43, column: 18, scope: !249)
!262 = !{!"43"}
!263 = !DILocalVariable(name: "b", scope: !249, file: !27, line: 43, type: !4)
!264 = !DILocation(line: 44, column: 18, scope: !249)
!265 = !{!"44"}
!266 = !DILocalVariable(name: "c", scope: !249, file: !27, line: 44, type: !4)
!267 = !DILocation(line: 46, column: 9, scope: !249)
!268 = !{!"46"}
!269 = !DILocation(line: 46, column: 16, scope: !249)
!270 = !DILocation(line: 47, column: 9, scope: !249)
!271 = !{!"47"}
!272 = !DILocation(line: 47, column: 16, scope: !249)
!273 = !DILocation(line: 48, column: 33, scope: !249)
!274 = !{!"48"}
!275 = !DILocation(line: 48, column: 20, scope: !249)
!276 = !DILocation(line: 48, column: 9, scope: !249)
!277 = !DILocation(line: 48, column: 18, scope: !249)
!278 = !DILocation(line: 49, column: 34, scope: !249)
!279 = !{!"49"}
!280 = !DILocation(line: 49, column: 41, scope: !249)
!281 = !DILocation(line: 49, column: 20, scope: !249)
!282 = !DILocation(line: 49, column: 9, scope: !249)
!283 = !DILocation(line: 49, column: 18, scope: !249)
!284 = !DILocation(line: 50, column: 33, scope: !249)
!285 = !{!"50"}
!286 = !DILocation(line: 50, column: 40, scope: !249)
!287 = !DILocation(line: 50, column: 20, scope: !249)
!288 = !DILocation(line: 50, column: 9, scope: !249)
!289 = !DILocation(line: 50, column: 18, scope: !249)
!290 = !DILocation(line: 51, column: 30, scope: !249)
!291 = !{!"51"}
!292 = !DILocation(line: 51, column: 37, scope: !249)
!293 = !DILocation(line: 51, column: 17, scope: !249)
!294 = !DILocation(line: 51, column: 9, scope: !249)
!295 = !DILocation(line: 51, column: 15, scope: !249)
!296 = !DILocation(line: 52, column: 36, scope: !249)
!297 = !{!"52"}
!298 = !DILocation(line: 52, column: 52, scope: !249)
!299 = !DILocation(line: 52, column: 33, scope: !249)
!300 = !DILocation(line: 52, column: 18, scope: !249)
!301 = !DILocation(line: 52, column: 9, scope: !249)
!302 = !DILocation(line: 52, column: 16, scope: !249)
!303 = !DILocation(line: 53, column: 5, scope: !249)
!304 = !{!"53"}
!305 = distinct !DISubprogram(name: "next_u32", scope: !27, file: !27, line: 17, type: !306, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!306 = !DISubroutineType(types: !307)
!307 = !{!4, !252}
!308 = !DILocalVariable(name: "state", arg: 1, scope: !305, file: !27, line: 17, type: !252)
!309 = !DILocation(line: 0, scope: !305)
!310 = !DILocation(line: 18, column: 18, scope: !305)
!311 = !{!"18"}
!312 = !DILocalVariable(name: "x", scope: !305, file: !27, line: 18, type: !4)
!313 = !DILocation(line: 19, column: 12, scope: !305)
!314 = !{!"19"}
!315 = !DILocation(line: 19, column: 7, scope: !305)
!316 = !DILocation(line: 20, column: 12, scope: !305)
!317 = !{!"20"}
!318 = !DILocation(line: 20, column: 7, scope: !305)
!319 = !DILocation(line: 21, column: 12, scope: !305)
!320 = !{!"21"}
!321 = !DILocation(line: 21, column: 7, scope: !305)
!322 = !DILocation(line: 22, column: 12, scope: !305)
!323 = !{!"22"}
!324 = !DILocation(line: 23, column: 5, scope: !305)
!325 = !{!"23"}
