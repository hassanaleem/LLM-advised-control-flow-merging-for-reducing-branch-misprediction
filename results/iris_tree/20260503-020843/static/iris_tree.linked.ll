; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/iris_tree/static/iris_tree.linked.bc'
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
define dso_local i32 @main() #0 !dbg !34 {
entry:
  %retval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  %call = call i64 @parse_repeat_count(), !dbg !37
  %call1 = call i32 @run_iris_dataset(i64 %call), !dbg !38
  ret i32 0, !dbg !39
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @parse_repeat_count() #0 !dbg !40 {
entry:
  %retval = alloca i64, align 8
  %env_value = alloca i8*, align 8
  %end = alloca i8*, align 8
  %repeats = alloca i64, align 8
  call void @llvm.dbg.declare(metadata i8** %env_value, metadata !44, metadata !DIExpression()), !dbg !48
  %call = call i8* @getenv(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.3, i64 0, i64 0)) #7, !dbg !49
  store i8* %call, i8** %env_value, align 8, !dbg !48
  call void @llvm.dbg.declare(metadata i8** %end, metadata !50, metadata !DIExpression()), !dbg !52
  store i8* null, i8** %end, align 8, !dbg !52
  call void @llvm.dbg.declare(metadata i64* %repeats, metadata !53, metadata !DIExpression()), !dbg !54
  store i64 1000000, i64* %repeats, align 8, !dbg !54
  %0 = load i8*, i8** %env_value, align 8, !dbg !55
  %cmp = icmp eq i8* %0, null, !dbg !57
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !58

lor.lhs.false:                                    ; preds = %entry
  %1 = load i8*, i8** %env_value, align 8, !dbg !59
  %2 = load i8, i8* %1, align 1, !dbg !60
  %conv = sext i8 %2 to i32, !dbg !60
  %cmp1 = icmp eq i32 %conv, 0, !dbg !61
  br i1 %cmp1, label %if.then, label %if.end, !dbg !62

if.then:                                          ; preds = %lor.lhs.false, %entry
  %3 = load i64, i64* %repeats, align 8, !dbg !63
  store i64 %3, i64* %retval, align 8, !dbg !65
  br label %return, !dbg !65

if.end:                                           ; preds = %lor.lhs.false
  %call3 = call i32* @__errno_location() #8, !dbg !66
  store i32 0, i32* %call3, align 4, !dbg !67
  %4 = load i8*, i8** %env_value, align 8, !dbg !68
  %call4 = call i64 @strtol(i8* %4, i8** %end, i32 10) #7, !dbg !69
  store i64 %call4, i64* %repeats, align 8, !dbg !70
  %call5 = call i32* @__errno_location() #8, !dbg !71
  %5 = load i32, i32* %call5, align 4, !dbg !71
  %cmp6 = icmp ne i32 %5, 0, !dbg !73
  br i1 %cmp6, label %if.then18, label %lor.lhs.false8, !dbg !74

lor.lhs.false8:                                   ; preds = %if.end
  %6 = load i8*, i8** %end, align 8, !dbg !75
  %7 = load i8*, i8** %env_value, align 8, !dbg !76
  %cmp9 = icmp eq i8* %6, %7, !dbg !77
  br i1 %cmp9, label %if.then18, label %lor.lhs.false11, !dbg !78

lor.lhs.false11:                                  ; preds = %lor.lhs.false8
  %8 = load i8*, i8** %end, align 8, !dbg !79
  %9 = load i8, i8* %8, align 1, !dbg !80
  %conv12 = sext i8 %9 to i32, !dbg !80
  %cmp13 = icmp ne i32 %conv12, 0, !dbg !81
  br i1 %cmp13, label %if.then18, label %lor.lhs.false15, !dbg !82

lor.lhs.false15:                                  ; preds = %lor.lhs.false11
  %10 = load i64, i64* %repeats, align 8, !dbg !83
  %cmp16 = icmp sle i64 %10, 0, !dbg !84
  br i1 %cmp16, label %if.then18, label %if.end20, !dbg !85

