; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/tiny_regex_c/merged/tiny_regex_c.merged.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.regex_t = type { i8, %union.anon }
%union.anon = type { i8* }
%struct.RegexCase = type { i8*, i8*, i8* }

@re_compile.re_compiled = internal global [30 x %struct.regex_t] zeroinitializer, align 16, !dbg !0
@re_compile.ccl_buf = internal global [40 x i8] zeroinitializer, align 16, !dbg !63
@.str = private unnamed_addr constant [7 x i8] c"UNUSED\00", align 1
@.str.1 = private unnamed_addr constant [4 x i8] c"DOT\00", align 1
@.str.2 = private unnamed_addr constant [6 x i8] c"BEGIN\00", align 1
@.str.3 = private unnamed_addr constant [4 x i8] c"END\00", align 1
@.str.4 = private unnamed_addr constant [13 x i8] c"QUESTIONMARK\00", align 1
@.str.5 = private unnamed_addr constant [5 x i8] c"STAR\00", align 1
@.str.6 = private unnamed_addr constant [5 x i8] c"PLUS\00", align 1
@.str.7 = private unnamed_addr constant [5 x i8] c"CHAR\00", align 1
@.str.8 = private unnamed_addr constant [11 x i8] c"CHAR_CLASS\00", align 1
@.str.9 = private unnamed_addr constant [15 x i8] c"INV_CHAR_CLASS\00", align 1
@.str.10 = private unnamed_addr constant [6 x i8] c"DIGIT\00", align 1
@.str.11 = private unnamed_addr constant [10 x i8] c"NOT_DIGIT\00", align 1
@.str.12 = private unnamed_addr constant [6 x i8] c"ALPHA\00", align 1
@.str.13 = private unnamed_addr constant [10 x i8] c"NOT_ALPHA\00", align 1
@.str.14 = private unnamed_addr constant [11 x i8] c"WHITESPACE\00", align 1
@.str.15 = private unnamed_addr constant [15 x i8] c"NOT_WHITESPACE\00", align 1
@.str.16 = private unnamed_addr constant [7 x i8] c"BRANCH\00", align 1
@__const.re_print.types = private unnamed_addr constant [17 x i8*] [i8* getelementptr inbounds ([7 x i8], [7 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.1, i32 0, i32 0), i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.2, i32 0, i32 0), i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str.3, i32 0, i32 0), i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.4, i32 0, i32 0), i8* getelementptr inbounds ([5 x i8], [5 x i8]* @.str.5, i32 0, i32 0), i8* getelementptr inbounds ([5 x i8], [5 x i8]* @.str.6, i32 0, i32 0), i8* getelementptr inbounds ([5 x i8], [5 x i8]* @.str.7, i32 0, i32 0), i8* getelementptr inbounds ([11 x i8], [11 x i8]* @.str.8, i32 0, i32 0), i8* getelementptr inbounds ([15 x i8], [15 x i8]* @.str.9, i32 0, i32 0), i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.10, i32 0, i32 0), i8* getelementptr inbounds ([10 x i8], [10 x i8]* @.str.11, i32 0, i32 0), i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.12, i32 0, i32 0), i8* getelementptr inbounds ([10 x i8], [10 x i8]* @.str.13, i32 0, i32 0), i8* getelementptr inbounds ([11 x i8], [11 x i8]* @.str.14, i32 0, i32 0), i8* getelementptr inbounds ([15 x i8], [15 x i8]* @.str.15, i32 0, i32 0), i8* getelementptr inbounds ([7 x i8], [7 x i8]* @.str.16, i32 0, i32 0)], align 16
@.str.17 = private unnamed_addr constant [9 x i8] c"type: %s\00", align 1
@.str.18 = private unnamed_addr constant [3 x i8] c" [\00", align 1
@.str.19 = private unnamed_addr constant [3 x i8] c"%c\00", align 1
@.str.20 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@.str.21 = private unnamed_addr constant [6 x i8] c" '%c'\00", align 1
@.str.22 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@k_cases = internal constant [8 x %struct.RegexCase] [%struct.RegexCase { i8* getelementptr inbounds ([19 x i8], [19 x i8]* @.str.1.24, i32 0, i32 0), i8* getelementptr inbounds ([8 x i8], [8 x i8]* @.str.2.25, i32 0, i32 0), i8* getelementptr inbounds ([8 x i8], [8 x i8]* @.str.3.26, i32 0, i32 0) }, %struct.RegexCase { i8* getelementptr inbounds ([12 x i8], [12 x i8]* @.str.4.27, i32 0, i32 0), i8* getelementptr inbounds ([8 x i8], [8 x i8]* @.str.5.28, i32 0, i32 0), i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str.6.29, i32 0, i32 0) }, %struct.RegexCase { i8* getelementptr inbounds ([27 x i8], [27 x i8]* @.str.7.30, i32 0, i32 0), i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.8.31, i32 0, i32 0), i8* getelementptr inbounds ([13 x i8], [13 x i8]* @.str.9.32, i32 0, i32 0) }, %struct.RegexCase { i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str.10.33, i32 0, i32 0), i8* getelementptr inbounds ([14 x i8], [14 x i8]* @.str.11.34, i32 0, i32 0), i8* getelementptr inbounds ([12 x i8], [12 x i8]* @.str.12.35, i32 0, i32 0) }, %struct.RegexCase { i8* getelementptr inbounds ([26 x i8], [26 x i8]* @.str.13.36, i32 0, i32 0), i8* getelementptr inbounds ([19 x i8], [19 x i8]* @.str.14.37, i32 0, i32 0), i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str.15.38, i32 0, i32 0) }, %struct.RegexCase { i8* getelementptr inbounds ([11 x i8], [11 x i8]* @.str.16.39, i32 0, i32 0), i8* getelementptr inbounds ([14 x i8], [14 x i8]* @.str.17.40, i32 0, i32 0), i8* getelementptr inbounds ([14 x i8], [14 x i8]* @.str.18.41, i32 0, i32 0) }, %struct.RegexCase { i8* getelementptr inbounds ([26 x i8], [26 x i8]* @.str.19.42, i32 0, i32 0), i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str.20.43, i32 0, i32 0), i8* getelementptr inbounds ([8 x i8], [8 x i8]* @.str.21.44, i32 0, i32 0) }, %struct.RegexCase { i8* getelementptr inbounds ([21 x i8], [21 x i8]* @.str.22.45, i32 0, i32 0), i8* getelementptr inbounds ([14 x i8], [14 x i8]* @.str.23.46, i32 0, i32 0), i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str.24, i32 0, i32 0) }], align 16, !dbg !73
@.str.23 = private unnamed_addr constant [6 x i8] c"%llu\0A\00", align 1
@.str.1.24 = private unnamed_addr constant [19 x i8] c"^[a-z]+[0-9][0-9]$\00", align 1
@.str.2.25 = private unnamed_addr constant [8 x i8] c"order42\00", align 1
@.str.3.26 = private unnamed_addr constant [8 x i8] c"order4x\00", align 1
@.str.4.27 = private unnamed_addr constant [12 x i8] c"^ERR[0-9]+$\00", align 1
@.str.5.28 = private unnamed_addr constant [8 x i8] c"ERR4096\00", align 1
@.str.6.29 = private unnamed_addr constant [9 x i8] c"WARN4096\00", align 1
@.str.7.30 = private unnamed_addr constant [27 x i8] c"^[A-Z][a-z]+\\s[A-Z][a-z]+$\00", align 1
@.str.8.31 = private unnamed_addr constant [13 x i8] c"Ada Lovelace\00", align 1
@.str.9.32 = private unnamed_addr constant [13 x i8] c"ada Lovelace\00", align 1
@.str.10.33 = private unnamed_addr constant [17 x i8] c"^item-[a-f0-9]+$\00", align 1
@.str.11.34 = private unnamed_addr constant [14 x i8] c"item-deadbeef\00", align 1
@.str.12.35 = private unnamed_addr constant [12 x i8] c"item-xyz123\00", align 1
@.str.13.36 = private unnamed_addr constant [26 x i8] c"^https?://[a-z]+\\.[a-z]+$\00", align 1
@.str.14.37 = private unnamed_addr constant [19 x i8] c"https://tiny.regex\00", align 1
@.str.15.38 = private unnamed_addr constant [17 x i8] c"ftp://tiny.regex\00", align 1
@.str.16.39 = private unnamed_addr constant [11 x i8] c"^user_\\w+$\00", align 1
@.str.17.40 = private unnamed_addr constant [14 x i8] c"user_alpha_17\00", align 1
@.str.18.41 = private unnamed_addr constant [14 x i8] c"user-alpha-17\00", align 1
@.str.19.42 = private unnamed_addr constant [26 x i8] c"^v[0-9]+\\.[0-9]+\\.[0-9]+$\00", align 1
@.str.20.43 = private unnamed_addr constant [9 x i8] c"v12.4.19\00", align 1
@.str.21.44 = private unnamed_addr constant [8 x i8] c"v12.4.x\00", align 1
@.str.22.45 = private unnamed_addr constant [21 x i8] c"^[^,]+,[^,]+,[0-9]+$\00", align 1
@.str.23.46 = private unnamed_addr constant [14 x i8] c"alpha,beta,17\00", align 1
@.str.24 = private unnamed_addr constant [17 x i8] c"alpha,beta,gamma\00", align 1
@.str.25 = private unnamed_addr constant [19 x i8] c"TINY_REGEX_REPEATS\00", align 1
@cfmse.dci_gv = private global [8 x i8] zeroinitializer

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @re_match(i8* %pattern, i8* %text, i32* %matchlength) #0 !dbg !108 {
entry:
  call void @llvm.dbg.value(metadata i8* %pattern, metadata !112, metadata !DIExpression()), !dbg !113, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !116, metadata !DIExpression()), !dbg !113, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !117, metadata !DIExpression()), !dbg !113, !sourceFile !114, !mergedLineNum !115
  %call = call %struct.regex_t* @re_compile(i8* %pattern), !dbg !118, !sourceFile !114, !mergedLineNum !119
  %call1 = call i32 @re_matchp(%struct.regex_t* %call, i8* %text, i32* %matchlength), !dbg !120, !sourceFile !114, !mergedLineNum !119
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 %call1, !dbg !121, !sourceFile !114, !mergedLineNum !119
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local %struct.regex_t* @re_compile(i8* %pattern) #0 !dbg !2 {
entry:
  call void @llvm.dbg.value(metadata i8* %pattern, metadata !122, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 1, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 0, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 0, metadata !126, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %while.cond, !dbg !127, !sourceFile !114, !mergedLineNum !128

while.cond:                                       ; preds = %if.end171, %entry
  %i.0 = phi i32 [ 0, %entry ], [ %add172, %if.end171 ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  %ccl_bufidx.0 = phi i32 [ 1, %entry ], [ %ccl_bufidx.3, %if.end171 ], !dbg !129, !sourceFile !114, !mergedLineNum !130
  %j.0 = phi i32 [ 0, %entry ], [ %add173, %if.end171 ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %j.0, metadata !126, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.0, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.0, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom = sext i32 %i.0 to i64, !dbg !131, !sourceFile !114, !mergedLineNum !128
  %arrayidx = getelementptr inbounds i8, i8* %pattern, i64 %idxprom, !dbg !131, !sourceFile !114, !mergedLineNum !128
  %0 = load i8, i8* %arrayidx, align 1, !dbg !131, !sourceFile !114, !mergedLineNum !128
  %conv = sext i8 %0 to i32, !dbg !131, !sourceFile !114, !mergedLineNum !128
  %cmp = icmp ne i32 %conv, 0, !dbg !132, !sourceFile !114, !mergedLineNum !128
  br i1 %cmp, label %land.rhs, label %replicated.bb, !dbg !133, !sourceFile !114, !mergedLineNum !128

land.rhs:                                         ; preds = %while.cond
  %add = add nsw i32 %j.0, 1, !dbg !134, !sourceFile !114, !mergedLineNum !128
  %cmp2 = icmp slt i32 %add, 30, !dbg !135, !sourceFile !114, !mergedLineNum !128
  br label %land.end, !sourceFile !114, !mergedLineNum !136

land.end:                                         ; preds = %replicated.bb, %land.rhs
  %1 = phi i1 [ false, %replicated.bb ], [ %cmp2, %land.rhs ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  br i1 %1, label %while.body, label %while.end174, !dbg !127, !sourceFile !114, !mergedLineNum !128

while.body:                                       ; preds = %land.end
  %idxprom4 = sext i32 %i.0 to i64, !dbg !137, !sourceFile !114, !mergedLineNum !139
  %arrayidx5 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom4, !dbg !137, !sourceFile !114, !mergedLineNum !139
  %2 = load i8, i8* %arrayidx5, align 1, !dbg !137, !sourceFile !114, !mergedLineNum !139
  call void @llvm.dbg.value(metadata i8 %2, metadata !140, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %conv6 = sext i8 %2 to i32, !dbg !141, !sourceFile !114, !mergedLineNum !142
  switch i32 %conv6, label %sw.default156 [
    i32 94, label %sw.bb
    i32 36, label %sw.bb9
    i32 46, label %sw.bb13
    i32 42, label %sw.bb17
    i32 43, label %sw.bb21
    i32 63, label %sw.bb25
    i32 92, label %sw.bb29
    i32 91, label %sw.bb71
  ], !dbg !143, !sourceFile !114, !mergedLineNum !142

sw.bb:                                            ; preds = %while.body
  %idxprom7 = sext i32 %j.0 to i64, !dbg !144, !sourceFile !114, !mergedLineNum !147
  %arrayidx8 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom7, !dbg !144, !sourceFile !114, !mergedLineNum !147
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx8, i32 0, i32 0, !dbg !148, !sourceFile !114, !mergedLineNum !147
  store i8 2, i8* %type, align 16, !dbg !149, !sourceFile !114, !mergedLineNum !147
  br label %sw.epilog164, !dbg !150, !sourceFile !114, !mergedLineNum !147

sw.bb9:                                           ; preds = %while.body
  %idxprom10 = sext i32 %j.0 to i64, !dbg !151, !sourceFile !114, !mergedLineNum !153
  %arrayidx11 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom10, !dbg !151, !sourceFile !114, !mergedLineNum !153
  %type12 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx11, i32 0, i32 0, !dbg !154, !sourceFile !114, !mergedLineNum !153
  store i8 3, i8* %type12, align 16, !dbg !155, !sourceFile !114, !mergedLineNum !153
  br label %sw.epilog164, !dbg !156, !sourceFile !114, !mergedLineNum !153

sw.bb13:                                          ; preds = %while.body
  %idxprom14 = sext i32 %j.0 to i64, !dbg !157, !sourceFile !114, !mergedLineNum !159
  %arrayidx15 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom14, !dbg !157, !sourceFile !114, !mergedLineNum !159
  %type16 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx15, i32 0, i32 0, !dbg !160, !sourceFile !114, !mergedLineNum !159
  store i8 1, i8* %type16, align 16, !dbg !161, !sourceFile !114, !mergedLineNum !159
  br label %sw.epilog164, !dbg !162, !sourceFile !114, !mergedLineNum !159

sw.bb17:                                          ; preds = %while.body
  %idxprom18 = sext i32 %j.0 to i64, !dbg !163, !sourceFile !114, !mergedLineNum !165
  %arrayidx19 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom18, !dbg !163, !sourceFile !114, !mergedLineNum !165
  %type20 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx19, i32 0, i32 0, !dbg !166, !sourceFile !114, !mergedLineNum !165
  store i8 5, i8* %type20, align 16, !dbg !167, !sourceFile !114, !mergedLineNum !165
  br label %sw.epilog164, !dbg !168, !sourceFile !114, !mergedLineNum !165

sw.bb21:                                          ; preds = %while.body
  %idxprom22 = sext i32 %j.0 to i64, !dbg !169, !sourceFile !114, !mergedLineNum !171
  %arrayidx23 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom22, !dbg !169, !sourceFile !114, !mergedLineNum !171
  %type24 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx23, i32 0, i32 0, !dbg !172, !sourceFile !114, !mergedLineNum !171
  store i8 6, i8* %type24, align 16, !dbg !173, !sourceFile !114, !mergedLineNum !171
  br label %sw.epilog164, !dbg !174, !sourceFile !114, !mergedLineNum !171

sw.bb25:                                          ; preds = %while.body
  %idxprom26 = sext i32 %j.0 to i64, !dbg !175, !sourceFile !114, !mergedLineNum !177
  %arrayidx27 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom26, !dbg !175, !sourceFile !114, !mergedLineNum !177
  %type28 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx27, i32 0, i32 0, !dbg !178, !sourceFile !114, !mergedLineNum !177
  store i8 4, i8* %type28, align 16, !dbg !179, !sourceFile !114, !mergedLineNum !177
  br label %sw.epilog164, !dbg !180, !sourceFile !114, !mergedLineNum !177

sw.bb29:                                          ; preds = %while.body
  %add30 = add nsw i32 %i.0, 1, !dbg !181, !sourceFile !114, !mergedLineNum !184
  %idxprom31 = sext i32 %add30 to i64, !dbg !185, !sourceFile !114, !mergedLineNum !184
  %arrayidx32 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom31, !dbg !185, !sourceFile !114, !mergedLineNum !184
  %3 = load i8, i8* %arrayidx32, align 1, !dbg !185, !sourceFile !114, !mergedLineNum !184
  %conv33 = sext i8 %3 to i32, !dbg !185, !sourceFile !114, !mergedLineNum !184
  %cmp34 = icmp ne i32 %conv33, 0, !dbg !186, !sourceFile !114, !mergedLineNum !184
  br i1 %cmp34, label %if.then, label %if.end, !dbg !187, !sourceFile !114, !mergedLineNum !184

if.then:                                          ; preds = %sw.bb29
  %add36 = add nsw i32 %i.0, 1, !dbg !188, !sourceFile !114, !mergedLineNum !190
  call void @llvm.dbg.value(metadata i32 %add36, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom37 = sext i32 %add36 to i64, !dbg !191, !sourceFile !114, !mergedLineNum !192
  %arrayidx38 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom37, !dbg !191, !sourceFile !114, !mergedLineNum !192
  %4 = load i8, i8* %arrayidx38, align 1, !dbg !191, !sourceFile !114, !mergedLineNum !192
  %conv39 = sext i8 %4 to i32, !dbg !191, !sourceFile !114, !mergedLineNum !192
  switch i32 %conv39, label %sw.default [
    i32 100, label %sw.bb40
    i32 68, label %sw.bb44
    i32 119, label %sw.bb48
    i32 87, label %sw.bb52
    i32 115, label %sw.bb56
    i32 83, label %sw.bb60
  ], !dbg !193, !sourceFile !114, !mergedLineNum !192

sw.bb40:                                          ; preds = %if.then
  %idxprom41 = sext i32 %j.0 to i64, !dbg !194, !sourceFile !114, !mergedLineNum !197
  %arrayidx42 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom41, !dbg !194, !sourceFile !114, !mergedLineNum !197
  %type43 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx42, i32 0, i32 0, !dbg !198, !sourceFile !114, !mergedLineNum !197
  store i8 10, i8* %type43, align 16, !dbg !199, !sourceFile !114, !mergedLineNum !197
  br label %sw.epilog, !dbg !200, !sourceFile !114, !mergedLineNum !197

sw.bb44:                                          ; preds = %if.then
  %idxprom45 = sext i32 %j.0 to i64, !dbg !201, !sourceFile !114, !mergedLineNum !203
  %arrayidx46 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom45, !dbg !201, !sourceFile !114, !mergedLineNum !203
  %type47 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx46, i32 0, i32 0, !dbg !204, !sourceFile !114, !mergedLineNum !203
  store i8 11, i8* %type47, align 16, !dbg !205, !sourceFile !114, !mergedLineNum !203
  br label %sw.epilog, !dbg !206, !sourceFile !114, !mergedLineNum !203

sw.bb48:                                          ; preds = %if.then
  %idxprom49 = sext i32 %j.0 to i64, !dbg !207, !sourceFile !114, !mergedLineNum !209
  %arrayidx50 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom49, !dbg !207, !sourceFile !114, !mergedLineNum !209
  %type51 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx50, i32 0, i32 0, !dbg !210, !sourceFile !114, !mergedLineNum !209
  store i8 12, i8* %type51, align 16, !dbg !211, !sourceFile !114, !mergedLineNum !209
  br label %sw.epilog, !dbg !212, !sourceFile !114, !mergedLineNum !209

sw.bb52:                                          ; preds = %if.then
  %idxprom53 = sext i32 %j.0 to i64, !dbg !213, !sourceFile !114, !mergedLineNum !215
  %arrayidx54 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom53, !dbg !213, !sourceFile !114, !mergedLineNum !215
  %type55 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx54, i32 0, i32 0, !dbg !216, !sourceFile !114, !mergedLineNum !215
  store i8 13, i8* %type55, align 16, !dbg !217, !sourceFile !114, !mergedLineNum !215
  br label %sw.epilog, !dbg !218, !sourceFile !114, !mergedLineNum !215

sw.bb56:                                          ; preds = %if.then
  %idxprom57 = sext i32 %j.0 to i64, !dbg !219, !sourceFile !114, !mergedLineNum !221
  %arrayidx58 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom57, !dbg !219, !sourceFile !114, !mergedLineNum !221
  %type59 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx58, i32 0, i32 0, !dbg !222, !sourceFile !114, !mergedLineNum !221
  store i8 14, i8* %type59, align 16, !dbg !223, !sourceFile !114, !mergedLineNum !221
  br label %sw.epilog, !dbg !224, !sourceFile !114, !mergedLineNum !221

sw.bb60:                                          ; preds = %if.then
  %idxprom61 = sext i32 %j.0 to i64, !dbg !225, !sourceFile !114, !mergedLineNum !227
  %arrayidx62 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom61, !dbg !225, !sourceFile !114, !mergedLineNum !227
  %type63 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx62, i32 0, i32 0, !dbg !228, !sourceFile !114, !mergedLineNum !227
  store i8 15, i8* %type63, align 16, !dbg !229, !sourceFile !114, !mergedLineNum !227
  br label %sw.epilog, !dbg !230, !sourceFile !114, !mergedLineNum !227

sw.default:                                       ; preds = %if.then
  %idxprom64 = sext i32 %j.0 to i64, !dbg !231, !sourceFile !114, !mergedLineNum !233
  %arrayidx65 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom64, !dbg !231, !sourceFile !114, !mergedLineNum !233
  %type66 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx65, i32 0, i32 0, !dbg !234, !sourceFile !114, !mergedLineNum !233
  store i8 7, i8* %type66, align 16, !dbg !235, !sourceFile !114, !mergedLineNum !233
  %idxprom67 = sext i32 %add36 to i64, !dbg !236, !sourceFile !114, !mergedLineNum !237
  %arrayidx68 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom67, !dbg !236, !sourceFile !114, !mergedLineNum !237
  %5 = load i8, i8* %arrayidx68, align 1, !dbg !236, !sourceFile !114, !mergedLineNum !237
  %idxprom69 = sext i32 %j.0 to i64, !dbg !238, !sourceFile !114, !mergedLineNum !237
  %arrayidx70 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom69, !dbg !238, !sourceFile !114, !mergedLineNum !237
  %u = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx70, i32 0, i32 1, !dbg !239, !sourceFile !114, !mergedLineNum !237
  %ch = bitcast %union.anon* %u to i8*, !dbg !240, !sourceFile !114, !mergedLineNum !237
  store i8 %5, i8* %ch, align 8, !dbg !241, !sourceFile !114, !mergedLineNum !237
  br label %sw.epilog, !dbg !242, !sourceFile !114, !mergedLineNum !243

sw.epilog:                                        ; preds = %sw.default, %sw.bb60, %sw.bb56, %sw.bb52, %sw.bb48, %sw.bb44, %sw.bb40
  br label %if.end, !dbg !244, !sourceFile !114, !mergedLineNum !245

if.end:                                           ; preds = %sw.epilog, %sw.bb29
  %i.1 = phi i32 [ %add36, %sw.epilog ], [ %i.0, %sw.bb29 ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  br label %sw.epilog164, !dbg !246, !sourceFile !114, !mergedLineNum !247

sw.bb71:                                          ; preds = %while.body
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.0, metadata !248, metadata !DIExpression()), !dbg !250, !sourceFile !114, !mergedLineNum !115
  %add72 = add nsw i32 %i.0, 1, !dbg !251, !sourceFile !114, !mergedLineNum !253
  %idxprom73 = sext i32 %add72 to i64, !dbg !254, !sourceFile !114, !mergedLineNum !253
  %arrayidx74 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom73, !dbg !254, !sourceFile !114, !mergedLineNum !253
  %6 = load i8, i8* %arrayidx74, align 1, !dbg !254, !sourceFile !114, !mergedLineNum !253
  %conv75 = sext i8 %6 to i32, !dbg !254, !sourceFile !114, !mergedLineNum !253
  %cmp76 = icmp eq i32 %conv75, 94, !dbg !255, !sourceFile !114, !mergedLineNum !253
  br i1 %cmp76, label %if.then78, label %if.else, !dbg !256, !sourceFile !114, !mergedLineNum !253

if.then78:                                        ; preds = %sw.bb71
  %idxprom79 = sext i32 %j.0 to i64, !dbg !257, !sourceFile !114, !mergedLineNum !259
  %arrayidx80 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom79, !dbg !257, !sourceFile !114, !mergedLineNum !259
  %type81 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx80, i32 0, i32 0, !dbg !260, !sourceFile !114, !mergedLineNum !259
  store i8 9, i8* %type81, align 16, !dbg !261, !sourceFile !114, !mergedLineNum !259
  %add82 = add nsw i32 %i.0, 1, !dbg !262, !sourceFile !114, !mergedLineNum !263
  call void @llvm.dbg.value(metadata i32 %add82, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %add83 = add nsw i32 %add82, 1, !dbg !264, !sourceFile !114, !mergedLineNum !266
  %idxprom84 = sext i32 %add83 to i64, !dbg !267, !sourceFile !114, !mergedLineNum !266
  %arrayidx85 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom84, !dbg !267, !sourceFile !114, !mergedLineNum !266
  %7 = load i8, i8* %arrayidx85, align 1, !dbg !267, !sourceFile !114, !mergedLineNum !266
  %conv86 = sext i8 %7 to i32, !dbg !267, !sourceFile !114, !mergedLineNum !266
  %cmp87 = icmp eq i32 %conv86, 0, !dbg !268, !sourceFile !114, !mergedLineNum !266
  br i1 %cmp87, label %if.then89, label %if.end90, !dbg !269, !sourceFile !114, !mergedLineNum !266

if.then89:                                        ; preds = %if.then78
  br label %return, !dbg !270, !sourceFile !114, !mergedLineNum !272

if.end90:                                         ; preds = %if.then78
  br label %if.end94, !dbg !273, !sourceFile !114, !mergedLineNum !274

if.else:                                          ; preds = %sw.bb71
  %idxprom91 = sext i32 %j.0 to i64, !dbg !275, !sourceFile !114, !mergedLineNum !277
  %arrayidx92 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom91, !dbg !275, !sourceFile !114, !mergedLineNum !277
  %type93 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx92, i32 0, i32 0, !dbg !278, !sourceFile !114, !mergedLineNum !277
  store i8 8, i8* %type93, align 16, !dbg !279, !sourceFile !114, !mergedLineNum !277
  br label %if.end94, !sourceFile !114, !mergedLineNum !136

if.end94:                                         ; preds = %if.else, %if.end90
  %i.2 = phi i32 [ %add82, %if.end90 ], [ %i.0, %if.else ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  br label %while.cond95, !dbg !280, !sourceFile !114, !mergedLineNum !281

while.cond95:                                     ; preds = %if.end138, %if.end94
  %i.3 = phi i32 [ %i.2, %if.end94 ], [ %i.4, %if.end138 ], !dbg !250, !sourceFile !114, !mergedLineNum !115
  %ccl_bufidx.1 = phi i32 [ %ccl_bufidx.0, %if.end94 ], [ %inc141, %if.end138 ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.1, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.3, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %inc = add nsw i32 %i.3, 1, !dbg !282, !sourceFile !114, !mergedLineNum !281
  call void @llvm.dbg.value(metadata i32 %inc, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom96 = sext i32 %inc to i64, !dbg !283, !sourceFile !114, !mergedLineNum !281
  %arrayidx97 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom96, !dbg !283, !sourceFile !114, !mergedLineNum !281
  %8 = load i8, i8* %arrayidx97, align 1, !dbg !283, !sourceFile !114, !mergedLineNum !281
  %conv98 = sext i8 %8 to i32, !dbg !283, !sourceFile !114, !mergedLineNum !281
  %cmp99 = icmp ne i32 %conv98, 93, !dbg !284, !sourceFile !114, !mergedLineNum !281
  br i1 %cmp99, label %land.rhs101, label %replicated.bb1, !dbg !285, !sourceFile !114, !mergedLineNum !286

land.rhs101:                                      ; preds = %while.cond95
  %idxprom102 = sext i32 %inc to i64, !dbg !287, !sourceFile !114, !mergedLineNum !286
  %arrayidx103 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom102, !dbg !287, !sourceFile !114, !mergedLineNum !286
  %9 = load i8, i8* %arrayidx103, align 1, !dbg !287, !sourceFile !114, !mergedLineNum !286
  %conv104 = sext i8 %9 to i32, !dbg !287, !sourceFile !114, !mergedLineNum !286
  %cmp105 = icmp ne i32 %conv104, 0, !dbg !288, !sourceFile !114, !mergedLineNum !286
  br label %land.end107, !sourceFile !114, !mergedLineNum !136

land.end107:                                      ; preds = %replicated.bb1, %land.rhs101
  %10 = phi i1 [ false, %replicated.bb1 ], [ %cmp105, %land.rhs101 ], !dbg !250, !sourceFile !114, !mergedLineNum !115
  br i1 %10, label %while.body108, label %while.end, !dbg !280, !sourceFile !114, !mergedLineNum !281

while.body108:                                    ; preds = %land.end107
  %idxprom109 = sext i32 %inc to i64, !dbg !289, !sourceFile !114, !mergedLineNum !292
  %arrayidx110 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom109, !dbg !289, !sourceFile !114, !mergedLineNum !292
  %11 = load i8, i8* %arrayidx110, align 1, !dbg !289, !sourceFile !114, !mergedLineNum !292
  %conv111 = sext i8 %11 to i32, !dbg !289, !sourceFile !114, !mergedLineNum !292
  %cmp112 = icmp eq i32 %conv111, 92, !dbg !293, !sourceFile !114, !mergedLineNum !292
  br i1 %cmp112, label %if.then114, label %if.else133, !dbg !294, !sourceFile !114, !mergedLineNum !292

if.then114:                                       ; preds = %while.body108
  %cmp115 = icmp sge i32 %ccl_bufidx.1, 39, !dbg !295, !sourceFile !114, !mergedLineNum !298
  br i1 %cmp115, label %if.then117, label %if.end118, !dbg !299, !sourceFile !114, !mergedLineNum !298

if.then117:                                       ; preds = %if.then114
  br label %return, !dbg !300, !sourceFile !114, !mergedLineNum !302

if.end118:                                        ; preds = %if.then114
  %add119 = add nsw i32 %inc, 1, !dbg !303, !sourceFile !114, !mergedLineNum !305
  %idxprom120 = sext i32 %add119 to i64, !dbg !306, !sourceFile !114, !mergedLineNum !305
  %arrayidx121 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom120, !dbg !306, !sourceFile !114, !mergedLineNum !305
  %12 = load i8, i8* %arrayidx121, align 1, !dbg !306, !sourceFile !114, !mergedLineNum !305
  %conv122 = sext i8 %12 to i32, !dbg !306, !sourceFile !114, !mergedLineNum !305
  %cmp123 = icmp eq i32 %conv122, 0, !dbg !307, !sourceFile !114, !mergedLineNum !305
  br i1 %cmp123, label %if.then125, label %if.end126, !dbg !308, !sourceFile !114, !mergedLineNum !305

if.then125:                                       ; preds = %if.end118
  br label %return, !dbg !309, !sourceFile !114, !mergedLineNum !311

if.end126:                                        ; preds = %if.end118
  %inc127 = add nsw i32 %inc, 1, !dbg !312, !sourceFile !114, !mergedLineNum !313
  call void @llvm.dbg.value(metadata i32 %inc127, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom128 = sext i32 %inc to i64, !dbg !314, !sourceFile !114, !mergedLineNum !313
  %arrayidx129 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom128, !dbg !314, !sourceFile !114, !mergedLineNum !313
  %13 = load i8, i8* %arrayidx129, align 1, !dbg !314, !sourceFile !114, !mergedLineNum !313
  %inc130 = add nsw i32 %ccl_bufidx.1, 1, !dbg !315, !sourceFile !114, !mergedLineNum !313
  call void @llvm.dbg.value(metadata i32 %inc130, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom131 = sext i32 %ccl_bufidx.1 to i64, !dbg !316, !sourceFile !114, !mergedLineNum !313
  %arrayidx132 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom131, !dbg !316, !sourceFile !114, !mergedLineNum !313
  store i8 %13, i8* %arrayidx132, align 1, !dbg !317, !sourceFile !114, !mergedLineNum !313
  br label %if.end138, !dbg !318, !sourceFile !114, !mergedLineNum !319

if.else133:                                       ; preds = %while.body108
  %cmp134 = icmp sge i32 %ccl_bufidx.1, 40, !dbg !320, !sourceFile !114, !mergedLineNum !322
  br i1 %cmp134, label %if.then136, label %if.end137, !dbg !323, !sourceFile !114, !mergedLineNum !322

if.then136:                                       ; preds = %if.else133
  br label %return, !dbg !324, !sourceFile !114, !mergedLineNum !326

if.end137:                                        ; preds = %if.else133
  br label %if.end138, !sourceFile !114, !mergedLineNum !136

if.end138:                                        ; preds = %if.end137, %if.end126
  %i.4 = phi i32 [ %inc127, %if.end126 ], [ %inc, %if.end137 ], !dbg !250, !sourceFile !114, !mergedLineNum !115
  %ccl_bufidx.2 = phi i32 [ %inc130, %if.end126 ], [ %ccl_bufidx.1, %if.end137 ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.2, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.4, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom139 = sext i32 %i.4 to i64, !dbg !327, !sourceFile !114, !mergedLineNum !328
  %arrayidx140 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom139, !dbg !327, !sourceFile !114, !mergedLineNum !328
  %14 = load i8, i8* %arrayidx140, align 1, !dbg !327, !sourceFile !114, !mergedLineNum !328
  %inc141 = add nsw i32 %ccl_bufidx.2, 1, !dbg !329, !sourceFile !114, !mergedLineNum !328
  call void @llvm.dbg.value(metadata i32 %inc141, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom142 = sext i32 %ccl_bufidx.2 to i64, !dbg !330, !sourceFile !114, !mergedLineNum !328
  %arrayidx143 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom142, !dbg !330, !sourceFile !114, !mergedLineNum !328
  store i8 %14, i8* %arrayidx143, align 1, !dbg !331, !sourceFile !114, !mergedLineNum !328
  br label %while.cond95, !dbg !280, !llvm.loop !332, !sourceFile !114, !mergedLineNum !281

while.end:                                        ; preds = %land.end107
  %cmp144 = icmp sge i32 %ccl_bufidx.1, 40, !dbg !335, !sourceFile !114, !mergedLineNum !337
  br i1 %cmp144, label %if.then146, label %if.end147, !dbg !338, !sourceFile !114, !mergedLineNum !337

if.then146:                                       ; preds = %while.end
  br label %return, !dbg !339, !sourceFile !114, !mergedLineNum !341

if.end147:                                        ; preds = %while.end
  %inc148 = add nsw i32 %ccl_bufidx.1, 1, !dbg !342, !sourceFile !114, !mergedLineNum !343
  call void @llvm.dbg.value(metadata i32 %inc148, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom149 = sext i32 %ccl_bufidx.1 to i64, !dbg !344, !sourceFile !114, !mergedLineNum !343
  %arrayidx150 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom149, !dbg !344, !sourceFile !114, !mergedLineNum !343
  store i8 0, i8* %arrayidx150, align 1, !dbg !345, !sourceFile !114, !mergedLineNum !343
  %idxprom151 = sext i32 %ccl_bufidx.0 to i64, !dbg !346, !sourceFile !114, !mergedLineNum !347
  %arrayidx152 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom151, !dbg !346, !sourceFile !114, !mergedLineNum !347
  %idxprom153 = sext i32 %j.0 to i64, !dbg !348, !sourceFile !114, !mergedLineNum !347
  %arrayidx154 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom153, !dbg !348, !sourceFile !114, !mergedLineNum !347
  %u155 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx154, i32 0, i32 1, !dbg !349, !sourceFile !114, !mergedLineNum !347
  %ccl = bitcast %union.anon* %u155 to i8**, !dbg !350, !sourceFile !114, !mergedLineNum !347
  store i8* %arrayidx152, i8** %ccl, align 8, !dbg !351, !sourceFile !114, !mergedLineNum !347
  br label %sw.epilog164, !dbg !352, !sourceFile !114, !mergedLineNum !353

sw.default156:                                    ; preds = %while.body
  %idxprom157 = sext i32 %j.0 to i64, !dbg !354, !sourceFile !114, !mergedLineNum !356
  %arrayidx158 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom157, !dbg !354, !sourceFile !114, !mergedLineNum !356
  %type159 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx158, i32 0, i32 0, !dbg !357, !sourceFile !114, !mergedLineNum !356
  store i8 7, i8* %type159, align 16, !dbg !358, !sourceFile !114, !mergedLineNum !356
  %idxprom160 = sext i32 %j.0 to i64, !dbg !359, !sourceFile !114, !mergedLineNum !360
  %arrayidx161 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom160, !dbg !359, !sourceFile !114, !mergedLineNum !360
  %u162 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx161, i32 0, i32 1, !dbg !361, !sourceFile !114, !mergedLineNum !360
  %ch163 = bitcast %union.anon* %u162 to i8*, !dbg !362, !sourceFile !114, !mergedLineNum !360
  store i8 %2, i8* %ch163, align 8, !dbg !363, !sourceFile !114, !mergedLineNum !360
  br label %sw.epilog164, !dbg !364, !sourceFile !114, !mergedLineNum !365

sw.epilog164:                                     ; preds = %sw.default156, %if.end147, %if.end, %sw.bb25, %sw.bb21, %sw.bb17, %sw.bb13, %sw.bb9, %sw.bb
  %i.5 = phi i32 [ %i.0, %sw.default156 ], [ %inc, %if.end147 ], [ %i.1, %if.end ], [ %i.0, %sw.bb25 ], [ %i.0, %sw.bb21 ], [ %i.0, %sw.bb17 ], [ %i.0, %sw.bb13 ], [ %i.0, %sw.bb9 ], [ %i.0, %sw.bb ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  %ccl_bufidx.3 = phi i32 [ %ccl_bufidx.0, %sw.default156 ], [ %inc148, %if.end147 ], [ %ccl_bufidx.0, %if.end ], [ %ccl_bufidx.0, %sw.bb25 ], [ %ccl_bufidx.0, %sw.bb21 ], [ %ccl_bufidx.0, %sw.bb17 ], [ %ccl_bufidx.0, %sw.bb13 ], [ %ccl_bufidx.0, %sw.bb9 ], [ %ccl_bufidx.0, %sw.bb ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.3, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.5, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom165 = sext i32 %i.5 to i64, !dbg !366, !sourceFile !114, !mergedLineNum !368
  %arrayidx166 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom165, !dbg !366, !sourceFile !114, !mergedLineNum !368
  %15 = load i8, i8* %arrayidx166, align 1, !dbg !366, !sourceFile !114, !mergedLineNum !368
  %conv167 = sext i8 %15 to i32, !dbg !366, !sourceFile !114, !mergedLineNum !368
  %cmp168 = icmp eq i32 %conv167, 0, !dbg !369, !sourceFile !114, !mergedLineNum !368
  br i1 %cmp168, label %if.then170, label %if.end171, !dbg !370, !sourceFile !114, !mergedLineNum !368

if.then170:                                       ; preds = %sw.epilog164
  br label %return, !dbg !371, !sourceFile !114, !mergedLineNum !373

if.end171:                                        ; preds = %sw.epilog164
  %add172 = add nsw i32 %i.5, 1, !dbg !374, !sourceFile !114, !mergedLineNum !375
  call void @llvm.dbg.value(metadata i32 %add172, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %add173 = add nsw i32 %j.0, 1, !dbg !376, !sourceFile !114, !mergedLineNum !377
  call void @llvm.dbg.value(metadata i32 %add173, metadata !126, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  br label %while.cond, !dbg !127, !llvm.loop !378, !sourceFile !114, !mergedLineNum !128

while.end174:                                     ; preds = %land.end
  %idxprom175 = sext i32 %j.0 to i64, !dbg !380, !sourceFile !114, !mergedLineNum !381
  %arrayidx176 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom175, !dbg !380, !sourceFile !114, !mergedLineNum !381
  %type177 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx176, i32 0, i32 0, !dbg !382, !sourceFile !114, !mergedLineNum !381
  store i8 0, i8* %type177, align 16, !dbg !383, !sourceFile !114, !mergedLineNum !381
  br label %return, !dbg !384, !sourceFile !114, !mergedLineNum !385

return:                                           ; preds = %while.end174, %if.then170, %if.then146, %if.then136, %if.then125, %if.then117, %if.then89
  %retval.0 = phi %struct.regex_t* [ null, %if.then170 ], [ null, %if.then89 ], [ null, %if.then117 ], [ null, %if.then125 ], [ null, %if.then136 ], [ null, %if.then146 ], [ getelementptr inbounds ([30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 0), %while.end174 ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  ret %struct.regex_t* %retval.0, !dbg !386, !sourceFile !114, !mergedLineNum !387

replicated.bb:                                    ; preds = %while.cond
  br label %land.end

replicated.bb1:                                   ; preds = %while.cond95
  br label %land.end107
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @re_matchp(%struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !388 {
entry:
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !391, metadata !DIExpression()), !dbg !392, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !393, metadata !DIExpression()), !dbg !392, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !394, metadata !DIExpression()), !dbg !392, !sourceFile !114, !mergedLineNum !115
  store i32 0, i32* %matchlength, align 4, !dbg !395, !sourceFile !114, !mergedLineNum !396
  %cmp = icmp ne %struct.regex_t* %pattern, null, !dbg !397, !sourceFile !114, !mergedLineNum !399
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %if.then, label %if.end18, !dbg !400, !sourceFile !114, !mergedLineNum !399

if.then:                                          ; preds = %entry
  %arrayidx = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 0, !dbg !401, !sourceFile !114, !mergedLineNum !404
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx, i32 0, i32 0, !dbg !405, !sourceFile !114, !mergedLineNum !404
  %0 = load i8, i8* %type, align 8, !dbg !405, !sourceFile !114, !mergedLineNum !404
  %conv = zext i8 %0 to i32, !dbg !401, !sourceFile !114, !mergedLineNum !404
  %cmp1 = icmp eq i32 %conv, 2, !dbg !406, !sourceFile !114, !mergedLineNum !404
  br i1 %cmp1, label %if.then3, label %if.else, !dbg !407, !sourceFile !114, !mergedLineNum !404

if.then3:                                         ; preds = %if.then
  %arrayidx4 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 1, !dbg !408, !sourceFile !114, !mergedLineNum !410
  %call = call i32 @matchpattern(%struct.regex_t* %arrayidx4, i8* %text, i32* %matchlength), !dbg !411, !sourceFile !114, !mergedLineNum !410
  %tobool = icmp ne i32 %call, 0, !dbg !412, !sourceFile !114, !mergedLineNum !410
  %1 = zext i1 %tobool to i64, !dbg !412, !sourceFile !114, !mergedLineNum !410
  %cond = select i1 %tobool, i32 0, i32 -1, !dbg !412, !sourceFile !114, !mergedLineNum !410
  br label %return, !dbg !413, !sourceFile !114, !mergedLineNum !410

if.else:                                          ; preds = %if.then
  call void @llvm.dbg.value(metadata i32 -1, metadata !414, metadata !DIExpression()), !dbg !416, !sourceFile !114, !mergedLineNum !115
  br label %do.body, !dbg !417, !sourceFile !114, !mergedLineNum !418

do.body:                                          ; preds = %do.cond, %if.else
  %text.addr.0 = phi i8* [ %text, %if.else ], [ %incdec.ptr, %do.cond ], !sourceFile !114, !mergedLineNum !136
  %idx.0 = phi i32 [ -1, %if.else ], [ %add, %do.cond ], !dbg !416, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %idx.0, metadata !414, metadata !DIExpression()), !dbg !416, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text.addr.0, metadata !393, metadata !DIExpression()), !dbg !392, !sourceFile !114, !mergedLineNum !115
  %add = add nsw i32 %idx.0, 1, !dbg !419, !sourceFile !114, !mergedLineNum !421
  call void @llvm.dbg.value(metadata i32 %add, metadata !414, metadata !DIExpression()), !dbg !416, !sourceFile !114, !mergedLineNum !115
  %call5 = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %text.addr.0, i32* %matchlength), !dbg !422, !sourceFile !114, !mergedLineNum !424
  %tobool6 = icmp ne i32 %call5, 0, !dbg !422, !sourceFile !114, !mergedLineNum !424
  br i1 %tobool6, label %if.then7, label %if.end13, !dbg !425, !sourceFile !114, !mergedLineNum !424

if.then7:                                         ; preds = %do.body
  %arrayidx8 = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !426, !sourceFile !114, !mergedLineNum !429
  %2 = load i8, i8* %arrayidx8, align 1, !dbg !426, !sourceFile !114, !mergedLineNum !429
  %conv9 = sext i8 %2 to i32, !dbg !426, !sourceFile !114, !mergedLineNum !429
  %cmp10 = icmp eq i32 %conv9, 0, !dbg !430, !sourceFile !114, !mergedLineNum !429
  br i1 %cmp10, label %if.then12, label %if.end, !dbg !431, !sourceFile !114, !mergedLineNum !429

if.then12:                                        ; preds = %if.then7
  br label %return, !dbg !432, !sourceFile !114, !mergedLineNum !433

if.end:                                           ; preds = %if.then7
  br label %return, !dbg !434, !sourceFile !114, !mergedLineNum !435

if.end13:                                         ; preds = %do.body
  br label %do.cond, !dbg !436, !sourceFile !114, !mergedLineNum !437

do.cond:                                          ; preds = %if.end13
  %incdec.ptr = getelementptr inbounds i8, i8* %text.addr.0, i32 1, !dbg !438, !sourceFile !114, !mergedLineNum !439
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !393, metadata !DIExpression()), !dbg !392, !sourceFile !114, !mergedLineNum !115
  %3 = load i8, i8* %text.addr.0, align 1, !dbg !440, !sourceFile !114, !mergedLineNum !439
  %conv14 = sext i8 %3 to i32, !dbg !440, !sourceFile !114, !mergedLineNum !439
  %cmp15 = icmp ne i32 %conv14, 0, !dbg !441, !sourceFile !114, !mergedLineNum !439
  br i1 %cmp15, label %do.body, label %do.end, !dbg !436, !llvm.loop !442, !sourceFile !114, !mergedLineNum !437

do.end:                                           ; preds = %do.cond
  br label %if.end17, !sourceFile !114, !mergedLineNum !136

if.end17:                                         ; preds = %do.end
  br label %if.end18, !dbg !444, !sourceFile !114, !mergedLineNum !445

if.end18:                                         ; preds = %if.end17, %entry
  br label %return, !dbg !446, !sourceFile !114, !mergedLineNum !447

return:                                           ; preds = %if.end18, %if.end, %if.then12, %if.then3
  %retval.0 = phi i32 [ %cond, %if.then3 ], [ -1, %if.then12 ], [ %add, %if.end ], [ -1, %if.end18 ], !dbg !392, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !448, !sourceFile !114, !mergedLineNum !449
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchpattern(%struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !450 {
entry:
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !454, metadata !DIExpression()), !dbg !455, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !456, metadata !DIExpression()), !dbg !455, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !457, metadata !DIExpression()), !dbg !455, !sourceFile !114, !mergedLineNum !115
  %0 = load i32, i32* %matchlength, align 4, !dbg !458, !sourceFile !114, !mergedLineNum !459
  call void @llvm.dbg.value(metadata i32 %0, metadata !460, metadata !DIExpression()), !dbg !455, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %do.body, !dbg !461, !sourceFile !114, !mergedLineNum !462

do.body:                                          ; preds = %land.end, %entry
  %text.addr.0 = phi i8* [ %text, %entry ], [ %text.addr.1, %land.end ], !sourceFile !114, !mergedLineNum !136
  %pattern.addr.0 = phi %struct.regex_t* [ %pattern, %entry ], [ %pattern.addr.1, %land.end ], !sourceFile !114, !mergedLineNum !136
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern.addr.0, metadata !454, metadata !DIExpression()), !dbg !455, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text.addr.0, metadata !456, metadata !DIExpression()), !dbg !455, !sourceFile !114, !mergedLineNum !115
  %arrayidx = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !463, !sourceFile !114, !mergedLineNum !466
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx, i32 0, i32 0, !dbg !467, !sourceFile !114, !mergedLineNum !466
  %1 = load i8, i8* %type, align 8, !dbg !467, !sourceFile !114, !mergedLineNum !466
  %conv = zext i8 %1 to i32, !dbg !463, !sourceFile !114, !mergedLineNum !466
  %cmp = icmp eq i32 %conv, 0, !dbg !468, !sourceFile !114, !mergedLineNum !466
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !469, !sourceFile !114, !mergedLineNum !466

lor.lhs.false:                                    ; preds = %do.body
  %arrayidx2 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 1, !dbg !470, !sourceFile !114, !mergedLineNum !466
  %type3 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx2, i32 0, i32 0, !dbg !471, !sourceFile !114, !mergedLineNum !466
  %2 = load i8, i8* %type3, align 8, !dbg !471, !sourceFile !114, !mergedLineNum !466
  %conv4 = zext i8 %2 to i32, !dbg !470, !sourceFile !114, !mergedLineNum !466
  %cmp5 = icmp eq i32 %conv4, 4, !dbg !472, !sourceFile !114, !mergedLineNum !466
  br i1 %cmp5, label %if.then, label %if.else, !dbg !473, !sourceFile !114, !mergedLineNum !466

if.then:                                          ; preds = %lor.lhs.false, %do.body
  %arrayidx7 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !474, !sourceFile !114, !mergedLineNum !476
  %arrayidx8 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 2, !dbg !477, !sourceFile !114, !mergedLineNum !476
  %3 = bitcast %struct.regex_t* %arrayidx7 to { i8, i8* }*, !dbg !478, !sourceFile !114, !mergedLineNum !476
  %4 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %3, i32 0, i32 0, !dbg !478, !sourceFile !114, !mergedLineNum !476
  %5 = load i8, i8* %4, align 8, !dbg !478, !sourceFile !114, !mergedLineNum !476
  %6 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %3, i32 0, i32 1, !dbg !478, !sourceFile !114, !mergedLineNum !476
  %7 = load i8*, i8** %6, align 8, !dbg !478, !sourceFile !114, !mergedLineNum !476
  %call = call i32 @matchquestion(i8 %5, i8* %7, %struct.regex_t* %arrayidx8, i8* %text.addr.0, i32* %matchlength), !dbg !478, !sourceFile !114, !mergedLineNum !476
  br label %return, !dbg !479, !sourceFile !114, !mergedLineNum !476

if.else:                                          ; preds = %lor.lhs.false
  %arrayidx9 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 1, !dbg !480, !sourceFile !114, !mergedLineNum !482
  %type10 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx9, i32 0, i32 0, !dbg !483, !sourceFile !114, !mergedLineNum !482
  %8 = load i8, i8* %type10, align 8, !dbg !483, !sourceFile !114, !mergedLineNum !482
  %conv11 = zext i8 %8 to i32, !dbg !480, !sourceFile !114, !mergedLineNum !482
  %cmp12 = icmp eq i32 %conv11, 5, !dbg !484, !sourceFile !114, !mergedLineNum !482
  br i1 %cmp12, label %if.then14, label %if.else18, !dbg !485, !sourceFile !114, !mergedLineNum !482

if.then14:                                        ; preds = %if.else
  %arrayidx15 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !486, !sourceFile !114, !mergedLineNum !488
  %arrayidx16 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 2, !dbg !489, !sourceFile !114, !mergedLineNum !488
  %9 = bitcast %struct.regex_t* %arrayidx15 to { i8, i8* }*, !dbg !490, !sourceFile !114, !mergedLineNum !488
  %10 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %9, i32 0, i32 0, !dbg !490, !sourceFile !114, !mergedLineNum !488
  %11 = load i8, i8* %10, align 8, !dbg !490, !sourceFile !114, !mergedLineNum !488
  %12 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %9, i32 0, i32 1, !dbg !490, !sourceFile !114, !mergedLineNum !488
  %13 = load i8*, i8** %12, align 8, !dbg !490, !sourceFile !114, !mergedLineNum !488
  %call17 = call i32 @matchstar(i8 %11, i8* %13, %struct.regex_t* %arrayidx16, i8* %text.addr.0, i32* %matchlength), !dbg !490, !sourceFile !114, !mergedLineNum !488
  br label %return, !dbg !491, !sourceFile !114, !mergedLineNum !488

if.else18:                                        ; preds = %if.else
  %arrayidx19 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 1, !dbg !492, !sourceFile !114, !mergedLineNum !494
  %type20 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx19, i32 0, i32 0, !dbg !495, !sourceFile !114, !mergedLineNum !494
  %14 = load i8, i8* %type20, align 8, !dbg !495, !sourceFile !114, !mergedLineNum !494
  %conv21 = zext i8 %14 to i32, !dbg !492, !sourceFile !114, !mergedLineNum !494
  %cmp22 = icmp eq i32 %conv21, 6, !dbg !496, !sourceFile !114, !mergedLineNum !494
  br i1 %cmp22, label %if.then24, label %if.else28, !dbg !497, !sourceFile !114, !mergedLineNum !494

if.then24:                                        ; preds = %if.else18
  %arrayidx25 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !498, !sourceFile !114, !mergedLineNum !500
  %arrayidx26 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 2, !dbg !501, !sourceFile !114, !mergedLineNum !500
  %15 = bitcast %struct.regex_t* %arrayidx25 to { i8, i8* }*, !dbg !502, !sourceFile !114, !mergedLineNum !500
  %16 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %15, i32 0, i32 0, !dbg !502, !sourceFile !114, !mergedLineNum !500
  %17 = load i8, i8* %16, align 8, !dbg !502, !sourceFile !114, !mergedLineNum !500
  %18 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %15, i32 0, i32 1, !dbg !502, !sourceFile !114, !mergedLineNum !500
  %19 = load i8*, i8** %18, align 8, !dbg !502, !sourceFile !114, !mergedLineNum !500
  %call27 = call i32 @matchplus(i8 %17, i8* %19, %struct.regex_t* %arrayidx26, i8* %text.addr.0, i32* %matchlength), !dbg !502, !sourceFile !114, !mergedLineNum !500
  br label %return, !dbg !503, !sourceFile !114, !mergedLineNum !500

if.else28:                                        ; preds = %if.else18
  %arrayidx29 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !504, !sourceFile !114, !mergedLineNum !506
  %type30 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx29, i32 0, i32 0, !dbg !507, !sourceFile !114, !mergedLineNum !506
  %20 = load i8, i8* %type30, align 8, !dbg !507, !sourceFile !114, !mergedLineNum !506
  %conv31 = zext i8 %20 to i32, !dbg !504, !sourceFile !114, !mergedLineNum !506
  %cmp32 = icmp eq i32 %conv31, 3, !dbg !508, !sourceFile !114, !mergedLineNum !506
  br i1 %cmp32, label %land.lhs.true, label %if.end, !dbg !509, !sourceFile !114, !mergedLineNum !506

land.lhs.true:                                    ; preds = %if.else28
  %arrayidx34 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 1, !dbg !510, !sourceFile !114, !mergedLineNum !506
  %type35 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx34, i32 0, i32 0, !dbg !511, !sourceFile !114, !mergedLineNum !506
  %21 = load i8, i8* %type35, align 8, !dbg !511, !sourceFile !114, !mergedLineNum !506
  %conv36 = zext i8 %21 to i32, !dbg !510, !sourceFile !114, !mergedLineNum !506
  %cmp37 = icmp eq i32 %conv36, 0, !dbg !512, !sourceFile !114, !mergedLineNum !506
  br i1 %cmp37, label %if.then39, label %if.end, !dbg !513, !sourceFile !114, !mergedLineNum !506

if.then39:                                        ; preds = %land.lhs.true
  %arrayidx40 = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !514, !sourceFile !114, !mergedLineNum !516
  %22 = load i8, i8* %arrayidx40, align 1, !dbg !514, !sourceFile !114, !mergedLineNum !516
  %conv41 = sext i8 %22 to i32, !dbg !514, !sourceFile !114, !mergedLineNum !516
  %cmp42 = icmp eq i32 %conv41, 0, !dbg !517, !sourceFile !114, !mergedLineNum !516
  %conv43 = zext i1 %cmp42 to i32, !dbg !517, !sourceFile !114, !mergedLineNum !516
  br label %return, !dbg !518, !sourceFile !114, !mergedLineNum !516

if.end:                                           ; preds = %land.lhs.true, %if.else28
  br label %if.end44, !sourceFile !114, !mergedLineNum !136

if.end44:                                         ; preds = %if.end
  br label %if.end45, !sourceFile !114, !mergedLineNum !136

if.end45:                                         ; preds = %if.end44
  br label %if.end46, !sourceFile !114, !mergedLineNum !136

if.end46:                                         ; preds = %if.end45
  %23 = load i32, i32* %matchlength, align 4, !dbg !519, !sourceFile !114, !mergedLineNum !520
  %inc = add nsw i32 %23, 1, !dbg !519, !sourceFile !114, !mergedLineNum !520
  store i32 %inc, i32* %matchlength, align 4, !dbg !519, !sourceFile !114, !mergedLineNum !520
  br label %do.cond, !dbg !521, !sourceFile !114, !mergedLineNum !522

do.cond:                                          ; preds = %if.end46
  %arrayidx47 = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !523, !sourceFile !114, !mergedLineNum !524
  %24 = load i8, i8* %arrayidx47, align 1, !dbg !523, !sourceFile !114, !mergedLineNum !524
  %conv48 = sext i8 %24 to i32, !dbg !523, !sourceFile !114, !mergedLineNum !524
  %cmp49 = icmp ne i32 %conv48, 0, !dbg !525, !sourceFile !114, !mergedLineNum !524
  br i1 %cmp49, label %land.rhs, label %land.end, !dbg !526, !sourceFile !114, !mergedLineNum !524

land.rhs:                                         ; preds = %do.cond
  %incdec.ptr = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i32 1, !dbg !527, !sourceFile !114, !mergedLineNum !524
  call void @llvm.dbg.value(metadata %struct.regex_t* %incdec.ptr, metadata !454, metadata !DIExpression()), !dbg !455, !sourceFile !114, !mergedLineNum !115
  %incdec.ptr51 = getelementptr inbounds i8, i8* %text.addr.0, i32 1, !dbg !528, !sourceFile !114, !mergedLineNum !524
  call void @llvm.dbg.value(metadata i8* %incdec.ptr51, metadata !456, metadata !DIExpression()), !dbg !455, !sourceFile !114, !mergedLineNum !115
  %25 = load i8, i8* %text.addr.0, align 1, !dbg !529, !sourceFile !114, !mergedLineNum !524
  %26 = bitcast %struct.regex_t* %pattern.addr.0 to { i8, i8* }*, !dbg !530, !sourceFile !114, !mergedLineNum !524
  %27 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %26, i32 0, i32 0, !dbg !530, !sourceFile !114, !mergedLineNum !524
  %28 = load i8, i8* %27, align 8, !dbg !530, !sourceFile !114, !mergedLineNum !524
  %29 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %26, i32 0, i32 1, !dbg !530, !sourceFile !114, !mergedLineNum !524
  %30 = load i8*, i8** %29, align 8, !dbg !530, !sourceFile !114, !mergedLineNum !524
  %call52 = call i32 @matchone(i8 %28, i8* %30, i8 signext %25), !dbg !530, !sourceFile !114, !mergedLineNum !524
  %tobool = icmp ne i32 %call52, 0, !dbg !526, !sourceFile !114, !mergedLineNum !524
  br label %land.end, !sourceFile !114, !mergedLineNum !136

land.end:                                         ; preds = %land.rhs, %do.cond
  %text.addr.1 = phi i8* [ %incdec.ptr51, %land.rhs ], [ %text.addr.0, %do.cond ], !sourceFile !114, !mergedLineNum !136
  %pattern.addr.1 = phi %struct.regex_t* [ %incdec.ptr, %land.rhs ], [ %pattern.addr.0, %do.cond ], !sourceFile !114, !mergedLineNum !136
  %31 = phi i1 [ false, %do.cond ], [ %tobool, %land.rhs ], !dbg !455, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern.addr.1, metadata !454, metadata !DIExpression()), !dbg !455, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text.addr.1, metadata !456, metadata !DIExpression()), !dbg !455, !sourceFile !114, !mergedLineNum !115
  br i1 %31, label %do.body, label %do.end, !dbg !521, !llvm.loop !531, !sourceFile !114, !mergedLineNum !522

do.end:                                           ; preds = %land.end
  store i32 %0, i32* %matchlength, align 4, !dbg !533, !sourceFile !114, !mergedLineNum !534
  br label %return, !dbg !535, !sourceFile !114, !mergedLineNum !536

return:                                           ; preds = %do.end, %if.then39, %if.then24, %if.then14, %if.then
  %retval.0 = phi i32 [ %call, %if.then ], [ %call17, %if.then14 ], [ %call27, %if.then24 ], [ %conv43, %if.then39 ], [ 0, %do.end ], !dbg !455, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !537, !sourceFile !114, !mergedLineNum !538
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchquestion(i8 %p.coerce0, i8* %p.coerce1, %struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !539 {
entry:
  %p = alloca %struct.regex_t, align 8, !sourceFile !114, !mergedLineNum !136
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*, !sourceFile !114, !mergedLineNum !136
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0, !sourceFile !114, !mergedLineNum !136
  store i8 %p.coerce0, i8* %1, align 8, !sourceFile !114, !mergedLineNum !136
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1, !sourceFile !114, !mergedLineNum !136
  store i8* %p.coerce1, i8** %2, align 8, !sourceFile !114, !mergedLineNum !136
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !542, metadata !DIExpression()), !dbg !543, !sourceFile !114, !mergedLineNum !544
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !545, metadata !DIExpression()), !dbg !546, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !547, metadata !DIExpression()), !dbg !546, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !548, metadata !DIExpression()), !dbg !546, !sourceFile !114, !mergedLineNum !115
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 0, !dbg !549, !sourceFile !114, !mergedLineNum !551
  %3 = load i8, i8* %type, align 8, !dbg !549, !sourceFile !114, !mergedLineNum !551
  %conv = zext i8 %3 to i32, !dbg !552, !sourceFile !114, !mergedLineNum !551
  %cmp = icmp eq i32 %conv, 0, !dbg !553, !sourceFile !114, !mergedLineNum !551
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %if.then, label %if.end, !dbg !554, !sourceFile !114, !mergedLineNum !551

if.then:                                          ; preds = %entry
  br label %return, !dbg !555, !sourceFile !114, !mergedLineNum !556

if.end:                                           ; preds = %entry
  %call = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %text, i32* %matchlength), !dbg !557, !sourceFile !114, !mergedLineNum !559
  %tobool = icmp ne i32 %call, 0, !dbg !557, !sourceFile !114, !mergedLineNum !559
  br i1 %tobool, label %if.then2, label %if.end3, !dbg !560, !sourceFile !114, !mergedLineNum !559

if.then2:                                         ; preds = %if.end
  br label %return, !dbg !561, !sourceFile !114, !mergedLineNum !562

if.end3:                                          ; preds = %if.end
  %4 = load i8, i8* %text, align 1, !dbg !563, !sourceFile !114, !mergedLineNum !565
  %conv4 = sext i8 %4 to i32, !dbg !563, !sourceFile !114, !mergedLineNum !565
  %tobool5 = icmp ne i32 %conv4, 0, !dbg !563, !sourceFile !114, !mergedLineNum !565
  br i1 %tobool5, label %land.lhs.true, label %if.end13, !dbg !566, !sourceFile !114, !mergedLineNum !565

land.lhs.true:                                    ; preds = %if.end3
  %incdec.ptr = getelementptr inbounds i8, i8* %text, i32 1, !dbg !567, !sourceFile !114, !mergedLineNum !565
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !547, metadata !DIExpression()), !dbg !546, !sourceFile !114, !mergedLineNum !115
  %5 = load i8, i8* %text, align 1, !dbg !568, !sourceFile !114, !mergedLineNum !565
  %6 = bitcast %struct.regex_t* %p to { i8, i8* }*, !dbg !569, !sourceFile !114, !mergedLineNum !565
  %7 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %6, i32 0, i32 0, !dbg !569, !sourceFile !114, !mergedLineNum !565
  %8 = load i8, i8* %7, align 8, !dbg !569, !sourceFile !114, !mergedLineNum !565
  %9 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %6, i32 0, i32 1, !dbg !569, !sourceFile !114, !mergedLineNum !565
  %10 = load i8*, i8** %9, align 8, !dbg !569, !sourceFile !114, !mergedLineNum !565
  %call6 = call i32 @matchone(i8 %8, i8* %10, i8 signext %5), !dbg !569, !sourceFile !114, !mergedLineNum !565
  %tobool7 = icmp ne i32 %call6, 0, !dbg !569, !sourceFile !114, !mergedLineNum !565
  br i1 %tobool7, label %if.then8, label %if.end13, !dbg !570, !sourceFile !114, !mergedLineNum !565

if.then8:                                         ; preds = %land.lhs.true
  %call9 = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %incdec.ptr, i32* %matchlength), !dbg !571, !sourceFile !114, !mergedLineNum !574
  %tobool10 = icmp ne i32 %call9, 0, !dbg !571, !sourceFile !114, !mergedLineNum !574
  br i1 %tobool10, label %if.then11, label %if.end12, !dbg !575, !sourceFile !114, !mergedLineNum !574

if.then11:                                        ; preds = %if.then8
  %11 = load i32, i32* %matchlength, align 4, !dbg !576, !sourceFile !114, !mergedLineNum !578
  %inc = add nsw i32 %11, 1, !dbg !576, !sourceFile !114, !mergedLineNum !578
  store i32 %inc, i32* %matchlength, align 4, !dbg !576, !sourceFile !114, !mergedLineNum !578
  br label %return, !dbg !579, !sourceFile !114, !mergedLineNum !580

if.end12:                                         ; preds = %if.then8
  br label %if.end13, !dbg !581, !sourceFile !114, !mergedLineNum !582

if.end13:                                         ; preds = %if.end12, %land.lhs.true, %if.end3
  br label %return, !dbg !583, !sourceFile !114, !mergedLineNum !584

return:                                           ; preds = %if.end13, %if.then11, %if.then2, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 1, %if.then2 ], [ 1, %if.then11 ], [ 0, %if.end13 ], !dbg !546, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !585, !sourceFile !114, !mergedLineNum !586
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchstar(i8 %p.coerce0, i8* %p.coerce1, %struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !587 {
entry:
  %p = alloca %struct.regex_t, align 8, !sourceFile !114, !mergedLineNum !136
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*, !sourceFile !114, !mergedLineNum !136
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0, !sourceFile !114, !mergedLineNum !136
  store i8 %p.coerce0, i8* %1, align 8, !sourceFile !114, !mergedLineNum !136
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1, !sourceFile !114, !mergedLineNum !136
  store i8* %p.coerce1, i8** %2, align 8, !sourceFile !114, !mergedLineNum !136
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !588, metadata !DIExpression()), !dbg !589, !sourceFile !114, !mergedLineNum !590
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !591, metadata !DIExpression()), !dbg !592, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !593, metadata !DIExpression()), !dbg !592, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !594, metadata !DIExpression()), !dbg !592, !sourceFile !114, !mergedLineNum !115
  %3 = load i32, i32* %matchlength, align 4, !dbg !595, !sourceFile !114, !mergedLineNum !596
  call void @llvm.dbg.value(metadata i32 %3, metadata !597, metadata !DIExpression()), !dbg !592, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !598, metadata !DIExpression()), !dbg !592, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %while.cond, !dbg !599, !sourceFile !114, !mergedLineNum !600

while.cond:                                       ; preds = %while.body, %entry
  %text.addr.0 = phi i8* [ %text, %entry ], [ %incdec.ptr, %while.body ], !sourceFile !114, !mergedLineNum !136
  call void @llvm.dbg.value(metadata i8* %text.addr.0, metadata !593, metadata !DIExpression()), !dbg !592, !sourceFile !114, !mergedLineNum !115
  %arrayidx = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !601, !sourceFile !114, !mergedLineNum !600
  %4 = load i8, i8* %arrayidx, align 1, !dbg !601, !sourceFile !114, !mergedLineNum !600
  %conv = sext i8 %4 to i32, !dbg !601, !sourceFile !114, !mergedLineNum !600
  %cmp = icmp ne i32 %conv, 0, !dbg !602, !sourceFile !114, !mergedLineNum !600
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !603, !sourceFile !114, !mergedLineNum !600

land.rhs:                                         ; preds = %while.cond
  %5 = load i8, i8* %text.addr.0, align 1, !dbg !604, !sourceFile !114, !mergedLineNum !600
  %6 = bitcast %struct.regex_t* %p to { i8, i8* }*, !dbg !605, !sourceFile !114, !mergedLineNum !600
  %7 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %6, i32 0, i32 0, !dbg !605, !sourceFile !114, !mergedLineNum !600
  %8 = load i8, i8* %7, align 8, !dbg !605, !sourceFile !114, !mergedLineNum !600
  %9 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %6, i32 0, i32 1, !dbg !605, !sourceFile !114, !mergedLineNum !600
  %10 = load i8*, i8** %9, align 8, !dbg !605, !sourceFile !114, !mergedLineNum !600
  %call = call i32 @matchone(i8 %8, i8* %10, i8 signext %5), !dbg !605, !sourceFile !114, !mergedLineNum !600
  %tobool = icmp ne i32 %call, 0, !dbg !603, !sourceFile !114, !mergedLineNum !600
  br label %land.end, !sourceFile !114, !mergedLineNum !136

land.end:                                         ; preds = %land.rhs, %while.cond
  %11 = phi i1 [ false, %while.cond ], [ %tobool, %land.rhs ], !dbg !592, !sourceFile !114, !mergedLineNum !115
  br i1 %11, label %while.body, label %while.end, !dbg !599, !sourceFile !114, !mergedLineNum !600

while.body:                                       ; preds = %land.end
  %incdec.ptr = getelementptr inbounds i8, i8* %text.addr.0, i32 1, !dbg !606, !sourceFile !114, !mergedLineNum !608
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !593, metadata !DIExpression()), !dbg !592, !sourceFile !114, !mergedLineNum !115
  %12 = load i32, i32* %matchlength, align 4, !dbg !609, !sourceFile !114, !mergedLineNum !610
  %inc = add nsw i32 %12, 1, !dbg !609, !sourceFile !114, !mergedLineNum !610
  store i32 %inc, i32* %matchlength, align 4, !dbg !609, !sourceFile !114, !mergedLineNum !610
  br label %while.cond, !dbg !599, !llvm.loop !611, !sourceFile !114, !mergedLineNum !600

while.end:                                        ; preds = %land.end
  br label %while.cond2, !dbg !613, !sourceFile !114, !mergedLineNum !614

while.cond2:                                      ; preds = %if.end, %while.end
  %text.addr.1 = phi i8* [ %text.addr.0, %while.end ], [ %incdec.ptr6, %if.end ], !sourceFile !114, !mergedLineNum !136
  call void @llvm.dbg.value(metadata i8* %text.addr.1, metadata !593, metadata !DIExpression()), !dbg !592, !sourceFile !114, !mergedLineNum !115
  %cmp3 = icmp uge i8* %text.addr.1, %text, !dbg !615, !sourceFile !114, !mergedLineNum !614
  br i1 %cmp3, label %while.body5, label %while.end9, !dbg !613, !sourceFile !114, !mergedLineNum !614

while.body5:                                      ; preds = %while.cond2
  %incdec.ptr6 = getelementptr inbounds i8, i8* %text.addr.1, i32 -1, !dbg !616, !sourceFile !114, !mergedLineNum !619
  call void @llvm.dbg.value(metadata i8* %incdec.ptr6, metadata !593, metadata !DIExpression()), !dbg !592, !sourceFile !114, !mergedLineNum !115
  %call7 = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %text.addr.1, i32* %matchlength), !dbg !620, !sourceFile !114, !mergedLineNum !619
  %tobool8 = icmp ne i32 %call7, 0, !dbg !620, !sourceFile !114, !mergedLineNum !619
  br i1 %tobool8, label %if.then, label %if.end, !dbg !621, !sourceFile !114, !mergedLineNum !619

