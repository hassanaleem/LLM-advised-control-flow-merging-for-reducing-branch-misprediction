; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/iris_tree/static/iris_tree.cfmse.bc'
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

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !37 {
entry:
  %call = call i64 @parse_repeat_count(), !dbg !40
  %call1 = call i32 @run_iris_dataset(i64 %call), !dbg !41
  ret i32 0, !dbg !42
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @parse_repeat_count() #0 !dbg !43 {
entry:
  %end = alloca i8*, align 8
  %call = call i8* @getenv(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.3, i64 0, i64 0)) #8, !dbg !47
  call void @llvm.dbg.value(metadata i8* %call, metadata !48, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.declare(metadata i8** %end, metadata !53, metadata !DIExpression()), !dbg !55
  store i8* null, i8** %end, align 8, !dbg !55
  call void @llvm.dbg.value(metadata i64 1000000, metadata !56, metadata !DIExpression()), !dbg !52
  %cmp = icmp eq i8* %call, null, !dbg !57
  call void @llvm.pseudoprobe(i64 -3310151334762992681, i64 1, i32 0, i64 -1), !dbg !59
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !59

lor.lhs.false:                                    ; preds = %entry
  %0 = load i8, i8* %call, align 1, !dbg !60
  %conv = sext i8 %0 to i32, !dbg !60
  %cmp1 = icmp eq i32 %conv, 0, !dbg !61
  call void @llvm.pseudoprobe(i64 -3310151334762992681, i64 2, i32 0, i64 -1), !dbg !62
  br i1 %cmp1, label %if.then, label %if.end, !dbg !62

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return, !dbg !63

if.end:                                           ; preds = %lor.lhs.false
  %call3 = call i32* @__errno_location() #9, !dbg !65
  store i32 0, i32* %call3, align 4, !dbg !66
  %call4 = call i64 @strtol(i8* %call, i8** %end, i32 10) #8, !dbg !67
  call void @llvm.dbg.value(metadata i64 %call4, metadata !56, metadata !DIExpression()), !dbg !52
  %call5 = call i32* @__errno_location() #9, !dbg !68
  %1 = load i32, i32* %call5, align 4, !dbg !68
  %cmp6 = icmp ne i32 %1, 0, !dbg !70
  call void @llvm.pseudoprobe(i64 -3310151334762992681, i64 3, i32 0, i64 -1), !dbg !71
  br i1 %cmp6, label %if.then18, label %lor.lhs.false8, !dbg !71

lor.lhs.false8:                                   ; preds = %if.end
  %2 = load i8*, i8** %end, align 8, !dbg !72
  %cmp9 = icmp eq i8* %2, %call, !dbg !73
  call void @llvm.pseudoprobe(i64 -3310151334762992681, i64 4, i32 0, i64 -1), !dbg !74
  br i1 %cmp9, label %if.then18, label %lor.lhs.false11, !dbg !74

lor.lhs.false11:                                  ; preds = %lor.lhs.false8
  %3 = load i8*, i8** %end, align 8, !dbg !75
  %4 = load i8, i8* %3, align 1, !dbg !76
  %conv12 = sext i8 %4 to i32, !dbg !76
  %cmp13 = icmp ne i32 %conv12, 0, !dbg !77
  call void @llvm.pseudoprobe(i64 -3310151334762992681, i64 5, i32 0, i64 -1), !dbg !78
  br i1 %cmp13, label %if.then18, label %lor.lhs.false15, !dbg !78

lor.lhs.false15:                                  ; preds = %lor.lhs.false11
  %cmp16 = icmp sle i64 %call4, 0, !dbg !79
  call void @llvm.pseudoprobe(i64 -3310151334762992681, i64 6, i32 0, i64 -1), !dbg !80
  br i1 %cmp16, label %if.then18, label %if.end20, !dbg !80

if.then18:                                        ; preds = %lor.lhs.false15, %lor.lhs.false11, %lor.lhs.false8, %if.end
  %5 = load %struct._IO_FILE*, %struct._IO_FILE** @stderr, align 8, !dbg !81
  %call19 = call i32 (%struct._IO_FILE*, i8*, ...) @fprintf(%struct._IO_FILE* %5, i8* getelementptr inbounds ([63 x i8], [63 x i8]* @.str.4, i64 0, i64 0), i8* %call), !dbg !83
  call void @exit(i32 2) #10, !dbg !84
  unreachable, !dbg !84

if.end20:                                         ; preds = %lor.lhs.false15
  br label %return, !dbg !85

return:                                           ; preds = %if.end20, %if.then
  %retval.0 = phi i64 [ 1000000, %if.then ], [ %call4, %if.end20 ], !dbg !52
  ret i64 %retval.0, !dbg !86
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @run_iris_dataset(i64 %repeats) #0 !dbg !87 {
entry:
  %class_counts = alloca [3 x i64], align 16
  call void @llvm.dbg.value(metadata i64 %repeats, metadata !90, metadata !DIExpression()), !dbg !91
  call void @llvm.dbg.value(metadata i64 24, metadata !92, metadata !DIExpression()), !dbg !91
  %mul = mul i64 %repeats, 24, !dbg !94
  call void @llvm.dbg.value(metadata i64 %mul, metadata !95, metadata !DIExpression()), !dbg !91
  call void @llvm.dbg.value(metadata i64 0, metadata !96, metadata !DIExpression()), !dbg !91
  call void @llvm.dbg.declare(metadata [3 x i64]* %class_counts, metadata !97, metadata !DIExpression()), !dbg !101
  %0 = bitcast [3 x i64]* %class_counts to i8*, !dbg !101
  call void @llvm.memset.p0i8.i64(i8* align 16 %0, i8 0, i64 24, i1 false), !dbg !101
  call void @llvm.dbg.value(metadata i32 0, metadata !102, metadata !DIExpression()), !dbg !91
  call void @llvm.dbg.value(metadata i64 0, metadata !103, metadata !DIExpression()), !dbg !105
  br label %for.cond, !dbg !106

for.cond:                                         ; preds = %for.inc14, %entry
  %correct_predictions.0 = phi i64 [ 0, %entry ], [ %correct_predictions.1, %for.inc14 ], !dbg !107
  %checksum.0 = phi i32 [ 0, %entry ], [ %checksum.1, %for.inc14 ], !dbg !108
  %repeat.0 = phi i64 [ 0, %entry ], [ %inc15, %for.inc14 ], !dbg !105
  call void @llvm.dbg.value(metadata i64 %repeat.0, metadata !103, metadata !DIExpression()), !dbg !105
  call void @llvm.dbg.value(metadata i32 %checksum.0, metadata !102, metadata !DIExpression()), !dbg !91
  call void @llvm.dbg.value(metadata i64 %correct_predictions.0, metadata !96, metadata !DIExpression()), !dbg !91
  %cmp = icmp slt i64 %repeat.0, %repeats, !dbg !109
  call void @llvm.pseudoprobe(i64 6266753254776033877, i64 1, i32 0, i64 -1), !dbg !111
  br i1 %cmp, label %for.body, label %for.end16, !dbg !111

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.value(metadata i64 0, metadata !112, metadata !DIExpression()), !dbg !115
  br label %for.cond1, !dbg !116

for.cond1:                                        ; preds = %for.inc, %for.body
  %correct_predictions.1 = phi i64 [ %correct_predictions.0, %for.body ], [ %correct_predictions.2, %for.inc ], !dbg !91
  %checksum.1 = phi i32 [ %checksum.0, %for.body ], [ %add12, %for.inc ], !dbg !91
  %i.0 = phi i64 [ 0, %for.body ], [ %inc13, %for.inc ], !dbg !115
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !112, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %checksum.1, metadata !102, metadata !DIExpression()), !dbg !91
  call void @llvm.dbg.value(metadata i64 %correct_predictions.1, metadata !96, metadata !DIExpression()), !dbg !91
  %cmp2 = icmp ult i64 %i.0, 24, !dbg !117
  call void @llvm.pseudoprobe(i64 6266753254776033877, i64 2, i32 0, i64 -1), !dbg !119
  br i1 %cmp2, label %for.body3, label %for.end, !dbg !119

