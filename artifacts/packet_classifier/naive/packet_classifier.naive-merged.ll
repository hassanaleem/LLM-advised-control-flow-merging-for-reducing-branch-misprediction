; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/packet_classifier/naive/packet_classifier.naive-merged.bc'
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
  %7 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 1, !dbg !89, !sourceFile !45, !mergedLineNum !91
  %8 = load i32, i32* %7, align 4, !dbg !89, !sourceFile !45, !mergedLineNum !91
  %9 = and i32 %8, -65536, !dbg !92, !sourceFile !45, !mergedLineNum !91
  %10 = icmp eq i32 %9, -1062731776, !dbg !93, !sourceFile !45, !mergedLineNum !91
  %11 = select i1 %cmp27, i1 true, i1 %10
  br i1 %11, label %merged.bb, label %merged.bb34

if.end69:                                         ; preds = %merged.bb
  call void @llvm.dbg.value(metadata i32 %19, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end70, !sourceFile !45, !mergedLineNum !94

if.end70:                                         ; preds = %replicated.bb1, %if.end69
  %action.6 = phi i32 [ 40, %replicated.bb1 ], [ %19, %if.end69 ], !dbg !95, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i32 %action.6, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end71, !sourceFile !45, !mergedLineNum !94

if.end71:                                         ; preds = %if.end70, %if.then25
  %action.7 = phi i32 [ 30, %if.then25 ], [ %action.6, %if.end70 ], !dbg !96, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i32 %action.7, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end72, !sourceFile !45, !mergedLineNum !94

if.end72:                                         ; preds = %if.end71, %if.then14
  %action.8 = phi i32 [ 20, %if.then14 ], [ %action.7, %if.end71 ], !dbg !97, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i32 %action.8, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  br label %if.end73, !sourceFile !45, !mergedLineNum !94

if.end73:                                         ; preds = %if.end72, %if.then
  %action.9 = phi i32 [ 10, %if.then ], [ %action.8, %if.end72 ], !dbg !98, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i32 %action.9, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  %src_ip74 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 0, !dbg !99, !sourceFile !45, !mergedLineNum !101
  %12 = load i32, i32* %src_ip74, align 4, !dbg !99, !sourceFile !45, !mergedLineNum !101
  %dst_ip75 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 1, !dbg !102, !sourceFile !45, !mergedLineNum !101
  %13 = load i32, i32* %dst_ip75, align 4, !dbg !102, !sourceFile !45, !mergedLineNum !101
  %xor = xor i32 %12, %13, !dbg !103, !sourceFile !45, !mergedLineNum !101
  %and76 = and i32 %xor, 65536, !dbg !104, !sourceFile !45, !mergedLineNum !101
  %tobool = icmp ne i32 %and76, 0, !dbg !104, !sourceFile !45, !mergedLineNum !101
  %merged.select = select i1 %tobool, i32 3, i32 7, !dbg !105
  %14 = add nsw i32 %action.9, %merged.select, !dbg !105, !sourceFile !45, !mergedLineNum !107
  %moved.sel41 = select i1 %tobool, i32 %14, i32 %14, !dbg !108
  br label %if.end80

if.end80:                                         ; preds = %if.end73
  call void @llvm.dbg.value(metadata i32 %moved.sel41, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  %src_port81 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 2, !dbg !109, !sourceFile !45, !mergedLineNum !111
  %15 = load i16, i16* %src_port81, align 4, !dbg !109, !sourceFile !45, !mergedLineNum !111
  %conv82 = zext i16 %15 to i32, !dbg !112, !sourceFile !45, !mergedLineNum !111
  %dst_port83 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 3, !dbg !113, !sourceFile !45, !mergedLineNum !111
  %16 = load i16, i16* %dst_port83, align 2, !dbg !113, !sourceFile !45, !mergedLineNum !111
  %conv84 = zext i16 %16 to i32, !dbg !114, !sourceFile !45, !mergedLineNum !111
  %xor85 = xor i32 %conv82, %conv84, !dbg !115, !sourceFile !45, !mergedLineNum !111
  %and86 = and i32 %xor85, 32, !dbg !116, !sourceFile !45, !mergedLineNum !111
  %tobool87 = icmp ne i32 %and86, 0, !dbg !116, !sourceFile !45, !mergedLineNum !111
  %merged.select43 = select i1 %tobool87, i32 11, i32 13, !dbg !117
  %17 = add nsw i32 %moved.sel41, %merged.select43, !dbg !117, !sourceFile !45, !mergedLineNum !119
  %moved.sel45 = select i1 %tobool87, i32 %17, i32 %17, !dbg !120
  br label %if.end92

if.end92:                                         ; preds = %if.end80
  call void @llvm.dbg.value(metadata i32 %moved.sel45, metadata !47, metadata !DIExpression()), !dbg !44, !sourceFile !45, !mergedLineNum !46
  ret i32 %moved.sel45, !dbg !121, !sourceFile !45, !mergedLineNum !122

replicated.bb1:                                   ; preds = %merged.bb
  br label %if.end70

merged.bb:                                        ; preds = %if.else26, %merged.bb28
  %18 = phi i32 [ 50, %if.else26 ], [ %43, %merged.bb28 ]
  %19 = phi i32 [ 50, %if.else26 ], [ %43, %merged.bb28 ]
  br i1 %cmp27, label %replicated.bb1, label %if.end69

merged.bb20:                                      ; preds = %merged.bb24
  %20 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 6, !dbg !123, !sourceFile !45, !mergedLineNum !127
  %21 = load i16, i16* %20, align 2, !dbg !123, !sourceFile !45, !mergedLineNum !127
  %22 = zext i16 %21 to i32, !dbg !128, !sourceFile !45, !mergedLineNum !127
  %23 = icmp slt i32 %22, 128, !dbg !129, !sourceFile !45, !mergedLineNum !127
  %24 = select i1 %cmp27, i1 true, i1 %23
  br i1 %24, label %merged.bb21, label %merged.bb29

merged.bb21:                                      ; preds = %merged.bb20, %merged.bb25
  %25 = phi i32 [ 80, %merged.bb20 ], [ %41, %merged.bb25 ], !dbg !130, !sourceFile !45, !mergedLineNum !46
  %26 = phi i32 [ 80, %merged.bb20 ], [ %41, %merged.bb25 ], !dbg !130, !sourceFile !45, !mergedLineNum !131
  br label %merged.bb22

merged.bb22:                                      ; preds = %merged.bb24, %merged.bb21
  %27 = phi i32 [ 70, %merged.bb24 ], [ %26, %merged.bb21 ], !dbg !132, !sourceFile !45, !mergedLineNum !46
  %28 = phi i32 [ 70, %merged.bb24 ], [ %26, %merged.bb21 ], !dbg !132, !sourceFile !45, !mergedLineNum !131
  br label %merged.bb28

merged.bb23:                                      ; preds = %merged.bb29
  %29 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 3, !dbg !133, !sourceFile !45, !mergedLineNum !136
  %30 = load i16, i16* %29, align 2, !dbg !133, !sourceFile !45, !mergedLineNum !136
  %31 = zext i16 %30 to i32, !dbg !137, !sourceFile !45, !mergedLineNum !136
  %32 = icmp sgt i32 %31, 49151, !dbg !138, !sourceFile !45, !mergedLineNum !136
  %33 = select i1 %cmp27, i1 true, i1 %32
  %moved.sel = select i1 %33, i32 100, i32 110, !dbg !139
  %moved.sel38 = select i1 %33, i32 100, i32 110, !dbg !139
  br label %merged.bb31

merged.bb24:                                      ; preds = %merged.bb34
  %34 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 5, !dbg !140, !sourceFile !45, !mergedLineNum !141
  %35 = load i8, i8* %34, align 1, !dbg !140, !sourceFile !45, !mergedLineNum !141
  %36 = zext i8 %35 to i32, !dbg !142, !sourceFile !45, !mergedLineNum !141
  %37 = and i32 %36, 4, !dbg !143, !sourceFile !45, !mergedLineNum !141
  %38 = icmp ne i32 %37, 0, !dbg !144, !sourceFile !45, !mergedLineNum !141
  %39 = select i1 %cmp27, i1 true, i1 %38
  br i1 %39, label %merged.bb22, label %merged.bb20

merged.bb25:                                      ; preds = %merged.bb29, %merged.bb31
  %40 = phi i32 [ 90, %merged.bb29 ], [ %moved.sel38, %merged.bb31 ], !dbg !145, !sourceFile !45, !mergedLineNum !46
  %41 = phi i32 [ 90, %merged.bb29 ], [ %moved.sel38, %merged.bb31 ], !dbg !145, !sourceFile !45, !mergedLineNum !131
  br label %merged.bb21

merged.bb28:                                      ; preds = %merged.bb34, %merged.bb22
  %42 = phi i32 [ 60, %merged.bb34 ], [ %28, %merged.bb22 ], !dbg !146, !sourceFile !45, !mergedLineNum !46
  %43 = phi i32 [ 60, %merged.bb34 ], [ %28, %merged.bb22 ], !dbg !146, !sourceFile !45, !mergedLineNum !131
  br label %merged.bb

merged.bb29:                                      ; preds = %merged.bb20
  %44 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 2, !dbg !147, !sourceFile !45, !mergedLineNum !148
  %45 = load i16, i16* %44, align 4, !dbg !147, !sourceFile !45, !mergedLineNum !148
  %46 = zext i16 %45 to i32, !dbg !149, !sourceFile !45, !mergedLineNum !148
  %47 = icmp slt i32 %46, 1024, !dbg !150, !sourceFile !45, !mergedLineNum !148
  %48 = select i1 %cmp27, i1 true, i1 %47
  br i1 %48, label %merged.bb25, label %merged.bb23

merged.bb31:                                      ; preds = %merged.bb23
  br label %merged.bb25

merged.bb34:                                      ; preds = %if.else26
  %49 = getelementptr inbounds %struct.Packet, %struct.Packet* %pkt, i32 0, i32 5, !dbg !151, !sourceFile !45, !mergedLineNum !152
  %50 = load i8, i8* %49, align 1, !dbg !151, !sourceFile !45, !mergedLineNum !152
  %51 = zext i8 %50 to i32, !dbg !153, !sourceFile !45, !mergedLineNum !152
  %52 = and i32 %51, 18, !dbg !154, !sourceFile !45, !mergedLineNum !152
  %53 = icmp eq i32 %52, 18, !dbg !155, !sourceFile !45, !mergedLineNum !152
  %54 = select i1 %cmp27, i1 true, i1 %53
  br i1 %54, label %merged.bb28, label %merged.bb24
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !156 {
entry:
  %state = alloca i32, align 4, !sourceFile !45, !mergedLineNum !94
  %pkt = alloca %struct.Packet, align 4, !sourceFile !45, !mergedLineNum !94
  %call = call i64 @read_packet_count(), !dbg !159, !sourceFile !45, !mergedLineNum !160
  call void @llvm.dbg.value(metadata i64 %call, metadata !161, metadata !DIExpression()), !dbg !163, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.declare(metadata i32* %state, metadata !164, metadata !DIExpression()), !dbg !165, !sourceFile !45, !mergedLineNum !166
  store i32 2135587861, i32* %state, align 4, !dbg !165, !sourceFile !45, !mergedLineNum !166
  call void @llvm.dbg.value(metadata i64 0, metadata !167, metadata !DIExpression()), !dbg !163, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i64 0, metadata !168, metadata !DIExpression()), !dbg !170, !sourceFile !45, !mergedLineNum !46
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %for.cond, !dbg !171, !sourceFile !45, !mergedLineNum !172

for.cond:                                         ; preds = %for.inc, %entry
  %checksum.0 = phi i64 [ 0, %entry ], [ %xor, %for.inc ], !dbg !163, !sourceFile !45, !mergedLineNum !46
  %i.0 = phi i64 [ 0, %entry ], [ %inc, %for.inc ], !dbg !170, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !168, metadata !DIExpression()), !dbg !170, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.value(metadata i64 %checksum.0, metadata !167, metadata !DIExpression()), !dbg !163, !sourceFile !45, !mergedLineNum !46
  %cmp = icmp slt i64 %i.0, %call, !dbg !173, !sourceFile !45, !mergedLineNum !172
  br i1 %cmp, label %for.body, label %for.end, !dbg !175, !sourceFile !45, !mergedLineNum !172

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata %struct.Packet* %pkt, metadata !176, metadata !DIExpression()), !dbg !178, !sourceFile !45, !mergedLineNum !179
  %call1 = call { i64, i64 } @make_packet(i32* %state), !dbg !180, !sourceFile !45, !mergedLineNum !179
  %0 = bitcast %struct.Packet* %pkt to { i64, i64 }*, !dbg !180, !sourceFile !45, !mergedLineNum !179
  %1 = getelementptr inbounds { i64, i64 }, { i64, i64 }* %0, i32 0, i32 0, !dbg !180, !sourceFile !45, !mergedLineNum !179
  %2 = extractvalue { i64, i64 } %call1, 0, !dbg !180, !sourceFile !45, !mergedLineNum !179
  store i64 %2, i64* %1, align 4, !dbg !180, !sourceFile !45, !mergedLineNum !179
  %3 = getelementptr inbounds { i64, i64 }, { i64, i64 }* %0, i32 0, i32 1, !dbg !180, !sourceFile !45, !mergedLineNum !179
  %4 = extractvalue { i64, i64 } %call1, 1, !dbg !180, !sourceFile !45, !mergedLineNum !179
  store i64 %4, i64* %3, align 4, !dbg !180, !sourceFile !45, !mergedLineNum !179
  %call2 = call i32 @classify_packet(%struct.Packet* %pkt), !dbg !181, !sourceFile !45, !mergedLineNum !182
  %conv = zext i32 %call2 to i64, !dbg !183, !sourceFile !45, !mergedLineNum !182
  %add = add i64 %checksum.0, %conv, !dbg !184, !sourceFile !45, !mergedLineNum !182
  call void @llvm.dbg.value(metadata i64 %add, metadata !167, metadata !DIExpression()), !dbg !163, !sourceFile !45, !mergedLineNum !46
  %5 = load i32, i32* %state, align 4, !dbg !185, !sourceFile !45, !mergedLineNum !186
  %conv3 = zext i32 %5 to i64, !dbg !187, !sourceFile !45, !mergedLineNum !186
  %and = and i64 %i.0, 7, !dbg !188, !sourceFile !45, !mergedLineNum !186
  %shl = shl i64 %conv3, %and, !dbg !189, !sourceFile !45, !mergedLineNum !186
  %xor = xor i64 %add, %shl, !dbg !190, !sourceFile !45, !mergedLineNum !186
  call void @llvm.dbg.value(metadata i64 %xor, metadata !167, metadata !DIExpression()), !dbg !163, !sourceFile !45, !mergedLineNum !46
  br label %for.inc, !dbg !191, !sourceFile !45, !mergedLineNum !192

