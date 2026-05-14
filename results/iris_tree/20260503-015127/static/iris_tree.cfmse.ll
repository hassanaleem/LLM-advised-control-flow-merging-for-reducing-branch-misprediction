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
define dso_local i32 @main() #0 !dbg !35 {
entry:
  %call = call i64 @parse_repeat_count(), !dbg !38
  %call1 = call i32 @run_iris_dataset(i64 %call), !dbg !39
  ret i32 0, !dbg !40
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @parse_repeat_count() #0 !dbg !41 {
entry:
  %end = alloca i8*, align 8
  %call = call i8* @getenv(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.3, i64 0, i64 0)) #8, !dbg !45
  call void @llvm.dbg.value(metadata i8* %call, metadata !46, metadata !DIExpression()), !dbg !50
  call void @llvm.dbg.declare(metadata i8** %end, metadata !51, metadata !DIExpression()), !dbg !53
  store i8* null, i8** %end, align 8, !dbg !53
  call void @llvm.dbg.value(metadata i64 1000000, metadata !54, metadata !DIExpression()), !dbg !50
  %cmp = icmp eq i8* %call, null, !dbg !55
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !57

lor.lhs.false:                                    ; preds = %entry
  %0 = load i8, i8* %call, align 1, !dbg !58
  %conv = sext i8 %0 to i32, !dbg !58
  %cmp1 = icmp eq i32 %conv, 0, !dbg !59
  br i1 %cmp1, label %if.then, label %if.end, !dbg !60

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return, !dbg !61

if.end:                                           ; preds = %lor.lhs.false
  %call3 = call i32* @__errno_location() #9, !dbg !63
  store i32 0, i32* %call3, align 4, !dbg !64
  %call4 = call i64 @strtol(i8* %call, i8** %end, i32 10) #8, !dbg !65
  call void @llvm.dbg.value(metadata i64 %call4, metadata !54, metadata !DIExpression()), !dbg !50
  %call5 = call i32* @__errno_location() #9, !dbg !66
  %1 = load i32, i32* %call5, align 4, !dbg !66
  %cmp6 = icmp ne i32 %1, 0, !dbg !68
  br i1 %cmp6, label %if.then18, label %lor.lhs.false8, !dbg !69

lor.lhs.false8:                                   ; preds = %if.end
  %2 = load i8*, i8** %end, align 8, !dbg !70
  %cmp9 = icmp eq i8* %2, %call, !dbg !71
  br i1 %cmp9, label %if.then18, label %lor.lhs.false11, !dbg !72

lor.lhs.false11:                                  ; preds = %lor.lhs.false8
  %3 = load i8*, i8** %end, align 8, !dbg !73
  %4 = load i8, i8* %3, align 1, !dbg !74
  %conv12 = sext i8 %4 to i32, !dbg !74
  %cmp13 = icmp ne i32 %conv12, 0, !dbg !75
  br i1 %cmp13, label %if.then18, label %lor.lhs.false15, !dbg !76

lor.lhs.false15:                                  ; preds = %lor.lhs.false11
  %cmp16 = icmp sle i64 %call4, 0, !dbg !77
  br i1 %cmp16, label %if.then18, label %if.end20, !dbg !78

if.then18:                                        ; preds = %lor.lhs.false15, %lor.lhs.false11, %lor.lhs.false8, %if.end
  %5 = load %struct._IO_FILE*, %struct._IO_FILE** @stderr, align 8, !dbg !79
  %call19 = call i32 (%struct._IO_FILE*, i8*, ...) @fprintf(%struct._IO_FILE* %5, i8* getelementptr inbounds ([63 x i8], [63 x i8]* @.str.4, i64 0, i64 0), i8* %call), !dbg !81
  call void @exit(i32 2) #10, !dbg !82
  unreachable, !dbg !82

if.end20:                                         ; preds = %lor.lhs.false15
  br label %return, !dbg !83

