; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/tiny_regex_c/naive/tiny_regex_c.naive-merged.bc'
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
  %1 = add nsw i32 %j.0, 1, !dbg !133, !sourceFile !114, !mergedLineNum !134
  %2 = icmp slt i32 %1, 30, !dbg !135, !sourceFile !114, !mergedLineNum !134
  %moved.sel = select i1 %cmp, i1 %2, i1 false, !dbg !123
  br label %land.end

land.end:                                         ; preds = %while.cond
  br i1 %moved.sel, label %while.body, label %while.end174, !dbg !127, !sourceFile !114, !mergedLineNum !128

while.body:                                       ; preds = %land.end
  %idxprom4 = sext i32 %i.0 to i64, !dbg !136, !sourceFile !114, !mergedLineNum !138
  %arrayidx5 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom4, !dbg !136, !sourceFile !114, !mergedLineNum !138
  %3 = load i8, i8* %arrayidx5, align 1, !dbg !136, !sourceFile !114, !mergedLineNum !138
  call void @llvm.dbg.value(metadata i8 %3, metadata !139, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %conv6 = sext i8 %3 to i32, !dbg !140, !sourceFile !114, !mergedLineNum !141
  switch i32 %conv6, label %sw.default156 [
    i32 94, label %sw.bb
    i32 36, label %sw.bb9
    i32 46, label %sw.bb13
    i32 42, label %sw.bb17
    i32 43, label %sw.bb21
    i32 63, label %sw.bb25
    i32 92, label %sw.bb29
    i32 91, label %sw.bb71
  ], !dbg !142, !sourceFile !114, !mergedLineNum !141

sw.bb:                                            ; preds = %while.body
  %idxprom7 = sext i32 %j.0 to i64, !dbg !143, !sourceFile !114, !mergedLineNum !146
  %arrayidx8 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom7, !dbg !143, !sourceFile !114, !mergedLineNum !146
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx8, i32 0, i32 0, !dbg !147, !sourceFile !114, !mergedLineNum !146
  store i8 2, i8* %type, align 16, !dbg !148, !sourceFile !114, !mergedLineNum !146
  br label %sw.epilog164, !dbg !149, !sourceFile !114, !mergedLineNum !146

sw.bb9:                                           ; preds = %while.body
  %idxprom10 = sext i32 %j.0 to i64, !dbg !150, !sourceFile !114, !mergedLineNum !152
  %arrayidx11 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom10, !dbg !150, !sourceFile !114, !mergedLineNum !152
  %type12 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx11, i32 0, i32 0, !dbg !153, !sourceFile !114, !mergedLineNum !152
  store i8 3, i8* %type12, align 16, !dbg !154, !sourceFile !114, !mergedLineNum !152
  br label %sw.epilog164, !dbg !155, !sourceFile !114, !mergedLineNum !152

sw.bb13:                                          ; preds = %while.body
  %idxprom14 = sext i32 %j.0 to i64, !dbg !156, !sourceFile !114, !mergedLineNum !158
  %arrayidx15 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom14, !dbg !156, !sourceFile !114, !mergedLineNum !158
  %type16 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx15, i32 0, i32 0, !dbg !159, !sourceFile !114, !mergedLineNum !158
  store i8 1, i8* %type16, align 16, !dbg !160, !sourceFile !114, !mergedLineNum !158
  br label %sw.epilog164, !dbg !161, !sourceFile !114, !mergedLineNum !158

sw.bb17:                                          ; preds = %while.body
  %idxprom18 = sext i32 %j.0 to i64, !dbg !162, !sourceFile !114, !mergedLineNum !164
  %arrayidx19 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom18, !dbg !162, !sourceFile !114, !mergedLineNum !164
  %type20 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx19, i32 0, i32 0, !dbg !165, !sourceFile !114, !mergedLineNum !164
  store i8 5, i8* %type20, align 16, !dbg !166, !sourceFile !114, !mergedLineNum !164
  br label %sw.epilog164, !dbg !167, !sourceFile !114, !mergedLineNum !164

sw.bb21:                                          ; preds = %while.body
  %idxprom22 = sext i32 %j.0 to i64, !dbg !168, !sourceFile !114, !mergedLineNum !170
  %arrayidx23 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom22, !dbg !168, !sourceFile !114, !mergedLineNum !170
  %type24 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx23, i32 0, i32 0, !dbg !171, !sourceFile !114, !mergedLineNum !170
  store i8 6, i8* %type24, align 16, !dbg !172, !sourceFile !114, !mergedLineNum !170
  br label %sw.epilog164, !dbg !173, !sourceFile !114, !mergedLineNum !170

sw.bb25:                                          ; preds = %while.body
  %idxprom26 = sext i32 %j.0 to i64, !dbg !174, !sourceFile !114, !mergedLineNum !176
  %arrayidx27 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom26, !dbg !174, !sourceFile !114, !mergedLineNum !176
  %type28 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx27, i32 0, i32 0, !dbg !177, !sourceFile !114, !mergedLineNum !176
  store i8 4, i8* %type28, align 16, !dbg !178, !sourceFile !114, !mergedLineNum !176
  br label %sw.epilog164, !dbg !179, !sourceFile !114, !mergedLineNum !176

sw.bb29:                                          ; preds = %while.body
  %add30 = add nsw i32 %i.0, 1, !dbg !180, !sourceFile !114, !mergedLineNum !183
  %idxprom31 = sext i32 %add30 to i64, !dbg !184, !sourceFile !114, !mergedLineNum !183
  %arrayidx32 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom31, !dbg !184, !sourceFile !114, !mergedLineNum !183
  %4 = load i8, i8* %arrayidx32, align 1, !dbg !184, !sourceFile !114, !mergedLineNum !183
  %conv33 = sext i8 %4 to i32, !dbg !184, !sourceFile !114, !mergedLineNum !183
  %cmp34 = icmp ne i32 %conv33, 0, !dbg !185, !sourceFile !114, !mergedLineNum !183
  br i1 %cmp34, label %if.then, label %if.end, !dbg !186, !sourceFile !114, !mergedLineNum !183

if.then:                                          ; preds = %sw.bb29
  %add36 = add nsw i32 %i.0, 1, !dbg !187, !sourceFile !114, !mergedLineNum !189
  call void @llvm.dbg.value(metadata i32 %add36, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom37 = sext i32 %add36 to i64, !dbg !190, !sourceFile !114, !mergedLineNum !191
  %arrayidx38 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom37, !dbg !190, !sourceFile !114, !mergedLineNum !191
  %5 = load i8, i8* %arrayidx38, align 1, !dbg !190, !sourceFile !114, !mergedLineNum !191
  %conv39 = sext i8 %5 to i32, !dbg !190, !sourceFile !114, !mergedLineNum !191
  switch i32 %conv39, label %sw.default [
    i32 100, label %sw.bb40
    i32 68, label %sw.bb44
    i32 119, label %sw.bb48
    i32 87, label %sw.bb52
    i32 115, label %sw.bb56
    i32 83, label %sw.bb60
  ], !dbg !192, !sourceFile !114, !mergedLineNum !191

sw.bb40:                                          ; preds = %if.then
  %idxprom41 = sext i32 %j.0 to i64, !dbg !193, !sourceFile !114, !mergedLineNum !196
  %arrayidx42 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom41, !dbg !193, !sourceFile !114, !mergedLineNum !196
  %type43 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx42, i32 0, i32 0, !dbg !197, !sourceFile !114, !mergedLineNum !196
  store i8 10, i8* %type43, align 16, !dbg !198, !sourceFile !114, !mergedLineNum !196
  br label %sw.epilog, !dbg !199, !sourceFile !114, !mergedLineNum !196

sw.bb44:                                          ; preds = %if.then
  %idxprom45 = sext i32 %j.0 to i64, !dbg !200, !sourceFile !114, !mergedLineNum !202
  %arrayidx46 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom45, !dbg !200, !sourceFile !114, !mergedLineNum !202
  %type47 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx46, i32 0, i32 0, !dbg !203, !sourceFile !114, !mergedLineNum !202
  store i8 11, i8* %type47, align 16, !dbg !204, !sourceFile !114, !mergedLineNum !202
  br label %sw.epilog, !dbg !205, !sourceFile !114, !mergedLineNum !202

sw.bb48:                                          ; preds = %if.then
  %idxprom49 = sext i32 %j.0 to i64, !dbg !206, !sourceFile !114, !mergedLineNum !208
  %arrayidx50 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom49, !dbg !206, !sourceFile !114, !mergedLineNum !208
  %type51 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx50, i32 0, i32 0, !dbg !209, !sourceFile !114, !mergedLineNum !208
  store i8 12, i8* %type51, align 16, !dbg !210, !sourceFile !114, !mergedLineNum !208
  br label %sw.epilog, !dbg !211, !sourceFile !114, !mergedLineNum !208

sw.bb52:                                          ; preds = %if.then
  %idxprom53 = sext i32 %j.0 to i64, !dbg !212, !sourceFile !114, !mergedLineNum !214
  %arrayidx54 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom53, !dbg !212, !sourceFile !114, !mergedLineNum !214
  %type55 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx54, i32 0, i32 0, !dbg !215, !sourceFile !114, !mergedLineNum !214
  store i8 13, i8* %type55, align 16, !dbg !216, !sourceFile !114, !mergedLineNum !214
  br label %sw.epilog, !dbg !217, !sourceFile !114, !mergedLineNum !214

sw.bb56:                                          ; preds = %if.then
  %idxprom57 = sext i32 %j.0 to i64, !dbg !218, !sourceFile !114, !mergedLineNum !220
  %arrayidx58 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom57, !dbg !218, !sourceFile !114, !mergedLineNum !220
  %type59 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx58, i32 0, i32 0, !dbg !221, !sourceFile !114, !mergedLineNum !220
  store i8 14, i8* %type59, align 16, !dbg !222, !sourceFile !114, !mergedLineNum !220
  br label %sw.epilog, !dbg !223, !sourceFile !114, !mergedLineNum !220

sw.bb60:                                          ; preds = %if.then
  %idxprom61 = sext i32 %j.0 to i64, !dbg !224, !sourceFile !114, !mergedLineNum !226
  %arrayidx62 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom61, !dbg !224, !sourceFile !114, !mergedLineNum !226
  %type63 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx62, i32 0, i32 0, !dbg !227, !sourceFile !114, !mergedLineNum !226
  store i8 15, i8* %type63, align 16, !dbg !228, !sourceFile !114, !mergedLineNum !226
  br label %sw.epilog, !dbg !229, !sourceFile !114, !mergedLineNum !226

sw.default:                                       ; preds = %if.then
  %idxprom64 = sext i32 %j.0 to i64, !dbg !230, !sourceFile !114, !mergedLineNum !232
  %arrayidx65 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom64, !dbg !230, !sourceFile !114, !mergedLineNum !232
  %type66 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx65, i32 0, i32 0, !dbg !233, !sourceFile !114, !mergedLineNum !232
  store i8 7, i8* %type66, align 16, !dbg !234, !sourceFile !114, !mergedLineNum !232
  %idxprom67 = sext i32 %add36 to i64, !dbg !235, !sourceFile !114, !mergedLineNum !236
  %arrayidx68 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom67, !dbg !235, !sourceFile !114, !mergedLineNum !236
  %6 = load i8, i8* %arrayidx68, align 1, !dbg !235, !sourceFile !114, !mergedLineNum !236
  %idxprom69 = sext i32 %j.0 to i64, !dbg !237, !sourceFile !114, !mergedLineNum !236
  %arrayidx70 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom69, !dbg !237, !sourceFile !114, !mergedLineNum !236
  %u = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx70, i32 0, i32 1, !dbg !238, !sourceFile !114, !mergedLineNum !236
  %ch = bitcast %union.anon* %u to i8*, !dbg !239, !sourceFile !114, !mergedLineNum !236
  store i8 %6, i8* %ch, align 8, !dbg !240, !sourceFile !114, !mergedLineNum !236
  br label %sw.epilog, !dbg !241, !sourceFile !114, !mergedLineNum !242

sw.epilog:                                        ; preds = %sw.default, %sw.bb60, %sw.bb56, %sw.bb52, %sw.bb48, %sw.bb44, %sw.bb40
  br label %if.end, !dbg !243, !sourceFile !114, !mergedLineNum !244

if.end:                                           ; preds = %sw.epilog, %sw.bb29
  %i.1 = phi i32 [ %add36, %sw.epilog ], [ %i.0, %sw.bb29 ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  br label %sw.epilog164, !dbg !245, !sourceFile !114, !mergedLineNum !246

sw.bb71:                                          ; preds = %while.body
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.0, metadata !247, metadata !DIExpression()), !dbg !249, !sourceFile !114, !mergedLineNum !115
  %add72 = add nsw i32 %i.0, 1, !dbg !250, !sourceFile !114, !mergedLineNum !252
  %idxprom73 = sext i32 %add72 to i64, !dbg !253, !sourceFile !114, !mergedLineNum !252
  %arrayidx74 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom73, !dbg !253, !sourceFile !114, !mergedLineNum !252
  %7 = load i8, i8* %arrayidx74, align 1, !dbg !253, !sourceFile !114, !mergedLineNum !252
  %conv75 = sext i8 %7 to i32, !dbg !253, !sourceFile !114, !mergedLineNum !252
  %cmp76 = icmp eq i32 %conv75, 94, !dbg !254, !sourceFile !114, !mergedLineNum !252
  br i1 %cmp76, label %if.then78, label %if.else, !dbg !255, !sourceFile !114, !mergedLineNum !252

if.then78:                                        ; preds = %sw.bb71
  %idxprom79 = sext i32 %j.0 to i64, !dbg !256, !sourceFile !114, !mergedLineNum !258
  %arrayidx80 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom79, !dbg !256, !sourceFile !114, !mergedLineNum !258
  %type81 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx80, i32 0, i32 0, !dbg !259, !sourceFile !114, !mergedLineNum !258
  store i8 9, i8* %type81, align 16, !dbg !260, !sourceFile !114, !mergedLineNum !258
  %add82 = add nsw i32 %i.0, 1, !dbg !261, !sourceFile !114, !mergedLineNum !262
  call void @llvm.dbg.value(metadata i32 %add82, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %add83 = add nsw i32 %add82, 1, !dbg !263, !sourceFile !114, !mergedLineNum !265
  %idxprom84 = sext i32 %add83 to i64, !dbg !266, !sourceFile !114, !mergedLineNum !265
  %arrayidx85 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom84, !dbg !266, !sourceFile !114, !mergedLineNum !265
  %8 = load i8, i8* %arrayidx85, align 1, !dbg !266, !sourceFile !114, !mergedLineNum !265
  %conv86 = sext i8 %8 to i32, !dbg !266, !sourceFile !114, !mergedLineNum !265
  %cmp87 = icmp eq i32 %conv86, 0, !dbg !267, !sourceFile !114, !mergedLineNum !265
  br i1 %cmp87, label %if.then89, label %if.end90, !dbg !268, !sourceFile !114, !mergedLineNum !265

if.then89:                                        ; preds = %if.then78
  br label %return, !dbg !269, !sourceFile !114, !mergedLineNum !271

if.end90:                                         ; preds = %if.then78
  br label %if.end94, !dbg !272, !sourceFile !114, !mergedLineNum !273

if.else:                                          ; preds = %sw.bb71
  %idxprom91 = sext i32 %j.0 to i64, !dbg !274, !sourceFile !114, !mergedLineNum !276
  %arrayidx92 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom91, !dbg !274, !sourceFile !114, !mergedLineNum !276
  %type93 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx92, i32 0, i32 0, !dbg !277, !sourceFile !114, !mergedLineNum !276
  store i8 8, i8* %type93, align 16, !dbg !278, !sourceFile !114, !mergedLineNum !276
  br label %if.end94, !sourceFile !114, !mergedLineNum !279

if.end94:                                         ; preds = %if.else, %if.end90
  %i.2 = phi i32 [ %add82, %if.end90 ], [ %i.0, %if.else ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  br label %while.cond95, !dbg !280, !sourceFile !114, !mergedLineNum !281

while.cond95:                                     ; preds = %if.end138, %if.end94
  %i.3 = phi i32 [ %i.2, %if.end94 ], [ %i.4, %if.end138 ], !dbg !249, !sourceFile !114, !mergedLineNum !115
  %ccl_bufidx.1 = phi i32 [ %ccl_bufidx.0, %if.end94 ], [ %inc141, %if.end138 ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.1, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.3, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %inc = add nsw i32 %i.3, 1, !dbg !282, !sourceFile !114, !mergedLineNum !281
  call void @llvm.dbg.value(metadata i32 %inc, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom96 = sext i32 %inc to i64, !dbg !283, !sourceFile !114, !mergedLineNum !281
  %arrayidx97 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom96, !dbg !283, !sourceFile !114, !mergedLineNum !281
  %9 = load i8, i8* %arrayidx97, align 1, !dbg !283, !sourceFile !114, !mergedLineNum !281
  %conv98 = sext i8 %9 to i32, !dbg !283, !sourceFile !114, !mergedLineNum !281
  %cmp99 = icmp ne i32 %conv98, 93, !dbg !284, !sourceFile !114, !mergedLineNum !281
  %10 = sext i32 %inc to i64, !dbg !285, !sourceFile !114, !mergedLineNum !286
  %11 = getelementptr inbounds i8, i8* %pattern, i64 %10, !dbg !285, !sourceFile !114, !mergedLineNum !286
  %12 = load i8, i8* %11, align 1, !dbg !285, !sourceFile !114, !mergedLineNum !286
  %13 = sext i8 %12 to i32, !dbg !285, !sourceFile !114, !mergedLineNum !286
  %14 = icmp ne i32 %13, 0, !dbg !287, !sourceFile !114, !mergedLineNum !286
  %moved.sel5 = select i1 %cmp99, i1 %14, i1 false, !dbg !249
  br label %land.end107

land.end107:                                      ; preds = %while.cond95
  br i1 %moved.sel5, label %while.body108, label %while.end, !dbg !280, !sourceFile !114, !mergedLineNum !281

while.body108:                                    ; preds = %land.end107
  %idxprom109 = sext i32 %inc to i64, !dbg !288, !sourceFile !114, !mergedLineNum !291
  %arrayidx110 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom109, !dbg !288, !sourceFile !114, !mergedLineNum !291
  %15 = load i8, i8* %arrayidx110, align 1, !dbg !288, !sourceFile !114, !mergedLineNum !291
  %conv111 = sext i8 %15 to i32, !dbg !288, !sourceFile !114, !mergedLineNum !291
  %cmp112 = icmp eq i32 %conv111, 92, !dbg !292, !sourceFile !114, !mergedLineNum !291
  br i1 %cmp112, label %if.then114, label %if.else133, !dbg !293, !sourceFile !114, !mergedLineNum !291

if.then114:                                       ; preds = %while.body108
  %cmp115 = icmp sge i32 %ccl_bufidx.1, 39, !dbg !294, !sourceFile !114, !mergedLineNum !297
  br i1 %cmp115, label %if.then117, label %if.end118, !dbg !298, !sourceFile !114, !mergedLineNum !297

if.then117:                                       ; preds = %if.then114
  br label %return, !dbg !299, !sourceFile !114, !mergedLineNum !301

if.end118:                                        ; preds = %if.then114
  %add119 = add nsw i32 %inc, 1, !dbg !302, !sourceFile !114, !mergedLineNum !304
  %idxprom120 = sext i32 %add119 to i64, !dbg !305, !sourceFile !114, !mergedLineNum !304
  %arrayidx121 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom120, !dbg !305, !sourceFile !114, !mergedLineNum !304
  %16 = load i8, i8* %arrayidx121, align 1, !dbg !305, !sourceFile !114, !mergedLineNum !304
  %conv122 = sext i8 %16 to i32, !dbg !305, !sourceFile !114, !mergedLineNum !304
  %cmp123 = icmp eq i32 %conv122, 0, !dbg !306, !sourceFile !114, !mergedLineNum !304
  br i1 %cmp123, label %if.then125, label %if.end126, !dbg !307, !sourceFile !114, !mergedLineNum !304

if.then125:                                       ; preds = %if.end118
  br label %return, !dbg !308, !sourceFile !114, !mergedLineNum !310

if.end126:                                        ; preds = %if.end118
  %inc127 = add nsw i32 %inc, 1, !dbg !311, !sourceFile !114, !mergedLineNum !312
  call void @llvm.dbg.value(metadata i32 %inc127, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom128 = sext i32 %inc to i64, !dbg !313, !sourceFile !114, !mergedLineNum !312
  %arrayidx129 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom128, !dbg !313, !sourceFile !114, !mergedLineNum !312
  %17 = load i8, i8* %arrayidx129, align 1, !dbg !313, !sourceFile !114, !mergedLineNum !312
  %inc130 = add nsw i32 %ccl_bufidx.1, 1, !dbg !314, !sourceFile !114, !mergedLineNum !312
  call void @llvm.dbg.value(metadata i32 %inc130, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom131 = sext i32 %ccl_bufidx.1 to i64, !dbg !315, !sourceFile !114, !mergedLineNum !312
  %arrayidx132 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom131, !dbg !315, !sourceFile !114, !mergedLineNum !312
  store i8 %17, i8* %arrayidx132, align 1, !dbg !316, !sourceFile !114, !mergedLineNum !312
  br label %if.end138, !dbg !317, !sourceFile !114, !mergedLineNum !318

if.else133:                                       ; preds = %while.body108
  %cmp134 = icmp sge i32 %ccl_bufidx.1, 40, !dbg !319, !sourceFile !114, !mergedLineNum !321
  br i1 %cmp134, label %if.then136, label %if.end137, !dbg !322, !sourceFile !114, !mergedLineNum !321

if.then136:                                       ; preds = %if.else133
  br label %return, !dbg !323, !sourceFile !114, !mergedLineNum !325

if.end137:                                        ; preds = %if.else133
  br label %if.end138, !sourceFile !114, !mergedLineNum !279

if.end138:                                        ; preds = %if.end137, %if.end126
  %i.4 = phi i32 [ %inc127, %if.end126 ], [ %inc, %if.end137 ], !dbg !249, !sourceFile !114, !mergedLineNum !115
  %ccl_bufidx.2 = phi i32 [ %inc130, %if.end126 ], [ %ccl_bufidx.1, %if.end137 ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.2, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.4, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom139 = sext i32 %i.4 to i64, !dbg !326, !sourceFile !114, !mergedLineNum !327
  %arrayidx140 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom139, !dbg !326, !sourceFile !114, !mergedLineNum !327
  %18 = load i8, i8* %arrayidx140, align 1, !dbg !326, !sourceFile !114, !mergedLineNum !327
  %inc141 = add nsw i32 %ccl_bufidx.2, 1, !dbg !328, !sourceFile !114, !mergedLineNum !327
  call void @llvm.dbg.value(metadata i32 %inc141, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom142 = sext i32 %ccl_bufidx.2 to i64, !dbg !329, !sourceFile !114, !mergedLineNum !327
  %arrayidx143 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom142, !dbg !329, !sourceFile !114, !mergedLineNum !327
  store i8 %18, i8* %arrayidx143, align 1, !dbg !330, !sourceFile !114, !mergedLineNum !327
  br label %while.cond95, !dbg !280, !llvm.loop !331, !sourceFile !114, !mergedLineNum !281

while.end:                                        ; preds = %land.end107
  %cmp144 = icmp sge i32 %ccl_bufidx.1, 40, !dbg !334, !sourceFile !114, !mergedLineNum !336
  br i1 %cmp144, label %if.then146, label %if.end147, !dbg !337, !sourceFile !114, !mergedLineNum !336

if.then146:                                       ; preds = %while.end
  br label %return, !dbg !338, !sourceFile !114, !mergedLineNum !340

if.end147:                                        ; preds = %while.end
  %inc148 = add nsw i32 %ccl_bufidx.1, 1, !dbg !341, !sourceFile !114, !mergedLineNum !342
  call void @llvm.dbg.value(metadata i32 %inc148, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom149 = sext i32 %ccl_bufidx.1 to i64, !dbg !343, !sourceFile !114, !mergedLineNum !342
  %arrayidx150 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom149, !dbg !343, !sourceFile !114, !mergedLineNum !342
  store i8 0, i8* %arrayidx150, align 1, !dbg !344, !sourceFile !114, !mergedLineNum !342
  %idxprom151 = sext i32 %ccl_bufidx.0 to i64, !dbg !345, !sourceFile !114, !mergedLineNum !346
  %arrayidx152 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom151, !dbg !345, !sourceFile !114, !mergedLineNum !346
  %idxprom153 = sext i32 %j.0 to i64, !dbg !347, !sourceFile !114, !mergedLineNum !346
  %arrayidx154 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom153, !dbg !347, !sourceFile !114, !mergedLineNum !346
  %u155 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx154, i32 0, i32 1, !dbg !348, !sourceFile !114, !mergedLineNum !346
  %ccl = bitcast %union.anon* %u155 to i8**, !dbg !349, !sourceFile !114, !mergedLineNum !346
  store i8* %arrayidx152, i8** %ccl, align 8, !dbg !350, !sourceFile !114, !mergedLineNum !346
  br label %sw.epilog164, !dbg !351, !sourceFile !114, !mergedLineNum !352

sw.default156:                                    ; preds = %while.body
  %idxprom157 = sext i32 %j.0 to i64, !dbg !353, !sourceFile !114, !mergedLineNum !355
  %arrayidx158 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom157, !dbg !353, !sourceFile !114, !mergedLineNum !355
  %type159 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx158, i32 0, i32 0, !dbg !356, !sourceFile !114, !mergedLineNum !355
  store i8 7, i8* %type159, align 16, !dbg !357, !sourceFile !114, !mergedLineNum !355
  %idxprom160 = sext i32 %j.0 to i64, !dbg !358, !sourceFile !114, !mergedLineNum !359
  %arrayidx161 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom160, !dbg !358, !sourceFile !114, !mergedLineNum !359
  %u162 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx161, i32 0, i32 1, !dbg !360, !sourceFile !114, !mergedLineNum !359
  %ch163 = bitcast %union.anon* %u162 to i8*, !dbg !361, !sourceFile !114, !mergedLineNum !359
  store i8 %3, i8* %ch163, align 8, !dbg !362, !sourceFile !114, !mergedLineNum !359
  br label %sw.epilog164, !dbg !363, !sourceFile !114, !mergedLineNum !364

sw.epilog164:                                     ; preds = %sw.default156, %if.end147, %if.end, %sw.bb25, %sw.bb21, %sw.bb17, %sw.bb13, %sw.bb9, %sw.bb
  %i.5 = phi i32 [ %i.0, %sw.default156 ], [ %inc, %if.end147 ], [ %i.1, %if.end ], [ %i.0, %sw.bb25 ], [ %i.0, %sw.bb21 ], [ %i.0, %sw.bb17 ], [ %i.0, %sw.bb13 ], [ %i.0, %sw.bb9 ], [ %i.0, %sw.bb ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  %ccl_bufidx.3 = phi i32 [ %ccl_bufidx.0, %sw.default156 ], [ %inc148, %if.end147 ], [ %ccl_bufidx.0, %if.end ], [ %ccl_bufidx.0, %sw.bb25 ], [ %ccl_bufidx.0, %sw.bb21 ], [ %ccl_bufidx.0, %sw.bb17 ], [ %ccl_bufidx.0, %sw.bb13 ], [ %ccl_bufidx.0, %sw.bb9 ], [ %ccl_bufidx.0, %sw.bb ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.3, metadata !124, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.5, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %idxprom165 = sext i32 %i.5 to i64, !dbg !365, !sourceFile !114, !mergedLineNum !367
  %arrayidx166 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom165, !dbg !365, !sourceFile !114, !mergedLineNum !367
  %19 = load i8, i8* %arrayidx166, align 1, !dbg !365, !sourceFile !114, !mergedLineNum !367
  %conv167 = sext i8 %19 to i32, !dbg !365, !sourceFile !114, !mergedLineNum !367
  %cmp168 = icmp eq i32 %conv167, 0, !dbg !368, !sourceFile !114, !mergedLineNum !367
  br i1 %cmp168, label %if.then170, label %if.end171, !dbg !369, !sourceFile !114, !mergedLineNum !367

if.then170:                                       ; preds = %sw.epilog164
  br label %return, !dbg !370, !sourceFile !114, !mergedLineNum !372

if.end171:                                        ; preds = %sw.epilog164
  %add172 = add nsw i32 %i.5, 1, !dbg !373, !sourceFile !114, !mergedLineNum !374
  call void @llvm.dbg.value(metadata i32 %add172, metadata !125, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  %add173 = add nsw i32 %j.0, 1, !dbg !375, !sourceFile !114, !mergedLineNum !376
  call void @llvm.dbg.value(metadata i32 %add173, metadata !126, metadata !DIExpression()), !dbg !123, !sourceFile !114, !mergedLineNum !115
  br label %while.cond, !dbg !127, !llvm.loop !377, !sourceFile !114, !mergedLineNum !128

while.end174:                                     ; preds = %land.end
  %idxprom175 = sext i32 %j.0 to i64, !dbg !379, !sourceFile !114, !mergedLineNum !380
  %arrayidx176 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom175, !dbg !379, !sourceFile !114, !mergedLineNum !380
  %type177 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx176, i32 0, i32 0, !dbg !381, !sourceFile !114, !mergedLineNum !380
  store i8 0, i8* %type177, align 16, !dbg !382, !sourceFile !114, !mergedLineNum !380
  br label %return, !dbg !383, !sourceFile !114, !mergedLineNum !384

return:                                           ; preds = %while.end174, %if.then170, %if.then146, %if.then136, %if.then125, %if.then117, %if.then89
  %retval.0 = phi %struct.regex_t* [ null, %if.then170 ], [ null, %if.then89 ], [ null, %if.then117 ], [ null, %if.then125 ], [ null, %if.then136 ], [ null, %if.then146 ], [ getelementptr inbounds ([30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 0), %while.end174 ], !dbg !123, !sourceFile !114, !mergedLineNum !115
  ret %struct.regex_t* %retval.0, !dbg !385, !sourceFile !114, !mergedLineNum !386
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @re_matchp(%struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !387 {
entry:
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !390, metadata !DIExpression()), !dbg !391, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !392, metadata !DIExpression()), !dbg !391, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !393, metadata !DIExpression()), !dbg !391, !sourceFile !114, !mergedLineNum !115
  store i32 0, i32* %matchlength, align 4, !dbg !394, !sourceFile !114, !mergedLineNum !395
  %cmp = icmp ne %struct.regex_t* %pattern, null, !dbg !396, !sourceFile !114, !mergedLineNum !398
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %if.then, label %if.end18, !dbg !399, !sourceFile !114, !mergedLineNum !398

if.then:                                          ; preds = %entry
  %arrayidx = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 0, !dbg !400, !sourceFile !114, !mergedLineNum !403
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx, i32 0, i32 0, !dbg !404, !sourceFile !114, !mergedLineNum !403
  %0 = load i8, i8* %type, align 8, !dbg !404, !sourceFile !114, !mergedLineNum !403
  %conv = zext i8 %0 to i32, !dbg !400, !sourceFile !114, !mergedLineNum !403
  %cmp1 = icmp eq i32 %conv, 2, !dbg !405, !sourceFile !114, !mergedLineNum !403
  br i1 %cmp1, label %if.then3, label %if.else, !dbg !406, !sourceFile !114, !mergedLineNum !403

if.then3:                                         ; preds = %if.then
  %arrayidx4 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 1, !dbg !407, !sourceFile !114, !mergedLineNum !409
  %call = call i32 @matchpattern(%struct.regex_t* %arrayidx4, i8* %text, i32* %matchlength), !dbg !410, !sourceFile !114, !mergedLineNum !409
  %tobool = icmp ne i32 %call, 0, !dbg !411, !sourceFile !114, !mergedLineNum !409
  %1 = zext i1 %tobool to i64, !dbg !411, !sourceFile !114, !mergedLineNum !409
  %cond = select i1 %tobool, i32 0, i32 -1, !dbg !411, !sourceFile !114, !mergedLineNum !409
  br label %return, !dbg !412, !sourceFile !114, !mergedLineNum !409

if.else:                                          ; preds = %if.then
  call void @llvm.dbg.value(metadata i32 -1, metadata !413, metadata !DIExpression()), !dbg !415, !sourceFile !114, !mergedLineNum !115
  br label %do.body, !dbg !416, !sourceFile !114, !mergedLineNum !417

do.body:                                          ; preds = %do.cond, %if.else
  %text.addr.0 = phi i8* [ %text, %if.else ], [ %incdec.ptr, %do.cond ], !sourceFile !114, !mergedLineNum !279
  %idx.0 = phi i32 [ -1, %if.else ], [ %add, %do.cond ], !dbg !415, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %idx.0, metadata !413, metadata !DIExpression()), !dbg !415, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text.addr.0, metadata !392, metadata !DIExpression()), !dbg !391, !sourceFile !114, !mergedLineNum !115
  %add = add nsw i32 %idx.0, 1, !dbg !418, !sourceFile !114, !mergedLineNum !420
  call void @llvm.dbg.value(metadata i32 %add, metadata !413, metadata !DIExpression()), !dbg !415, !sourceFile !114, !mergedLineNum !115
  %call5 = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %text.addr.0, i32* %matchlength), !dbg !421, !sourceFile !114, !mergedLineNum !423
  %tobool6 = icmp ne i32 %call5, 0, !dbg !421, !sourceFile !114, !mergedLineNum !423
  %2 = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !424, !sourceFile !114, !mergedLineNum !427
  %3 = load i8, i8* %2, align 1, !dbg !424, !sourceFile !114, !mergedLineNum !427
  %4 = sext i8 %3 to i32, !dbg !424, !sourceFile !114, !mergedLineNum !427
  %5 = icmp eq i32 %4, 0, !dbg !428, !sourceFile !114, !mergedLineNum !427
  %6 = select i1 %tobool6, i1 %5, i1 true, !dbg !429
  %moved.sel = select i1 %6, i32 -1, i32 %add
  %moved.sel7 = select i1 %6, i32 -1, i32 %add
  br label %merged.bb5, !dbg !429

do.cond:                                          ; preds = %merged.bb5
  %incdec.ptr = getelementptr inbounds i8, i8* %text.addr.0, i32 1, !dbg !430, !sourceFile !114, !mergedLineNum !431
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !392, metadata !DIExpression()), !dbg !391, !sourceFile !114, !mergedLineNum !115
  %7 = load i8, i8* %text.addr.0, align 1, !dbg !432, !sourceFile !114, !mergedLineNum !431
  %conv14 = sext i8 %7 to i32, !dbg !432, !sourceFile !114, !mergedLineNum !431
  %cmp15 = icmp ne i32 %conv14, 0, !dbg !433, !sourceFile !114, !mergedLineNum !431
  br i1 %cmp15, label %do.body, label %do.end, !dbg !434, !llvm.loop !435, !sourceFile !114, !mergedLineNum !437

do.end:                                           ; preds = %do.cond
  br label %if.end17, !sourceFile !114, !mergedLineNum !279

if.end17:                                         ; preds = %do.end
  br label %if.end18, !dbg !438, !sourceFile !114, !mergedLineNum !439

if.end18:                                         ; preds = %if.end17, %entry
  br label %return, !dbg !440, !sourceFile !114, !mergedLineNum !441

return:                                           ; preds = %merged.bb5, %if.end18, %if.then3
  %retval.0 = phi i32 [ %cond, %if.then3 ], [ -1, %if.end18 ], [ %moved.sel, %merged.bb5 ], !dbg !391, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !442, !sourceFile !114, !mergedLineNum !443

merged.bb5:                                       ; preds = %do.body
  br i1 %tobool6, label %return, label %do.cond
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchpattern(%struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !444 {
entry:
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !448, metadata !DIExpression()), !dbg !449, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !450, metadata !DIExpression()), !dbg !449, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !451, metadata !DIExpression()), !dbg !449, !sourceFile !114, !mergedLineNum !115
  %0 = load i32, i32* %matchlength, align 4, !dbg !452, !sourceFile !114, !mergedLineNum !453
  call void @llvm.dbg.value(metadata i32 %0, metadata !454, metadata !DIExpression()), !dbg !449, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %do.body, !dbg !455, !sourceFile !114, !mergedLineNum !456

do.body:                                          ; preds = %land.end, %entry
  %text.addr.0 = phi i8* [ %text, %entry ], [ %text.addr.1, %land.end ], !sourceFile !114, !mergedLineNum !279
  %pattern.addr.0 = phi %struct.regex_t* [ %pattern, %entry ], [ %pattern.addr.1, %land.end ], !sourceFile !114, !mergedLineNum !279
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern.addr.0, metadata !448, metadata !DIExpression()), !dbg !449, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text.addr.0, metadata !450, metadata !DIExpression()), !dbg !449, !sourceFile !114, !mergedLineNum !115
  %arrayidx = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !457, !sourceFile !114, !mergedLineNum !460
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx, i32 0, i32 0, !dbg !461, !sourceFile !114, !mergedLineNum !460
  %1 = load i8, i8* %type, align 8, !dbg !461, !sourceFile !114, !mergedLineNum !460
  %conv = zext i8 %1 to i32, !dbg !457, !sourceFile !114, !mergedLineNum !460
  %cmp = icmp eq i32 %conv, 0, !dbg !462, !sourceFile !114, !mergedLineNum !460
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !463, !sourceFile !114, !mergedLineNum !460

lor.lhs.false:                                    ; preds = %do.body
  %arrayidx2 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 1, !dbg !464, !sourceFile !114, !mergedLineNum !460
  %type3 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx2, i32 0, i32 0, !dbg !465, !sourceFile !114, !mergedLineNum !460
  %2 = load i8, i8* %type3, align 8, !dbg !465, !sourceFile !114, !mergedLineNum !460
  %conv4 = zext i8 %2 to i32, !dbg !464, !sourceFile !114, !mergedLineNum !460
  %cmp5 = icmp eq i32 %conv4, 4, !dbg !466, !sourceFile !114, !mergedLineNum !460
  br i1 %cmp5, label %if.then, label %if.else, !dbg !467, !sourceFile !114, !mergedLineNum !460

if.then:                                          ; preds = %lor.lhs.false, %do.body
  %arrayidx7 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !468, !sourceFile !114, !mergedLineNum !470
  %arrayidx8 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 2, !dbg !471, !sourceFile !114, !mergedLineNum !470
  %3 = bitcast %struct.regex_t* %arrayidx7 to { i8, i8* }*, !dbg !472, !sourceFile !114, !mergedLineNum !470
  %4 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %3, i32 0, i32 0, !dbg !472, !sourceFile !114, !mergedLineNum !470
  %5 = load i8, i8* %4, align 8, !dbg !472, !sourceFile !114, !mergedLineNum !470
  %6 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %3, i32 0, i32 1, !dbg !472, !sourceFile !114, !mergedLineNum !470
  %7 = load i8*, i8** %6, align 8, !dbg !472, !sourceFile !114, !mergedLineNum !470
  %call = call i32 @matchquestion(i8 %5, i8* %7, %struct.regex_t* %arrayidx8, i8* %text.addr.0, i32* %matchlength), !dbg !472, !sourceFile !114, !mergedLineNum !470
  br label %return, !dbg !473, !sourceFile !114, !mergedLineNum !470

if.else:                                          ; preds = %lor.lhs.false
  %arrayidx9 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 1, !dbg !474, !sourceFile !114, !mergedLineNum !476
  %type10 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx9, i32 0, i32 0, !dbg !477, !sourceFile !114, !mergedLineNum !476
  %8 = load i8, i8* %type10, align 8, !dbg !477, !sourceFile !114, !mergedLineNum !476
  %conv11 = zext i8 %8 to i32, !dbg !474, !sourceFile !114, !mergedLineNum !476
  %cmp12 = icmp eq i32 %conv11, 5, !dbg !478, !sourceFile !114, !mergedLineNum !476
  br i1 %cmp12, label %if.then14, label %if.else18, !dbg !479, !sourceFile !114, !mergedLineNum !476

if.then14:                                        ; preds = %if.else
  %arrayidx15 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !480, !sourceFile !114, !mergedLineNum !482
  %arrayidx16 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 2, !dbg !483, !sourceFile !114, !mergedLineNum !482
  %9 = bitcast %struct.regex_t* %arrayidx15 to { i8, i8* }*, !dbg !484, !sourceFile !114, !mergedLineNum !482
  %10 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %9, i32 0, i32 0, !dbg !484, !sourceFile !114, !mergedLineNum !482
  %11 = load i8, i8* %10, align 8, !dbg !484, !sourceFile !114, !mergedLineNum !482
  %12 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %9, i32 0, i32 1, !dbg !484, !sourceFile !114, !mergedLineNum !482
  %13 = load i8*, i8** %12, align 8, !dbg !484, !sourceFile !114, !mergedLineNum !482
  %call17 = call i32 @matchstar(i8 %11, i8* %13, %struct.regex_t* %arrayidx16, i8* %text.addr.0, i32* %matchlength), !dbg !484, !sourceFile !114, !mergedLineNum !482
  br label %return, !dbg !485, !sourceFile !114, !mergedLineNum !482

if.else18:                                        ; preds = %if.else
  %arrayidx19 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 1, !dbg !486, !sourceFile !114, !mergedLineNum !488
  %type20 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx19, i32 0, i32 0, !dbg !489, !sourceFile !114, !mergedLineNum !488
  %14 = load i8, i8* %type20, align 8, !dbg !489, !sourceFile !114, !mergedLineNum !488
  %conv21 = zext i8 %14 to i32, !dbg !486, !sourceFile !114, !mergedLineNum !488
  %cmp22 = icmp eq i32 %conv21, 6, !dbg !490, !sourceFile !114, !mergedLineNum !488
  br i1 %cmp22, label %if.then24, label %if.else28, !dbg !491, !sourceFile !114, !mergedLineNum !488

if.then24:                                        ; preds = %if.else18
  %arrayidx25 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !492, !sourceFile !114, !mergedLineNum !494
  %arrayidx26 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 2, !dbg !495, !sourceFile !114, !mergedLineNum !494
  %15 = bitcast %struct.regex_t* %arrayidx25 to { i8, i8* }*, !dbg !496, !sourceFile !114, !mergedLineNum !494
  %16 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %15, i32 0, i32 0, !dbg !496, !sourceFile !114, !mergedLineNum !494
  %17 = load i8, i8* %16, align 8, !dbg !496, !sourceFile !114, !mergedLineNum !494
  %18 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %15, i32 0, i32 1, !dbg !496, !sourceFile !114, !mergedLineNum !494
  %19 = load i8*, i8** %18, align 8, !dbg !496, !sourceFile !114, !mergedLineNum !494
  %call27 = call i32 @matchplus(i8 %17, i8* %19, %struct.regex_t* %arrayidx26, i8* %text.addr.0, i32* %matchlength), !dbg !496, !sourceFile !114, !mergedLineNum !494
  br label %return, !dbg !497, !sourceFile !114, !mergedLineNum !494

if.else28:                                        ; preds = %if.else18
  %arrayidx29 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !498, !sourceFile !114, !mergedLineNum !500
  %type30 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx29, i32 0, i32 0, !dbg !501, !sourceFile !114, !mergedLineNum !500
  %20 = load i8, i8* %type30, align 8, !dbg !501, !sourceFile !114, !mergedLineNum !500
  %conv31 = zext i8 %20 to i32, !dbg !498, !sourceFile !114, !mergedLineNum !500
  %cmp32 = icmp eq i32 %conv31, 3, !dbg !502, !sourceFile !114, !mergedLineNum !500
  br i1 %cmp32, label %land.lhs.true, label %if.end, !dbg !503, !sourceFile !114, !mergedLineNum !500

land.lhs.true:                                    ; preds = %if.else28
  %arrayidx34 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 1, !dbg !504, !sourceFile !114, !mergedLineNum !500
  %type35 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx34, i32 0, i32 0, !dbg !505, !sourceFile !114, !mergedLineNum !500
  %21 = load i8, i8* %type35, align 8, !dbg !505, !sourceFile !114, !mergedLineNum !500
  %conv36 = zext i8 %21 to i32, !dbg !504, !sourceFile !114, !mergedLineNum !500
  %cmp37 = icmp eq i32 %conv36, 0, !dbg !506, !sourceFile !114, !mergedLineNum !500
  br i1 %cmp37, label %if.then39, label %if.end, !dbg !507, !sourceFile !114, !mergedLineNum !500

if.then39:                                        ; preds = %land.lhs.true
  %arrayidx40 = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !508, !sourceFile !114, !mergedLineNum !510
  %22 = load i8, i8* %arrayidx40, align 1, !dbg !508, !sourceFile !114, !mergedLineNum !510
  %conv41 = sext i8 %22 to i32, !dbg !508, !sourceFile !114, !mergedLineNum !510
  %cmp42 = icmp eq i32 %conv41, 0, !dbg !511, !sourceFile !114, !mergedLineNum !510
  %conv43 = zext i1 %cmp42 to i32, !dbg !511, !sourceFile !114, !mergedLineNum !510
  br label %return, !dbg !512, !sourceFile !114, !mergedLineNum !510

if.end:                                           ; preds = %land.lhs.true, %if.else28
  br label %if.end44, !sourceFile !114, !mergedLineNum !279

if.end44:                                         ; preds = %if.end
  br label %if.end45, !sourceFile !114, !mergedLineNum !279

if.end45:                                         ; preds = %if.end44
  br label %if.end46, !sourceFile !114, !mergedLineNum !279

if.end46:                                         ; preds = %if.end45
  %23 = load i32, i32* %matchlength, align 4, !dbg !513, !sourceFile !114, !mergedLineNum !514
  %inc = add nsw i32 %23, 1, !dbg !513, !sourceFile !114, !mergedLineNum !514
  store i32 %inc, i32* %matchlength, align 4, !dbg !513, !sourceFile !114, !mergedLineNum !514
  br label %do.cond, !dbg !515, !sourceFile !114, !mergedLineNum !516

do.cond:                                          ; preds = %if.end46
  %arrayidx47 = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !517, !sourceFile !114, !mergedLineNum !518
  %24 = load i8, i8* %arrayidx47, align 1, !dbg !517, !sourceFile !114, !mergedLineNum !518
  %conv48 = sext i8 %24 to i32, !dbg !517, !sourceFile !114, !mergedLineNum !518
  %cmp49 = icmp ne i32 %conv48, 0, !dbg !519, !sourceFile !114, !mergedLineNum !518
  br i1 %cmp49, label %land.rhs, label %land.end, !dbg !520, !sourceFile !114, !mergedLineNum !518

land.rhs:                                         ; preds = %do.cond
  %incdec.ptr = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i32 1, !dbg !521, !sourceFile !114, !mergedLineNum !518
  call void @llvm.dbg.value(metadata %struct.regex_t* %incdec.ptr, metadata !448, metadata !DIExpression()), !dbg !449, !sourceFile !114, !mergedLineNum !115
  %incdec.ptr51 = getelementptr inbounds i8, i8* %text.addr.0, i32 1, !dbg !522, !sourceFile !114, !mergedLineNum !518
  call void @llvm.dbg.value(metadata i8* %incdec.ptr51, metadata !450, metadata !DIExpression()), !dbg !449, !sourceFile !114, !mergedLineNum !115
  %25 = load i8, i8* %text.addr.0, align 1, !dbg !523, !sourceFile !114, !mergedLineNum !518
  %26 = bitcast %struct.regex_t* %pattern.addr.0 to { i8, i8* }*, !dbg !524, !sourceFile !114, !mergedLineNum !518
  %27 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %26, i32 0, i32 0, !dbg !524, !sourceFile !114, !mergedLineNum !518
  %28 = load i8, i8* %27, align 8, !dbg !524, !sourceFile !114, !mergedLineNum !518
  %29 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %26, i32 0, i32 1, !dbg !524, !sourceFile !114, !mergedLineNum !518
  %30 = load i8*, i8** %29, align 8, !dbg !524, !sourceFile !114, !mergedLineNum !518
  %call52 = call i32 @matchone(i8 %28, i8* %30, i8 signext %25), !dbg !524, !sourceFile !114, !mergedLineNum !518
  %tobool = icmp ne i32 %call52, 0, !dbg !520, !sourceFile !114, !mergedLineNum !518
  br label %land.end, !sourceFile !114, !mergedLineNum !279

land.end:                                         ; preds = %land.rhs, %do.cond
  %text.addr.1 = phi i8* [ %incdec.ptr51, %land.rhs ], [ %text.addr.0, %do.cond ], !sourceFile !114, !mergedLineNum !279
  %pattern.addr.1 = phi %struct.regex_t* [ %incdec.ptr, %land.rhs ], [ %pattern.addr.0, %do.cond ], !sourceFile !114, !mergedLineNum !279
  %31 = phi i1 [ false, %do.cond ], [ %tobool, %land.rhs ], !dbg !449, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern.addr.1, metadata !448, metadata !DIExpression()), !dbg !449, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text.addr.1, metadata !450, metadata !DIExpression()), !dbg !449, !sourceFile !114, !mergedLineNum !115
  br i1 %31, label %do.body, label %do.end, !dbg !515, !llvm.loop !525, !sourceFile !114, !mergedLineNum !516

do.end:                                           ; preds = %land.end
  store i32 %0, i32* %matchlength, align 4, !dbg !527, !sourceFile !114, !mergedLineNum !528
  br label %return, !dbg !529, !sourceFile !114, !mergedLineNum !530

return:                                           ; preds = %do.end, %if.then39, %if.then24, %if.then14, %if.then
  %retval.0 = phi i32 [ %call, %if.then ], [ %call17, %if.then14 ], [ %call27, %if.then24 ], [ %conv43, %if.then39 ], [ 0, %do.end ], !dbg !449, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !531, !sourceFile !114, !mergedLineNum !532
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchquestion(i8 %p.coerce0, i8* %p.coerce1, %struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !533 {
entry:
  %p = alloca %struct.regex_t, align 8, !sourceFile !114, !mergedLineNum !279
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*, !sourceFile !114, !mergedLineNum !279
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0, !sourceFile !114, !mergedLineNum !279
  store i8 %p.coerce0, i8* %1, align 8, !sourceFile !114, !mergedLineNum !279
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1, !sourceFile !114, !mergedLineNum !279
  store i8* %p.coerce1, i8** %2, align 8, !sourceFile !114, !mergedLineNum !279
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !536, metadata !DIExpression()), !dbg !537, !sourceFile !114, !mergedLineNum !538
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !539, metadata !DIExpression()), !dbg !540, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !541, metadata !DIExpression()), !dbg !540, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !542, metadata !DIExpression()), !dbg !540, !sourceFile !114, !mergedLineNum !115
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 0, !dbg !543, !sourceFile !114, !mergedLineNum !545
  %3 = load i8, i8* %type, align 8, !dbg !543, !sourceFile !114, !mergedLineNum !545
  %conv = zext i8 %3 to i32, !dbg !546, !sourceFile !114, !mergedLineNum !545
  %cmp = icmp eq i32 %conv, 0, !dbg !547, !sourceFile !114, !mergedLineNum !545
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %if.then, label %if.end, !dbg !548, !sourceFile !114, !mergedLineNum !545

if.then:                                          ; preds = %entry
  br label %return, !dbg !549, !sourceFile !114, !mergedLineNum !550

if.end:                                           ; preds = %entry
  %call = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %text, i32* %matchlength), !dbg !551, !sourceFile !114, !mergedLineNum !553
  %tobool = icmp ne i32 %call, 0, !dbg !551, !sourceFile !114, !mergedLineNum !553
  br i1 %tobool, label %if.then2, label %if.end3, !dbg !554, !sourceFile !114, !mergedLineNum !553

if.then2:                                         ; preds = %if.end
  br label %return, !dbg !555, !sourceFile !114, !mergedLineNum !556

if.end3:                                          ; preds = %if.end
  %4 = load i8, i8* %text, align 1, !dbg !557, !sourceFile !114, !mergedLineNum !559
  %conv4 = sext i8 %4 to i32, !dbg !557, !sourceFile !114, !mergedLineNum !559
  %tobool5 = icmp ne i32 %conv4, 0, !dbg !557, !sourceFile !114, !mergedLineNum !559
  br i1 %tobool5, label %land.lhs.true, label %if.end13, !dbg !560, !sourceFile !114, !mergedLineNum !559

land.lhs.true:                                    ; preds = %if.end3
  %incdec.ptr = getelementptr inbounds i8, i8* %text, i32 1, !dbg !561, !sourceFile !114, !mergedLineNum !559
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !541, metadata !DIExpression()), !dbg !540, !sourceFile !114, !mergedLineNum !115
  %5 = load i8, i8* %text, align 1, !dbg !562, !sourceFile !114, !mergedLineNum !559
  %6 = bitcast %struct.regex_t* %p to { i8, i8* }*, !dbg !563, !sourceFile !114, !mergedLineNum !559
  %7 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %6, i32 0, i32 0, !dbg !563, !sourceFile !114, !mergedLineNum !559
  %8 = load i8, i8* %7, align 8, !dbg !563, !sourceFile !114, !mergedLineNum !559
  %9 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %6, i32 0, i32 1, !dbg !563, !sourceFile !114, !mergedLineNum !559
  %10 = load i8*, i8** %9, align 8, !dbg !563, !sourceFile !114, !mergedLineNum !559
  %call6 = call i32 @matchone(i8 %8, i8* %10, i8 signext %5), !dbg !563, !sourceFile !114, !mergedLineNum !559
  %tobool7 = icmp ne i32 %call6, 0, !dbg !563, !sourceFile !114, !mergedLineNum !559
  br i1 %tobool7, label %if.then8, label %if.end13, !dbg !564, !sourceFile !114, !mergedLineNum !559

if.then8:                                         ; preds = %land.lhs.true
  %call9 = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %incdec.ptr, i32* %matchlength), !dbg !565, !sourceFile !114, !mergedLineNum !568
  %tobool10 = icmp ne i32 %call9, 0, !dbg !565, !sourceFile !114, !mergedLineNum !568
  %11 = load i32, i32* %matchlength, align 4, !dbg !569, !sourceFile !114, !mergedLineNum !571
  %12 = add nsw i32 %11, 1, !dbg !569, !sourceFile !114, !mergedLineNum !571
  %13 = load i32, i32* %matchlength, align 4, !dbg !569
  %merged.select = select i1 %tobool10, i32 %12, i32 %13, !dbg !569
  store i32 %merged.select, i32* %matchlength, align 4, !dbg !569, !sourceFile !114, !mergedLineNum !571
  br i1 %tobool10, label %return, label %if.end13