for.inc:                                          ; preds = %for.body
  %inc = add nsw i64 %i.0, 1, !dbg !193, !sourceFile !45, !mergedLineNum !172
  call void @llvm.dbg.value(metadata i64 %inc, metadata !168, metadata !DIExpression()), !dbg !170, !sourceFile !45, !mergedLineNum !46
  br label %for.cond, !dbg !194, !llvm.loop !195, !sourceFile !45, !mergedLineNum !172

for.end:                                          ; preds = %for.cond
  %call4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str, i64 0, i64 0), i64 %checksum.0), !dbg !198, !sourceFile !45, !mergedLineNum !199
  ret i32 0, !dbg !200, !sourceFile !45, !mergedLineNum !201
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @read_packet_count() #0 !dbg !202 {
entry:
  %end = alloca i8*, align 8, !sourceFile !45, !mergedLineNum !94
  %call = call i8* @getenv(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @.str.1, i64 0, i64 0)) #4, !dbg !205, !sourceFile !45, !mergedLineNum !206
  call void @llvm.dbg.value(metadata i8* %call, metadata !207, metadata !DIExpression()), !dbg !211, !sourceFile !45, !mergedLineNum !46
  %cmp = icmp eq i8* %call, null, !dbg !212, !sourceFile !45, !mergedLineNum !214
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !215, !sourceFile !45, !mergedLineNum !214

