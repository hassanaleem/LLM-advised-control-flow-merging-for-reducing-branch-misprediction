; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/iris_tree/merged/iris_tree.merged.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.IrisSample = type { double, double, double, double, i32 }
%struct._IO_FILE = type { i32, i8*, i8*, i8*, i8*, i8*, i8*, i8*, i8*, i8*, i8*, i8*, %struct._IO_marker*, %struct._IO_FILE*, i32, i32, i64, i16, i8, [1 x i8], i8*, i64, %struct._IO_codecvt*, %struct._IO_wide_data*, %struct._IO_FILE*, i8*, i64, i32, [20 x i8] }
%struct._IO_marker = type opaque
%struct._IO_codecvt = type opaque
%struct._IO_wide_data = type opaque

@kIrisDataset = internal constant [24 x %struct.IrisSample] [%struct.IrisSample { double 7.000000e+00, double 3.200000e+00, double 4.700000e+00, double 1.400000e+00, i32 1 }, %struct.IrisSample { double 5.100000e+00, double 3.500000e+00, double 1.400000e+00, double 2.000000e-01, i32 0 }, %struct.IrisSample { double 6.300000e+00, double 3.300000e+00, double 6.000000e+00, double 2.500000e+00, i32 2 }, %struct.IrisSample { double 4.900000e+00, double 3.000000e+00, double 1.400000e+00, double 2.000000e-01, i32 0 }, %struct.IrisSample { double 6.400000e+00, double 3.200000e+00, double 4.500000e+00, double 1.500000e+00, i32 1 }, %struct.IrisSample { double 5.800000e+00, double 2.700000e+00, double 5.100000e+00, double 1.900000e+00, i32 2 }, %struct.IrisSample { double 4.700000e+00, double 3.200000e+00, double 1.300000e+00, double 2.000000e-01, i32 0 }, %struct.IrisSample { double 6.900000e+00, double 3.100000e+00, double 4.900000e+00, double 1.500000e+00, i32 1 }, %struct.IrisSample { double 7.100000e+00, double 3.000000e+00, double 5.900000e+00, double 2.100000e+00, i32 2 }, %struct.IrisSample { double 4.600000e+00, double 3.100000e+00, double 1.500000e+00, double 2.000000e-01, i32 0 }, %struct.IrisSample { double 5.500000e+00, double 2.300000e+00, double 4.000000e+00, double 1.300000e+00, i32 1 }, %struct.IrisSample { double 6.300000e+00, double 2.900000e+00, double 5.600000e+00, double 1.800000e+00, i32 2 }, %struct.IrisSample { double 5.000000e+00, double 3.600000e+00, double 1.400000e+00, double 2.000000e-01, i32 0 }, %struct.IrisSample { double 6.500000e+00, double 2.800000e+00, double 4.600000e+00, double 1.500000e+00, i32 1 }, %struct.IrisSample { double 6.500000e+00, double 3.000000e+00, double 5.800000e+00, double 2.200000e+00, i32 2 }, %struct.IrisSample { double 5.400000e+00, double 3.900000e+00, double 1.700000e+00, double 4.000000e-01, i32 0 }, %struct.IrisSample { double 5.700000e+00, double 2.800000e+00, double 4.500000e+00, double 1.300000e+00, i32 1 }, %struct.IrisSample { double 7.600000e+00, double 3.000000e+00, double 6.600000e+00, double 2.100000e+00, i32 2 }, %struct.IrisSample { double 4.600000e+00, double 3.400000e+00, double 1.400000e+00, double 3.000000e-01, i32 0 }, %struct.IrisSample { double 6.300000e+00, double 3.300000e+00, double 4.700000e+00, double 1.600000e+00, i32 1 }, %struct.IrisSample { double 6.700000e+00, double 3.100000e+00, double 5.600000e+00, double 2.400000e+00, i32 2 }, %struct.IrisSample { double 5.000000e+00, double 3.400000e+00, double 1.500000e+00, double 2.000000e-01, i32 0 }, %struct.IrisSample { double 4.900000e+00, double 2.400000e+00, double 3.300000e+00, double 1.000000e+00, i32 1 }, %struct.IrisSample { double 6.900000e+00, double 3.100000e+00, double 5.400000e+00, double 2.100000e+00, i32 2 }], align 16, !dbg !0
@.str = private unnamed_addr constant [53 x i8] c"dataset_size=%zu repeats=%ld total_predictions=%llu\0A\00", align 1
@.str.1 = private unnamed_addr constant [54 x i8] c"accuracy=%llu/%llu predicted_counts=[%llu,%llu,%llu]\0A\00", align 1
@.str.2 = private unnamed_addr constant [13 x i8] c"checksum=%u\0A\00", align 1
@.str.3 = private unnamed_addr constant [13 x i8] c"IRIS_REPEATS\00", align 1
@stderr = external dso_local global %struct._IO_FILE*, align 8
@.str.4 = private unnamed_addr constant [63 x i8] c"Invalid IRIS_REPEATS value '%s'. Expected a positive integer.\0A\00", align 1
@cfmse.dci_gv = private global [8 x i8] zeroinitializer

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !34 {
entry:
  %call = call i64 @parse_repeat_count(), !dbg !37, !sourceFile !38, !mergedLineNum !39
  %call1 = call i32 @run_iris_dataset(i64 %call), !dbg !40, !sourceFile !38, !mergedLineNum !39
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 0, !dbg !41, !sourceFile !38, !mergedLineNum !42
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @parse_repeat_count() #0 !dbg !43 {
entry:
  %end = alloca i8*, align 8, !sourceFile !38, !mergedLineNum !47
  %call = call i8* @getenv(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.3, i64 0, i64 0)) #7, !dbg !48, !sourceFile !38, !mergedLineNum !49
  call void @llvm.dbg.value(metadata i8* %call, metadata !50, metadata !DIExpression()), !dbg !54, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.declare(metadata i8** %end, metadata !56, metadata !DIExpression()), !dbg !58, !sourceFile !38, !mergedLineNum !59
  store i8* null, i8** %end, align 8, !dbg !58, !sourceFile !38, !mergedLineNum !59
  call void @llvm.dbg.value(metadata i64 1000000, metadata !60, metadata !DIExpression()), !dbg !54, !sourceFile !38, !mergedLineNum !55
  %cmp = icmp eq i8* %call, null, !dbg !61, !sourceFile !38, !mergedLineNum !63
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !64, !sourceFile !38, !mergedLineNum !63