if.then18:                                        ; preds = %lor.lhs.false15, %lor.lhs.false11, %lor.lhs.false8, %if.end
  %11 = load %struct._IO_FILE*, %struct._IO_FILE** @stderr, align 8, !dbg !86
  %12 = load i8*, i8** %env_value, align 8, !dbg !88
  %call19 = call i32 (%struct._IO_FILE*, i8*, ...) @fprintf(%struct._IO_FILE* %11, i8* getelementptr inbounds ([63 x i8], [63 x i8]* @.str.4, i64 0, i64 0), i8* %12), !dbg !89
  call void @exit(i32 2) #9, !dbg !90
  unreachable, !dbg !90

if.end20:                                         ; preds = %lor.lhs.false15
  %13 = load i64, i64* %repeats, align 8, !dbg !91
  store i64 %13, i64* %retval, align 8, !dbg !92
  br label %return, !dbg !92

return:                                           ; preds = %if.end20, %if.then
  %14 = load i64, i64* %retval, align 8, !dbg !93
  ret i64 %14, !dbg !93
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @run_iris_dataset(i64 %repeats) #0 !dbg !94 {
entry:
  %repeats.addr = alloca i64, align 8
  %sample_count = alloca i64, align 8
  %total_predictions = alloca i64, align 8
  %correct_predictions = alloca i64, align 8
  %class_counts = alloca [3 x i64], align 16
  %checksum = alloca i32, align 4
  %repeat = alloca i64, align 8
  %i = alloca i64, align 8
  %sample_index = alloca i64, align 8
  %sample = alloca %struct.IrisSample*, align 8
  %predicted = alloca i32, align 4
  store i64 %repeats, i64* %repeats.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %repeats.addr, metadata !97, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.declare(metadata i64* %sample_count, metadata !99, metadata !DIExpression()), !dbg !101
  store i64 24, i64* %sample_count, align 8, !dbg !101
  call void @llvm.dbg.declare(metadata i64* %total_predictions, metadata !102, metadata !DIExpression()), !dbg !103
  %0 = load i64, i64* %repeats.addr, align 8, !dbg !104
  %mul = mul i64 %0, 24, !dbg !105
  store i64 %mul, i64* %total_predictions, align 8, !dbg !103
  call void @llvm.dbg.declare(metadata i64* %correct_predictions, metadata !106, metadata !DIExpression()), !dbg !107
  store i64 0, i64* %correct_predictions, align 8, !dbg !107
  call void @llvm.dbg.declare(metadata [3 x i64]* %class_counts, metadata !108, metadata !DIExpression()), !dbg !112
  %1 = bitcast [3 x i64]* %class_counts to i8*, !dbg !112
  call void @llvm.memset.p0i8.i64(i8* align 16 %1, i8 0, i64 24, i1 false), !dbg !112
  call void @llvm.dbg.declare(metadata i32* %checksum, metadata !113, metadata !DIExpression()), !dbg !114
  store i32 0, i32* %checksum, align 4, !dbg !114
  call void @llvm.dbg.declare(metadata i64* %repeat, metadata !115, metadata !DIExpression()), !dbg !117
  store i64 0, i64* %repeat, align 8, !dbg !117
  br label %for.cond, !dbg !118

for.cond:                                         ; preds = %for.inc14, %entry
  %2 = load i64, i64* %repeat, align 8, !dbg !119
  %3 = load i64, i64* %repeats.addr, align 8, !dbg !121
  %cmp = icmp slt i64 %2, %3, !dbg !122
  br i1 %cmp, label %for.body, label %for.end16, !dbg !123

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i64* %i, metadata !124, metadata !DIExpression()), !dbg !127
  store i64 0, i64* %i, align 8, !dbg !127
  br label %for.cond1, !dbg !128

for.cond1:                                        ; preds = %for.inc, %for.body
  %4 = load i64, i64* %i, align 8, !dbg !129
  %cmp2 = icmp ult i64 %4, 24, !dbg !131
  br i1 %cmp2, label %for.body3, label %for.end, !dbg !132