for.body3:                                        ; preds = %for.cond1
  %add = add i64 %i.0, %repeat.0, !dbg !120
  %rem = urem i64 %add, 24, !dbg !122
  call void @llvm.dbg.value(metadata i64 %rem, metadata !123, metadata !DIExpression()), !dbg !124
  %arrayidx = getelementptr inbounds [24 x %struct.IrisSample], [24 x %struct.IrisSample]* @kIrisDataset, i64 0, i64 %rem, !dbg !125
  call void @llvm.dbg.value(metadata %struct.IrisSample* %arrayidx, metadata !126, metadata !DIExpression()), !dbg !124
  %sepal_length = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 0, !dbg !128
  %1 = load double, double* %sepal_length, align 8, !dbg !128
  %sepal_width = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 1, !dbg !129
  %2 = load double, double* %sepal_width, align 8, !dbg !129
  %petal_length = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 2, !dbg !130
  %3 = load double, double* %petal_length, align 8, !dbg !130
  %petal_width = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 3, !dbg !131
  %4 = load double, double* %petal_width, align 8, !dbg !131
  %call = call i32 @predict_iris(double %1, double %2, double %3, double %4), !dbg !132
  call void @llvm.dbg.value(metadata i32 %call, metadata !133, metadata !DIExpression()), !dbg !124
  %expected_class = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 4, !dbg !134
  %5 = load i32, i32* %expected_class, align 8, !dbg !134
  %cmp4 = icmp eq i32 %call, %5, !dbg !136
  call void @llvm.pseudoprobe(i64 6266753254776033877, i64 3, i32 0, i64 -1), !dbg !137
  br i1 %cmp4, label %if.then, label %if.end, !dbg !137