lor.lhs.false:                                    ; preds = %entry
  %arrayidx = getelementptr inbounds i8, i8* %call, i64 0, !dbg !216, !sourceFile !45, !mergedLineNum !214
  %0 = load i8, i8* %arrayidx, align 1, !dbg !216, !sourceFile !45, !mergedLineNum !214
  %conv = sext i8 %0 to i32, !dbg !216, !sourceFile !45, !mergedLineNum !214
  %cmp1 = icmp eq i32 %conv, 0, !dbg !217, !sourceFile !45, !mergedLineNum !214
  br i1 %cmp1, label %if.then, label %if.end, !dbg !218, !sourceFile !45, !mergedLineNum !214

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return, !dbg !219, !sourceFile !45, !mergedLineNum !221

if.end:                                           ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i8** %end, metadata !222, metadata !DIExpression()), !dbg !224, !sourceFile !45, !mergedLineNum !225
  store i8* null, i8** %end, align 8, !dbg !224, !sourceFile !45, !mergedLineNum !225
  %call3 = call i64 @strtol(i8* %call, i8** %end, i32 10) #4, !dbg !226, !sourceFile !45, !mergedLineNum !227
  call void @llvm.dbg.value(metadata i64 %call3, metadata !228, metadata !DIExpression()), !dbg !211, !sourceFile !45, !mergedLineNum !46
  %1 = load i8*, i8** %end, align 8, !dbg !229, !sourceFile !45, !mergedLineNum !231
  %cmp4 = icmp eq i8* %1, %call, !dbg !232, !sourceFile !45, !mergedLineNum !231
  br i1 %cmp4, label %if.then9, label %lor.lhs.false6, !dbg !233, !sourceFile !45, !mergedLineNum !231