for.body3:                                        ; preds = %for.cond1
  call void @llvm.dbg.declare(metadata i64* %sample_index, metadata !133, metadata !DIExpression()), !dbg !135
  %5 = load i64, i64* %i, align 8, !dbg !136
  %6 = load i64, i64* %repeat, align 8, !dbg !137
  %add = add i64 %5, %6, !dbg !138
  %rem = urem i64 %add, 24, !dbg !139
  store i64 %rem, i64* %sample_index, align 8, !dbg !135
  call void @llvm.dbg.declare(metadata %struct.IrisSample** %sample, metadata !140, metadata !DIExpression()), !dbg !142
  %7 = load i64, i64* %sample_index, align 8, !dbg !143
  %arrayidx = getelementptr inbounds [24 x %struct.IrisSample], [24 x %struct.IrisSample]* @kIrisDataset, i64 0, i64 %7, !dbg !144
  store %struct.IrisSample* %arrayidx, %struct.IrisSample** %sample, align 8, !dbg !142
  call void @llvm.dbg.declare(metadata i32* %predicted, metadata !145, metadata !DIExpression()), !dbg !146
  %8 = load %struct.IrisSample*, %struct.IrisSample** %sample, align 8, !dbg !147
  %sepal_length = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %8, i32 0, i32 0, !dbg !148
  %9 = load double, double* %sepal_length, align 8, !dbg !148
  %10 = load %struct.IrisSample*, %struct.IrisSample** %sample, align 8, !dbg !149
  %sepal_width = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %10, i32 0, i32 1, !dbg !150
  %11 = load double, double* %sepal_width, align 8, !dbg !150
  %12 = load %struct.IrisSample*, %struct.IrisSample** %sample, align 8, !dbg !151
  %petal_length = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %12, i32 0, i32 2, !dbg !152
  %13 = load double, double* %petal_length, align 8, !dbg !152
  %14 = load %struct.IrisSample*, %struct.IrisSample** %sample, align 8, !dbg !153
  %petal_width = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %14, i32 0, i32 3, !dbg !154
  %15 = load double, double* %petal_width, align 8, !dbg !154
  %call = call i32 @predict_iris(double %9, double %11, double %13, double %15), !dbg !155
  store i32 %call, i32* %predicted, align 4, !dbg !146
  %16 = load i32, i32* %predicted, align 4, !dbg !156
  %17 = load %struct.IrisSample*, %struct.IrisSample** %sample, align 8, !dbg !158
  %expected_class = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %17, i32 0, i32 4, !dbg !159
  %18 = load i32, i32* %expected_class, align 8, !dbg !159
  %cmp4 = icmp eq i32 %16, %18, !dbg !160
  br i1 %cmp4, label %if.then, label %if.end, !dbg !161

if.then:                                          ; preds = %for.body3
  %19 = load i64, i64* %correct_predictions, align 8, !dbg !162
  %inc = add i64 %19, 1, !dbg !162
  store i64 %inc, i64* %correct_predictions, align 8, !dbg !162
  br label %if.end, !dbg !164

if.end:                                           ; preds = %if.then, %for.body3
  %20 = load i32, i32* %predicted, align 4, !dbg !165
  %idxprom = sext i32 %20 to i64, !dbg !166
  %arrayidx5 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 %idxprom, !dbg !166
  %21 = load i64, i64* %arrayidx5, align 8, !dbg !167
  %inc6 = add i64 %21, 1, !dbg !167
  store i64 %inc6, i64* %arrayidx5, align 8, !dbg !167
  %22 = load i32, i32* %checksum, align 4, !dbg !168
  %mul7 = mul i32 %22, 131, !dbg !169
  %23 = load i32, i32* %predicted, align 4, !dbg !170
  %add8 = add nsw i32 %23, 1, !dbg !171
  %add9 = add i32 %mul7, %add8, !dbg !172
  %24 = load %struct.IrisSample*, %struct.IrisSample** %sample, align 8, !dbg !173
  %expected_class10 = getelementptr inbounds %struct.IrisSample, %struct.IrisSample* %24, i32 0, i32 4, !dbg !174
  %25 = load i32, i32* %expected_class10, align 8, !dbg !174
  %mul11 = mul nsw i32 %25, 17, !dbg !175
  %add12 = add i32 %add9, %mul11, !dbg !176
  store i32 %add12, i32* %checksum, align 4, !dbg !177
  br label %for.inc, !dbg !178