if.then:                                          ; preds = %for.body3
  %inc = add i64 %correct_predictions.1, 1, !dbg !138
  call void @llvm.dbg.value(metadata i64 %inc, metadata !96, metadata !DIExpression()), !dbg !91
  br label %if.end, !dbg !140

if.end:                                           ; preds = %if.then, %for.body3
  %correct_predictions.2 = phi i64 [ %inc, %if.then ], [ %correct_predictions.1, %for.body3 ], !dbg !91
  call void @llvm.dbg.value(metadata i64 %correct_predictions.2, metadata !96, metadata !DIExpression()), !dbg !91
  %idxprom = sext i32 %call to i64, !dbg !141
  %arrayidx5 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 %idxprom, !dbg !141
  %6 = load i64, i64* %arrayidx5, align 8, !dbg !142
  %inc6 = add i64 %6, 1, !dbg !142
  store i64 %inc6, i64* %arrayidx5, align 8, !dbg !142
  %mul7 = mul i32 %checksum.1, 131, !dbg !143
  %add8 = add nsw i32 %call, 1, !dbg !144
  %add9 = add i32 %mul7, %add8, !dbg !145
  %expected_class10 = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 4, !dbg !146
  %7 = load i32, i32* %expected_class10, align 8, !dbg !146
  %mul11 = mul nsw i32 %7, 17, !dbg !147
  %add12 = add i32 %add9, %mul11, !dbg !148
  call void @llvm.dbg.value(metadata i32 %add12, metadata !102, metadata !DIExpression()), !dbg !91
  br label %for.inc, !dbg !149

for.inc:                                          ; preds = %if.end
  %inc13 = add i64 %i.0, 1, !dbg !150
  call void @llvm.dbg.value(metadata i64 %inc13, metadata !112, metadata !DIExpression()), !dbg !115
  br label %for.cond1, !dbg !151, !llvm.loop !152

for.end:                                          ; preds = %for.cond1
  br label %for.inc14, !dbg !155

for.inc14:                                        ; preds = %for.end
  %inc15 = add nsw i64 %repeat.0, 1, !dbg !156
  call void @llvm.dbg.value(metadata i64 %inc15, metadata !103, metadata !DIExpression()), !dbg !105
  br label %for.cond, !dbg !157, !llvm.loop !158