return:                                           ; preds = %if.end20, %if.then
  %retval.0 = phi i64 [ 1000000, %if.then ], [ %call4, %if.end20 ], !dbg !50
  ret i64 %retval.0, !dbg !84
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @run_iris_dataset(i64 %repeats) #0 !dbg !85 {
entry:
  %class_counts = alloca [3 x i64], align 16
  call void @llvm.dbg.value(metadata i64 %repeats, metadata !88, metadata !DIExpression()), !dbg !89
  call void @llvm.dbg.value(metadata i64 24, metadata !90, metadata !DIExpression()), !dbg !89
  %mul = mul i64 %repeats, 24, !dbg !92
  call void @llvm.dbg.value(metadata i64 %mul, metadata !93, metadata !DIExpression()), !dbg !89
  call void @llvm.dbg.value(metadata i64 0, metadata !94, metadata !DIExpression()), !dbg !89
  call void @llvm.dbg.declare(metadata [3 x i64]* %class_counts, metadata !95, metadata !DIExpression()), !dbg !99
  %0 = bitcast [3 x i64]* %class_counts to i8*, !dbg !99
  call void @llvm.memset.p0i8.i64(i8* align 16 %0, i8 0, i64 24, i1 false), !dbg !99
  call void @llvm.dbg.value(metadata i32 0, metadata !100, metadata !DIExpression()), !dbg !89
  call void @llvm.dbg.value(metadata i64 0, metadata !101, metadata !DIExpression()), !dbg !103
  br label %for.cond, !dbg !104

for.cond:                                         ; preds = %for.inc14, %entry
  %correct_predictions.0 = phi i64 [ 0, %entry ], [ %correct_predictions.1, %for.inc14 ], !dbg !105
  %checksum.0 = phi i32 [ 0, %entry ], [ %checksum.1, %for.inc14 ], !dbg !106
  %repeat.0 = phi i64 [ 0, %entry ], [ %inc15, %for.inc14 ], !dbg !103
  call void @llvm.dbg.value(metadata i64 %repeat.0, metadata !101, metadata !DIExpression()), !dbg !103
  call void @llvm.dbg.value(metadata i32 %checksum.0, metadata !100, metadata !DIExpression()), !dbg !89
  call void @llvm.dbg.value(metadata i64 %correct_predictions.0, metadata !94, metadata !DIExpression()), !dbg !89
  %cmp = icmp slt i64 %repeat.0, %repeats, !dbg !107
  br i1 %cmp, label %for.body, label %for.end16, !dbg !109

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.value(metadata i64 0, metadata !110, metadata !DIExpression()), !dbg !113
  br label %for.cond1, !dbg !114

for.cond1:                                        ; preds = %for.inc, %for.body
  %correct_predictions.1 = phi i64 [ %correct_predictions.0, %for.body ], [ %correct_predictions.2, %for.inc ], !dbg !89
  %checksum.1 = phi i32 [ %checksum.0, %for.body ], [ %add12, %for.inc ], !dbg !89
  %i.0 = phi i64 [ 0, %for.body ], [ %inc13, %for.inc ], !dbg !113
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !110, metadata !DIExpression()), !dbg !113
  call void @llvm.dbg.value(metadata i32 %checksum.1, metadata !100, metadata !DIExpression()), !dbg !89
  call void @llvm.dbg.value(metadata i64 %correct_predictions.1, metadata !94, metadata !DIExpression()), !dbg !89
  %cmp2 = icmp ult i64 %i.0, 24, !dbg !115
  br i1 %cmp2, label %for.body3, label %for.end, !dbg !117

for.body3:                                        ; preds = %for.cond1
  %add = add i64 %i.0, %repeat.0, !dbg !118
  %rem = urem i64 %add, 24, !dbg !120
  call void @llvm.dbg.value(metadata i64 %rem, metadata !121, metadata !DIExpression()), !dbg !122
  %arrayidx = getelementptr inbounds [24 x %struct.IrisSample], [24 x %struct.IrisSample]* @kIrisDataset, i64 0, i64 %rem, !dbg !123
  call void @llvm.dbg.value(metadata %struct.IrisSample* %arrayidx, metadata !124, metadata !DIExpression()), !dbg !122
  %sepal_length = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 0, !dbg !126
  %1 = load double, double* %sepal_length, align 8, !dbg !126
  %sepal_width = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 1, !dbg !127
  %2 = load double, double* %sepal_width, align 8, !dbg !127
  %petal_length = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 2, !dbg !128
  %3 = load double, double* %petal_length, align 8, !dbg !128
  %petal_width = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 3, !dbg !129
  %4 = load double, double* %petal_width, align 8, !dbg !129
  %call = call i32 @predict_iris(double %1, double %2, double %3, double %4), !dbg !130
  call void @llvm.dbg.value(metadata i32 %call, metadata !131, metadata !DIExpression()), !dbg !122
  %expected_class = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 4, !dbg !132
  %5 = load i32, i32* %expected_class, align 8, !dbg !132
  %cmp4 = icmp eq i32 %call, %5, !dbg !134
  br i1 %cmp4, label %if.then, label %if.end, !dbg !135