if.then:                                          ; preds = %while.body5
  br label %return, !dbg !622, !sourceFile !114, !mergedLineNum !623

if.end:                                           ; preds = %while.body5
  %13 = load i32, i32* %matchlength, align 4, !dbg !624, !sourceFile !114, !mergedLineNum !625
  %dec = add nsw i32 %13, -1, !dbg !624, !sourceFile !114, !mergedLineNum !625
  store i32 %dec, i32* %matchlength, align 4, !dbg !624, !sourceFile !114, !mergedLineNum !625
  br label %while.cond2, !dbg !613, !llvm.loop !626, !sourceFile !114, !mergedLineNum !614

while.end9:                                       ; preds = %while.cond2
  store i32 %3, i32* %matchlength, align 4, !dbg !628, !sourceFile !114, !mergedLineNum !629
  br label %return, !dbg !630, !sourceFile !114, !mergedLineNum !631

return:                                           ; preds = %while.end9, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 0, %while.end9 ], !dbg !592, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !632, !sourceFile !114, !mergedLineNum !633
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchplus(i8 %p.coerce0, i8* %p.coerce1, %struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !634 {
entry:
  %p = alloca %struct.regex_t, align 8, !sourceFile !114, !mergedLineNum !136
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*, !sourceFile !114, !mergedLineNum !136
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0, !sourceFile !114, !mergedLineNum !136
  store i8 %p.coerce0, i8* %1, align 8, !sourceFile !114, !mergedLineNum !136
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1, !sourceFile !114, !mergedLineNum !136
  store i8* %p.coerce1, i8** %2, align 8, !sourceFile !114, !mergedLineNum !136
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !635, metadata !DIExpression()), !dbg !636, !sourceFile !114, !mergedLineNum !637
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !638, metadata !DIExpression()), !dbg !639, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !640, metadata !DIExpression()), !dbg !639, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !641, metadata !DIExpression()), !dbg !639, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !642, metadata !DIExpression()), !dbg !639, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %while.cond, !dbg !643, !sourceFile !114, !mergedLineNum !644