lor.lhs.false:                                    ; preds = %entry
  %0 = load i8, i8* %call, align 1, !dbg !65, !sourceFile !38, !mergedLineNum !63
  %conv = sext i8 %0 to i32, !dbg !65, !sourceFile !38, !mergedLineNum !63
  %cmp1 = icmp eq i32 %conv, 0, !dbg !66, !sourceFile !38, !mergedLineNum !63
  br i1 %cmp1, label %if.then, label %if.end, !dbg !67, !sourceFile !38, !mergedLineNum !63

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return, !dbg !68, !sourceFile !38, !mergedLineNum !70

if.end:                                           ; preds = %lor.lhs.false
  %call3 = call i32* @__errno_location() #8, !dbg !71, !sourceFile !38, !mergedLineNum !72
  store i32 0, i32* %call3, align 4, !dbg !73, !sourceFile !38, !mergedLineNum !72
  %call4 = call i64 @strtol(i8* %call, i8** %end, i32 10) #7, !dbg !74, !sourceFile !38, !mergedLineNum !75
  call void @llvm.dbg.value(metadata i64 %call4, metadata !60, metadata !DIExpression()), !dbg !54, !sourceFile !38, !mergedLineNum !55
  %call5 = call i32* @__errno_location() #8, !dbg !76, !sourceFile !38, !mergedLineNum !78
  %1 = load i32, i32* %call5, align 4, !dbg !76, !sourceFile !38, !mergedLineNum !78
  %cmp6 = icmp ne i32 %1, 0, !dbg !79, !sourceFile !38, !mergedLineNum !78
  br i1 %cmp6, label %if.then18, label %lor.lhs.false8, !dbg !80, !sourceFile !38, !mergedLineNum !78

lor.lhs.false8:                                   ; preds = %if.end
  %2 = load i8*, i8** %end, align 8, !dbg !81, !sourceFile !38, !mergedLineNum !78
  %cmp9 = icmp eq i8* %2, %call, !dbg !82, !sourceFile !38, !mergedLineNum !78
  br i1 %cmp9, label %if.then18, label %lor.lhs.false11, !dbg !83, !sourceFile !38, !mergedLineNum !78

lor.lhs.false11:                                  ; preds = %lor.lhs.false8
  %3 = load i8*, i8** %end, align 8, !dbg !84, !sourceFile !38, !mergedLineNum !78
  %4 = load i8, i8* %3, align 1, !dbg !85, !sourceFile !38, !mergedLineNum !78
  %conv12 = sext i8 %4 to i32, !dbg !85, !sourceFile !38, !mergedLineNum !78
  %cmp13 = icmp ne i32 %conv12, 0, !dbg !86, !sourceFile !38, !mergedLineNum !78
  br i1 %cmp13, label %if.then18, label %lor.lhs.false15, !dbg !87, !sourceFile !38, !mergedLineNum !78

lor.lhs.false15:                                  ; preds = %lor.lhs.false11
  %cmp16 = icmp sle i64 %call4, 0, !dbg !88, !sourceFile !38, !mergedLineNum !78
  br i1 %cmp16, label %if.then18, label %if.end20, !dbg !89, !sourceFile !38, !mergedLineNum !78

if.then18:                                        ; preds = %lor.lhs.false15, %lor.lhs.false11, %lor.lhs.false8, %if.end
  %5 = load %struct._IO_FILE*, %struct._IO_FILE** @stderr, align 8, !dbg !90, !sourceFile !38, !mergedLineNum !92
  %call19 = call i32 (%struct._IO_FILE*, i8*, ...) @fprintf(%struct._IO_FILE* %5, i8* getelementptr inbounds ([63 x i8], [63 x i8]* @.str.4, i64 0, i64 0), i8* %call), !dbg !93, !sourceFile !38, !mergedLineNum !92
  call void @exit(i32 2) #9, !dbg !94, !sourceFile !38, !mergedLineNum !95
  unreachable, !dbg !94, !sourceFile !38, !mergedLineNum !95