if.then:                                          ; preds = %for.body3
  %inc = add i64 %correct_predictions.1, 1, !dbg !136
  call void @llvm.dbg.value(metadata i64 %inc, metadata !94, metadata !DIExpression()), !dbg !89
  br label %if.end, !dbg !138

if.end:                                           ; preds = %if.then, %for.body3
  %correct_predictions.2 = phi i64 [ %inc, %if.then ], [ %correct_predictions.1, %for.body3 ], !dbg !89
  call void @llvm.dbg.value(metadata i64 %correct_predictions.2, metadata !94, metadata !DIExpression()), !dbg !89
  %idxprom = sext i32 %call to i64, !dbg !139
  %arrayidx5 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 %idxprom, !dbg !139
  %6 = load i64, i64* %arrayidx5, align 8, !dbg !140
  %inc6 = add i64 %6, 1, !dbg !140
  store i64 %inc6, i64* %arrayidx5, align 8, !dbg !140
  %mul7 = mul i32 %checksum.1, 131, !dbg !141
  %add8 = add nsw i32 %call, 1, !dbg !142
  %add9 = add i32 %mul7, %add8, !dbg !143
  %expected_class10 = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %arrayidx, i32 0, i32 4, !dbg !144
  %7 = load i32, i32* %expected_class10, align 8, !dbg !144
  %mul11 = mul nsw i32 %7, 17, !dbg !145
  %add12 = add i32 %add9, %mul11, !dbg !146
  call void @llvm.dbg.value(metadata i32 %add12, metadata !100, metadata !DIExpression()), !dbg !89
  br label %for.inc, !dbg !147

for.inc:                                          ; preds = %if.end
  %inc13 = add i64 %i.0, 1, !dbg !148
  call void @llvm.dbg.value(metadata i64 %inc13, metadata !110, metadata !DIExpression()), !dbg !113
  br label %for.cond1, !dbg !149, !llvm.loop !150

for.end:                                          ; preds = %for.cond1
  br label %for.inc14, !dbg !153

for.inc14:                                        ; preds = %for.end
  %inc15 = add nsw i64 %repeat.0, 1, !dbg !154
  call void @llvm.dbg.value(metadata i64 %inc15, metadata !101, metadata !DIExpression()), !dbg !103
  br label %for.cond, !dbg !155, !llvm.loop !156

for.end16:                                        ; preds = %for.cond
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([53 x i8], [53 x i8]* @.str, i64 0, i64 0), i64 24, i64 %repeats, i64 %mul), !dbg !158
  %arrayidx18 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 0, !dbg !159
  %8 = load i64, i64* %arrayidx18, align 16, !dbg !159
  %arrayidx19 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 1, !dbg !160
  %9 = load i64, i64* %arrayidx19, align 8, !dbg !160
  %arrayidx20 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 2, !dbg !161
  %10 = load i64, i64* %arrayidx20, align 16, !dbg !161
  %call21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([54 x i8], [54 x i8]* @.str.1, i64 0, i64 0), i64 %correct_predictions.0, i64 %mul, i64 %8, i64 %9, i64 %10), !dbg !162
  %call22 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.2, i64 0, i64 0), i32 %checksum.0), !dbg !163
  ret i32 %checksum.0, !dbg !164
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @predict_iris(double %sepal_length, double %sepal_width, double %petal_length, double %petal_width) #0 !dbg !165 {
entry:
  call void @llvm.dbg.value(metadata double %sepal_length, metadata !168, metadata !DIExpression()), !dbg !169
  call void @llvm.dbg.value(metadata double %sepal_width, metadata !170, metadata !DIExpression()), !dbg !169
  call void @llvm.dbg.value(metadata double %petal_length, metadata !171, metadata !DIExpression()), !dbg !169
  call void @llvm.dbg.value(metadata double %petal_width, metadata !172, metadata !DIExpression()), !dbg !169
  %cmp = fcmp ole double %petal_length, 2.450000e+00, !dbg !173
  br i1 %cmp, label %if.then, label %if.end, !dbg !175

if.then:                                          ; preds = %entry
  br label %return, !dbg !176