for.inc:                                          ; preds = %if.end
  %26 = load i64, i64* %i, align 8, !dbg !179
  %inc13 = add i64 %26, 1, !dbg !179
  store i64 %inc13, i64* %i, align 8, !dbg !179
  br label %for.cond1, !dbg !180, !llvm.loop !181

for.end:                                          ; preds = %for.cond1
  br label %for.inc14, !dbg !184

for.inc14:                                        ; preds = %for.end
  %27 = load i64, i64* %repeat, align 8, !dbg !185
  %inc15 = add nsw i64 %27, 1, !dbg !185
  store i64 %inc15, i64* %repeat, align 8, !dbg !185
  br label %for.cond, !dbg !186, !llvm.loop !187

for.end16:                                        ; preds = %for.cond
  %28 = load i64, i64* %repeats.addr, align 8, !dbg !189
  %29 = load i64, i64* %total_predictions, align 8, !dbg !190
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([53 x i8], [53 x i8]* @.str, i64 0, i64 0), i64 24, i64 %28, i64 %29), !dbg !191
  %30 = load i64, i64* %correct_predictions, align 8, !dbg !192
  %31 = load i64, i64* %total_predictions, align 8, !dbg !193
  %arrayidx18 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 0, !dbg !194
  %32 = load i64, i64* %arrayidx18, align 16, !dbg !194
  %arrayidx19 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 1, !dbg !195
  %33 = load i64, i64* %arrayidx19, align 8, !dbg !195
  %arrayidx20 = getelementptr inbounds [3 x i64], [3 x i64]* %class_counts, i64 0, i64 2, !dbg !196
  %34 = load i64, i64* %arrayidx20, align 16, !dbg !196
  %call21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([54 x i8], [54 x i8]* @.str.1, i64 0, i64 0), i64 %30, i64 %31, i64 %32, i64 %33, i64 %34), !dbg !197
  %35 = load i32, i32* %checksum, align 4, !dbg !198
  %call22 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.2, i64 0, i64 0), i32 %35), !dbg !199
  %36 = load i32, i32* %checksum, align 4, !dbg !200
  ret i32 %36, !dbg !201
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @predict_iris(double %sepal_length, double %sepal_width, double %petal_length, double %petal_width) #0 !dbg !202 {
entry:
  %retval = alloca i32, align 4
  %sepal_length.addr = alloca double, align 8
  %sepal_width.addr = alloca double, align 8
  %petal_length.addr = alloca double, align 8
  %petal_width.addr = alloca double, align 8
  store double %sepal_length, double* %sepal_length.addr, align 8
  call void @llvm.dbg.declare(metadata double* %sepal_length.addr, metadata !205, metadata !DIExpression()), !dbg !206
  store double %sepal_width, double* %sepal_width.addr, align 8
  call void @llvm.dbg.declare(metadata double* %sepal_width.addr, metadata !207, metadata !DIExpression()), !dbg !208
  store double %petal_length, double* %petal_length.addr, align 8
  call void @llvm.dbg.declare(metadata double* %petal_length.addr, metadata !209, metadata !DIExpression()), !dbg !210
  store double %petal_width, double* %petal_width.addr, align 8
  call void @llvm.dbg.declare(metadata double* %petal_width.addr, metadata !211, metadata !DIExpression()), !dbg !212
  %0 = load double, double* %sepal_length.addr, align 8, !dbg !213
  %1 = load double, double* %sepal_width.addr, align 8, !dbg !214
  %2 = load double, double* %petal_length.addr, align 8, !dbg !215
  %cmp = fcmp ole double %2, 2.450000e+00, !dbg !217
  br i1 %cmp, label %if.then, label %if.end, !dbg !218

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !219
  br label %return, !dbg !219