if.end20:                                         ; preds = %lor.lhs.false15
  br label %return, !dbg !96, !sourceFile !38, !mergedLineNum !97

return:                                           ; preds = %if.end20, %if.then
  %retval.0 = phi i64 [ 1000000, %if.then ], [ %call4, %if.end20 ], !dbg !54, !sourceFile !38, !mergedLineNum !55
  ret i64 %retval.0, !dbg !98, !sourceFile !38, !mergedLineNum !99
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @run_iris_dataset(i64 %repeats) #0 !dbg !100 {
entry:
  %class_counts = alloca [3 x i64], align 16, !sourceFile !38, !mergedLineNum !47
  call void @llvm.dbg.value(metadata i64 %repeats, metadata !103, metadata !DIExpression()), !dbg !104, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata i64 24, metadata !105, metadata !DIExpression()), !dbg !104, !sourceFile !38, !mergedLineNum !55
  %mul = mul i64 %repeats, 24, !dbg !107, !sourceFile !38, !mergedLineNum !108
  call void @llvm.dbg.value(metadata i64 %mul, metadata !109, metadata !DIExpression()), !dbg !104, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata i64 0, metadata !110, metadata !DIExpression()), !dbg !104, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.declare(metadata [3 x i64]* %class_counts, metadata !111, metadata !DIExpression()), !dbg !115, !sourceFile !38, !mergedLineNum !116
  %0 = bitcast [3 x i64]* %class_counts to i8*, !dbg !115, !sourceFile !38, !mergedLineNum !116
  call void @llvm.memset.p0i8.i64(i8* align 16 %0, i8 0, i64 24, i1 false), !dbg !115, !sourceFile !38, !mergedLineNum !116
  call void @llvm.dbg.value(metadata i32 0, metadata !117, metadata !DIExpression()), !dbg !104, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata i64 0, metadata !118, metadata !DIExpression()), !dbg !120, !sourceFile !38, !mergedLineNum !55
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %for.cond, !dbg !121, !sourceFile !38, !mergedLineNum !122

for.cond:                                         ; preds = %for.inc14, %entry
  %correct_predictions.0 = phi i64 [ 0, %entry ], [ %correct_predictions.1, %for.inc14 ], !dbg !123, !sourceFile !38, !mergedLineNum !124
  %checksum.0 = phi i32 [ 0, %entry ], [ %checksum.1, %for.inc14 ], !dbg !125, !sourceFile !38, !mergedLineNum !126
  %repeat.0 = phi i64 [ 0, %entry ], [ %inc15, %for.inc14 ], !dbg !120, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata i64 %repeat.0, metadata !118, metadata !DIExpression()), !dbg !120, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata i32 %checksum.0, metadata !117, metadata !DIExpression()), !dbg !104, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata i64 %correct_predictions.0, metadata !110, metadata !DIExpression()), !dbg !104, !sourceFile !38, !mergedLineNum !55
  %cmp = icmp slt i64 %repeat.0, %repeats, !dbg !127, !sourceFile !38, !mergedLineNum !122
  br i1 %cmp, label %for.body, label %for.end16, !dbg !129, !sourceFile !38, !mergedLineNum !122

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.value(metadata i64 0, metadata !130, metadata !DIExpression()), !dbg !133, !sourceFile !38, !mergedLineNum !55
  br label %for.cond1, !dbg !134, !sourceFile !38, !mergedLineNum !135

for.cond1:                                        ; preds = %for.inc, %for.body
  %correct_predictions.1 = phi i64 [ %correct_predictions.0, %for.body ], [ %correct_predictions.2, %for.inc ], !dbg !104, !sourceFile !38, !mergedLineNum !55
  %checksum.1 = phi i32 [ %checksum.0, %for.body ], [ %add12, %for.inc ], !dbg !104, !sourceFile !38, !mergedLineNum !55
  %i.0 = phi i64 [ 0, %for.body ], [ %inc13, %for.inc ], !dbg !133, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !130, metadata !DIExpression()), !dbg !133, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata i32 %checksum.1, metadata !117, metadata !DIExpression()), !dbg !104, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata i64 %correct_predictions.1, metadata !110, metadata !DIExpression()), !dbg !104, !sourceFile !38, !mergedLineNum !55
  %cmp2 = icmp ult i64 %i.0, 24, !dbg !136, !sourceFile !38, !mergedLineNum !135
  br i1 %cmp2, label %for.body3, label %for.end, !dbg !138, !sourceFile !38, !mergedLineNum !135