while.cond:                                       ; preds = %while.body, %entry
  %text.addr.0 = phi i8* [ %text, %entry ], [ %incdec.ptr, %while.body ], !sourceFile !114, !mergedLineNum !136
  call void @llvm.dbg.value(metadata i8* %text.addr.0, metadata !640, metadata !DIExpression()), !dbg !639, !sourceFile !114, !mergedLineNum !115
  %arrayidx = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !645, !sourceFile !114, !mergedLineNum !644
  %3 = load i8, i8* %arrayidx, align 1, !dbg !645, !sourceFile !114, !mergedLineNum !644
  %conv = sext i8 %3 to i32, !dbg !645, !sourceFile !114, !mergedLineNum !644
  %cmp = icmp ne i32 %conv, 0, !dbg !646, !sourceFile !114, !mergedLineNum !644
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !647, !sourceFile !114, !mergedLineNum !644

land.rhs:                                         ; preds = %while.cond
  %4 = load i8, i8* %text.addr.0, align 1, !dbg !648, !sourceFile !114, !mergedLineNum !644
  %5 = bitcast %struct.regex_t* %p to { i8, i8* }*, !dbg !649, !sourceFile !114, !mergedLineNum !644
  %6 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %5, i32 0, i32 0, !dbg !649, !sourceFile !114, !mergedLineNum !644
  %7 = load i8, i8* %6, align 8, !dbg !649, !sourceFile !114, !mergedLineNum !644
  %8 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %5, i32 0, i32 1, !dbg !649, !sourceFile !114, !mergedLineNum !644
  %9 = load i8*, i8** %8, align 8, !dbg !649, !sourceFile !114, !mergedLineNum !644
  %call = call i32 @matchone(i8 %7, i8* %9, i8 signext %4), !dbg !649, !sourceFile !114, !mergedLineNum !644
  %tobool = icmp ne i32 %call, 0, !dbg !647, !sourceFile !114, !mergedLineNum !644
  br label %land.end, !sourceFile !114, !mergedLineNum !136

land.end:                                         ; preds = %land.rhs, %while.cond
  %10 = phi i1 [ false, %while.cond ], [ %tobool, %land.rhs ], !dbg !639, !sourceFile !114, !mergedLineNum !115
  br i1 %10, label %while.body, label %while.end, !dbg !643, !sourceFile !114, !mergedLineNum !644

while.body:                                       ; preds = %land.end
  %incdec.ptr = getelementptr inbounds i8, i8* %text.addr.0, i32 1, !dbg !650, !sourceFile !114, !mergedLineNum !652
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !640, metadata !DIExpression()), !dbg !639, !sourceFile !114, !mergedLineNum !115
  %11 = load i32, i32* %matchlength, align 4, !dbg !653, !sourceFile !114, !mergedLineNum !654
  %inc = add nsw i32 %11, 1, !dbg !653, !sourceFile !114, !mergedLineNum !654
  store i32 %inc, i32* %matchlength, align 4, !dbg !653, !sourceFile !114, !mergedLineNum !654
  br label %while.cond, !dbg !643, !llvm.loop !655, !sourceFile !114, !mergedLineNum !644

while.end:                                        ; preds = %land.end
  br label %while.cond2, !dbg !657, !sourceFile !114, !mergedLineNum !658

while.cond2:                                      ; preds = %if.end, %while.end
  %text.addr.1 = phi i8* [ %text.addr.0, %while.end ], [ %incdec.ptr6, %if.end ], !sourceFile !114, !mergedLineNum !136
  call void @llvm.dbg.value(metadata i8* %text.addr.1, metadata !640, metadata !DIExpression()), !dbg !639, !sourceFile !114, !mergedLineNum !115
  %cmp3 = icmp ugt i8* %text.addr.1, %text, !dbg !659, !sourceFile !114, !mergedLineNum !658
  br i1 %cmp3, label %while.body5, label %while.end9, !dbg !657, !sourceFile !114, !mergedLineNum !658

while.body5:                                      ; preds = %while.cond2
  %incdec.ptr6 = getelementptr inbounds i8, i8* %text.addr.1, i32 -1, !dbg !660, !sourceFile !114, !mergedLineNum !663
  call void @llvm.dbg.value(metadata i8* %incdec.ptr6, metadata !640, metadata !DIExpression()), !dbg !639, !sourceFile !114, !mergedLineNum !115
  %call7 = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %text.addr.1, i32* %matchlength), !dbg !664, !sourceFile !114, !mergedLineNum !663
  %tobool8 = icmp ne i32 %call7, 0, !dbg !664, !sourceFile !114, !mergedLineNum !663
  br i1 %tobool8, label %if.then, label %if.end, !dbg !665, !sourceFile !114, !mergedLineNum !663

if.then:                                          ; preds = %while.body5
  br label %return, !dbg !666, !sourceFile !114, !mergedLineNum !667

if.end:                                           ; preds = %while.body5
  %12 = load i32, i32* %matchlength, align 4, !dbg !668, !sourceFile !114, !mergedLineNum !669
  %dec = add nsw i32 %12, -1, !dbg !668, !sourceFile !114, !mergedLineNum !669
  store i32 %dec, i32* %matchlength, align 4, !dbg !668, !sourceFile !114, !mergedLineNum !669
  br label %while.cond2, !dbg !657, !llvm.loop !670, !sourceFile !114, !mergedLineNum !658

while.end9:                                       ; preds = %while.cond2
  br label %return, !dbg !672, !sourceFile !114, !mergedLineNum !673

return:                                           ; preds = %while.end9, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 0, %while.end9 ], !dbg !639, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !674, !sourceFile !114, !mergedLineNum !675
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchone(i8 %p.coerce0, i8* %p.coerce1, i8 signext %c) #0 !dbg !676 {
entry:
  %p = alloca %struct.regex_t, align 8, !sourceFile !114, !mergedLineNum !136
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*, !sourceFile !114, !mergedLineNum !136
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0, !sourceFile !114, !mergedLineNum !136
  store i8 %p.coerce0, i8* %1, align 8, !sourceFile !114, !mergedLineNum !136
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1, !sourceFile !114, !mergedLineNum !136
  store i8* %p.coerce1, i8** %2, align 8, !sourceFile !114, !mergedLineNum !136
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !679, metadata !DIExpression()), !dbg !680, !sourceFile !114, !mergedLineNum !681
  call void @llvm.dbg.value(metadata i8 %c, metadata !682, metadata !DIExpression()), !dbg !683, !sourceFile !114, !mergedLineNum !115
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 0, !dbg !684, !sourceFile !114, !mergedLineNum !685
  %3 = load i8, i8* %type, align 8, !dbg !684, !sourceFile !114, !mergedLineNum !685
  %conv = zext i8 %3 to i32, !dbg !686, !sourceFile !114, !mergedLineNum !685
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  switch i32 %conv, label %sw.default [
    i32 1, label %sw.bb
    i32 8, label %sw.bb1
    i32 9, label %sw.bb3
    i32 10, label %sw.bb7
    i32 11, label %sw.bb9
    i32 12, label %sw.bb14
    i32 13, label %sw.bb16
    i32 14, label %sw.bb21
    i32 15, label %sw.bb23
  ], !dbg !687, !sourceFile !114, !mergedLineNum !685

sw.bb:                                            ; preds = %entry
  %call = call i32 @matchdot(i8 signext %c), !dbg !688, !sourceFile !114, !mergedLineNum !690
  br label %return, !dbg !691, !sourceFile !114, !mergedLineNum !690

sw.bb1:                                           ; preds = %entry
  %u = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 1, !dbg !692, !sourceFile !114, !mergedLineNum !693
  %ccl = bitcast %union.anon* %u to i8**, !dbg !694, !sourceFile !114, !mergedLineNum !693
  %4 = load i8*, i8** %ccl, align 8, !dbg !694, !sourceFile !114, !mergedLineNum !693
  %call2 = call i32 @matchcharclass(i8 signext %c, i8* %4), !dbg !695, !sourceFile !114, !mergedLineNum !693
  br label %return, !dbg !696, !sourceFile !114, !mergedLineNum !693

sw.bb3:                                           ; preds = %entry
  %u4 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 1, !dbg !697, !sourceFile !114, !mergedLineNum !698
  %ccl5 = bitcast %union.anon* %u4 to i8**, !dbg !699, !sourceFile !114, !mergedLineNum !698
  %5 = load i8*, i8** %ccl5, align 8, !dbg !699, !sourceFile !114, !mergedLineNum !698
  %call6 = call i32 @matchcharclass(i8 signext %c, i8* %5), !dbg !700, !sourceFile !114, !mergedLineNum !698
  %tobool = icmp ne i32 %call6, 0, !dbg !701, !sourceFile !114, !mergedLineNum !698
  %lnot = xor i1 %tobool, true, !dbg !701, !sourceFile !114, !mergedLineNum !698
  %lnot.ext = zext i1 %lnot to i32, !dbg !701, !sourceFile !114, !mergedLineNum !698
  br label %return, !dbg !702, !sourceFile !114, !mergedLineNum !698

sw.bb7:                                           ; preds = %entry
  %call8 = call i32 @matchdigit(i8 signext %c), !dbg !703, !sourceFile !114, !mergedLineNum !704
  br label %return, !dbg !705, !sourceFile !114, !mergedLineNum !704

sw.bb9:                                           ; preds = %entry
  %call10 = call i32 @matchdigit(i8 signext %c), !dbg !706, !sourceFile !114, !mergedLineNum !707
  %tobool11 = icmp ne i32 %call10, 0, !dbg !708, !sourceFile !114, !mergedLineNum !707
  %lnot12 = xor i1 %tobool11, true, !dbg !708, !sourceFile !114, !mergedLineNum !707
  %lnot.ext13 = zext i1 %lnot12 to i32, !dbg !708, !sourceFile !114, !mergedLineNum !707
  br label %return, !dbg !709, !sourceFile !114, !mergedLineNum !707

sw.bb14:                                          ; preds = %entry
  %call15 = call i32 @matchalphanum(i8 signext %c), !dbg !710, !sourceFile !114, !mergedLineNum !711
  br label %return, !dbg !712, !sourceFile !114, !mergedLineNum !711

sw.bb16:                                          ; preds = %entry
  %call17 = call i32 @matchalphanum(i8 signext %c), !dbg !713, !sourceFile !114, !mergedLineNum !714
  %tobool18 = icmp ne i32 %call17, 0, !dbg !715, !sourceFile !114, !mergedLineNum !714
  %lnot19 = xor i1 %tobool18, true, !dbg !715, !sourceFile !114, !mergedLineNum !714
  %lnot.ext20 = zext i1 %lnot19 to i32, !dbg !715, !sourceFile !114, !mergedLineNum !714
  br label %return, !dbg !716, !sourceFile !114, !mergedLineNum !714

sw.bb21:                                          ; preds = %entry
  %call22 = call i32 @matchwhitespace(i8 signext %c), !dbg !717, !sourceFile !114, !mergedLineNum !718
  br label %return, !dbg !719, !sourceFile !114, !mergedLineNum !718