if.end13:                                         ; preds = %if.then8, %land.lhs.true, %if.end3
  br label %return, !dbg !572, !sourceFile !114, !mergedLineNum !573

return:                                           ; preds = %if.then8, %if.end13, %if.then2, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 1, %if.then2 ], [ 1, %if.then8 ], [ 0, %if.end13 ], !dbg !540, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !574, !sourceFile !114, !mergedLineNum !575
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchstar(i8 %p.coerce0, i8* %p.coerce1, %struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !576 {
entry:
  %p = alloca %struct.regex_t, align 8, !sourceFile !114, !mergedLineNum !279
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*, !sourceFile !114, !mergedLineNum !279
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0, !sourceFile !114, !mergedLineNum !279
  store i8 %p.coerce0, i8* %1, align 8, !sourceFile !114, !mergedLineNum !279
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1, !sourceFile !114, !mergedLineNum !279
  store i8* %p.coerce1, i8** %2, align 8, !sourceFile !114, !mergedLineNum !279
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !577, metadata !DIExpression()), !dbg !578, !sourceFile !114, !mergedLineNum !579
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !580, metadata !DIExpression()), !dbg !581, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !582, metadata !DIExpression()), !dbg !581, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !583, metadata !DIExpression()), !dbg !581, !sourceFile !114, !mergedLineNum !115
  %3 = load i32, i32* %matchlength, align 4, !dbg !584, !sourceFile !114, !mergedLineNum !585
  call void @llvm.dbg.value(metadata i32 %3, metadata !586, metadata !DIExpression()), !dbg !581, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !587, metadata !DIExpression()), !dbg !581, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %while.cond, !dbg !588, !sourceFile !114, !mergedLineNum !589