for.body3:                                        ; preds = %for.cond1
  %add = add i64 %i.0, %repeat.0, !dbg !139, !sourceFile !38, !mergedLineNum !141
  %rem = urem i64 %add, 24, !dbg !142, !sourceFile !38, !mergedLineNum !141
  call void @llvm.dbg.value(metadata i64 %rem, metadata !143, metadata !DIExpression()), !dbg !144, !sourceFile !38, !mergedLineNum !55
  %arrayidx = getelementptr inbounds [24 x %struct.IrisSample], [24 x %struct.IrisSample]* @kIrisDataset, i64 0, i64 %rem, !dbg !145, !sourceFile !38, !mergedLineNum !146
  call void @llvm.dbg.value(metadata %struct.IrisSample* %arrayidx, metadata !147, metadata !DIExpression()), !dbg !144, !sourceFile !38, !mergedLineNum !55
  %sepal_length = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 0, !dbg !149, !sourceFile !38, !mergedLineNum !150
  %1 = load double, double* %sepal_length, align 8, !dbg !149, !sourceFile !38, !mergedLineNum !150
  %sepal_width = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 1, !dbg !151, !sourceFile !38, !mergedLineNum !150
  %2 = load double, double* %sepal_width, align 8, !dbg !151, !sourceFile !38, !mergedLineNum !150
  %petal_length = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 2, !dbg !152, !sourceFile !38, !mergedLineNum !153
  %3 = load double, double* %petal_length, align 8, !dbg !152, !sourceFile !38, !mergedLineNum !153
  %petal_width = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 3, !dbg !154, !sourceFile !38, !mergedLineNum !153
  %4 = load double, double* %petal_width, align 8, !dbg !154, !sourceFile !38, !mergedLineNum !153
  %call = call i32 @predict_iris(double %1, double %2, double %3, double %4), !dbg !155, !sourceFile !38, !mergedLineNum !150
  call void @llvm.dbg.value(metadata i32 %call, metadata !156, metadata !DIExpression()), !dbg !144, !sourceFile !38, !mergedLineNum !55
  %expected_class = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 4, !dbg !157, !sourceFile !38, !mergedLineNum !159
  %5 = load i32, i32* %expected_class, align 8, !dbg !157, !sourceFile !38, !mergedLineNum !159
  %cmp4 = icmp eq i32 %call, %5, !dbg !160, !sourceFile !38, !mergedLineNum !159
  br i1 %cmp4, label %if.then, label %if.end, !dbg !161, !sourceFile !38, !mergedLineNum !159

if.then:                                          ; preds = %for.body3
  %inc = add i64 %correct_predictions.1, 1, !dbg !162, !sourceFile !38, !mergedLineNum !164
  call void @llvm.dbg.value(metadata i64 %inc, metadata !110, metadata !DIExpression()), !dbg !104, !sourceFile !38, !mergedLineNum !55
  br label %if.end, !dbg !165, !sourceFile !38, !mergedLineNum !166

if.end:                                           ; preds = %if.then, %for.body3
  %correct_predictions.2 = phi i64 [ %inc, %if.then ], [ %correct_predictions.1, %for.body3 ], !dbg !104, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata i64 %correct_predictions.2, metadata !110, metadata !DIExpression()), !dbg !104, !sourceFile !38, !mergedLineNum !55
  %idxprom = sext i32 %call to i64, !dbg !167, !sourceFile !38, !mergedLineNum !168
  %arrayidx5 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 %idxprom, !dbg !167, !sourceFile !38, !mergedLineNum !168
  %6 = load i64, i64* %arrayidx5, align 8, !dbg !169, !sourceFile !38, !mergedLineNum !168
  %inc6 = add i64 %6, 1, !dbg !169, !sourceFile !38, !mergedLineNum !168
  store i64 %inc6, i64* %arrayidx5, align 8, !dbg !169, !sourceFile !38, !mergedLineNum !168
  %mul7 = mul i32 %checksum.1, 131, !dbg !170, !sourceFile !38, !mergedLineNum !171
  %add8 = add nsw i32 %call, 1, !dbg !172, !sourceFile !38, !mergedLineNum !171
  %add9 = add i32 %mul7, %add8, !dbg !173, !sourceFile !38, !mergedLineNum !171
  %expected_class10 = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 4, !dbg !174, !sourceFile !38, !mergedLineNum !175
  %7 = load i32, i32* %expected_class10, align 8, !dbg !174, !sourceFile !38, !mergedLineNum !175
  %mul11 = mul nsw i32 %7, 17, !dbg !176, !sourceFile !38, !mergedLineNum !175
  %add12 = add i32 %add9, %mul11, !dbg !177, !sourceFile !38, !mergedLineNum !171
  call void @llvm.dbg.value(metadata i32 %add12, metadata !117, metadata !DIExpression()), !dbg !104, !sourceFile !38, !mergedLineNum !55
  br label %for.inc, !dbg !178, !sourceFile !38, !mergedLineNum !179

for.inc:                                          ; preds = %if.end
  %inc13 = add i64 %i.0, 1, !dbg !180, !sourceFile !38, !mergedLineNum !135
  call void @llvm.dbg.value(metadata i64 %inc13, metadata !130, metadata !DIExpression()), !dbg !133, !sourceFile !38, !mergedLineNum !55
  br label %for.cond1, !dbg !181, !llvm.loop !182, !sourceFile !38, !mergedLineNum !135

for.end:                                          ; preds = %for.cond1
  br label %for.inc14, !dbg !185, !sourceFile !38, !mergedLineNum !186