if.end:                                           ; preds = %entry
  %3 = load double, double* %petal_width.addr, align 8, !dbg !221
  %cmp1 = fcmp ole double %3, 1.750000e+00, !dbg !223
  br i1 %cmp1, label %if.then2, label %if.end9, !dbg !224

if.then2:                                         ; preds = %if.end
  %4 = load double, double* %petal_length.addr, align 8, !dbg !225
  %cmp3 = fcmp ole double %4, 4.950000e+00, !dbg !228
  br i1 %cmp3, label %if.then4, label %if.end8, !dbg !229

if.then4:                                         ; preds = %if.then2
  %5 = load double, double* %petal_width.addr, align 8, !dbg !230
  %cmp5 = fcmp ole double %5, 1.650000e+00, !dbg !233
  br i1 %cmp5, label %if.then6, label %if.end7, !dbg !234

if.then6:                                         ; preds = %if.then4
  store i32 1, i32* %retval, align 4, !dbg !235
  br label %return, !dbg !235

if.end7:                                          ; preds = %if.then4
  store i32 2, i32* %retval, align 4, !dbg !237
  br label %return, !dbg !237

if.end8:                                          ; preds = %if.then2
  store i32 2, i32* %retval, align 4, !dbg !238
  br label %return, !dbg !238

if.end9:                                          ; preds = %if.end
  store i32 2, i32* %retval, align 4, !dbg !239
  br label %return, !dbg !239