sw.bb23:                                          ; preds = %entry
  %call24 = call i32 @matchwhitespace(i8 signext %c), !dbg !720, !sourceFile !114, !mergedLineNum !721
  %tobool25 = icmp ne i32 %call24, 0, !dbg !722, !sourceFile !114, !mergedLineNum !721
  %lnot26 = xor i1 %tobool25, true, !dbg !722, !sourceFile !114, !mergedLineNum !721
  %lnot.ext27 = zext i1 %lnot26 to i32, !dbg !722, !sourceFile !114, !mergedLineNum !721
  br label %return, !dbg !723, !sourceFile !114, !mergedLineNum !721

sw.default:                                       ; preds = %entry
  %u28 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 1, !dbg !724, !sourceFile !114, !mergedLineNum !725
  %ch = bitcast %union.anon* %u28 to i8*, !dbg !726, !sourceFile !114, !mergedLineNum !725
  %6 = load i8, i8* %ch, align 8, !dbg !726, !sourceFile !114, !mergedLineNum !725
  %conv29 = zext i8 %6 to i32, !dbg !727, !sourceFile !114, !mergedLineNum !725
  %conv30 = sext i8 %c to i32, !dbg !728, !sourceFile !114, !mergedLineNum !725
  %cmp = icmp eq i32 %conv29, %conv30, !dbg !729, !sourceFile !114, !mergedLineNum !725
  %conv31 = zext i1 %cmp to i32, !dbg !729, !sourceFile !114, !mergedLineNum !725
  br label %return, !dbg !730, !sourceFile !114, !mergedLineNum !725

return:                                           ; preds = %sw.default, %sw.bb23, %sw.bb21, %sw.bb16, %sw.bb14, %sw.bb9, %sw.bb7, %sw.bb3, %sw.bb1, %sw.bb
  %retval.0 = phi i32 [ %conv31, %sw.default ], [ %lnot.ext27, %sw.bb23 ], [ %call22, %sw.bb21 ], [ %lnot.ext20, %sw.bb16 ], [ %call15, %sw.bb14 ], [ %lnot.ext13, %sw.bb9 ], [ %call8, %sw.bb7 ], [ %lnot.ext, %sw.bb3 ], [ %call2, %sw.bb1 ], [ %call, %sw.bb ], !dbg !731, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !732, !sourceFile !114, !mergedLineNum !733
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchdot(i8 signext %c) #0 !dbg !734 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !737, metadata !DIExpression()), !dbg !738, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 1, !dbg !739, !sourceFile !114, !mergedLineNum !740
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchcharclass(i8 signext %c, i8* %str) #0 !dbg !741 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !744, metadata !DIExpression()), !dbg !745, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %str, metadata !746, metadata !DIExpression()), !dbg !745, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %do.body, !dbg !747, !sourceFile !114, !mergedLineNum !748

do.body:                                          ; preds = %do.cond, %entry
  %str.addr.0 = phi i8* [ %str, %entry ], [ %incdec.ptr, %do.cond ], !sourceFile !114, !mergedLineNum !136
  call void @llvm.dbg.value(metadata i8* %str.addr.0, metadata !746, metadata !DIExpression()), !dbg !745, !sourceFile !114, !mergedLineNum !115
  %call = call i32 @matchrange(i8 signext %c, i8* %str.addr.0), !dbg !749, !sourceFile !114, !mergedLineNum !752
  %tobool = icmp ne i32 %call, 0, !dbg !749, !sourceFile !114, !mergedLineNum !752
  br i1 %tobool, label %if.then, label %if.else, !dbg !753, !sourceFile !114, !mergedLineNum !752

if.then:                                          ; preds = %do.body
  br label %return, !dbg !754, !sourceFile !114, !mergedLineNum !756

if.else:                                          ; preds = %do.body
  %arrayidx = getelementptr inbounds i8, i8* %str.addr.0, i64 0, !dbg !757, !sourceFile !114, !mergedLineNum !759
  %0 = load i8, i8* %arrayidx, align 1, !dbg !757, !sourceFile !114, !mergedLineNum !759
  %conv = sext i8 %0 to i32, !dbg !757, !sourceFile !114, !mergedLineNum !759
  %cmp = icmp eq i32 %conv, 92, !dbg !760, !sourceFile !114, !mergedLineNum !759
  br i1 %cmp, label %if.then2, label %if.else16, !dbg !761, !sourceFile !114, !mergedLineNum !759

if.then2:                                         ; preds = %if.else
  %add.ptr = getelementptr inbounds i8, i8* %str.addr.0, i64 1, !dbg !762, !sourceFile !114, !mergedLineNum !764
  call void @llvm.dbg.value(metadata i8* %add.ptr, metadata !746, metadata !DIExpression()), !dbg !745, !sourceFile !114, !mergedLineNum !115
  %call3 = call i32 @matchmetachar(i8 signext %c, i8* %add.ptr), !dbg !765, !sourceFile !114, !mergedLineNum !767
  %tobool4 = icmp ne i32 %call3, 0, !dbg !765, !sourceFile !114, !mergedLineNum !767
  br i1 %tobool4, label %if.then5, label %if.else6, !dbg !768, !sourceFile !114, !mergedLineNum !767

if.then5:                                         ; preds = %if.then2
  br label %return, !dbg !769, !sourceFile !114, !mergedLineNum !771

if.else6:                                         ; preds = %if.then2
  %conv7 = sext i8 %c to i32, !dbg !772, !sourceFile !114, !mergedLineNum !774
  %arrayidx8 = getelementptr inbounds i8, i8* %add.ptr, i64 0, !dbg !775, !sourceFile !114, !mergedLineNum !774
  %1 = load i8, i8* %arrayidx8, align 1, !dbg !775, !sourceFile !114, !mergedLineNum !774
  %conv9 = sext i8 %1 to i32, !dbg !775, !sourceFile !114, !mergedLineNum !774
  %cmp10 = icmp eq i32 %conv7, %conv9, !dbg !776, !sourceFile !114, !mergedLineNum !774
  br i1 %cmp10, label %land.lhs.true, label %if.end, !dbg !777, !sourceFile !114, !mergedLineNum !774

land.lhs.true:                                    ; preds = %if.else6
  %call12 = call i32 @ismetachar(i8 signext %c), !dbg !778, !sourceFile !114, !mergedLineNum !774
  %tobool13 = icmp ne i32 %call12, 0, !dbg !778, !sourceFile !114, !mergedLineNum !774
  br i1 %tobool13, label %if.end, label %if.then14, !dbg !779, !sourceFile !114, !mergedLineNum !774

if.then14:                                        ; preds = %land.lhs.true
  br label %return, !dbg !780, !sourceFile !114, !mergedLineNum !782

if.end:                                           ; preds = %land.lhs.true, %if.else6
  br label %if.end15, !sourceFile !114, !mergedLineNum !136

if.end15:                                         ; preds = %if.end
  br label %if.end37, !dbg !783, !sourceFile !114, !mergedLineNum !784

if.else16:                                        ; preds = %if.else
  %conv17 = sext i8 %c to i32, !dbg !785, !sourceFile !114, !mergedLineNum !787
  %arrayidx18 = getelementptr inbounds i8, i8* %str.addr.0, i64 0, !dbg !788, !sourceFile !114, !mergedLineNum !787
  %2 = load i8, i8* %arrayidx18, align 1, !dbg !788, !sourceFile !114, !mergedLineNum !787
  %conv19 = sext i8 %2 to i32, !dbg !788, !sourceFile !114, !mergedLineNum !787
  %cmp20 = icmp eq i32 %conv17, %conv19, !dbg !789, !sourceFile !114, !mergedLineNum !787
  br i1 %cmp20, label %if.then22, label %if.end36, !dbg !790, !sourceFile !114, !mergedLineNum !787

if.then22:                                        ; preds = %if.else16
  %conv23 = sext i8 %c to i32, !dbg !791, !sourceFile !114, !mergedLineNum !794
  %cmp24 = icmp eq i32 %conv23, 45, !dbg !795, !sourceFile !114, !mergedLineNum !794
  br i1 %cmp24, label %if.then26, label %if.else35, !dbg !796, !sourceFile !114, !mergedLineNum !794

if.then26:                                        ; preds = %if.then22
  %arrayidx27 = getelementptr inbounds i8, i8* %str.addr.0, i64 -1, !dbg !797, !sourceFile !114, !mergedLineNum !799
  %3 = load i8, i8* %arrayidx27, align 1, !dbg !797, !sourceFile !114, !mergedLineNum !799
  %conv28 = sext i8 %3 to i32, !dbg !797, !sourceFile !114, !mergedLineNum !799
  %cmp29 = icmp eq i32 %conv28, 0, !dbg !800, !sourceFile !114, !mergedLineNum !799
  br i1 %cmp29, label %replicated.bb, label %lor.rhs, !dbg !801, !sourceFile !114, !mergedLineNum !799

lor.rhs:                                          ; preds = %if.then26
  %arrayidx31 = getelementptr inbounds i8, i8* %str.addr.0, i64 1, !dbg !802, !sourceFile !114, !mergedLineNum !799
  %4 = load i8, i8* %arrayidx31, align 1, !dbg !802, !sourceFile !114, !mergedLineNum !799
  %conv32 = sext i8 %4 to i32, !dbg !802, !sourceFile !114, !mergedLineNum !799
  %cmp33 = icmp eq i32 %conv32, 0, !dbg !803, !sourceFile !114, !mergedLineNum !799
  br label %lor.end, !dbg !801, !sourceFile !114, !mergedLineNum !799

lor.end:                                          ; preds = %replicated.bb, %lor.rhs
  %5 = phi i1 [ true, %replicated.bb ], [ %cmp33, %lor.rhs ], !sourceFile !114, !mergedLineNum !136
  %lor.ext = zext i1 %5 to i32, !dbg !801, !sourceFile !114, !mergedLineNum !799
  br label %return, !dbg !804, !sourceFile !114, !mergedLineNum !799

if.else35:                                        ; preds = %if.then22
  br label %return, !dbg !805, !sourceFile !114, !mergedLineNum !807

if.end36:                                         ; preds = %if.else16
  br label %if.end37, !sourceFile !114, !mergedLineNum !136

if.end37:                                         ; preds = %if.end36, %if.end15
  %str.addr.1 = phi i8* [ %add.ptr, %if.end15 ], [ %str.addr.0, %if.end36 ], !sourceFile !114, !mergedLineNum !136
  call void @llvm.dbg.value(metadata i8* %str.addr.1, metadata !746, metadata !DIExpression()), !dbg !745, !sourceFile !114, !mergedLineNum !115
  br label %if.end38, !sourceFile !114, !mergedLineNum !136

if.end38:                                         ; preds = %if.end37
  br label %do.cond, !dbg !808, !sourceFile !114, !mergedLineNum !809

do.cond:                                          ; preds = %if.end38
  %incdec.ptr = getelementptr inbounds i8, i8* %str.addr.1, i32 1, !dbg !810, !sourceFile !114, !mergedLineNum !811
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !746, metadata !DIExpression()), !dbg !745, !sourceFile !114, !mergedLineNum !115
  %6 = load i8, i8* %str.addr.1, align 1, !dbg !812, !sourceFile !114, !mergedLineNum !811
  %conv39 = sext i8 %6 to i32, !dbg !812, !sourceFile !114, !mergedLineNum !811
  %cmp40 = icmp ne i32 %conv39, 0, !dbg !813, !sourceFile !114, !mergedLineNum !811
  br i1 %cmp40, label %do.body, label %do.end, !dbg !808, !llvm.loop !814, !sourceFile !114, !mergedLineNum !809

do.end:                                           ; preds = %do.cond
  br label %return, !dbg !816, !sourceFile !114, !mergedLineNum !817

return:                                           ; preds = %do.end, %if.else35, %lor.end, %if.then14, %if.then5, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 1, %if.then5 ], [ 0, %do.end ], [ 1, %if.then14 ], [ %lor.ext, %lor.end ], [ 1, %if.else35 ], !dbg !745, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !818, !sourceFile !114, !mergedLineNum !819

replicated.bb:                                    ; preds = %if.then26
  br label %lor.end
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchdigit(i8 signext %c) #0 !dbg !820 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !821, metadata !DIExpression()), !dbg !822, !sourceFile !114, !mergedLineNum !115
  %call = call i16** @__ctype_b_loc() #6, !dbg !823, !sourceFile !114, !mergedLineNum !824
  %0 = load i16*, i16** %call, align 8, !dbg !823, !sourceFile !114, !mergedLineNum !824
  %conv = sext i8 %c to i32, !dbg !823, !sourceFile !114, !mergedLineNum !824
  %idxprom = sext i32 %conv to i64, !dbg !823, !sourceFile !114, !mergedLineNum !824
  %arrayidx = getelementptr inbounds i16, i16* %0, i64 %idxprom, !dbg !823, !sourceFile !114, !mergedLineNum !824
  %1 = load i16, i16* %arrayidx, align 2, !dbg !823, !sourceFile !114, !mergedLineNum !824
  %conv1 = zext i16 %1 to i32, !dbg !823, !sourceFile !114, !mergedLineNum !824
  %and = and i32 %conv1, 2048, !dbg !823, !sourceFile !114, !mergedLineNum !824
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 %and, !dbg !825, !sourceFile !114, !mergedLineNum !824
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchalphanum(i8 signext %c) #0 !dbg !826 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !827, metadata !DIExpression()), !dbg !828, !sourceFile !114, !mergedLineNum !115
  %conv = sext i8 %c to i32, !dbg !829, !sourceFile !114, !mergedLineNum !830
  %cmp = icmp eq i32 %conv, 95, !dbg !831, !sourceFile !114, !mergedLineNum !830
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %lor.end, label %lor.lhs.false, !dbg !832, !sourceFile !114, !mergedLineNum !830

lor.lhs.false:                                    ; preds = %entry
  %call = call i32 @matchalpha(i8 signext %c), !dbg !833, !sourceFile !114, !mergedLineNum !830
  %tobool = icmp ne i32 %call, 0, !dbg !833, !sourceFile !114, !mergedLineNum !830
  br i1 %tobool, label %lor.end, label %lor.rhs, !dbg !834, !sourceFile !114, !mergedLineNum !830

lor.rhs:                                          ; preds = %lor.lhs.false
  %call2 = call i32 @matchdigit(i8 signext %c), !dbg !835, !sourceFile !114, !mergedLineNum !830
  %tobool3 = icmp ne i32 %call2, 0, !dbg !834, !sourceFile !114, !mergedLineNum !830
  br label %lor.end, !dbg !834, !sourceFile !114, !mergedLineNum !830

lor.end:                                          ; preds = %lor.rhs, %lor.lhs.false, %entry
  %0 = phi i1 [ true, %lor.lhs.false ], [ true, %entry ], [ %tobool3, %lor.rhs ], !sourceFile !114, !mergedLineNum !136
  %lor.ext = zext i1 %0 to i32, !dbg !834, !sourceFile !114, !mergedLineNum !830
  ret i32 %lor.ext, !dbg !836, !sourceFile !114, !mergedLineNum !830
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchwhitespace(i8 signext %c) #0 !dbg !837 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !838, metadata !DIExpression()), !dbg !839, !sourceFile !114, !mergedLineNum !115
  %call = call i16** @__ctype_b_loc() #6, !dbg !840, !sourceFile !114, !mergedLineNum !841
  %0 = load i16*, i16** %call, align 8, !dbg !840, !sourceFile !114, !mergedLineNum !841
  %conv = sext i8 %c to i32, !dbg !840, !sourceFile !114, !mergedLineNum !841
  %idxprom = sext i32 %conv to i64, !dbg !840, !sourceFile !114, !mergedLineNum !841
  %arrayidx = getelementptr inbounds i16, i16* %0, i64 %idxprom, !dbg !840, !sourceFile !114, !mergedLineNum !841
  %1 = load i16, i16* %arrayidx, align 2, !dbg !840, !sourceFile !114, !mergedLineNum !841
  %conv1 = zext i16 %1 to i32, !dbg !840, !sourceFile !114, !mergedLineNum !841
  %and = and i32 %conv1, 8192, !dbg !840, !sourceFile !114, !mergedLineNum !841
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 %and, !dbg !842, !sourceFile !114, !mergedLineNum !841
}

; Function Attrs: nounwind readnone willreturn
declare dso_local i16** @__ctype_b_loc() #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchalpha(i8 signext %c) #0 !dbg !843 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !844, metadata !DIExpression()), !dbg !845, !sourceFile !114, !mergedLineNum !115
  %call = call i16** @__ctype_b_loc() #6, !dbg !846, !sourceFile !114, !mergedLineNum !847
  %0 = load i16*, i16** %call, align 8, !dbg !846, !sourceFile !114, !mergedLineNum !847
  %conv = sext i8 %c to i32, !dbg !846, !sourceFile !114, !mergedLineNum !847
  %idxprom = sext i32 %conv to i64, !dbg !846, !sourceFile !114, !mergedLineNum !847
  %arrayidx = getelementptr inbounds i16, i16* %0, i64 %idxprom, !dbg !846, !sourceFile !114, !mergedLineNum !847
  %1 = load i16, i16* %arrayidx, align 2, !dbg !846, !sourceFile !114, !mergedLineNum !847
  %conv1 = zext i16 %1 to i32, !dbg !846, !sourceFile !114, !mergedLineNum !847
  %and = and i32 %conv1, 1024, !dbg !846, !sourceFile !114, !mergedLineNum !847
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 %and, !dbg !848, !sourceFile !114, !mergedLineNum !847
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchrange(i8 signext %c, i8* %str) #0 !dbg !849 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !850, metadata !DIExpression()), !dbg !851, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %str, metadata !852, metadata !DIExpression()), !dbg !851, !sourceFile !114, !mergedLineNum !115
  %conv = sext i8 %c to i32, !dbg !853, !sourceFile !114, !mergedLineNum !854
  %cmp = icmp ne i32 %conv, 45, !dbg !855, !sourceFile !114, !mergedLineNum !854
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %land.lhs.true, label %land.end31, !dbg !856, !sourceFile !114, !mergedLineNum !857

land.lhs.true:                                    ; preds = %entry
  %arrayidx = getelementptr inbounds i8, i8* %str, i64 0, !dbg !858, !sourceFile !114, !mergedLineNum !857
  %0 = load i8, i8* %arrayidx, align 1, !dbg !858, !sourceFile !114, !mergedLineNum !857
  %conv2 = sext i8 %0 to i32, !dbg !858, !sourceFile !114, !mergedLineNum !857
  %cmp3 = icmp ne i32 %conv2, 0, !dbg !859, !sourceFile !114, !mergedLineNum !857
  br i1 %cmp3, label %land.lhs.true5, label %land.end31, !dbg !860, !sourceFile !114, !mergedLineNum !861

land.lhs.true5:                                   ; preds = %land.lhs.true
  %arrayidx6 = getelementptr inbounds i8, i8* %str, i64 0, !dbg !862, !sourceFile !114, !mergedLineNum !861
  %1 = load i8, i8* %arrayidx6, align 1, !dbg !862, !sourceFile !114, !mergedLineNum !861
  %conv7 = sext i8 %1 to i32, !dbg !862, !sourceFile !114, !mergedLineNum !861
  %cmp8 = icmp ne i32 %conv7, 45, !dbg !863, !sourceFile !114, !mergedLineNum !861
  br i1 %cmp8, label %land.lhs.true10, label %land.end31, !dbg !864, !sourceFile !114, !mergedLineNum !865

land.lhs.true10:                                  ; preds = %land.lhs.true5
  %arrayidx11 = getelementptr inbounds i8, i8* %str, i64 1, !dbg !866, !sourceFile !114, !mergedLineNum !865
  %2 = load i8, i8* %arrayidx11, align 1, !dbg !866, !sourceFile !114, !mergedLineNum !865
  %conv12 = sext i8 %2 to i32, !dbg !866, !sourceFile !114, !mergedLineNum !865
  %cmp13 = icmp eq i32 %conv12, 45, !dbg !867, !sourceFile !114, !mergedLineNum !865
  br i1 %cmp13, label %land.lhs.true15, label %land.end31, !dbg !868, !sourceFile !114, !mergedLineNum !869

land.lhs.true15:                                  ; preds = %land.lhs.true10
  %arrayidx16 = getelementptr inbounds i8, i8* %str, i64 2, !dbg !870, !sourceFile !114, !mergedLineNum !869
  %3 = load i8, i8* %arrayidx16, align 1, !dbg !870, !sourceFile !114, !mergedLineNum !869
  %conv17 = sext i8 %3 to i32, !dbg !870, !sourceFile !114, !mergedLineNum !869
  %cmp18 = icmp ne i32 %conv17, 0, !dbg !871, !sourceFile !114, !mergedLineNum !869
  br i1 %cmp18, label %land.rhs, label %land.end31, !dbg !872, !sourceFile !114, !mergedLineNum !873

land.rhs:                                         ; preds = %land.lhs.true15
  %conv20 = sext i8 %c to i32, !dbg !874, !sourceFile !114, !mergedLineNum !873
  %arrayidx21 = getelementptr inbounds i8, i8* %str, i64 0, !dbg !875, !sourceFile !114, !mergedLineNum !873
  %4 = load i8, i8* %arrayidx21, align 1, !dbg !875, !sourceFile !114, !mergedLineNum !873
  %conv22 = sext i8 %4 to i32, !dbg !875, !sourceFile !114, !mergedLineNum !873
  %cmp23 = icmp sge i32 %conv20, %conv22, !dbg !876, !sourceFile !114, !mergedLineNum !873
  br i1 %cmp23, label %land.rhs25, label %replicated.bb, !dbg !877, !sourceFile !114, !mergedLineNum !878

land.rhs25:                                       ; preds = %land.rhs
  %conv26 = sext i8 %c to i32, !dbg !879, !sourceFile !114, !mergedLineNum !878
  %arrayidx27 = getelementptr inbounds i8, i8* %str, i64 2, !dbg !880, !sourceFile !114, !mergedLineNum !878
  %5 = load i8, i8* %arrayidx27, align 1, !dbg !880, !sourceFile !114, !mergedLineNum !878
  %conv28 = sext i8 %5 to i32, !dbg !880, !sourceFile !114, !mergedLineNum !878
  %cmp29 = icmp sle i32 %conv26, %conv28, !dbg !881, !sourceFile !114, !mergedLineNum !878
  br label %land.end, !sourceFile !114, !mergedLineNum !136

land.end:                                         ; preds = %replicated.bb, %land.rhs25
  %6 = phi i1 [ false, %replicated.bb ], [ %cmp29, %land.rhs25 ], !dbg !851, !sourceFile !114, !mergedLineNum !115
  br label %land.end31, !sourceFile !114, !mergedLineNum !136

land.end31:                                       ; preds = %land.end, %land.lhs.true15, %land.lhs.true10, %land.lhs.true5, %land.lhs.true, %entry
  %7 = phi i1 [ false, %land.lhs.true15 ], [ false, %land.lhs.true10 ], [ false, %land.lhs.true5 ], [ false, %land.lhs.true ], [ false, %entry ], [ %6, %land.end ], !dbg !851, !sourceFile !114, !mergedLineNum !115
  %land.ext = zext i1 %7 to i32, !dbg !872, !sourceFile !114, !mergedLineNum !873
  ret i32 %land.ext, !dbg !882, !sourceFile !114, !mergedLineNum !854

replicated.bb:                                    ; preds = %land.rhs
  br label %land.end
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchmetachar(i8 signext %c, i8* %str) #0 !dbg !883 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !884, metadata !DIExpression()), !dbg !885, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %str, metadata !886, metadata !DIExpression()), !dbg !885, !sourceFile !114, !mergedLineNum !115
  %arrayidx = getelementptr inbounds i8, i8* %str, i64 0, !dbg !887, !sourceFile !114, !mergedLineNum !888
  %0 = load i8, i8* %arrayidx, align 1, !dbg !887, !sourceFile !114, !mergedLineNum !888
  %conv = sext i8 %0 to i32, !dbg !887, !sourceFile !114, !mergedLineNum !888
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  switch i32 %conv, label %sw.default [
    i32 100, label %sw.bb
    i32 68, label %sw.bb1
    i32 119, label %sw.bb3
    i32 87, label %sw.bb5
    i32 115, label %sw.bb10
    i32 83, label %sw.bb12
  ], !dbg !889, !sourceFile !114, !mergedLineNum !888

sw.bb:                                            ; preds = %entry
  %call = call i32 @matchdigit(i8 signext %c), !dbg !890, !sourceFile !114, !mergedLineNum !892
  br label %return, !dbg !893, !sourceFile !114, !mergedLineNum !892

sw.bb1:                                           ; preds = %entry
  %call2 = call i32 @matchdigit(i8 signext %c), !dbg !894, !sourceFile !114, !mergedLineNum !895
  %tobool = icmp ne i32 %call2, 0, !dbg !896, !sourceFile !114, !mergedLineNum !895
  %lnot = xor i1 %tobool, true, !dbg !896, !sourceFile !114, !mergedLineNum !895
  %lnot.ext = zext i1 %lnot to i32, !dbg !896, !sourceFile !114, !mergedLineNum !895
  br label %return, !dbg !897, !sourceFile !114, !mergedLineNum !895

sw.bb3:                                           ; preds = %entry
  %call4 = call i32 @matchalphanum(i8 signext %c), !dbg !898, !sourceFile !114, !mergedLineNum !899
  br label %return, !dbg !900, !sourceFile !114, !mergedLineNum !899

sw.bb5:                                           ; preds = %entry
  %call6 = call i32 @matchalphanum(i8 signext %c), !dbg !901, !sourceFile !114, !mergedLineNum !902
  %tobool7 = icmp ne i32 %call6, 0, !dbg !903, !sourceFile !114, !mergedLineNum !902
  %lnot8 = xor i1 %tobool7, true, !dbg !903, !sourceFile !114, !mergedLineNum !902
  %lnot.ext9 = zext i1 %lnot8 to i32, !dbg !903, !sourceFile !114, !mergedLineNum !902
  br label %return, !dbg !904, !sourceFile !114, !mergedLineNum !902

sw.bb10:                                          ; preds = %entry
  %call11 = call i32 @matchwhitespace(i8 signext %c), !dbg !905, !sourceFile !114, !mergedLineNum !906
  br label %return, !dbg !907, !sourceFile !114, !mergedLineNum !906

sw.bb12:                                          ; preds = %entry
  %call13 = call i32 @matchwhitespace(i8 signext %c), !dbg !908, !sourceFile !114, !mergedLineNum !909
  %tobool14 = icmp ne i32 %call13, 0, !dbg !910, !sourceFile !114, !mergedLineNum !909
  %lnot15 = xor i1 %tobool14, true, !dbg !910, !sourceFile !114, !mergedLineNum !909
  %lnot.ext16 = zext i1 %lnot15 to i32, !dbg !910, !sourceFile !114, !mergedLineNum !909
  br label %return, !dbg !911, !sourceFile !114, !mergedLineNum !909

sw.default:                                       ; preds = %entry
  %conv17 = sext i8 %c to i32, !dbg !912, !sourceFile !114, !mergedLineNum !913
  %arrayidx18 = getelementptr inbounds i8, i8* %str, i64 0, !dbg !914, !sourceFile !114, !mergedLineNum !913
  %1 = load i8, i8* %arrayidx18, align 1, !dbg !914, !sourceFile !114, !mergedLineNum !913
  %conv19 = sext i8 %1 to i32, !dbg !914, !sourceFile !114, !mergedLineNum !913
  %cmp = icmp eq i32 %conv17, %conv19, !dbg !915, !sourceFile !114, !mergedLineNum !913
  %conv20 = zext i1 %cmp to i32, !dbg !915, !sourceFile !114, !mergedLineNum !913
  br label %return, !dbg !916, !sourceFile !114, !mergedLineNum !913

return:                                           ; preds = %sw.default, %sw.bb12, %sw.bb10, %sw.bb5, %sw.bb3, %sw.bb1, %sw.bb
  %retval.0 = phi i32 [ %conv20, %sw.default ], [ %lnot.ext16, %sw.bb12 ], [ %call11, %sw.bb10 ], [ %lnot.ext9, %sw.bb5 ], [ %call4, %sw.bb3 ], [ %lnot.ext, %sw.bb1 ], [ %call, %sw.bb ], !dbg !917, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !918, !sourceFile !114, !mergedLineNum !919
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @ismetachar(i8 signext %c) #0 !dbg !920 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !921, metadata !DIExpression()), !dbg !922, !sourceFile !114, !mergedLineNum !115
  %conv = sext i8 %c to i32, !dbg !923, !sourceFile !114, !mergedLineNum !924
  %cmp = icmp eq i32 %conv, 115, !dbg !925, !sourceFile !114, !mergedLineNum !924
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %lor.end, label %lor.lhs.false, !dbg !926, !sourceFile !114, !mergedLineNum !924