for.inc14:                                        ; preds = %for.end
  %inc15 = add nsw i64 %repeat.0, 1, !dbg !187, !sourceFile !38, !mergedLineNum !122
  call void @llvm.dbg.value(metadata i64 %inc15, metadata !118, metadata !DIExpression()), !dbg !120, !sourceFile !38, !mergedLineNum !55
  br label %for.cond, !dbg !188, !llvm.loop !189, !sourceFile !38, !mergedLineNum !122

for.end16:                                        ; preds = %for.cond
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([53 x i8], [53 x i8]* @.str, i64 0, i64 0), i64 24, i64 %repeats, i64 %mul), !dbg !191, !sourceFile !38, !mergedLineNum !192
  %arrayidx18 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 0, !dbg !193, !sourceFile !38, !mergedLineNum !194
  %8 = load i64, i64* %arrayidx18, align 16, !dbg !193, !sourceFile !38, !mergedLineNum !194
  %arrayidx19 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 1, !dbg !195, !sourceFile !38, !mergedLineNum !194
  %9 = load i64, i64* %arrayidx19, align 8, !dbg !195, !sourceFile !38, !mergedLineNum !194
  %arrayidx20 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 2, !dbg !196, !sourceFile !38, !mergedLineNum !194
  %10 = load i64, i64* %arrayidx20, align 16, !dbg !196, !sourceFile !38, !mergedLineNum !194
  %call21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([54 x i8], [54 x i8]* @.str.1, i64 0, i64 0), i64 %correct_predictions.0, i64 %mul, i64 %8, i64 %9, i64 %10), !dbg !197, !sourceFile !38, !mergedLineNum !198
  %call22 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.2, i64 0, i64 0), i32 %checksum.0), !dbg !199, !sourceFile !38, !mergedLineNum !200
  ret i32 %checksum.0, !dbg !201, !sourceFile !38, !mergedLineNum !202
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @predict_iris(double %sepal_length, double %sepal_width, double %petal_length, double %petal_width) #0 !dbg !203 {
entry:
  call void @llvm.dbg.value(metadata double %sepal_length, metadata !206, metadata !DIExpression()), !dbg !207, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata double %sepal_width, metadata !208, metadata !DIExpression()), !dbg !207, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata double %petal_length, metadata !209, metadata !DIExpression()), !dbg !207, !sourceFile !38, !mergedLineNum !55
  call void @llvm.dbg.value(metadata double %petal_width, metadata !210, metadata !DIExpression()), !dbg !207, !sourceFile !38, !mergedLineNum !55
  %cmp = fcmp ole double %petal_length, 2.450000e+00, !dbg !211, !sourceFile !38, !mergedLineNum !213
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %if.then, label %if.end, !dbg !214, !sourceFile !38, !mergedLineNum !213

if.then:                                          ; preds = %entry
  br label %return, !dbg !215, !sourceFile !38, !mergedLineNum !217

if.end:                                           ; preds = %entry
  %cmp1 = fcmp ole double %petal_width, 1.750000e+00, !dbg !218, !sourceFile !38, !mergedLineNum !220
  br i1 %cmp1, label %if.then2, label %if.end9, !dbg !221, !sourceFile !38, !mergedLineNum !220

if.then2:                                         ; preds = %if.end
  %cmp3 = fcmp ole double %petal_length, 4.950000e+00, !dbg !222, !sourceFile !38, !mergedLineNum !225
  br i1 %cmp3, label %if.then4, label %if.end8, !dbg !226, !sourceFile !38, !mergedLineNum !225

if.then4:                                         ; preds = %if.then2
  %cmp5 = fcmp ole double %petal_width, 1.650000e+00, !dbg !227, !sourceFile !38, !mergedLineNum !230
  br i1 %cmp5, label %if.then6, label %if.end7, !dbg !231, !sourceFile !38, !mergedLineNum !230

if.then6:                                         ; preds = %if.then4
  br label %return, !dbg !232, !sourceFile !38, !mergedLineNum !234

if.end7:                                          ; preds = %if.then4
  br label %return, !dbg !235, !sourceFile !38, !mergedLineNum !236

if.end8:                                          ; preds = %if.then2
  br label %return, !dbg !237, !sourceFile !38, !mergedLineNum !238

if.end9:                                          ; preds = %if.end
  br label %return, !dbg !239, !sourceFile !38, !mergedLineNum !240

return:                                           ; preds = %if.end9, %if.end8, %if.end7, %if.then6, %if.then
  %retval.0 = phi i32 [ 0, %if.then ], [ 1, %if.then6 ], [ 2, %if.end7 ], [ 2, %if.end8 ], [ 2, %if.end9 ], !dbg !207, !sourceFile !38, !mergedLineNum !55
  ret i32 %retval.0, !dbg !241, !sourceFile !38, !mergedLineNum !242
}

declare dso_local i32 @printf(i8*, ...) #3

; Function Attrs: nounwind
declare dso_local i8* @getenv(i8*) #4

; Function Attrs: nounwind readnone willreturn
declare dso_local i32* @__errno_location() #5