lor.lhs.false6:                                   ; preds = %if.end
  %cmp7 = icmp sle i64 %call3, 0, !dbg !234, !sourceFile !45, !mergedLineNum !231
  br i1 %cmp7, label %if.then9, label %if.end10, !dbg !235, !sourceFile !45, !mergedLineNum !231

if.then9:                                         ; preds = %lor.lhs.false6, %if.end
  br label %return, !dbg !236, !sourceFile !45, !mergedLineNum !238

if.end10:                                         ; preds = %lor.lhs.false6
  br label %return, !dbg !239, !sourceFile !45, !mergedLineNum !240

return:                                           ; preds = %if.end10, %if.then9, %if.then
  %retval.0 = phi i64 [ 20000000, %if.then ], [ 20000000, %if.then9 ], [ %call3, %if.end10 ], !dbg !211, !sourceFile !45, !mergedLineNum !46
  ret i64 %retval.0, !dbg !241, !sourceFile !45, !mergedLineNum !242
}

; Function Attrs: noinline nounwind uwtable
define internal { i64, i64 } @make_packet(i32* %state) #0 !dbg !243 {
entry:
  %retval = alloca %struct.Packet, align 4, !sourceFile !45, !mergedLineNum !94
  call void @llvm.dbg.value(metadata i32* %state, metadata !247, metadata !DIExpression()), !dbg !248, !sourceFile !45, !mergedLineNum !46
  call void @llvm.dbg.declare(metadata %struct.Packet* %retval, metadata !249, metadata !DIExpression()), !dbg !250, !sourceFile !45, !mergedLineNum !251
  %call = call i32 @next_u32(i32* %state), !dbg !252, !sourceFile !45, !mergedLineNum !253
  call void @llvm.dbg.value(metadata i32 %call, metadata !254, metadata !DIExpression()), !dbg !248, !sourceFile !45, !mergedLineNum !46
  %call1 = call i32 @next_u32(i32* %state), !dbg !255, !sourceFile !45, !mergedLineNum !256
  call void @llvm.dbg.value(metadata i32 %call1, metadata !257, metadata !DIExpression()), !dbg !248, !sourceFile !45, !mergedLineNum !46
  %call2 = call i32 @next_u32(i32* %state), !dbg !258, !sourceFile !45, !mergedLineNum !259
  call void @llvm.dbg.value(metadata i32 %call2, metadata !260, metadata !DIExpression()), !dbg !248, !sourceFile !45, !mergedLineNum !46
  %src_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 0, !dbg !261, !sourceFile !45, !mergedLineNum !262
  store i32 %call, i32* %src_ip, align 4, !dbg !263, !sourceFile !45, !mergedLineNum !262
  %dst_ip = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 1, !dbg !264, !sourceFile !45, !mergedLineNum !265
  store i32 %call1, i32* %dst_ip, align 4, !dbg !266, !sourceFile !45, !mergedLineNum !265
  %and = and i32 %call2, 65535, !dbg !267, !sourceFile !45, !mergedLineNum !268
  %conv = trunc i32 %and to i16, !dbg !269, !sourceFile !45, !mergedLineNum !268
  %src_port = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 2, !dbg !270, !sourceFile !45, !mergedLineNum !268
  store i16 %conv, i16* %src_port, align 4, !dbg !271, !sourceFile !45, !mergedLineNum !268
  %shr = lshr i32 %call2, 16, !dbg !272, !sourceFile !45, !mergedLineNum !273
  %and3 = and i32 %shr, 65535, !dbg !274, !sourceFile !45, !mergedLineNum !273
  %conv4 = trunc i32 %and3 to i16, !dbg !275, !sourceFile !45, !mergedLineNum !273
  %dst_port = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 3, !dbg !276, !sourceFile !45, !mergedLineNum !273
  store i16 %conv4, i16* %dst_port, align 2, !dbg !277, !sourceFile !45, !mergedLineNum !273
  %shr5 = lshr i32 %call, 24, !dbg !278, !sourceFile !45, !mergedLineNum !279
  %rem = urem i32 %shr5, 3, !dbg !280, !sourceFile !45, !mergedLineNum !279
  %conv6 = trunc i32 %rem to i8, !dbg !281, !sourceFile !45, !mergedLineNum !279
  %protocol = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 4, !dbg !282, !sourceFile !45, !mergedLineNum !279
  store i8 %conv6, i8* %protocol, align 4, !dbg !283, !sourceFile !45, !mergedLineNum !279
  %shr7 = lshr i32 %call1, 16, !dbg !284, !sourceFile !45, !mergedLineNum !285
  %and8 = and i32 %shr7, 63, !dbg !286, !sourceFile !45, !mergedLineNum !285
  %conv9 = trunc i32 %and8 to i8, !dbg !287, !sourceFile !45, !mergedLineNum !285
  %flags = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 5, !dbg !288, !sourceFile !45, !mergedLineNum !285
  store i8 %conv9, i8* %flags, align 1, !dbg !289, !sourceFile !45, !mergedLineNum !285
  %call10 = call i32 @next_u32(i32* %state), !dbg !290, !sourceFile !45, !mergedLineNum !291
  %and11 = and i32 %call10, 1535, !dbg !292, !sourceFile !45, !mergedLineNum !291
  %add = add i32 64, %and11, !dbg !293, !sourceFile !45, !mergedLineNum !291
  %conv12 = trunc i32 %add to i16, !dbg !294, !sourceFile !45, !mergedLineNum !291
  %length = getelementptr inbounds %struct.Packet, %struct.Packet* %retval, i32 0, i32 6, !dbg !295, !sourceFile !45, !mergedLineNum !291
  store i16 %conv12, i16* %length, align 2, !dbg !296, !sourceFile !45, !mergedLineNum !291
  %0 = bitcast %struct.Packet* %retval to { i64, i64 }*, !dbg !297, !sourceFile !45, !mergedLineNum !298
  %1 = load { i64, i64 }, { i64, i64 }* %0, align 4, !dbg !297, !sourceFile !45, !mergedLineNum !298
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret { i64, i64 } %1, !dbg !297, !sourceFile !45, !mergedLineNum !298
}

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @next_u32(i32* %state) #0 !dbg !299 {
entry:
  call void @llvm.dbg.value(metadata i32* %state, metadata !302, metadata !DIExpression()), !dbg !303, !sourceFile !45, !mergedLineNum !46
  %0 = load i32, i32* %state, align 4, !dbg !304, !sourceFile !45, !mergedLineNum !305
  call void @llvm.dbg.value(metadata i32 %0, metadata !306, metadata !DIExpression()), !dbg !303, !sourceFile !45, !mergedLineNum !46
  %shl = shl i32 %0, 13, !dbg !307, !sourceFile !45, !mergedLineNum !308
  %xor = xor i32 %0, %shl, !dbg !309, !sourceFile !45, !mergedLineNum !308
  call void @llvm.dbg.value(metadata i32 %xor, metadata !306, metadata !DIExpression()), !dbg !303, !sourceFile !45, !mergedLineNum !46
  %shr = lshr i32 %xor, 17, !dbg !310, !sourceFile !45, !mergedLineNum !311
  %xor1 = xor i32 %xor, %shr, !dbg !312, !sourceFile !45, !mergedLineNum !311
  call void @llvm.dbg.value(metadata i32 %xor1, metadata !306, metadata !DIExpression()), !dbg !303, !sourceFile !45, !mergedLineNum !46
  %shl2 = shl i32 %xor1, 5, !dbg !313, !sourceFile !45, !mergedLineNum !314
  %xor3 = xor i32 %xor1, %shl2, !dbg !315, !sourceFile !45, !mergedLineNum !314
  call void @llvm.dbg.value(metadata i32 %xor3, metadata !306, metadata !DIExpression()), !dbg !303, !sourceFile !45, !mergedLineNum !46
  store i32 %xor3, i32* %state, align 4, !dbg !316, !sourceFile !45, !mergedLineNum !317
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 %xor3, !dbg !318, !sourceFile !45, !mergedLineNum !319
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
!89 = !DILocation(line: 67, column: 22, scope: !90)
!90 = distinct !DILexicalBlock(scope: !86, file: !27, line: 67, column: 16)
!91 = !{!"67,-2"}
!92 = !DILocation(line: 67, column: 29, scope: !90)
!93 = !DILocation(line: 67, column: 44, scope: !90)
!94 = !{!"-1"}
!95 = !DILocation(line: 0, scope: !86)
!96 = !DILocation(line: 0, scope: !74)
!97 = !DILocation(line: 0, scope: !62)
!98 = !DILocation(line: 0, scope: !49)
!99 = !DILocation(line: 83, column: 15, scope: !100)
!100 = distinct !DILexicalBlock(scope: !26, file: !27, line: 83, column: 9)
!101 = !{!"83"}
!102 = !DILocation(line: 83, column: 29, scope: !100)
!103 = !DILocation(line: 83, column: 22, scope: !100)
!104 = !DILocation(line: 83, column: 37, scope: !100)
!105 = !DILocation(line: 84, column: 16, scope: !106)
!106 = distinct !DILexicalBlock(scope: !100, file: !27, line: 83, column: 52)
!107 = !{!"84,86"}
!108 = !DILocation(line: 0, scope: !100)
!109 = !DILocation(line: 89, column: 15, scope: !110)
!110 = distinct !DILexicalBlock(scope: !26, file: !27, line: 89, column: 9)
!111 = !{!"89"}
!112 = !DILocation(line: 89, column: 10, scope: !110)
!113 = !DILocation(line: 89, column: 31, scope: !110)
!114 = !DILocation(line: 89, column: 26, scope: !110)
!115 = !DILocation(line: 89, column: 24, scope: !110)
!116 = !DILocation(line: 89, column: 41, scope: !110)
!117 = !DILocation(line: 90, column: 16, scope: !118)
!118 = distinct !DILexicalBlock(scope: !110, file: !27, line: 89, column: 50)
!119 = !{!"90,92"}
!120 = !DILocation(line: 0, scope: !110)
!121 = !DILocation(line: 95, column: 5, scope: !26)
!122 = !{!"95"}
!123 = !DILocation(line: 73, column: 21, scope: !124)
!124 = distinct !DILexicalBlock(scope: !125, file: !27, line: 73, column: 16)
!125 = distinct !DILexicalBlock(scope: !126, file: !27, line: 71, column: 16)
!126 = distinct !DILexicalBlock(scope: !90, file: !27, line: 69, column: 16)
!127 = !{!"73,-2"}
!128 = !DILocation(line: 73, column: 16, scope: !124)
!129 = !DILocation(line: 73, column: 28, scope: !124)
!130 = !DILocation(line: 0, scope: !124)
!131 = !{!"-2"}
!132 = !DILocation(line: 0, scope: !125)
!133 = !DILocation(line: 77, column: 21, scope: !134)
!134 = distinct !DILexicalBlock(scope: !135, file: !27, line: 77, column: 16)
!135 = distinct !DILexicalBlock(scope: !124, file: !27, line: 75, column: 16)
!136 = !{!"77,-2"}
!137 = !DILocation(line: 77, column: 16, scope: !134)
!138 = !DILocation(line: 77, column: 30, scope: !134)
!139 = !DILocation(line: 0, scope: !134)
!140 = !DILocation(line: 71, column: 22, scope: !125)
!141 = !{!"71,-2"}
!142 = !DILocation(line: 71, column: 17, scope: !125)
!143 = !DILocation(line: 71, column: 28, scope: !125)
!144 = !DILocation(line: 71, column: 37, scope: !125)
!145 = !DILocation(line: 0, scope: !135)
!146 = !DILocation(line: 0, scope: !126)
!147 = !DILocation(line: 75, column: 21, scope: !135)
!148 = !{!"75,-2"}
!149 = !DILocation(line: 75, column: 16, scope: !135)
!150 = !DILocation(line: 75, column: 30, scope: !135)
!151 = !DILocation(line: 69, column: 22, scope: !126)
!152 = !{!"69,-2"}
!153 = !DILocation(line: 69, column: 17, scope: !126)
!154 = !DILocation(line: 69, column: 28, scope: !126)
!155 = !DILocation(line: 69, column: 37, scope: !126)
!156 = distinct !DISubprogram(name: "main", scope: !27, file: !27, line: 98, type: !157, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!157 = !DISubroutineType(types: !158)
!158 = !{!30}
!159 = !DILocation(line: 99, column: 20, scope: !156)
!160 = !{!"99"}
!161 = !DILocalVariable(name: "packets", scope: !156, file: !27, line: 99, type: !162)
!162 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!163 = !DILocation(line: 0, scope: !156)
!164 = !DILocalVariable(name: "state", scope: !156, file: !27, line: 100, type: !4)
!165 = !DILocation(line: 100, column: 14, scope: !156)
!166 = !{!"100"}
!167 = !DILocalVariable(name: "checksum", scope: !156, file: !27, line: 101, type: !9)
!168 = !DILocalVariable(name: "i", scope: !169, file: !27, line: 103, type: !162)
!169 = distinct !DILexicalBlock(scope: !156, file: !27, line: 103, column: 5)
!170 = !DILocation(line: 0, scope: !169)
!171 = !DILocation(line: 103, column: 10, scope: !169)
!172 = !{!"103"}
!173 = !DILocation(line: 103, column: 24, scope: !174)
!174 = distinct !DILexicalBlock(scope: !169, file: !27, line: 103, column: 5)
!175 = !DILocation(line: 103, column: 5, scope: !169)
!176 = !DILocalVariable(name: "pkt", scope: !177, file: !27, line: 104, type: !33)
!177 = distinct !DILexicalBlock(scope: !174, file: !27, line: 103, column: 40)
!178 = !DILocation(line: 104, column: 16, scope: !177)
!179 = !{!"104"}
!180 = !DILocation(line: 104, column: 22, scope: !177)
!181 = !DILocation(line: 105, column: 31, scope: !177)
!182 = !{!"105"}
!183 = !DILocation(line: 105, column: 21, scope: !177)
!184 = !DILocation(line: 105, column: 18, scope: !177)
!185 = !DILocation(line: 106, column: 31, scope: !177)
!186 = !{!"106"}
!187 = !DILocation(line: 106, column: 21, scope: !177)
!188 = !DILocation(line: 106, column: 43, scope: !177)
!189 = !DILocation(line: 106, column: 37, scope: !177)
!190 = !DILocation(line: 106, column: 18, scope: !177)
!191 = !DILocation(line: 107, column: 5, scope: !177)
!192 = !{!"107"}
!193 = !DILocation(line: 103, column: 35, scope: !174)
!194 = !DILocation(line: 103, column: 5, scope: !174)
!195 = distinct !{!195, !175, !196, !197}
!196 = !DILocation(line: 107, column: 5, scope: !169)
!197 = !{!"llvm.loop.mustprogress"}
!198 = !DILocation(line: 109, column: 5, scope: !156)
!199 = !{!"109"}
!200 = !DILocation(line: 110, column: 5, scope: !156)
!201 = !{!"110"}
!202 = distinct !DISubprogram(name: "read_packet_count", scope: !27, file: !27, line: 26, type: !203, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!203 = !DISubroutineType(types: !204)
!204 = !{!162}
!205 = !DILocation(line: 27, column: 23, scope: !202)
!206 = !{!"27"}
!207 = !DILocalVariable(name: "raw", scope: !202, file: !27, line: 27, type: !208)
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !209, size: 64)
!209 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !210)
!210 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!211 = !DILocation(line: 0, scope: !202)
!212 = !DILocation(line: 28, column: 13, scope: !213)
!213 = distinct !DILexicalBlock(scope: !202, file: !27, line: 28, column: 9)
!214 = !{!"28"}
!215 = !DILocation(line: 28, column: 21, scope: !213)
!216 = !DILocation(line: 28, column: 24, scope: !213)
!217 = !DILocation(line: 28, column: 31, scope: !213)
!218 = !DILocation(line: 28, column: 9, scope: !202)
!219 = !DILocation(line: 29, column: 9, scope: !220)
!220 = distinct !DILexicalBlock(scope: !213, file: !27, line: 28, column: 40)
!221 = !{!"29"}
!222 = !DILocalVariable(name: "end", scope: !202, file: !27, line: 32, type: !223)
!223 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !210, size: 64)
!224 = !DILocation(line: 32, column: 11, scope: !202)
!225 = !{!"32"}
!226 = !DILocation(line: 33, column: 18, scope: !202)
!227 = !{!"33"}
!228 = !DILocalVariable(name: "value", scope: !202, file: !27, line: 33, type: !162)
!229 = !DILocation(line: 34, column: 9, scope: !230)
!230 = distinct !DILexicalBlock(scope: !202, file: !27, line: 34, column: 9)
!231 = !{!"34"}
!232 = !DILocation(line: 34, column: 13, scope: !230)
!233 = !DILocation(line: 34, column: 20, scope: !230)
!234 = !DILocation(line: 34, column: 29, scope: !230)
!235 = !DILocation(line: 34, column: 9, scope: !202)
!236 = !DILocation(line: 35, column: 9, scope: !237)
!237 = distinct !DILexicalBlock(scope: !230, file: !27, line: 34, column: 35)
!238 = !{!"35"}
!239 = !DILocation(line: 37, column: 5, scope: !202)
!240 = !{!"37"}
!241 = !DILocation(line: 38, column: 1, scope: !202)
!242 = !{!"38"}
!243 = distinct !DISubprogram(name: "make_packet", scope: !27, file: !27, line: 40, type: !244, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!244 = !DISubroutineType(types: !245)
!245 = !{!33, !246}
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!247 = !DILocalVariable(name: "state", arg: 1, scope: !243, file: !27, line: 40, type: !246)
!248 = !DILocation(line: 0, scope: !243)
!249 = !DILocalVariable(name: "pkt", scope: !243, file: !27, line: 41, type: !33)
!250 = !DILocation(line: 41, column: 12, scope: !243)
!251 = !{!"41"}
!252 = !DILocation(line: 42, column: 18, scope: !243)
!253 = !{!"42"}
!254 = !DILocalVariable(name: "a", scope: !243, file: !27, line: 42, type: !4)
!255 = !DILocation(line: 43, column: 18, scope: !243)
!256 = !{!"43"}
!257 = !DILocalVariable(name: "b", scope: !243, file: !27, line: 43, type: !4)
!258 = !DILocation(line: 44, column: 18, scope: !243)
!259 = !{!"44"}
!260 = !DILocalVariable(name: "c", scope: !243, file: !27, line: 44, type: !4)
!261 = !DILocation(line: 46, column: 9, scope: !243)
!262 = !{!"46"}
!263 = !DILocation(line: 46, column: 16, scope: !243)
!264 = !DILocation(line: 47, column: 9, scope: !243)
!265 = !{!"47"}
!266 = !DILocation(line: 47, column: 16, scope: !243)
!267 = !DILocation(line: 48, column: 33, scope: !243)
!268 = !{!"48"}
!269 = !DILocation(line: 48, column: 20, scope: !243)
!270 = !DILocation(line: 48, column: 9, scope: !243)
!271 = !DILocation(line: 48, column: 18, scope: !243)
!272 = !DILocation(line: 49, column: 34, scope: !243)
!273 = !{!"49"}
!274 = !DILocation(line: 49, column: 41, scope: !243)
!275 = !DILocation(line: 49, column: 20, scope: !243)
!276 = !DILocation(line: 49, column: 9, scope: !243)
!277 = !DILocation(line: 49, column: 18, scope: !243)
!278 = !DILocation(line: 50, column: 33, scope: !243)
!279 = !{!"50"}
!280 = !DILocation(line: 50, column: 40, scope: !243)
!281 = !DILocation(line: 50, column: 20, scope: !243)
!282 = !DILocation(line: 50, column: 9, scope: !243)
!283 = !DILocation(line: 50, column: 18, scope: !243)
!284 = !DILocation(line: 51, column: 30, scope: !243)
!285 = !{!"51"}
!286 = !DILocation(line: 51, column: 37, scope: !243)
!287 = !DILocation(line: 51, column: 17, scope: !243)
!288 = !DILocation(line: 51, column: 9, scope: !243)
!289 = !DILocation(line: 51, column: 15, scope: !243)
!290 = !DILocation(line: 52, column: 36, scope: !243)
!291 = !{!"52"}
!292 = !DILocation(line: 52, column: 52, scope: !243)
!293 = !DILocation(line: 52, column: 33, scope: !243)
!294 = !DILocation(line: 52, column: 18, scope: !243)
!295 = !DILocation(line: 52, column: 9, scope: !243)
!296 = !DILocation(line: 52, column: 16, scope: !243)
!297 = !DILocation(line: 53, column: 5, scope: !243)
!298 = !{!"53"}
!299 = distinct !DISubprogram(name: "next_u32", scope: !27, file: !27, line: 17, type: !300, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!300 = !DISubroutineType(types: !301)
!301 = !{!4, !246}
!302 = !DILocalVariable(name: "state", arg: 1, scope: !299, file: !27, line: 17, type: !246)
!303 = !DILocation(line: 0, scope: !299)
!304 = !DILocation(line: 18, column: 18, scope: !299)
!305 = !{!"18"}
!306 = !DILocalVariable(name: "x", scope: !299, file: !27, line: 18, type: !4)
!307 = !DILocation(line: 19, column: 12, scope: !299)
!308 = !{!"19"}
!309 = !DILocation(line: 19, column: 7, scope: !299)
!310 = !DILocation(line: 20, column: 12, scope: !299)
!311 = !{!"20"}
!312 = !DILocation(line: 20, column: 7, scope: !299)
!313 = !DILocation(line: 21, column: 12, scope: !299)
!314 = !{!"21"}
!315 = !DILocation(line: 21, column: 7, scope: !299)
!316 = !DILocation(line: 22, column: 12, scope: !299)
!317 = !{!"22"}
!318 = !DILocation(line: 23, column: 5, scope: !299)
!319 = !{!"23"}