while.cond:                                       ; preds = %while.body, %entry
  %text.addr.0 = phi i8* [ %text, %entry ], [ %incdec.ptr, %while.body ], !sourceFile !114, !mergedLineNum !279
  call void @llvm.dbg.value(metadata i8* %text.addr.0, metadata !582, metadata !DIExpression()), !dbg !581, !sourceFile !114, !mergedLineNum !115
  %arrayidx = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !590, !sourceFile !114, !mergedLineNum !589
  %4 = load i8, i8* %arrayidx, align 1, !dbg !590, !sourceFile !114, !mergedLineNum !589
  %conv = sext i8 %4 to i32, !dbg !590, !sourceFile !114, !mergedLineNum !589
  %cmp = icmp ne i32 %conv, 0, !dbg !591, !sourceFile !114, !mergedLineNum !589
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !592, !sourceFile !114, !mergedLineNum !589

land.rhs:                                         ; preds = %while.cond
  %5 = load i8, i8* %text.addr.0, align 1, !dbg !593, !sourceFile !114, !mergedLineNum !589
  %6 = bitcast %struct.regex_t* %p to { i8, i8* }*, !dbg !594, !sourceFile !114, !mergedLineNum !589
  %7 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %6, i32 0, i32 0, !dbg !594, !sourceFile !114, !mergedLineNum !589
  %8 = load i8, i8* %7, align 8, !dbg !594, !sourceFile !114, !mergedLineNum !589
  %9 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %6, i32 0, i32 1, !dbg !594, !sourceFile !114, !mergedLineNum !589
  %10 = load i8*, i8** %9, align 8, !dbg !594, !sourceFile !114, !mergedLineNum !589
  %call = call i32 @matchone(i8 %8, i8* %10, i8 signext %5), !dbg !594, !sourceFile !114, !mergedLineNum !589
  %tobool = icmp ne i32 %call, 0, !dbg !592, !sourceFile !114, !mergedLineNum !589
  br label %land.end, !sourceFile !114, !mergedLineNum !279

land.end:                                         ; preds = %land.rhs, %while.cond
  %11 = phi i1 [ false, %while.cond ], [ %tobool, %land.rhs ], !dbg !581, !sourceFile !114, !mergedLineNum !115
  br i1 %11, label %while.body, label %while.end, !dbg !588, !sourceFile !114, !mergedLineNum !589

while.body:                                       ; preds = %land.end
  %incdec.ptr = getelementptr inbounds i8, i8* %text.addr.0, i32 1, !dbg !595, !sourceFile !114, !mergedLineNum !597
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !582, metadata !DIExpression()), !dbg !581, !sourceFile !114, !mergedLineNum !115
  %12 = load i32, i32* %matchlength, align 4, !dbg !598, !sourceFile !114, !mergedLineNum !599
  %inc = add nsw i32 %12, 1, !dbg !598, !sourceFile !114, !mergedLineNum !599
  store i32 %inc, i32* %matchlength, align 4, !dbg !598, !sourceFile !114, !mergedLineNum !599
  br label %while.cond, !dbg !588, !llvm.loop !600, !sourceFile !114, !mergedLineNum !589

while.end:                                        ; preds = %land.end
  br label %while.cond2, !dbg !602, !sourceFile !114, !mergedLineNum !603

while.cond2:                                      ; preds = %while.body5, %while.end
  %text.addr.1 = phi i8* [ %text.addr.0, %while.end ], [ %incdec.ptr6, %while.body5 ], !sourceFile !114, !mergedLineNum !279
  call void @llvm.dbg.value(metadata i8* %text.addr.1, metadata !582, metadata !DIExpression()), !dbg !581, !sourceFile !114, !mergedLineNum !115
  %cmp3 = icmp uge i8* %text.addr.1, %text, !dbg !604, !sourceFile !114, !mergedLineNum !603
  br i1 %cmp3, label %while.body5, label %while.end9, !dbg !602, !sourceFile !114, !mergedLineNum !603

while.body5:                                      ; preds = %while.cond2
  %incdec.ptr6 = getelementptr inbounds i8, i8* %text.addr.1, i32 -1, !dbg !605, !sourceFile !114, !mergedLineNum !608
  call void @llvm.dbg.value(metadata i8* %incdec.ptr6, metadata !582, metadata !DIExpression()), !dbg !581, !sourceFile !114, !mergedLineNum !115
  %call7 = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %text.addr.1, i32* %matchlength), !dbg !609, !sourceFile !114, !mergedLineNum !608
  %tobool8 = icmp ne i32 %call7, 0, !dbg !609, !sourceFile !114, !mergedLineNum !608
  %13 = load i32, i32* %matchlength, align 4, !dbg !610, !sourceFile !114, !mergedLineNum !611
  %14 = add nsw i32 %13, -1, !dbg !610, !sourceFile !114, !mergedLineNum !611
  %15 = load i32, i32* %matchlength, align 4, !dbg !610
  %merged.select = select i1 %tobool8, i32 %15, i32 %14, !dbg !610
  store i32 %merged.select, i32* %matchlength, align 4, !dbg !610, !sourceFile !114, !mergedLineNum !611
  br i1 %tobool8, label %return, label %while.cond2

while.end9:                                       ; preds = %while.cond2
  store i32 %3, i32* %matchlength, align 4, !dbg !612, !sourceFile !114, !mergedLineNum !613
  br label %return, !dbg !614, !sourceFile !114, !mergedLineNum !615

return:                                           ; preds = %while.body5, %while.end9
  %retval.0 = phi i32 [ 1, %while.body5 ], [ 0, %while.end9 ], !dbg !581, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !616, !sourceFile !114, !mergedLineNum !617
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchplus(i8 %p.coerce0, i8* %p.coerce1, %struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !618 {
entry:
  %p = alloca %struct.regex_t, align 8, !sourceFile !114, !mergedLineNum !279
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*, !sourceFile !114, !mergedLineNum !279
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0, !sourceFile !114, !mergedLineNum !279
  store i8 %p.coerce0, i8* %1, align 8, !sourceFile !114, !mergedLineNum !279
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1, !sourceFile !114, !mergedLineNum !279
  store i8* %p.coerce1, i8** %2, align 8, !sourceFile !114, !mergedLineNum !279
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !619, metadata !DIExpression()), !dbg !620, !sourceFile !114, !mergedLineNum !621
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !622, metadata !DIExpression()), !dbg !623, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !624, metadata !DIExpression()), !dbg !623, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !625, metadata !DIExpression()), !dbg !623, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %text, metadata !626, metadata !DIExpression()), !dbg !623, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %while.cond, !dbg !627, !sourceFile !114, !mergedLineNum !628

while.cond:                                       ; preds = %while.body, %entry
  %text.addr.0 = phi i8* [ %text, %entry ], [ %incdec.ptr, %while.body ], !sourceFile !114, !mergedLineNum !279
  call void @llvm.dbg.value(metadata i8* %text.addr.0, metadata !624, metadata !DIExpression()), !dbg !623, !sourceFile !114, !mergedLineNum !115
  %arrayidx = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !629, !sourceFile !114, !mergedLineNum !628
  %3 = load i8, i8* %arrayidx, align 1, !dbg !629, !sourceFile !114, !mergedLineNum !628
  %conv = sext i8 %3 to i32, !dbg !629, !sourceFile !114, !mergedLineNum !628
  %cmp = icmp ne i32 %conv, 0, !dbg !630, !sourceFile !114, !mergedLineNum !628
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !631, !sourceFile !114, !mergedLineNum !628

land.rhs:                                         ; preds = %while.cond
  %4 = load i8, i8* %text.addr.0, align 1, !dbg !632, !sourceFile !114, !mergedLineNum !628
  %5 = bitcast %struct.regex_t* %p to { i8, i8* }*, !dbg !633, !sourceFile !114, !mergedLineNum !628
  %6 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %5, i32 0, i32 0, !dbg !633, !sourceFile !114, !mergedLineNum !628
  %7 = load i8, i8* %6, align 8, !dbg !633, !sourceFile !114, !mergedLineNum !628
  %8 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %5, i32 0, i32 1, !dbg !633, !sourceFile !114, !mergedLineNum !628
  %9 = load i8*, i8** %8, align 8, !dbg !633, !sourceFile !114, !mergedLineNum !628
  %call = call i32 @matchone(i8 %7, i8* %9, i8 signext %4), !dbg !633, !sourceFile !114, !mergedLineNum !628
  %tobool = icmp ne i32 %call, 0, !dbg !631, !sourceFile !114, !mergedLineNum !628
  br label %land.end, !sourceFile !114, !mergedLineNum !279

land.end:                                         ; preds = %land.rhs, %while.cond
  %10 = phi i1 [ false, %while.cond ], [ %tobool, %land.rhs ], !dbg !623, !sourceFile !114, !mergedLineNum !115
  br i1 %10, label %while.body, label %while.end, !dbg !627, !sourceFile !114, !mergedLineNum !628

while.body:                                       ; preds = %land.end
  %incdec.ptr = getelementptr inbounds i8, i8* %text.addr.0, i32 1, !dbg !634, !sourceFile !114, !mergedLineNum !636
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !624, metadata !DIExpression()), !dbg !623, !sourceFile !114, !mergedLineNum !115
  %11 = load i32, i32* %matchlength, align 4, !dbg !637, !sourceFile !114, !mergedLineNum !638
  %inc = add nsw i32 %11, 1, !dbg !637, !sourceFile !114, !mergedLineNum !638
  store i32 %inc, i32* %matchlength, align 4, !dbg !637, !sourceFile !114, !mergedLineNum !638
  br label %while.cond, !dbg !627, !llvm.loop !639, !sourceFile !114, !mergedLineNum !628

while.end:                                        ; preds = %land.end
  br label %while.cond2, !dbg !641, !sourceFile !114, !mergedLineNum !642

while.cond2:                                      ; preds = %while.body5, %while.end
  %text.addr.1 = phi i8* [ %text.addr.0, %while.end ], [ %incdec.ptr6, %while.body5 ], !sourceFile !114, !mergedLineNum !279
  call void @llvm.dbg.value(metadata i8* %text.addr.1, metadata !624, metadata !DIExpression()), !dbg !623, !sourceFile !114, !mergedLineNum !115
  %cmp3 = icmp ugt i8* %text.addr.1, %text, !dbg !643, !sourceFile !114, !mergedLineNum !642
  br i1 %cmp3, label %while.body5, label %while.end9, !dbg !641, !sourceFile !114, !mergedLineNum !642

while.body5:                                      ; preds = %while.cond2
  %incdec.ptr6 = getelementptr inbounds i8, i8* %text.addr.1, i32 -1, !dbg !644, !sourceFile !114, !mergedLineNum !647
  call void @llvm.dbg.value(metadata i8* %incdec.ptr6, metadata !624, metadata !DIExpression()), !dbg !623, !sourceFile !114, !mergedLineNum !115
  %call7 = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %text.addr.1, i32* %matchlength), !dbg !648, !sourceFile !114, !mergedLineNum !647
  %tobool8 = icmp ne i32 %call7, 0, !dbg !648, !sourceFile !114, !mergedLineNum !647
  %12 = load i32, i32* %matchlength, align 4, !dbg !649, !sourceFile !114, !mergedLineNum !650
  %13 = add nsw i32 %12, -1, !dbg !649, !sourceFile !114, !mergedLineNum !650
  %14 = load i32, i32* %matchlength, align 4, !dbg !649
  %merged.select = select i1 %tobool8, i32 %14, i32 %13, !dbg !649
  store i32 %merged.select, i32* %matchlength, align 4, !dbg !649, !sourceFile !114, !mergedLineNum !650
  br i1 %tobool8, label %return, label %while.cond2

while.end9:                                       ; preds = %while.cond2
  br label %return, !dbg !651, !sourceFile !114, !mergedLineNum !652

return:                                           ; preds = %while.body5, %while.end9
  %retval.0 = phi i32 [ 1, %while.body5 ], [ 0, %while.end9 ], !dbg !623, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !653, !sourceFile !114, !mergedLineNum !654
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchone(i8 %p.coerce0, i8* %p.coerce1, i8 signext %c) #0 !dbg !655 {
entry:
  %p = alloca %struct.regex_t, align 8, !sourceFile !114, !mergedLineNum !279
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*, !sourceFile !114, !mergedLineNum !279
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0, !sourceFile !114, !mergedLineNum !279
  store i8 %p.coerce0, i8* %1, align 8, !sourceFile !114, !mergedLineNum !279
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1, !sourceFile !114, !mergedLineNum !279
  store i8* %p.coerce1, i8** %2, align 8, !sourceFile !114, !mergedLineNum !279
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !658, metadata !DIExpression()), !dbg !659, !sourceFile !114, !mergedLineNum !660
  call void @llvm.dbg.value(metadata i8 %c, metadata !661, metadata !DIExpression()), !dbg !662, !sourceFile !114, !mergedLineNum !115
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 0, !dbg !663, !sourceFile !114, !mergedLineNum !664
  %3 = load i8, i8* %type, align 8, !dbg !663, !sourceFile !114, !mergedLineNum !664
  %conv = zext i8 %3 to i32, !dbg !665, !sourceFile !114, !mergedLineNum !664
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
  ], !dbg !666, !sourceFile !114, !mergedLineNum !664

sw.bb:                                            ; preds = %entry
  %call = call i32 @matchdot(i8 signext %c), !dbg !667, !sourceFile !114, !mergedLineNum !669
  br label %return, !dbg !670, !sourceFile !114, !mergedLineNum !669

sw.bb1:                                           ; preds = %entry
  %u = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 1, !dbg !671, !sourceFile !114, !mergedLineNum !672
  %ccl = bitcast %union.anon* %u to i8**, !dbg !673, !sourceFile !114, !mergedLineNum !672
  %4 = load i8*, i8** %ccl, align 8, !dbg !673, !sourceFile !114, !mergedLineNum !672
  %call2 = call i32 @matchcharclass(i8 signext %c, i8* %4), !dbg !674, !sourceFile !114, !mergedLineNum !672
  br label %return, !dbg !675, !sourceFile !114, !mergedLineNum !672

sw.bb3:                                           ; preds = %entry
  %u4 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 1, !dbg !676, !sourceFile !114, !mergedLineNum !677
  %ccl5 = bitcast %union.anon* %u4 to i8**, !dbg !678, !sourceFile !114, !mergedLineNum !677
  %5 = load i8*, i8** %ccl5, align 8, !dbg !678, !sourceFile !114, !mergedLineNum !677
  %call6 = call i32 @matchcharclass(i8 signext %c, i8* %5), !dbg !679, !sourceFile !114, !mergedLineNum !677
  %tobool = icmp ne i32 %call6, 0, !dbg !680, !sourceFile !114, !mergedLineNum !677
  %lnot = xor i1 %tobool, true, !dbg !680, !sourceFile !114, !mergedLineNum !677
  %lnot.ext = zext i1 %lnot to i32, !dbg !680, !sourceFile !114, !mergedLineNum !677
  br label %return, !dbg !681, !sourceFile !114, !mergedLineNum !677

sw.bb7:                                           ; preds = %entry
  %call8 = call i32 @matchdigit(i8 signext %c), !dbg !682, !sourceFile !114, !mergedLineNum !683
  br label %return, !dbg !684, !sourceFile !114, !mergedLineNum !683

sw.bb9:                                           ; preds = %entry
  %call10 = call i32 @matchdigit(i8 signext %c), !dbg !685, !sourceFile !114, !mergedLineNum !686
  %tobool11 = icmp ne i32 %call10, 0, !dbg !687, !sourceFile !114, !mergedLineNum !686
  %lnot12 = xor i1 %tobool11, true, !dbg !687, !sourceFile !114, !mergedLineNum !686
  %lnot.ext13 = zext i1 %lnot12 to i32, !dbg !687, !sourceFile !114, !mergedLineNum !686
  br label %return, !dbg !688, !sourceFile !114, !mergedLineNum !686

sw.bb14:                                          ; preds = %entry
  %call15 = call i32 @matchalphanum(i8 signext %c), !dbg !689, !sourceFile !114, !mergedLineNum !690
  br label %return, !dbg !691, !sourceFile !114, !mergedLineNum !690

sw.bb16:                                          ; preds = %entry
  %call17 = call i32 @matchalphanum(i8 signext %c), !dbg !692, !sourceFile !114, !mergedLineNum !693
  %tobool18 = icmp ne i32 %call17, 0, !dbg !694, !sourceFile !114, !mergedLineNum !693
  %lnot19 = xor i1 %tobool18, true, !dbg !694, !sourceFile !114, !mergedLineNum !693
  %lnot.ext20 = zext i1 %lnot19 to i32, !dbg !694, !sourceFile !114, !mergedLineNum !693
  br label %return, !dbg !695, !sourceFile !114, !mergedLineNum !693

sw.bb21:                                          ; preds = %entry
  %call22 = call i32 @matchwhitespace(i8 signext %c), !dbg !696, !sourceFile !114, !mergedLineNum !697
  br label %return, !dbg !698, !sourceFile !114, !mergedLineNum !697

sw.bb23:                                          ; preds = %entry
  %call24 = call i32 @matchwhitespace(i8 signext %c), !dbg !699, !sourceFile !114, !mergedLineNum !700
  %tobool25 = icmp ne i32 %call24, 0, !dbg !701, !sourceFile !114, !mergedLineNum !700
  %lnot26 = xor i1 %tobool25, true, !dbg !701, !sourceFile !114, !mergedLineNum !700
  %lnot.ext27 = zext i1 %lnot26 to i32, !dbg !701, !sourceFile !114, !mergedLineNum !700
  br label %return, !dbg !702, !sourceFile !114, !mergedLineNum !700

sw.default:                                       ; preds = %entry
  %u28 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 1, !dbg !703, !sourceFile !114, !mergedLineNum !704
  %ch = bitcast %union.anon* %u28 to i8*, !dbg !705, !sourceFile !114, !mergedLineNum !704
  %6 = load i8, i8* %ch, align 8, !dbg !705, !sourceFile !114, !mergedLineNum !704
  %conv29 = zext i8 %6 to i32, !dbg !706, !sourceFile !114, !mergedLineNum !704
  %conv30 = sext i8 %c to i32, !dbg !707, !sourceFile !114, !mergedLineNum !704
  %cmp = icmp eq i32 %conv29, %conv30, !dbg !708, !sourceFile !114, !mergedLineNum !704
  %conv31 = zext i1 %cmp to i32, !dbg !708, !sourceFile !114, !mergedLineNum !704
  br label %return, !dbg !709, !sourceFile !114, !mergedLineNum !704

return:                                           ; preds = %sw.default, %sw.bb23, %sw.bb21, %sw.bb16, %sw.bb14, %sw.bb9, %sw.bb7, %sw.bb3, %sw.bb1, %sw.bb
  %retval.0 = phi i32 [ %conv31, %sw.default ], [ %lnot.ext27, %sw.bb23 ], [ %call22, %sw.bb21 ], [ %lnot.ext20, %sw.bb16 ], [ %call15, %sw.bb14 ], [ %lnot.ext13, %sw.bb9 ], [ %call8, %sw.bb7 ], [ %lnot.ext, %sw.bb3 ], [ %call2, %sw.bb1 ], [ %call, %sw.bb ], !dbg !710, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !711, !sourceFile !114, !mergedLineNum !712
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchdot(i8 signext %c) #0 !dbg !713 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !716, metadata !DIExpression()), !dbg !717, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 1, !dbg !718, !sourceFile !114, !mergedLineNum !719
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchcharclass(i8 signext %c, i8* %str) #0 !dbg !720 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !723, metadata !DIExpression()), !dbg !724, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %str, metadata !725, metadata !DIExpression()), !dbg !724, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %do.body, !dbg !726, !sourceFile !114, !mergedLineNum !727

do.body:                                          ; preds = %do.cond, %entry
  %str.addr.0 = phi i8* [ %str, %entry ], [ %incdec.ptr, %do.cond ], !sourceFile !114, !mergedLineNum !279
  call void @llvm.dbg.value(metadata i8* %str.addr.0, metadata !725, metadata !DIExpression()), !dbg !724, !sourceFile !114, !mergedLineNum !115
  %call = call i32 @matchrange(i8 signext %c, i8* %str.addr.0), !dbg !728, !sourceFile !114, !mergedLineNum !731
  %tobool = icmp ne i32 %call, 0, !dbg !728, !sourceFile !114, !mergedLineNum !731
  br i1 %tobool, label %if.then, label %if.else, !dbg !732, !sourceFile !114, !mergedLineNum !731

if.then:                                          ; preds = %do.body
  br label %return, !dbg !733, !sourceFile !114, !mergedLineNum !735

if.else:                                          ; preds = %do.body
  %arrayidx = getelementptr inbounds i8, i8* %str.addr.0, i64 0, !dbg !736, !sourceFile !114, !mergedLineNum !738
  %0 = load i8, i8* %arrayidx, align 1, !dbg !736, !sourceFile !114, !mergedLineNum !738
  %conv = sext i8 %0 to i32, !dbg !736, !sourceFile !114, !mergedLineNum !738
  %cmp = icmp eq i32 %conv, 92, !dbg !739, !sourceFile !114, !mergedLineNum !738
  br i1 %cmp, label %if.then2, label %if.else16, !dbg !740, !sourceFile !114, !mergedLineNum !738