lor.lhs.false:                                    ; preds = %entry
  %conv2 = sext i8 %c to i32, !dbg !927, !sourceFile !114, !mergedLineNum !924
  %cmp3 = icmp eq i32 %conv2, 83, !dbg !928, !sourceFile !114, !mergedLineNum !924
  br i1 %cmp3, label %lor.end, label %lor.lhs.false5, !dbg !929, !sourceFile !114, !mergedLineNum !924

lor.lhs.false5:                                   ; preds = %lor.lhs.false
  %conv6 = sext i8 %c to i32, !dbg !930, !sourceFile !114, !mergedLineNum !924
  %cmp7 = icmp eq i32 %conv6, 119, !dbg !931, !sourceFile !114, !mergedLineNum !924
  br i1 %cmp7, label %lor.end, label %lor.lhs.false9, !dbg !932, !sourceFile !114, !mergedLineNum !924

lor.lhs.false9:                                   ; preds = %lor.lhs.false5
  %conv10 = sext i8 %c to i32, !dbg !933, !sourceFile !114, !mergedLineNum !924
  %cmp11 = icmp eq i32 %conv10, 87, !dbg !934, !sourceFile !114, !mergedLineNum !924
  br i1 %cmp11, label %lor.end, label %lor.lhs.false13, !dbg !935, !sourceFile !114, !mergedLineNum !924

lor.lhs.false13:                                  ; preds = %lor.lhs.false9
  %conv14 = sext i8 %c to i32, !dbg !936, !sourceFile !114, !mergedLineNum !924
  %cmp15 = icmp eq i32 %conv14, 100, !dbg !937, !sourceFile !114, !mergedLineNum !924
  br i1 %cmp15, label %replicated.bb, label %lor.rhs, !dbg !938, !sourceFile !114, !mergedLineNum !924

lor.rhs:                                          ; preds = %lor.lhs.false13
  %conv17 = sext i8 %c to i32, !dbg !939, !sourceFile !114, !mergedLineNum !924
  %cmp18 = icmp eq i32 %conv17, 68, !dbg !940, !sourceFile !114, !mergedLineNum !924
  br label %lor.end, !dbg !938, !sourceFile !114, !mergedLineNum !924

lor.end:                                          ; preds = %replicated.bb, %lor.rhs, %lor.lhs.false9, %lor.lhs.false5, %lor.lhs.false, %entry
  %0 = phi i1 [ true, %replicated.bb ], [ true, %lor.lhs.false9 ], [ true, %lor.lhs.false5 ], [ true, %lor.lhs.false ], [ true, %entry ], [ %cmp18, %lor.rhs ], !sourceFile !114, !mergedLineNum !136
  %lor.ext = zext i1 %0 to i32, !dbg !938, !sourceFile !114, !mergedLineNum !924
  ret i32 %lor.ext, !dbg !941, !sourceFile !114, !mergedLineNum !924

replicated.bb:                                    ; preds = %lor.lhs.false13
  br label %lor.end
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @re_print(%struct.regex_t* %pattern) #0 !dbg !942 {
entry:
  %types = alloca [17 x i8*], align 16, !sourceFile !114, !mergedLineNum !136
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !945, metadata !DIExpression()), !dbg !946, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.declare(metadata [17 x i8*]* %types, metadata !947, metadata !DIExpression()), !dbg !951, !sourceFile !114, !mergedLineNum !952
  %0 = bitcast [17 x i8*]* %types to i8*, !dbg !951, !sourceFile !114, !mergedLineNum !952
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 16 %0, i8* align 16 bitcast ([17 x i8*]* @__const.re_print.types to i8*), i64 136, i1 false), !dbg !951, !sourceFile !114, !mergedLineNum !952
  call void @llvm.dbg.value(metadata i32 0, metadata !953, metadata !DIExpression()), !dbg !946, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %for.cond, !dbg !954, !sourceFile !114, !mergedLineNum !956

for.cond:                                         ; preds = %for.inc57, %entry
  %i.0 = phi i32 [ 0, %entry ], [ %inc58, %for.inc57 ], !dbg !957, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.0, metadata !953, metadata !DIExpression()), !dbg !946, !sourceFile !114, !mergedLineNum !115
  %cmp = icmp slt i32 %i.0, 30, !dbg !958, !sourceFile !114, !mergedLineNum !956
  br i1 %cmp, label %for.body, label %for.end59, !dbg !960, !sourceFile !114, !mergedLineNum !956

for.body:                                         ; preds = %for.cond
  %idxprom = sext i32 %i.0 to i64, !dbg !961, !sourceFile !114, !mergedLineNum !964
  %arrayidx = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom, !dbg !961, !sourceFile !114, !mergedLineNum !964
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx, i32 0, i32 0, !dbg !965, !sourceFile !114, !mergedLineNum !964
  %1 = load i8, i8* %type, align 8, !dbg !965, !sourceFile !114, !mergedLineNum !964
  %conv = zext i8 %1 to i32, !dbg !961, !sourceFile !114, !mergedLineNum !964
  %cmp1 = icmp eq i32 %conv, 0, !dbg !966, !sourceFile !114, !mergedLineNum !964
  br i1 %cmp1, label %if.then, label %if.end, !dbg !967, !sourceFile !114, !mergedLineNum !964

if.then:                                          ; preds = %for.body
  br label %for.end59, !dbg !968, !sourceFile !114, !mergedLineNum !970

if.end:                                           ; preds = %for.body
  %idxprom3 = sext i32 %i.0 to i64, !dbg !971, !sourceFile !114, !mergedLineNum !972
  %arrayidx4 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom3, !dbg !971, !sourceFile !114, !mergedLineNum !972
  %type5 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx4, i32 0, i32 0, !dbg !973, !sourceFile !114, !mergedLineNum !972
  %2 = load i8, i8* %type5, align 8, !dbg !973, !sourceFile !114, !mergedLineNum !972
  %idxprom6 = zext i8 %2 to i64, !dbg !974, !sourceFile !114, !mergedLineNum !972
  %arrayidx7 = getelementptr inbounds [17 x i8*], [17 x i8*]* %types, i64 0, i64 %idxprom6, !dbg !974, !sourceFile !114, !mergedLineNum !972
  %3 = load i8*, i8** %arrayidx7, align 8, !dbg !974, !sourceFile !114, !mergedLineNum !972
  %call = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str.17, i64 0, i64 0), i8* %3), !dbg !975, !sourceFile !114, !mergedLineNum !972
  %idxprom8 = sext i32 %i.0 to i64, !dbg !976, !sourceFile !114, !mergedLineNum !978
  %arrayidx9 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom8, !dbg !976, !sourceFile !114, !mergedLineNum !978
  %type10 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx9, i32 0, i32 0, !dbg !979, !sourceFile !114, !mergedLineNum !978
  %4 = load i8, i8* %type10, align 8, !dbg !979, !sourceFile !114, !mergedLineNum !978
  %conv11 = zext i8 %4 to i32, !dbg !976, !sourceFile !114, !mergedLineNum !978
  %cmp12 = icmp eq i32 %conv11, 8, !dbg !980, !sourceFile !114, !mergedLineNum !978
  br i1 %cmp12, label %if.then20, label %lor.lhs.false, !dbg !981, !sourceFile !114, !mergedLineNum !978

lor.lhs.false:                                    ; preds = %if.end
  %idxprom14 = sext i32 %i.0 to i64, !dbg !982, !sourceFile !114, !mergedLineNum !978
  %arrayidx15 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom14, !dbg !982, !sourceFile !114, !mergedLineNum !978
  %type16 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx15, i32 0, i32 0, !dbg !983, !sourceFile !114, !mergedLineNum !978
  %5 = load i8, i8* %type16, align 8, !dbg !983, !sourceFile !114, !mergedLineNum !978
  %conv17 = zext i8 %5 to i32, !dbg !982, !sourceFile !114, !mergedLineNum !978
  %cmp18 = icmp eq i32 %conv17, 9, !dbg !984, !sourceFile !114, !mergedLineNum !978
  br i1 %cmp18, label %if.then20, label %if.else, !dbg !985, !sourceFile !114, !mergedLineNum !978

if.then20:                                        ; preds = %lor.lhs.false, %if.end
  %call21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.str.18, i64 0, i64 0)), !dbg !986, !sourceFile !114, !mergedLineNum !988
  call void @llvm.dbg.value(metadata i32 0, metadata !989, metadata !DIExpression()), !dbg !946, !sourceFile !114, !mergedLineNum !115
  br label %for.cond22, !dbg !990, !sourceFile !114, !mergedLineNum !992

for.cond22:                                       ; preds = %for.inc, %if.then20
  %j.0 = phi i32 [ 0, %if.then20 ], [ %inc, %for.inc ], !dbg !993, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %j.0, metadata !989, metadata !DIExpression()), !dbg !946, !sourceFile !114, !mergedLineNum !115
  %cmp23 = icmp slt i32 %j.0, 40, !dbg !994, !sourceFile !114, !mergedLineNum !992
  br i1 %cmp23, label %for.body25, label %for.end, !dbg !996, !sourceFile !114, !mergedLineNum !992

for.body25:                                       ; preds = %for.cond22
  %idxprom26 = sext i32 %i.0 to i64, !dbg !997, !sourceFile !114, !mergedLineNum !999
  %arrayidx27 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom26, !dbg !997, !sourceFile !114, !mergedLineNum !999
  %u = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx27, i32 0, i32 1, !dbg !1000, !sourceFile !114, !mergedLineNum !999
  %ccl = bitcast %union.anon* %u to i8**, !dbg !1001, !sourceFile !114, !mergedLineNum !999
  %6 = load i8*, i8** %ccl, align 8, !dbg !1001, !sourceFile !114, !mergedLineNum !999
  %idxprom28 = sext i32 %j.0 to i64, !dbg !997, !sourceFile !114, !mergedLineNum !999
  %arrayidx29 = getelementptr inbounds i8, i8* %6, i64 %idxprom28, !dbg !997, !sourceFile !114, !mergedLineNum !999
  %7 = load i8, i8* %arrayidx29, align 1, !dbg !997, !sourceFile !114, !mergedLineNum !999
  call void @llvm.dbg.value(metadata i8 %7, metadata !1002, metadata !DIExpression()), !dbg !946, !sourceFile !114, !mergedLineNum !115
  %conv30 = sext i8 %7 to i32, !dbg !1003, !sourceFile !114, !mergedLineNum !1005
  %cmp31 = icmp eq i32 %conv30, 0, !dbg !1006, !sourceFile !114, !mergedLineNum !1005
  br i1 %cmp31, label %if.then37, label %lor.lhs.false33, !dbg !1007, !sourceFile !114, !mergedLineNum !1005

lor.lhs.false33:                                  ; preds = %for.body25
  %conv34 = sext i8 %7 to i32, !dbg !1008, !sourceFile !114, !mergedLineNum !1005
  %cmp35 = icmp eq i32 %conv34, 93, !dbg !1009, !sourceFile !114, !mergedLineNum !1005
  br i1 %cmp35, label %if.then37, label %if.end38, !dbg !1010, !sourceFile !114, !mergedLineNum !1005

if.then37:                                        ; preds = %lor.lhs.false33, %for.body25
  br label %for.end, !dbg !1011, !sourceFile !114, !mergedLineNum !1013

if.end38:                                         ; preds = %lor.lhs.false33
  %conv39 = sext i8 %7 to i32, !dbg !1014, !sourceFile !114, !mergedLineNum !1015
  %call40 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.str.19, i64 0, i64 0), i32 %conv39), !dbg !1016, !sourceFile !114, !mergedLineNum !1015
  br label %for.inc, !dbg !1017, !sourceFile !114, !mergedLineNum !1018

for.inc:                                          ; preds = %if.end38
  %inc = add nsw i32 %j.0, 1, !dbg !1019, !sourceFile !114, !mergedLineNum !992
  call void @llvm.dbg.value(metadata i32 %inc, metadata !989, metadata !DIExpression()), !dbg !946, !sourceFile !114, !mergedLineNum !115
  br label %for.cond22, !dbg !1020, !llvm.loop !1021, !sourceFile !114, !mergedLineNum !992

for.end:                                          ; preds = %if.then37, %for.cond22
  %call41 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str.20, i64 0, i64 0)), !dbg !1023, !sourceFile !114, !mergedLineNum !1024
  br label %if.end55, !dbg !1025, !sourceFile !114, !mergedLineNum !1026

if.else:                                          ; preds = %lor.lhs.false
  %idxprom42 = sext i32 %i.0 to i64, !dbg !1027, !sourceFile !114, !mergedLineNum !1029
  %arrayidx43 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom42, !dbg !1027, !sourceFile !114, !mergedLineNum !1029
  %type44 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx43, i32 0, i32 0, !dbg !1030, !sourceFile !114, !mergedLineNum !1029
  %8 = load i8, i8* %type44, align 8, !dbg !1030, !sourceFile !114, !mergedLineNum !1029
  %conv45 = zext i8 %8 to i32, !dbg !1027, !sourceFile !114, !mergedLineNum !1029
  %cmp46 = icmp eq i32 %conv45, 7, !dbg !1031, !sourceFile !114, !mergedLineNum !1029
  br i1 %cmp46, label %if.then48, label %if.end54, !dbg !1032, !sourceFile !114, !mergedLineNum !1029

if.then48:                                        ; preds = %if.else
  %idxprom49 = sext i32 %i.0 to i64, !dbg !1033, !sourceFile !114, !mergedLineNum !1035
  %arrayidx50 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom49, !dbg !1033, !sourceFile !114, !mergedLineNum !1035
  %u51 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx50, i32 0, i32 1, !dbg !1036, !sourceFile !114, !mergedLineNum !1035
  %ch = bitcast %union.anon* %u51 to i8*, !dbg !1037, !sourceFile !114, !mergedLineNum !1035
  %9 = load i8, i8* %ch, align 8, !dbg !1037, !sourceFile !114, !mergedLineNum !1035
  %conv52 = zext i8 %9 to i32, !dbg !1033, !sourceFile !114, !mergedLineNum !1035
  %call53 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.21, i64 0, i64 0), i32 %conv52), !dbg !1038, !sourceFile !114, !mergedLineNum !1035
  br label %if.end54, !dbg !1039, !sourceFile !114, !mergedLineNum !1040

if.end54:                                         ; preds = %if.then48, %if.else
  br label %if.end55, !sourceFile !114, !mergedLineNum !136

if.end55:                                         ; preds = %if.end54, %for.end
  %call56 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str.22, i64 0, i64 0)), !dbg !1041, !sourceFile !114, !mergedLineNum !1042
  br label %for.inc57, !dbg !1043, !sourceFile !114, !mergedLineNum !1044

for.inc57:                                        ; preds = %if.end55
  %inc58 = add nsw i32 %i.0, 1, !dbg !1045, !sourceFile !114, !mergedLineNum !956
  call void @llvm.dbg.value(metadata i32 %inc58, metadata !953, metadata !DIExpression()), !dbg !946, !sourceFile !114, !mergedLineNum !115
  br label %for.cond, !dbg !1046, !llvm.loop !1047, !sourceFile !114, !mergedLineNum !956

for.end59:                                        ; preds = %if.then, %for.cond
  ret void, !dbg !1049, !sourceFile !114, !mergedLineNum !1050
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #3

declare dso_local i32 @printf(i8*, ...) #4

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !1051 {
entry:
  %corpus = alloca [4096 x i8*], align 16, !sourceFile !1054, !mergedLineNum !136
  %pattern_ids = alloca [4096 x i8], align 16, !sourceFile !1054, !mergedLineNum !136
  %expected_matches = alloca [4096 x i32], align 16, !sourceFile !1054, !mergedLineNum !136
  %seed = alloca i32, align 4, !sourceFile !1054, !mergedLineNum !136
  %match_length = alloca i32, align 4, !sourceFile !1054, !mergedLineNum !136
  call void @llvm.dbg.declare(metadata [4096 x i8*]* %corpus, metadata !1055, metadata !DIExpression()), !dbg !1059, !sourceFile !1054, !mergedLineNum !1060
  call void @llvm.dbg.declare(metadata [4096 x i8]* %pattern_ids, metadata !1061, metadata !DIExpression()), !dbg !1063, !sourceFile !1054, !mergedLineNum !1064
  call void @llvm.dbg.declare(metadata [4096 x i32]* %expected_matches, metadata !1065, metadata !DIExpression()), !dbg !1067, !sourceFile !1054, !mergedLineNum !1068
  call void @llvm.dbg.declare(metadata i32* %seed, metadata !1069, metadata !DIExpression()), !dbg !1072, !sourceFile !1054, !mergedLineNum !1073
  store i32 -1640531527, i32* %seed, align 4, !dbg !1072, !sourceFile !1054, !mergedLineNum !1073
  call void @llvm.dbg.value(metadata i64 0, metadata !1074, metadata !DIExpression()), !dbg !1076, !sourceFile !1054, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %for.cond, !dbg !1077, !sourceFile !1054, !mergedLineNum !1078

for.cond:                                         ; preds = %for.inc, %entry
  %i.0 = phi i64 [ 0, %entry ], [ %inc, %for.inc ], !dbg !1076, !sourceFile !1054, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !1074, metadata !DIExpression()), !dbg !1076, !sourceFile !1054, !mergedLineNum !115
  %cmp = icmp ult i64 %i.0, 4096, !dbg !1079, !sourceFile !1054, !mergedLineNum !1078
  br i1 %cmp, label %for.body, label %for.end, !dbg !1081, !sourceFile !1054, !mergedLineNum !1078

for.body:                                         ; preds = %for.cond
  %call = call i32 @next_u32(i32* %seed), !dbg !1082, !sourceFile !1054, !mergedLineNum !1084
  call void @llvm.dbg.value(metadata i32 %call, metadata !1085, metadata !DIExpression()), !dbg !1086, !sourceFile !1054, !mergedLineNum !115
  %conv = zext i32 %call to i64, !dbg !1087, !sourceFile !1054, !mergedLineNum !1088
  %rem = urem i64 %conv, 8, !dbg !1089, !sourceFile !1054, !mergedLineNum !1088
  call void @llvm.dbg.value(metadata i64 %rem, metadata !1090, metadata !DIExpression()), !dbg !1086, !sourceFile !1054, !mergedLineNum !115
  %shr = lshr i32 %call, 8, !dbg !1091, !sourceFile !1054, !mergedLineNum !1092
  %and = and i32 %shr, 1, !dbg !1093, !sourceFile !1054, !mergedLineNum !1092
  %cmp1 = icmp ne i32 %and, 0, !dbg !1094, !sourceFile !1054, !mergedLineNum !1092
  %conv2 = zext i1 %cmp1 to i32, !dbg !1094, !sourceFile !1054, !mergedLineNum !1092
  call void @llvm.dbg.value(metadata i32 %conv2, metadata !1095, metadata !DIExpression()), !dbg !1086, !sourceFile !1054, !mergedLineNum !115
  %conv3 = trunc i64 %rem to i8, !dbg !1096, !sourceFile !1054, !mergedLineNum !1097
  %arrayidx = getelementptr inbounds [4096 x i8], [4096 x i8]* %pattern_ids, i64 0, i64 %i.0, !dbg !1098, !sourceFile !1054, !mergedLineNum !1097
  store i8 %conv3, i8* %arrayidx, align 1, !dbg !1099, !sourceFile !1054, !mergedLineNum !1097
  %arrayidx4 = getelementptr inbounds [4096 x i32], [4096 x i32]* %expected_matches, i64 0, i64 %i.0, !dbg !1100, !sourceFile !1054, !mergedLineNum !1101
  store i32 %conv2, i32* %arrayidx4, align 4, !dbg !1102, !sourceFile !1054, !mergedLineNum !1101
  %tobool = icmp ne i32 %conv2, 0, !dbg !1103, !sourceFile !1054, !mergedLineNum !1104
  br i1 %tobool, label %cond.true, label %cond.false, !dbg !1103, !sourceFile !1054, !mergedLineNum !1104

cond.true:                                        ; preds = %for.body
  %arrayidx5 = getelementptr inbounds [8 x %struct.RegexCase], [8 x %struct.RegexCase]* @k_cases, i64 0, i64 %rem, !dbg !1105, !sourceFile !1054, !mergedLineNum !1104
  %matching_text = getelementptr inbounds %struct.RegexCase, %struct.RegexCase* %arrayidx5, i32 0, i32 1, !dbg !1106, !sourceFile !1054, !mergedLineNum !1104
  %0 = load i8*, i8** %matching_text, align 8, !dbg !1106, !sourceFile !1054, !mergedLineNum !1104
  br label %cond.end, !dbg !1103, !sourceFile !1054, !mergedLineNum !1104

cond.false:                                       ; preds = %for.body
  %arrayidx6 = getelementptr inbounds [8 x %struct.RegexCase], [8 x %struct.RegexCase]* @k_cases, i64 0, i64 %rem, !dbg !1107, !sourceFile !1054, !mergedLineNum !1108
  %failing_text = getelementptr inbounds %struct.RegexCase, %struct.RegexCase* %arrayidx6, i32 0, i32 2, !dbg !1109, !sourceFile !1054, !mergedLineNum !1108
  %1 = load i8*, i8** %failing_text, align 8, !dbg !1109, !sourceFile !1054, !mergedLineNum !1108
  br label %cond.end, !dbg !1103, !sourceFile !1054, !mergedLineNum !1104

cond.end:                                         ; preds = %cond.false, %cond.true
  %cond = phi i8* [ %0, %cond.true ], [ %1, %cond.false ], !dbg !1103, !sourceFile !1054, !mergedLineNum !1104
  %arrayidx7 = getelementptr inbounds [4096 x i8*], [4096 x i8*]* %corpus, i64 0, i64 %i.0, !dbg !1110, !sourceFile !1054, !mergedLineNum !1104
  store i8* %cond, i8** %arrayidx7, align 8, !dbg !1111, !sourceFile !1054, !mergedLineNum !1104
  br label %for.inc, !dbg !1112, !sourceFile !1054, !mergedLineNum !1113

for.inc:                                          ; preds = %cond.end
  %inc = add i64 %i.0, 1, !dbg !1114, !sourceFile !1054, !mergedLineNum !1078
  call void @llvm.dbg.value(metadata i64 %inc, metadata !1074, metadata !DIExpression()), !dbg !1076, !sourceFile !1054, !mergedLineNum !115
  br label %for.cond, !dbg !1115, !llvm.loop !1116, !sourceFile !1054, !mergedLineNum !1078

for.end:                                          ; preds = %for.cond
  %call8 = call i64 @read_repeats(), !dbg !1118, !sourceFile !1054, !mergedLineNum !1119
  call void @llvm.dbg.value(metadata i64 %call8, metadata !1120, metadata !DIExpression()), !dbg !1122, !sourceFile !1054, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i64 0, metadata !1123, metadata !DIExpression()), !dbg !1122, !sourceFile !1054, !mergedLineNum !115
  store i32 608135816, i32* %seed, align 4, !dbg !1124, !sourceFile !1054, !mergedLineNum !1125
  call void @llvm.dbg.value(metadata i64 0, metadata !1126, metadata !DIExpression()), !dbg !1128, !sourceFile !1054, !mergedLineNum !115
  br label %for.cond10, !dbg !1129, !sourceFile !1054, !mergedLineNum !1130

for.cond10:                                       ; preds = %for.inc35, %for.end
  %checksum.0 = phi i64 [ 0, %for.end ], [ %add34, %for.inc35 ], !dbg !1122, !sourceFile !1054, !mergedLineNum !115
  %i9.0 = phi i64 [ 0, %for.end ], [ %inc36, %for.inc35 ], !dbg !1128, !sourceFile !1054, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i64 %i9.0, metadata !1126, metadata !DIExpression()), !dbg !1128, !sourceFile !1054, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i64 %checksum.0, metadata !1123, metadata !DIExpression()), !dbg !1122, !sourceFile !1054, !mergedLineNum !115
  %cmp11 = icmp slt i64 %i9.0, %call8, !dbg !1131, !sourceFile !1054, !mergedLineNum !1130
  br i1 %cmp11, label %for.body13, label %for.end37, !dbg !1133, !sourceFile !1054, !mergedLineNum !1130

for.body13:                                       ; preds = %for.cond10
  %call15 = call i32 @next_u32(i32* %seed), !dbg !1134, !sourceFile !1054, !mergedLineNum !1136
  call void @llvm.dbg.value(metadata i32 %call15, metadata !1137, metadata !DIExpression()), !dbg !1138, !sourceFile !1054, !mergedLineNum !115
  %and16 = and i32 %call15, 4095, !dbg !1139, !sourceFile !1054, !mergedLineNum !119
  %conv17 = zext i32 %and16 to i64, !dbg !1140, !sourceFile !1054, !mergedLineNum !119
  call void @llvm.dbg.value(metadata i64 %conv17, metadata !1141, metadata !DIExpression()), !dbg !1138, !sourceFile !1054, !mergedLineNum !115
  %arrayidx19 = getelementptr inbounds [4096 x i8], [4096 x i8]* %pattern_ids, i64 0, i64 %conv17, !dbg !1142, !sourceFile !1054, !mergedLineNum !1143
  %2 = load i8, i8* %arrayidx19, align 1, !dbg !1142, !sourceFile !1054, !mergedLineNum !1143
  %conv20 = zext i8 %2 to i64, !dbg !1142, !sourceFile !1054, !mergedLineNum !1143
  call void @llvm.dbg.value(metadata i64 %conv20, metadata !1144, metadata !DIExpression()), !dbg !1138, !sourceFile !1054, !mergedLineNum !115
  call void @llvm.dbg.declare(metadata i32* %match_length, metadata !1145, metadata !DIExpression()), !dbg !1146, !sourceFile !1054, !mergedLineNum !1147
  store i32 0, i32* %match_length, align 4, !dbg !1146, !sourceFile !1054, !mergedLineNum !1147
  %arrayidx21 = getelementptr inbounds [8 x %struct.RegexCase], [8 x %struct.RegexCase]* @k_cases, i64 0, i64 %conv20, !dbg !1148, !sourceFile !1054, !mergedLineNum !1149
  %pattern = getelementptr inbounds %struct.RegexCase, %struct.RegexCase* %arrayidx21, i32 0, i32 0, !dbg !1150, !sourceFile !1054, !mergedLineNum !1149
  %3 = load i8*, i8** %pattern, align 8, !dbg !1150, !sourceFile !1054, !mergedLineNum !1149
  %call22 = call %struct.regex_t* @re_compile(i8* %3), !dbg !1151, !sourceFile !1054, !mergedLineNum !1149
  call void @llvm.dbg.value(metadata %struct.regex_t* %call22, metadata !1152, metadata !DIExpression()), !dbg !1138, !sourceFile !1054, !mergedLineNum !115
  %arrayidx23 = getelementptr inbounds [4096 x i8*], [4096 x i8*]* %corpus, i64 0, i64 %conv17, !dbg !1156, !sourceFile !1054, !mergedLineNum !1157
  %4 = load i8*, i8** %arrayidx23, align 8, !dbg !1156, !sourceFile !1054, !mergedLineNum !1157
  %call24 = call i32 @re_matchp(%struct.regex_t* %call22, i8* %4, i32* %match_length), !dbg !1158, !sourceFile !1054, !mergedLineNum !1157
  call void @llvm.dbg.value(metadata i32 %call24, metadata !1159, metadata !DIExpression()), !dbg !1138, !sourceFile !1054, !mergedLineNum !115
  %cmp25 = icmp sge i32 %call24, 0, !dbg !1160, !sourceFile !1054, !mergedLineNum !396
  %conv26 = zext i1 %cmp25 to i32, !dbg !1160, !sourceFile !1054, !mergedLineNum !396
  call void @llvm.dbg.value(metadata i32 %conv26, metadata !1161, metadata !DIExpression()), !dbg !1138, !sourceFile !1054, !mergedLineNum !115
  %arrayidx27 = getelementptr inbounds [4096 x i32], [4096 x i32]* %expected_matches, i64 0, i64 %conv17, !dbg !1162, !sourceFile !1054, !mergedLineNum !1163
  %5 = load i32, i32* %arrayidx27, align 4, !dbg !1162, !sourceFile !1054, !mergedLineNum !1163
  %cmp28 = icmp eq i32 %conv26, %5, !dbg !1164, !sourceFile !1054, !mergedLineNum !1163
  %conv29 = zext i1 %cmp28 to i32, !dbg !1164, !sourceFile !1054, !mergedLineNum !1163
  %conv30 = sext i32 %conv29 to i64, !dbg !1165, !sourceFile !1054, !mergedLineNum !1163
  %add = add i64 %checksum.0, %conv30, !dbg !1166, !sourceFile !1054, !mergedLineNum !1163
  call void @llvm.dbg.value(metadata i64 %add, metadata !1123, metadata !DIExpression()), !dbg !1122, !sourceFile !1054, !mergedLineNum !115
  %6 = load i32, i32* %match_length, align 4, !dbg !1167, !sourceFile !1054, !mergedLineNum !404
  %add31 = add nsw i32 %6, 1, !dbg !1168, !sourceFile !1054, !mergedLineNum !404
  %conv32 = sext i32 %add31 to i64, !dbg !1169, !sourceFile !1054, !mergedLineNum !404
  %add33 = add i64 %conv20, 3, !dbg !1170, !sourceFile !1054, !mergedLineNum !404
  %mul = mul i64 %conv32, %add33, !dbg !1171, !sourceFile !1054, !mergedLineNum !404
  %add34 = add i64 %add, %mul, !dbg !1172, !sourceFile !1054, !mergedLineNum !404
  call void @llvm.dbg.value(metadata i64 %add34, metadata !1123, metadata !DIExpression()), !dbg !1122, !sourceFile !1054, !mergedLineNum !115
  br label %for.inc35, !dbg !1173, !sourceFile !1054, !mergedLineNum !1174