for.end16:                                        ; preds = %for.cond
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([53 x i8], [53 x i8]* @.str, i64 0, i64 0), i64 24, i64 %repeats, i64 %mul), !dbg !160
  %arrayidx18 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 0, !dbg !161
  %8 = load i64, i64* %arrayidx18, align 16, !dbg !161
  %arrayidx19 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 1, !dbg !162
  %9 = load i64, i64* %arrayidx19, align 8, !dbg !162
  %arrayidx20 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 2, !dbg !163
  %10 = load i64, i64* %arrayidx20, align 16, !dbg !163
  %call21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([54 x i8], [54 x i8]* @.str.1, i64 0, i64 0), i64 %correct_predictions.0, i64 %mul, i64 %8, i64 %9, i64 %10), !dbg !164
  %call22 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.2, i64 0, i64 0), i32 %checksum.0), !dbg !165
  ret i32 %checksum.0, !dbg !166
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @predict_iris(double %sepal_length, double %sepal_width, double %petal_length, double %petal_width) #0 !dbg !167 {
entry:
  call void @llvm.dbg.value(metadata double %sepal_length, metadata !170, metadata !DIExpression()), !dbg !171
  call void @llvm.dbg.value(metadata double %sepal_width, metadata !172, metadata !DIExpression()), !dbg !171
  call void @llvm.dbg.value(metadata double %petal_length, metadata !173, metadata !DIExpression()), !dbg !171
  call void @llvm.dbg.value(metadata double %petal_width, metadata !174, metadata !DIExpression()), !dbg !171
  %cmp = fcmp ole double %petal_length, 2.450000e+00, !dbg !175
  call void @llvm.pseudoprobe(i64 -8925490707519115395, i64 1, i32 0, i64 -1), !dbg !177
  br i1 %cmp, label %if.then, label %if.end, !dbg !177

if.then:                                          ; preds = %entry
  br label %return, !dbg !178

if.end:                                           ; preds = %entry
  %cmp1 = fcmp ole double %petal_width, 1.750000e+00, !dbg !180
  call void @llvm.pseudoprobe(i64 -8925490707519115395, i64 2, i32 0, i64 -1), !dbg !182
  br i1 %cmp1, label %if.then2, label %if.end9, !dbg !182

if.then2:                                         ; preds = %if.end
  %cmp3 = fcmp ole double %petal_length, 4.950000e+00, !dbg !183
  call void @llvm.pseudoprobe(i64 -8925490707519115395, i64 3, i32 0, i64 -1), !dbg !186
  br i1 %cmp3, label %if.then4, label %if.end8, !dbg !186

if.then4:                                         ; preds = %if.then2
  %cmp5 = fcmp ole double %petal_width, 1.650000e+00, !dbg !187
  call void @llvm.pseudoprobe(i64 -8925490707519115395, i64 4, i32 0, i64 -1), !dbg !190
  br i1 %cmp5, label %if.then6, label %if.end7, !dbg !190

if.then6:                                         ; preds = %if.then4
  br label %return, !dbg !191

if.end7:                                          ; preds = %if.then4
  br label %return, !dbg !193

if.end8:                                          ; preds = %if.then2
  br label %return, !dbg !194

if.end9:                                          ; preds = %if.end
  br label %return, !dbg !195

return:                                           ; preds = %if.end9, %if.end8, %if.end7, %if.then6, %if.then
  %retval.0 = phi i32 [ 0, %if.then ], [ 1, %if.then6 ], [ 2, %if.end7 ], [ 2, %if.end8 ], [ 2, %if.end9 ], !dbg !171
  ret i32 %retval.0, !dbg !196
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