if.then2:                                         ; preds = %if.else
  %add.ptr = getelementptr inbounds i8, i8* %str.addr.0, i64 1, !dbg !741, !sourceFile !114, !mergedLineNum !743
  call void @llvm.dbg.value(metadata i8* %add.ptr, metadata !725, metadata !DIExpression()), !dbg !724, !sourceFile !114, !mergedLineNum !115
  %call3 = call i32 @matchmetachar(i8 signext %c, i8* %add.ptr), !dbg !744, !sourceFile !114, !mergedLineNum !746
  %tobool4 = icmp ne i32 %call3, 0, !dbg !744, !sourceFile !114, !mergedLineNum !746
  br i1 %tobool4, label %if.then5, label %if.else6, !dbg !747, !sourceFile !114, !mergedLineNum !746

if.then5:                                         ; preds = %if.then2
  br label %return, !dbg !748, !sourceFile !114, !mergedLineNum !750

if.else6:                                         ; preds = %if.then2
  %conv7 = sext i8 %c to i32, !dbg !751, !sourceFile !114, !mergedLineNum !753
  %arrayidx8 = getelementptr inbounds i8, i8* %add.ptr, i64 0, !dbg !754, !sourceFile !114, !mergedLineNum !753
  %1 = load i8, i8* %arrayidx8, align 1, !dbg !754, !sourceFile !114, !mergedLineNum !753
  %conv9 = sext i8 %1 to i32, !dbg !754, !sourceFile !114, !mergedLineNum !753
  %cmp10 = icmp eq i32 %conv7, %conv9, !dbg !755, !sourceFile !114, !mergedLineNum !753
  br i1 %cmp10, label %land.lhs.true, label %if.end, !dbg !756, !sourceFile !114, !mergedLineNum !753

land.lhs.true:                                    ; preds = %if.else6
  %call12 = call i32 @ismetachar(i8 signext %c), !dbg !757, !sourceFile !114, !mergedLineNum !753
  %tobool13 = icmp ne i32 %call12, 0, !dbg !757, !sourceFile !114, !mergedLineNum !753
  br i1 %tobool13, label %if.end, label %if.then14, !dbg !758, !sourceFile !114, !mergedLineNum !753

if.then14:                                        ; preds = %land.lhs.true
  br label %return, !dbg !759, !sourceFile !114, !mergedLineNum !761

if.end:                                           ; preds = %land.lhs.true, %if.else6
  br label %if.end15, !sourceFile !114, !mergedLineNum !279

if.end15:                                         ; preds = %if.end
  br label %if.end37, !dbg !762, !sourceFile !114, !mergedLineNum !763

if.else16:                                        ; preds = %if.else
  %conv17 = sext i8 %c to i32, !dbg !764, !sourceFile !114, !mergedLineNum !766
  %arrayidx18 = getelementptr inbounds i8, i8* %str.addr.0, i64 0, !dbg !767, !sourceFile !114, !mergedLineNum !766
  %2 = load i8, i8* %arrayidx18, align 1, !dbg !767, !sourceFile !114, !mergedLineNum !766
  %conv19 = sext i8 %2 to i32, !dbg !767, !sourceFile !114, !mergedLineNum !766
  %cmp20 = icmp eq i32 %conv17, %conv19, !dbg !768, !sourceFile !114, !mergedLineNum !766
  br i1 %cmp20, label %if.then22, label %if.end36, !dbg !769, !sourceFile !114, !mergedLineNum !766

if.then22:                                        ; preds = %if.else16
  %conv23 = sext i8 %c to i32, !dbg !770, !sourceFile !114, !mergedLineNum !773
  %cmp24 = icmp eq i32 %conv23, 45, !dbg !774, !sourceFile !114, !mergedLineNum !773
  %3 = getelementptr inbounds i8, i8* %str.addr.0, i64 -1, !dbg !775, !sourceFile !114, !mergedLineNum !777
  %4 = load i8, i8* %3, align 1, !dbg !775, !sourceFile !114, !mergedLineNum !777
  %5 = sext i8 %4 to i32, !dbg !775, !sourceFile !114, !mergedLineNum !777
  %6 = icmp eq i32 %5, 0, !dbg !778, !sourceFile !114, !mergedLineNum !777
  %7 = select i1 %cmp24, i1 %6, i1 true, !dbg !779
  br i1 %7, label %merged.bb6, label %merged.bb7, !dbg !779, !sourceFile !114, !mergedLineNum !780

lor.end:                                          ; preds = %merged.bb6
  %lor.ext = zext i1 %9 to i32, !dbg !779, !sourceFile !114, !mergedLineNum !780
  br label %return, !dbg !781, !sourceFile !114, !mergedLineNum !780

if.end36:                                         ; preds = %if.else16
  br label %if.end37, !sourceFile !114, !mergedLineNum !279

if.end37:                                         ; preds = %if.end36, %if.end15
  %str.addr.1 = phi i8* [ %add.ptr, %if.end15 ], [ %str.addr.0, %if.end36 ], !sourceFile !114, !mergedLineNum !279
  call void @llvm.dbg.value(metadata i8* %str.addr.1, metadata !725, metadata !DIExpression()), !dbg !724, !sourceFile !114, !mergedLineNum !115
  br label %if.end38, !sourceFile !114, !mergedLineNum !279

if.end38:                                         ; preds = %if.end37
  br label %do.cond, !dbg !782, !sourceFile !114, !mergedLineNum !783

do.cond:                                          ; preds = %if.end38
  %incdec.ptr = getelementptr inbounds i8, i8* %str.addr.1, i32 1, !dbg !784, !sourceFile !114, !mergedLineNum !785
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !725, metadata !DIExpression()), !dbg !724, !sourceFile !114, !mergedLineNum !115
  %8 = load i8, i8* %str.addr.1, align 1, !dbg !786, !sourceFile !114, !mergedLineNum !785
  %conv39 = sext i8 %8 to i32, !dbg !786, !sourceFile !114, !mergedLineNum !785
  %cmp40 = icmp ne i32 %conv39, 0, !dbg !787, !sourceFile !114, !mergedLineNum !785
  br i1 %cmp40, label %do.body, label %do.end, !dbg !782, !llvm.loop !788, !sourceFile !114, !mergedLineNum !783

do.end:                                           ; preds = %do.cond
  br label %return, !dbg !790, !sourceFile !114, !mergedLineNum !791

return:                                           ; preds = %replicated.bb2, %do.end, %lor.end, %if.then14, %if.then5, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 1, %if.then5 ], [ 0, %do.end ], [ 1, %if.then14 ], [ %lor.ext, %lor.end ], [ 1, %replicated.bb2 ], !dbg !724, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !792, !sourceFile !114, !mergedLineNum !793

replicated.bb2:                                   ; preds = %merged.bb6
  br label %return

merged.bb6:                                       ; preds = %if.then22, %merged.bb7
  %9 = phi i1 [ true, %if.then22 ], [ %14, %merged.bb7 ]
  %10 = phi i1 [ true, %if.then22 ], [ %14, %merged.bb7 ]
  br i1 %cmp24, label %lor.end, label %replicated.bb2

merged.bb7:                                       ; preds = %if.then22
  %11 = getelementptr inbounds i8, i8* %str.addr.0, i64 1, !dbg !794, !sourceFile !114, !mergedLineNum !777
  %12 = load i8, i8* %11, align 1, !dbg !794, !sourceFile !114, !mergedLineNum !777
  %13 = sext i8 %12 to i32, !dbg !794, !sourceFile !114, !mergedLineNum !777
  %14 = icmp eq i32 %13, 0, !dbg !795, !sourceFile !114, !mergedLineNum !777
  br label %merged.bb6, !dbg !779, !sourceFile !114, !mergedLineNum !780
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchdigit(i8 signext %c) #0 !dbg !796 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !797, metadata !DIExpression()), !dbg !798, !sourceFile !114, !mergedLineNum !115
  %call = call i16** @__ctype_b_loc() #6, !dbg !799, !sourceFile !114, !mergedLineNum !800
  %0 = load i16*, i16** %call, align 8, !dbg !799, !sourceFile !114, !mergedLineNum !800
  %conv = sext i8 %c to i32, !dbg !799, !sourceFile !114, !mergedLineNum !800
  %idxprom = sext i32 %conv to i64, !dbg !799, !sourceFile !114, !mergedLineNum !800
  %arrayidx = getelementptr inbounds i16, i16* %0, i64 %idxprom, !dbg !799, !sourceFile !114, !mergedLineNum !800
  %1 = load i16, i16* %arrayidx, align 2, !dbg !799, !sourceFile !114, !mergedLineNum !800
  %conv1 = zext i16 %1 to i32, !dbg !799, !sourceFile !114, !mergedLineNum !800
  %and = and i32 %conv1, 2048, !dbg !799, !sourceFile !114, !mergedLineNum !800
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 %and, !dbg !801, !sourceFile !114, !mergedLineNum !800
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchalphanum(i8 signext %c) #0 !dbg !802 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !803, metadata !DIExpression()), !dbg !804, !sourceFile !114, !mergedLineNum !115
  %conv = sext i8 %c to i32, !dbg !805, !sourceFile !114, !mergedLineNum !806
  %cmp = icmp eq i32 %conv, 95, !dbg !807, !sourceFile !114, !mergedLineNum !806
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %lor.end, label %lor.lhs.false, !dbg !808, !sourceFile !114, !mergedLineNum !806

lor.lhs.false:                                    ; preds = %entry
  %call = call i32 @matchalpha(i8 signext %c), !dbg !809, !sourceFile !114, !mergedLineNum !806
  %tobool = icmp ne i32 %call, 0, !dbg !809, !sourceFile !114, !mergedLineNum !806
  br i1 %tobool, label %lor.end, label %lor.rhs, !dbg !810, !sourceFile !114, !mergedLineNum !806

lor.rhs:                                          ; preds = %lor.lhs.false
  %call2 = call i32 @matchdigit(i8 signext %c), !dbg !811, !sourceFile !114, !mergedLineNum !806
  %tobool3 = icmp ne i32 %call2, 0, !dbg !810, !sourceFile !114, !mergedLineNum !806
  br label %lor.end, !dbg !810, !sourceFile !114, !mergedLineNum !806

lor.end:                                          ; preds = %lor.rhs, %lor.lhs.false, %entry
  %0 = phi i1 [ true, %lor.lhs.false ], [ true, %entry ], [ %tobool3, %lor.rhs ], !sourceFile !114, !mergedLineNum !279
  %lor.ext = zext i1 %0 to i32, !dbg !810, !sourceFile !114, !mergedLineNum !806
  ret i32 %lor.ext, !dbg !812, !sourceFile !114, !mergedLineNum !806
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchwhitespace(i8 signext %c) #0 !dbg !813 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !814, metadata !DIExpression()), !dbg !815, !sourceFile !114, !mergedLineNum !115
  %call = call i16** @__ctype_b_loc() #6, !dbg !816, !sourceFile !114, !mergedLineNum !817
  %0 = load i16*, i16** %call, align 8, !dbg !816, !sourceFile !114, !mergedLineNum !817
  %conv = sext i8 %c to i32, !dbg !816, !sourceFile !114, !mergedLineNum !817
  %idxprom = sext i32 %conv to i64, !dbg !816, !sourceFile !114, !mergedLineNum !817
  %arrayidx = getelementptr inbounds i16, i16* %0, i64 %idxprom, !dbg !816, !sourceFile !114, !mergedLineNum !817
  %1 = load i16, i16* %arrayidx, align 2, !dbg !816, !sourceFile !114, !mergedLineNum !817
  %conv1 = zext i16 %1 to i32, !dbg !816, !sourceFile !114, !mergedLineNum !817
  %and = and i32 %conv1, 8192, !dbg !816, !sourceFile !114, !mergedLineNum !817
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 %and, !dbg !818, !sourceFile !114, !mergedLineNum !817
}

; Function Attrs: nounwind readnone willreturn
declare dso_local i16** @__ctype_b_loc() #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchalpha(i8 signext %c) #0 !dbg !819 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !820, metadata !DIExpression()), !dbg !821, !sourceFile !114, !mergedLineNum !115
  %call = call i16** @__ctype_b_loc() #6, !dbg !822, !sourceFile !114, !mergedLineNum !823
  %0 = load i16*, i16** %call, align 8, !dbg !822, !sourceFile !114, !mergedLineNum !823
  %conv = sext i8 %c to i32, !dbg !822, !sourceFile !114, !mergedLineNum !823
  %idxprom = sext i32 %conv to i64, !dbg !822, !sourceFile !114, !mergedLineNum !823
  %arrayidx = getelementptr inbounds i16, i16* %0, i64 %idxprom, !dbg !822, !sourceFile !114, !mergedLineNum !823
  %1 = load i16, i16* %arrayidx, align 2, !dbg !822, !sourceFile !114, !mergedLineNum !823
  %conv1 = zext i16 %1 to i32, !dbg !822, !sourceFile !114, !mergedLineNum !823
  %and = and i32 %conv1, 1024, !dbg !822, !sourceFile !114, !mergedLineNum !823
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 %and, !dbg !824, !sourceFile !114, !mergedLineNum !823
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchrange(i8 signext %c, i8* %str) #0 !dbg !825 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !826, metadata !DIExpression()), !dbg !827, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %str, metadata !828, metadata !DIExpression()), !dbg !827, !sourceFile !114, !mergedLineNum !115
  %conv = sext i8 %c to i32, !dbg !829, !sourceFile !114, !mergedLineNum !830
  %cmp = icmp ne i32 %conv, 45, !dbg !831, !sourceFile !114, !mergedLineNum !830
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %land.lhs.true, label %land.end31, !dbg !832, !sourceFile !114, !mergedLineNum !833

land.lhs.true:                                    ; preds = %entry
  %arrayidx = getelementptr inbounds i8, i8* %str, i64 0, !dbg !834, !sourceFile !114, !mergedLineNum !833
  %0 = load i8, i8* %arrayidx, align 1, !dbg !834, !sourceFile !114, !mergedLineNum !833
  %conv2 = sext i8 %0 to i32, !dbg !834, !sourceFile !114, !mergedLineNum !833
  %cmp3 = icmp ne i32 %conv2, 0, !dbg !835, !sourceFile !114, !mergedLineNum !833
  br i1 %cmp3, label %land.lhs.true5, label %land.end31, !dbg !836, !sourceFile !114, !mergedLineNum !837

land.lhs.true5:                                   ; preds = %land.lhs.true
  %arrayidx6 = getelementptr inbounds i8, i8* %str, i64 0, !dbg !838, !sourceFile !114, !mergedLineNum !837
  %1 = load i8, i8* %arrayidx6, align 1, !dbg !838, !sourceFile !114, !mergedLineNum !837
  %conv7 = sext i8 %1 to i32, !dbg !838, !sourceFile !114, !mergedLineNum !837
  %cmp8 = icmp ne i32 %conv7, 45, !dbg !839, !sourceFile !114, !mergedLineNum !837
  br i1 %cmp8, label %land.lhs.true10, label %land.end31, !dbg !840, !sourceFile !114, !mergedLineNum !841

land.lhs.true10:                                  ; preds = %land.lhs.true5
  %arrayidx11 = getelementptr inbounds i8, i8* %str, i64 1, !dbg !842, !sourceFile !114, !mergedLineNum !841
  %2 = load i8, i8* %arrayidx11, align 1, !dbg !842, !sourceFile !114, !mergedLineNum !841
  %conv12 = sext i8 %2 to i32, !dbg !842, !sourceFile !114, !mergedLineNum !841
  %cmp13 = icmp eq i32 %conv12, 45, !dbg !843, !sourceFile !114, !mergedLineNum !841
  br i1 %cmp13, label %land.lhs.true15, label %land.end31, !dbg !844, !sourceFile !114, !mergedLineNum !845

land.lhs.true15:                                  ; preds = %land.lhs.true10
  %arrayidx16 = getelementptr inbounds i8, i8* %str, i64 2, !dbg !846, !sourceFile !114, !mergedLineNum !845
  %3 = load i8, i8* %arrayidx16, align 1, !dbg !846, !sourceFile !114, !mergedLineNum !845
  %conv17 = sext i8 %3 to i32, !dbg !846, !sourceFile !114, !mergedLineNum !845
  %cmp18 = icmp ne i32 %conv17, 0, !dbg !847, !sourceFile !114, !mergedLineNum !845
  br i1 %cmp18, label %land.rhs, label %land.end31, !dbg !848, !sourceFile !114, !mergedLineNum !849

land.rhs:                                         ; preds = %land.lhs.true15
  %conv20 = sext i8 %c to i32, !dbg !850, !sourceFile !114, !mergedLineNum !849
  %arrayidx21 = getelementptr inbounds i8, i8* %str, i64 0, !dbg !851, !sourceFile !114, !mergedLineNum !849
  %4 = load i8, i8* %arrayidx21, align 1, !dbg !851, !sourceFile !114, !mergedLineNum !849
  %conv22 = sext i8 %4 to i32, !dbg !851, !sourceFile !114, !mergedLineNum !849
  %cmp23 = icmp sge i32 %conv20, %conv22, !dbg !852, !sourceFile !114, !mergedLineNum !849
  %5 = sext i8 %c to i32, !dbg !853, !sourceFile !114, !mergedLineNum !854
  %6 = getelementptr inbounds i8, i8* %str, i64 2, !dbg !855, !sourceFile !114, !mergedLineNum !854
  %7 = load i8, i8* %6, align 1, !dbg !855, !sourceFile !114, !mergedLineNum !854
  %8 = sext i8 %7 to i32, !dbg !855, !sourceFile !114, !mergedLineNum !854
  %9 = icmp sle i32 %5, %8, !dbg !856, !sourceFile !114, !mergedLineNum !854
  %moved.sel = select i1 %cmp23, i1 %9, i1 false, !dbg !827
  br label %land.end

land.end:                                         ; preds = %land.rhs
  br label %land.end31, !sourceFile !114, !mergedLineNum !279

land.end31:                                       ; preds = %land.end, %land.lhs.true15, %land.lhs.true10, %land.lhs.true5, %land.lhs.true, %entry
  %10 = phi i1 [ false, %land.lhs.true15 ], [ false, %land.lhs.true10 ], [ false, %land.lhs.true5 ], [ false, %land.lhs.true ], [ false, %entry ], [ %moved.sel, %land.end ], !dbg !827, !sourceFile !114, !mergedLineNum !115
  %land.ext = zext i1 %10 to i32, !dbg !848, !sourceFile !114, !mergedLineNum !849
  ret i32 %land.ext, !dbg !857, !sourceFile !114, !mergedLineNum !830
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchmetachar(i8 signext %c, i8* %str) #0 !dbg !858 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !859, metadata !DIExpression()), !dbg !860, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i8* %str, metadata !861, metadata !DIExpression()), !dbg !860, !sourceFile !114, !mergedLineNum !115
  %arrayidx = getelementptr inbounds i8, i8* %str, i64 0, !dbg !862, !sourceFile !114, !mergedLineNum !863
  %0 = load i8, i8* %arrayidx, align 1, !dbg !862, !sourceFile !114, !mergedLineNum !863
  %conv = sext i8 %0 to i32, !dbg !862, !sourceFile !114, !mergedLineNum !863
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  switch i32 %conv, label %sw.default [
    i32 100, label %sw.bb
    i32 68, label %sw.bb1
    i32 119, label %sw.bb3
    i32 87, label %sw.bb5
    i32 115, label %sw.bb10
    i32 83, label %sw.bb12
  ], !dbg !864, !sourceFile !114, !mergedLineNum !863

sw.bb:                                            ; preds = %entry
  %call = call i32 @matchdigit(i8 signext %c), !dbg !865, !sourceFile !114, !mergedLineNum !867
  br label %return, !dbg !868, !sourceFile !114, !mergedLineNum !867

sw.bb1:                                           ; preds = %entry
  %call2 = call i32 @matchdigit(i8 signext %c), !dbg !869, !sourceFile !114, !mergedLineNum !870
  %tobool = icmp ne i32 %call2, 0, !dbg !871, !sourceFile !114, !mergedLineNum !870
  %lnot = xor i1 %tobool, true, !dbg !871, !sourceFile !114, !mergedLineNum !870
  %lnot.ext = zext i1 %lnot to i32, !dbg !871, !sourceFile !114, !mergedLineNum !870
  br label %return, !dbg !872, !sourceFile !114, !mergedLineNum !870

sw.bb3:                                           ; preds = %entry
  %call4 = call i32 @matchalphanum(i8 signext %c), !dbg !873, !sourceFile !114, !mergedLineNum !874
  br label %return, !dbg !875, !sourceFile !114, !mergedLineNum !874

sw.bb5:                                           ; preds = %entry
  %call6 = call i32 @matchalphanum(i8 signext %c), !dbg !876, !sourceFile !114, !mergedLineNum !877
  %tobool7 = icmp ne i32 %call6, 0, !dbg !878, !sourceFile !114, !mergedLineNum !877
  %lnot8 = xor i1 %tobool7, true, !dbg !878, !sourceFile !114, !mergedLineNum !877
  %lnot.ext9 = zext i1 %lnot8 to i32, !dbg !878, !sourceFile !114, !mergedLineNum !877
  br label %return, !dbg !879, !sourceFile !114, !mergedLineNum !877

sw.bb10:                                          ; preds = %entry
  %call11 = call i32 @matchwhitespace(i8 signext %c), !dbg !880, !sourceFile !114, !mergedLineNum !881
  br label %return, !dbg !882, !sourceFile !114, !mergedLineNum !881

sw.bb12:                                          ; preds = %entry
  %call13 = call i32 @matchwhitespace(i8 signext %c), !dbg !883, !sourceFile !114, !mergedLineNum !884
  %tobool14 = icmp ne i32 %call13, 0, !dbg !885, !sourceFile !114, !mergedLineNum !884
  %lnot15 = xor i1 %tobool14, true, !dbg !885, !sourceFile !114, !mergedLineNum !884
  %lnot.ext16 = zext i1 %lnot15 to i32, !dbg !885, !sourceFile !114, !mergedLineNum !884
  br label %return, !dbg !886, !sourceFile !114, !mergedLineNum !884

sw.default:                                       ; preds = %entry
  %conv17 = sext i8 %c to i32, !dbg !887, !sourceFile !114, !mergedLineNum !888
  %arrayidx18 = getelementptr inbounds i8, i8* %str, i64 0, !dbg !889, !sourceFile !114, !mergedLineNum !888
  %1 = load i8, i8* %arrayidx18, align 1, !dbg !889, !sourceFile !114, !mergedLineNum !888
  %conv19 = sext i8 %1 to i32, !dbg !889, !sourceFile !114, !mergedLineNum !888
  %cmp = icmp eq i32 %conv17, %conv19, !dbg !890, !sourceFile !114, !mergedLineNum !888
  %conv20 = zext i1 %cmp to i32, !dbg !890, !sourceFile !114, !mergedLineNum !888
  br label %return, !dbg !891, !sourceFile !114, !mergedLineNum !888

return:                                           ; preds = %sw.default, %sw.bb12, %sw.bb10, %sw.bb5, %sw.bb3, %sw.bb1, %sw.bb
  %retval.0 = phi i32 [ %conv20, %sw.default ], [ %lnot.ext16, %sw.bb12 ], [ %call11, %sw.bb10 ], [ %lnot.ext9, %sw.bb5 ], [ %call4, %sw.bb3 ], [ %lnot.ext, %sw.bb1 ], [ %call, %sw.bb ], !dbg !892, !sourceFile !114, !mergedLineNum !115
  ret i32 %retval.0, !dbg !893, !sourceFile !114, !mergedLineNum !894
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @ismetachar(i8 signext %c) #0 !dbg !895 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !896, metadata !DIExpression()), !dbg !897, !sourceFile !114, !mergedLineNum !115
  %conv = sext i8 %c to i32, !dbg !898, !sourceFile !114, !mergedLineNum !899
  %cmp = icmp eq i32 %conv, 115, !dbg !900, !sourceFile !114, !mergedLineNum !899
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %lor.end, label %lor.lhs.false, !dbg !901, !sourceFile !114, !mergedLineNum !899

lor.lhs.false:                                    ; preds = %entry
  %conv2 = sext i8 %c to i32, !dbg !902, !sourceFile !114, !mergedLineNum !899
  %cmp3 = icmp eq i32 %conv2, 83, !dbg !903, !sourceFile !114, !mergedLineNum !899
  br i1 %cmp3, label %lor.end, label %lor.lhs.false5, !dbg !904, !sourceFile !114, !mergedLineNum !899

lor.lhs.false5:                                   ; preds = %lor.lhs.false
  %conv6 = sext i8 %c to i32, !dbg !905, !sourceFile !114, !mergedLineNum !899
  %cmp7 = icmp eq i32 %conv6, 119, !dbg !906, !sourceFile !114, !mergedLineNum !899
  br i1 %cmp7, label %lor.end, label %lor.lhs.false9, !dbg !907, !sourceFile !114, !mergedLineNum !899

lor.lhs.false9:                                   ; preds = %lor.lhs.false5
  %conv10 = sext i8 %c to i32, !dbg !908, !sourceFile !114, !mergedLineNum !899
  %cmp11 = icmp eq i32 %conv10, 87, !dbg !909, !sourceFile !114, !mergedLineNum !899
  br i1 %cmp11, label %lor.end, label %lor.lhs.false13, !dbg !910, !sourceFile !114, !mergedLineNum !899