for.inc35:                                        ; preds = %for.body13
  %inc36 = add nsw i64 %i9.0, 1, !dbg !1175, !sourceFile !1054, !mergedLineNum !1130
  call void @llvm.dbg.value(metadata i64 %inc36, metadata !1126, metadata !DIExpression()), !dbg !1128, !sourceFile !1054, !mergedLineNum !115
  br label %for.cond10, !dbg !1176, !llvm.loop !1177, !sourceFile !1054, !mergedLineNum !1130

for.end37:                                        ; preds = %for.cond10
  %call38 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.23, i64 0, i64 0), i64 %checksum.0), !dbg !1179, !sourceFile !1054, !mergedLineNum !1180
  ret i32 0, !dbg !1181, !sourceFile !1054, !mergedLineNum !1182
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @next_u32(i32* %state) #0 !dbg !1183 {
entry:
  call void @llvm.dbg.value(metadata i32* %state, metadata !1187, metadata !DIExpression()), !dbg !1188, !sourceFile !1054, !mergedLineNum !115
  %0 = load i32, i32* %state, align 4, !dbg !1189, !sourceFile !1054, !mergedLineNum !1190
  call void @llvm.dbg.value(metadata i32 %0, metadata !1191, metadata !DIExpression()), !dbg !1188, !sourceFile !1054, !mergedLineNum !115
  %shl = shl i32 %0, 13, !dbg !1192, !sourceFile !1054, !mergedLineNum !1193
  %xor = xor i32 %0, %shl, !dbg !1194, !sourceFile !1054, !mergedLineNum !1193
  call void @llvm.dbg.value(metadata i32 %xor, metadata !1191, metadata !DIExpression()), !dbg !1188, !sourceFile !1054, !mergedLineNum !115
  %shr = lshr i32 %xor, 17, !dbg !1195, !sourceFile !1054, !mergedLineNum !1196
  %xor1 = xor i32 %xor, %shr, !dbg !1197, !sourceFile !1054, !mergedLineNum !1196
  call void @llvm.dbg.value(metadata i32 %xor1, metadata !1191, metadata !DIExpression()), !dbg !1188, !sourceFile !1054, !mergedLineNum !115
  %shl2 = shl i32 %xor1, 5, !dbg !1198, !sourceFile !1054, !mergedLineNum !1199
  %xor3 = xor i32 %xor1, %shl2, !dbg !1200, !sourceFile !1054, !mergedLineNum !1199
  call void @llvm.dbg.value(metadata i32 %xor3, metadata !1191, metadata !DIExpression()), !dbg !1188, !sourceFile !1054, !mergedLineNum !115
  store i32 %xor3, i32* %state, align 4, !dbg !1201, !sourceFile !1054, !mergedLineNum !1202
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 %xor3, !dbg !1203, !sourceFile !1054, !mergedLineNum !1204
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @read_repeats() #0 !dbg !1205 {
entry:
  %end = alloca i8*, align 8, !sourceFile !1054, !mergedLineNum !136
  %call = call i8* @getenv(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @.str.25, i64 0, i64 0)) #7, !dbg !1208, !sourceFile !1054, !mergedLineNum !1209
  call void @llvm.dbg.value(metadata i8* %call, metadata !1210, metadata !DIExpression()), !dbg !1211, !sourceFile !1054, !mergedLineNum !115
  %cmp = icmp eq i8* %call, null, !dbg !1212, !sourceFile !1054, !mergedLineNum !1214
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !1215, !sourceFile !1054, !mergedLineNum !1214

lor.lhs.false:                                    ; preds = %entry
  %arrayidx = getelementptr inbounds i8, i8* %call, i64 0, !dbg !1216, !sourceFile !1054, !mergedLineNum !1214
  %0 = load i8, i8* %arrayidx, align 1, !dbg !1216, !sourceFile !1054, !mergedLineNum !1214
  %conv = sext i8 %0 to i32, !dbg !1216, !sourceFile !1054, !mergedLineNum !1214
  %cmp1 = icmp eq i32 %conv, 0, !dbg !1217, !sourceFile !1054, !mergedLineNum !1214
  br i1 %cmp1, label %if.then, label %if.end, !dbg !1218, !sourceFile !1054, !mergedLineNum !1214

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return, !dbg !1219, !sourceFile !1054, !mergedLineNum !1221

if.end:                                           ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i8** %end, metadata !1222, metadata !DIExpression()), !dbg !1224, !sourceFile !1054, !mergedLineNum !1225
  store i8* null, i8** %end, align 8, !dbg !1224, !sourceFile !1054, !mergedLineNum !1225
  %call3 = call i64 @strtol(i8* %call, i8** %end, i32 10) #7, !dbg !1226, !sourceFile !1054, !mergedLineNum !1227
  call void @llvm.dbg.value(metadata i64 %call3, metadata !1228, metadata !DIExpression()), !dbg !1211, !sourceFile !1054, !mergedLineNum !115
  %1 = load i8*, i8** %end, align 8, !dbg !1229, !sourceFile !1054, !mergedLineNum !1231
  %cmp4 = icmp eq i8* %1, %call, !dbg !1232, !sourceFile !1054, !mergedLineNum !1231
  br i1 %cmp4, label %if.then9, label %lor.lhs.false6, !dbg !1233, !sourceFile !1054, !mergedLineNum !1231

lor.lhs.false6:                                   ; preds = %if.end
  %cmp7 = icmp sle i64 %call3, 0, !dbg !1234, !sourceFile !1054, !mergedLineNum !1231
  br i1 %cmp7, label %if.then9, label %if.end10, !dbg !1235, !sourceFile !1054, !mergedLineNum !1231

if.then9:                                         ; preds = %lor.lhs.false6, %if.end
  br label %return, !dbg !1236, !sourceFile !1054, !mergedLineNum !1238

if.end10:                                         ; preds = %lor.lhs.false6
  br label %return, !dbg !1239, !sourceFile !1054, !mergedLineNum !1240

return:                                           ; preds = %if.end10, %if.then9, %if.then
  %retval.0 = phi i64 [ 2000000, %if.then ], [ 2000000, %if.then9 ], [ %call3, %if.end10 ], !dbg !1211, !sourceFile !1054, !mergedLineNum !115
  ret i64 %retval.0, !dbg !1241, !sourceFile !1054, !mergedLineNum !1242
}

; Function Attrs: nounwind
declare dso_local i8* @getenv(i8*) #5

; Function Attrs: nounwind
declare dso_local i64 @strtol(i8*, i8**, i32) #5

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { nounwind readnone willreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { argmemonly nofree nounwind willreturn }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nounwind readnone willreturn }
attributes #7 = { nounwind }