; Function Attrs: inaccessiblememonly nounwind willreturn
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #7

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { argmemonly nofree nounwind willreturn writeonly }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind readnone willreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { inaccessiblememonly nounwind willreturn }
attributes #8 = { nounwind }
attributes #9 = { nounwind readnone willreturn }
attributes #10 = { noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.ident = !{!28}
!llvm.module.flags = !{!29, !30, !31, !32, !33}
!llvm.pseudo_probe_desc = !{!34, !35, !36}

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
!34 = !{i64 -3310151334762992681, i64 242990077545, !"parse_repeat_count"}
!35 = !{i64 6266753254776033877, i64 226081677628, !"run_iris_dataset"}
!36 = !{i64 -8925490707519115395, i64 225247822730, !"predict_iris"}
!37 = distinct !DISubprogram(name: "main", scope: !13, file: !13, line: 120, type: !38, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!38 = !DISubroutineType(types: !39)
!39 = !{!25}
!40 = !DILocation(line: 121, column: 28, scope: !37)
!41 = !DILocation(line: 121, column: 11, scope: !37)
!42 = !DILocation(line: 122, column: 5, scope: !37)
!43 = distinct !DISubprogram(name: "parse_repeat_count", scope: !13, file: !13, line: 65, type: !44, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!44 = !DISubroutineType(types: !45)
!45 = !{!46}
!46 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!47 = !DILocation(line: 66, column: 29, scope: !43)
!48 = !DILocalVariable(name: "env_value", scope: !43, file: !13, line: 66, type: !49)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 64)
!50 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !51)
!51 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!52 = !DILocation(line: 0, scope: !43)
!53 = !DILocalVariable(name: "end", scope: !43, file: !13, line: 67, type: !54)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!55 = !DILocation(line: 67, column: 11, scope: !43)
!56 = !DILocalVariable(name: "repeats", scope: !43, file: !13, line: 68, type: !46)
!57 = !DILocation(line: 70, column: 19, scope: !58)
!58 = distinct !DILexicalBlock(scope: !43, file: !13, line: 70, column: 9)
!59 = !DILocation(line: 70, column: 27, scope: !58)
!60 = !DILocation(line: 70, column: 30, scope: !58)
!61 = !DILocation(line: 70, column: 41, scope: !58)
!62 = !DILocation(line: 70, column: 9, scope: !43)
!63 = !DILocation(line: 71, column: 9, scope: !64)
!64 = distinct !DILexicalBlock(scope: !58, file: !13, line: 70, column: 50)
!65 = !DILocation(line: 74, column: 5, scope: !43)
!66 = !DILocation(line: 74, column: 11, scope: !43)
!67 = !DILocation(line: 75, column: 15, scope: !43)
!68 = !DILocation(line: 76, column: 9, scope: !69)
!69 = distinct !DILexicalBlock(scope: !43, file: !13, line: 76, column: 9)
!70 = !DILocation(line: 76, column: 15, scope: !69)
!71 = !DILocation(line: 76, column: 20, scope: !69)
!72 = !DILocation(line: 76, column: 23, scope: !69)
!73 = !DILocation(line: 76, column: 27, scope: !69)
!74 = !DILocation(line: 76, column: 40, scope: !69)
!75 = !DILocation(line: 76, column: 44, scope: !69)
!76 = !DILocation(line: 76, column: 43, scope: !69)
!77 = !DILocation(line: 76, column: 48, scope: !69)
!78 = !DILocation(line: 76, column: 56, scope: !69)
!79 = !DILocation(line: 76, column: 67, scope: !69)
!80 = !DILocation(line: 76, column: 9, scope: !43)
!81 = !DILocation(line: 77, column: 17, scope: !82)
!82 = distinct !DILexicalBlock(scope: !69, file: !13, line: 76, column: 73)
!83 = !DILocation(line: 77, column: 9, scope: !82)
!84 = !DILocation(line: 80, column: 9, scope: !82)
!85 = !DILocation(line: 83, column: 5, scope: !43)
!86 = !DILocation(line: 84, column: 1, scope: !43)
!87 = distinct !DISubprogram(name: "run_iris_dataset", scope: !13, file: !13, line: 86, type: !88, scopeLine: 86, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!88 = !DISubroutineType(types: !89)
!89 = !{!10, !46}
!90 = !DILocalVariable(name: "repeats", arg: 1, scope: !87, file: !13, line: 86, type: !46)
!91 = !DILocation(line: 0, scope: !87)
!92 = !DILocalVariable(name: "sample_count", scope: !87, file: !13, line: 87, type: !93)
!93 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!94 = !DILocation(line: 89, column: 37, scope: !87)
!95 = !DILocalVariable(name: "total_predictions", scope: !87, file: !13, line: 88, type: !6)
!96 = !DILocalVariable(name: "correct_predictions", scope: !87, file: !13, line: 90, type: !6)
!97 = !DILocalVariable(name: "class_counts", scope: !87, file: !13, line: 91, type: !98)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 192, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 3)
!101 = !DILocation(line: 91, column: 24, scope: !87)
!102 = !DILocalVariable(name: "checksum", scope: !87, file: !13, line: 92, type: !10)
!103 = !DILocalVariable(name: "repeat", scope: !104, file: !13, line: 94, type: !46)
!104 = distinct !DILexicalBlock(scope: !87, file: !13, line: 94, column: 5)
!105 = !DILocation(line: 0, scope: !104)
!106 = !DILocation(line: 94, column: 10, scope: !104)
!107 = !DILocation(line: 90, column: 24, scope: !87)
!108 = !DILocation(line: 92, column: 18, scope: !87)
!109 = !DILocation(line: 94, column: 34, scope: !110)
!110 = distinct !DILexicalBlock(scope: !104, file: !13, line: 94, column: 5)
!111 = !DILocation(line: 94, column: 5, scope: !104)
!112 = !DILocalVariable(name: "i", scope: !113, file: !13, line: 95, type: !7)
!113 = distinct !DILexicalBlock(scope: !114, file: !13, line: 95, column: 9)
!114 = distinct !DILexicalBlock(scope: !110, file: !13, line: 94, column: 55)
!115 = !DILocation(line: 0, scope: !113)
!116 = !DILocation(line: 95, column: 14, scope: !113)
!117 = !DILocation(line: 95, column: 30, scope: !118)
!118 = distinct !DILexicalBlock(scope: !113, file: !13, line: 95, column: 9)
!119 = !DILocation(line: 95, column: 9, scope: !113)
!120 = !DILocation(line: 96, column: 38, scope: !121)
!121 = distinct !DILexicalBlock(scope: !118, file: !13, line: 95, column: 51)
!122 = !DILocation(line: 96, column: 56, scope: !121)
!123 = !DILocalVariable(name: "sample_index", scope: !121, file: !13, line: 96, type: !7)
!124 = !DILocation(line: 0, scope: !121)
!125 = !DILocation(line: 97, column: 41, scope: !121)
!126 = !DILocalVariable(name: "sample", scope: !121, file: !13, line: 97, type: !127)
!127 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!128 = !DILocation(line: 98, column: 50, scope: !121)
!129 = !DILocation(line: 98, column: 72, scope: !121)
!130 = !DILocation(line: 99, column: 50, scope: !121)
!131 = !DILocation(line: 99, column: 72, scope: !121)
!132 = !DILocation(line: 98, column: 29, scope: !121)
!133 = !DILocalVariable(name: "predicted", scope: !121, file: !13, line: 98, type: !25)
!134 = !DILocation(line: 101, column: 38, scope: !135)
!135 = distinct !DILexicalBlock(scope: !121, file: !13, line: 101, column: 17)
!136 = !DILocation(line: 101, column: 27, scope: !135)
!137 = !DILocation(line: 101, column: 17, scope: !121)
!138 = !DILocation(line: 102, column: 17, scope: !139)
!139 = distinct !DILexicalBlock(scope: !135, file: !13, line: 101, column: 54)
!140 = !DILocation(line: 103, column: 13, scope: !139)
!141 = !DILocation(line: 104, column: 15, scope: !121)
!142 = !DILocation(line: 104, column: 13, scope: !121)
!143 = !DILocation(line: 105, column: 34, scope: !121)
!144 = !DILocation(line: 105, column: 69, scope: !121)
!145 = !DILocation(line: 105, column: 42, scope: !121)
!146 = !DILocation(line: 106, column: 47, scope: !121)
!147 = !DILocation(line: 106, column: 62, scope: !121)
!148 = !DILocation(line: 105, column: 74, scope: !121)
!149 = !DILocation(line: 107, column: 9, scope: !121)
!150 = !DILocation(line: 95, column: 46, scope: !118)
!151 = !DILocation(line: 95, column: 9, scope: !118)
!152 = distinct !{!152, !119, !153, !154}
!153 = !DILocation(line: 107, column: 9, scope: !113)
!154 = !{!"llvm.loop.mustprogress"}
!155 = !DILocation(line: 108, column: 5, scope: !114)
!156 = !DILocation(line: 94, column: 45, scope: !110)
!157 = !DILocation(line: 94, column: 5, scope: !110)
!158 = distinct !{!158, !111, !159, !154}
!159 = !DILocation(line: 108, column: 5, scope: !104)
!160 = !DILocation(line: 110, column: 5, scope: !87)
!161 = !DILocation(line: 114, column: 12, scope: !87)
!162 = !DILocation(line: 114, column: 29, scope: !87)
!163 = !DILocation(line: 114, column: 46, scope: !87)
!164 = !DILocation(line: 112, column: 5, scope: !87)
!165 = !DILocation(line: 115, column: 5, scope: !87)
!166 = !DILocation(line: 117, column: 5, scope: !87)
!167 = distinct !DISubprogram(name: "predict_iris", scope: !13, file: !13, line: 43, type: !168, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!168 = !DISubroutineType(types: !169)
!169 = !{!25, !20, !20, !20, !20}
!170 = !DILocalVariable(name: "sepal_length", arg: 1, scope: !167, file: !13, line: 43, type: !20)
!171 = !DILocation(line: 0, scope: !167)
!172 = !DILocalVariable(name: "sepal_width", arg: 2, scope: !167, file: !13, line: 43, type: !20)
!173 = !DILocalVariable(name: "petal_length", arg: 3, scope: !167, file: !13, line: 44, type: !20)
!174 = !DILocalVariable(name: "petal_width", arg: 4, scope: !167, file: !13, line: 44, type: !20)
!175 = !DILocation(line: 48, column: 22, scope: !176)
!176 = distinct !DILexicalBlock(scope: !167, file: !13, line: 48, column: 9)
!177 = !DILocation(line: 48, column: 9, scope: !167)
!178 = !DILocation(line: 49, column: 9, scope: !179)
!179 = distinct !DILexicalBlock(scope: !176, file: !13, line: 48, column: 31)
!180 = !DILocation(line: 52, column: 21, scope: !181)
!181 = distinct !DILexicalBlock(scope: !167, file: !13, line: 52, column: 9)
!182 = !DILocation(line: 52, column: 9, scope: !167)
!183 = !DILocation(line: 53, column: 26, scope: !184)
!184 = distinct !DILexicalBlock(scope: !185, file: !13, line: 53, column: 13)
!185 = distinct !DILexicalBlock(scope: !181, file: !13, line: 52, column: 30)
!186 = !DILocation(line: 53, column: 13, scope: !185)
!187 = !DILocation(line: 54, column: 29, scope: !188)
!188 = distinct !DILexicalBlock(scope: !189, file: !13, line: 54, column: 17)
!189 = distinct !DILexicalBlock(scope: !184, file: !13, line: 53, column: 35)
!190 = !DILocation(line: 54, column: 17, scope: !189)
!191 = !DILocation(line: 55, column: 17, scope: !192)
!192 = distinct !DILexicalBlock(scope: !188, file: !13, line: 54, column: 38)
!193 = !DILocation(line: 57, column: 13, scope: !189)
!194 = !DILocation(line: 59, column: 9, scope: !185)
!195 = !DILocation(line: 62, column: 5, scope: !167)
!196 = !DILocation(line: 63, column: 1, scope: !167)