lor.lhs.false13:                                  ; preds = %lor.lhs.false9
  %conv14 = sext i8 %c to i32, !dbg !911, !sourceFile !114, !mergedLineNum !899
  %cmp15 = icmp eq i32 %conv14, 100, !dbg !912, !sourceFile !114, !mergedLineNum !899
  %0 = sext i8 %c to i32, !dbg !913, !sourceFile !114, !mergedLineNum !914
  %1 = icmp eq i32 %0, 68, !dbg !915, !sourceFile !114, !mergedLineNum !914
  %moved.sel = select i1 %cmp15, i1 true, i1 %1
  br label %lor.end

lor.end:                                          ; preds = %lor.lhs.false13, %lor.lhs.false9, %lor.lhs.false5, %lor.lhs.false, %entry
  %2 = phi i1 [ %moved.sel, %lor.lhs.false13 ], [ true, %lor.lhs.false9 ], [ true, %lor.lhs.false5 ], [ true, %lor.lhs.false ], [ true, %entry ], !sourceFile !114, !mergedLineNum !279
  %lor.ext = zext i1 %2 to i32, !dbg !916, !sourceFile !114, !mergedLineNum !899
  ret i32 %lor.ext, !dbg !917, !sourceFile !114, !mergedLineNum !899
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @re_print(%struct.regex_t* %pattern) #0 !dbg !918 {
entry:
  %types = alloca [17 x i8*], align 16, !sourceFile !114, !mergedLineNum !279
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !921, metadata !DIExpression()), !dbg !922, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.declare(metadata [17 x i8*]* %types, metadata !923, metadata !DIExpression()), !dbg !927, !sourceFile !114, !mergedLineNum !928
  %0 = bitcast [17 x i8*]* %types to i8*, !dbg !927, !sourceFile !114, !mergedLineNum !928
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 16 %0, i8* align 16 bitcast ([17 x i8*]* @__const.re_print.types to i8*), i64 136, i1 false), !dbg !927, !sourceFile !114, !mergedLineNum !928
  call void @llvm.dbg.value(metadata i32 0, metadata !929, metadata !DIExpression()), !dbg !922, !sourceFile !114, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %for.cond, !dbg !930, !sourceFile !114, !mergedLineNum !932

for.cond:                                         ; preds = %for.inc57, %entry
  %i.0 = phi i32 [ 0, %entry ], [ %inc58, %for.inc57 ], !dbg !933, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %i.0, metadata !929, metadata !DIExpression()), !dbg !922, !sourceFile !114, !mergedLineNum !115
  %cmp = icmp slt i32 %i.0, 30, !dbg !934, !sourceFile !114, !mergedLineNum !932
  br i1 %cmp, label %for.body, label %for.end59, !dbg !936, !sourceFile !114, !mergedLineNum !932

for.body:                                         ; preds = %for.cond
  %idxprom = sext i32 %i.0 to i64, !dbg !937, !sourceFile !114, !mergedLineNum !940
  %arrayidx = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom, !dbg !937, !sourceFile !114, !mergedLineNum !940
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx, i32 0, i32 0, !dbg !941, !sourceFile !114, !mergedLineNum !940
  %1 = load i8, i8* %type, align 8, !dbg !941, !sourceFile !114, !mergedLineNum !940
  %conv = zext i8 %1 to i32, !dbg !937, !sourceFile !114, !mergedLineNum !940
  %cmp1 = icmp eq i32 %conv, 0, !dbg !942, !sourceFile !114, !mergedLineNum !940
  br i1 %cmp1, label %if.then, label %if.end, !dbg !943, !sourceFile !114, !mergedLineNum !940

if.then:                                          ; preds = %for.body
  br label %for.end59, !dbg !944, !sourceFile !114, !mergedLineNum !946

if.end:                                           ; preds = %for.body
  %idxprom3 = sext i32 %i.0 to i64, !dbg !947, !sourceFile !114, !mergedLineNum !948
  %arrayidx4 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom3, !dbg !947, !sourceFile !114, !mergedLineNum !948
  %type5 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx4, i32 0, i32 0, !dbg !949, !sourceFile !114, !mergedLineNum !948
  %2 = load i8, i8* %type5, align 8, !dbg !949, !sourceFile !114, !mergedLineNum !948
  %idxprom6 = zext i8 %2 to i64, !dbg !950, !sourceFile !114, !mergedLineNum !948
  %arrayidx7 = getelementptr inbounds [17 x i8*], [17 x i8*]* %types, i64 0, i64 %idxprom6, !dbg !950, !sourceFile !114, !mergedLineNum !948
  %3 = load i8*, i8** %arrayidx7, align 8, !dbg !950, !sourceFile !114, !mergedLineNum !948
  %call = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str.17, i64 0, i64 0), i8* %3), !dbg !951, !sourceFile !114, !mergedLineNum !948
  %idxprom8 = sext i32 %i.0 to i64, !dbg !952, !sourceFile !114, !mergedLineNum !954
  %arrayidx9 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom8, !dbg !952, !sourceFile !114, !mergedLineNum !954
  %type10 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx9, i32 0, i32 0, !dbg !955, !sourceFile !114, !mergedLineNum !954
  %4 = load i8, i8* %type10, align 8, !dbg !955, !sourceFile !114, !mergedLineNum !954
  %conv11 = zext i8 %4 to i32, !dbg !952, !sourceFile !114, !mergedLineNum !954
  %cmp12 = icmp eq i32 %conv11, 8, !dbg !956, !sourceFile !114, !mergedLineNum !954
  br i1 %cmp12, label %if.then20, label %lor.lhs.false, !dbg !957, !sourceFile !114, !mergedLineNum !954

lor.lhs.false:                                    ; preds = %if.end
  %idxprom14 = sext i32 %i.0 to i64, !dbg !958, !sourceFile !114, !mergedLineNum !954
  %arrayidx15 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom14, !dbg !958, !sourceFile !114, !mergedLineNum !954
  %type16 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx15, i32 0, i32 0, !dbg !959, !sourceFile !114, !mergedLineNum !954
  %5 = load i8, i8* %type16, align 8, !dbg !959, !sourceFile !114, !mergedLineNum !954
  %conv17 = zext i8 %5 to i32, !dbg !958, !sourceFile !114, !mergedLineNum !954
  %cmp18 = icmp eq i32 %conv17, 9, !dbg !960, !sourceFile !114, !mergedLineNum !954
  br i1 %cmp18, label %if.then20, label %if.else, !dbg !961, !sourceFile !114, !mergedLineNum !954

if.then20:                                        ; preds = %lor.lhs.false, %if.end
  %call21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.str.18, i64 0, i64 0)), !dbg !962, !sourceFile !114, !mergedLineNum !964
  call void @llvm.dbg.value(metadata i32 0, metadata !965, metadata !DIExpression()), !dbg !922, !sourceFile !114, !mergedLineNum !115
  br label %for.cond22, !dbg !966, !sourceFile !114, !mergedLineNum !968

for.cond22:                                       ; preds = %for.inc, %if.then20
  %j.0 = phi i32 [ 0, %if.then20 ], [ %inc, %for.inc ], !dbg !969, !sourceFile !114, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i32 %j.0, metadata !965, metadata !DIExpression()), !dbg !922, !sourceFile !114, !mergedLineNum !115
  %cmp23 = icmp slt i32 %j.0, 40, !dbg !970, !sourceFile !114, !mergedLineNum !968
  br i1 %cmp23, label %for.body25, label %for.end, !dbg !972, !sourceFile !114, !mergedLineNum !968

for.body25:                                       ; preds = %for.cond22
  %idxprom26 = sext i32 %i.0 to i64, !dbg !973, !sourceFile !114, !mergedLineNum !975
  %arrayidx27 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom26, !dbg !973, !sourceFile !114, !mergedLineNum !975
  %u = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx27, i32 0, i32 1, !dbg !976, !sourceFile !114, !mergedLineNum !975
  %ccl = bitcast %union.anon* %u to i8**, !dbg !977, !sourceFile !114, !mergedLineNum !975
  %6 = load i8*, i8** %ccl, align 8, !dbg !977, !sourceFile !114, !mergedLineNum !975
  %idxprom28 = sext i32 %j.0 to i64, !dbg !973, !sourceFile !114, !mergedLineNum !975
  %arrayidx29 = getelementptr inbounds i8, i8* %6, i64 %idxprom28, !dbg !973, !sourceFile !114, !mergedLineNum !975
  %7 = load i8, i8* %arrayidx29, align 1, !dbg !973, !sourceFile !114, !mergedLineNum !975
  call void @llvm.dbg.value(metadata i8 %7, metadata !978, metadata !DIExpression()), !dbg !922, !sourceFile !114, !mergedLineNum !115
  %conv30 = sext i8 %7 to i32, !dbg !979, !sourceFile !114, !mergedLineNum !981
  %cmp31 = icmp eq i32 %conv30, 0, !dbg !982, !sourceFile !114, !mergedLineNum !981
  br i1 %cmp31, label %if.then37, label %lor.lhs.false33, !dbg !983, !sourceFile !114, !mergedLineNum !981

lor.lhs.false33:                                  ; preds = %for.body25
  %conv34 = sext i8 %7 to i32, !dbg !984, !sourceFile !114, !mergedLineNum !981
  %cmp35 = icmp eq i32 %conv34, 93, !dbg !985, !sourceFile !114, !mergedLineNum !981
  br i1 %cmp35, label %if.then37, label %if.end38, !dbg !986, !sourceFile !114, !mergedLineNum !981

if.then37:                                        ; preds = %lor.lhs.false33, %for.body25
  br label %for.end, !dbg !987, !sourceFile !114, !mergedLineNum !989

if.end38:                                         ; preds = %lor.lhs.false33
  %conv39 = sext i8 %7 to i32, !dbg !990, !sourceFile !114, !mergedLineNum !991
  %call40 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.str.19, i64 0, i64 0), i32 %conv39), !dbg !992, !sourceFile !114, !mergedLineNum !991
  br label %for.inc, !dbg !993, !sourceFile !114, !mergedLineNum !994

for.inc:                                          ; preds = %if.end38
  %inc = add nsw i32 %j.0, 1, !dbg !995, !sourceFile !114, !mergedLineNum !968
  call void @llvm.dbg.value(metadata i32 %inc, metadata !965, metadata !DIExpression()), !dbg !922, !sourceFile !114, !mergedLineNum !115
  br label %for.cond22, !dbg !996, !llvm.loop !997, !sourceFile !114, !mergedLineNum !968

for.end:                                          ; preds = %if.then37, %for.cond22
  %call41 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str.20, i64 0, i64 0)), !dbg !999, !sourceFile !114, !mergedLineNum !1000
  br label %if.end55, !dbg !1001, !sourceFile !114, !mergedLineNum !1002

if.else:                                          ; preds = %lor.lhs.false
  %idxprom42 = sext i32 %i.0 to i64, !dbg !1003, !sourceFile !114, !mergedLineNum !1005
  %arrayidx43 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom42, !dbg !1003, !sourceFile !114, !mergedLineNum !1005
  %type44 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx43, i32 0, i32 0, !dbg !1006, !sourceFile !114, !mergedLineNum !1005
  %8 = load i8, i8* %type44, align 8, !dbg !1006, !sourceFile !114, !mergedLineNum !1005
  %conv45 = zext i8 %8 to i32, !dbg !1003, !sourceFile !114, !mergedLineNum !1005
  %cmp46 = icmp eq i32 %conv45, 7, !dbg !1007, !sourceFile !114, !mergedLineNum !1005
  br i1 %cmp46, label %if.then48, label %if.end54, !dbg !1008, !sourceFile !114, !mergedLineNum !1005

if.then48:                                        ; preds = %if.else
  %idxprom49 = sext i32 %i.0 to i64, !dbg !1009, !sourceFile !114, !mergedLineNum !1011
  %arrayidx50 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom49, !dbg !1009, !sourceFile !114, !mergedLineNum !1011
  %u51 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx50, i32 0, i32 1, !dbg !1012, !sourceFile !114, !mergedLineNum !1011
  %ch = bitcast %union.anon* %u51 to i8*, !dbg !1013, !sourceFile !114, !mergedLineNum !1011
  %9 = load i8, i8* %ch, align 8, !dbg !1013, !sourceFile !114, !mergedLineNum !1011
  %conv52 = zext i8 %9 to i32, !dbg !1009, !sourceFile !114, !mergedLineNum !1011
  %call53 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.21, i64 0, i64 0), i32 %conv52), !dbg !1014, !sourceFile !114, !mergedLineNum !1011
  br label %if.end54, !dbg !1015, !sourceFile !114, !mergedLineNum !1016

if.end54:                                         ; preds = %if.then48, %if.else
  br label %if.end55, !sourceFile !114, !mergedLineNum !279

if.end55:                                         ; preds = %if.end54, %for.end
  %call56 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str.22, i64 0, i64 0)), !dbg !1017, !sourceFile !114, !mergedLineNum !1018
  br label %for.inc57, !dbg !1019, !sourceFile !114, !mergedLineNum !1020

for.inc57:                                        ; preds = %if.end55
  %inc58 = add nsw i32 %i.0, 1, !dbg !1021, !sourceFile !114, !mergedLineNum !932
  call void @llvm.dbg.value(metadata i32 %inc58, metadata !929, metadata !DIExpression()), !dbg !922, !sourceFile !114, !mergedLineNum !115
  br label %for.cond, !dbg !1022, !llvm.loop !1023, !sourceFile !114, !mergedLineNum !932

for.end59:                                        ; preds = %if.then, %for.cond
  ret void, !dbg !1025, !sourceFile !114, !mergedLineNum !1026
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #3

declare dso_local i32 @printf(i8*, ...) #4

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !1027 {
entry:
  %corpus = alloca [4096 x i8*], align 16, !sourceFile !1030, !mergedLineNum !279
  %pattern_ids = alloca [4096 x i8], align 16, !sourceFile !1030, !mergedLineNum !279
  %expected_matches = alloca [4096 x i32], align 16, !sourceFile !1030, !mergedLineNum !279
  %seed = alloca i32, align 4, !sourceFile !1030, !mergedLineNum !279
  %match_length = alloca i32, align 4, !sourceFile !1030, !mergedLineNum !279
  call void @llvm.dbg.declare(metadata [4096 x i8*]* %corpus, metadata !1031, metadata !DIExpression()), !dbg !1035, !sourceFile !1030, !mergedLineNum !1036
  call void @llvm.dbg.declare(metadata [4096 x i8]* %pattern_ids, metadata !1037, metadata !DIExpression()), !dbg !1039, !sourceFile !1030, !mergedLineNum !1040
  call void @llvm.dbg.declare(metadata [4096 x i32]* %expected_matches, metadata !1041, metadata !DIExpression()), !dbg !1043, !sourceFile !1030, !mergedLineNum !1044
  call void @llvm.dbg.declare(metadata i32* %seed, metadata !1045, metadata !DIExpression()), !dbg !1048, !sourceFile !1030, !mergedLineNum !1049
  store i32 -1640531527, i32* %seed, align 4, !dbg !1048, !sourceFile !1030, !mergedLineNum !1049
  call void @llvm.dbg.value(metadata i64 0, metadata !1050, metadata !DIExpression()), !dbg !1052, !sourceFile !1030, !mergedLineNum !115
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %for.cond, !dbg !1053, !sourceFile !1030, !mergedLineNum !1054

for.cond:                                         ; preds = %for.inc, %entry
  %i.0 = phi i64 [ 0, %entry ], [ %inc, %for.inc ], !dbg !1052, !sourceFile !1030, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !1050, metadata !DIExpression()), !dbg !1052, !sourceFile !1030, !mergedLineNum !115
  %cmp = icmp ult i64 %i.0, 4096, !dbg !1055, !sourceFile !1030, !mergedLineNum !1054
  br i1 %cmp, label %for.body, label %for.end, !dbg !1057, !sourceFile !1030, !mergedLineNum !1054

for.body:                                         ; preds = %for.cond
  %call = call i32 @next_u32(i32* %seed), !dbg !1058, !sourceFile !1030, !mergedLineNum !1060
  call void @llvm.dbg.value(metadata i32 %call, metadata !1061, metadata !DIExpression()), !dbg !1062, !sourceFile !1030, !mergedLineNum !115
  %conv = zext i32 %call to i64, !dbg !1063, !sourceFile !1030, !mergedLineNum !1064
  %rem = urem i64 %conv, 8, !dbg !1065, !sourceFile !1030, !mergedLineNum !1064
  call void @llvm.dbg.value(metadata i64 %rem, metadata !1066, metadata !DIExpression()), !dbg !1062, !sourceFile !1030, !mergedLineNum !115
  %shr = lshr i32 %call, 8, !dbg !1067, !sourceFile !1030, !mergedLineNum !1068
  %and = and i32 %shr, 1, !dbg !1069, !sourceFile !1030, !mergedLineNum !1068
  %cmp1 = icmp ne i32 %and, 0, !dbg !1070, !sourceFile !1030, !mergedLineNum !1068
  %conv2 = zext i1 %cmp1 to i32, !dbg !1070, !sourceFile !1030, !mergedLineNum !1068
  call void @llvm.dbg.value(metadata i32 %conv2, metadata !1071, metadata !DIExpression()), !dbg !1062, !sourceFile !1030, !mergedLineNum !115
  %conv3 = trunc i64 %rem to i8, !dbg !1072, !sourceFile !1030, !mergedLineNum !1073
  %arrayidx = getelementptr inbounds [4096 x i8], [4096 x i8]* %pattern_ids, i64 0, i64 %i.0, !dbg !1074, !sourceFile !1030, !mergedLineNum !1073
  store i8 %conv3, i8* %arrayidx, align 1, !dbg !1075, !sourceFile !1030, !mergedLineNum !1073
  %arrayidx4 = getelementptr inbounds [4096 x i32], [4096 x i32]* %expected_matches, i64 0, i64 %i.0, !dbg !1076, !sourceFile !1030, !mergedLineNum !1077
  store i32 %conv2, i32* %arrayidx4, align 4, !dbg !1078, !sourceFile !1030, !mergedLineNum !1077
  %tobool = icmp ne i32 %conv2, 0, !dbg !1079, !sourceFile !1030, !mergedLineNum !1080
  %0 = getelementptr inbounds [8 x %struct.RegexCase], [8 x %struct.RegexCase]* @k_cases, i64 0, i64 %rem, !dbg !1081, !sourceFile !1030, !mergedLineNum !1082
  %1 = getelementptr inbounds %struct.RegexCase, %struct.RegexCase* %0, i32 0, i32 1, !dbg !1083, !sourceFile !1030, !mergedLineNum !1084
  %2 = getelementptr inbounds %struct.RegexCase, %struct.RegexCase* %0, i32 0, i32 2, !dbg !1083, !sourceFile !1030, !mergedLineNum !1085
  %3 = load i8*, i8** %1, align 8, !dbg !1083, !sourceFile !1030, !mergedLineNum !1084
  %4 = load i8*, i8** %2, align 8, !dbg !1079, !sourceFile !1030, !mergedLineNum !1085
  %moved.sel = select i1 %tobool, i8* %3, i8* %4, !dbg !1079
  br label %cond.end

cond.end:                                         ; preds = %for.body
  %arrayidx7 = getelementptr inbounds [4096 x i8*], [4096 x i8*]* %corpus, i64 0, i64 %i.0, !dbg !1086, !sourceFile !1030, !mergedLineNum !1080
  store i8* %moved.sel, i8** %arrayidx7, align 8, !dbg !1087, !sourceFile !1030, !mergedLineNum !1080
  br label %for.inc, !dbg !1088, !sourceFile !1030, !mergedLineNum !1089

for.inc:                                          ; preds = %cond.end
  %inc = add i64 %i.0, 1, !dbg !1090, !sourceFile !1030, !mergedLineNum !1054
  call void @llvm.dbg.value(metadata i64 %inc, metadata !1050, metadata !DIExpression()), !dbg !1052, !sourceFile !1030, !mergedLineNum !115
  br label %for.cond, !dbg !1091, !llvm.loop !1092, !sourceFile !1030, !mergedLineNum !1054

for.end:                                          ; preds = %for.cond
  %call8 = call i64 @read_repeats(), !dbg !1094, !sourceFile !1030, !mergedLineNum !1095
  call void @llvm.dbg.value(metadata i64 %call8, metadata !1096, metadata !DIExpression()), !dbg !1098, !sourceFile !1030, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i64 0, metadata !1099, metadata !DIExpression()), !dbg !1098, !sourceFile !1030, !mergedLineNum !115
  store i32 608135816, i32* %seed, align 4, !dbg !1100, !sourceFile !1030, !mergedLineNum !1101
  call void @llvm.dbg.value(metadata i64 0, metadata !1102, metadata !DIExpression()), !dbg !1104, !sourceFile !1030, !mergedLineNum !115
  br label %for.cond10, !dbg !1105, !sourceFile !1030, !mergedLineNum !1106

for.cond10:                                       ; preds = %for.inc35, %for.end
  %checksum.0 = phi i64 [ 0, %for.end ], [ %add34, %for.inc35 ], !dbg !1098, !sourceFile !1030, !mergedLineNum !115
  %i9.0 = phi i64 [ 0, %for.end ], [ %inc36, %for.inc35 ], !dbg !1104, !sourceFile !1030, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i64 %i9.0, metadata !1102, metadata !DIExpression()), !dbg !1104, !sourceFile !1030, !mergedLineNum !115
  call void @llvm.dbg.value(metadata i64 %checksum.0, metadata !1099, metadata !DIExpression()), !dbg !1098, !sourceFile !1030, !mergedLineNum !115
  %cmp11 = icmp slt i64 %i9.0, %call8, !dbg !1107, !sourceFile !1030, !mergedLineNum !1106
  br i1 %cmp11, label %for.body13, label %for.end37, !dbg !1109, !sourceFile !1030, !mergedLineNum !1106

for.body13:                                       ; preds = %for.cond10
  %call15 = call i32 @next_u32(i32* %seed), !dbg !1110, !sourceFile !1030, !mergedLineNum !1112
  call void @llvm.dbg.value(metadata i32 %call15, metadata !1113, metadata !DIExpression()), !dbg !1114, !sourceFile !1030, !mergedLineNum !115
  %and16 = and i32 %call15, 4095, !dbg !1115, !sourceFile !1030, !mergedLineNum !119
  %conv17 = zext i32 %and16 to i64, !dbg !1116, !sourceFile !1030, !mergedLineNum !119
  call void @llvm.dbg.value(metadata i64 %conv17, metadata !1117, metadata !DIExpression()), !dbg !1114, !sourceFile !1030, !mergedLineNum !115
  %arrayidx19 = getelementptr inbounds [4096 x i8], [4096 x i8]* %pattern_ids, i64 0, i64 %conv17, !dbg !1118, !sourceFile !1030, !mergedLineNum !1119
  %5 = load i8, i8* %arrayidx19, align 1, !dbg !1118, !sourceFile !1030, !mergedLineNum !1119
  %conv20 = zext i8 %5 to i64, !dbg !1118, !sourceFile !1030, !mergedLineNum !1119
  call void @llvm.dbg.value(metadata i64 %conv20, metadata !1120, metadata !DIExpression()), !dbg !1114, !sourceFile !1030, !mergedLineNum !115
  call void @llvm.dbg.declare(metadata i32* %match_length, metadata !1121, metadata !DIExpression()), !dbg !1122, !sourceFile !1030, !mergedLineNum !1123
  store i32 0, i32* %match_length, align 4, !dbg !1122, !sourceFile !1030, !mergedLineNum !1123
  %arrayidx21 = getelementptr inbounds [8 x %struct.RegexCase], [8 x %struct.RegexCase]* @k_cases, i64 0, i64 %conv20, !dbg !1124, !sourceFile !1030, !mergedLineNum !1125
  %pattern = getelementptr inbounds %struct.RegexCase, %struct.RegexCase* %arrayidx21, i32 0, i32 0, !dbg !1126, !sourceFile !1030, !mergedLineNum !1125
  %6 = load i8*, i8** %pattern, align 8, !dbg !1126, !sourceFile !1030, !mergedLineNum !1125
  %call22 = call %struct.regex_t* @re_compile(i8* %6), !dbg !1127, !sourceFile !1030, !mergedLineNum !1125
  call void @llvm.dbg.value(metadata %struct.regex_t* %call22, metadata !1128, metadata !DIExpression()), !dbg !1114, !sourceFile !1030, !mergedLineNum !115
  %arrayidx23 = getelementptr inbounds [4096 x i8*], [4096 x i8*]* %corpus, i64 0, i64 %conv17, !dbg !1132, !sourceFile !1030, !mergedLineNum !1133
  %7 = load i8*, i8** %arrayidx23, align 8, !dbg !1132, !sourceFile !1030, !mergedLineNum !1133
  %call24 = call i32 @re_matchp(%struct.regex_t* %call22, i8* %7, i32* %match_length), !dbg !1134, !sourceFile !1030, !mergedLineNum !1133
  call void @llvm.dbg.value(metadata i32 %call24, metadata !1135, metadata !DIExpression()), !dbg !1114, !sourceFile !1030, !mergedLineNum !115
  %cmp25 = icmp sge i32 %call24, 0, !dbg !1136, !sourceFile !1030, !mergedLineNum !395
  %conv26 = zext i1 %cmp25 to i32, !dbg !1136, !sourceFile !1030, !mergedLineNum !395
  call void @llvm.dbg.value(metadata i32 %conv26, metadata !1137, metadata !DIExpression()), !dbg !1114, !sourceFile !1030, !mergedLineNum !115
  %arrayidx27 = getelementptr inbounds [4096 x i32], [4096 x i32]* %expected_matches, i64 0, i64 %conv17, !dbg !1138, !sourceFile !1030, !mergedLineNum !1139
  %8 = load i32, i32* %arrayidx27, align 4, !dbg !1138, !sourceFile !1030, !mergedLineNum !1139
  %cmp28 = icmp eq i32 %conv26, %8, !dbg !1140, !sourceFile !1030, !mergedLineNum !1139
  %conv29 = zext i1 %cmp28 to i32, !dbg !1140, !sourceFile !1030, !mergedLineNum !1139
  %conv30 = sext i32 %conv29 to i64, !dbg !1141, !sourceFile !1030, !mergedLineNum !1139
  %add = add i64 %checksum.0, %conv30, !dbg !1142, !sourceFile !1030, !mergedLineNum !1139
  call void @llvm.dbg.value(metadata i64 %add, metadata !1099, metadata !DIExpression()), !dbg !1098, !sourceFile !1030, !mergedLineNum !115
  %9 = load i32, i32* %match_length, align 4, !dbg !1143, !sourceFile !1030, !mergedLineNum !403
  %add31 = add nsw i32 %9, 1, !dbg !1144, !sourceFile !1030, !mergedLineNum !403
  %conv32 = sext i32 %add31 to i64, !dbg !1145, !sourceFile !1030, !mergedLineNum !403
  %add33 = add i64 %conv20, 3, !dbg !1146, !sourceFile !1030, !mergedLineNum !403
  %mul = mul i64 %conv32, %add33, !dbg !1147, !sourceFile !1030, !mergedLineNum !403
  %add34 = add i64 %add, %mul, !dbg !1148, !sourceFile !1030, !mergedLineNum !403
  call void @llvm.dbg.value(metadata i64 %add34, metadata !1099, metadata !DIExpression()), !dbg !1098, !sourceFile !1030, !mergedLineNum !115
  br label %for.inc35, !dbg !1149, !sourceFile !1030, !mergedLineNum !1150