if.end:                                           ; preds = %entry
  %cmp1 = fcmp ole double %petal_width, 1.750000e+00, !dbg !178
  br i1 %cmp1, label %if.then2, label %if.end9, !dbg !180

if.then2:                                         ; preds = %if.end
  %cmp3 = fcmp ole double %petal_length, 4.950000e+00, !dbg !181
  br i1 %cmp3, label %if.then4, label %if.end8, !dbg !184

if.then4:                                         ; preds = %if.then2
  %cmp5 = fcmp ole double %petal_width, 1.650000e+00, !dbg !185
  call void @llvm.pseudoprobe(i64 -8925490707519115395, i64 1, i32 0, i64 -1), !dbg !188
  br i1 %cmp5, label %if.then6, label %if.end7, !dbg !188

if.then6:                                         ; preds = %if.then4
  br label %return, !dbg !189

if.end7:                                          ; preds = %if.then4
  br label %return, !dbg !191

if.end8:                                          ; preds = %if.then2
  br label %return, !dbg !192

if.end9:                                          ; preds = %if.end
  br label %return, !dbg !193

return:                                           ; preds = %if.end9, %if.end8, %if.end7, %if.then6, %if.then
  %retval.0 = phi i32 [ 0, %if.then ], [ 1, %if.then6 ], [ 2, %if.end7 ], [ 2, %if.end8 ], [ 2, %if.end9 ], !dbg !169
  ret i32 %retval.0, !dbg !194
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
!llvm.pseudo_probe_desc = !{!34}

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
!34 = !{i64 -8925490707519115395, i64 225247822730, !"predict_iris"}
!35 = distinct !DISubprogram(name: "main", scope: !13, file: !13, line: 120, type: !36, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!36 = !DISubroutineType(types: !37)
!37 = !{!25}
!38 = !DILocation(line: 121, column: 28, scope: !35)
!39 = !DILocation(line: 121, column: 11, scope: !35)
!40 = !DILocation(line: 122, column: 5, scope: !35)
!41 = distinct !DISubprogram(name: "parse_repeat_count", scope: !13, file: !13, line: 65, type: !42, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!42 = !DISubroutineType(types: !43)
!43 = !{!44}
!44 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!45 = !DILocation(line: 66, column: 29, scope: !41)
!46 = !DILocalVariable(name: "env_value", scope: !41, file: !13, line: 66, type: !47)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 64)
!48 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !49)
!49 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!50 = !DILocation(line: 0, scope: !41)
!51 = !DILocalVariable(name: "end", scope: !41, file: !13, line: 67, type: !52)
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 64)
!53 = !DILocation(line: 67, column: 11, scope: !41)
!54 = !DILocalVariable(name: "repeats", scope: !41, file: !13, line: 68, type: !44)
!55 = !DILocation(line: 70, column: 19, scope: !56)
!56 = distinct !DILexicalBlock(scope: !41, file: !13, line: 70, column: 9)
!57 = !DILocation(line: 70, column: 27, scope: !56)
!58 = !DILocation(line: 70, column: 30, scope: !56)
!59 = !DILocation(line: 70, column: 41, scope: !56)
!60 = !DILocation(line: 70, column: 9, scope: !41)
!61 = !DILocation(line: 71, column: 9, scope: !62)
!62 = distinct !DILexicalBlock(scope: !56, file: !13, line: 70, column: 50)
!63 = !DILocation(line: 74, column: 5, scope: !41)
!64 = !DILocation(line: 74, column: 11, scope: !41)
!65 = !DILocation(line: 75, column: 15, scope: !41)
!66 = !DILocation(line: 76, column: 9, scope: !67)
!67 = distinct !DILexicalBlock(scope: !41, file: !13, line: 76, column: 9)
!68 = !DILocation(line: 76, column: 15, scope: !67)
!69 = !DILocation(line: 76, column: 20, scope: !67)
!70 = !DILocation(line: 76, column: 23, scope: !67)
!71 = !DILocation(line: 76, column: 27, scope: !67)
!72 = !DILocation(line: 76, column: 40, scope: !67)
!73 = !DILocation(line: 76, column: 44, scope: !67)
!74 = !DILocation(line: 76, column: 43, scope: !67)
!75 = !DILocation(line: 76, column: 48, scope: !67)
!76 = !DILocation(line: 76, column: 56, scope: !67)
!77 = !DILocation(line: 76, column: 67, scope: !67)
!78 = !DILocation(line: 76, column: 9, scope: !41)
!79 = !DILocation(line: 77, column: 17, scope: !80)
!80 = distinct !DILexicalBlock(scope: !67, file: !13, line: 76, column: 73)
!81 = !DILocation(line: 77, column: 9, scope: !80)
!82 = !DILocation(line: 80, column: 9, scope: !80)
!83 = !DILocation(line: 83, column: 5, scope: !41)
!84 = !DILocation(line: 84, column: 1, scope: !41)
!85 = distinct !DISubprogram(name: "run_iris_dataset", scope: !13, file: !13, line: 86, type: !86, scopeLine: 86, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!86 = !DISubroutineType(types: !87)
!87 = !{!10, !44}
!88 = !DILocalVariable(name: "repeats", arg: 1, scope: !85, file: !13, line: 86, type: !44)
!89 = !DILocation(line: 0, scope: !85)
!90 = !DILocalVariable(name: "sample_count", scope: !85, file: !13, line: 87, type: !91)
!91 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!92 = !DILocation(line: 89, column: 37, scope: !85)
!93 = !DILocalVariable(name: "total_predictions", scope: !85, file: !13, line: 88, type: !6)
!94 = !DILocalVariable(name: "correct_predictions", scope: !85, file: !13, line: 90, type: !6)
!95 = !DILocalVariable(name: "class_counts", scope: !85, file: !13, line: 91, type: !96)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 192, elements: !97)
!97 = !{!98}
!98 = !DISubrange(count: 3)
!99 = !DILocation(line: 91, column: 24, scope: !85)
!100 = !DILocalVariable(name: "checksum", scope: !85, file: !13, line: 92, type: !10)
!101 = !DILocalVariable(name: "repeat", scope: !102, file: !13, line: 94, type: !44)
!102 = distinct !DILexicalBlock(scope: !85, file: !13, line: 94, column: 5)
!103 = !DILocation(line: 0, scope: !102)
!104 = !DILocation(line: 94, column: 10, scope: !102)
!105 = !DILocation(line: 90, column: 24, scope: !85)
!106 = !DILocation(line: 92, column: 18, scope: !85)
!107 = !DILocation(line: 94, column: 34, scope: !108)
!108 = distinct !DILexicalBlock(scope: !102, file: !13, line: 94, column: 5)
!109 = !DILocation(line: 94, column: 5, scope: !102)
!110 = !DILocalVariable(name: "i", scope: !111, file: !13, line: 95, type: !7)
!111 = distinct !DILexicalBlock(scope: !112, file: !13, line: 95, column: 9)
!112 = distinct !DILexicalBlock(scope: !108, file: !13, line: 94, column: 55)
!113 = !DILocation(line: 0, scope: !111)
!114 = !DILocation(line: 95, column: 14, scope: !111)
!115 = !DILocation(line: 95, column: 30, scope: !116)
!116 = distinct !DILexicalBlock(scope: !111, file: !13, line: 95, column: 9)
!117 = !DILocation(line: 95, column: 9, scope: !111)
!118 = !DILocation(line: 96, column: 38, scope: !119)
!119 = distinct !DILexicalBlock(scope: !116, file: !13, line: 95, column: 51)
!120 = !DILocation(line: 96, column: 56, scope: !119)
!121 = !DILocalVariable(name: "sample_index", scope: !119, file: !13, line: 96, type: !7)
!122 = !DILocation(line: 0, scope: !119)
!123 = !DILocation(line: 97, column: 41, scope: !119)
!124 = !DILocalVariable(name: "sample", scope: !119, file: !13, line: 97, type: !125)
!125 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!126 = !DILocation(line: 98, column: 50, scope: !119)
!127 = !DILocation(line: 98, column: 72, scope: !119)
!128 = !DILocation(line: 99, column: 50, scope: !119)
!129 = !DILocation(line: 99, column: 72, scope: !119)
!130 = !DILocation(line: 98, column: 29, scope: !119)
!131 = !DILocalVariable(name: "predicted", scope: !119, file: !13, line: 98, type: !25)
!132 = !DILocation(line: 101, column: 38, scope: !133)
!133 = distinct !DILexicalBlock(scope: !119, file: !13, line: 101, column: 17)
!134 = !DILocation(line: 101, column: 27, scope: !133)
!135 = !DILocation(line: 101, column: 17, scope: !119)
!136 = !DILocation(line: 102, column: 17, scope: !137)
!137 = distinct !DILexicalBlock(scope: !133, file: !13, line: 101, column: 54)
!138 = !DILocation(line: 103, column: 13, scope: !137)
!139 = !DILocation(line: 104, column: 15, scope: !119)
!140 = !DILocation(line: 104, column: 13, scope: !119)
!141 = !DILocation(line: 105, column: 34, scope: !119)
!142 = !DILocation(line: 105, column: 69, scope: !119)
!143 = !DILocation(line: 105, column: 42, scope: !119)
!144 = !DILocation(line: 106, column: 47, scope: !119)
!145 = !DILocation(line: 106, column: 62, scope: !119)
!146 = !DILocation(line: 105, column: 74, scope: !119)
!147 = !DILocation(line: 107, column: 9, scope: !119)
!148 = !DILocation(line: 95, column: 46, scope: !116)
!149 = !DILocation(line: 95, column: 9, scope: !116)
!150 = distinct !{!150, !117, !151, !152}
!151 = !DILocation(line: 107, column: 9, scope: !111)
!152 = !{!"llvm.loop.mustprogress"}
!153 = !DILocation(line: 108, column: 5, scope: !112)
!154 = !DILocation(line: 94, column: 45, scope: !108)
!155 = !DILocation(line: 94, column: 5, scope: !108)
!156 = distinct !{!156, !109, !157, !152}
!157 = !DILocation(line: 108, column: 5, scope: !102)
!158 = !DILocation(line: 110, column: 5, scope: !85)
!159 = !DILocation(line: 114, column: 12, scope: !85)
!160 = !DILocation(line: 114, column: 29, scope: !85)
!161 = !DILocation(line: 114, column: 46, scope: !85)
!162 = !DILocation(line: 112, column: 5, scope: !85)
!163 = !DILocation(line: 115, column: 5, scope: !85)
!164 = !DILocation(line: 117, column: 5, scope: !85)
!165 = distinct !DISubprogram(name: "predict_iris", scope: !13, file: !13, line: 43, type: !166, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!166 = !DISubroutineType(types: !167)
!167 = !{!25, !20, !20, !20, !20}
!168 = !DILocalVariable(name: "sepal_length", arg: 1, scope: !165, file: !13, line: 43, type: !20)
!169 = !DILocation(line: 0, scope: !165)
!170 = !DILocalVariable(name: "sepal_width", arg: 2, scope: !165, file: !13, line: 43, type: !20)
!171 = !DILocalVariable(name: "petal_length", arg: 3, scope: !165, file: !13, line: 44, type: !20)
!172 = !DILocalVariable(name: "petal_width", arg: 4, scope: !165, file: !13, line: 44, type: !20)
!173 = !DILocation(line: 48, column: 22, scope: !174)
!174 = distinct !DILexicalBlock(scope: !165, file: !13, line: 48, column: 9)
!175 = !DILocation(line: 48, column: 9, scope: !165)
!176 = !DILocation(line: 49, column: 9, scope: !177)
!177 = distinct !DILexicalBlock(scope: !174, file: !13, line: 48, column: 31)
!178 = !DILocation(line: 52, column: 21, scope: !179)
!179 = distinct !DILexicalBlock(scope: !165, file: !13, line: 52, column: 9)
!180 = !DILocation(line: 52, column: 9, scope: !165)
!181 = !DILocation(line: 53, column: 26, scope: !182)
!182 = distinct !DILexicalBlock(scope: !183, file: !13, line: 53, column: 13)
!183 = distinct !DILexicalBlock(scope: !179, file: !13, line: 52, column: 30)
!184 = !DILocation(line: 53, column: 13, scope: !183)
!185 = !DILocation(line: 54, column: 29, scope: !186)
!186 = distinct !DILexicalBlock(scope: !187, file: !13, line: 54, column: 17)
!187 = distinct !DILexicalBlock(scope: !182, file: !13, line: 53, column: 35)
!188 = !DILocation(line: 54, column: 17, scope: !187)
!189 = !DILocation(line: 55, column: 17, scope: !190)
!190 = distinct !DILexicalBlock(scope: !186, file: !13, line: 54, column: 38)
!191 = !DILocation(line: 57, column: 13, scope: !187)
!192 = !DILocation(line: 59, column: 9, scope: !183)
!193 = !DILocation(line: 62, column: 5, scope: !165)
!194 = !DILocation(line: 63, column: 1, scope: !165)