!llvm.dbg.cu = !{!22, !75}
!llvm.ident = !{!102, !102}
!llvm.module.flags = !{!103, !104, !105, !106, !107}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "re_compiled", scope: !2, file: !3, line: 114, type: !69, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "re_compile", scope: !3, file: !3, line: 109, type: !4, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !22, retainedNodes: !68)
!3 = !DIFile(filename: "re.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/tiny_regex_c")
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !19}
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "re_t", file: !7, line: 46, baseType: !8)
!7 = !DIFile(filename: "re.h", directory: "/home/hassan/Desktop/systems-proj/benchmarks/tiny_regex_c")
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "regex_t", file: !3, line: 44, size: 128, elements: !10)
!10 = !{!11, !13}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !9, file: !3, line: 46, baseType: !12, size: 8)
!12 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !9, file: !3, line: 51, baseType: !14, size: 64, offset: 64)
!14 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !9, file: !3, line: 47, size: 64, elements: !15)
!15 = !{!16, !17}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "ch", scope: !14, file: !3, line: 49, baseType: !12, size: 8)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "ccl", scope: !14, file: !3, line: 50, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!22 = distinct !DICompileUnit(language: DW_LANG_C99, file: !23, producer: "clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !24, retainedTypes: !59, globals: !62, splitDebugInlining: false, nameTableKind: None)
!23 = !DIFile(filename: "/home/hassan/Desktop/systems-proj/benchmarks/tiny_regex_c/re.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/tiny_regex_c")
!24 = !{!25, !44}
!25 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !3, line: 42, baseType: !26, size: 32, elements: !27)
!26 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!27 = !{!28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43}
!28 = !DIEnumerator(name: "UNUSED", value: 0)
!29 = !DIEnumerator(name: "DOT", value: 1)
!30 = !DIEnumerator(name: "BEGIN", value: 2)
!31 = !DIEnumerator(name: "END", value: 3)
!32 = !DIEnumerator(name: "QUESTIONMARK", value: 4)
!33 = !DIEnumerator(name: "STAR", value: 5)
!34 = !DIEnumerator(name: "PLUS", value: 6)
!35 = !DIEnumerator(name: "CHAR", value: 7)
!36 = !DIEnumerator(name: "CHAR_CLASS", value: 8)
!37 = !DIEnumerator(name: "INV_CHAR_CLASS", value: 9)
!38 = !DIEnumerator(name: "DIGIT", value: 10)
!39 = !DIEnumerator(name: "NOT_DIGIT", value: 11)
!40 = !DIEnumerator(name: "ALPHA", value: 12)
!41 = !DIEnumerator(name: "NOT_ALPHA", value: 13)
!42 = !DIEnumerator(name: "WHITESPACE", value: 14)
!43 = !DIEnumerator(name: "NOT_WHITESPACE", value: 15)
!44 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !45, line: 46, baseType: !26, size: 32, elements: !46)
!45 = !DIFile(filename: "/usr/include/ctype.h", directory: "")
!46 = !{!47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58}
!47 = !DIEnumerator(name: "_ISupper", value: 256)
!48 = !DIEnumerator(name: "_ISlower", value: 512)
!49 = !DIEnumerator(name: "_ISalpha", value: 1024)
!50 = !DIEnumerator(name: "_ISdigit", value: 2048)
!51 = !DIEnumerator(name: "_ISxdigit", value: 4096)
!52 = !DIEnumerator(name: "_ISspace", value: 8192)
!53 = !DIEnumerator(name: "_ISprint", value: 16384)
!54 = !DIEnumerator(name: "_ISgraph", value: 32768)
!55 = !DIEnumerator(name: "_ISblank", value: 1)
!56 = !DIEnumerator(name: "_IScntrl", value: 2)
!57 = !DIEnumerator(name: "_ISpunct", value: 4)
!58 = !DIEnumerator(name: "_ISalnum", value: 8)
!59 = !{!6, !19, !60, !61}
!60 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!61 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!62 = !{!0, !63}
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(name: "ccl_buf", scope: !2, file: !3, line: 115, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 320, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 40)
!68 = !{}
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 3840, elements: !71)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "regex_t", file: !3, line: 52, baseType: !9)
!71 = !{!72}
!72 = !DISubrange(count: 30)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(name: "k_cases", scope: !75, file: !88, line: 16, type: !92, isLocal: true, isDefinition: true)
!75 = distinct !DICompileUnit(language: DW_LANG_C99, file: !76, producer: "clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !68, retainedTypes: !77, globals: !85, splitDebugInlining: false, nameTableKind: None)
!76 = !DIFile(filename: "/home/hassan/Desktop/systems-proj/benchmarks/tiny_regex_c/regex_workload.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/tiny_regex_c")
!77 = !{!12, !78, !83, !84}
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !79, line: 27, baseType: !80)
!79 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "")
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !81, line: 45, baseType: !82)
!81 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "")
!82 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!83 = !DIBasicType(name: "long long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!85 = !{!86, !73}
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression(DW_OP_constu, 8, DW_OP_stack_value))
!87 = distinct !DIGlobalVariable(name: "k_case_count", scope: !75, file: !88, line: 27, type: !89, isLocal: true, isDefinition: true)
!88 = !DIFile(filename: "regex_workload.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/tiny_regex_c")
!89 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !90)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !91, line: 46, baseType: !82)
!91 = !DIFile(filename: "LLVM/safe-cfmse/build_cfmse/lib/clang/14.0.0/include/stddef.h", directory: "/home/hassan/Desktop")
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !93, size: 1536, elements: !100)
!93 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !94)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "RegexCase", file: !88, line: 14, baseType: !95)
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !88, line: 10, size: 192, elements: !96)
!96 = !{!97, !98, !99}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "pattern", scope: !95, file: !88, line: 11, baseType: !19, size: 64)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "matching_text", scope: !95, file: !88, line: 12, baseType: !19, size: 64, offset: 64)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "failing_text", scope: !95, file: !88, line: 13, baseType: !19, size: 64, offset: 128)
!100 = !{!101}
!101 = !DISubrange(count: 8)
!102 = !{!"clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)"}
!103 = !{i32 7, !"Dwarf Version", i32 4}
!104 = !{i32 2, !"Debug Info Version", i32 3}
!105 = !{i32 1, !"wchar_size", i32 4}
!106 = !{i32 7, !"uwtable", i32 1}
!107 = !{i32 7, !"frame-pointer", i32 2}
!108 = distinct !DISubprogram(name: "re_match", scope: !3, file: !3, line: 73, type: !109, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !22, retainedNodes: !68)
!109 = !DISubroutineType(types: !110)
!110 = !{!60, !19, !19, !111}
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!112 = !DILocalVariable(name: "pattern", arg: 1, scope: !108, file: !3, line: 73, type: !19)
!113 = !DILocation(line: 0, scope: !108)
!114 = !{!"re.c"}
!115 = !{!"0"}
!116 = !DILocalVariable(name: "text", arg: 2, scope: !108, file: !3, line: 73, type: !19)
!117 = !DILocalVariable(name: "matchlength", arg: 3, scope: !108, file: !3, line: 73, type: !111)
!118 = !DILocation(line: 75, column: 20, scope: !108)
!119 = !{!"75"}
!120 = !DILocation(line: 75, column: 10, scope: !108)
!121 = !DILocation(line: 75, column: 3, scope: !108)
!122 = !DILocalVariable(name: "pattern", arg: 1, scope: !2, file: !3, line: 109, type: !19)
!123 = !DILocation(line: 0, scope: !2)
!124 = !DILocalVariable(name: "ccl_bufidx", scope: !2, file: !3, line: 116, type: !60)
!125 = !DILocalVariable(name: "i", scope: !2, file: !3, line: 119, type: !60)
!126 = !DILocalVariable(name: "j", scope: !2, file: !3, line: 120, type: !60)
!127 = !DILocation(line: 122, column: 3, scope: !2)
!128 = !{!"122"}
!129 = !DILocation(line: 116, column: 7, scope: !2)
!130 = !{!"116"}
!131 = !DILocation(line: 122, column: 10, scope: !2)
!132 = !DILocation(line: 122, column: 21, scope: !2)
!133 = !DILocation(line: 122, column: 29, scope: !2)
!134 = !DILocation(line: 122, column: 34, scope: !2)
!135 = !DILocation(line: 122, column: 37, scope: !2)
!136 = !{!"-1"}
!137 = !DILocation(line: 124, column: 9, scope: !138)
!138 = distinct !DILexicalBlock(scope: !2, file: !3, line: 123, column: 3)
!139 = !{!"124"}
!140 = !DILocalVariable(name: "c", scope: !2, file: !3, line: 118, type: !21)
!141 = !DILocation(line: 126, column: 13, scope: !138)
!142 = !{!"126"}
!143 = !DILocation(line: 126, column: 5, scope: !138)
!144 = !DILocation(line: 129, column: 22, scope: !145)
!145 = distinct !DILexicalBlock(scope: !146, file: !3, line: 129, column: 17)
!146 = distinct !DILexicalBlock(scope: !138, file: !3, line: 127, column: 5)
!147 = !{!"129"}
!148 = !DILocation(line: 129, column: 37, scope: !145)
!149 = !DILocation(line: 129, column: 42, scope: !145)
!150 = !DILocation(line: 129, column: 63, scope: !146)
!151 = !DILocation(line: 130, column: 22, scope: !152)
!152 = distinct !DILexicalBlock(scope: !146, file: !3, line: 130, column: 17)
!153 = !{!"130"}
!154 = !DILocation(line: 130, column: 37, scope: !152)
!155 = !DILocation(line: 130, column: 42, scope: !152)
!156 = !DILocation(line: 130, column: 63, scope: !146)
!157 = !DILocation(line: 131, column: 22, scope: !158)
!158 = distinct !DILexicalBlock(scope: !146, file: !3, line: 131, column: 17)
!159 = !{!"131"}
!160 = !DILocation(line: 131, column: 37, scope: !158)
!161 = !DILocation(line: 131, column: 42, scope: !158)
!162 = !DILocation(line: 131, column: 63, scope: !146)
!163 = !DILocation(line: 132, column: 22, scope: !164)
!164 = distinct !DILexicalBlock(scope: !146, file: !3, line: 132, column: 17)
!165 = !{!"132"}
!166 = !DILocation(line: 132, column: 37, scope: !164)
!167 = !DILocation(line: 132, column: 42, scope: !164)
!168 = !DILocation(line: 132, column: 63, scope: !146)
!169 = !DILocation(line: 133, column: 22, scope: !170)
!170 = distinct !DILexicalBlock(scope: !146, file: !3, line: 133, column: 17)
!171 = !{!"133"}
!172 = !DILocation(line: 133, column: 37, scope: !170)
!173 = !DILocation(line: 133, column: 42, scope: !170)
!174 = !DILocation(line: 133, column: 63, scope: !146)
!175 = !DILocation(line: 134, column: 22, scope: !176)
!176 = distinct !DILexicalBlock(scope: !146, file: !3, line: 134, column: 17)
!177 = !{!"134"}
!178 = !DILocation(line: 134, column: 37, scope: !176)
!179 = !DILocation(line: 134, column: 42, scope: !176)
!180 = !DILocation(line: 134, column: 63, scope: !146)
!181 = !DILocation(line: 140, column: 22, scope: !182)
!182 = distinct !DILexicalBlock(scope: !183, file: !3, line: 140, column: 13)
!183 = distinct !DILexicalBlock(scope: !146, file: !3, line: 139, column: 7)
!184 = !{!"140"}
!185 = !DILocation(line: 140, column: 13, scope: !182)
!186 = !DILocation(line: 140, column: 26, scope: !182)
!187 = !DILocation(line: 140, column: 13, scope: !183)
!188 = !DILocation(line: 143, column: 13, scope: !189)
!189 = distinct !DILexicalBlock(scope: !182, file: !3, line: 141, column: 9)
!190 = !{!"143"}
!191 = !DILocation(line: 145, column: 19, scope: !189)
!192 = !{!"145"}
!193 = !DILocation(line: 145, column: 11, scope: !189)
!194 = !DILocation(line: 148, column: 28, scope: !195)
!195 = distinct !DILexicalBlock(scope: !196, file: !3, line: 148, column: 23)
!196 = distinct !DILexicalBlock(scope: !189, file: !3, line: 146, column: 11)
!197 = !{!"148"}
!198 = !DILocation(line: 148, column: 43, scope: !195)
!199 = !DILocation(line: 148, column: 48, scope: !195)
!200 = !DILocation(line: 148, column: 70, scope: !196)
!201 = !DILocation(line: 149, column: 28, scope: !202)
!202 = distinct !DILexicalBlock(scope: !196, file: !3, line: 149, column: 23)
!203 = !{!"149"}
!204 = !DILocation(line: 149, column: 43, scope: !202)
!205 = !DILocation(line: 149, column: 48, scope: !202)
!206 = !DILocation(line: 149, column: 70, scope: !196)
!207 = !DILocation(line: 150, column: 28, scope: !208)
!208 = distinct !DILexicalBlock(scope: !196, file: !3, line: 150, column: 23)
!209 = !{!"150"}
!210 = !DILocation(line: 150, column: 43, scope: !208)
!211 = !DILocation(line: 150, column: 48, scope: !208)
!212 = !DILocation(line: 150, column: 70, scope: !196)
!213 = !DILocation(line: 151, column: 28, scope: !214)
!214 = distinct !DILexicalBlock(scope: !196, file: !3, line: 151, column: 23)
!215 = !{!"151"}
!216 = !DILocation(line: 151, column: 43, scope: !214)
!217 = !DILocation(line: 151, column: 48, scope: !214)
!218 = !DILocation(line: 151, column: 70, scope: !196)
!219 = !DILocation(line: 152, column: 28, scope: !220)
!220 = distinct !DILexicalBlock(scope: !196, file: !3, line: 152, column: 23)
!221 = !{!"152"}
!222 = !DILocation(line: 152, column: 43, scope: !220)
!223 = !DILocation(line: 152, column: 48, scope: !220)
!224 = !DILocation(line: 152, column: 70, scope: !196)
!225 = !DILocation(line: 153, column: 28, scope: !226)
!226 = distinct !DILexicalBlock(scope: !196, file: !3, line: 153, column: 23)
!227 = !{!"153"}
!228 = !DILocation(line: 153, column: 43, scope: !226)
!229 = !DILocation(line: 153, column: 48, scope: !226)
!230 = !DILocation(line: 153, column: 70, scope: !196)
!231 = !DILocation(line: 158, column: 15, scope: !232)
!232 = distinct !DILexicalBlock(scope: !196, file: !3, line: 157, column: 13)
!233 = !{!"158"}
!234 = !DILocation(line: 158, column: 30, scope: !232)
!235 = !DILocation(line: 158, column: 35, scope: !232)
!236 = !DILocation(line: 159, column: 37, scope: !232)
!237 = !{!"159"}
!238 = !DILocation(line: 159, column: 15, scope: !232)
!239 = !DILocation(line: 159, column: 30, scope: !232)
!240 = !DILocation(line: 159, column: 32, scope: !232)
!241 = !DILocation(line: 159, column: 35, scope: !232)
!242 = !DILocation(line: 160, column: 15, scope: !196)
!243 = !{!"160"}
!244 = !DILocation(line: 162, column: 9, scope: !189)
!245 = !{!"162"}
!246 = !DILocation(line: 171, column: 9, scope: !146)
!247 = !{!"171"}
!248 = !DILocalVariable(name: "buf_begin", scope: !249, file: !3, line: 177, type: !60)
!249 = distinct !DILexicalBlock(scope: !146, file: !3, line: 175, column: 7)
!250 = !DILocation(line: 0, scope: !249)
!251 = !DILocation(line: 180, column: 22, scope: !252)
!252 = distinct !DILexicalBlock(scope: !249, file: !3, line: 180, column: 13)
!253 = !{!"180"}
!254 = !DILocation(line: 180, column: 13, scope: !252)
!255 = !DILocation(line: 180, column: 26, scope: !252)
!256 = !DILocation(line: 180, column: 13, scope: !249)
!257 = !DILocation(line: 182, column: 11, scope: !258)
!258 = distinct !DILexicalBlock(scope: !252, file: !3, line: 181, column: 9)
!259 = !{!"182"}
!260 = !DILocation(line: 182, column: 26, scope: !258)
!261 = !DILocation(line: 182, column: 31, scope: !258)
!262 = !DILocation(line: 183, column: 13, scope: !258)
!263 = !{!"183"}
!264 = !DILocation(line: 184, column: 24, scope: !265)
!265 = distinct !DILexicalBlock(scope: !258, file: !3, line: 184, column: 15)
!266 = !{!"184"}
!267 = !DILocation(line: 184, column: 15, scope: !265)
!268 = !DILocation(line: 184, column: 28, scope: !265)
!269 = !DILocation(line: 184, column: 15, scope: !258)
!270 = !DILocation(line: 186, column: 13, scope: !271)
!271 = distinct !DILexicalBlock(scope: !265, file: !3, line: 185, column: 11)
!272 = !{!"186"}
!273 = !DILocation(line: 188, column: 9, scope: !258)
!274 = !{!"188"}
!275 = !DILocation(line: 191, column: 11, scope: !276)
!276 = distinct !DILexicalBlock(scope: !252, file: !3, line: 190, column: 9)
!277 = !{!"191"}
!278 = !DILocation(line: 191, column: 26, scope: !276)
!279 = !DILocation(line: 191, column: 31, scope: !276)
!280 = !DILocation(line: 195, column: 9, scope: !249)
!281 = !{!"195"}
!282 = !DILocation(line: 195, column: 29, scope: !249)
!283 = !DILocation(line: 195, column: 21, scope: !249)
!284 = !DILocation(line: 195, column: 34, scope: !249)
!285 = !DILocation(line: 196, column: 17, scope: !249)
!286 = !{!"196"}
!287 = !DILocation(line: 196, column: 21, scope: !249)
!288 = !DILocation(line: 196, column: 34, scope: !249)
!289 = !DILocation(line: 198, column: 15, scope: !290)
!290 = distinct !DILexicalBlock(scope: !291, file: !3, line: 198, column: 15)
!291 = distinct !DILexicalBlock(scope: !249, file: !3, line: 197, column: 9)
!292 = !{!"198"}
!293 = !DILocation(line: 198, column: 26, scope: !290)
!294 = !DILocation(line: 198, column: 15, scope: !291)
!295 = !DILocation(line: 200, column: 28, scope: !296)
!296 = distinct !DILexicalBlock(scope: !297, file: !3, line: 200, column: 17)
!297 = distinct !DILexicalBlock(scope: !290, file: !3, line: 199, column: 11)
!298 = !{!"200"}
!299 = !DILocation(line: 200, column: 17, scope: !297)
!300 = !DILocation(line: 203, column: 15, scope: !301)
!301 = distinct !DILexicalBlock(scope: !296, file: !3, line: 201, column: 13)
!302 = !{!"203"}
!303 = !DILocation(line: 205, column: 26, scope: !304)
!304 = distinct !DILexicalBlock(scope: !297, file: !3, line: 205, column: 17)
!305 = !{!"205"}
!306 = !DILocation(line: 205, column: 17, scope: !304)
!307 = !DILocation(line: 205, column: 30, scope: !304)
!308 = !DILocation(line: 205, column: 17, scope: !297)
!309 = !DILocation(line: 207, column: 15, scope: !310)
!310 = distinct !DILexicalBlock(scope: !304, file: !3, line: 206, column: 13)
!311 = !{!"207"}
!312 = !DILocation(line: 209, column: 46, scope: !297)
!313 = !{!"209"}
!314 = !DILocation(line: 209, column: 37, scope: !297)
!315 = !DILocation(line: 209, column: 31, scope: !297)
!316 = !DILocation(line: 209, column: 13, scope: !297)
!317 = !DILocation(line: 209, column: 35, scope: !297)
!318 = !DILocation(line: 210, column: 11, scope: !297)
!319 = !{!"210"}
!320 = !DILocation(line: 211, column: 31, scope: !321)
!321 = distinct !DILexicalBlock(scope: !290, file: !3, line: 211, column: 20)
!322 = !{!"211"}
!323 = !DILocation(line: 211, column: 20, scope: !290)
!324 = !DILocation(line: 214, column: 15, scope: !325)
!325 = distinct !DILexicalBlock(scope: !321, file: !3, line: 212, column: 11)
!326 = !{!"214"}
!327 = !DILocation(line: 216, column: 35, scope: !291)
!328 = !{!"216"}
!329 = !DILocation(line: 216, column: 29, scope: !291)
!330 = !DILocation(line: 216, column: 11, scope: !291)
!331 = !DILocation(line: 216, column: 33, scope: !291)
!332 = distinct !{!332, !280, !333, !334}
!333 = !DILocation(line: 217, column: 9, scope: !249)
!334 = !{!"llvm.loop.mustprogress"}
!335 = !DILocation(line: 218, column: 24, scope: !336)
!336 = distinct !DILexicalBlock(scope: !249, file: !3, line: 218, column: 13)
!337 = !{!"218"}
!338 = !DILocation(line: 218, column: 13, scope: !249)
!339 = !DILocation(line: 222, column: 13, scope: !340)
!340 = distinct !DILexicalBlock(scope: !336, file: !3, line: 219, column: 9)
!341 = !{!"222"}
!342 = !DILocation(line: 225, column: 27, scope: !249)
!343 = !{!"225"}
!344 = !DILocation(line: 225, column: 9, scope: !249)
!345 = !DILocation(line: 225, column: 31, scope: !249)
!346 = !DILocation(line: 226, column: 33, scope: !249)
!347 = !{!"226"}
!348 = !DILocation(line: 226, column: 9, scope: !249)
!349 = !DILocation(line: 226, column: 24, scope: !249)
!350 = !DILocation(line: 226, column: 26, scope: !249)
!351 = !DILocation(line: 226, column: 30, scope: !249)
!352 = !DILocation(line: 227, column: 9, scope: !146)
!353 = !{!"227"}
!354 = !DILocation(line: 232, column: 9, scope: !355)
!355 = distinct !DILexicalBlock(scope: !146, file: !3, line: 231, column: 7)
!356 = !{!"232"}
!357 = !DILocation(line: 232, column: 24, scope: !355)
!358 = !DILocation(line: 232, column: 29, scope: !355)
!359 = !DILocation(line: 233, column: 9, scope: !355)
!360 = !{!"233"}
!361 = !DILocation(line: 233, column: 24, scope: !355)
!362 = !DILocation(line: 233, column: 26, scope: !355)
!363 = !DILocation(line: 233, column: 29, scope: !355)
!364 = !DILocation(line: 234, column: 9, scope: !146)
!365 = !{!"234"}
!366 = !DILocation(line: 237, column: 9, scope: !367)
!367 = distinct !DILexicalBlock(scope: !138, file: !3, line: 237, column: 9)
!368 = !{!"237"}
!369 = !DILocation(line: 237, column: 20, scope: !367)
!370 = !DILocation(line: 237, column: 9, scope: !138)
!371 = !DILocation(line: 239, column: 7, scope: !372)
!372 = distinct !DILexicalBlock(scope: !367, file: !3, line: 238, column: 5)
!373 = !{!"239"}
!374 = !DILocation(line: 242, column: 7, scope: !138)
!375 = !{!"242"}
!376 = !DILocation(line: 243, column: 7, scope: !138)
!377 = !{!"243"}
!378 = distinct !{!378, !127, !379, !334}
!379 = !DILocation(line: 244, column: 3, scope: !2)
!380 = !DILocation(line: 246, column: 3, scope: !2)
!381 = !{!"246"}
!382 = !DILocation(line: 246, column: 18, scope: !2)
!383 = !DILocation(line: 246, column: 23, scope: !2)
!384 = !DILocation(line: 248, column: 3, scope: !2)
!385 = !{!"248"}
!386 = !DILocation(line: 249, column: 1, scope: !2)
!387 = !{!"249"}
!388 = distinct !DISubprogram(name: "re_matchp", scope: !3, file: !3, line: 78, type: !389, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !22, retainedNodes: !68)
!389 = !DISubroutineType(types: !390)
!390 = !{!60, !6, !19, !111}
!391 = !DILocalVariable(name: "pattern", arg: 1, scope: !388, file: !3, line: 78, type: !6)
!392 = !DILocation(line: 0, scope: !388)
!393 = !DILocalVariable(name: "text", arg: 2, scope: !388, file: !3, line: 78, type: !19)
!394 = !DILocalVariable(name: "matchlength", arg: 3, scope: !388, file: !3, line: 78, type: !111)
!395 = !DILocation(line: 80, column: 16, scope: !388)
!396 = !{!"80"}
!397 = !DILocation(line: 81, column: 15, scope: !398)
!398 = distinct !DILexicalBlock(scope: !388, file: !3, line: 81, column: 7)
!399 = !{!"81"}
!400 = !DILocation(line: 81, column: 7, scope: !388)
!401 = !DILocation(line: 83, column: 9, scope: !402)
!402 = distinct !DILexicalBlock(scope: !403, file: !3, line: 83, column: 9)
!403 = distinct !DILexicalBlock(scope: !398, file: !3, line: 82, column: 3)
!404 = !{!"83"}
!405 = !DILocation(line: 83, column: 20, scope: !402)
!406 = !DILocation(line: 83, column: 25, scope: !402)
!407 = !DILocation(line: 83, column: 9, scope: !403)
!408 = !DILocation(line: 85, column: 30, scope: !409)
!409 = distinct !DILexicalBlock(scope: !402, file: !3, line: 84, column: 5)
!410 = !{!"85"}
!411 = !DILocation(line: 85, column: 16, scope: !409)
!412 = !DILocation(line: 85, column: 15, scope: !409)
!413 = !DILocation(line: 85, column: 7, scope: !409)
!414 = !DILocalVariable(name: "idx", scope: !415, file: !3, line: 89, type: !60)
!415 = distinct !DILexicalBlock(scope: !402, file: !3, line: 88, column: 5)
!416 = !DILocation(line: 0, scope: !415)
!417 = !DILocation(line: 91, column: 7, scope: !415)
!418 = !{!"91"}
!419 = !DILocation(line: 93, column: 13, scope: !420)
!420 = distinct !DILexicalBlock(scope: !415, file: !3, line: 92, column: 7)
!421 = !{!"93"}
!422 = !DILocation(line: 95, column: 13, scope: !423)
!423 = distinct !DILexicalBlock(scope: !420, file: !3, line: 95, column: 13)
!424 = !{!"95"}
!425 = !DILocation(line: 95, column: 13, scope: !420)
!426 = !DILocation(line: 97, column: 15, scope: !427)
!427 = distinct !DILexicalBlock(scope: !428, file: !3, line: 97, column: 15)
!428 = distinct !DILexicalBlock(scope: !423, file: !3, line: 96, column: 9)
!429 = !{!"97"}
!430 = !DILocation(line: 97, column: 23, scope: !427)
!431 = !DILocation(line: 97, column: 15, scope: !428)
!432 = !DILocation(line: 98, column: 13, scope: !427)
!433 = !{!"98"}
!434 = !DILocation(line: 100, column: 11, scope: !428)
!435 = !{!"100"}
!436 = !DILocation(line: 102, column: 7, scope: !420)
!437 = !{!"102"}
!438 = !DILocation(line: 103, column: 19, scope: !415)
!439 = !{!"103"}
!440 = !DILocation(line: 103, column: 14, scope: !415)
!441 = !DILocation(line: 103, column: 22, scope: !415)
!442 = distinct !{!442, !417, !443, !334}
!443 = !DILocation(line: 103, column: 29, scope: !415)
!444 = !DILocation(line: 105, column: 3, scope: !403)
!445 = !{!"105"}
!446 = !DILocation(line: 106, column: 3, scope: !388)
!447 = !{!"106"}
!448 = !DILocation(line: 107, column: 1, scope: !388)
!449 = !{!"107"}
!450 = distinct !DISubprogram(name: "matchpattern", scope: !3, file: !3, line: 493, type: !451, scopeLine: 494, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!451 = !DISubroutineType(types: !452)
!452 = !{!60, !453, !19, !111}
!453 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!454 = !DILocalVariable(name: "pattern", arg: 1, scope: !450, file: !3, line: 493, type: !453)
!455 = !DILocation(line: 0, scope: !450)
!456 = !DILocalVariable(name: "text", arg: 2, scope: !450, file: !3, line: 493, type: !19)
!457 = !DILocalVariable(name: "matchlength", arg: 3, scope: !450, file: !3, line: 493, type: !111)
!458 = !DILocation(line: 495, column: 13, scope: !450)
!459 = !{!"495"}
!460 = !DILocalVariable(name: "pre", scope: !450, file: !3, line: 495, type: !60)
!461 = !DILocation(line: 496, column: 3, scope: !450)
!462 = !{!"496"}
!463 = !DILocation(line: 498, column: 10, scope: !464)
!464 = distinct !DILexicalBlock(scope: !465, file: !3, line: 498, column: 9)
!465 = distinct !DILexicalBlock(scope: !450, file: !3, line: 497, column: 3)
!466 = !{!"498"}
!467 = !DILocation(line: 498, column: 21, scope: !464)
!468 = !DILocation(line: 498, column: 26, scope: !464)
!469 = !DILocation(line: 498, column: 37, scope: !464)
!470 = !DILocation(line: 498, column: 41, scope: !464)
!471 = !DILocation(line: 498, column: 52, scope: !464)
!472 = !DILocation(line: 498, column: 57, scope: !464)
!473 = !DILocation(line: 498, column: 9, scope: !465)
!474 = !DILocation(line: 500, column: 28, scope: !475)
!475 = distinct !DILexicalBlock(scope: !464, file: !3, line: 499, column: 5)
!476 = !{!"500"}
!477 = !DILocation(line: 500, column: 41, scope: !475)
!478 = !DILocation(line: 500, column: 14, scope: !475)
!479 = !DILocation(line: 500, column: 7, scope: !475)
!480 = !DILocation(line: 502, column: 14, scope: !481)
!481 = distinct !DILexicalBlock(scope: !464, file: !3, line: 502, column: 14)
!482 = !{!"502"}
!483 = !DILocation(line: 502, column: 25, scope: !481)
!484 = !DILocation(line: 502, column: 30, scope: !481)
!485 = !DILocation(line: 502, column: 14, scope: !464)
!486 = !DILocation(line: 504, column: 24, scope: !487)
!487 = distinct !DILexicalBlock(scope: !481, file: !3, line: 503, column: 5)
!488 = !{!"504"}
!489 = !DILocation(line: 504, column: 37, scope: !487)
!490 = !DILocation(line: 504, column: 14, scope: !487)
!491 = !DILocation(line: 504, column: 7, scope: !487)
!492 = !DILocation(line: 506, column: 14, scope: !493)
!493 = distinct !DILexicalBlock(scope: !481, file: !3, line: 506, column: 14)
!494 = !{!"506"}
!495 = !DILocation(line: 506, column: 25, scope: !493)
!496 = !DILocation(line: 506, column: 30, scope: !493)
!497 = !DILocation(line: 506, column: 14, scope: !481)
!498 = !DILocation(line: 508, column: 24, scope: !499)
!499 = distinct !DILexicalBlock(scope: !493, file: !3, line: 507, column: 5)
!500 = !{!"508"}
!501 = !DILocation(line: 508, column: 37, scope: !499)
!502 = !DILocation(line: 508, column: 14, scope: !499)
!503 = !DILocation(line: 508, column: 7, scope: !499)
!504 = !DILocation(line: 510, column: 15, scope: !505)
!505 = distinct !DILexicalBlock(scope: !493, file: !3, line: 510, column: 14)
!506 = !{!"510"}
!507 = !DILocation(line: 510, column: 26, scope: !505)
!508 = !DILocation(line: 510, column: 31, scope: !505)
!509 = !DILocation(line: 510, column: 39, scope: !505)
!510 = !DILocation(line: 510, column: 42, scope: !505)
!511 = !DILocation(line: 510, column: 53, scope: !505)
!512 = !DILocation(line: 510, column: 58, scope: !505)
!513 = !DILocation(line: 510, column: 14, scope: !493)
!514 = !DILocation(line: 512, column: 15, scope: !515)
!515 = distinct !DILexicalBlock(scope: !505, file: !3, line: 511, column: 5)
!516 = !{!"512"}
!517 = !DILocation(line: 512, column: 23, scope: !515)
!518 = !DILocation(line: 512, column: 7, scope: !515)
!519 = !DILocation(line: 520, column: 17, scope: !465)
!520 = !{!"520"}
!521 = !DILocation(line: 521, column: 3, scope: !465)
!522 = !{!"521"}
!523 = !DILocation(line: 522, column: 11, scope: !450)
!524 = !{!"522"}
!525 = !DILocation(line: 522, column: 19, scope: !450)
!526 = !DILocation(line: 522, column: 28, scope: !450)
!527 = !DILocation(line: 522, column: 48, scope: !450)
!528 = !DILocation(line: 522, column: 57, scope: !450)
!529 = !DILocation(line: 522, column: 52, scope: !450)
!530 = !DILocation(line: 522, column: 31, scope: !450)
!531 = distinct !{!531, !461, !532, !334}
!532 = !DILocation(line: 522, column: 60, scope: !450)
!533 = !DILocation(line: 524, column: 16, scope: !450)
!534 = !{!"524"}
!535 = !DILocation(line: 525, column: 3, scope: !450)
!536 = !{!"525"}
!537 = !DILocation(line: 526, column: 1, scope: !450)
!538 = !{!"526"}
!539 = distinct !DISubprogram(name: "matchquestion", scope: !3, file: !3, line: 438, type: !540, scopeLine: 439, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!540 = !DISubroutineType(types: !541)
!541 = !{!60, !70, !453, !19, !111}
!542 = !DILocalVariable(name: "p", arg: 1, scope: !539, file: !3, line: 438, type: !70)
!543 = !DILocation(line: 438, column: 34, scope: !539)
!544 = !{!"438"}
!545 = !DILocalVariable(name: "pattern", arg: 2, scope: !539, file: !3, line: 438, type: !453)
!546 = !DILocation(line: 0, scope: !539)
!547 = !DILocalVariable(name: "text", arg: 3, scope: !539, file: !3, line: 438, type: !19)
!548 = !DILocalVariable(name: "matchlength", arg: 4, scope: !539, file: !3, line: 438, type: !111)
!549 = !DILocation(line: 440, column: 9, scope: !550)
!550 = distinct !DILexicalBlock(scope: !539, file: !3, line: 440, column: 7)
!551 = !{!"440"}
!552 = !DILocation(line: 440, column: 7, scope: !550)
!553 = !DILocation(line: 440, column: 14, scope: !550)
!554 = !DILocation(line: 440, column: 7, scope: !539)
!555 = !DILocation(line: 441, column: 5, scope: !550)
!556 = !{!"441"}
!557 = !DILocation(line: 442, column: 7, scope: !558)
!558 = distinct !DILexicalBlock(scope: !539, file: !3, line: 442, column: 7)
!559 = !{!"442"}
!560 = !DILocation(line: 442, column: 7, scope: !539)
!561 = !DILocation(line: 443, column: 7, scope: !558)
!562 = !{!"443"}
!563 = !DILocation(line: 444, column: 7, scope: !564)
!564 = distinct !DILexicalBlock(scope: !539, file: !3, line: 444, column: 7)
!565 = !{!"444"}
!566 = !DILocation(line: 444, column: 13, scope: !564)
!567 = !DILocation(line: 444, column: 33, scope: !564)
!568 = !DILocation(line: 444, column: 28, scope: !564)
!569 = !DILocation(line: 444, column: 16, scope: !564)
!570 = !DILocation(line: 444, column: 7, scope: !539)
!571 = !DILocation(line: 446, column: 9, scope: !572)
!572 = distinct !DILexicalBlock(scope: !573, file: !3, line: 446, column: 9)
!573 = distinct !DILexicalBlock(scope: !564, file: !3, line: 445, column: 3)
!574 = !{!"446"}
!575 = !DILocation(line: 446, column: 9, scope: !573)
!576 = !DILocation(line: 448, column: 21, scope: !577)
!577 = distinct !DILexicalBlock(scope: !572, file: !3, line: 447, column: 5)
!578 = !{!"448"}
!579 = !DILocation(line: 449, column: 7, scope: !577)
!580 = !{!"449"}
!581 = !DILocation(line: 451, column: 3, scope: !573)
!582 = !{!"451"}
!583 = !DILocation(line: 452, column: 3, scope: !539)
!584 = !{!"452"}
!585 = !DILocation(line: 453, column: 1, scope: !539)
!586 = !{!"453"}
!587 = distinct !DISubprogram(name: "matchstar", scope: !3, file: !3, line: 400, type: !540, scopeLine: 401, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!588 = !DILocalVariable(name: "p", arg: 1, scope: !587, file: !3, line: 400, type: !70)
!589 = !DILocation(line: 400, column: 30, scope: !587)
!590 = !{!"400"}
!591 = !DILocalVariable(name: "pattern", arg: 2, scope: !587, file: !3, line: 400, type: !453)
!592 = !DILocation(line: 0, scope: !587)
!593 = !DILocalVariable(name: "text", arg: 3, scope: !587, file: !3, line: 400, type: !19)
!594 = !DILocalVariable(name: "matchlength", arg: 4, scope: !587, file: !3, line: 400, type: !111)
!595 = !DILocation(line: 402, column: 16, scope: !587)
!596 = !{!"402"}
!597 = !DILocalVariable(name: "prelen", scope: !587, file: !3, line: 402, type: !60)
!598 = !DILocalVariable(name: "prepoint", scope: !587, file: !3, line: 403, type: !19)
!599 = !DILocation(line: 404, column: 3, scope: !587)
!600 = !{!"404"}
!601 = !DILocation(line: 404, column: 11, scope: !587)
!602 = !DILocation(line: 404, column: 19, scope: !587)
!603 = !DILocation(line: 404, column: 28, scope: !587)
!604 = !DILocation(line: 404, column: 43, scope: !587)
!605 = !DILocation(line: 404, column: 31, scope: !587)
!606 = !DILocation(line: 406, column: 9, scope: !607)
!607 = distinct !DILexicalBlock(scope: !587, file: !3, line: 405, column: 3)
!608 = !{!"406"}
!609 = !DILocation(line: 407, column: 19, scope: !607)
!610 = !{!"407"}
!611 = distinct !{!611, !599, !612, !334}
!612 = !DILocation(line: 408, column: 3, scope: !587)
!613 = !DILocation(line: 409, column: 3, scope: !587)
!614 = !{!"409"}
!615 = !DILocation(line: 409, column: 15, scope: !587)
!616 = !DILocation(line: 411, column: 35, scope: !617)
!617 = distinct !DILexicalBlock(scope: !618, file: !3, line: 411, column: 9)
!618 = distinct !DILexicalBlock(scope: !587, file: !3, line: 410, column: 3)
!619 = !{!"411"}
!620 = !DILocation(line: 411, column: 9, scope: !617)
!621 = !DILocation(line: 411, column: 9, scope: !618)
!622 = !DILocation(line: 412, column: 7, scope: !617)
!623 = !{!"412"}
!624 = !DILocation(line: 413, column: 19, scope: !618)
!625 = !{!"413"}
!626 = distinct !{!626, !613, !627, !334}
!627 = !DILocation(line: 414, column: 3, scope: !587)
!628 = !DILocation(line: 416, column: 16, scope: !587)
!629 = !{!"416"}
!630 = !DILocation(line: 417, column: 3, scope: !587)
!631 = !{!"417"}
!632 = !DILocation(line: 418, column: 1, scope: !587)
!633 = !{!"418"}
!634 = distinct !DISubprogram(name: "matchplus", scope: !3, file: !3, line: 420, type: !540, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!635 = !DILocalVariable(name: "p", arg: 1, scope: !634, file: !3, line: 420, type: !70)
!636 = !DILocation(line: 420, column: 30, scope: !634)
!637 = !{!"420"}
!638 = !DILocalVariable(name: "pattern", arg: 2, scope: !634, file: !3, line: 420, type: !453)
!639 = !DILocation(line: 0, scope: !634)
!640 = !DILocalVariable(name: "text", arg: 3, scope: !634, file: !3, line: 420, type: !19)
!641 = !DILocalVariable(name: "matchlength", arg: 4, scope: !634, file: !3, line: 420, type: !111)
!642 = !DILocalVariable(name: "prepoint", scope: !634, file: !3, line: 422, type: !19)
!643 = !DILocation(line: 423, column: 3, scope: !634)
!644 = !{!"423"}
!645 = !DILocation(line: 423, column: 11, scope: !634)
!646 = !DILocation(line: 423, column: 19, scope: !634)
!647 = !DILocation(line: 423, column: 28, scope: !634)
!648 = !DILocation(line: 423, column: 43, scope: !634)
!649 = !DILocation(line: 423, column: 31, scope: !634)
!650 = !DILocation(line: 425, column: 9, scope: !651)
!651 = distinct !DILexicalBlock(scope: !634, file: !3, line: 424, column: 3)
!652 = !{!"425"}
!653 = !DILocation(line: 426, column: 19, scope: !651)
!654 = !{!"426"}
!655 = distinct !{!655, !643, !656, !334}
!656 = !DILocation(line: 427, column: 3, scope: !634)
!657 = !DILocation(line: 428, column: 3, scope: !634)
!658 = !{!"428"}
!659 = !DILocation(line: 428, column: 15, scope: !634)
!660 = !DILocation(line: 430, column: 35, scope: !661)
!661 = distinct !DILexicalBlock(scope: !662, file: !3, line: 430, column: 9)
!662 = distinct !DILexicalBlock(scope: !634, file: !3, line: 429, column: 3)
!663 = !{!"430"}
!664 = !DILocation(line: 430, column: 9, scope: !661)
!665 = !DILocation(line: 430, column: 9, scope: !662)
!666 = !DILocation(line: 431, column: 7, scope: !661)
!667 = !{!"431"}
!668 = !DILocation(line: 432, column: 19, scope: !662)
!669 = !{!"432"}
!670 = distinct !{!670, !657, !671, !334}
!671 = !DILocation(line: 433, column: 3, scope: !634)
!672 = !DILocation(line: 435, column: 3, scope: !634)
!673 = !{!"435"}
!674 = !DILocation(line: 436, column: 1, scope: !634)
!675 = !{!"436"}
!676 = distinct !DISubprogram(name: "matchone", scope: !3, file: !3, line: 383, type: !677, scopeLine: 384, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!677 = !DISubroutineType(types: !678)
!678 = !{!60, !70, !21}
!679 = !DILocalVariable(name: "p", arg: 1, scope: !676, file: !3, line: 383, type: !70)
!680 = !DILocation(line: 383, column: 29, scope: !676)
!681 = !{!"383"}
!682 = !DILocalVariable(name: "c", arg: 2, scope: !676, file: !3, line: 383, type: !21)
!683 = !DILocation(line: 0, scope: !676)
!684 = !DILocation(line: 385, column: 13, scope: !676)
!685 = !{!"385"}
!686 = !DILocation(line: 385, column: 11, scope: !676)
!687 = !DILocation(line: 385, column: 3, scope: !676)
!688 = !DILocation(line: 387, column: 33, scope: !689)
!689 = distinct !DILexicalBlock(scope: !676, file: !3, line: 386, column: 3)
!690 = !{!"387"}
!691 = !DILocation(line: 387, column: 26, scope: !689)
!692 = !DILocation(line: 388, column: 67, scope: !689)
!693 = !{!"388"}
!694 = !DILocation(line: 388, column: 69, scope: !689)
!695 = !DILocation(line: 388, column: 34, scope: !689)
!696 = !DILocation(line: 388, column: 26, scope: !689)
!697 = !DILocation(line: 389, column: 67, scope: !689)
!698 = !{!"389"}
!699 = !DILocation(line: 389, column: 69, scope: !689)
!700 = !DILocation(line: 389, column: 34, scope: !689)
!701 = !DILocation(line: 389, column: 33, scope: !689)
!702 = !DILocation(line: 389, column: 26, scope: !689)
!703 = !DILocation(line: 390, column: 34, scope: !689)
!704 = !{!"390"}
!705 = !DILocation(line: 390, column: 26, scope: !689)
!706 = !DILocation(line: 391, column: 34, scope: !689)
!707 = !{!"391"}
!708 = !DILocation(line: 391, column: 33, scope: !689)
!709 = !DILocation(line: 391, column: 26, scope: !689)
!710 = !DILocation(line: 392, column: 34, scope: !689)
!711 = !{!"392"}
!712 = !DILocation(line: 392, column: 26, scope: !689)
!713 = !DILocation(line: 393, column: 34, scope: !689)
!714 = !{!"393"}
!715 = !DILocation(line: 393, column: 33, scope: !689)
!716 = !DILocation(line: 393, column: 26, scope: !689)
!717 = !DILocation(line: 394, column: 34, scope: !689)
!718 = !{!"394"}
!719 = !DILocation(line: 394, column: 26, scope: !689)
!720 = !DILocation(line: 395, column: 34, scope: !689)
!721 = !{!"395"}
!722 = !DILocation(line: 395, column: 33, scope: !689)
!723 = !DILocation(line: 395, column: 26, scope: !689)
!724 = !DILocation(line: 396, column: 37, scope: !689)
!725 = !{!"396"}
!726 = !DILocation(line: 396, column: 39, scope: !689)
!727 = !DILocation(line: 396, column: 35, scope: !689)
!728 = !DILocation(line: 396, column: 45, scope: !689)
!729 = !DILocation(line: 396, column: 42, scope: !689)
!730 = !DILocation(line: 396, column: 26, scope: !689)
!731 = !DILocation(line: 0, scope: !689)
!732 = !DILocation(line: 398, column: 1, scope: !676)
!733 = !{!"398"}
!734 = distinct !DISubprogram(name: "matchdot", scope: !3, file: !3, line: 317, type: !735, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!735 = !DISubroutineType(types: !736)
!736 = !{!60, !21}
!737 = !DILocalVariable(name: "c", arg: 1, scope: !734, file: !3, line: 317, type: !21)
!738 = !DILocation(line: 0, scope: !734)
!739 = !DILocation(line: 321, column: 3, scope: !734)
!740 = !{!"321"}
!741 = distinct !DISubprogram(name: "matchcharclass", scope: !3, file: !3, line: 345, type: !742, scopeLine: 346, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!742 = !DISubroutineType(types: !743)
!743 = !{!60, !21, !19}
!744 = !DILocalVariable(name: "c", arg: 1, scope: !741, file: !3, line: 345, type: !21)
!745 = !DILocation(line: 0, scope: !741)
!746 = !DILocalVariable(name: "str", arg: 2, scope: !741, file: !3, line: 345, type: !19)
!747 = !DILocation(line: 347, column: 3, scope: !741)
!748 = !{!"347"}
!749 = !DILocation(line: 349, column: 9, scope: !750)
!750 = distinct !DILexicalBlock(scope: !751, file: !3, line: 349, column: 9)
!751 = distinct !DILexicalBlock(scope: !741, file: !3, line: 348, column: 3)
!752 = !{!"349"}
!753 = !DILocation(line: 349, column: 9, scope: !751)
!754 = !DILocation(line: 351, column: 7, scope: !755)
!755 = distinct !DILexicalBlock(scope: !750, file: !3, line: 350, column: 5)
!756 = !{!"351"}
!757 = !DILocation(line: 353, column: 14, scope: !758)
!758 = distinct !DILexicalBlock(scope: !750, file: !3, line: 353, column: 14)
!759 = !{!"353"}
!760 = !DILocation(line: 353, column: 21, scope: !758)
!761 = !DILocation(line: 353, column: 14, scope: !750)
!762 = !DILocation(line: 356, column: 11, scope: !763)
!763 = distinct !DILexicalBlock(scope: !758, file: !3, line: 354, column: 5)
!764 = !{!"356"}
!765 = !DILocation(line: 357, column: 11, scope: !766)
!766 = distinct !DILexicalBlock(scope: !763, file: !3, line: 357, column: 11)
!767 = !{!"357"}
!768 = !DILocation(line: 357, column: 11, scope: !763)
!769 = !DILocation(line: 359, column: 9, scope: !770)
!770 = distinct !DILexicalBlock(scope: !766, file: !3, line: 358, column: 7)
!771 = !{!"359"}
!772 = !DILocation(line: 361, column: 17, scope: !773)
!773 = distinct !DILexicalBlock(scope: !766, file: !3, line: 361, column: 16)
!774 = !{!"361"}
!775 = !DILocation(line: 361, column: 22, scope: !773)
!776 = !DILocation(line: 361, column: 19, scope: !773)
!777 = !DILocation(line: 361, column: 30, scope: !773)
!778 = !DILocation(line: 361, column: 34, scope: !773)
!779 = !DILocation(line: 361, column: 16, scope: !766)
!780 = !DILocation(line: 363, column: 9, scope: !781)
!781 = distinct !DILexicalBlock(scope: !773, file: !3, line: 362, column: 7)
!782 = !{!"363"}
!783 = !DILocation(line: 365, column: 5, scope: !763)
!784 = !{!"365"}
!785 = !DILocation(line: 366, column: 14, scope: !786)
!786 = distinct !DILexicalBlock(scope: !758, file: !3, line: 366, column: 14)
!787 = !{!"366"}
!788 = !DILocation(line: 366, column: 19, scope: !786)
!789 = !DILocation(line: 366, column: 16, scope: !786)
!790 = !DILocation(line: 366, column: 14, scope: !758)
!791 = !DILocation(line: 368, column: 11, scope: !792)
!792 = distinct !DILexicalBlock(scope: !793, file: !3, line: 368, column: 11)
!793 = distinct !DILexicalBlock(scope: !786, file: !3, line: 367, column: 5)
!794 = !{!"368"}
!795 = !DILocation(line: 368, column: 13, scope: !792)
!796 = !DILocation(line: 368, column: 11, scope: !793)
!797 = !DILocation(line: 370, column: 18, scope: !798)
!798 = distinct !DILexicalBlock(scope: !792, file: !3, line: 369, column: 7)
!799 = !{!"370"}
!800 = !DILocation(line: 370, column: 26, scope: !798)
!801 = !DILocation(line: 370, column: 35, scope: !798)
!802 = !DILocation(line: 370, column: 39, scope: !798)
!803 = !DILocation(line: 370, column: 46, scope: !798)
!804 = !DILocation(line: 370, column: 9, scope: !798)
!805 = !DILocation(line: 374, column: 9, scope: !806)
!806 = distinct !DILexicalBlock(scope: !792, file: !3, line: 373, column: 7)
!807 = !{!"374"}
!808 = !DILocation(line: 377, column: 3, scope: !751)
!809 = !{!"377"}
!810 = !DILocation(line: 378, column: 14, scope: !741)
!811 = !{!"378"}
!812 = !DILocation(line: 378, column: 10, scope: !741)
!813 = !DILocation(line: 378, column: 17, scope: !741)
!814 = distinct !{!814, !747, !815, !334}
!815 = !DILocation(line: 378, column: 24, scope: !741)
!816 = !DILocation(line: 380, column: 3, scope: !741)
!817 = !{!"380"}
!818 = !DILocation(line: 381, column: 1, scope: !741)
!819 = !{!"381"}
!820 = distinct !DISubprogram(name: "matchdigit", scope: !3, file: !3, line: 291, type: !735, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!821 = !DILocalVariable(name: "c", arg: 1, scope: !820, file: !3, line: 291, type: !21)
!822 = !DILocation(line: 0, scope: !820)
!823 = !DILocation(line: 293, column: 10, scope: !820)
!824 = !{!"293"}
!825 = !DILocation(line: 293, column: 3, scope: !820)
!826 = distinct !DISubprogram(name: "matchalphanum", scope: !3, file: !3, line: 303, type: !735, scopeLine: 304, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!827 = !DILocalVariable(name: "c", arg: 1, scope: !826, file: !3, line: 303, type: !21)
!828 = !DILocation(line: 0, scope: !826)
!829 = !DILocation(line: 305, column: 12, scope: !826)
!830 = !{!"305"}
!831 = !DILocation(line: 305, column: 14, scope: !826)
!832 = !DILocation(line: 305, column: 22, scope: !826)
!833 = !DILocation(line: 305, column: 25, scope: !826)
!834 = !DILocation(line: 305, column: 39, scope: !826)
!835 = !DILocation(line: 305, column: 42, scope: !826)
!836 = !DILocation(line: 305, column: 3, scope: !826)
!837 = distinct !DISubprogram(name: "matchwhitespace", scope: !3, file: !3, line: 299, type: !735, scopeLine: 300, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!838 = !DILocalVariable(name: "c", arg: 1, scope: !837, file: !3, line: 299, type: !21)
!839 = !DILocation(line: 0, scope: !837)
!840 = !DILocation(line: 301, column: 10, scope: !837)
!841 = !{!"301"}
!842 = !DILocation(line: 301, column: 3, scope: !837)
!843 = distinct !DISubprogram(name: "matchalpha", scope: !3, file: !3, line: 295, type: !735, scopeLine: 296, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!844 = !DILocalVariable(name: "c", arg: 1, scope: !843, file: !3, line: 295, type: !21)
!845 = !DILocation(line: 0, scope: !843)
!846 = !DILocation(line: 297, column: 10, scope: !843)
!847 = !{!"297"}
!848 = !DILocation(line: 297, column: 3, scope: !843)
!849 = distinct !DISubprogram(name: "matchrange", scope: !3, file: !3, line: 307, type: !742, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!850 = !DILocalVariable(name: "c", arg: 1, scope: !849, file: !3, line: 307, type: !21)
!851 = !DILocation(line: 0, scope: !849)
!852 = !DILocalVariable(name: "str", arg: 2, scope: !849, file: !3, line: 307, type: !19)
!853 = !DILocation(line: 309, column: 16, scope: !849)
!854 = !{!"309"}
!855 = !DILocation(line: 309, column: 18, scope: !849)
!856 = !DILocation(line: 310, column: 12, scope: !849)
!857 = !{!"310"}
!858 = !DILocation(line: 310, column: 16, scope: !849)
!859 = !DILocation(line: 310, column: 23, scope: !849)
!860 = !DILocation(line: 311, column: 12, scope: !849)
!861 = !{!"311"}
!862 = !DILocation(line: 311, column: 16, scope: !849)
!863 = !DILocation(line: 311, column: 23, scope: !849)
!864 = !DILocation(line: 312, column: 12, scope: !849)
!865 = !{!"312"}
!866 = !DILocation(line: 312, column: 16, scope: !849)
!867 = !DILocation(line: 312, column: 23, scope: !849)
!868 = !DILocation(line: 313, column: 12, scope: !849)
!869 = !{!"313"}
!870 = !DILocation(line: 313, column: 16, scope: !849)
!871 = !DILocation(line: 313, column: 23, scope: !849)
!872 = !DILocation(line: 314, column: 12, scope: !849)
!873 = !{!"314"}
!874 = !DILocation(line: 314, column: 21, scope: !849)
!875 = !DILocation(line: 314, column: 26, scope: !849)
!876 = !DILocation(line: 314, column: 23, scope: !849)
!877 = !DILocation(line: 315, column: 17, scope: !849)
!878 = !{!"315"}
!879 = !DILocation(line: 315, column: 21, scope: !849)
!880 = !DILocation(line: 315, column: 26, scope: !849)
!881 = !DILocation(line: 315, column: 23, scope: !849)
!882 = !DILocation(line: 309, column: 3, scope: !849)
!883 = distinct !DISubprogram(name: "matchmetachar", scope: !3, file: !3, line: 331, type: !742, scopeLine: 332, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!884 = !DILocalVariable(name: "c", arg: 1, scope: !883, file: !3, line: 331, type: !21)
!885 = !DILocation(line: 0, scope: !883)
!886 = !DILocalVariable(name: "str", arg: 2, scope: !883, file: !3, line: 331, type: !19)
!887 = !DILocation(line: 333, column: 11, scope: !883)
!888 = !{!"333"}
!889 = !DILocation(line: 333, column: 3, scope: !883)
!890 = !DILocation(line: 335, column: 23, scope: !891)
!891 = distinct !DILexicalBlock(scope: !883, file: !3, line: 334, column: 3)
!892 = !{!"335"}
!893 = !DILocation(line: 335, column: 15, scope: !891)
!894 = !DILocation(line: 336, column: 23, scope: !891)
!895 = !{!"336"}
!896 = !DILocation(line: 336, column: 22, scope: !891)
!897 = !DILocation(line: 336, column: 15, scope: !891)
!898 = !DILocation(line: 337, column: 23, scope: !891)
!899 = !{!"337"}
!900 = !DILocation(line: 337, column: 15, scope: !891)
!901 = !DILocation(line: 338, column: 23, scope: !891)
!902 = !{!"338"}
!903 = !DILocation(line: 338, column: 22, scope: !891)
!904 = !DILocation(line: 338, column: 15, scope: !891)
!905 = !DILocation(line: 339, column: 23, scope: !891)
!906 = !{!"339"}
!907 = !DILocation(line: 339, column: 15, scope: !891)
!908 = !DILocation(line: 340, column: 23, scope: !891)
!909 = !{!"340"}
!910 = !DILocation(line: 340, column: 22, scope: !891)
!911 = !DILocation(line: 340, column: 15, scope: !891)
!912 = !DILocation(line: 341, column: 23, scope: !891)
!913 = !{!"341"}
!914 = !DILocation(line: 341, column: 28, scope: !891)
!915 = !DILocation(line: 341, column: 25, scope: !891)
!916 = !DILocation(line: 341, column: 15, scope: !891)
!917 = !DILocation(line: 0, scope: !891)
!918 = !DILocation(line: 343, column: 1, scope: !883)
!919 = !{!"343"}
!920 = distinct !DISubprogram(name: "ismetachar", scope: !3, file: !3, line: 326, type: !735, scopeLine: 327, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!921 = !DILocalVariable(name: "c", arg: 1, scope: !920, file: !3, line: 326, type: !21)
!922 = !DILocation(line: 0, scope: !920)
!923 = !DILocation(line: 328, column: 12, scope: !920)
!924 = !{!"328"}
!925 = !DILocation(line: 328, column: 14, scope: !920)
!926 = !DILocation(line: 328, column: 22, scope: !920)
!927 = !DILocation(line: 328, column: 26, scope: !920)
!928 = !DILocation(line: 328, column: 28, scope: !920)
!929 = !DILocation(line: 328, column: 36, scope: !920)
!930 = !DILocation(line: 328, column: 40, scope: !920)
!931 = !DILocation(line: 328, column: 42, scope: !920)
!932 = !DILocation(line: 328, column: 50, scope: !920)
!933 = !DILocation(line: 328, column: 54, scope: !920)
!934 = !DILocation(line: 328, column: 56, scope: !920)
!935 = !DILocation(line: 328, column: 64, scope: !920)
!936 = !DILocation(line: 328, column: 68, scope: !920)
!937 = !DILocation(line: 328, column: 70, scope: !920)
!938 = !DILocation(line: 328, column: 78, scope: !920)
!939 = !DILocation(line: 328, column: 82, scope: !920)
!940 = !DILocation(line: 328, column: 84, scope: !920)
!941 = !DILocation(line: 328, column: 3, scope: !920)
!942 = distinct !DISubprogram(name: "re_print", scope: !3, file: !3, line: 251, type: !943, scopeLine: 252, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !22, retainedNodes: !68)
!943 = !DISubroutineType(types: !944)
!944 = !{null, !453}
!945 = !DILocalVariable(name: "pattern", arg: 1, scope: !942, file: !3, line: 251, type: !453)
!946 = !DILocation(line: 0, scope: !942)
!947 = !DILocalVariable(name: "types", scope: !942, file: !3, line: 253, type: !948)
!948 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 1088, elements: !949)
!949 = !{!950}
!950 = !DISubrange(count: 17)
!951 = !DILocation(line: 253, column: 15, scope: !942)
!952 = !{!"253"}
!953 = !DILocalVariable(name: "i", scope: !942, file: !3, line: 255, type: !60)
!954 = !DILocation(line: 258, column: 8, scope: !955)
!955 = distinct !DILexicalBlock(scope: !942, file: !3, line: 258, column: 3)
!956 = !{!"258"}
!957 = !DILocation(line: 0, scope: !955)
!958 = !DILocation(line: 258, column: 17, scope: !959)
!959 = distinct !DILexicalBlock(scope: !955, file: !3, line: 258, column: 3)
!960 = !DILocation(line: 258, column: 3, scope: !955)
!961 = !DILocation(line: 260, column: 9, scope: !962)
!962 = distinct !DILexicalBlock(scope: !963, file: !3, line: 260, column: 9)
!963 = distinct !DILexicalBlock(scope: !959, file: !3, line: 259, column: 3)
!964 = !{!"260"}
!965 = !DILocation(line: 260, column: 20, scope: !962)
!966 = !DILocation(line: 260, column: 25, scope: !962)
!967 = !DILocation(line: 260, column: 9, scope: !963)
!968 = !DILocation(line: 262, column: 7, scope: !969)
!969 = distinct !DILexicalBlock(scope: !962, file: !3, line: 261, column: 5)
!970 = !{!"262"}
!971 = !DILocation(line: 265, column: 30, scope: !963)
!972 = !{!"265"}
!973 = !DILocation(line: 265, column: 41, scope: !963)
!974 = !DILocation(line: 265, column: 24, scope: !963)
!975 = !DILocation(line: 265, column: 5, scope: !963)
!976 = !DILocation(line: 266, column: 9, scope: !977)
!977 = distinct !DILexicalBlock(scope: !963, file: !3, line: 266, column: 9)
!978 = !{!"266"}
!979 = !DILocation(line: 266, column: 20, scope: !977)
!980 = !DILocation(line: 266, column: 25, scope: !977)
!981 = !DILocation(line: 266, column: 39, scope: !977)
!982 = !DILocation(line: 266, column: 42, scope: !977)
!983 = !DILocation(line: 266, column: 53, scope: !977)
!984 = !DILocation(line: 266, column: 58, scope: !977)
!985 = !DILocation(line: 266, column: 9, scope: !963)
!986 = !DILocation(line: 268, column: 7, scope: !987)
!987 = distinct !DILexicalBlock(scope: !977, file: !3, line: 267, column: 5)
!988 = !{!"268"}
!989 = !DILocalVariable(name: "j", scope: !942, file: !3, line: 256, type: !60)
!990 = !DILocation(line: 269, column: 12, scope: !991)
!991 = distinct !DILexicalBlock(scope: !987, file: !3, line: 269, column: 7)
!992 = !{!"269"}
!993 = !DILocation(line: 0, scope: !991)
!994 = !DILocation(line: 269, column: 21, scope: !995)
!995 = distinct !DILexicalBlock(scope: !991, file: !3, line: 269, column: 7)
!996 = !DILocation(line: 269, column: 7, scope: !991)
!997 = !DILocation(line: 271, column: 13, scope: !998)
!998 = distinct !DILexicalBlock(scope: !995, file: !3, line: 270, column: 7)
!999 = !{!"271"}
!1000 = !DILocation(line: 271, column: 24, scope: !998)
!1001 = !DILocation(line: 271, column: 26, scope: !998)
!1002 = !DILocalVariable(name: "c", scope: !942, file: !3, line: 257, type: !21)
!1003 = !DILocation(line: 272, column: 14, scope: !1004)
!1004 = distinct !DILexicalBlock(scope: !998, file: !3, line: 272, column: 13)
!1005 = !{!"272"}
!1006 = !DILocation(line: 272, column: 16, scope: !1004)
!1007 = !DILocation(line: 272, column: 25, scope: !1004)
!1008 = !DILocation(line: 272, column: 29, scope: !1004)
!1009 = !DILocation(line: 272, column: 31, scope: !1004)
!1010 = !DILocation(line: 272, column: 13, scope: !998)
!1011 = !DILocation(line: 274, column: 11, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1004, file: !3, line: 273, column: 9)
!1013 = !{!"274"}
!1014 = !DILocation(line: 276, column: 22, scope: !998)
!1015 = !{!"276"}
!1016 = !DILocation(line: 276, column: 9, scope: !998)
!1017 = !DILocation(line: 277, column: 7, scope: !998)
!1018 = !{!"277"}
!1019 = !DILocation(line: 269, column: 43, scope: !995)
!1020 = !DILocation(line: 269, column: 7, scope: !995)
!1021 = distinct !{!1021, !996, !1022, !334}
!1022 = !DILocation(line: 277, column: 7, scope: !991)
!1023 = !DILocation(line: 278, column: 7, scope: !987)
!1024 = !{!"278"}
!1025 = !DILocation(line: 279, column: 5, scope: !987)
!1026 = !{!"279"}
!1027 = !DILocation(line: 280, column: 14, scope: !1028)
!1028 = distinct !DILexicalBlock(scope: !977, file: !3, line: 280, column: 14)
!1029 = !{!"280"}
!1030 = !DILocation(line: 280, column: 25, scope: !1028)
!1031 = !DILocation(line: 280, column: 30, scope: !1028)
!1032 = !DILocation(line: 280, column: 14, scope: !977)
!1033 = !DILocation(line: 282, column: 23, scope: !1034)
!1034 = distinct !DILexicalBlock(scope: !1028, file: !3, line: 281, column: 5)
!1035 = !{!"282"}
!1036 = !DILocation(line: 282, column: 34, scope: !1034)
!1037 = !DILocation(line: 282, column: 36, scope: !1034)
!1038 = !DILocation(line: 282, column: 7, scope: !1034)
!1039 = !DILocation(line: 283, column: 5, scope: !1034)
!1040 = !{!"283"}
!1041 = !DILocation(line: 284, column: 5, scope: !963)
!1042 = !{!"284"}
!1043 = !DILocation(line: 285, column: 3, scope: !963)
!1044 = !{!"285"}
!1045 = !DILocation(line: 258, column: 39, scope: !959)
!1046 = !DILocation(line: 258, column: 3, scope: !959)
!1047 = distinct !{!1047, !960, !1048, !334}
!1048 = !DILocation(line: 285, column: 3, scope: !955)
!1049 = !DILocation(line: 286, column: 1, scope: !942)
!1050 = !{!"286"}
!1051 = distinct !DISubprogram(name: "main", scope: !88, file: !88, line: 52, type: !1052, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !75, retainedNodes: !68)
!1052 = !DISubroutineType(types: !1053)
!1053 = !{!60}
!1054 = !{!"regex_workload.c"}
!1055 = !DILocalVariable(name: "corpus", scope: !1051, file: !88, line: 53, type: !1056)
!1056 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 262144, elements: !1057)
!1057 = !{!1058}
!1058 = !DISubrange(count: 4096)
!1059 = !DILocation(line: 53, column: 15, scope: !1051)
!1060 = !{!"53"}
!1061 = !DILocalVariable(name: "pattern_ids", scope: !1051, file: !88, line: 54, type: !1062)
!1062 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 32768, elements: !1057)
!1063 = !DILocation(line: 54, column: 17, scope: !1051)
!1064 = !{!"54"}
!1065 = !DILocalVariable(name: "expected_matches", scope: !1051, file: !88, line: 55, type: !1066)
!1066 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 131072, elements: !1057)
!1067 = !DILocation(line: 55, column: 7, scope: !1051)
!1068 = !{!"55"}
!1069 = !DILocalVariable(name: "seed", scope: !1051, file: !88, line: 56, type: !1070)
!1070 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !79, line: 26, baseType: !1071)
!1071 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !81, line: 42, baseType: !26)
!1072 = !DILocation(line: 56, column: 12, scope: !1051)
!1073 = !{!"56"}
!1074 = !DILocalVariable(name: "i", scope: !1075, file: !88, line: 58, type: !90)
!1075 = distinct !DILexicalBlock(scope: !1051, file: !88, line: 58, column: 3)
!1076 = !DILocation(line: 0, scope: !1075)
!1077 = !DILocation(line: 58, column: 8, scope: !1075)
!1078 = !{!"58"}
!1079 = !DILocation(line: 58, column: 24, scope: !1080)
!1080 = distinct !DILexicalBlock(scope: !1075, file: !88, line: 58, column: 3)
!1081 = !DILocation(line: 58, column: 3, scope: !1075)
!1082 = !DILocation(line: 59, column: 18, scope: !1083)
!1083 = distinct !DILexicalBlock(scope: !1080, file: !88, line: 58, column: 44)
!1084 = !{!"59"}
!1085 = !DILocalVariable(name: "r", scope: !1083, file: !88, line: 59, type: !1070)
!1086 = !DILocation(line: 0, scope: !1083)
!1087 = !DILocation(line: 60, column: 25, scope: !1083)
!1088 = !{!"60"}
!1089 = !DILocation(line: 60, column: 27, scope: !1083)
!1090 = !DILocalVariable(name: "pattern_id", scope: !1083, file: !88, line: 60, type: !90)
!1091 = !DILocation(line: 61, column: 28, scope: !1083)
!1092 = !{!"61"}
!1093 = !DILocation(line: 61, column: 34, scope: !1083)
!1094 = !DILocation(line: 61, column: 40, scope: !1083)
!1095 = !DILocalVariable(name: "should_match", scope: !1083, file: !88, line: 61, type: !60)
!1096 = !DILocation(line: 63, column: 22, scope: !1083)
!1097 = !{!"63"}
!1098 = !DILocation(line: 63, column: 5, scope: !1083)
!1099 = !DILocation(line: 63, column: 20, scope: !1083)
!1100 = !DILocation(line: 64, column: 5, scope: !1083)
!1101 = !{!"64"}
!1102 = !DILocation(line: 64, column: 25, scope: !1083)
!1103 = !DILocation(line: 65, column: 17, scope: !1083)
!1104 = !{!"65"}
!1105 = !DILocation(line: 65, column: 32, scope: !1083)
!1106 = !DILocation(line: 65, column: 52, scope: !1083)
!1107 = !DILocation(line: 66, column: 32, scope: !1083)
!1108 = !{!"66"}
!1109 = !DILocation(line: 66, column: 52, scope: !1083)
!1110 = !DILocation(line: 65, column: 5, scope: !1083)
!1111 = !DILocation(line: 65, column: 15, scope: !1083)
!1112 = !DILocation(line: 67, column: 3, scope: !1083)
!1113 = !{!"67"}
!1114 = !DILocation(line: 58, column: 39, scope: !1080)
!1115 = !DILocation(line: 58, column: 3, scope: !1080)
!1116 = distinct !{!1116, !1081, !1117, !334}
!1117 = !DILocation(line: 67, column: 3, scope: !1075)
!1118 = !DILocation(line: 69, column: 18, scope: !1051)
!1119 = !{!"69"}
!1120 = !DILocalVariable(name: "repeats", scope: !1051, file: !88, line: 69, type: !1121)
!1121 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!1122 = !DILocation(line: 0, scope: !1051)
!1123 = !DILocalVariable(name: "checksum", scope: !1051, file: !88, line: 70, type: !78)
!1124 = !DILocation(line: 71, column: 8, scope: !1051)
!1125 = !{!"71"}
!1126 = !DILocalVariable(name: "i", scope: !1127, file: !88, line: 73, type: !1121)
!1127 = distinct !DILexicalBlock(scope: !1051, file: !88, line: 73, column: 3)
!1128 = !DILocation(line: 0, scope: !1127)
!1129 = !DILocation(line: 73, column: 8, scope: !1127)
!1130 = !{!"73"}
!1131 = !DILocation(line: 73, column: 22, scope: !1132)
!1132 = distinct !DILexicalBlock(scope: !1127, file: !88, line: 73, column: 3)
!1133 = !DILocation(line: 73, column: 3, scope: !1127)
!1134 = !DILocation(line: 74, column: 18, scope: !1135)
!1135 = distinct !DILexicalBlock(scope: !1132, file: !88, line: 73, column: 38)
!1136 = !{!"74"}
!1137 = !DILocalVariable(name: "r", scope: !1135, file: !88, line: 74, type: !1070)
!1138 = !DILocation(line: 0, scope: !1135)
!1139 = !DILocation(line: 75, column: 26, scope: !1135)
!1140 = !DILocation(line: 75, column: 24, scope: !1135)
!1141 = !DILocalVariable(name: "corpus_id", scope: !1135, file: !88, line: 75, type: !90)
!1142 = !DILocation(line: 76, column: 25, scope: !1135)
!1143 = !{!"76"}
!1144 = !DILocalVariable(name: "pattern_id", scope: !1135, file: !88, line: 76, type: !90)
!1145 = !DILocalVariable(name: "match_length", scope: !1135, file: !88, line: 77, type: !60)
!1146 = !DILocation(line: 77, column: 9, scope: !1135)
!1147 = !{!"77"}
!1148 = !DILocation(line: 78, column: 29, scope: !1135)
!1149 = !{!"78"}
!1150 = !DILocation(line: 78, column: 49, scope: !1135)
!1151 = !DILocation(line: 78, column: 18, scope: !1135)
!1152 = !DILocalVariable(name: "regex", scope: !1135, file: !88, line: 78, type: !1153)
!1153 = !DIDerivedType(tag: DW_TAG_typedef, name: "re_t", file: !7, line: 46, baseType: !1154)
!1154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1155, size: 64)
!1155 = !DICompositeType(tag: DW_TAG_structure_type, name: "regex_t", file: !7, line: 46, flags: DIFlagFwdDecl)
!1156 = !DILocation(line: 79, column: 38, scope: !1135)
!1157 = !{!"79"}
!1158 = !DILocation(line: 79, column: 21, scope: !1135)
!1159 = !DILocalVariable(name: "match_pos", scope: !1135, file: !88, line: 79, type: !60)
!1160 = !DILocation(line: 80, column: 29, scope: !1135)
!1161 = !DILocalVariable(name: "matched", scope: !1135, file: !88, line: 80, type: !60)
!1162 = !DILocation(line: 82, column: 39, scope: !1135)
!1163 = !{!"82"}
!1164 = !DILocation(line: 82, column: 36, scope: !1135)
!1165 = !DILocation(line: 82, column: 17, scope: !1135)
!1166 = !DILocation(line: 82, column: 14, scope: !1135)
!1167 = !DILocation(line: 83, column: 28, scope: !1135)
!1168 = !DILocation(line: 83, column: 41, scope: !1135)
!1169 = !DILocation(line: 83, column: 17, scope: !1135)
!1170 = !DILocation(line: 83, column: 70, scope: !1135)
!1171 = !DILocation(line: 83, column: 46, scope: !1135)
!1172 = !DILocation(line: 83, column: 14, scope: !1135)
!1173 = !DILocation(line: 84, column: 3, scope: !1135)
!1174 = !{!"84"}
!1175 = !DILocation(line: 73, column: 33, scope: !1132)
!1176 = !DILocation(line: 73, column: 3, scope: !1132)
!1177 = distinct !{!1177, !1133, !1178, !334}
!1178 = !DILocation(line: 84, column: 3, scope: !1127)
!1179 = !DILocation(line: 86, column: 3, scope: !1051)
!1180 = !{!"86"}
!1181 = !DILocation(line: 87, column: 3, scope: !1051)
!1182 = !{!"87"}
!1183 = distinct !DISubprogram(name: "next_u32", scope: !88, file: !88, line: 29, type: !1184, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !75, retainedNodes: !68)
!1184 = !DISubroutineType(types: !1185)
!1185 = !{!1070, !1186}
!1186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1070, size: 64)
!1187 = !DILocalVariable(name: "state", arg: 1, scope: !1183, file: !88, line: 29, type: !1186)
!1188 = !DILocation(line: 0, scope: !1183)
!1189 = !DILocation(line: 30, column: 16, scope: !1183)
!1190 = !{!"30"}
!1191 = !DILocalVariable(name: "x", scope: !1183, file: !88, line: 30, type: !1070)
!1192 = !DILocation(line: 31, column: 10, scope: !1183)
!1193 = !{!"31"}
!1194 = !DILocation(line: 31, column: 5, scope: !1183)
!1195 = !DILocation(line: 32, column: 10, scope: !1183)
!1196 = !{!"32"}
!1197 = !DILocation(line: 32, column: 5, scope: !1183)
!1198 = !DILocation(line: 33, column: 10, scope: !1183)
!1199 = !{!"33"}
!1200 = !DILocation(line: 33, column: 5, scope: !1183)
!1201 = !DILocation(line: 34, column: 10, scope: !1183)
!1202 = !{!"34"}
!1203 = !DILocation(line: 35, column: 3, scope: !1183)
!1204 = !{!"35"}
!1205 = distinct !DISubprogram(name: "read_repeats", scope: !88, file: !88, line: 38, type: !1206, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !75, retainedNodes: !68)
!1206 = !DISubroutineType(types: !1207)
!1207 = !{!1121}
!1208 = !DILocation(line: 39, column: 21, scope: !1205)
!1209 = !{!"39"}
!1210 = !DILocalVariable(name: "raw", scope: !1205, file: !88, line: 39, type: !19)
!1211 = !DILocation(line: 0, scope: !1205)
!1212 = !DILocation(line: 40, column: 11, scope: !1213)
!1213 = distinct !DILexicalBlock(scope: !1205, file: !88, line: 40, column: 7)
!1214 = !{!"40"}
!1215 = !DILocation(line: 40, column: 19, scope: !1213)
!1216 = !DILocation(line: 40, column: 22, scope: !1213)
!1217 = !DILocation(line: 40, column: 29, scope: !1213)
!1218 = !DILocation(line: 40, column: 7, scope: !1205)
!1219 = !DILocation(line: 41, column: 5, scope: !1220)
!1220 = distinct !DILexicalBlock(scope: !1213, file: !88, line: 40, column: 38)
!1221 = !{!"41"}
!1222 = !DILocalVariable(name: "end", scope: !1205, file: !88, line: 44, type: !1223)
!1223 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!1224 = !DILocation(line: 44, column: 9, scope: !1205)
!1225 = !{!"44"}
!1226 = !DILocation(line: 45, column: 18, scope: !1205)
!1227 = !{!"45"}
!1228 = !DILocalVariable(name: "repeats", scope: !1205, file: !88, line: 45, type: !1121)
!1229 = !DILocation(line: 46, column: 7, scope: !1230)
!1230 = distinct !DILexicalBlock(scope: !1205, file: !88, line: 46, column: 7)
!1231 = !{!"46"}
!1232 = !DILocation(line: 46, column: 11, scope: !1230)
!1233 = !DILocation(line: 46, column: 18, scope: !1230)
!1234 = !DILocation(line: 46, column: 29, scope: !1230)
!1235 = !DILocation(line: 46, column: 7, scope: !1205)
!1236 = !DILocation(line: 47, column: 5, scope: !1237)
!1237 = distinct !DILexicalBlock(scope: !1230, file: !88, line: 46, column: 35)
!1238 = !{!"47"}
!1239 = !DILocation(line: 49, column: 3, scope: !1205)
!1240 = !{!"49"}
!1241 = !DILocation(line: 50, column: 1, scope: !1205)
!1242 = !{!"50"}