return:                                           ; preds = %if.end9, %if.end8, %if.end7, %if.then6, %if.then
  %6 = load i32, i32* %retval, align 4, !dbg !240
  ret i32 %6, !dbg !240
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
!38 = !DILocation(line: 121, column: 11, scope: !34)
!39 = !DILocation(line: 122, column: 5, scope: !34)
!40 = distinct !DISubprogram(name: "parse_repeat_count", scope: !13, file: !13, line: 65, type: !41, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!41 = !DISubroutineType(types: !42)
!42 = !{!43}
!43 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!44 = !DILocalVariable(name: "env_value", scope: !40, file: !13, line: 66, type: !45)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!46 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !47)
!47 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!48 = !DILocation(line: 66, column: 17, scope: !40)
!49 = !DILocation(line: 66, column: 29, scope: !40)
!50 = !DILocalVariable(name: "end", scope: !40, file: !13, line: 67, type: !51)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!52 = !DILocation(line: 67, column: 11, scope: !40)
!53 = !DILocalVariable(name: "repeats", scope: !40, file: !13, line: 68, type: !43)
!54 = !DILocation(line: 68, column: 10, scope: !40)
!55 = !DILocation(line: 70, column: 9, scope: !56)
!56 = distinct !DILexicalBlock(scope: !40, file: !13, line: 70, column: 9)
!57 = !DILocation(line: 70, column: 19, scope: !56)
!58 = !DILocation(line: 70, column: 27, scope: !56)
!59 = !DILocation(line: 70, column: 31, scope: !56)
!60 = !DILocation(line: 70, column: 30, scope: !56)
!61 = !DILocation(line: 70, column: 41, scope: !56)
!62 = !DILocation(line: 70, column: 9, scope: !40)
!63 = !DILocation(line: 71, column: 16, scope: !64)
!64 = distinct !DILexicalBlock(scope: !56, file: !13, line: 70, column: 50)
!65 = !DILocation(line: 71, column: 9, scope: !64)
!66 = !DILocation(line: 74, column: 5, scope: !40)
!67 = !DILocation(line: 74, column: 11, scope: !40)
!68 = !DILocation(line: 75, column: 22, scope: !40)
!69 = !DILocation(line: 75, column: 15, scope: !40)
!70 = !DILocation(line: 75, column: 13, scope: !40)
!71 = !DILocation(line: 76, column: 9, scope: !72)
!72 = distinct !DILexicalBlock(scope: !40, file: !13, line: 76, column: 9)
!73 = !DILocation(line: 76, column: 15, scope: !72)
!74 = !DILocation(line: 76, column: 20, scope: !72)
!75 = !DILocation(line: 76, column: 23, scope: !72)
!76 = !DILocation(line: 76, column: 30, scope: !72)
!77 = !DILocation(line: 76, column: 27, scope: !72)
!78 = !DILocation(line: 76, column: 40, scope: !72)
!79 = !DILocation(line: 76, column: 44, scope: !72)
!80 = !DILocation(line: 76, column: 43, scope: !72)
!81 = !DILocation(line: 76, column: 48, scope: !72)
!82 = !DILocation(line: 76, column: 56, scope: !72)
!83 = !DILocation(line: 76, column: 59, scope: !72)
!84 = !DILocation(line: 76, column: 67, scope: !72)
!85 = !DILocation(line: 76, column: 9, scope: !40)
!86 = !DILocation(line: 77, column: 17, scope: !87)
!87 = distinct !DILexicalBlock(scope: !72, file: !13, line: 76, column: 73)
!88 = !DILocation(line: 79, column: 17, scope: !87)
!89 = !DILocation(line: 77, column: 9, scope: !87)
!90 = !DILocation(line: 80, column: 9, scope: !87)
!91 = !DILocation(line: 83, column: 12, scope: !40)
!92 = !DILocation(line: 83, column: 5, scope: !40)
!93 = !DILocation(line: 84, column: 1, scope: !40)
!94 = distinct !DISubprogram(name: "run_iris_dataset", scope: !13, file: !13, line: 86, type: !95, scopeLine: 86, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!95 = !DISubroutineType(types: !96)
!96 = !{!10, !43}
!97 = !DILocalVariable(name: "repeats", arg: 1, scope: !94, file: !13, line: 86, type: !43)
!98 = !DILocation(line: 86, column: 43, scope: !94)
!99 = !DILocalVariable(name: "sample_count", scope: !94, file: !13, line: 87, type: !100)
!100 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!101 = !DILocation(line: 87, column: 18, scope: !94)
!102 = !DILocalVariable(name: "total_predictions", scope: !94, file: !13, line: 88, type: !6)
!103 = !DILocation(line: 88, column: 24, scope: !94)
!104 = !DILocation(line: 89, column: 29, scope: !94)
!105 = !DILocation(line: 89, column: 37, scope: !94)
!106 = !DILocalVariable(name: "correct_predictions", scope: !94, file: !13, line: 90, type: !6)
!107 = !DILocation(line: 90, column: 24, scope: !94)
!108 = !DILocalVariable(name: "class_counts", scope: !94, file: !13, line: 91, type: !109)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 192, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 3)
!112 = !DILocation(line: 91, column: 24, scope: !94)
!113 = !DILocalVariable(name: "checksum", scope: !94, file: !13, line: 92, type: !10)
!114 = !DILocation(line: 92, column: 18, scope: !94)
!115 = !DILocalVariable(name: "repeat", scope: !116, file: !13, line: 94, type: !43)
!116 = distinct !DILexicalBlock(scope: !94, file: !13, line: 94, column: 5)
!117 = !DILocation(line: 94, column: 15, scope: !116)
!118 = !DILocation(line: 94, column: 10, scope: !116)
!119 = !DILocation(line: 94, column: 27, scope: !120)
!120 = distinct !DILexicalBlock(scope: !116, file: !13, line: 94, column: 5)
!121 = !DILocation(line: 94, column: 36, scope: !120)
!122 = !DILocation(line: 94, column: 34, scope: !120)
!123 = !DILocation(line: 94, column: 5, scope: !116)
!124 = !DILocalVariable(name: "i", scope: !125, file: !13, line: 95, type: !7)
!125 = distinct !DILexicalBlock(scope: !126, file: !13, line: 95, column: 9)
!126 = distinct !DILexicalBlock(scope: !120, file: !13, line: 94, column: 55)
!127 = !DILocation(line: 95, column: 21, scope: !125)
!128 = !DILocation(line: 95, column: 14, scope: !125)
!129 = !DILocation(line: 95, column: 28, scope: !130)
!130 = distinct !DILexicalBlock(scope: !125, file: !13, line: 95, column: 9)
!131 = !DILocation(line: 95, column: 30, scope: !130)
!132 = !DILocation(line: 95, column: 9, scope: !125)
!133 = !DILocalVariable(name: "sample_index", scope: !134, file: !13, line: 96, type: !7)
!134 = distinct !DILexicalBlock(scope: !130, file: !13, line: 95, column: 51)
!135 = !DILocation(line: 96, column: 20, scope: !134)
!136 = !DILocation(line: 96, column: 36, scope: !134)
!137 = !DILocation(line: 96, column: 48, scope: !134)
!138 = !DILocation(line: 96, column: 38, scope: !134)
!139 = !DILocation(line: 96, column: 56, scope: !134)
!140 = !DILocalVariable(name: "sample", scope: !134, file: !13, line: 97, type: !141)
!141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!142 = !DILocation(line: 97, column: 31, scope: !134)
!143 = !DILocation(line: 97, column: 54, scope: !134)
!144 = !DILocation(line: 97, column: 41, scope: !134)
!145 = !DILocalVariable(name: "predicted", scope: !134, file: !13, line: 98, type: !25)
!146 = !DILocation(line: 98, column: 17, scope: !134)
!147 = !DILocation(line: 98, column: 42, scope: !134)
!148 = !DILocation(line: 98, column: 50, scope: !134)
!149 = !DILocation(line: 98, column: 64, scope: !134)
!150 = !DILocation(line: 98, column: 72, scope: !134)
!151 = !DILocation(line: 99, column: 42, scope: !134)
!152 = !DILocation(line: 99, column: 50, scope: !134)
!153 = !DILocation(line: 99, column: 64, scope: !134)
!154 = !DILocation(line: 99, column: 72, scope: !134)
!155 = !DILocation(line: 98, column: 29, scope: !134)
!156 = !DILocation(line: 101, column: 17, scope: !157)
!157 = distinct !DILexicalBlock(scope: !134, file: !13, line: 101, column: 17)
!158 = !DILocation(line: 101, column: 30, scope: !157)
!159 = !DILocation(line: 101, column: 38, scope: !157)
!160 = !DILocation(line: 101, column: 27, scope: !157)
!161 = !DILocation(line: 101, column: 17, scope: !134)
!162 = !DILocation(line: 102, column: 17, scope: !163)
!163 = distinct !DILexicalBlock(scope: !157, file: !13, line: 101, column: 54)
!164 = !DILocation(line: 103, column: 13, scope: !163)
!165 = !DILocation(line: 104, column: 28, scope: !134)
!166 = !DILocation(line: 104, column: 15, scope: !134)
!167 = !DILocation(line: 104, column: 13, scope: !134)
!168 = !DILocation(line: 105, column: 25, scope: !134)
!169 = !DILocation(line: 105, column: 34, scope: !134)
!170 = !DILocation(line: 105, column: 59, scope: !134)
!171 = !DILocation(line: 105, column: 69, scope: !134)
!172 = !DILocation(line: 105, column: 42, scope: !134)
!173 = !DILocation(line: 106, column: 39, scope: !134)
!174 = !DILocation(line: 106, column: 47, scope: !134)
!175 = !DILocation(line: 106, column: 62, scope: !134)
!176 = !DILocation(line: 105, column: 74, scope: !134)
!177 = !DILocation(line: 105, column: 22, scope: !134)
!178 = !DILocation(line: 107, column: 9, scope: !134)
!179 = !DILocation(line: 95, column: 46, scope: !130)
!180 = !DILocation(line: 95, column: 9, scope: !130)
!181 = distinct !{!181, !132, !182, !183}
!182 = !DILocation(line: 107, column: 9, scope: !125)
!183 = !{!"llvm.loop.mustprogress"}
!184 = !DILocation(line: 108, column: 5, scope: !126)
!185 = !DILocation(line: 94, column: 45, scope: !120)
!186 = !DILocation(line: 94, column: 5, scope: !120)
!187 = distinct !{!187, !123, !188, !183}
!188 = !DILocation(line: 108, column: 5, scope: !116)
!189 = !DILocation(line: 111, column: 26, scope: !94)
!190 = !DILocation(line: 111, column: 35, scope: !94)
!191 = !DILocation(line: 110, column: 5, scope: !94)
!192 = !DILocation(line: 113, column: 12, scope: !94)
!193 = !DILocation(line: 113, column: 33, scope: !94)
!194 = !DILocation(line: 114, column: 12, scope: !94)
!195 = !DILocation(line: 114, column: 29, scope: !94)
!196 = !DILocation(line: 114, column: 46, scope: !94)
!197 = !DILocation(line: 112, column: 5, scope: !94)
!198 = !DILocation(line: 115, column: 29, scope: !94)
!199 = !DILocation(line: 115, column: 5, scope: !94)
!200 = !DILocation(line: 117, column: 12, scope: !94)
!201 = !DILocation(line: 117, column: 5, scope: !94)
!202 = distinct !DISubprogram(name: "predict_iris", scope: !13, file: !13, line: 43, type: !203, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!203 = !DISubroutineType(types: !204)
!204 = !{!25, !20, !20, !20, !20}
!205 = !DILocalVariable(name: "sepal_length", arg: 1, scope: !202, file: !13, line: 43, type: !20)
!206 = !DILocation(line: 43, column: 32, scope: !202)
!207 = !DILocalVariable(name: "sepal_width", arg: 2, scope: !202, file: !13, line: 43, type: !20)
!208 = !DILocation(line: 43, column: 53, scope: !202)
!209 = !DILocalVariable(name: "petal_length", arg: 3, scope: !202, file: !13, line: 44, type: !20)
!210 = !DILocation(line: 44, column: 32, scope: !202)
!211 = !DILocalVariable(name: "petal_width", arg: 4, scope: !202, file: !13, line: 44, type: !20)
!212 = !DILocation(line: 44, column: 53, scope: !202)
!213 = !DILocation(line: 45, column: 11, scope: !202)
!214 = !DILocation(line: 46, column: 11, scope: !202)
!215 = !DILocation(line: 48, column: 9, scope: !216)
!216 = distinct !DILexicalBlock(scope: !202, file: !13, line: 48, column: 9)
!217 = !DILocation(line: 48, column: 22, scope: !216)
!218 = !DILocation(line: 48, column: 9, scope: !202)
!219 = !DILocation(line: 49, column: 9, scope: !220)
!220 = distinct !DILexicalBlock(scope: !216, file: !13, line: 48, column: 31)
!221 = !DILocation(line: 52, column: 9, scope: !222)
!222 = distinct !DILexicalBlock(scope: !202, file: !13, line: 52, column: 9)
!223 = !DILocation(line: 52, column: 21, scope: !222)
!224 = !DILocation(line: 52, column: 9, scope: !202)
!225 = !DILocation(line: 53, column: 13, scope: !226)
!226 = distinct !DILexicalBlock(scope: !227, file: !13, line: 53, column: 13)
!227 = distinct !DILexicalBlock(scope: !222, file: !13, line: 52, column: 30)
!228 = !DILocation(line: 53, column: 26, scope: !226)
!229 = !DILocation(line: 53, column: 13, scope: !227)
!230 = !DILocation(line: 54, column: 17, scope: !231)
!231 = distinct !DILexicalBlock(scope: !232, file: !13, line: 54, column: 17)
!232 = distinct !DILexicalBlock(scope: !226, file: !13, line: 53, column: 35)
!233 = !DILocation(line: 54, column: 29, scope: !231)
!234 = !DILocation(line: 54, column: 17, scope: !232)
!235 = !DILocation(line: 55, column: 17, scope: !236)
!236 = distinct !DILexicalBlock(scope: !231, file: !13, line: 54, column: 38)
!237 = !DILocation(line: 57, column: 13, scope: !232)
!238 = !DILocation(line: 59, column: 9, scope: !227)
!239 = !DILocation(line: 62, column: 5, scope: !202)
!240 = !DILocation(line: 63, column: 1, scope: !202)