for.inc35:                                        ; preds = %for.body13
  %inc36 = add nsw i64 %i9.0, 1, !dbg !1151, !sourceFile !1030, !mergedLineNum !1106
  call void @llvm.dbg.value(metadata i64 %inc36, metadata !1102, metadata !DIExpression()), !dbg !1104, !sourceFile !1030, !mergedLineNum !115
  br label %for.cond10, !dbg !1152, !llvm.loop !1153, !sourceFile !1030, !mergedLineNum !1106

for.end37:                                        ; preds = %for.cond10
  %call38 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.23, i64 0, i64 0), i64 %checksum.0), !dbg !1155, !sourceFile !1030, !mergedLineNum !1156
  ret i32 0, !dbg !1157, !sourceFile !1030, !mergedLineNum !1158
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @next_u32(i32* %state) #0 !dbg !1159 {
entry:
  call void @llvm.dbg.value(metadata i32* %state, metadata !1163, metadata !DIExpression()), !dbg !1164, !sourceFile !1030, !mergedLineNum !115
  %0 = load i32, i32* %state, align 4, !dbg !1165, !sourceFile !1030, !mergedLineNum !1166
  call void @llvm.dbg.value(metadata i32 %0, metadata !1167, metadata !DIExpression()), !dbg !1164, !sourceFile !1030, !mergedLineNum !115
  %shl = shl i32 %0, 13, !dbg !1168, !sourceFile !1030, !mergedLineNum !1169
  %xor = xor i32 %0, %shl, !dbg !1170, !sourceFile !1030, !mergedLineNum !1169
  call void @llvm.dbg.value(metadata i32 %xor, metadata !1167, metadata !DIExpression()), !dbg !1164, !sourceFile !1030, !mergedLineNum !115
  %shr = lshr i32 %xor, 17, !dbg !1171, !sourceFile !1030, !mergedLineNum !1172
  %xor1 = xor i32 %xor, %shr, !dbg !1173, !sourceFile !1030, !mergedLineNum !1172
  call void @llvm.dbg.value(metadata i32 %xor1, metadata !1167, metadata !DIExpression()), !dbg !1164, !sourceFile !1030, !mergedLineNum !115
  %shl2 = shl i32 %xor1, 5, !dbg !1174, !sourceFile !1030, !mergedLineNum !1175
  %xor3 = xor i32 %xor1, %shl2, !dbg !1176, !sourceFile !1030, !mergedLineNum !1175
  call void @llvm.dbg.value(metadata i32 %xor3, metadata !1167, metadata !DIExpression()), !dbg !1164, !sourceFile !1030, !mergedLineNum !115
  store i32 %xor3, i32* %state, align 4, !dbg !1177, !sourceFile !1030, !mergedLineNum !1178
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 %xor3, !dbg !1179, !sourceFile !1030, !mergedLineNum !1180
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @read_repeats() #0 !dbg !1181 {
entry:
  %end = alloca i8*, align 8, !sourceFile !1030, !mergedLineNum !279
  %call = call i8* @getenv(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @.str.25, i64 0, i64 0)) #7, !dbg !1184, !sourceFile !1030, !mergedLineNum !1185
  call void @llvm.dbg.value(metadata i8* %call, metadata !1186, metadata !DIExpression()), !dbg !1187, !sourceFile !1030, !mergedLineNum !115
  %cmp = icmp eq i8* %call, null, !dbg !1188, !sourceFile !1030, !mergedLineNum !1190
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !1191, !sourceFile !1030, !mergedLineNum !1190

lor.lhs.false:                                    ; preds = %entry
  %arrayidx = getelementptr inbounds i8, i8* %call, i64 0, !dbg !1192, !sourceFile !1030, !mergedLineNum !1190
  %0 = load i8, i8* %arrayidx, align 1, !dbg !1192, !sourceFile !1030, !mergedLineNum !1190
  %conv = sext i8 %0 to i32, !dbg !1192, !sourceFile !1030, !mergedLineNum !1190
  %cmp1 = icmp eq i32 %conv, 0, !dbg !1193, !sourceFile !1030, !mergedLineNum !1190
  br i1 %cmp1, label %if.then, label %if.end, !dbg !1194, !sourceFile !1030, !mergedLineNum !1190

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return, !dbg !1195, !sourceFile !1030, !mergedLineNum !1197

if.end:                                           ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i8** %end, metadata !1198, metadata !DIExpression()), !dbg !1200, !sourceFile !1030, !mergedLineNum !1201
  store i8* null, i8** %end, align 8, !dbg !1200, !sourceFile !1030, !mergedLineNum !1201
  %call3 = call i64 @strtol(i8* %call, i8** %end, i32 10) #7, !dbg !1202, !sourceFile !1030, !mergedLineNum !1203
  call void @llvm.dbg.value(metadata i64 %call3, metadata !1204, metadata !DIExpression()), !dbg !1187, !sourceFile !1030, !mergedLineNum !115
  %1 = load i8*, i8** %end, align 8, !dbg !1205, !sourceFile !1030, !mergedLineNum !1207
  %cmp4 = icmp eq i8* %1, %call, !dbg !1208, !sourceFile !1030, !mergedLineNum !1207
  br i1 %cmp4, label %if.then9, label %lor.lhs.false6, !dbg !1209, !sourceFile !1030, !mergedLineNum !1207

lor.lhs.false6:                                   ; preds = %if.end
  %cmp7 = icmp sle i64 %call3, 0, !dbg !1210, !sourceFile !1030, !mergedLineNum !1207
  br i1 %cmp7, label %if.then9, label %if.end10, !dbg !1211, !sourceFile !1030, !mergedLineNum !1207

if.then9:                                         ; preds = %lor.lhs.false6, %if.end
  br label %return, !dbg !1212, !sourceFile !1030, !mergedLineNum !1214

if.end10:                                         ; preds = %lor.lhs.false6
  br label %return, !dbg !1215, !sourceFile !1030, !mergedLineNum !1216