; Function Attrs: nounwind
declare dso_local i64 @strtol(i8*, i8**, i32) #4

declare dso_local i32 @fprintf(%struct._IO_FILE*, i8*, ...) #3

; Function Attrs: noreturn nounwind
declare dso_local void @exit(i32) #6

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { argmemonly nofree nounwind willreturn writeonly }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind readnone willreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nounwind }
attributes #8 = { nounwind readnone willreturn }
attributes #9 = { noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.ident = !{!28}
!llvm.module.flags = !{!29, !30, !31, !32, !33}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "kIrisDataset", scope: !2, file: !13, line: 16, type: !14, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !12, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/home/hassan/Desktop/systems-proj/benchmarks/iris_tree/iris_tree.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/iris_tree")
!4 = !{}
!5 = !{!6, !7, !10, !11}
!6 = !DIBasicType(name: "long long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !8, line: 46, baseType: !9)
!8 = !DIFile(filename: "LLVM/safe-cfmse/build_cfmse/lib/clang/14.0.0/include/stddef.h", directory: "/home/hassan/Desktop")
!9 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!12 = !{!0}
!13 = !DIFile(filename: "iris_tree.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/iris_tree")
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 7680, elements: !26)
!15 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !16)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "IrisSample", file: !13, line: 14, baseType: !17)
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "IrisSample", file: !13, line: 8, size: 320, elements: !18)
!18 = !{!19, !21, !22, !23, !24}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "sepal_length", scope: !17, file: !13, line: 9, baseType: !20, size: 64)
!20 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "sepal_width", scope: !17, file: !13, line: 10, baseType: !20, size: 64, offset: 64)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "petal_length", scope: !17, file: !13, line: 11, baseType: !20, size: 64, offset: 128)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "petal_width", scope: !17, file: !13, line: 12, baseType: !20, size: 64, offset: 192)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "expected_class", scope: !17, file: !13, line: 13, baseType: !25, size: 32, offset: 256)
!25 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!26 = !{!27}
!27 = !DISubrange(count: 24)
!28 = !{!"clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)"}
!29 = !{i32 7, !"Dwarf Version", i32 4}
!30 = !{i32 2, !"Debug Info Version", i32 3}
!31 = !{i32 1, !"wchar_size", i32 4}
!32 = !{i32 7, !"uwtable", i32 1}
!33 = !{i32 7, !"frame-pointer", i32 2}
!34 = distinct !DISubprogram(name: "main", scope: !13, file: !13, line: 120, type: !35, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!35 = !DISubroutineType(types: !36)
!36 = !{!25}
!37 = !DILocation(line: 121, column: 28, scope: !34)
!38 = !{!"iris_tree.c"}
!39 = !{!"121"}
!40 = !DILocation(line: 121, column: 11, scope: !34)
!41 = !DILocation(line: 122, column: 5, scope: !34)
!42 = !{!"122"}
!43 = distinct !DISubprogram(name: "parse_repeat_count", scope: !13, file: !13, line: 65, type: !44, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!44 = !DISubroutineType(types: !45)
!45 = !{!46}
!46 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!47 = !{!"-1"}
!48 = !DILocation(line: 66, column: 29, scope: !43)
!49 = !{!"66"}
!50 = !DILocalVariable(name: "env_value", scope: !43, file: !13, line: 66, type: !51)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!52 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !53)
!53 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!54 = !DILocation(line: 0, scope: !43)
!55 = !{!"0"}
!56 = !DILocalVariable(name: "end", scope: !43, file: !13, line: 67, type: !57)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!58 = !DILocation(line: 67, column: 11, scope: !43)
!59 = !{!"67"}
!60 = !DILocalVariable(name: "repeats", scope: !43, file: !13, line: 68, type: !46)
!61 = !DILocation(line: 70, column: 19, scope: !62)
!62 = distinct !DILexicalBlock(scope: !43, file: !13, line: 70, column: 9)
!63 = !{!"70"}
!64 = !DILocation(line: 70, column: 27, scope: !62)
!65 = !DILocation(line: 70, column: 30, scope: !62)
!66 = !DILocation(line: 70, column: 41, scope: !62)
!67 = !DILocation(line: 70, column: 9, scope: !43)
!68 = !DILocation(line: 71, column: 9, scope: !69)
!69 = distinct !DILexicalBlock(scope: !62, file: !13, line: 70, column: 50)
!70 = !{!"71"}
!71 = !DILocation(line: 74, column: 5, scope: !43)
!72 = !{!"74"}
!73 = !DILocation(line: 74, column: 11, scope: !43)
!74 = !DILocation(line: 75, column: 15, scope: !43)
!75 = !{!"75"}
!76 = !DILocation(line: 76, column: 9, scope: !77)
!77 = distinct !DILexicalBlock(scope: !43, file: !13, line: 76, column: 9)
!78 = !{!"76"}
!79 = !DILocation(line: 76, column: 15, scope: !77)
!80 = !DILocation(line: 76, column: 20, scope: !77)
!81 = !DILocation(line: 76, column: 23, scope: !77)
!82 = !DILocation(line: 76, column: 27, scope: !77)
!83 = !DILocation(line: 76, column: 40, scope: !77)
!84 = !DILocation(line: 76, column: 44, scope: !77)
!85 = !DILocation(line: 76, column: 43, scope: !77)
!86 = !DILocation(line: 76, column: 48, scope: !77)
!87 = !DILocation(line: 76, column: 56, scope: !77)
!88 = !DILocation(line: 76, column: 67, scope: !77)
!89 = !DILocation(line: 76, column: 9, scope: !43)
!90 = !DILocation(line: 77, column: 17, scope: !91)
!91 = distinct !DILexicalBlock(scope: !77, file: !13, line: 76, column: 73)
!92 = !{!"77"}
!93 = !DILocation(line: 77, column: 9, scope: !91)
!94 = !DILocation(line: 80, column: 9, scope: !91)
!95 = !{!"80"}
!96 = !DILocation(line: 83, column: 5, scope: !43)
!97 = !{!"83"}
!98 = !DILocation(line: 84, column: 1, scope: !43)
!99 = !{!"84"}
!100 = distinct !DISubprogram(name: "run_iris_dataset", scope: !13, file: !13, line: 86, type: !101, scopeLine: 86, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!101 = !DISubroutineType(types: !102)
!102 = !{!10, !46}
!103 = !DILocalVariable(name: "repeats", arg: 1, scope: !100, file: !13, line: 86, type: !46)
!104 = !DILocation(line: 0, scope: !100)
!105 = !DILocalVariable(name: "sample_count", scope: !100, file: !13, line: 87, type: !106)
!106 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!107 = !DILocation(line: 89, column: 37, scope: !100)
!108 = !{!"89"}
!109 = !DILocalVariable(name: "total_predictions", scope: !100, file: !13, line: 88, type: !6)
!110 = !DILocalVariable(name: "correct_predictions", scope: !100, file: !13, line: 90, type: !6)
!111 = !DILocalVariable(name: "class_counts", scope: !100, file: !13, line: 91, type: !112)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 192, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 3)
!115 = !DILocation(line: 91, column: 24, scope: !100)
!116 = !{!"91"}
!117 = !DILocalVariable(name: "checksum", scope: !100, file: !13, line: 92, type: !10)
!118 = !DILocalVariable(name: "repeat", scope: !119, file: !13, line: 94, type: !46)
!119 = distinct !DILexicalBlock(scope: !100, file: !13, line: 94, column: 5)
!120 = !DILocation(line: 0, scope: !119)
!121 = !DILocation(line: 94, column: 10, scope: !119)
!122 = !{!"94"}
!123 = !DILocation(line: 90, column: 24, scope: !100)
!124 = !{!"90"}
!125 = !DILocation(line: 92, column: 18, scope: !100)
!126 = !{!"92"}
!127 = !DILocation(line: 94, column: 34, scope: !128)
!128 = distinct !DILexicalBlock(scope: !119, file: !13, line: 94, column: 5)
!129 = !DILocation(line: 94, column: 5, scope: !119)
!130 = !DILocalVariable(name: "i", scope: !131, file: !13, line: 95, type: !7)
!131 = distinct !DILexicalBlock(scope: !132, file: !13, line: 95, column: 9)
!132 = distinct !DILexicalBlock(scope: !128, file: !13, line: 94, column: 55)
!133 = !DILocation(line: 0, scope: !131)
!134 = !DILocation(line: 95, column: 14, scope: !131)
!135 = !{!"95"}
!136 = !DILocation(line: 95, column: 30, scope: !137)
!137 = distinct !DILexicalBlock(scope: !131, file: !13, line: 95, column: 9)
!138 = !DILocation(line: 95, column: 9, scope: !131)
!139 = !DILocation(line: 96, column: 38, scope: !140)
!140 = distinct !DILexicalBlock(scope: !137, file: !13, line: 95, column: 51)
!141 = !{!"96"}
!142 = !DILocation(line: 96, column: 56, scope: !140)
!143 = !DILocalVariable(name: "sample_index", scope: !140, file: !13, line: 96, type: !7)
!144 = !DILocation(line: 0, scope: !140)
!145 = !DILocation(line: 97, column: 41, scope: !140)
!146 = !{!"97"}
!147 = !DILocalVariable(name: "sample", scope: !140, file: !13, line: 97, type: !148)
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!149 = !DILocation(line: 98, column: 50, scope: !140)
!150 = !{!"98"}
!151 = !DILocation(line: 98, column: 72, scope: !140)
!152 = !DILocation(line: 99, column: 50, scope: !140)
!153 = !{!"99"}
!154 = !DILocation(line: 99, column: 72, scope: !140)
!155 = !DILocation(line: 98, column: 29, scope: !140)
!156 = !DILocalVariable(name: "predicted", scope: !140, file: !13, line: 98, type: !25)
!157 = !DILocation(line: 101, column: 38, scope: !158)
!158 = distinct !DILexicalBlock(scope: !140, file: !13, line: 101, column: 17)
!159 = !{!"101"}
!160 = !DILocation(line: 101, column: 27, scope: !158)
!161 = !DILocation(line: 101, column: 17, scope: !140)
!162 = !DILocation(line: 102, column: 17, scope: !163)
!163 = distinct !DILexicalBlock(scope: !158, file: !13, line: 101, column: 54)
!164 = !{!"102"}
!165 = !DILocation(line: 103, column: 13, scope: !163)
!166 = !{!"103"}
!167 = !DILocation(line: 104, column: 15, scope: !140)
!168 = !{!"104"}
!169 = !DILocation(line: 104, column: 13, scope: !140)
!170 = !DILocation(line: 105, column: 34, scope: !140)
!171 = !{!"105"}
!172 = !DILocation(line: 105, column: 69, scope: !140)
!173 = !DILocation(line: 105, column: 42, scope: !140)
!174 = !DILocation(line: 106, column: 47, scope: !140)
!175 = !{!"106"}
!176 = !DILocation(line: 106, column: 62, scope: !140)
!177 = !DILocation(line: 105, column: 74, scope: !140)
!178 = !DILocation(line: 107, column: 9, scope: !140)
!179 = !{!"107"}
!180 = !DILocation(line: 95, column: 46, scope: !137)
!181 = !DILocation(line: 95, column: 9, scope: !137)
!182 = distinct !{!182, !138, !183, !184}
!183 = !DILocation(line: 107, column: 9, scope: !131)
!184 = !{!"llvm.loop.mustprogress"}
!185 = !DILocation(line: 108, column: 5, scope: !132)
!186 = !{!"108"}
!187 = !DILocation(line: 94, column: 45, scope: !128)
!188 = !DILocation(line: 94, column: 5, scope: !128)
!189 = distinct !{!189, !129, !190, !184}
!190 = !DILocation(line: 108, column: 5, scope: !119)
!191 = !DILocation(line: 110, column: 5, scope: !100)
!192 = !{!"110"}
!193 = !DILocation(line: 114, column: 12, scope: !100)
!194 = !{!"114"}
!195 = !DILocation(line: 114, column: 29, scope: !100)
!196 = !DILocation(line: 114, column: 46, scope: !100)
!197 = !DILocation(line: 112, column: 5, scope: !100)
!198 = !{!"112"}
!199 = !DILocation(line: 115, column: 5, scope: !100)
!200 = !{!"115"}
!201 = !DILocation(line: 117, column: 5, scope: !100)
!202 = !{!"117"}
!203 = distinct !DISubprogram(name: "predict_iris", scope: !13, file: !13, line: 43, type: !204, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!204 = !DISubroutineType(types: !205)
!205 = !{!25, !20, !20, !20, !20}
!206 = !DILocalVariable(name: "sepal_length", arg: 1, scope: !203, file: !13, line: 43, type: !20)
!207 = !DILocation(line: 0, scope: !203)
!208 = !DILocalVariable(name: "sepal_width", arg: 2, scope: !203, file: !13, line: 43, type: !20)
!209 = !DILocalVariable(name: "petal_length", arg: 3, scope: !203, file: !13, line: 44, type: !20)
!210 = !DILocalVariable(name: "petal_width", arg: 4, scope: !203, file: !13, line: 44, type: !20)
!211 = !DILocation(line: 48, column: 22, scope: !212)
!212 = distinct !DILexicalBlock(scope: !203, file: !13, line: 48, column: 9)
!213 = !{!"48"}
!214 = !DILocation(line: 48, column: 9, scope: !203)
!215 = !DILocation(line: 49, column: 9, scope: !216)
!216 = distinct !DILexicalBlock(scope: !212, file: !13, line: 48, column: 31)
!217 = !{!"49"}
!218 = !DILocation(line: 52, column: 21, scope: !219)
!219 = distinct !DILexicalBlock(scope: !203, file: !13, line: 52, column: 9)
!220 = !{!"52"}
!221 = !DILocation(line: 52, column: 9, scope: !203)
!222 = !DILocation(line: 53, column: 26, scope: !223)
!223 = distinct !DILexicalBlock(scope: !224, file: !13, line: 53, column: 13)
!224 = distinct !DILexicalBlock(scope: !219, file: !13, line: 52, column: 30)
!225 = !{!"53"}
!226 = !DILocation(line: 53, column: 13, scope: !224)
!227 = !DILocation(line: 54, column: 29, scope: !228)
!228 = distinct !DILexicalBlock(scope: !229, file: !13, line: 54, column: 17)
!229 = distinct !DILexicalBlock(scope: !223, file: !13, line: 53, column: 35)
!230 = !{!"54"}
!231 = !DILocation(line: 54, column: 17, scope: !229)
!232 = !DILocation(line: 55, column: 17, scope: !233)
!233 = distinct !DILexicalBlock(scope: !228, file: !13, line: 54, column: 38)
!234 = !{!"55"}
!235 = !DILocation(line: 57, column: 13, scope: !229)
!236 = !{!"57"}
!237 = !DILocation(line: 59, column: 9, scope: !224)
!238 = !{!"59"}
!239 = !DILocation(line: 62, column: 5, scope: !203)
!240 = !{!"62"}
!241 = !DILocation(line: 63, column: 1, scope: !203)
!242 = !{!"63"}