return:                                           ; preds = %if.end10, %if.then9, %if.then
  %retval.0 = phi i64 [ 2000000, %if.then ], [ 2000000, %if.then9 ], [ %call3, %if.end10 ], !dbg !1187, !sourceFile !1030, !mergedLineNum !115
  ret i64 %retval.0, !dbg !1217, !sourceFile !1030, !mergedLineNum !1218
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
!133 = !DILocation(line: 122, column: 34, scope: !2)
!134 = !{!"-2,122"}
!135 = !DILocation(line: 122, column: 37, scope: !2)
!136 = !DILocation(line: 124, column: 9, scope: !137)
!137 = distinct !DILexicalBlock(scope: !2, file: !3, line: 123, column: 3)
!138 = !{!"124"}
!139 = !DILocalVariable(name: "c", scope: !2, file: !3, line: 118, type: !21)
!140 = !DILocation(line: 126, column: 13, scope: !137)
!141 = !{!"126"}
!142 = !DILocation(line: 126, column: 5, scope: !137)
!143 = !DILocation(line: 129, column: 22, scope: !144)
!144 = distinct !DILexicalBlock(scope: !145, file: !3, line: 129, column: 17)
!145 = distinct !DILexicalBlock(scope: !137, file: !3, line: 127, column: 5)
!146 = !{!"129"}
!147 = !DILocation(line: 129, column: 37, scope: !144)
!148 = !DILocation(line: 129, column: 42, scope: !144)
!149 = !DILocation(line: 129, column: 63, scope: !145)
!150 = !DILocation(line: 130, column: 22, scope: !151)
!151 = distinct !DILexicalBlock(scope: !145, file: !3, line: 130, column: 17)
!152 = !{!"130"}
!153 = !DILocation(line: 130, column: 37, scope: !151)
!154 = !DILocation(line: 130, column: 42, scope: !151)
!155 = !DILocation(line: 130, column: 63, scope: !145)
!156 = !DILocation(line: 131, column: 22, scope: !157)
!157 = distinct !DILexicalBlock(scope: !145, file: !3, line: 131, column: 17)
!158 = !{!"131"}
!159 = !DILocation(line: 131, column: 37, scope: !157)
!160 = !DILocation(line: 131, column: 42, scope: !157)
!161 = !DILocation(line: 131, column: 63, scope: !145)
!162 = !DILocation(line: 132, column: 22, scope: !163)
!163 = distinct !DILexicalBlock(scope: !145, file: !3, line: 132, column: 17)
!164 = !{!"132"}
!165 = !DILocation(line: 132, column: 37, scope: !163)
!166 = !DILocation(line: 132, column: 42, scope: !163)
!167 = !DILocation(line: 132, column: 63, scope: !145)
!168 = !DILocation(line: 133, column: 22, scope: !169)
!169 = distinct !DILexicalBlock(scope: !145, file: !3, line: 133, column: 17)
!170 = !{!"133"}
!171 = !DILocation(line: 133, column: 37, scope: !169)
!172 = !DILocation(line: 133, column: 42, scope: !169)
!173 = !DILocation(line: 133, column: 63, scope: !145)
!174 = !DILocation(line: 134, column: 22, scope: !175)
!175 = distinct !DILexicalBlock(scope: !145, file: !3, line: 134, column: 17)
!176 = !{!"134"}
!177 = !DILocation(line: 134, column: 37, scope: !175)
!178 = !DILocation(line: 134, column: 42, scope: !175)
!179 = !DILocation(line: 134, column: 63, scope: !145)
!180 = !DILocation(line: 140, column: 22, scope: !181)
!181 = distinct !DILexicalBlock(scope: !182, file: !3, line: 140, column: 13)
!182 = distinct !DILexicalBlock(scope: !145, file: !3, line: 139, column: 7)
!183 = !{!"140"}
!184 = !DILocation(line: 140, column: 13, scope: !181)
!185 = !DILocation(line: 140, column: 26, scope: !181)
!186 = !DILocation(line: 140, column: 13, scope: !182)
!187 = !DILocation(line: 143, column: 13, scope: !188)
!188 = distinct !DILexicalBlock(scope: !181, file: !3, line: 141, column: 9)
!189 = !{!"143"}
!190 = !DILocation(line: 145, column: 19, scope: !188)
!191 = !{!"145"}
!192 = !DILocation(line: 145, column: 11, scope: !188)
!193 = !DILocation(line: 148, column: 28, scope: !194)
!194 = distinct !DILexicalBlock(scope: !195, file: !3, line: 148, column: 23)
!195 = distinct !DILexicalBlock(scope: !188, file: !3, line: 146, column: 11)
!196 = !{!"148"}
!197 = !DILocation(line: 148, column: 43, scope: !194)
!198 = !DILocation(line: 148, column: 48, scope: !194)
!199 = !DILocation(line: 148, column: 70, scope: !195)
!200 = !DILocation(line: 149, column: 28, scope: !201)
!201 = distinct !DILexicalBlock(scope: !195, file: !3, line: 149, column: 23)
!202 = !{!"149"}
!203 = !DILocation(line: 149, column: 43, scope: !201)
!204 = !DILocation(line: 149, column: 48, scope: !201)
!205 = !DILocation(line: 149, column: 70, scope: !195)
!206 = !DILocation(line: 150, column: 28, scope: !207)
!207 = distinct !DILexicalBlock(scope: !195, file: !3, line: 150, column: 23)
!208 = !{!"150"}
!209 = !DILocation(line: 150, column: 43, scope: !207)
!210 = !DILocation(line: 150, column: 48, scope: !207)
!211 = !DILocation(line: 150, column: 70, scope: !195)
!212 = !DILocation(line: 151, column: 28, scope: !213)
!213 = distinct !DILexicalBlock(scope: !195, file: !3, line: 151, column: 23)
!214 = !{!"151"}
!215 = !DILocation(line: 151, column: 43, scope: !213)
!216 = !DILocation(line: 151, column: 48, scope: !213)
!217 = !DILocation(line: 151, column: 70, scope: !195)
!218 = !DILocation(line: 152, column: 28, scope: !219)
!219 = distinct !DILexicalBlock(scope: !195, file: !3, line: 152, column: 23)
!220 = !{!"152"}
!221 = !DILocation(line: 152, column: 43, scope: !219)
!222 = !DILocation(line: 152, column: 48, scope: !219)
!223 = !DILocation(line: 152, column: 70, scope: !195)
!224 = !DILocation(line: 153, column: 28, scope: !225)
!225 = distinct !DILexicalBlock(scope: !195, file: !3, line: 153, column: 23)
!226 = !{!"153"}
!227 = !DILocation(line: 153, column: 43, scope: !225)
!228 = !DILocation(line: 153, column: 48, scope: !225)
!229 = !DILocation(line: 153, column: 70, scope: !195)
!230 = !DILocation(line: 158, column: 15, scope: !231)
!231 = distinct !DILexicalBlock(scope: !195, file: !3, line: 157, column: 13)
!232 = !{!"158"}
!233 = !DILocation(line: 158, column: 30, scope: !231)
!234 = !DILocation(line: 158, column: 35, scope: !231)
!235 = !DILocation(line: 159, column: 37, scope: !231)
!236 = !{!"159"}
!237 = !DILocation(line: 159, column: 15, scope: !231)
!238 = !DILocation(line: 159, column: 30, scope: !231)
!239 = !DILocation(line: 159, column: 32, scope: !231)
!240 = !DILocation(line: 159, column: 35, scope: !231)
!241 = !DILocation(line: 160, column: 15, scope: !195)
!242 = !{!"160"}
!243 = !DILocation(line: 162, column: 9, scope: !188)
!244 = !{!"162"}
!245 = !DILocation(line: 171, column: 9, scope: !145)
!246 = !{!"171"}
!247 = !DILocalVariable(name: "buf_begin", scope: !248, file: !3, line: 177, type: !60)
!248 = distinct !DILexicalBlock(scope: !145, file: !3, line: 175, column: 7)
!249 = !DILocation(line: 0, scope: !248)
!250 = !DILocation(line: 180, column: 22, scope: !251)
!251 = distinct !DILexicalBlock(scope: !248, file: !3, line: 180, column: 13)
!252 = !{!"180"}
!253 = !DILocation(line: 180, column: 13, scope: !251)
!254 = !DILocation(line: 180, column: 26, scope: !251)
!255 = !DILocation(line: 180, column: 13, scope: !248)
!256 = !DILocation(line: 182, column: 11, scope: !257)
!257 = distinct !DILexicalBlock(scope: !251, file: !3, line: 181, column: 9)
!258 = !{!"182"}
!259 = !DILocation(line: 182, column: 26, scope: !257)
!260 = !DILocation(line: 182, column: 31, scope: !257)
!261 = !DILocation(line: 183, column: 13, scope: !257)
!262 = !{!"183"}
!263 = !DILocation(line: 184, column: 24, scope: !264)
!264 = distinct !DILexicalBlock(scope: !257, file: !3, line: 184, column: 15)
!265 = !{!"184"}
!266 = !DILocation(line: 184, column: 15, scope: !264)
!267 = !DILocation(line: 184, column: 28, scope: !264)
!268 = !DILocation(line: 184, column: 15, scope: !257)
!269 = !DILocation(line: 186, column: 13, scope: !270)
!270 = distinct !DILexicalBlock(scope: !264, file: !3, line: 185, column: 11)
!271 = !{!"186"}
!272 = !DILocation(line: 188, column: 9, scope: !257)
!273 = !{!"188"}
!274 = !DILocation(line: 191, column: 11, scope: !275)
!275 = distinct !DILexicalBlock(scope: !251, file: !3, line: 190, column: 9)
!276 = !{!"191"}
!277 = !DILocation(line: 191, column: 26, scope: !275)
!278 = !DILocation(line: 191, column: 31, scope: !275)
!279 = !{!"-1"}
!280 = !DILocation(line: 195, column: 9, scope: !248)
!281 = !{!"195"}
!282 = !DILocation(line: 195, column: 29, scope: !248)
!283 = !DILocation(line: 195, column: 21, scope: !248)
!284 = !DILocation(line: 195, column: 34, scope: !248)
!285 = !DILocation(line: 196, column: 21, scope: !248)
!286 = !{!"-2,196"}
!287 = !DILocation(line: 196, column: 34, scope: !248)
!288 = !DILocation(line: 198, column: 15, scope: !289)
!289 = distinct !DILexicalBlock(scope: !290, file: !3, line: 198, column: 15)
!290 = distinct !DILexicalBlock(scope: !248, file: !3, line: 197, column: 9)
!291 = !{!"198"}
!292 = !DILocation(line: 198, column: 26, scope: !289)
!293 = !DILocation(line: 198, column: 15, scope: !290)
!294 = !DILocation(line: 200, column: 28, scope: !295)
!295 = distinct !DILexicalBlock(scope: !296, file: !3, line: 200, column: 17)
!296 = distinct !DILexicalBlock(scope: !289, file: !3, line: 199, column: 11)
!297 = !{!"200"}
!298 = !DILocation(line: 200, column: 17, scope: !296)
!299 = !DILocation(line: 203, column: 15, scope: !300)
!300 = distinct !DILexicalBlock(scope: !295, file: !3, line: 201, column: 13)
!301 = !{!"203"}
!302 = !DILocation(line: 205, column: 26, scope: !303)
!303 = distinct !DILexicalBlock(scope: !296, file: !3, line: 205, column: 17)
!304 = !{!"205"}
!305 = !DILocation(line: 205, column: 17, scope: !303)
!306 = !DILocation(line: 205, column: 30, scope: !303)
!307 = !DILocation(line: 205, column: 17, scope: !296)
!308 = !DILocation(line: 207, column: 15, scope: !309)
!309 = distinct !DILexicalBlock(scope: !303, file: !3, line: 206, column: 13)
!310 = !{!"207"}
!311 = !DILocation(line: 209, column: 46, scope: !296)
!312 = !{!"209"}
!313 = !DILocation(line: 209, column: 37, scope: !296)
!314 = !DILocation(line: 209, column: 31, scope: !296)
!315 = !DILocation(line: 209, column: 13, scope: !296)
!316 = !DILocation(line: 209, column: 35, scope: !296)
!317 = !DILocation(line: 210, column: 11, scope: !296)
!318 = !{!"210"}
!319 = !DILocation(line: 211, column: 31, scope: !320)
!320 = distinct !DILexicalBlock(scope: !289, file: !3, line: 211, column: 20)
!321 = !{!"211"}
!322 = !DILocation(line: 211, column: 20, scope: !289)
!323 = !DILocation(line: 214, column: 15, scope: !324)
!324 = distinct !DILexicalBlock(scope: !320, file: !3, line: 212, column: 11)
!325 = !{!"214"}
!326 = !DILocation(line: 216, column: 35, scope: !290)
!327 = !{!"216"}
!328 = !DILocation(line: 216, column: 29, scope: !290)
!329 = !DILocation(line: 216, column: 11, scope: !290)
!330 = !DILocation(line: 216, column: 33, scope: !290)
!331 = distinct !{!331, !280, !332, !333}
!332 = !DILocation(line: 217, column: 9, scope: !248)
!333 = !{!"llvm.loop.mustprogress"}
!334 = !DILocation(line: 218, column: 24, scope: !335)
!335 = distinct !DILexicalBlock(scope: !248, file: !3, line: 218, column: 13)
!336 = !{!"218"}
!337 = !DILocation(line: 218, column: 13, scope: !248)
!338 = !DILocation(line: 222, column: 13, scope: !339)
!339 = distinct !DILexicalBlock(scope: !335, file: !3, line: 219, column: 9)
!340 = !{!"222"}
!341 = !DILocation(line: 225, column: 27, scope: !248)
!342 = !{!"225"}
!343 = !DILocation(line: 225, column: 9, scope: !248)
!344 = !DILocation(line: 225, column: 31, scope: !248)
!345 = !DILocation(line: 226, column: 33, scope: !248)
!346 = !{!"226"}
!347 = !DILocation(line: 226, column: 9, scope: !248)
!348 = !DILocation(line: 226, column: 24, scope: !248)
!349 = !DILocation(line: 226, column: 26, scope: !248)
!350 = !DILocation(line: 226, column: 30, scope: !248)
!351 = !DILocation(line: 227, column: 9, scope: !145)
!352 = !{!"227"}
!353 = !DILocation(line: 232, column: 9, scope: !354)
!354 = distinct !DILexicalBlock(scope: !145, file: !3, line: 231, column: 7)
!355 = !{!"232"}
!356 = !DILocation(line: 232, column: 24, scope: !354)
!357 = !DILocation(line: 232, column: 29, scope: !354)
!358 = !DILocation(line: 233, column: 9, scope: !354)
!359 = !{!"233"}
!360 = !DILocation(line: 233, column: 24, scope: !354)
!361 = !DILocation(line: 233, column: 26, scope: !354)
!362 = !DILocation(line: 233, column: 29, scope: !354)
!363 = !DILocation(line: 234, column: 9, scope: !145)
!364 = !{!"234"}
!365 = !DILocation(line: 237, column: 9, scope: !366)
!366 = distinct !DILexicalBlock(scope: !137, file: !3, line: 237, column: 9)
!367 = !{!"237"}
!368 = !DILocation(line: 237, column: 20, scope: !366)
!369 = !DILocation(line: 237, column: 9, scope: !137)
!370 = !DILocation(line: 239, column: 7, scope: !371)
!371 = distinct !DILexicalBlock(scope: !366, file: !3, line: 238, column: 5)
!372 = !{!"239"}
!373 = !DILocation(line: 242, column: 7, scope: !137)
!374 = !{!"242"}
!375 = !DILocation(line: 243, column: 7, scope: !137)
!376 = !{!"243"}
!377 = distinct !{!377, !127, !378, !333}
!378 = !DILocation(line: 244, column: 3, scope: !2)
!379 = !DILocation(line: 246, column: 3, scope: !2)
!380 = !{!"246"}
!381 = !DILocation(line: 246, column: 18, scope: !2)
!382 = !DILocation(line: 246, column: 23, scope: !2)
!383 = !DILocation(line: 248, column: 3, scope: !2)
!384 = !{!"248"}
!385 = !DILocation(line: 249, column: 1, scope: !2)
!386 = !{!"249"}
!387 = distinct !DISubprogram(name: "re_matchp", scope: !3, file: !3, line: 78, type: !388, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !22, retainedNodes: !68)
!388 = !DISubroutineType(types: !389)
!389 = !{!60, !6, !19, !111}
!390 = !DILocalVariable(name: "pattern", arg: 1, scope: !387, file: !3, line: 78, type: !6)
!391 = !DILocation(line: 0, scope: !387)
!392 = !DILocalVariable(name: "text", arg: 2, scope: !387, file: !3, line: 78, type: !19)
!393 = !DILocalVariable(name: "matchlength", arg: 3, scope: !387, file: !3, line: 78, type: !111)
!394 = !DILocation(line: 80, column: 16, scope: !387)
!395 = !{!"80"}
!396 = !DILocation(line: 81, column: 15, scope: !397)
!397 = distinct !DILexicalBlock(scope: !387, file: !3, line: 81, column: 7)
!398 = !{!"81"}
!399 = !DILocation(line: 81, column: 7, scope: !387)
!400 = !DILocation(line: 83, column: 9, scope: !401)
!401 = distinct !DILexicalBlock(scope: !402, file: !3, line: 83, column: 9)
!402 = distinct !DILexicalBlock(scope: !397, file: !3, line: 82, column: 3)
!403 = !{!"83"}
!404 = !DILocation(line: 83, column: 20, scope: !401)
!405 = !DILocation(line: 83, column: 25, scope: !401)
!406 = !DILocation(line: 83, column: 9, scope: !402)
!407 = !DILocation(line: 85, column: 30, scope: !408)
!408 = distinct !DILexicalBlock(scope: !401, file: !3, line: 84, column: 5)
!409 = !{!"85"}
!410 = !DILocation(line: 85, column: 16, scope: !408)
!411 = !DILocation(line: 85, column: 15, scope: !408)
!412 = !DILocation(line: 85, column: 7, scope: !408)
!413 = !DILocalVariable(name: "idx", scope: !414, file: !3, line: 89, type: !60)
!414 = distinct !DILexicalBlock(scope: !401, file: !3, line: 88, column: 5)
!415 = !DILocation(line: 0, scope: !414)
!416 = !DILocation(line: 91, column: 7, scope: !414)
!417 = !{!"91"}
!418 = !DILocation(line: 93, column: 13, scope: !419)
!419 = distinct !DILexicalBlock(scope: !414, file: !3, line: 92, column: 7)
!420 = !{!"93"}
!421 = !DILocation(line: 95, column: 13, scope: !422)
!422 = distinct !DILexicalBlock(scope: !419, file: !3, line: 95, column: 13)
!423 = !{!"95"}
!424 = !DILocation(line: 97, column: 15, scope: !425)
!425 = distinct !DILexicalBlock(scope: !426, file: !3, line: 97, column: 15)
!426 = distinct !DILexicalBlock(scope: !422, file: !3, line: 96, column: 9)
!427 = !{!"-2,97"}
!428 = !DILocation(line: 97, column: 23, scope: !425)
!429 = !DILocation(line: 97, column: 15, scope: !426)
!430 = !DILocation(line: 103, column: 19, scope: !414)
!431 = !{!"103"}
!432 = !DILocation(line: 103, column: 14, scope: !414)
!433 = !DILocation(line: 103, column: 22, scope: !414)
!434 = !DILocation(line: 102, column: 7, scope: !419)
!435 = distinct !{!435, !416, !436, !333}
!436 = !DILocation(line: 103, column: 29, scope: !414)
!437 = !{!"102"}
!438 = !DILocation(line: 105, column: 3, scope: !402)
!439 = !{!"105"}
!440 = !DILocation(line: 106, column: 3, scope: !387)
!441 = !{!"106"}
!442 = !DILocation(line: 107, column: 1, scope: !387)
!443 = !{!"107"}
!444 = distinct !DISubprogram(name: "matchpattern", scope: !3, file: !3, line: 493, type: !445, scopeLine: 494, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!445 = !DISubroutineType(types: !446)
!446 = !{!60, !447, !19, !111}
!447 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!448 = !DILocalVariable(name: "pattern", arg: 1, scope: !444, file: !3, line: 493, type: !447)
!449 = !DILocation(line: 0, scope: !444)
!450 = !DILocalVariable(name: "text", arg: 2, scope: !444, file: !3, line: 493, type: !19)
!451 = !DILocalVariable(name: "matchlength", arg: 3, scope: !444, file: !3, line: 493, type: !111)
!452 = !DILocation(line: 495, column: 13, scope: !444)
!453 = !{!"495"}
!454 = !DILocalVariable(name: "pre", scope: !444, file: !3, line: 495, type: !60)
!455 = !DILocation(line: 496, column: 3, scope: !444)
!456 = !{!"496"}
!457 = !DILocation(line: 498, column: 10, scope: !458)
!458 = distinct !DILexicalBlock(scope: !459, file: !3, line: 498, column: 9)
!459 = distinct !DILexicalBlock(scope: !444, file: !3, line: 497, column: 3)
!460 = !{!"498"}
!461 = !DILocation(line: 498, column: 21, scope: !458)
!462 = !DILocation(line: 498, column: 26, scope: !458)
!463 = !DILocation(line: 498, column: 37, scope: !458)
!464 = !DILocation(line: 498, column: 41, scope: !458)
!465 = !DILocation(line: 498, column: 52, scope: !458)
!466 = !DILocation(line: 498, column: 57, scope: !458)
!467 = !DILocation(line: 498, column: 9, scope: !459)
!468 = !DILocation(line: 500, column: 28, scope: !469)
!469 = distinct !DILexicalBlock(scope: !458, file: !3, line: 499, column: 5)
!470 = !{!"500"}
!471 = !DILocation(line: 500, column: 41, scope: !469)
!472 = !DILocation(line: 500, column: 14, scope: !469)
!473 = !DILocation(line: 500, column: 7, scope: !469)
!474 = !DILocation(line: 502, column: 14, scope: !475)
!475 = distinct !DILexicalBlock(scope: !458, file: !3, line: 502, column: 14)
!476 = !{!"502"}
!477 = !DILocation(line: 502, column: 25, scope: !475)
!478 = !DILocation(line: 502, column: 30, scope: !475)
!479 = !DILocation(line: 502, column: 14, scope: !458)
!480 = !DILocation(line: 504, column: 24, scope: !481)
!481 = distinct !DILexicalBlock(scope: !475, file: !3, line: 503, column: 5)
!482 = !{!"504"}
!483 = !DILocation(line: 504, column: 37, scope: !481)
!484 = !DILocation(line: 504, column: 14, scope: !481)
!485 = !DILocation(line: 504, column: 7, scope: !481)
!486 = !DILocation(line: 506, column: 14, scope: !487)
!487 = distinct !DILexicalBlock(scope: !475, file: !3, line: 506, column: 14)
!488 = !{!"506"}
!489 = !DILocation(line: 506, column: 25, scope: !487)
!490 = !DILocation(line: 506, column: 30, scope: !487)
!491 = !DILocation(line: 506, column: 14, scope: !475)
!492 = !DILocation(line: 508, column: 24, scope: !493)
!493 = distinct !DILexicalBlock(scope: !487, file: !3, line: 507, column: 5)
!494 = !{!"508"}
!495 = !DILocation(line: 508, column: 37, scope: !493)
!496 = !DILocation(line: 508, column: 14, scope: !493)
!497 = !DILocation(line: 508, column: 7, scope: !493)
!498 = !DILocation(line: 510, column: 15, scope: !499)
!499 = distinct !DILexicalBlock(scope: !487, file: !3, line: 510, column: 14)
!500 = !{!"510"}
!501 = !DILocation(line: 510, column: 26, scope: !499)
!502 = !DILocation(line: 510, column: 31, scope: !499)
!503 = !DILocation(line: 510, column: 39, scope: !499)
!504 = !DILocation(line: 510, column: 42, scope: !499)
!505 = !DILocation(line: 510, column: 53, scope: !499)
!506 = !DILocation(line: 510, column: 58, scope: !499)
!507 = !DILocation(line: 510, column: 14, scope: !487)
!508 = !DILocation(line: 512, column: 15, scope: !509)
!509 = distinct !DILexicalBlock(scope: !499, file: !3, line: 511, column: 5)
!510 = !{!"512"}
!511 = !DILocation(line: 512, column: 23, scope: !509)
!512 = !DILocation(line: 512, column: 7, scope: !509)
!513 = !DILocation(line: 520, column: 17, scope: !459)
!514 = !{!"520"}
!515 = !DILocation(line: 521, column: 3, scope: !459)
!516 = !{!"521"}
!517 = !DILocation(line: 522, column: 11, scope: !444)
!518 = !{!"522"}
!519 = !DILocation(line: 522, column: 19, scope: !444)
!520 = !DILocation(line: 522, column: 28, scope: !444)
!521 = !DILocation(line: 522, column: 48, scope: !444)
!522 = !DILocation(line: 522, column: 57, scope: !444)
!523 = !DILocation(line: 522, column: 52, scope: !444)
!524 = !DILocation(line: 522, column: 31, scope: !444)
!525 = distinct !{!525, !455, !526, !333}
!526 = !DILocation(line: 522, column: 60, scope: !444)
!527 = !DILocation(line: 524, column: 16, scope: !444)
!528 = !{!"524"}
!529 = !DILocation(line: 525, column: 3, scope: !444)
!530 = !{!"525"}
!531 = !DILocation(line: 526, column: 1, scope: !444)
!532 = !{!"526"}
!533 = distinct !DISubprogram(name: "matchquestion", scope: !3, file: !3, line: 438, type: !534, scopeLine: 439, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!534 = !DISubroutineType(types: !535)
!535 = !{!60, !70, !447, !19, !111}
!536 = !DILocalVariable(name: "p", arg: 1, scope: !533, file: !3, line: 438, type: !70)
!537 = !DILocation(line: 438, column: 34, scope: !533)
!538 = !{!"438"}
!539 = !DILocalVariable(name: "pattern", arg: 2, scope: !533, file: !3, line: 438, type: !447)
!540 = !DILocation(line: 0, scope: !533)
!541 = !DILocalVariable(name: "text", arg: 3, scope: !533, file: !3, line: 438, type: !19)
!542 = !DILocalVariable(name: "matchlength", arg: 4, scope: !533, file: !3, line: 438, type: !111)
!543 = !DILocation(line: 440, column: 9, scope: !544)
!544 = distinct !DILexicalBlock(scope: !533, file: !3, line: 440, column: 7)
!545 = !{!"440"}
!546 = !DILocation(line: 440, column: 7, scope: !544)
!547 = !DILocation(line: 440, column: 14, scope: !544)
!548 = !DILocation(line: 440, column: 7, scope: !533)
!549 = !DILocation(line: 441, column: 5, scope: !544)
!550 = !{!"441"}
!551 = !DILocation(line: 442, column: 7, scope: !552)
!552 = distinct !DILexicalBlock(scope: !533, file: !3, line: 442, column: 7)
!553 = !{!"442"}
!554 = !DILocation(line: 442, column: 7, scope: !533)
!555 = !DILocation(line: 443, column: 7, scope: !552)
!556 = !{!"443"}
!557 = !DILocation(line: 444, column: 7, scope: !558)
!558 = distinct !DILexicalBlock(scope: !533, file: !3, line: 444, column: 7)
!559 = !{!"444"}
!560 = !DILocation(line: 444, column: 13, scope: !558)
!561 = !DILocation(line: 444, column: 33, scope: !558)
!562 = !DILocation(line: 444, column: 28, scope: !558)
!563 = !DILocation(line: 444, column: 16, scope: !558)
!564 = !DILocation(line: 444, column: 7, scope: !533)
!565 = !DILocation(line: 446, column: 9, scope: !566)
!566 = distinct !DILexicalBlock(scope: !567, file: !3, line: 446, column: 9)
!567 = distinct !DILexicalBlock(scope: !558, file: !3, line: 445, column: 3)
!568 = !{!"446"}
!569 = !DILocation(line: 448, column: 21, scope: !570)
!570 = distinct !DILexicalBlock(scope: !566, file: !3, line: 447, column: 5)
!571 = !{!"-2,448"}
!572 = !DILocation(line: 452, column: 3, scope: !533)
!573 = !{!"452"}
!574 = !DILocation(line: 453, column: 1, scope: !533)
!575 = !{!"453"}
!576 = distinct !DISubprogram(name: "matchstar", scope: !3, file: !3, line: 400, type: !534, scopeLine: 401, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!577 = !DILocalVariable(name: "p", arg: 1, scope: !576, file: !3, line: 400, type: !70)
!578 = !DILocation(line: 400, column: 30, scope: !576)
!579 = !{!"400"}
!580 = !DILocalVariable(name: "pattern", arg: 2, scope: !576, file: !3, line: 400, type: !447)
!581 = !DILocation(line: 0, scope: !576)
!582 = !DILocalVariable(name: "text", arg: 3, scope: !576, file: !3, line: 400, type: !19)
!583 = !DILocalVariable(name: "matchlength", arg: 4, scope: !576, file: !3, line: 400, type: !111)
!584 = !DILocation(line: 402, column: 16, scope: !576)
!585 = !{!"402"}
!586 = !DILocalVariable(name: "prelen", scope: !576, file: !3, line: 402, type: !60)
!587 = !DILocalVariable(name: "prepoint", scope: !576, file: !3, line: 403, type: !19)
!588 = !DILocation(line: 404, column: 3, scope: !576)
!589 = !{!"404"}
!590 = !DILocation(line: 404, column: 11, scope: !576)
!591 = !DILocation(line: 404, column: 19, scope: !576)
!592 = !DILocation(line: 404, column: 28, scope: !576)
!593 = !DILocation(line: 404, column: 43, scope: !576)
!594 = !DILocation(line: 404, column: 31, scope: !576)
!595 = !DILocation(line: 406, column: 9, scope: !596)
!596 = distinct !DILexicalBlock(scope: !576, file: !3, line: 405, column: 3)
!597 = !{!"406"}
!598 = !DILocation(line: 407, column: 19, scope: !596)
!599 = !{!"407"}
!600 = distinct !{!600, !588, !601, !333}
!601 = !DILocation(line: 408, column: 3, scope: !576)
!602 = !DILocation(line: 409, column: 3, scope: !576)
!603 = !{!"409"}
!604 = !DILocation(line: 409, column: 15, scope: !576)
!605 = !DILocation(line: 411, column: 35, scope: !606)
!606 = distinct !DILexicalBlock(scope: !607, file: !3, line: 411, column: 9)
!607 = distinct !DILexicalBlock(scope: !576, file: !3, line: 410, column: 3)
!608 = !{!"411"}
!609 = !DILocation(line: 411, column: 9, scope: !606)
!610 = !DILocation(line: 412, column: 7, scope: !606)
!611 = !{!"413,-2"}
!612 = !DILocation(line: 416, column: 16, scope: !576)
!613 = !{!"416"}
!614 = !DILocation(line: 417, column: 3, scope: !576)
!615 = !{!"417"}
!616 = !DILocation(line: 418, column: 1, scope: !576)
!617 = !{!"418"}
!618 = distinct !DISubprogram(name: "matchplus", scope: !3, file: !3, line: 420, type: !534, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!619 = !DILocalVariable(name: "p", arg: 1, scope: !618, file: !3, line: 420, type: !70)
!620 = !DILocation(line: 420, column: 30, scope: !618)
!621 = !{!"420"}
!622 = !DILocalVariable(name: "pattern", arg: 2, scope: !618, file: !3, line: 420, type: !447)
!623 = !DILocation(line: 0, scope: !618)
!624 = !DILocalVariable(name: "text", arg: 3, scope: !618, file: !3, line: 420, type: !19)
!625 = !DILocalVariable(name: "matchlength", arg: 4, scope: !618, file: !3, line: 420, type: !111)
!626 = !DILocalVariable(name: "prepoint", scope: !618, file: !3, line: 422, type: !19)
!627 = !DILocation(line: 423, column: 3, scope: !618)
!628 = !{!"423"}
!629 = !DILocation(line: 423, column: 11, scope: !618)
!630 = !DILocation(line: 423, column: 19, scope: !618)
!631 = !DILocation(line: 423, column: 28, scope: !618)
!632 = !DILocation(line: 423, column: 43, scope: !618)
!633 = !DILocation(line: 423, column: 31, scope: !618)
!634 = !DILocation(line: 425, column: 9, scope: !635)
!635 = distinct !DILexicalBlock(scope: !618, file: !3, line: 424, column: 3)
!636 = !{!"425"}
!637 = !DILocation(line: 426, column: 19, scope: !635)
!638 = !{!"426"}
!639 = distinct !{!639, !627, !640, !333}
!640 = !DILocation(line: 427, column: 3, scope: !618)
!641 = !DILocation(line: 428, column: 3, scope: !618)
!642 = !{!"428"}
!643 = !DILocation(line: 428, column: 15, scope: !618)
!644 = !DILocation(line: 430, column: 35, scope: !645)
!645 = distinct !DILexicalBlock(scope: !646, file: !3, line: 430, column: 9)
!646 = distinct !DILexicalBlock(scope: !618, file: !3, line: 429, column: 3)
!647 = !{!"430"}
!648 = !DILocation(line: 430, column: 9, scope: !645)
!649 = !DILocation(line: 431, column: 7, scope: !645)
!650 = !{!"432,-2"}
!651 = !DILocation(line: 435, column: 3, scope: !618)
!652 = !{!"435"}
!653 = !DILocation(line: 436, column: 1, scope: !618)
!654 = !{!"436"}
!655 = distinct !DISubprogram(name: "matchone", scope: !3, file: !3, line: 383, type: !656, scopeLine: 384, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!656 = !DISubroutineType(types: !657)
!657 = !{!60, !70, !21}
!658 = !DILocalVariable(name: "p", arg: 1, scope: !655, file: !3, line: 383, type: !70)
!659 = !DILocation(line: 383, column: 29, scope: !655)
!660 = !{!"383"}
!661 = !DILocalVariable(name: "c", arg: 2, scope: !655, file: !3, line: 383, type: !21)
!662 = !DILocation(line: 0, scope: !655)
!663 = !DILocation(line: 385, column: 13, scope: !655)
!664 = !{!"385"}
!665 = !DILocation(line: 385, column: 11, scope: !655)
!666 = !DILocation(line: 385, column: 3, scope: !655)
!667 = !DILocation(line: 387, column: 33, scope: !668)
!668 = distinct !DILexicalBlock(scope: !655, file: !3, line: 386, column: 3)
!669 = !{!"387"}
!670 = !DILocation(line: 387, column: 26, scope: !668)
!671 = !DILocation(line: 388, column: 67, scope: !668)
!672 = !{!"388"}
!673 = !DILocation(line: 388, column: 69, scope: !668)
!674 = !DILocation(line: 388, column: 34, scope: !668)
!675 = !DILocation(line: 388, column: 26, scope: !668)
!676 = !DILocation(line: 389, column: 67, scope: !668)
!677 = !{!"389"}
!678 = !DILocation(line: 389, column: 69, scope: !668)
!679 = !DILocation(line: 389, column: 34, scope: !668)
!680 = !DILocation(line: 389, column: 33, scope: !668)
!681 = !DILocation(line: 389, column: 26, scope: !668)
!682 = !DILocation(line: 390, column: 34, scope: !668)
!683 = !{!"390"}
!684 = !DILocation(line: 390, column: 26, scope: !668)
!685 = !DILocation(line: 391, column: 34, scope: !668)
!686 = !{!"391"}
!687 = !DILocation(line: 391, column: 33, scope: !668)
!688 = !DILocation(line: 391, column: 26, scope: !668)
!689 = !DILocation(line: 392, column: 34, scope: !668)
!690 = !{!"392"}
!691 = !DILocation(line: 392, column: 26, scope: !668)
!692 = !DILocation(line: 393, column: 34, scope: !668)
!693 = !{!"393"}
!694 = !DILocation(line: 393, column: 33, scope: !668)
!695 = !DILocation(line: 393, column: 26, scope: !668)
!696 = !DILocation(line: 394, column: 34, scope: !668)
!697 = !{!"394"}
!698 = !DILocation(line: 394, column: 26, scope: !668)
!699 = !DILocation(line: 395, column: 34, scope: !668)
!700 = !{!"395"}
!701 = !DILocation(line: 395, column: 33, scope: !668)
!702 = !DILocation(line: 395, column: 26, scope: !668)
!703 = !DILocation(line: 396, column: 37, scope: !668)
!704 = !{!"396"}
!705 = !DILocation(line: 396, column: 39, scope: !668)
!706 = !DILocation(line: 396, column: 35, scope: !668)
!707 = !DILocation(line: 396, column: 45, scope: !668)
!708 = !DILocation(line: 396, column: 42, scope: !668)
!709 = !DILocation(line: 396, column: 26, scope: !668)
!710 = !DILocation(line: 0, scope: !668)
!711 = !DILocation(line: 398, column: 1, scope: !655)
!712 = !{!"398"}
!713 = distinct !DISubprogram(name: "matchdot", scope: !3, file: !3, line: 317, type: !714, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!714 = !DISubroutineType(types: !715)
!715 = !{!60, !21}
!716 = !DILocalVariable(name: "c", arg: 1, scope: !713, file: !3, line: 317, type: !21)
!717 = !DILocation(line: 0, scope: !713)
!718 = !DILocation(line: 321, column: 3, scope: !713)
!719 = !{!"321"}
!720 = distinct !DISubprogram(name: "matchcharclass", scope: !3, file: !3, line: 345, type: !721, scopeLine: 346, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!721 = !DISubroutineType(types: !722)
!722 = !{!60, !21, !19}
!723 = !DILocalVariable(name: "c", arg: 1, scope: !720, file: !3, line: 345, type: !21)
!724 = !DILocation(line: 0, scope: !720)
!725 = !DILocalVariable(name: "str", arg: 2, scope: !720, file: !3, line: 345, type: !19)
!726 = !DILocation(line: 347, column: 3, scope: !720)
!727 = !{!"347"}
!728 = !DILocation(line: 349, column: 9, scope: !729)
!729 = distinct !DILexicalBlock(scope: !730, file: !3, line: 349, column: 9)
!730 = distinct !DILexicalBlock(scope: !720, file: !3, line: 348, column: 3)
!731 = !{!"349"}
!732 = !DILocation(line: 349, column: 9, scope: !730)
!733 = !DILocation(line: 351, column: 7, scope: !734)
!734 = distinct !DILexicalBlock(scope: !729, file: !3, line: 350, column: 5)
!735 = !{!"351"}
!736 = !DILocation(line: 353, column: 14, scope: !737)
!737 = distinct !DILexicalBlock(scope: !729, file: !3, line: 353, column: 14)
!738 = !{!"353"}
!739 = !DILocation(line: 353, column: 21, scope: !737)
!740 = !DILocation(line: 353, column: 14, scope: !729)
!741 = !DILocation(line: 356, column: 11, scope: !742)
!742 = distinct !DILexicalBlock(scope: !737, file: !3, line: 354, column: 5)
!743 = !{!"356"}
!744 = !DILocation(line: 357, column: 11, scope: !745)
!745 = distinct !DILexicalBlock(scope: !742, file: !3, line: 357, column: 11)
!746 = !{!"357"}
!747 = !DILocation(line: 357, column: 11, scope: !742)
!748 = !DILocation(line: 359, column: 9, scope: !749)
!749 = distinct !DILexicalBlock(scope: !745, file: !3, line: 358, column: 7)
!750 = !{!"359"}
!751 = !DILocation(line: 361, column: 17, scope: !752)
!752 = distinct !DILexicalBlock(scope: !745, file: !3, line: 361, column: 16)
!753 = !{!"361"}
!754 = !DILocation(line: 361, column: 22, scope: !752)
!755 = !DILocation(line: 361, column: 19, scope: !752)
!756 = !DILocation(line: 361, column: 30, scope: !752)
!757 = !DILocation(line: 361, column: 34, scope: !752)
!758 = !DILocation(line: 361, column: 16, scope: !745)
!759 = !DILocation(line: 363, column: 9, scope: !760)
!760 = distinct !DILexicalBlock(scope: !752, file: !3, line: 362, column: 7)
!761 = !{!"363"}
!762 = !DILocation(line: 365, column: 5, scope: !742)
!763 = !{!"365"}
!764 = !DILocation(line: 366, column: 14, scope: !765)
!765 = distinct !DILexicalBlock(scope: !737, file: !3, line: 366, column: 14)
!766 = !{!"366"}
!767 = !DILocation(line: 366, column: 19, scope: !765)
!768 = !DILocation(line: 366, column: 16, scope: !765)
!769 = !DILocation(line: 366, column: 14, scope: !737)
!770 = !DILocation(line: 368, column: 11, scope: !771)
!771 = distinct !DILexicalBlock(scope: !772, file: !3, line: 368, column: 11)
!772 = distinct !DILexicalBlock(scope: !765, file: !3, line: 367, column: 5)
!773 = !{!"368"}
!774 = !DILocation(line: 368, column: 13, scope: !771)
!775 = !DILocation(line: 370, column: 18, scope: !776)
!776 = distinct !DILexicalBlock(scope: !771, file: !3, line: 369, column: 7)
!777 = !{!"-2,370"}
!778 = !DILocation(line: 370, column: 26, scope: !776)
!779 = !DILocation(line: 370, column: 35, scope: !776)
!780 = !{!"370"}
!781 = !DILocation(line: 370, column: 9, scope: !776)
!782 = !DILocation(line: 377, column: 3, scope: !730)
!783 = !{!"377"}
!784 = !DILocation(line: 378, column: 14, scope: !720)
!785 = !{!"378"}
!786 = !DILocation(line: 378, column: 10, scope: !720)
!787 = !DILocation(line: 378, column: 17, scope: !720)
!788 = distinct !{!788, !726, !789, !333}
!789 = !DILocation(line: 378, column: 24, scope: !720)
!790 = !DILocation(line: 380, column: 3, scope: !720)
!791 = !{!"380"}
!792 = !DILocation(line: 381, column: 1, scope: !720)
!793 = !{!"381"}
!794 = !DILocation(line: 370, column: 39, scope: !776)
!795 = !DILocation(line: 370, column: 46, scope: !776)
!796 = distinct !DISubprogram(name: "matchdigit", scope: !3, file: !3, line: 291, type: !714, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!797 = !DILocalVariable(name: "c", arg: 1, scope: !796, file: !3, line: 291, type: !21)
!798 = !DILocation(line: 0, scope: !796)
!799 = !DILocation(line: 293, column: 10, scope: !796)
!800 = !{!"293"}
!801 = !DILocation(line: 293, column: 3, scope: !796)
!802 = distinct !DISubprogram(name: "matchalphanum", scope: !3, file: !3, line: 303, type: !714, scopeLine: 304, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!803 = !DILocalVariable(name: "c", arg: 1, scope: !802, file: !3, line: 303, type: !21)
!804 = !DILocation(line: 0, scope: !802)
!805 = !DILocation(line: 305, column: 12, scope: !802)
!806 = !{!"305"}
!807 = !DILocation(line: 305, column: 14, scope: !802)
!808 = !DILocation(line: 305, column: 22, scope: !802)
!809 = !DILocation(line: 305, column: 25, scope: !802)
!810 = !DILocation(line: 305, column: 39, scope: !802)
!811 = !DILocation(line: 305, column: 42, scope: !802)
!812 = !DILocation(line: 305, column: 3, scope: !802)
!813 = distinct !DISubprogram(name: "matchwhitespace", scope: !3, file: !3, line: 299, type: !714, scopeLine: 300, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!814 = !DILocalVariable(name: "c", arg: 1, scope: !813, file: !3, line: 299, type: !21)
!815 = !DILocation(line: 0, scope: !813)
!816 = !DILocation(line: 301, column: 10, scope: !813)
!817 = !{!"301"}
!818 = !DILocation(line: 301, column: 3, scope: !813)
!819 = distinct !DISubprogram(name: "matchalpha", scope: !3, file: !3, line: 295, type: !714, scopeLine: 296, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!820 = !DILocalVariable(name: "c", arg: 1, scope: !819, file: !3, line: 295, type: !21)
!821 = !DILocation(line: 0, scope: !819)
!822 = !DILocation(line: 297, column: 10, scope: !819)
!823 = !{!"297"}
!824 = !DILocation(line: 297, column: 3, scope: !819)
!825 = distinct !DISubprogram(name: "matchrange", scope: !3, file: !3, line: 307, type: !721, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!826 = !DILocalVariable(name: "c", arg: 1, scope: !825, file: !3, line: 307, type: !21)
!827 = !DILocation(line: 0, scope: !825)
!828 = !DILocalVariable(name: "str", arg: 2, scope: !825, file: !3, line: 307, type: !19)
!829 = !DILocation(line: 309, column: 16, scope: !825)
!830 = !{!"309"}
!831 = !DILocation(line: 309, column: 18, scope: !825)
!832 = !DILocation(line: 310, column: 12, scope: !825)
!833 = !{!"310"}
!834 = !DILocation(line: 310, column: 16, scope: !825)
!835 = !DILocation(line: 310, column: 23, scope: !825)
!836 = !DILocation(line: 311, column: 12, scope: !825)
!837 = !{!"311"}
!838 = !DILocation(line: 311, column: 16, scope: !825)
!839 = !DILocation(line: 311, column: 23, scope: !825)
!840 = !DILocation(line: 312, column: 12, scope: !825)
!841 = !{!"312"}
!842 = !DILocation(line: 312, column: 16, scope: !825)
!843 = !DILocation(line: 312, column: 23, scope: !825)
!844 = !DILocation(line: 313, column: 12, scope: !825)
!845 = !{!"313"}
!846 = !DILocation(line: 313, column: 16, scope: !825)
!847 = !DILocation(line: 313, column: 23, scope: !825)
!848 = !DILocation(line: 314, column: 12, scope: !825)
!849 = !{!"314"}
!850 = !DILocation(line: 314, column: 21, scope: !825)
!851 = !DILocation(line: 314, column: 26, scope: !825)
!852 = !DILocation(line: 314, column: 23, scope: !825)
!853 = !DILocation(line: 315, column: 21, scope: !825)
!854 = !{!"-2,315"}
!855 = !DILocation(line: 315, column: 26, scope: !825)
!856 = !DILocation(line: 315, column: 23, scope: !825)
!857 = !DILocation(line: 309, column: 3, scope: !825)
!858 = distinct !DISubprogram(name: "matchmetachar", scope: !3, file: !3, line: 331, type: !721, scopeLine: 332, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!859 = !DILocalVariable(name: "c", arg: 1, scope: !858, file: !3, line: 331, type: !21)
!860 = !DILocation(line: 0, scope: !858)
!861 = !DILocalVariable(name: "str", arg: 2, scope: !858, file: !3, line: 331, type: !19)
!862 = !DILocation(line: 333, column: 11, scope: !858)
!863 = !{!"333"}
!864 = !DILocation(line: 333, column: 3, scope: !858)
!865 = !DILocation(line: 335, column: 23, scope: !866)
!866 = distinct !DILexicalBlock(scope: !858, file: !3, line: 334, column: 3)
!867 = !{!"335"}
!868 = !DILocation(line: 335, column: 15, scope: !866)
!869 = !DILocation(line: 336, column: 23, scope: !866)
!870 = !{!"336"}
!871 = !DILocation(line: 336, column: 22, scope: !866)
!872 = !DILocation(line: 336, column: 15, scope: !866)
!873 = !DILocation(line: 337, column: 23, scope: !866)
!874 = !{!"337"}
!875 = !DILocation(line: 337, column: 15, scope: !866)
!876 = !DILocation(line: 338, column: 23, scope: !866)
!877 = !{!"338"}
!878 = !DILocation(line: 338, column: 22, scope: !866)
!879 = !DILocation(line: 338, column: 15, scope: !866)
!880 = !DILocation(line: 339, column: 23, scope: !866)
!881 = !{!"339"}
!882 = !DILocation(line: 339, column: 15, scope: !866)
!883 = !DILocation(line: 340, column: 23, scope: !866)
!884 = !{!"340"}
!885 = !DILocation(line: 340, column: 22, scope: !866)
!886 = !DILocation(line: 340, column: 15, scope: !866)
!887 = !DILocation(line: 341, column: 23, scope: !866)
!888 = !{!"341"}
!889 = !DILocation(line: 341, column: 28, scope: !866)
!890 = !DILocation(line: 341, column: 25, scope: !866)
!891 = !DILocation(line: 341, column: 15, scope: !866)
!892 = !DILocation(line: 0, scope: !866)
!893 = !DILocation(line: 343, column: 1, scope: !858)
!894 = !{!"343"}
!895 = distinct !DISubprogram(name: "ismetachar", scope: !3, file: !3, line: 326, type: !714, scopeLine: 327, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!896 = !DILocalVariable(name: "c", arg: 1, scope: !895, file: !3, line: 326, type: !21)
!897 = !DILocation(line: 0, scope: !895)
!898 = !DILocation(line: 328, column: 12, scope: !895)
!899 = !{!"328"}
!900 = !DILocation(line: 328, column: 14, scope: !895)
!901 = !DILocation(line: 328, column: 22, scope: !895)
!902 = !DILocation(line: 328, column: 26, scope: !895)
!903 = !DILocation(line: 328, column: 28, scope: !895)
!904 = !DILocation(line: 328, column: 36, scope: !895)
!905 = !DILocation(line: 328, column: 40, scope: !895)
!906 = !DILocation(line: 328, column: 42, scope: !895)
!907 = !DILocation(line: 328, column: 50, scope: !895)
!908 = !DILocation(line: 328, column: 54, scope: !895)
!909 = !DILocation(line: 328, column: 56, scope: !895)
!910 = !DILocation(line: 328, column: 64, scope: !895)
!911 = !DILocation(line: 328, column: 68, scope: !895)
!912 = !DILocation(line: 328, column: 70, scope: !895)
!913 = !DILocation(line: 328, column: 82, scope: !895)
!914 = !{!"328,-2"}
!915 = !DILocation(line: 328, column: 84, scope: !895)
!916 = !DILocation(line: 328, column: 78, scope: !895)
!917 = !DILocation(line: 328, column: 3, scope: !895)
!918 = distinct !DISubprogram(name: "re_print", scope: !3, file: !3, line: 251, type: !919, scopeLine: 252, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !22, retainedNodes: !68)
!919 = !DISubroutineType(types: !920)
!920 = !{null, !447}
!921 = !DILocalVariable(name: "pattern", arg: 1, scope: !918, file: !3, line: 251, type: !447)
!922 = !DILocation(line: 0, scope: !918)
!923 = !DILocalVariable(name: "types", scope: !918, file: !3, line: 253, type: !924)
!924 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 1088, elements: !925)
!925 = !{!926}
!926 = !DISubrange(count: 17)
!927 = !DILocation(line: 253, column: 15, scope: !918)
!928 = !{!"253"}
!929 = !DILocalVariable(name: "i", scope: !918, file: !3, line: 255, type: !60)
!930 = !DILocation(line: 258, column: 8, scope: !931)
!931 = distinct !DILexicalBlock(scope: !918, file: !3, line: 258, column: 3)
!932 = !{!"258"}
!933 = !DILocation(line: 0, scope: !931)
!934 = !DILocation(line: 258, column: 17, scope: !935)
!935 = distinct !DILexicalBlock(scope: !931, file: !3, line: 258, column: 3)
!936 = !DILocation(line: 258, column: 3, scope: !931)
!937 = !DILocation(line: 260, column: 9, scope: !938)
!938 = distinct !DILexicalBlock(scope: !939, file: !3, line: 260, column: 9)
!939 = distinct !DILexicalBlock(scope: !935, file: !3, line: 259, column: 3)
!940 = !{!"260"}
!941 = !DILocation(line: 260, column: 20, scope: !938)
!942 = !DILocation(line: 260, column: 25, scope: !938)
!943 = !DILocation(line: 260, column: 9, scope: !939)
!944 = !DILocation(line: 262, column: 7, scope: !945)
!945 = distinct !DILexicalBlock(scope: !938, file: !3, line: 261, column: 5)
!946 = !{!"262"}
!947 = !DILocation(line: 265, column: 30, scope: !939)
!948 = !{!"265"}
!949 = !DILocation(line: 265, column: 41, scope: !939)
!950 = !DILocation(line: 265, column: 24, scope: !939)
!951 = !DILocation(line: 265, column: 5, scope: !939)
!952 = !DILocation(line: 266, column: 9, scope: !953)
!953 = distinct !DILexicalBlock(scope: !939, file: !3, line: 266, column: 9)
!954 = !{!"266"}
!955 = !DILocation(line: 266, column: 20, scope: !953)
!956 = !DILocation(line: 266, column: 25, scope: !953)
!957 = !DILocation(line: 266, column: 39, scope: !953)
!958 = !DILocation(line: 266, column: 42, scope: !953)
!959 = !DILocation(line: 266, column: 53, scope: !953)
!960 = !DILocation(line: 266, column: 58, scope: !953)
!961 = !DILocation(line: 266, column: 9, scope: !939)
!962 = !DILocation(line: 268, column: 7, scope: !963)
!963 = distinct !DILexicalBlock(scope: !953, file: !3, line: 267, column: 5)
!964 = !{!"268"}
!965 = !DILocalVariable(name: "j", scope: !918, file: !3, line: 256, type: !60)
!966 = !DILocation(line: 269, column: 12, scope: !967)
!967 = distinct !DILexicalBlock(scope: !963, file: !3, line: 269, column: 7)
!968 = !{!"269"}
!969 = !DILocation(line: 0, scope: !967)
!970 = !DILocation(line: 269, column: 21, scope: !971)
!971 = distinct !DILexicalBlock(scope: !967, file: !3, line: 269, column: 7)
!972 = !DILocation(line: 269, column: 7, scope: !967)
!973 = !DILocation(line: 271, column: 13, scope: !974)
!974 = distinct !DILexicalBlock(scope: !971, file: !3, line: 270, column: 7)
!975 = !{!"271"}
!976 = !DILocation(line: 271, column: 24, scope: !974)
!977 = !DILocation(line: 271, column: 26, scope: !974)
!978 = !DILocalVariable(name: "c", scope: !918, file: !3, line: 257, type: !21)
!979 = !DILocation(line: 272, column: 14, scope: !980)
!980 = distinct !DILexicalBlock(scope: !974, file: !3, line: 272, column: 13)
!981 = !{!"272"}
!982 = !DILocation(line: 272, column: 16, scope: !980)
!983 = !DILocation(line: 272, column: 25, scope: !980)
!984 = !DILocation(line: 272, column: 29, scope: !980)
!985 = !DILocation(line: 272, column: 31, scope: !980)
!986 = !DILocation(line: 272, column: 13, scope: !974)
!987 = !DILocation(line: 274, column: 11, scope: !988)
!988 = distinct !DILexicalBlock(scope: !980, file: !3, line: 273, column: 9)
!989 = !{!"274"}
!990 = !DILocation(line: 276, column: 22, scope: !974)
!991 = !{!"276"}
!992 = !DILocation(line: 276, column: 9, scope: !974)
!993 = !DILocation(line: 277, column: 7, scope: !974)
!994 = !{!"277"}
!995 = !DILocation(line: 269, column: 43, scope: !971)
!996 = !DILocation(line: 269, column: 7, scope: !971)
!997 = distinct !{!997, !972, !998, !333}
!998 = !DILocation(line: 277, column: 7, scope: !967)
!999 = !DILocation(line: 278, column: 7, scope: !963)
!1000 = !{!"278"}
!1001 = !DILocation(line: 279, column: 5, scope: !963)
!1002 = !{!"279"}
!1003 = !DILocation(line: 280, column: 14, scope: !1004)
!1004 = distinct !DILexicalBlock(scope: !953, file: !3, line: 280, column: 14)
!1005 = !{!"280"}
!1006 = !DILocation(line: 280, column: 25, scope: !1004)
!1007 = !DILocation(line: 280, column: 30, scope: !1004)
!1008 = !DILocation(line: 280, column: 14, scope: !953)
!1009 = !DILocation(line: 282, column: 23, scope: !1010)
!1010 = distinct !DILexicalBlock(scope: !1004, file: !3, line: 281, column: 5)
!1011 = !{!"282"}
!1012 = !DILocation(line: 282, column: 34, scope: !1010)
!1013 = !DILocation(line: 282, column: 36, scope: !1010)
!1014 = !DILocation(line: 282, column: 7, scope: !1010)
!1015 = !DILocation(line: 283, column: 5, scope: !1010)
!1016 = !{!"283"}
!1017 = !DILocation(line: 284, column: 5, scope: !939)
!1018 = !{!"284"}
!1019 = !DILocation(line: 285, column: 3, scope: !939)
!1020 = !{!"285"}
!1021 = !DILocation(line: 258, column: 39, scope: !935)
!1022 = !DILocation(line: 258, column: 3, scope: !935)
!1023 = distinct !{!1023, !936, !1024, !333}
!1024 = !DILocation(line: 285, column: 3, scope: !931)
!1025 = !DILocation(line: 286, column: 1, scope: !918)
!1026 = !{!"286"}
!1027 = distinct !DISubprogram(name: "main", scope: !88, file: !88, line: 52, type: !1028, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !75, retainedNodes: !68)
!1028 = !DISubroutineType(types: !1029)
!1029 = !{!60}
!1030 = !{!"regex_workload.c"}
!1031 = !DILocalVariable(name: "corpus", scope: !1027, file: !88, line: 53, type: !1032)
!1032 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 262144, elements: !1033)
!1033 = !{!1034}
!1034 = !DISubrange(count: 4096)
!1035 = !DILocation(line: 53, column: 15, scope: !1027)
!1036 = !{!"53"}
!1037 = !DILocalVariable(name: "pattern_ids", scope: !1027, file: !88, line: 54, type: !1038)
!1038 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 32768, elements: !1033)
!1039 = !DILocation(line: 54, column: 17, scope: !1027)
!1040 = !{!"54"}
!1041 = !DILocalVariable(name: "expected_matches", scope: !1027, file: !88, line: 55, type: !1042)
!1042 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 131072, elements: !1033)
!1043 = !DILocation(line: 55, column: 7, scope: !1027)
!1044 = !{!"55"}
!1045 = !DILocalVariable(name: "seed", scope: !1027, file: !88, line: 56, type: !1046)
!1046 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !79, line: 26, baseType: !1047)
!1047 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !81, line: 42, baseType: !26)
!1048 = !DILocation(line: 56, column: 12, scope: !1027)
!1049 = !{!"56"}
!1050 = !DILocalVariable(name: "i", scope: !1051, file: !88, line: 58, type: !90)
!1051 = distinct !DILexicalBlock(scope: !1027, file: !88, line: 58, column: 3)
!1052 = !DILocation(line: 0, scope: !1051)
!1053 = !DILocation(line: 58, column: 8, scope: !1051)
!1054 = !{!"58"}
!1055 = !DILocation(line: 58, column: 24, scope: !1056)
!1056 = distinct !DILexicalBlock(scope: !1051, file: !88, line: 58, column: 3)
!1057 = !DILocation(line: 58, column: 3, scope: !1051)
!1058 = !DILocation(line: 59, column: 18, scope: !1059)
!1059 = distinct !DILexicalBlock(scope: !1056, file: !88, line: 58, column: 44)
!1060 = !{!"59"}
!1061 = !DILocalVariable(name: "r", scope: !1059, file: !88, line: 59, type: !1046)
!1062 = !DILocation(line: 0, scope: !1059)
!1063 = !DILocation(line: 60, column: 25, scope: !1059)
!1064 = !{!"60"}
!1065 = !DILocation(line: 60, column: 27, scope: !1059)
!1066 = !DILocalVariable(name: "pattern_id", scope: !1059, file: !88, line: 60, type: !90)
!1067 = !DILocation(line: 61, column: 28, scope: !1059)
!1068 = !{!"61"}
!1069 = !DILocation(line: 61, column: 34, scope: !1059)
!1070 = !DILocation(line: 61, column: 40, scope: !1059)
!1071 = !DILocalVariable(name: "should_match", scope: !1059, file: !88, line: 61, type: !60)
!1072 = !DILocation(line: 63, column: 22, scope: !1059)
!1073 = !{!"63"}
!1074 = !DILocation(line: 63, column: 5, scope: !1059)
!1075 = !DILocation(line: 63, column: 20, scope: !1059)
!1076 = !DILocation(line: 64, column: 5, scope: !1059)
!1077 = !{!"64"}
!1078 = !DILocation(line: 64, column: 25, scope: !1059)
!1079 = !DILocation(line: 65, column: 17, scope: !1059)
!1080 = !{!"65"}
!1081 = !DILocation(line: 65, column: 32, scope: !1059)
!1082 = !{!"65,66"}
!1083 = !DILocation(line: 65, column: 52, scope: !1059)
!1084 = !{!"-2,65"}
!1085 = !{!"66,-2"}
!1086 = !DILocation(line: 65, column: 5, scope: !1059)
!1087 = !DILocation(line: 65, column: 15, scope: !1059)
!1088 = !DILocation(line: 67, column: 3, scope: !1059)
!1089 = !{!"67"}
!1090 = !DILocation(line: 58, column: 39, scope: !1056)
!1091 = !DILocation(line: 58, column: 3, scope: !1056)
!1092 = distinct !{!1092, !1057, !1093, !333}
!1093 = !DILocation(line: 67, column: 3, scope: !1051)
!1094 = !DILocation(line: 69, column: 18, scope: !1027)
!1095 = !{!"69"}
!1096 = !DILocalVariable(name: "repeats", scope: !1027, file: !88, line: 69, type: !1097)
!1097 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!1098 = !DILocation(line: 0, scope: !1027)
!1099 = !DILocalVariable(name: "checksum", scope: !1027, file: !88, line: 70, type: !78)
!1100 = !DILocation(line: 71, column: 8, scope: !1027)
!1101 = !{!"71"}
!1102 = !DILocalVariable(name: "i", scope: !1103, file: !88, line: 73, type: !1097)
!1103 = distinct !DILexicalBlock(scope: !1027, file: !88, line: 73, column: 3)
!1104 = !DILocation(line: 0, scope: !1103)
!1105 = !DILocation(line: 73, column: 8, scope: !1103)
!1106 = !{!"73"}
!1107 = !DILocation(line: 73, column: 22, scope: !1108)
!1108 = distinct !DILexicalBlock(scope: !1103, file: !88, line: 73, column: 3)
!1109 = !DILocation(line: 73, column: 3, scope: !1103)
!1110 = !DILocation(line: 74, column: 18, scope: !1111)
!1111 = distinct !DILexicalBlock(scope: !1108, file: !88, line: 73, column: 38)
!1112 = !{!"74"}
!1113 = !DILocalVariable(name: "r", scope: !1111, file: !88, line: 74, type: !1046)
!1114 = !DILocation(line: 0, scope: !1111)
!1115 = !DILocation(line: 75, column: 26, scope: !1111)
!1116 = !DILocation(line: 75, column: 24, scope: !1111)
!1117 = !DILocalVariable(name: "corpus_id", scope: !1111, file: !88, line: 75, type: !90)
!1118 = !DILocation(line: 76, column: 25, scope: !1111)
!1119 = !{!"76"}
!1120 = !DILocalVariable(name: "pattern_id", scope: !1111, file: !88, line: 76, type: !90)
!1121 = !DILocalVariable(name: "match_length", scope: !1111, file: !88, line: 77, type: !60)
!1122 = !DILocation(line: 77, column: 9, scope: !1111)
!1123 = !{!"77"}
!1124 = !DILocation(line: 78, column: 29, scope: !1111)
!1125 = !{!"78"}
!1126 = !DILocation(line: 78, column: 49, scope: !1111)
!1127 = !DILocation(line: 78, column: 18, scope: !1111)
!1128 = !DILocalVariable(name: "regex", scope: !1111, file: !88, line: 78, type: !1129)
!1129 = !DIDerivedType(tag: DW_TAG_typedef, name: "re_t", file: !7, line: 46, baseType: !1130)
!1130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1131, size: 64)
!1131 = !DICompositeType(tag: DW_TAG_structure_type, name: "regex_t", file: !7, line: 46, flags: DIFlagFwdDecl)
!1132 = !DILocation(line: 79, column: 38, scope: !1111)
!1133 = !{!"79"}
!1134 = !DILocation(line: 79, column: 21, scope: !1111)
!1135 = !DILocalVariable(name: "match_pos", scope: !1111, file: !88, line: 79, type: !60)
!1136 = !DILocation(line: 80, column: 29, scope: !1111)
!1137 = !DILocalVariable(name: "matched", scope: !1111, file: !88, line: 80, type: !60)
!1138 = !DILocation(line: 82, column: 39, scope: !1111)
!1139 = !{!"82"}
!1140 = !DILocation(line: 82, column: 36, scope: !1111)
!1141 = !DILocation(line: 82, column: 17, scope: !1111)
!1142 = !DILocation(line: 82, column: 14, scope: !1111)
!1143 = !DILocation(line: 83, column: 28, scope: !1111)
!1144 = !DILocation(line: 83, column: 41, scope: !1111)
!1145 = !DILocation(line: 83, column: 17, scope: !1111)
!1146 = !DILocation(line: 83, column: 70, scope: !1111)
!1147 = !DILocation(line: 83, column: 46, scope: !1111)
!1148 = !DILocation(line: 83, column: 14, scope: !1111)
!1149 = !DILocation(line: 84, column: 3, scope: !1111)
!1150 = !{!"84"}
!1151 = !DILocation(line: 73, column: 33, scope: !1108)
!1152 = !DILocation(line: 73, column: 3, scope: !1108)
!1153 = distinct !{!1153, !1109, !1154, !333}
!1154 = !DILocation(line: 84, column: 3, scope: !1103)
!1155 = !DILocation(line: 86, column: 3, scope: !1027)
!1156 = !{!"86"}
!1157 = !DILocation(line: 87, column: 3, scope: !1027)
!1158 = !{!"87"}
!1159 = distinct !DISubprogram(name: "next_u32", scope: !88, file: !88, line: 29, type: !1160, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !75, retainedNodes: !68)
!1160 = !DISubroutineType(types: !1161)
!1161 = !{!1046, !1162}
!1162 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1046, size: 64)
!1163 = !DILocalVariable(name: "state", arg: 1, scope: !1159, file: !88, line: 29, type: !1162)
!1164 = !DILocation(line: 0, scope: !1159)
!1165 = !DILocation(line: 30, column: 16, scope: !1159)
!1166 = !{!"30"}
!1167 = !DILocalVariable(name: "x", scope: !1159, file: !88, line: 30, type: !1046)
!1168 = !DILocation(line: 31, column: 10, scope: !1159)
!1169 = !{!"31"}
!1170 = !DILocation(line: 31, column: 5, scope: !1159)
!1171 = !DILocation(line: 32, column: 10, scope: !1159)
!1172 = !{!"32"}
!1173 = !DILocation(line: 32, column: 5, scope: !1159)
!1174 = !DILocation(line: 33, column: 10, scope: !1159)
!1175 = !{!"33"}
!1176 = !DILocation(line: 33, column: 5, scope: !1159)
!1177 = !DILocation(line: 34, column: 10, scope: !1159)
!1178 = !{!"34"}
!1179 = !DILocation(line: 35, column: 3, scope: !1159)
!1180 = !{!"35"}
!1181 = distinct !DISubprogram(name: "read_repeats", scope: !88, file: !88, line: 38, type: !1182, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !75, retainedNodes: !68)
!1182 = !DISubroutineType(types: !1183)
!1183 = !{!1097}
!1184 = !DILocation(line: 39, column: 21, scope: !1181)
!1185 = !{!"39"}
!1186 = !DILocalVariable(name: "raw", scope: !1181, file: !88, line: 39, type: !19)
!1187 = !DILocation(line: 0, scope: !1181)
!1188 = !DILocation(line: 40, column: 11, scope: !1189)
!1189 = distinct !DILexicalBlock(scope: !1181, file: !88, line: 40, column: 7)
!1190 = !{!"40"}
!1191 = !DILocation(line: 40, column: 19, scope: !1189)
!1192 = !DILocation(line: 40, column: 22, scope: !1189)
!1193 = !DILocation(line: 40, column: 29, scope: !1189)
!1194 = !DILocation(line: 40, column: 7, scope: !1181)
!1195 = !DILocation(line: 41, column: 5, scope: !1196)
!1196 = distinct !DILexicalBlock(scope: !1189, file: !88, line: 40, column: 38)
!1197 = !{!"41"}
!1198 = !DILocalVariable(name: "end", scope: !1181, file: !88, line: 44, type: !1199)
!1199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!1200 = !DILocation(line: 44, column: 9, scope: !1181)
!1201 = !{!"44"}
!1202 = !DILocation(line: 45, column: 18, scope: !1181)
!1203 = !{!"45"}
!1204 = !DILocalVariable(name: "repeats", scope: !1181, file: !88, line: 45, type: !1097)
!1205 = !DILocation(line: 46, column: 7, scope: !1206)
!1206 = distinct !DILexicalBlock(scope: !1181, file: !88, line: 46, column: 7)
!1207 = !{!"46"}
!1208 = !DILocation(line: 46, column: 11, scope: !1206)
!1209 = !DILocation(line: 46, column: 18, scope: !1206)
!1210 = !DILocation(line: 46, column: 29, scope: !1206)
!1211 = !DILocation(line: 46, column: 7, scope: !1181)
!1212 = !DILocation(line: 47, column: 5, scope: !1213)
!1213 = distinct !DILexicalBlock(scope: !1206, file: !88, line: 46, column: 35)
!1214 = !{!"47"}
!1215 = !DILocation(line: 49, column: 3, scope: !1181)
!1216 = !{!"49"}
!1217 = !DILocation(line: 50, column: 1, scope: !1181)
!1218 = !{!"50"}
