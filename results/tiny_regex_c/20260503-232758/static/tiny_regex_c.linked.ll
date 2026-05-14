; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/tiny_regex_c/static/tiny_regex_c.linked.bc'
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

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @re_match(i8* %pattern, i8* %text, i32* %matchlength) #0 !dbg !108 {
entry:
  %pattern.addr = alloca i8*, align 8
  %text.addr = alloca i8*, align 8
  %matchlength.addr = alloca i32*, align 8
  store i8* %pattern, i8** %pattern.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %pattern.addr, metadata !112, metadata !DIExpression()), !dbg !113
  store i8* %text, i8** %text.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %text.addr, metadata !114, metadata !DIExpression()), !dbg !115
  store i32* %matchlength, i32** %matchlength.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %matchlength.addr, metadata !116, metadata !DIExpression()), !dbg !117
  %0 = load i8*, i8** %pattern.addr, align 8, !dbg !118
  %call = call %struct.regex_t* @re_compile(i8* %0), !dbg !119
  %1 = load i8*, i8** %text.addr, align 8, !dbg !120
  %2 = load i32*, i32** %matchlength.addr, align 8, !dbg !121
  %call1 = call i32 @re_matchp(%struct.regex_t* %call, i8* %1, i32* %2), !dbg !122
  ret i32 %call1, !dbg !123
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local %struct.regex_t* @re_compile(i8* %pattern) #0 !dbg !2 {
entry:
  %retval = alloca %struct.regex_t*, align 8
  %pattern.addr = alloca i8*, align 8
  %ccl_bufidx = alloca i32, align 4
  %c = alloca i8, align 1
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  %buf_begin = alloca i32, align 4
  store i8* %pattern, i8** %pattern.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %pattern.addr, metadata !124, metadata !DIExpression()), !dbg !125
  call void @llvm.dbg.declare(metadata i32* %ccl_bufidx, metadata !126, metadata !DIExpression()), !dbg !127
  store i32 1, i32* %ccl_bufidx, align 4, !dbg !127
  call void @llvm.dbg.declare(metadata i8* %c, metadata !128, metadata !DIExpression()), !dbg !129
  call void @llvm.dbg.declare(metadata i32* %i, metadata !130, metadata !DIExpression()), !dbg !131
  store i32 0, i32* %i, align 4, !dbg !131
  call void @llvm.dbg.declare(metadata i32* %j, metadata !132, metadata !DIExpression()), !dbg !133
  store i32 0, i32* %j, align 4, !dbg !133
  br label %while.cond, !dbg !134

while.cond:                                       ; preds = %if.end171, %entry
  %0 = load i8*, i8** %pattern.addr, align 8, !dbg !135
  %1 = load i32, i32* %i, align 4, !dbg !136
  %idxprom = sext i32 %1 to i64, !dbg !135
  %arrayidx = getelementptr inbounds i8, i8* %0, i64 %idxprom, !dbg !135
  %2 = load i8, i8* %arrayidx, align 1, !dbg !135
  %conv = sext i8 %2 to i32, !dbg !135
  %cmp = icmp ne i32 %conv, 0, !dbg !137
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !138

land.rhs:                                         ; preds = %while.cond
  %3 = load i32, i32* %j, align 4, !dbg !139
  %add = add nsw i32 %3, 1, !dbg !140
  %cmp2 = icmp slt i32 %add, 30, !dbg !141
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %4 = phi i1 [ false, %while.cond ], [ %cmp2, %land.rhs ], !dbg !142
  br i1 %4, label %while.body, label %while.end174, !dbg !134

while.body:                                       ; preds = %land.end
  %5 = load i8*, i8** %pattern.addr, align 8, !dbg !143
  %6 = load i32, i32* %i, align 4, !dbg !145
  %idxprom4 = sext i32 %6 to i64, !dbg !143
  %arrayidx5 = getelementptr inbounds i8, i8* %5, i64 %idxprom4, !dbg !143
  %7 = load i8, i8* %arrayidx5, align 1, !dbg !143
  store i8 %7, i8* %c, align 1, !dbg !146
  %8 = load i8, i8* %c, align 1, !dbg !147
  %conv6 = sext i8 %8 to i32, !dbg !147
  switch i32 %conv6, label %sw.default156 [
    i32 94, label %sw.bb
    i32 36, label %sw.bb9
    i32 46, label %sw.bb13
    i32 42, label %sw.bb17
    i32 43, label %sw.bb21
    i32 63, label %sw.bb25
    i32 92, label %sw.bb29
    i32 91, label %sw.bb71
  ], !dbg !148

sw.bb:                                            ; preds = %while.body
  %9 = load i32, i32* %j, align 4, !dbg !149
  %idxprom7 = sext i32 %9 to i64, !dbg !152
  %arrayidx8 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom7, !dbg !152
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx8, i32 0, i32 0, !dbg !153
  store i8 2, i8* %type, align 16, !dbg !154
  br label %sw.epilog164, !dbg !155

sw.bb9:                                           ; preds = %while.body
  %10 = load i32, i32* %j, align 4, !dbg !156
  %idxprom10 = sext i32 %10 to i64, !dbg !158
  %arrayidx11 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom10, !dbg !158
  %type12 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx11, i32 0, i32 0, !dbg !159
  store i8 3, i8* %type12, align 16, !dbg !160
  br label %sw.epilog164, !dbg !161

sw.bb13:                                          ; preds = %while.body
  %11 = load i32, i32* %j, align 4, !dbg !162
  %idxprom14 = sext i32 %11 to i64, !dbg !164
  %arrayidx15 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom14, !dbg !164
  %type16 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx15, i32 0, i32 0, !dbg !165
  store i8 1, i8* %type16, align 16, !dbg !166
  br label %sw.epilog164, !dbg !167

sw.bb17:                                          ; preds = %while.body
  %12 = load i32, i32* %j, align 4, !dbg !168
  %idxprom18 = sext i32 %12 to i64, !dbg !170
  %arrayidx19 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom18, !dbg !170
  %type20 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx19, i32 0, i32 0, !dbg !171
  store i8 5, i8* %type20, align 16, !dbg !172
  br label %sw.epilog164, !dbg !173

sw.bb21:                                          ; preds = %while.body
  %13 = load i32, i32* %j, align 4, !dbg !174
  %idxprom22 = sext i32 %13 to i64, !dbg !176
  %arrayidx23 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom22, !dbg !176
  %type24 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx23, i32 0, i32 0, !dbg !177
  store i8 6, i8* %type24, align 16, !dbg !178
  br label %sw.epilog164, !dbg !179

sw.bb25:                                          ; preds = %while.body
  %14 = load i32, i32* %j, align 4, !dbg !180
  %idxprom26 = sext i32 %14 to i64, !dbg !182
  %arrayidx27 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom26, !dbg !182
  %type28 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx27, i32 0, i32 0, !dbg !183
  store i8 4, i8* %type28, align 16, !dbg !184
  br label %sw.epilog164, !dbg !185

sw.bb29:                                          ; preds = %while.body
  %15 = load i8*, i8** %pattern.addr, align 8, !dbg !186
  %16 = load i32, i32* %i, align 4, !dbg !189
  %add30 = add nsw i32 %16, 1, !dbg !190
  %idxprom31 = sext i32 %add30 to i64, !dbg !186
  %arrayidx32 = getelementptr inbounds i8, i8* %15, i64 %idxprom31, !dbg !186
  %17 = load i8, i8* %arrayidx32, align 1, !dbg !186
  %conv33 = sext i8 %17 to i32, !dbg !186
  %cmp34 = icmp ne i32 %conv33, 0, !dbg !191
  br i1 %cmp34, label %if.then, label %if.end, !dbg !192

if.then:                                          ; preds = %sw.bb29
  %18 = load i32, i32* %i, align 4, !dbg !193
  %add36 = add nsw i32 %18, 1, !dbg !193
  store i32 %add36, i32* %i, align 4, !dbg !193
  %19 = load i8*, i8** %pattern.addr, align 8, !dbg !195
  %20 = load i32, i32* %i, align 4, !dbg !196
  %idxprom37 = sext i32 %20 to i64, !dbg !195
  %arrayidx38 = getelementptr inbounds i8, i8* %19, i64 %idxprom37, !dbg !195
  %21 = load i8, i8* %arrayidx38, align 1, !dbg !195
  %conv39 = sext i8 %21 to i32, !dbg !195
  switch i32 %conv39, label %sw.default [
    i32 100, label %sw.bb40
    i32 68, label %sw.bb44
    i32 119, label %sw.bb48
    i32 87, label %sw.bb52
    i32 115, label %sw.bb56
    i32 83, label %sw.bb60
  ], !dbg !197

sw.bb40:                                          ; preds = %if.then
  %22 = load i32, i32* %j, align 4, !dbg !198
  %idxprom41 = sext i32 %22 to i64, !dbg !201
  %arrayidx42 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom41, !dbg !201
  %type43 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx42, i32 0, i32 0, !dbg !202
  store i8 10, i8* %type43, align 16, !dbg !203
  br label %sw.epilog, !dbg !204

sw.bb44:                                          ; preds = %if.then
  %23 = load i32, i32* %j, align 4, !dbg !205
  %idxprom45 = sext i32 %23 to i64, !dbg !207
  %arrayidx46 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom45, !dbg !207
  %type47 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx46, i32 0, i32 0, !dbg !208
  store i8 11, i8* %type47, align 16, !dbg !209
  br label %sw.epilog, !dbg !210

sw.bb48:                                          ; preds = %if.then
  %24 = load i32, i32* %j, align 4, !dbg !211
  %idxprom49 = sext i32 %24 to i64, !dbg !213
  %arrayidx50 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom49, !dbg !213
  %type51 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx50, i32 0, i32 0, !dbg !214
  store i8 12, i8* %type51, align 16, !dbg !215
  br label %sw.epilog, !dbg !216

sw.bb52:                                          ; preds = %if.then
  %25 = load i32, i32* %j, align 4, !dbg !217
  %idxprom53 = sext i32 %25 to i64, !dbg !219
  %arrayidx54 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom53, !dbg !219
  %type55 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx54, i32 0, i32 0, !dbg !220
  store i8 13, i8* %type55, align 16, !dbg !221
  br label %sw.epilog, !dbg !222

sw.bb56:                                          ; preds = %if.then
  %26 = load i32, i32* %j, align 4, !dbg !223
  %idxprom57 = sext i32 %26 to i64, !dbg !225
  %arrayidx58 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom57, !dbg !225
  %type59 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx58, i32 0, i32 0, !dbg !226
  store i8 14, i8* %type59, align 16, !dbg !227
  br label %sw.epilog, !dbg !228

sw.bb60:                                          ; preds = %if.then
  %27 = load i32, i32* %j, align 4, !dbg !229
  %idxprom61 = sext i32 %27 to i64, !dbg !231
  %arrayidx62 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom61, !dbg !231
  %type63 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx62, i32 0, i32 0, !dbg !232
  store i8 15, i8* %type63, align 16, !dbg !233
  br label %sw.epilog, !dbg !234

sw.default:                                       ; preds = %if.then
  %28 = load i32, i32* %j, align 4, !dbg !235
  %idxprom64 = sext i32 %28 to i64, !dbg !237
  %arrayidx65 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom64, !dbg !237
  %type66 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx65, i32 0, i32 0, !dbg !238
  store i8 7, i8* %type66, align 16, !dbg !239
  %29 = load i8*, i8** %pattern.addr, align 8, !dbg !240
  %30 = load i32, i32* %i, align 4, !dbg !241
  %idxprom67 = sext i32 %30 to i64, !dbg !240
  %arrayidx68 = getelementptr inbounds i8, i8* %29, i64 %idxprom67, !dbg !240
  %31 = load i8, i8* %arrayidx68, align 1, !dbg !240
  %32 = load i32, i32* %j, align 4, !dbg !242
  %idxprom69 = sext i32 %32 to i64, !dbg !243
  %arrayidx70 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom69, !dbg !243
  %u = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx70, i32 0, i32 1, !dbg !244
  %ch = bitcast %union.anon* %u to i8*, !dbg !245
  store i8 %31, i8* %ch, align 8, !dbg !246
  br label %sw.epilog, !dbg !247

sw.epilog:                                        ; preds = %sw.default, %sw.bb60, %sw.bb56, %sw.bb52, %sw.bb48, %sw.bb44, %sw.bb40
  br label %if.end, !dbg !248

if.end:                                           ; preds = %sw.epilog, %sw.bb29
  br label %sw.epilog164, !dbg !249

sw.bb71:                                          ; preds = %while.body
  call void @llvm.dbg.declare(metadata i32* %buf_begin, metadata !250, metadata !DIExpression()), !dbg !252
  %33 = load i32, i32* %ccl_bufidx, align 4, !dbg !253
  store i32 %33, i32* %buf_begin, align 4, !dbg !252
  %34 = load i8*, i8** %pattern.addr, align 8, !dbg !254
  %35 = load i32, i32* %i, align 4, !dbg !256
  %add72 = add nsw i32 %35, 1, !dbg !257
  %idxprom73 = sext i32 %add72 to i64, !dbg !254
  %arrayidx74 = getelementptr inbounds i8, i8* %34, i64 %idxprom73, !dbg !254
  %36 = load i8, i8* %arrayidx74, align 1, !dbg !254
  %conv75 = sext i8 %36 to i32, !dbg !254
  %cmp76 = icmp eq i32 %conv75, 94, !dbg !258
  br i1 %cmp76, label %if.then78, label %if.else, !dbg !259

if.then78:                                        ; preds = %sw.bb71
  %37 = load i32, i32* %j, align 4, !dbg !260
  %idxprom79 = sext i32 %37 to i64, !dbg !262
  %arrayidx80 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom79, !dbg !262
  %type81 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx80, i32 0, i32 0, !dbg !263
  store i8 9, i8* %type81, align 16, !dbg !264
  %38 = load i32, i32* %i, align 4, !dbg !265
  %add82 = add nsw i32 %38, 1, !dbg !265
  store i32 %add82, i32* %i, align 4, !dbg !265
  %39 = load i8*, i8** %pattern.addr, align 8, !dbg !266
  %40 = load i32, i32* %i, align 4, !dbg !268
  %add83 = add nsw i32 %40, 1, !dbg !269
  %idxprom84 = sext i32 %add83 to i64, !dbg !266
  %arrayidx85 = getelementptr inbounds i8, i8* %39, i64 %idxprom84, !dbg !266
  %41 = load i8, i8* %arrayidx85, align 1, !dbg !266
  %conv86 = sext i8 %41 to i32, !dbg !266
  %cmp87 = icmp eq i32 %conv86, 0, !dbg !270
  br i1 %cmp87, label %if.then89, label %if.end90, !dbg !271

if.then89:                                        ; preds = %if.then78
  store %struct.regex_t* null, %struct.regex_t** %retval, align 8, !dbg !272
  br label %return, !dbg !272

if.end90:                                         ; preds = %if.then78
  br label %if.end94, !dbg !274

if.else:                                          ; preds = %sw.bb71
  %42 = load i32, i32* %j, align 4, !dbg !275
  %idxprom91 = sext i32 %42 to i64, !dbg !277
  %arrayidx92 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom91, !dbg !277
  %type93 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx92, i32 0, i32 0, !dbg !278
  store i8 8, i8* %type93, align 16, !dbg !279
  br label %if.end94

if.end94:                                         ; preds = %if.else, %if.end90
  br label %while.cond95, !dbg !280

while.cond95:                                     ; preds = %if.end138, %if.end94
  %43 = load i8*, i8** %pattern.addr, align 8, !dbg !281
  %44 = load i32, i32* %i, align 4, !dbg !282
  %inc = add nsw i32 %44, 1, !dbg !282
  store i32 %inc, i32* %i, align 4, !dbg !282
  %idxprom96 = sext i32 %inc to i64, !dbg !281
  %arrayidx97 = getelementptr inbounds i8, i8* %43, i64 %idxprom96, !dbg !281
  %45 = load i8, i8* %arrayidx97, align 1, !dbg !281
  %conv98 = sext i8 %45 to i32, !dbg !281
  %cmp99 = icmp ne i32 %conv98, 93, !dbg !283
  br i1 %cmp99, label %land.rhs101, label %land.end107, !dbg !284

land.rhs101:                                      ; preds = %while.cond95
  %46 = load i8*, i8** %pattern.addr, align 8, !dbg !285
  %47 = load i32, i32* %i, align 4, !dbg !286
  %idxprom102 = sext i32 %47 to i64, !dbg !285
  %arrayidx103 = getelementptr inbounds i8, i8* %46, i64 %idxprom102, !dbg !285
  %48 = load i8, i8* %arrayidx103, align 1, !dbg !285
  %conv104 = sext i8 %48 to i32, !dbg !285
  %cmp105 = icmp ne i32 %conv104, 0, !dbg !287
  br label %land.end107

land.end107:                                      ; preds = %land.rhs101, %while.cond95
  %49 = phi i1 [ false, %while.cond95 ], [ %cmp105, %land.rhs101 ], !dbg !288
  br i1 %49, label %while.body108, label %while.end, !dbg !280

while.body108:                                    ; preds = %land.end107
  %50 = load i8*, i8** %pattern.addr, align 8, !dbg !289
  %51 = load i32, i32* %i, align 4, !dbg !292
  %idxprom109 = sext i32 %51 to i64, !dbg !289
  %arrayidx110 = getelementptr inbounds i8, i8* %50, i64 %idxprom109, !dbg !289
  %52 = load i8, i8* %arrayidx110, align 1, !dbg !289
  %conv111 = sext i8 %52 to i32, !dbg !289
  %cmp112 = icmp eq i32 %conv111, 92, !dbg !293
  br i1 %cmp112, label %if.then114, label %if.else133, !dbg !294

if.then114:                                       ; preds = %while.body108
  %53 = load i32, i32* %ccl_bufidx, align 4, !dbg !295
  %cmp115 = icmp sge i32 %53, 39, !dbg !298
  br i1 %cmp115, label %if.then117, label %if.end118, !dbg !299

if.then117:                                       ; preds = %if.then114
  store %struct.regex_t* null, %struct.regex_t** %retval, align 8, !dbg !300
  br label %return, !dbg !300

if.end118:                                        ; preds = %if.then114
  %54 = load i8*, i8** %pattern.addr, align 8, !dbg !302
  %55 = load i32, i32* %i, align 4, !dbg !304
  %add119 = add nsw i32 %55, 1, !dbg !305
  %idxprom120 = sext i32 %add119 to i64, !dbg !302
  %arrayidx121 = getelementptr inbounds i8, i8* %54, i64 %idxprom120, !dbg !302
  %56 = load i8, i8* %arrayidx121, align 1, !dbg !302
  %conv122 = sext i8 %56 to i32, !dbg !302
  %cmp123 = icmp eq i32 %conv122, 0, !dbg !306
  br i1 %cmp123, label %if.then125, label %if.end126, !dbg !307

if.then125:                                       ; preds = %if.end118
  store %struct.regex_t* null, %struct.regex_t** %retval, align 8, !dbg !308
  br label %return, !dbg !308

if.end126:                                        ; preds = %if.end118
  %57 = load i8*, i8** %pattern.addr, align 8, !dbg !310
  %58 = load i32, i32* %i, align 4, !dbg !311
  %inc127 = add nsw i32 %58, 1, !dbg !311
  store i32 %inc127, i32* %i, align 4, !dbg !311
  %idxprom128 = sext i32 %58 to i64, !dbg !310
  %arrayidx129 = getelementptr inbounds i8, i8* %57, i64 %idxprom128, !dbg !310
  %59 = load i8, i8* %arrayidx129, align 1, !dbg !310
  %60 = load i32, i32* %ccl_bufidx, align 4, !dbg !312
  %inc130 = add nsw i32 %60, 1, !dbg !312
  store i32 %inc130, i32* %ccl_bufidx, align 4, !dbg !312
  %idxprom131 = sext i32 %60 to i64, !dbg !313
  %arrayidx132 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom131, !dbg !313
  store i8 %59, i8* %arrayidx132, align 1, !dbg !314
  br label %if.end138, !dbg !315

if.else133:                                       ; preds = %while.body108
  %61 = load i32, i32* %ccl_bufidx, align 4, !dbg !316
  %cmp134 = icmp sge i32 %61, 40, !dbg !318
  br i1 %cmp134, label %if.then136, label %if.end137, !dbg !319

if.then136:                                       ; preds = %if.else133
  store %struct.regex_t* null, %struct.regex_t** %retval, align 8, !dbg !320
  br label %return, !dbg !320

if.end137:                                        ; preds = %if.else133
  br label %if.end138

if.end138:                                        ; preds = %if.end137, %if.end126
  %62 = load i8*, i8** %pattern.addr, align 8, !dbg !322
  %63 = load i32, i32* %i, align 4, !dbg !323
  %idxprom139 = sext i32 %63 to i64, !dbg !322
  %arrayidx140 = getelementptr inbounds i8, i8* %62, i64 %idxprom139, !dbg !322
  %64 = load i8, i8* %arrayidx140, align 1, !dbg !322
  %65 = load i32, i32* %ccl_bufidx, align 4, !dbg !324
  %inc141 = add nsw i32 %65, 1, !dbg !324
  store i32 %inc141, i32* %ccl_bufidx, align 4, !dbg !324
  %idxprom142 = sext i32 %65 to i64, !dbg !325
  %arrayidx143 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom142, !dbg !325
  store i8 %64, i8* %arrayidx143, align 1, !dbg !326
  br label %while.cond95, !dbg !280, !llvm.loop !327

while.end:                                        ; preds = %land.end107
  %66 = load i32, i32* %ccl_bufidx, align 4, !dbg !330
  %cmp144 = icmp sge i32 %66, 40, !dbg !332
  br i1 %cmp144, label %if.then146, label %if.end147, !dbg !333

if.then146:                                       ; preds = %while.end
  store %struct.regex_t* null, %struct.regex_t** %retval, align 8, !dbg !334
  br label %return, !dbg !334

if.end147:                                        ; preds = %while.end
  %67 = load i32, i32* %ccl_bufidx, align 4, !dbg !336
  %inc148 = add nsw i32 %67, 1, !dbg !336
  store i32 %inc148, i32* %ccl_bufidx, align 4, !dbg !336
  %idxprom149 = sext i32 %67 to i64, !dbg !337
  %arrayidx150 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom149, !dbg !337
  store i8 0, i8* %arrayidx150, align 1, !dbg !338
  %68 = load i32, i32* %buf_begin, align 4, !dbg !339
  %idxprom151 = sext i32 %68 to i64, !dbg !340
  %arrayidx152 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom151, !dbg !340
  %69 = load i32, i32* %j, align 4, !dbg !341
  %idxprom153 = sext i32 %69 to i64, !dbg !342
  %arrayidx154 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom153, !dbg !342
  %u155 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx154, i32 0, i32 1, !dbg !343
  %ccl = bitcast %union.anon* %u155 to i8**, !dbg !344
  store i8* %arrayidx152, i8** %ccl, align 8, !dbg !345
  br label %sw.epilog164, !dbg !346

sw.default156:                                    ; preds = %while.body
  %70 = load i32, i32* %j, align 4, !dbg !347
  %idxprom157 = sext i32 %70 to i64, !dbg !349
  %arrayidx158 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom157, !dbg !349
  %type159 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx158, i32 0, i32 0, !dbg !350
  store i8 7, i8* %type159, align 16, !dbg !351
  %71 = load i8, i8* %c, align 1, !dbg !352
  %72 = load i32, i32* %j, align 4, !dbg !353
  %idxprom160 = sext i32 %72 to i64, !dbg !354
  %arrayidx161 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom160, !dbg !354
  %u162 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx161, i32 0, i32 1, !dbg !355
  %ch163 = bitcast %union.anon* %u162 to i8*, !dbg !356
  store i8 %71, i8* %ch163, align 8, !dbg !357
  br label %sw.epilog164, !dbg !358

sw.epilog164:                                     ; preds = %sw.default156, %if.end147, %if.end, %sw.bb25, %sw.bb21, %sw.bb17, %sw.bb13, %sw.bb9, %sw.bb
  %73 = load i8*, i8** %pattern.addr, align 8, !dbg !359
  %74 = load i32, i32* %i, align 4, !dbg !361
  %idxprom165 = sext i32 %74 to i64, !dbg !359
  %arrayidx166 = getelementptr inbounds i8, i8* %73, i64 %idxprom165, !dbg !359
  %75 = load i8, i8* %arrayidx166, align 1, !dbg !359
  %conv167 = sext i8 %75 to i32, !dbg !359
  %cmp168 = icmp eq i32 %conv167, 0, !dbg !362
  br i1 %cmp168, label %if.then170, label %if.end171, !dbg !363

if.then170:                                       ; preds = %sw.epilog164
  store %struct.regex_t* null, %struct.regex_t** %retval, align 8, !dbg !364
  br label %return, !dbg !364

if.end171:                                        ; preds = %sw.epilog164
  %76 = load i32, i32* %i, align 4, !dbg !366
  %add172 = add nsw i32 %76, 1, !dbg !366
  store i32 %add172, i32* %i, align 4, !dbg !366
  %77 = load i32, i32* %j, align 4, !dbg !367
  %add173 = add nsw i32 %77, 1, !dbg !367
  store i32 %add173, i32* %j, align 4, !dbg !367
  br label %while.cond, !dbg !134, !llvm.loop !368

while.end174:                                     ; preds = %land.end
  %78 = load i32, i32* %j, align 4, !dbg !370
  %idxprom175 = sext i32 %78 to i64, !dbg !371
  %arrayidx176 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom175, !dbg !371
  %type177 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx176, i32 0, i32 0, !dbg !372
  store i8 0, i8* %type177, align 16, !dbg !373
  store %struct.regex_t* getelementptr inbounds ([30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 0), %struct.regex_t** %retval, align 8, !dbg !374
  br label %return, !dbg !374

return:                                           ; preds = %while.end174, %if.then170, %if.then146, %if.then136, %if.then125, %if.then117, %if.then89
  %79 = load %struct.regex_t*, %struct.regex_t** %retval, align 8, !dbg !375
  ret %struct.regex_t* %79, !dbg !375
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @re_matchp(%struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !376 {
entry:
  %retval = alloca i32, align 4
  %pattern.addr = alloca %struct.regex_t*, align 8
  %text.addr = alloca i8*, align 8
  %matchlength.addr = alloca i32*, align 8
  %idx = alloca i32, align 4
  store %struct.regex_t* %pattern, %struct.regex_t** %pattern.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t** %pattern.addr, metadata !379, metadata !DIExpression()), !dbg !380
  store i8* %text, i8** %text.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %text.addr, metadata !381, metadata !DIExpression()), !dbg !382
  store i32* %matchlength, i32** %matchlength.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %matchlength.addr, metadata !383, metadata !DIExpression()), !dbg !384
  %0 = load i32*, i32** %matchlength.addr, align 8, !dbg !385
  store i32 0, i32* %0, align 4, !dbg !386
  %1 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !387
  %cmp = icmp ne %struct.regex_t* %1, null, !dbg !389
  br i1 %cmp, label %if.then, label %if.end18, !dbg !390

if.then:                                          ; preds = %entry
  %2 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !391
  %arrayidx = getelementptr inbounds %struct.regex_t, %struct.regex_t* %2, i64 0, !dbg !391
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx, i32 0, i32 0, !dbg !394
  %3 = load i8, i8* %type, align 8, !dbg !394
  %conv = zext i8 %3 to i32, !dbg !391
  %cmp1 = icmp eq i32 %conv, 2, !dbg !395
  br i1 %cmp1, label %if.then3, label %if.else, !dbg !396

if.then3:                                         ; preds = %if.then
  %4 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !397
  %arrayidx4 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %4, i64 1, !dbg !397
  %5 = load i8*, i8** %text.addr, align 8, !dbg !399
  %6 = load i32*, i32** %matchlength.addr, align 8, !dbg !400
  %call = call i32 @matchpattern(%struct.regex_t* %arrayidx4, i8* %5, i32* %6), !dbg !401
  %tobool = icmp ne i32 %call, 0, !dbg !402
  %7 = zext i1 %tobool to i64, !dbg !402
  %cond = select i1 %tobool, i32 0, i32 -1, !dbg !402
  store i32 %cond, i32* %retval, align 4, !dbg !403
  br label %return, !dbg !403

if.else:                                          ; preds = %if.then
  call void @llvm.dbg.declare(metadata i32* %idx, metadata !404, metadata !DIExpression()), !dbg !406
  store i32 -1, i32* %idx, align 4, !dbg !406
  br label %do.body, !dbg !407

do.body:                                          ; preds = %do.cond, %if.else
  %8 = load i32, i32* %idx, align 4, !dbg !408
  %add = add nsw i32 %8, 1, !dbg !408
  store i32 %add, i32* %idx, align 4, !dbg !408
  %9 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !410
  %10 = load i8*, i8** %text.addr, align 8, !dbg !412
  %11 = load i32*, i32** %matchlength.addr, align 8, !dbg !413
  %call5 = call i32 @matchpattern(%struct.regex_t* %9, i8* %10, i32* %11), !dbg !414
  %tobool6 = icmp ne i32 %call5, 0, !dbg !414
  br i1 %tobool6, label %if.then7, label %if.end13, !dbg !415

if.then7:                                         ; preds = %do.body
  %12 = load i8*, i8** %text.addr, align 8, !dbg !416
  %arrayidx8 = getelementptr inbounds i8, i8* %12, i64 0, !dbg !416
  %13 = load i8, i8* %arrayidx8, align 1, !dbg !416
  %conv9 = sext i8 %13 to i32, !dbg !416
  %cmp10 = icmp eq i32 %conv9, 0, !dbg !419
  br i1 %cmp10, label %if.then12, label %if.end, !dbg !420

if.then12:                                        ; preds = %if.then7
  store i32 -1, i32* %retval, align 4, !dbg !421
  br label %return, !dbg !421

if.end:                                           ; preds = %if.then7
  %14 = load i32, i32* %idx, align 4, !dbg !422
  store i32 %14, i32* %retval, align 4, !dbg !423
  br label %return, !dbg !423

if.end13:                                         ; preds = %do.body
  br label %do.cond, !dbg !424

do.cond:                                          ; preds = %if.end13
  %15 = load i8*, i8** %text.addr, align 8, !dbg !425
  %incdec.ptr = getelementptr inbounds i8, i8* %15, i32 1, !dbg !425
  store i8* %incdec.ptr, i8** %text.addr, align 8, !dbg !425
  %16 = load i8, i8* %15, align 1, !dbg !426
  %conv14 = sext i8 %16 to i32, !dbg !426
  %cmp15 = icmp ne i32 %conv14, 0, !dbg !427
  br i1 %cmp15, label %do.body, label %do.end, !dbg !424, !llvm.loop !428

do.end:                                           ; preds = %do.cond
  br label %if.end17

if.end17:                                         ; preds = %do.end
  br label %if.end18, !dbg !430

if.end18:                                         ; preds = %if.end17, %entry
  store i32 -1, i32* %retval, align 4, !dbg !431
  br label %return, !dbg !431

return:                                           ; preds = %if.end18, %if.end, %if.then12, %if.then3
  %17 = load i32, i32* %retval, align 4, !dbg !432
  ret i32 %17, !dbg !432
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchpattern(%struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !433 {
entry:
  %retval = alloca i32, align 4
  %pattern.addr = alloca %struct.regex_t*, align 8
  %text.addr = alloca i8*, align 8
  %matchlength.addr = alloca i32*, align 8
  %pre = alloca i32, align 4
  store %struct.regex_t* %pattern, %struct.regex_t** %pattern.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t** %pattern.addr, metadata !437, metadata !DIExpression()), !dbg !438
  store i8* %text, i8** %text.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %text.addr, metadata !439, metadata !DIExpression()), !dbg !440
  store i32* %matchlength, i32** %matchlength.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %matchlength.addr, metadata !441, metadata !DIExpression()), !dbg !442
  call void @llvm.dbg.declare(metadata i32* %pre, metadata !443, metadata !DIExpression()), !dbg !444
  %0 = load i32*, i32** %matchlength.addr, align 8, !dbg !445
  %1 = load i32, i32* %0, align 4, !dbg !446
  store i32 %1, i32* %pre, align 4, !dbg !444
  br label %do.body, !dbg !447

do.body:                                          ; preds = %land.end, %entry
  %2 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !448
  %arrayidx = getelementptr inbounds %struct.regex_t, %struct.regex_t* %2, i64 0, !dbg !448
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx, i32 0, i32 0, !dbg !451
  %3 = load i8, i8* %type, align 8, !dbg !451
  %conv = zext i8 %3 to i32, !dbg !448
  %cmp = icmp eq i32 %conv, 0, !dbg !452
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !453

lor.lhs.false:                                    ; preds = %do.body
  %4 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !454
  %arrayidx2 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %4, i64 1, !dbg !454
  %type3 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx2, i32 0, i32 0, !dbg !455
  %5 = load i8, i8* %type3, align 8, !dbg !455
  %conv4 = zext i8 %5 to i32, !dbg !454
  %cmp5 = icmp eq i32 %conv4, 4, !dbg !456
  br i1 %cmp5, label %if.then, label %if.else, !dbg !457

if.then:                                          ; preds = %lor.lhs.false, %do.body
  %6 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !458
  %arrayidx7 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %6, i64 0, !dbg !458
  %7 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !460
  %arrayidx8 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %7, i64 2, !dbg !460
  %8 = load i8*, i8** %text.addr, align 8, !dbg !461
  %9 = load i32*, i32** %matchlength.addr, align 8, !dbg !462
  %10 = bitcast %struct.regex_t* %arrayidx7 to { i8, i8* }*, !dbg !463
  %11 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %10, i32 0, i32 0, !dbg !463
  %12 = load i8, i8* %11, align 8, !dbg !463
  %13 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %10, i32 0, i32 1, !dbg !463
  %14 = load i8*, i8** %13, align 8, !dbg !463
  %call = call i32 @matchquestion(i8 %12, i8* %14, %struct.regex_t* %arrayidx8, i8* %8, i32* %9), !dbg !463
  store i32 %call, i32* %retval, align 4, !dbg !464
  br label %return, !dbg !464

if.else:                                          ; preds = %lor.lhs.false
  %15 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !465
  %arrayidx9 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %15, i64 1, !dbg !465
  %type10 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx9, i32 0, i32 0, !dbg !467
  %16 = load i8, i8* %type10, align 8, !dbg !467
  %conv11 = zext i8 %16 to i32, !dbg !465
  %cmp12 = icmp eq i32 %conv11, 5, !dbg !468
  br i1 %cmp12, label %if.then14, label %if.else18, !dbg !469

if.then14:                                        ; preds = %if.else
  %17 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !470
  %arrayidx15 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %17, i64 0, !dbg !470
  %18 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !472
  %arrayidx16 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %18, i64 2, !dbg !472
  %19 = load i8*, i8** %text.addr, align 8, !dbg !473
  %20 = load i32*, i32** %matchlength.addr, align 8, !dbg !474
  %21 = bitcast %struct.regex_t* %arrayidx15 to { i8, i8* }*, !dbg !475
  %22 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %21, i32 0, i32 0, !dbg !475
  %23 = load i8, i8* %22, align 8, !dbg !475
  %24 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %21, i32 0, i32 1, !dbg !475
  %25 = load i8*, i8** %24, align 8, !dbg !475
  %call17 = call i32 @matchstar(i8 %23, i8* %25, %struct.regex_t* %arrayidx16, i8* %19, i32* %20), !dbg !475
  store i32 %call17, i32* %retval, align 4, !dbg !476
  br label %return, !dbg !476

if.else18:                                        ; preds = %if.else
  %26 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !477
  %arrayidx19 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %26, i64 1, !dbg !477
  %type20 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx19, i32 0, i32 0, !dbg !479
  %27 = load i8, i8* %type20, align 8, !dbg !479
  %conv21 = zext i8 %27 to i32, !dbg !477
  %cmp22 = icmp eq i32 %conv21, 6, !dbg !480
  br i1 %cmp22, label %if.then24, label %if.else28, !dbg !481

if.then24:                                        ; preds = %if.else18
  %28 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !482
  %arrayidx25 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %28, i64 0, !dbg !482
  %29 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !484
  %arrayidx26 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %29, i64 2, !dbg !484
  %30 = load i8*, i8** %text.addr, align 8, !dbg !485
  %31 = load i32*, i32** %matchlength.addr, align 8, !dbg !486
  %32 = bitcast %struct.regex_t* %arrayidx25 to { i8, i8* }*, !dbg !487
  %33 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %32, i32 0, i32 0, !dbg !487
  %34 = load i8, i8* %33, align 8, !dbg !487
  %35 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %32, i32 0, i32 1, !dbg !487
  %36 = load i8*, i8** %35, align 8, !dbg !487
  %call27 = call i32 @matchplus(i8 %34, i8* %36, %struct.regex_t* %arrayidx26, i8* %30, i32* %31), !dbg !487
  store i32 %call27, i32* %retval, align 4, !dbg !488
  br label %return, !dbg !488

if.else28:                                        ; preds = %if.else18
  %37 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !489
  %arrayidx29 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %37, i64 0, !dbg !489
  %type30 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx29, i32 0, i32 0, !dbg !491
  %38 = load i8, i8* %type30, align 8, !dbg !491
  %conv31 = zext i8 %38 to i32, !dbg !489
  %cmp32 = icmp eq i32 %conv31, 3, !dbg !492
  br i1 %cmp32, label %land.lhs.true, label %if.end, !dbg !493

land.lhs.true:                                    ; preds = %if.else28
  %39 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !494
  %arrayidx34 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %39, i64 1, !dbg !494
  %type35 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx34, i32 0, i32 0, !dbg !495
  %40 = load i8, i8* %type35, align 8, !dbg !495
  %conv36 = zext i8 %40 to i32, !dbg !494
  %cmp37 = icmp eq i32 %conv36, 0, !dbg !496
  br i1 %cmp37, label %if.then39, label %if.end, !dbg !497

if.then39:                                        ; preds = %land.lhs.true
  %41 = load i8*, i8** %text.addr, align 8, !dbg !498
  %arrayidx40 = getelementptr inbounds i8, i8* %41, i64 0, !dbg !498
  %42 = load i8, i8* %arrayidx40, align 1, !dbg !498
  %conv41 = sext i8 %42 to i32, !dbg !498
  %cmp42 = icmp eq i32 %conv41, 0, !dbg !500
  %conv43 = zext i1 %cmp42 to i32, !dbg !500
  store i32 %conv43, i32* %retval, align 4, !dbg !501
  br label %return, !dbg !501

if.end:                                           ; preds = %land.lhs.true, %if.else28
  br label %if.end44

if.end44:                                         ; preds = %if.end
  br label %if.end45

if.end45:                                         ; preds = %if.end44
  br label %if.end46

if.end46:                                         ; preds = %if.end45
  %43 = load i32*, i32** %matchlength.addr, align 8, !dbg !502
  %44 = load i32, i32* %43, align 4, !dbg !503
  %inc = add nsw i32 %44, 1, !dbg !503
  store i32 %inc, i32* %43, align 4, !dbg !503
  br label %do.cond, !dbg !504

do.cond:                                          ; preds = %if.end46
  %45 = load i8*, i8** %text.addr, align 8, !dbg !505
  %arrayidx47 = getelementptr inbounds i8, i8* %45, i64 0, !dbg !505
  %46 = load i8, i8* %arrayidx47, align 1, !dbg !505
  %conv48 = sext i8 %46 to i32, !dbg !505
  %cmp49 = icmp ne i32 %conv48, 0, !dbg !506
  br i1 %cmp49, label %land.rhs, label %land.end, !dbg !507

land.rhs:                                         ; preds = %do.cond
  %47 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !508
  %incdec.ptr = getelementptr inbounds %struct.regex_t, %struct.regex_t* %47, i32 1, !dbg !508
  store %struct.regex_t* %incdec.ptr, %struct.regex_t** %pattern.addr, align 8, !dbg !508
  %48 = load i8*, i8** %text.addr, align 8, !dbg !509
  %incdec.ptr51 = getelementptr inbounds i8, i8* %48, i32 1, !dbg !509
  store i8* %incdec.ptr51, i8** %text.addr, align 8, !dbg !509
  %49 = load i8, i8* %48, align 1, !dbg !510
  %50 = bitcast %struct.regex_t* %47 to { i8, i8* }*, !dbg !511
  %51 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %50, i32 0, i32 0, !dbg !511
  %52 = load i8, i8* %51, align 8, !dbg !511
  %53 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %50, i32 0, i32 1, !dbg !511
  %54 = load i8*, i8** %53, align 8, !dbg !511
  %call52 = call i32 @matchone(i8 %52, i8* %54, i8 signext %49), !dbg !511
  %tobool = icmp ne i32 %call52, 0, !dbg !507
  br label %land.end

land.end:                                         ; preds = %land.rhs, %do.cond
  %55 = phi i1 [ false, %do.cond ], [ %tobool, %land.rhs ], !dbg !512
  br i1 %55, label %do.body, label %do.end, !dbg !504, !llvm.loop !513

do.end:                                           ; preds = %land.end
  %56 = load i32, i32* %pre, align 4, !dbg !515
  %57 = load i32*, i32** %matchlength.addr, align 8, !dbg !516
  store i32 %56, i32* %57, align 4, !dbg !517
  store i32 0, i32* %retval, align 4, !dbg !518
  br label %return, !dbg !518

return:                                           ; preds = %do.end, %if.then39, %if.then24, %if.then14, %if.then
  %58 = load i32, i32* %retval, align 4, !dbg !519
  ret i32 %58, !dbg !519
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchquestion(i8 %p.coerce0, i8* %p.coerce1, %struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !520 {
entry:
  %retval = alloca i32, align 4
  %p = alloca %struct.regex_t, align 8
  %pattern.addr = alloca %struct.regex_t*, align 8
  %text.addr = alloca i8*, align 8
  %matchlength.addr = alloca i32*, align 8
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0
  store i8 %p.coerce0, i8* %1, align 8
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1
  store i8* %p.coerce1, i8** %2, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !523, metadata !DIExpression()), !dbg !524
  store %struct.regex_t* %pattern, %struct.regex_t** %pattern.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t** %pattern.addr, metadata !525, metadata !DIExpression()), !dbg !526
  store i8* %text, i8** %text.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %text.addr, metadata !527, metadata !DIExpression()), !dbg !528
  store i32* %matchlength, i32** %matchlength.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %matchlength.addr, metadata !529, metadata !DIExpression()), !dbg !530
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 0, !dbg !531
  %3 = load i8, i8* %type, align 8, !dbg !531
  %conv = zext i8 %3 to i32, !dbg !533
  %cmp = icmp eq i32 %conv, 0, !dbg !534
  br i1 %cmp, label %if.then, label %if.end, !dbg !535

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !536
  br label %return, !dbg !536

if.end:                                           ; preds = %entry
  %4 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !537
  %5 = load i8*, i8** %text.addr, align 8, !dbg !539
  %6 = load i32*, i32** %matchlength.addr, align 8, !dbg !540
  %call = call i32 @matchpattern(%struct.regex_t* %4, i8* %5, i32* %6), !dbg !541
  %tobool = icmp ne i32 %call, 0, !dbg !541
  br i1 %tobool, label %if.then2, label %if.end3, !dbg !542

if.then2:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !543
  br label %return, !dbg !543

if.end3:                                          ; preds = %if.end
  %7 = load i8*, i8** %text.addr, align 8, !dbg !544
  %8 = load i8, i8* %7, align 1, !dbg !546
  %conv4 = sext i8 %8 to i32, !dbg !546
  %tobool5 = icmp ne i32 %conv4, 0, !dbg !546
  br i1 %tobool5, label %land.lhs.true, label %if.end13, !dbg !547

land.lhs.true:                                    ; preds = %if.end3
  %9 = load i8*, i8** %text.addr, align 8, !dbg !548
  %incdec.ptr = getelementptr inbounds i8, i8* %9, i32 1, !dbg !548
  store i8* %incdec.ptr, i8** %text.addr, align 8, !dbg !548
  %10 = load i8, i8* %9, align 1, !dbg !549
  %11 = bitcast %struct.regex_t* %p to { i8, i8* }*, !dbg !550
  %12 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %11, i32 0, i32 0, !dbg !550
  %13 = load i8, i8* %12, align 8, !dbg !550
  %14 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %11, i32 0, i32 1, !dbg !550
  %15 = load i8*, i8** %14, align 8, !dbg !550
  %call6 = call i32 @matchone(i8 %13, i8* %15, i8 signext %10), !dbg !550
  %tobool7 = icmp ne i32 %call6, 0, !dbg !550
  br i1 %tobool7, label %if.then8, label %if.end13, !dbg !551

if.then8:                                         ; preds = %land.lhs.true
  %16 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !552
  %17 = load i8*, i8** %text.addr, align 8, !dbg !555
  %18 = load i32*, i32** %matchlength.addr, align 8, !dbg !556
  %call9 = call i32 @matchpattern(%struct.regex_t* %16, i8* %17, i32* %18), !dbg !557
  %tobool10 = icmp ne i32 %call9, 0, !dbg !557
  br i1 %tobool10, label %if.then11, label %if.end12, !dbg !558

if.then11:                                        ; preds = %if.then8
  %19 = load i32*, i32** %matchlength.addr, align 8, !dbg !559
  %20 = load i32, i32* %19, align 4, !dbg !561
  %inc = add nsw i32 %20, 1, !dbg !561
  store i32 %inc, i32* %19, align 4, !dbg !561
  store i32 1, i32* %retval, align 4, !dbg !562
  br label %return, !dbg !562

if.end12:                                         ; preds = %if.then8
  br label %if.end13, !dbg !563

if.end13:                                         ; preds = %if.end12, %land.lhs.true, %if.end3
  store i32 0, i32* %retval, align 4, !dbg !564
  br label %return, !dbg !564

return:                                           ; preds = %if.end13, %if.then11, %if.then2, %if.then
  %21 = load i32, i32* %retval, align 4, !dbg !565
  ret i32 %21, !dbg !565
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchstar(i8 %p.coerce0, i8* %p.coerce1, %struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !566 {
entry:
  %retval = alloca i32, align 4
  %p = alloca %struct.regex_t, align 8
  %pattern.addr = alloca %struct.regex_t*, align 8
  %text.addr = alloca i8*, align 8
  %matchlength.addr = alloca i32*, align 8
  %prelen = alloca i32, align 4
  %prepoint = alloca i8*, align 8
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0
  store i8 %p.coerce0, i8* %1, align 8
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1
  store i8* %p.coerce1, i8** %2, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !567, metadata !DIExpression()), !dbg !568
  store %struct.regex_t* %pattern, %struct.regex_t** %pattern.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t** %pattern.addr, metadata !569, metadata !DIExpression()), !dbg !570
  store i8* %text, i8** %text.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %text.addr, metadata !571, metadata !DIExpression()), !dbg !572
  store i32* %matchlength, i32** %matchlength.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %matchlength.addr, metadata !573, metadata !DIExpression()), !dbg !574
  call void @llvm.dbg.declare(metadata i32* %prelen, metadata !575, metadata !DIExpression()), !dbg !576
  %3 = load i32*, i32** %matchlength.addr, align 8, !dbg !577
  %4 = load i32, i32* %3, align 4, !dbg !578
  store i32 %4, i32* %prelen, align 4, !dbg !576
  call void @llvm.dbg.declare(metadata i8** %prepoint, metadata !579, metadata !DIExpression()), !dbg !580
  %5 = load i8*, i8** %text.addr, align 8, !dbg !581
  store i8* %5, i8** %prepoint, align 8, !dbg !580
  br label %while.cond, !dbg !582

while.cond:                                       ; preds = %while.body, %entry
  %6 = load i8*, i8** %text.addr, align 8, !dbg !583
  %arrayidx = getelementptr inbounds i8, i8* %6, i64 0, !dbg !583
  %7 = load i8, i8* %arrayidx, align 1, !dbg !583
  %conv = sext i8 %7 to i32, !dbg !583
  %cmp = icmp ne i32 %conv, 0, !dbg !584
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !585

land.rhs:                                         ; preds = %while.cond
  %8 = load i8*, i8** %text.addr, align 8, !dbg !586
  %9 = load i8, i8* %8, align 1, !dbg !587
  %10 = bitcast %struct.regex_t* %p to { i8, i8* }*, !dbg !588
  %11 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %10, i32 0, i32 0, !dbg !588
  %12 = load i8, i8* %11, align 8, !dbg !588
  %13 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %10, i32 0, i32 1, !dbg !588
  %14 = load i8*, i8** %13, align 8, !dbg !588
  %call = call i32 @matchone(i8 %12, i8* %14, i8 signext %9), !dbg !588
  %tobool = icmp ne i32 %call, 0, !dbg !585
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %15 = phi i1 [ false, %while.cond ], [ %tobool, %land.rhs ], !dbg !589
  br i1 %15, label %while.body, label %while.end, !dbg !582

while.body:                                       ; preds = %land.end
  %16 = load i8*, i8** %text.addr, align 8, !dbg !590
  %incdec.ptr = getelementptr inbounds i8, i8* %16, i32 1, !dbg !590
  store i8* %incdec.ptr, i8** %text.addr, align 8, !dbg !590
  %17 = load i32*, i32** %matchlength.addr, align 8, !dbg !592
  %18 = load i32, i32* %17, align 4, !dbg !593
  %inc = add nsw i32 %18, 1, !dbg !593
  store i32 %inc, i32* %17, align 4, !dbg !593
  br label %while.cond, !dbg !582, !llvm.loop !594

while.end:                                        ; preds = %land.end
  br label %while.cond2, !dbg !596

while.cond2:                                      ; preds = %if.end, %while.end
  %19 = load i8*, i8** %text.addr, align 8, !dbg !597
  %20 = load i8*, i8** %prepoint, align 8, !dbg !598
  %cmp3 = icmp uge i8* %19, %20, !dbg !599
  br i1 %cmp3, label %while.body5, label %while.end9, !dbg !596

while.body5:                                      ; preds = %while.cond2
  %21 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !600
  %22 = load i8*, i8** %text.addr, align 8, !dbg !603
  %incdec.ptr6 = getelementptr inbounds i8, i8* %22, i32 -1, !dbg !603
  store i8* %incdec.ptr6, i8** %text.addr, align 8, !dbg !603
  %23 = load i32*, i32** %matchlength.addr, align 8, !dbg !604
  %call7 = call i32 @matchpattern(%struct.regex_t* %21, i8* %22, i32* %23), !dbg !605
  %tobool8 = icmp ne i32 %call7, 0, !dbg !605
  br i1 %tobool8, label %if.then, label %if.end, !dbg !606

if.then:                                          ; preds = %while.body5
  store i32 1, i32* %retval, align 4, !dbg !607
  br label %return, !dbg !607

if.end:                                           ; preds = %while.body5
  %24 = load i32*, i32** %matchlength.addr, align 8, !dbg !608
  %25 = load i32, i32* %24, align 4, !dbg !609
  %dec = add nsw i32 %25, -1, !dbg !609
  store i32 %dec, i32* %24, align 4, !dbg !609
  br label %while.cond2, !dbg !596, !llvm.loop !610

while.end9:                                       ; preds = %while.cond2
  %26 = load i32, i32* %prelen, align 4, !dbg !612
  %27 = load i32*, i32** %matchlength.addr, align 8, !dbg !613
  store i32 %26, i32* %27, align 4, !dbg !614
  store i32 0, i32* %retval, align 4, !dbg !615
  br label %return, !dbg !615

return:                                           ; preds = %while.end9, %if.then
  %28 = load i32, i32* %retval, align 4, !dbg !616
  ret i32 %28, !dbg !616
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchplus(i8 %p.coerce0, i8* %p.coerce1, %struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !617 {
entry:
  %retval = alloca i32, align 4
  %p = alloca %struct.regex_t, align 8
  %pattern.addr = alloca %struct.regex_t*, align 8
  %text.addr = alloca i8*, align 8
  %matchlength.addr = alloca i32*, align 8
  %prepoint = alloca i8*, align 8
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0
  store i8 %p.coerce0, i8* %1, align 8
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1
  store i8* %p.coerce1, i8** %2, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !618, metadata !DIExpression()), !dbg !619
  store %struct.regex_t* %pattern, %struct.regex_t** %pattern.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t** %pattern.addr, metadata !620, metadata !DIExpression()), !dbg !621
  store i8* %text, i8** %text.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %text.addr, metadata !622, metadata !DIExpression()), !dbg !623
  store i32* %matchlength, i32** %matchlength.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %matchlength.addr, metadata !624, metadata !DIExpression()), !dbg !625
  call void @llvm.dbg.declare(metadata i8** %prepoint, metadata !626, metadata !DIExpression()), !dbg !627
  %3 = load i8*, i8** %text.addr, align 8, !dbg !628
  store i8* %3, i8** %prepoint, align 8, !dbg !627
  br label %while.cond, !dbg !629

while.cond:                                       ; preds = %while.body, %entry
  %4 = load i8*, i8** %text.addr, align 8, !dbg !630
  %arrayidx = getelementptr inbounds i8, i8* %4, i64 0, !dbg !630
  %5 = load i8, i8* %arrayidx, align 1, !dbg !630
  %conv = sext i8 %5 to i32, !dbg !630
  %cmp = icmp ne i32 %conv, 0, !dbg !631
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !632

land.rhs:                                         ; preds = %while.cond
  %6 = load i8*, i8** %text.addr, align 8, !dbg !633
  %7 = load i8, i8* %6, align 1, !dbg !634
  %8 = bitcast %struct.regex_t* %p to { i8, i8* }*, !dbg !635
  %9 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %8, i32 0, i32 0, !dbg !635
  %10 = load i8, i8* %9, align 8, !dbg !635
  %11 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %8, i32 0, i32 1, !dbg !635
  %12 = load i8*, i8** %11, align 8, !dbg !635
  %call = call i32 @matchone(i8 %10, i8* %12, i8 signext %7), !dbg !635
  %tobool = icmp ne i32 %call, 0, !dbg !632
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %13 = phi i1 [ false, %while.cond ], [ %tobool, %land.rhs ], !dbg !636
  br i1 %13, label %while.body, label %while.end, !dbg !629

while.body:                                       ; preds = %land.end
  %14 = load i8*, i8** %text.addr, align 8, !dbg !637
  %incdec.ptr = getelementptr inbounds i8, i8* %14, i32 1, !dbg !637
  store i8* %incdec.ptr, i8** %text.addr, align 8, !dbg !637
  %15 = load i32*, i32** %matchlength.addr, align 8, !dbg !639
  %16 = load i32, i32* %15, align 4, !dbg !640
  %inc = add nsw i32 %16, 1, !dbg !640
  store i32 %inc, i32* %15, align 4, !dbg !640
  br label %while.cond, !dbg !629, !llvm.loop !641

while.end:                                        ; preds = %land.end
  br label %while.cond2, !dbg !643

while.cond2:                                      ; preds = %if.end, %while.end
  %17 = load i8*, i8** %text.addr, align 8, !dbg !644
  %18 = load i8*, i8** %prepoint, align 8, !dbg !645
  %cmp3 = icmp ugt i8* %17, %18, !dbg !646
  br i1 %cmp3, label %while.body5, label %while.end9, !dbg !643

while.body5:                                      ; preds = %while.cond2
  %19 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !647
  %20 = load i8*, i8** %text.addr, align 8, !dbg !650
  %incdec.ptr6 = getelementptr inbounds i8, i8* %20, i32 -1, !dbg !650
  store i8* %incdec.ptr6, i8** %text.addr, align 8, !dbg !650
  %21 = load i32*, i32** %matchlength.addr, align 8, !dbg !651
  %call7 = call i32 @matchpattern(%struct.regex_t* %19, i8* %20, i32* %21), !dbg !652
  %tobool8 = icmp ne i32 %call7, 0, !dbg !652
  br i1 %tobool8, label %if.then, label %if.end, !dbg !653

if.then:                                          ; preds = %while.body5
  store i32 1, i32* %retval, align 4, !dbg !654
  br label %return, !dbg !654

if.end:                                           ; preds = %while.body5
  %22 = load i32*, i32** %matchlength.addr, align 8, !dbg !655
  %23 = load i32, i32* %22, align 4, !dbg !656
  %dec = add nsw i32 %23, -1, !dbg !656
  store i32 %dec, i32* %22, align 4, !dbg !656
  br label %while.cond2, !dbg !643, !llvm.loop !657

while.end9:                                       ; preds = %while.cond2
  store i32 0, i32* %retval, align 4, !dbg !659
  br label %return, !dbg !659

return:                                           ; preds = %while.end9, %if.then
  %24 = load i32, i32* %retval, align 4, !dbg !660
  ret i32 %24, !dbg !660
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchone(i8 %p.coerce0, i8* %p.coerce1, i8 signext %c) #0 !dbg !661 {
entry:
  %retval = alloca i32, align 4
  %p = alloca %struct.regex_t, align 8
  %c.addr = alloca i8, align 1
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0
  store i8 %p.coerce0, i8* %1, align 8
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1
  store i8* %p.coerce1, i8** %2, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !664, metadata !DIExpression()), !dbg !665
  store i8 %c, i8* %c.addr, align 1
  call void @llvm.dbg.declare(metadata i8* %c.addr, metadata !666, metadata !DIExpression()), !dbg !667
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 0, !dbg !668
  %3 = load i8, i8* %type, align 8, !dbg !668
  %conv = zext i8 %3 to i32, !dbg !669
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
  ], !dbg !670

sw.bb:                                            ; preds = %entry
  %4 = load i8, i8* %c.addr, align 1, !dbg !671
  %call = call i32 @matchdot(i8 signext %4), !dbg !673
  store i32 %call, i32* %retval, align 4, !dbg !674
  br label %return, !dbg !674

sw.bb1:                                           ; preds = %entry
  %5 = load i8, i8* %c.addr, align 1, !dbg !675
  %u = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 1, !dbg !676
  %ccl = bitcast %union.anon* %u to i8**, !dbg !677
  %6 = load i8*, i8** %ccl, align 8, !dbg !677
  %call2 = call i32 @matchcharclass(i8 signext %5, i8* %6), !dbg !678
  store i32 %call2, i32* %retval, align 4, !dbg !679
  br label %return, !dbg !679

sw.bb3:                                           ; preds = %entry
  %7 = load i8, i8* %c.addr, align 1, !dbg !680
  %u4 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 1, !dbg !681
  %ccl5 = bitcast %union.anon* %u4 to i8**, !dbg !682
  %8 = load i8*, i8** %ccl5, align 8, !dbg !682
  %call6 = call i32 @matchcharclass(i8 signext %7, i8* %8), !dbg !683
  %tobool = icmp ne i32 %call6, 0, !dbg !684
  %lnot = xor i1 %tobool, true, !dbg !684
  %lnot.ext = zext i1 %lnot to i32, !dbg !684
  store i32 %lnot.ext, i32* %retval, align 4, !dbg !685
  br label %return, !dbg !685

sw.bb7:                                           ; preds = %entry
  %9 = load i8, i8* %c.addr, align 1, !dbg !686
  %call8 = call i32 @matchdigit(i8 signext %9), !dbg !687
  store i32 %call8, i32* %retval, align 4, !dbg !688
  br label %return, !dbg !688

sw.bb9:                                           ; preds = %entry
  %10 = load i8, i8* %c.addr, align 1, !dbg !689
  %call10 = call i32 @matchdigit(i8 signext %10), !dbg !690
  %tobool11 = icmp ne i32 %call10, 0, !dbg !691
  %lnot12 = xor i1 %tobool11, true, !dbg !691
  %lnot.ext13 = zext i1 %lnot12 to i32, !dbg !691
  store i32 %lnot.ext13, i32* %retval, align 4, !dbg !692
  br label %return, !dbg !692

sw.bb14:                                          ; preds = %entry
  %11 = load i8, i8* %c.addr, align 1, !dbg !693
  %call15 = call i32 @matchalphanum(i8 signext %11), !dbg !694
  store i32 %call15, i32* %retval, align 4, !dbg !695
  br label %return, !dbg !695

sw.bb16:                                          ; preds = %entry
  %12 = load i8, i8* %c.addr, align 1, !dbg !696
  %call17 = call i32 @matchalphanum(i8 signext %12), !dbg !697
  %tobool18 = icmp ne i32 %call17, 0, !dbg !698
  %lnot19 = xor i1 %tobool18, true, !dbg !698
  %lnot.ext20 = zext i1 %lnot19 to i32, !dbg !698
  store i32 %lnot.ext20, i32* %retval, align 4, !dbg !699
  br label %return, !dbg !699

sw.bb21:                                          ; preds = %entry
  %13 = load i8, i8* %c.addr, align 1, !dbg !700
  %call22 = call i32 @matchwhitespace(i8 signext %13), !dbg !701
  store i32 %call22, i32* %retval, align 4, !dbg !702
  br label %return, !dbg !702

sw.bb23:                                          ; preds = %entry
  %14 = load i8, i8* %c.addr, align 1, !dbg !703
  %call24 = call i32 @matchwhitespace(i8 signext %14), !dbg !704
  %tobool25 = icmp ne i32 %call24, 0, !dbg !705
  %lnot26 = xor i1 %tobool25, true, !dbg !705
  %lnot.ext27 = zext i1 %lnot26 to i32, !dbg !705
  store i32 %lnot.ext27, i32* %retval, align 4, !dbg !706
  br label %return, !dbg !706

sw.default:                                       ; preds = %entry
  %u28 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 1, !dbg !707
  %ch = bitcast %union.anon* %u28 to i8*, !dbg !708
  %15 = load i8, i8* %ch, align 8, !dbg !708
  %conv29 = zext i8 %15 to i32, !dbg !709
  %16 = load i8, i8* %c.addr, align 1, !dbg !710
  %conv30 = sext i8 %16 to i32, !dbg !710
  %cmp = icmp eq i32 %conv29, %conv30, !dbg !711
  %conv31 = zext i1 %cmp to i32, !dbg !711
  store i32 %conv31, i32* %retval, align 4, !dbg !712
  br label %return, !dbg !712

return:                                           ; preds = %sw.default, %sw.bb23, %sw.bb21, %sw.bb16, %sw.bb14, %sw.bb9, %sw.bb7, %sw.bb3, %sw.bb1, %sw.bb
  %17 = load i32, i32* %retval, align 4, !dbg !713
  ret i32 %17, !dbg !713
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchdot(i8 signext %c) #0 !dbg !714 {
entry:
  %c.addr = alloca i8, align 1
  store i8 %c, i8* %c.addr, align 1
  call void @llvm.dbg.declare(metadata i8* %c.addr, metadata !717, metadata !DIExpression()), !dbg !718
  %0 = load i8, i8* %c.addr, align 1, !dbg !719
  ret i32 1, !dbg !720
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchcharclass(i8 signext %c, i8* %str) #0 !dbg !721 {
entry:
  %retval = alloca i32, align 4
  %c.addr = alloca i8, align 1
  %str.addr = alloca i8*, align 8
  store i8 %c, i8* %c.addr, align 1
  call void @llvm.dbg.declare(metadata i8* %c.addr, metadata !724, metadata !DIExpression()), !dbg !725
  store i8* %str, i8** %str.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %str.addr, metadata !726, metadata !DIExpression()), !dbg !727
  br label %do.body, !dbg !728

do.body:                                          ; preds = %do.cond, %entry
  %0 = load i8, i8* %c.addr, align 1, !dbg !729
  %1 = load i8*, i8** %str.addr, align 8, !dbg !732
  %call = call i32 @matchrange(i8 signext %0, i8* %1), !dbg !733
  %tobool = icmp ne i32 %call, 0, !dbg !733
  br i1 %tobool, label %if.then, label %if.else, !dbg !734

if.then:                                          ; preds = %do.body
  store i32 1, i32* %retval, align 4, !dbg !735
  br label %return, !dbg !735

if.else:                                          ; preds = %do.body
  %2 = load i8*, i8** %str.addr, align 8, !dbg !737
  %arrayidx = getelementptr inbounds i8, i8* %2, i64 0, !dbg !737
  %3 = load i8, i8* %arrayidx, align 1, !dbg !737
  %conv = sext i8 %3 to i32, !dbg !737
  %cmp = icmp eq i32 %conv, 92, !dbg !739
  br i1 %cmp, label %if.then2, label %if.else16, !dbg !740

if.then2:                                         ; preds = %if.else
  %4 = load i8*, i8** %str.addr, align 8, !dbg !741
  %add.ptr = getelementptr inbounds i8, i8* %4, i64 1, !dbg !741
  store i8* %add.ptr, i8** %str.addr, align 8, !dbg !741
  %5 = load i8, i8* %c.addr, align 1, !dbg !743
  %6 = load i8*, i8** %str.addr, align 8, !dbg !745
  %call3 = call i32 @matchmetachar(i8 signext %5, i8* %6), !dbg !746
  %tobool4 = icmp ne i32 %call3, 0, !dbg !746
  br i1 %tobool4, label %if.then5, label %if.else6, !dbg !747

if.then5:                                         ; preds = %if.then2
  store i32 1, i32* %retval, align 4, !dbg !748
  br label %return, !dbg !748

if.else6:                                         ; preds = %if.then2
  %7 = load i8, i8* %c.addr, align 1, !dbg !750
  %conv7 = sext i8 %7 to i32, !dbg !750
  %8 = load i8*, i8** %str.addr, align 8, !dbg !752
  %arrayidx8 = getelementptr inbounds i8, i8* %8, i64 0, !dbg !752
  %9 = load i8, i8* %arrayidx8, align 1, !dbg !752
  %conv9 = sext i8 %9 to i32, !dbg !752
  %cmp10 = icmp eq i32 %conv7, %conv9, !dbg !753
  br i1 %cmp10, label %land.lhs.true, label %if.end, !dbg !754

land.lhs.true:                                    ; preds = %if.else6
  %10 = load i8, i8* %c.addr, align 1, !dbg !755
  %call12 = call i32 @ismetachar(i8 signext %10), !dbg !756
  %tobool13 = icmp ne i32 %call12, 0, !dbg !756
  br i1 %tobool13, label %if.end, label %if.then14, !dbg !757

if.then14:                                        ; preds = %land.lhs.true
  store i32 1, i32* %retval, align 4, !dbg !758
  br label %return, !dbg !758

if.end:                                           ; preds = %land.lhs.true, %if.else6
  br label %if.end15

if.end15:                                         ; preds = %if.end
  br label %if.end37, !dbg !760

if.else16:                                        ; preds = %if.else
  %11 = load i8, i8* %c.addr, align 1, !dbg !761
  %conv17 = sext i8 %11 to i32, !dbg !761
  %12 = load i8*, i8** %str.addr, align 8, !dbg !763
  %arrayidx18 = getelementptr inbounds i8, i8* %12, i64 0, !dbg !763
  %13 = load i8, i8* %arrayidx18, align 1, !dbg !763
  %conv19 = sext i8 %13 to i32, !dbg !763
  %cmp20 = icmp eq i32 %conv17, %conv19, !dbg !764
  br i1 %cmp20, label %if.then22, label %if.end36, !dbg !765

if.then22:                                        ; preds = %if.else16
  %14 = load i8, i8* %c.addr, align 1, !dbg !766
  %conv23 = sext i8 %14 to i32, !dbg !766
  %cmp24 = icmp eq i32 %conv23, 45, !dbg !769
  br i1 %cmp24, label %if.then26, label %if.else35, !dbg !770

if.then26:                                        ; preds = %if.then22
  %15 = load i8*, i8** %str.addr, align 8, !dbg !771
  %arrayidx27 = getelementptr inbounds i8, i8* %15, i64 -1, !dbg !771
  %16 = load i8, i8* %arrayidx27, align 1, !dbg !771
  %conv28 = sext i8 %16 to i32, !dbg !771
  %cmp29 = icmp eq i32 %conv28, 0, !dbg !773
  br i1 %cmp29, label %lor.end, label %lor.rhs, !dbg !774

lor.rhs:                                          ; preds = %if.then26
  %17 = load i8*, i8** %str.addr, align 8, !dbg !775
  %arrayidx31 = getelementptr inbounds i8, i8* %17, i64 1, !dbg !775
  %18 = load i8, i8* %arrayidx31, align 1, !dbg !775
  %conv32 = sext i8 %18 to i32, !dbg !775
  %cmp33 = icmp eq i32 %conv32, 0, !dbg !776
  br label %lor.end, !dbg !774

lor.end:                                          ; preds = %lor.rhs, %if.then26
  %19 = phi i1 [ true, %if.then26 ], [ %cmp33, %lor.rhs ]
  %lor.ext = zext i1 %19 to i32, !dbg !774
  store i32 %lor.ext, i32* %retval, align 4, !dbg !777
  br label %return, !dbg !777

if.else35:                                        ; preds = %if.then22
  store i32 1, i32* %retval, align 4, !dbg !778
  br label %return, !dbg !778

if.end36:                                         ; preds = %if.else16
  br label %if.end37

if.end37:                                         ; preds = %if.end36, %if.end15
  br label %if.end38

if.end38:                                         ; preds = %if.end37
  br label %do.cond, !dbg !780

do.cond:                                          ; preds = %if.end38
  %20 = load i8*, i8** %str.addr, align 8, !dbg !781
  %incdec.ptr = getelementptr inbounds i8, i8* %20, i32 1, !dbg !781
  store i8* %incdec.ptr, i8** %str.addr, align 8, !dbg !781
  %21 = load i8, i8* %20, align 1, !dbg !782
  %conv39 = sext i8 %21 to i32, !dbg !782
  %cmp40 = icmp ne i32 %conv39, 0, !dbg !783
  br i1 %cmp40, label %do.body, label %do.end, !dbg !780, !llvm.loop !784

do.end:                                           ; preds = %do.cond
  store i32 0, i32* %retval, align 4, !dbg !786
  br label %return, !dbg !786

return:                                           ; preds = %do.end, %if.else35, %lor.end, %if.then14, %if.then5, %if.then
  %22 = load i32, i32* %retval, align 4, !dbg !787
  ret i32 %22, !dbg !787
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchdigit(i8 signext %c) #0 !dbg !788 {
entry:
  %c.addr = alloca i8, align 1
  store i8 %c, i8* %c.addr, align 1
  call void @llvm.dbg.declare(metadata i8* %c.addr, metadata !789, metadata !DIExpression()), !dbg !790
  %call = call i16** @__ctype_b_loc() #6, !dbg !791
  %0 = load i16*, i16** %call, align 8, !dbg !791
  %1 = load i8, i8* %c.addr, align 1, !dbg !791
  %conv = sext i8 %1 to i32, !dbg !791
  %idxprom = sext i32 %conv to i64, !dbg !791
  %arrayidx = getelementptr inbounds i16, i16* %0, i64 %idxprom, !dbg !791
  %2 = load i16, i16* %arrayidx, align 2, !dbg !791
  %conv1 = zext i16 %2 to i32, !dbg !791
  %and = and i32 %conv1, 2048, !dbg !791
  ret i32 %and, !dbg !792
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchalphanum(i8 signext %c) #0 !dbg !793 {
entry:
  %c.addr = alloca i8, align 1
  store i8 %c, i8* %c.addr, align 1
  call void @llvm.dbg.declare(metadata i8* %c.addr, metadata !794, metadata !DIExpression()), !dbg !795
  %0 = load i8, i8* %c.addr, align 1, !dbg !796
  %conv = sext i8 %0 to i32, !dbg !796
  %cmp = icmp eq i32 %conv, 95, !dbg !797
  br i1 %cmp, label %lor.end, label %lor.lhs.false, !dbg !798

lor.lhs.false:                                    ; preds = %entry
  %1 = load i8, i8* %c.addr, align 1, !dbg !799
  %call = call i32 @matchalpha(i8 signext %1), !dbg !800
  %tobool = icmp ne i32 %call, 0, !dbg !800
  br i1 %tobool, label %lor.end, label %lor.rhs, !dbg !801

lor.rhs:                                          ; preds = %lor.lhs.false
  %2 = load i8, i8* %c.addr, align 1, !dbg !802
  %call2 = call i32 @matchdigit(i8 signext %2), !dbg !803
  %tobool3 = icmp ne i32 %call2, 0, !dbg !801
  br label %lor.end, !dbg !801

lor.end:                                          ; preds = %lor.rhs, %lor.lhs.false, %entry
  %3 = phi i1 [ true, %lor.lhs.false ], [ true, %entry ], [ %tobool3, %lor.rhs ]
  %lor.ext = zext i1 %3 to i32, !dbg !801
  ret i32 %lor.ext, !dbg !804
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchwhitespace(i8 signext %c) #0 !dbg !805 {
entry:
  %c.addr = alloca i8, align 1
  store i8 %c, i8* %c.addr, align 1
  call void @llvm.dbg.declare(metadata i8* %c.addr, metadata !806, metadata !DIExpression()), !dbg !807
  %call = call i16** @__ctype_b_loc() #6, !dbg !808
  %0 = load i16*, i16** %call, align 8, !dbg !808
  %1 = load i8, i8* %c.addr, align 1, !dbg !808
  %conv = sext i8 %1 to i32, !dbg !808
  %idxprom = sext i32 %conv to i64, !dbg !808
  %arrayidx = getelementptr inbounds i16, i16* %0, i64 %idxprom, !dbg !808
  %2 = load i16, i16* %arrayidx, align 2, !dbg !808
  %conv1 = zext i16 %2 to i32, !dbg !808
  %and = and i32 %conv1, 8192, !dbg !808
  ret i32 %and, !dbg !809
}

; Function Attrs: nounwind readnone willreturn
declare dso_local i16** @__ctype_b_loc() #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchalpha(i8 signext %c) #0 !dbg !810 {
entry:
  %c.addr = alloca i8, align 1
  store i8 %c, i8* %c.addr, align 1
  call void @llvm.dbg.declare(metadata i8* %c.addr, metadata !811, metadata !DIExpression()), !dbg !812
  %call = call i16** @__ctype_b_loc() #6, !dbg !813
  %0 = load i16*, i16** %call, align 8, !dbg !813
  %1 = load i8, i8* %c.addr, align 1, !dbg !813
  %conv = sext i8 %1 to i32, !dbg !813
  %idxprom = sext i32 %conv to i64, !dbg !813
  %arrayidx = getelementptr inbounds i16, i16* %0, i64 %idxprom, !dbg !813
  %2 = load i16, i16* %arrayidx, align 2, !dbg !813
  %conv1 = zext i16 %2 to i32, !dbg !813
  %and = and i32 %conv1, 1024, !dbg !813
  ret i32 %and, !dbg !814
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchrange(i8 signext %c, i8* %str) #0 !dbg !815 {
entry:
  %c.addr = alloca i8, align 1
  %str.addr = alloca i8*, align 8
  store i8 %c, i8* %c.addr, align 1
  call void @llvm.dbg.declare(metadata i8* %c.addr, metadata !816, metadata !DIExpression()), !dbg !817
  store i8* %str, i8** %str.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %str.addr, metadata !818, metadata !DIExpression()), !dbg !819
  %0 = load i8, i8* %c.addr, align 1, !dbg !820
  %conv = sext i8 %0 to i32, !dbg !820
  %cmp = icmp ne i32 %conv, 45, !dbg !821
  br i1 %cmp, label %land.lhs.true, label %land.end31, !dbg !822

land.lhs.true:                                    ; preds = %entry
  %1 = load i8*, i8** %str.addr, align 8, !dbg !823
  %arrayidx = getelementptr inbounds i8, i8* %1, i64 0, !dbg !823
  %2 = load i8, i8* %arrayidx, align 1, !dbg !823
  %conv2 = sext i8 %2 to i32, !dbg !823
  %cmp3 = icmp ne i32 %conv2, 0, !dbg !824
  br i1 %cmp3, label %land.lhs.true5, label %land.end31, !dbg !825

land.lhs.true5:                                   ; preds = %land.lhs.true
  %3 = load i8*, i8** %str.addr, align 8, !dbg !826
  %arrayidx6 = getelementptr inbounds i8, i8* %3, i64 0, !dbg !826
  %4 = load i8, i8* %arrayidx6, align 1, !dbg !826
  %conv7 = sext i8 %4 to i32, !dbg !826
  %cmp8 = icmp ne i32 %conv7, 45, !dbg !827
  br i1 %cmp8, label %land.lhs.true10, label %land.end31, !dbg !828

land.lhs.true10:                                  ; preds = %land.lhs.true5
  %5 = load i8*, i8** %str.addr, align 8, !dbg !829
  %arrayidx11 = getelementptr inbounds i8, i8* %5, i64 1, !dbg !829
  %6 = load i8, i8* %arrayidx11, align 1, !dbg !829
  %conv12 = sext i8 %6 to i32, !dbg !829
  %cmp13 = icmp eq i32 %conv12, 45, !dbg !830
  br i1 %cmp13, label %land.lhs.true15, label %land.end31, !dbg !831

land.lhs.true15:                                  ; preds = %land.lhs.true10
  %7 = load i8*, i8** %str.addr, align 8, !dbg !832
  %arrayidx16 = getelementptr inbounds i8, i8* %7, i64 2, !dbg !832
  %8 = load i8, i8* %arrayidx16, align 1, !dbg !832
  %conv17 = sext i8 %8 to i32, !dbg !832
  %cmp18 = icmp ne i32 %conv17, 0, !dbg !833
  br i1 %cmp18, label %land.rhs, label %land.end31, !dbg !834

land.rhs:                                         ; preds = %land.lhs.true15
  %9 = load i8, i8* %c.addr, align 1, !dbg !835
  %conv20 = sext i8 %9 to i32, !dbg !835
  %10 = load i8*, i8** %str.addr, align 8, !dbg !836
  %arrayidx21 = getelementptr inbounds i8, i8* %10, i64 0, !dbg !836
  %11 = load i8, i8* %arrayidx21, align 1, !dbg !836
  %conv22 = sext i8 %11 to i32, !dbg !836
  %cmp23 = icmp sge i32 %conv20, %conv22, !dbg !837
  br i1 %cmp23, label %land.rhs25, label %land.end, !dbg !838

land.rhs25:                                       ; preds = %land.rhs
  %12 = load i8, i8* %c.addr, align 1, !dbg !839
  %conv26 = sext i8 %12 to i32, !dbg !839
  %13 = load i8*, i8** %str.addr, align 8, !dbg !840
  %arrayidx27 = getelementptr inbounds i8, i8* %13, i64 2, !dbg !840
  %14 = load i8, i8* %arrayidx27, align 1, !dbg !840
  %conv28 = sext i8 %14 to i32, !dbg !840
  %cmp29 = icmp sle i32 %conv26, %conv28, !dbg !841
  br label %land.end

land.end:                                         ; preds = %land.rhs25, %land.rhs
  %15 = phi i1 [ false, %land.rhs ], [ %cmp29, %land.rhs25 ], !dbg !842
  br label %land.end31

land.end31:                                       ; preds = %land.end, %land.lhs.true15, %land.lhs.true10, %land.lhs.true5, %land.lhs.true, %entry
  %16 = phi i1 [ false, %land.lhs.true15 ], [ false, %land.lhs.true10 ], [ false, %land.lhs.true5 ], [ false, %land.lhs.true ], [ false, %entry ], [ %15, %land.end ], !dbg !842
  %land.ext = zext i1 %16 to i32, !dbg !834
  ret i32 %land.ext, !dbg !843
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchmetachar(i8 signext %c, i8* %str) #0 !dbg !844 {
entry:
  %retval = alloca i32, align 4
  %c.addr = alloca i8, align 1
  %str.addr = alloca i8*, align 8
  store i8 %c, i8* %c.addr, align 1
  call void @llvm.dbg.declare(metadata i8* %c.addr, metadata !845, metadata !DIExpression()), !dbg !846
  store i8* %str, i8** %str.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %str.addr, metadata !847, metadata !DIExpression()), !dbg !848
  %0 = load i8*, i8** %str.addr, align 8, !dbg !849
  %arrayidx = getelementptr inbounds i8, i8* %0, i64 0, !dbg !849
  %1 = load i8, i8* %arrayidx, align 1, !dbg !849
  %conv = sext i8 %1 to i32, !dbg !849
  switch i32 %conv, label %sw.default [
    i32 100, label %sw.bb
    i32 68, label %sw.bb1
    i32 119, label %sw.bb3
    i32 87, label %sw.bb5
    i32 115, label %sw.bb10
    i32 83, label %sw.bb12
  ], !dbg !850

sw.bb:                                            ; preds = %entry
  %2 = load i8, i8* %c.addr, align 1, !dbg !851
  %call = call i32 @matchdigit(i8 signext %2), !dbg !853
  store i32 %call, i32* %retval, align 4, !dbg !854
  br label %return, !dbg !854

sw.bb1:                                           ; preds = %entry
  %3 = load i8, i8* %c.addr, align 1, !dbg !855
  %call2 = call i32 @matchdigit(i8 signext %3), !dbg !856
  %tobool = icmp ne i32 %call2, 0, !dbg !857
  %lnot = xor i1 %tobool, true, !dbg !857
  %lnot.ext = zext i1 %lnot to i32, !dbg !857
  store i32 %lnot.ext, i32* %retval, align 4, !dbg !858
  br label %return, !dbg !858

sw.bb3:                                           ; preds = %entry
  %4 = load i8, i8* %c.addr, align 1, !dbg !859
  %call4 = call i32 @matchalphanum(i8 signext %4), !dbg !860
  store i32 %call4, i32* %retval, align 4, !dbg !861
  br label %return, !dbg !861

sw.bb5:                                           ; preds = %entry
  %5 = load i8, i8* %c.addr, align 1, !dbg !862
  %call6 = call i32 @matchalphanum(i8 signext %5), !dbg !863
  %tobool7 = icmp ne i32 %call6, 0, !dbg !864
  %lnot8 = xor i1 %tobool7, true, !dbg !864
  %lnot.ext9 = zext i1 %lnot8 to i32, !dbg !864
  store i32 %lnot.ext9, i32* %retval, align 4, !dbg !865
  br label %return, !dbg !865

sw.bb10:                                          ; preds = %entry
  %6 = load i8, i8* %c.addr, align 1, !dbg !866
  %call11 = call i32 @matchwhitespace(i8 signext %6), !dbg !867
  store i32 %call11, i32* %retval, align 4, !dbg !868
  br label %return, !dbg !868

sw.bb12:                                          ; preds = %entry
  %7 = load i8, i8* %c.addr, align 1, !dbg !869
  %call13 = call i32 @matchwhitespace(i8 signext %7), !dbg !870
  %tobool14 = icmp ne i32 %call13, 0, !dbg !871
  %lnot15 = xor i1 %tobool14, true, !dbg !871
  %lnot.ext16 = zext i1 %lnot15 to i32, !dbg !871
  store i32 %lnot.ext16, i32* %retval, align 4, !dbg !872
  br label %return, !dbg !872

sw.default:                                       ; preds = %entry
  %8 = load i8, i8* %c.addr, align 1, !dbg !873
  %conv17 = sext i8 %8 to i32, !dbg !873
  %9 = load i8*, i8** %str.addr, align 8, !dbg !874
  %arrayidx18 = getelementptr inbounds i8, i8* %9, i64 0, !dbg !874
  %10 = load i8, i8* %arrayidx18, align 1, !dbg !874
  %conv19 = sext i8 %10 to i32, !dbg !874
  %cmp = icmp eq i32 %conv17, %conv19, !dbg !875
  %conv20 = zext i1 %cmp to i32, !dbg !875
  store i32 %conv20, i32* %retval, align 4, !dbg !876
  br label %return, !dbg !876

return:                                           ; preds = %sw.default, %sw.bb12, %sw.bb10, %sw.bb5, %sw.bb3, %sw.bb1, %sw.bb
  %11 = load i32, i32* %retval, align 4, !dbg !877
  ret i32 %11, !dbg !877
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @ismetachar(i8 signext %c) #0 !dbg !878 {
entry:
  %c.addr = alloca i8, align 1
  store i8 %c, i8* %c.addr, align 1
  call void @llvm.dbg.declare(metadata i8* %c.addr, metadata !879, metadata !DIExpression()), !dbg !880
  %0 = load i8, i8* %c.addr, align 1, !dbg !881
  %conv = sext i8 %0 to i32, !dbg !881
  %cmp = icmp eq i32 %conv, 115, !dbg !882
  br i1 %cmp, label %lor.end, label %lor.lhs.false, !dbg !883

lor.lhs.false:                                    ; preds = %entry
  %1 = load i8, i8* %c.addr, align 1, !dbg !884
  %conv2 = sext i8 %1 to i32, !dbg !884
  %cmp3 = icmp eq i32 %conv2, 83, !dbg !885
  br i1 %cmp3, label %lor.end, label %lor.lhs.false5, !dbg !886

lor.lhs.false5:                                   ; preds = %lor.lhs.false
  %2 = load i8, i8* %c.addr, align 1, !dbg !887
  %conv6 = sext i8 %2 to i32, !dbg !887
  %cmp7 = icmp eq i32 %conv6, 119, !dbg !888
  br i1 %cmp7, label %lor.end, label %lor.lhs.false9, !dbg !889

lor.lhs.false9:                                   ; preds = %lor.lhs.false5
  %3 = load i8, i8* %c.addr, align 1, !dbg !890
  %conv10 = sext i8 %3 to i32, !dbg !890
  %cmp11 = icmp eq i32 %conv10, 87, !dbg !891
  br i1 %cmp11, label %lor.end, label %lor.lhs.false13, !dbg !892

lor.lhs.false13:                                  ; preds = %lor.lhs.false9
  %4 = load i8, i8* %c.addr, align 1, !dbg !893
  %conv14 = sext i8 %4 to i32, !dbg !893
  %cmp15 = icmp eq i32 %conv14, 100, !dbg !894
  br i1 %cmp15, label %lor.end, label %lor.rhs, !dbg !895

lor.rhs:                                          ; preds = %lor.lhs.false13
  %5 = load i8, i8* %c.addr, align 1, !dbg !896
  %conv17 = sext i8 %5 to i32, !dbg !896
  %cmp18 = icmp eq i32 %conv17, 68, !dbg !897
  br label %lor.end, !dbg !895

lor.end:                                          ; preds = %lor.rhs, %lor.lhs.false13, %lor.lhs.false9, %lor.lhs.false5, %lor.lhs.false, %entry
  %6 = phi i1 [ true, %lor.lhs.false13 ], [ true, %lor.lhs.false9 ], [ true, %lor.lhs.false5 ], [ true, %lor.lhs.false ], [ true, %entry ], [ %cmp18, %lor.rhs ]
  %lor.ext = zext i1 %6 to i32, !dbg !895
  ret i32 %lor.ext, !dbg !898
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @re_print(%struct.regex_t* %pattern) #0 !dbg !899 {
entry:
  %pattern.addr = alloca %struct.regex_t*, align 8
  %types = alloca [17 x i8*], align 16
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  %c = alloca i8, align 1
  store %struct.regex_t* %pattern, %struct.regex_t** %pattern.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t** %pattern.addr, metadata !902, metadata !DIExpression()), !dbg !903
  call void @llvm.dbg.declare(metadata [17 x i8*]* %types, metadata !904, metadata !DIExpression()), !dbg !908
  %0 = bitcast [17 x i8*]* %types to i8*, !dbg !908
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 16 %0, i8* align 16 bitcast ([17 x i8*]* @__const.re_print.types to i8*), i64 136, i1 false), !dbg !908
  call void @llvm.dbg.declare(metadata i32* %i, metadata !909, metadata !DIExpression()), !dbg !910
  call void @llvm.dbg.declare(metadata i32* %j, metadata !911, metadata !DIExpression()), !dbg !912
  call void @llvm.dbg.declare(metadata i8* %c, metadata !913, metadata !DIExpression()), !dbg !914
  store i32 0, i32* %i, align 4, !dbg !915
  br label %for.cond, !dbg !917

for.cond:                                         ; preds = %for.inc57, %entry
  %1 = load i32, i32* %i, align 4, !dbg !918
  %cmp = icmp slt i32 %1, 30, !dbg !920
  br i1 %cmp, label %for.body, label %for.end59, !dbg !921

for.body:                                         ; preds = %for.cond
  %2 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !922
  %3 = load i32, i32* %i, align 4, !dbg !925
  %idxprom = sext i32 %3 to i64, !dbg !922
  %arrayidx = getelementptr inbounds %struct.regex_t, %struct.regex_t* %2, i64 %idxprom, !dbg !922
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx, i32 0, i32 0, !dbg !926
  %4 = load i8, i8* %type, align 8, !dbg !926
  %conv = zext i8 %4 to i32, !dbg !922
  %cmp1 = icmp eq i32 %conv, 0, !dbg !927
  br i1 %cmp1, label %if.then, label %if.end, !dbg !928

if.then:                                          ; preds = %for.body
  br label %for.end59, !dbg !929

if.end:                                           ; preds = %for.body
  %5 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !931
  %6 = load i32, i32* %i, align 4, !dbg !932
  %idxprom3 = sext i32 %6 to i64, !dbg !931
  %arrayidx4 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %5, i64 %idxprom3, !dbg !931
  %type5 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx4, i32 0, i32 0, !dbg !933
  %7 = load i8, i8* %type5, align 8, !dbg !933
  %idxprom6 = zext i8 %7 to i64, !dbg !934
  %arrayidx7 = getelementptr inbounds [17 x i8*], [17 x i8*]* %types, i64 0, i64 %idxprom6, !dbg !934
  %8 = load i8*, i8** %arrayidx7, align 8, !dbg !934
  %call = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str.17, i64 0, i64 0), i8* %8), !dbg !935
  %9 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !936
  %10 = load i32, i32* %i, align 4, !dbg !938
  %idxprom8 = sext i32 %10 to i64, !dbg !936
  %arrayidx9 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %9, i64 %idxprom8, !dbg !936
  %type10 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx9, i32 0, i32 0, !dbg !939
  %11 = load i8, i8* %type10, align 8, !dbg !939
  %conv11 = zext i8 %11 to i32, !dbg !936
  %cmp12 = icmp eq i32 %conv11, 8, !dbg !940
  br i1 %cmp12, label %if.then20, label %lor.lhs.false, !dbg !941

lor.lhs.false:                                    ; preds = %if.end
  %12 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !942
  %13 = load i32, i32* %i, align 4, !dbg !943
  %idxprom14 = sext i32 %13 to i64, !dbg !942
  %arrayidx15 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %12, i64 %idxprom14, !dbg !942
  %type16 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx15, i32 0, i32 0, !dbg !944
  %14 = load i8, i8* %type16, align 8, !dbg !944
  %conv17 = zext i8 %14 to i32, !dbg !942
  %cmp18 = icmp eq i32 %conv17, 9, !dbg !945
  br i1 %cmp18, label %if.then20, label %if.else, !dbg !946

if.then20:                                        ; preds = %lor.lhs.false, %if.end
  %call21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.str.18, i64 0, i64 0)), !dbg !947
  store i32 0, i32* %j, align 4, !dbg !949
  br label %for.cond22, !dbg !951

for.cond22:                                       ; preds = %for.inc, %if.then20
  %15 = load i32, i32* %j, align 4, !dbg !952
  %cmp23 = icmp slt i32 %15, 40, !dbg !954
  br i1 %cmp23, label %for.body25, label %for.end, !dbg !955

for.body25:                                       ; preds = %for.cond22
  %16 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !956
  %17 = load i32, i32* %i, align 4, !dbg !958
  %idxprom26 = sext i32 %17 to i64, !dbg !956
  %arrayidx27 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %16, i64 %idxprom26, !dbg !956
  %u = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx27, i32 0, i32 1, !dbg !959
  %ccl = bitcast %union.anon* %u to i8**, !dbg !960
  %18 = load i8*, i8** %ccl, align 8, !dbg !960
  %19 = load i32, i32* %j, align 4, !dbg !961
  %idxprom28 = sext i32 %19 to i64, !dbg !956
  %arrayidx29 = getelementptr inbounds i8, i8* %18, i64 %idxprom28, !dbg !956
  %20 = load i8, i8* %arrayidx29, align 1, !dbg !956
  store i8 %20, i8* %c, align 1, !dbg !962
  %21 = load i8, i8* %c, align 1, !dbg !963
  %conv30 = sext i8 %21 to i32, !dbg !963
  %cmp31 = icmp eq i32 %conv30, 0, !dbg !965
  br i1 %cmp31, label %if.then37, label %lor.lhs.false33, !dbg !966

lor.lhs.false33:                                  ; preds = %for.body25
  %22 = load i8, i8* %c, align 1, !dbg !967
  %conv34 = sext i8 %22 to i32, !dbg !967
  %cmp35 = icmp eq i32 %conv34, 93, !dbg !968
  br i1 %cmp35, label %if.then37, label %if.end38, !dbg !969

if.then37:                                        ; preds = %lor.lhs.false33, %for.body25
  br label %for.end, !dbg !970

if.end38:                                         ; preds = %lor.lhs.false33
  %23 = load i8, i8* %c, align 1, !dbg !972
  %conv39 = sext i8 %23 to i32, !dbg !972
  %call40 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.str.19, i64 0, i64 0), i32 %conv39), !dbg !973
  br label %for.inc, !dbg !974

for.inc:                                          ; preds = %if.end38
  %24 = load i32, i32* %j, align 4, !dbg !975
  %inc = add nsw i32 %24, 1, !dbg !975
  store i32 %inc, i32* %j, align 4, !dbg !975
  br label %for.cond22, !dbg !976, !llvm.loop !977

for.end:                                          ; preds = %if.then37, %for.cond22
  %call41 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str.20, i64 0, i64 0)), !dbg !979
  br label %if.end55, !dbg !980

if.else:                                          ; preds = %lor.lhs.false
  %25 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !981
  %26 = load i32, i32* %i, align 4, !dbg !983
  %idxprom42 = sext i32 %26 to i64, !dbg !981
  %arrayidx43 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %25, i64 %idxprom42, !dbg !981
  %type44 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx43, i32 0, i32 0, !dbg !984
  %27 = load i8, i8* %type44, align 8, !dbg !984
  %conv45 = zext i8 %27 to i32, !dbg !981
  %cmp46 = icmp eq i32 %conv45, 7, !dbg !985
  br i1 %cmp46, label %if.then48, label %if.end54, !dbg !986

if.then48:                                        ; preds = %if.else
  %28 = load %struct.regex_t*, %struct.regex_t** %pattern.addr, align 8, !dbg !987
  %29 = load i32, i32* %i, align 4, !dbg !989
  %idxprom49 = sext i32 %29 to i64, !dbg !987
  %arrayidx50 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %28, i64 %idxprom49, !dbg !987
  %u51 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx50, i32 0, i32 1, !dbg !990
  %ch = bitcast %union.anon* %u51 to i8*, !dbg !991
  %30 = load i8, i8* %ch, align 8, !dbg !991
  %conv52 = zext i8 %30 to i32, !dbg !987
  %call53 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.21, i64 0, i64 0), i32 %conv52), !dbg !992
  br label %if.end54, !dbg !993

if.end54:                                         ; preds = %if.then48, %if.else
  br label %if.end55

if.end55:                                         ; preds = %if.end54, %for.end
  %call56 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str.22, i64 0, i64 0)), !dbg !994
  br label %for.inc57, !dbg !995

for.inc57:                                        ; preds = %if.end55
  %31 = load i32, i32* %i, align 4, !dbg !996
  %inc58 = add nsw i32 %31, 1, !dbg !996
  store i32 %inc58, i32* %i, align 4, !dbg !996
  br label %for.cond, !dbg !997, !llvm.loop !998

for.end59:                                        ; preds = %if.then, %for.cond
  ret void, !dbg !1000
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #3

declare dso_local i32 @printf(i8*, ...) #4

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !1001 {
entry:
  %retval = alloca i32, align 4
  %corpus = alloca [4096 x i8*], align 16
  %pattern_ids = alloca [4096 x i8], align 16
  %expected_matches = alloca [4096 x i32], align 16
  %seed = alloca i32, align 4
  %i = alloca i64, align 8
  %r = alloca i32, align 4
  %pattern_id = alloca i64, align 8
  %should_match = alloca i32, align 4
  %repeats = alloca i64, align 8
  %checksum = alloca i64, align 8
  %i9 = alloca i64, align 8
  %r14 = alloca i32, align 4
  %corpus_id = alloca i64, align 8
  %pattern_id18 = alloca i64, align 8
  %match_length = alloca i32, align 4
  %regex = alloca %struct.regex_t*, align 8
  %match_pos = alloca i32, align 4
  %matched = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  call void @llvm.dbg.declare(metadata [4096 x i8*]* %corpus, metadata !1004, metadata !DIExpression()), !dbg !1008
  call void @llvm.dbg.declare(metadata [4096 x i8]* %pattern_ids, metadata !1009, metadata !DIExpression()), !dbg !1011
  call void @llvm.dbg.declare(metadata [4096 x i32]* %expected_matches, metadata !1012, metadata !DIExpression()), !dbg !1014
  call void @llvm.dbg.declare(metadata i32* %seed, metadata !1015, metadata !DIExpression()), !dbg !1018
  store i32 -1640531527, i32* %seed, align 4, !dbg !1018
  call void @llvm.dbg.declare(metadata i64* %i, metadata !1019, metadata !DIExpression()), !dbg !1021
  store i64 0, i64* %i, align 8, !dbg !1021
  br label %for.cond, !dbg !1022

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i64, i64* %i, align 8, !dbg !1023
  %cmp = icmp ult i64 %0, 4096, !dbg !1025
  br i1 %cmp, label %for.body, label %for.end, !dbg !1026

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %r, metadata !1027, metadata !DIExpression()), !dbg !1029
  %call = call i32 @next_u32(i32* %seed), !dbg !1030
  store i32 %call, i32* %r, align 4, !dbg !1029
  call void @llvm.dbg.declare(metadata i64* %pattern_id, metadata !1031, metadata !DIExpression()), !dbg !1032
  %1 = load i32, i32* %r, align 4, !dbg !1033
  %conv = zext i32 %1 to i64, !dbg !1033
  %rem = urem i64 %conv, 8, !dbg !1034
  store i64 %rem, i64* %pattern_id, align 8, !dbg !1032
  call void @llvm.dbg.declare(metadata i32* %should_match, metadata !1035, metadata !DIExpression()), !dbg !1036
  %2 = load i32, i32* %r, align 4, !dbg !1037
  %shr = lshr i32 %2, 8, !dbg !1038
  %and = and i32 %shr, 1, !dbg !1039
  %cmp1 = icmp ne i32 %and, 0, !dbg !1040
  %conv2 = zext i1 %cmp1 to i32, !dbg !1040
  store i32 %conv2, i32* %should_match, align 4, !dbg !1036
  %3 = load i64, i64* %pattern_id, align 8, !dbg !1041
  %conv3 = trunc i64 %3 to i8, !dbg !1042
  %4 = load i64, i64* %i, align 8, !dbg !1043
  %arrayidx = getelementptr inbounds [4096 x i8], [4096 x i8]* %pattern_ids, i64 0, i64 %4, !dbg !1044
  store i8 %conv3, i8* %arrayidx, align 1, !dbg !1045
  %5 = load i32, i32* %should_match, align 4, !dbg !1046
  %6 = load i64, i64* %i, align 8, !dbg !1047
  %arrayidx4 = getelementptr inbounds [4096 x i32], [4096 x i32]* %expected_matches, i64 0, i64 %6, !dbg !1048
  store i32 %5, i32* %arrayidx4, align 4, !dbg !1049
  %7 = load i32, i32* %should_match, align 4, !dbg !1050
  %tobool = icmp ne i32 %7, 0, !dbg !1050
  br i1 %tobool, label %cond.true, label %cond.false, !dbg !1050

cond.true:                                        ; preds = %for.body
  %8 = load i64, i64* %pattern_id, align 8, !dbg !1051
  %arrayidx5 = getelementptr inbounds [8 x %struct.RegexCase], [8 x %struct.RegexCase]* @k_cases, i64 0, i64 %8, !dbg !1052
  %matching_text = getelementptr inbounds %struct.RegexCase, %struct.RegexCase* %arrayidx5, i32 0, i32 1, !dbg !1053
  %9 = load i8*, i8** %matching_text, align 8, !dbg !1053
  br label %cond.end, !dbg !1050

cond.false:                                       ; preds = %for.body
  %10 = load i64, i64* %pattern_id, align 8, !dbg !1054
  %arrayidx6 = getelementptr inbounds [8 x %struct.RegexCase], [8 x %struct.RegexCase]* @k_cases, i64 0, i64 %10, !dbg !1055
  %failing_text = getelementptr inbounds %struct.RegexCase, %struct.RegexCase* %arrayidx6, i32 0, i32 2, !dbg !1056
  %11 = load i8*, i8** %failing_text, align 8, !dbg !1056
  br label %cond.end, !dbg !1050

cond.end:                                         ; preds = %cond.false, %cond.true
  %cond = phi i8* [ %9, %cond.true ], [ %11, %cond.false ], !dbg !1050
  %12 = load i64, i64* %i, align 8, !dbg !1057
  %arrayidx7 = getelementptr inbounds [4096 x i8*], [4096 x i8*]* %corpus, i64 0, i64 %12, !dbg !1058
  store i8* %cond, i8** %arrayidx7, align 8, !dbg !1059
  br label %for.inc, !dbg !1060

for.inc:                                          ; preds = %cond.end
  %13 = load i64, i64* %i, align 8, !dbg !1061
  %inc = add i64 %13, 1, !dbg !1061
  store i64 %inc, i64* %i, align 8, !dbg !1061
  br label %for.cond, !dbg !1062, !llvm.loop !1063

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i64* %repeats, metadata !1065, metadata !DIExpression()), !dbg !1067
  %call8 = call i64 @read_repeats(), !dbg !1068
  store i64 %call8, i64* %repeats, align 8, !dbg !1067
  call void @llvm.dbg.declare(metadata i64* %checksum, metadata !1069, metadata !DIExpression()), !dbg !1070
  store i64 0, i64* %checksum, align 8, !dbg !1070
  store i32 608135816, i32* %seed, align 4, !dbg !1071
  call void @llvm.dbg.declare(metadata i64* %i9, metadata !1072, metadata !DIExpression()), !dbg !1074
  store i64 0, i64* %i9, align 8, !dbg !1074
  br label %for.cond10, !dbg !1075

for.cond10:                                       ; preds = %for.inc35, %for.end
  %14 = load i64, i64* %i9, align 8, !dbg !1076
  %15 = load i64, i64* %repeats, align 8, !dbg !1078
  %cmp11 = icmp slt i64 %14, %15, !dbg !1079
  br i1 %cmp11, label %for.body13, label %for.end37, !dbg !1080

for.body13:                                       ; preds = %for.cond10
  call void @llvm.dbg.declare(metadata i32* %r14, metadata !1081, metadata !DIExpression()), !dbg !1083
  %call15 = call i32 @next_u32(i32* %seed), !dbg !1084
  store i32 %call15, i32* %r14, align 4, !dbg !1083
  call void @llvm.dbg.declare(metadata i64* %corpus_id, metadata !1085, metadata !DIExpression()), !dbg !1086
  %16 = load i32, i32* %r14, align 4, !dbg !1087
  %and16 = and i32 %16, 4095, !dbg !1088
  %conv17 = zext i32 %and16 to i64, !dbg !1087
  store i64 %conv17, i64* %corpus_id, align 8, !dbg !1086
  call void @llvm.dbg.declare(metadata i64* %pattern_id18, metadata !1089, metadata !DIExpression()), !dbg !1090
  %17 = load i64, i64* %corpus_id, align 8, !dbg !1091
  %arrayidx19 = getelementptr inbounds [4096 x i8], [4096 x i8]* %pattern_ids, i64 0, i64 %17, !dbg !1092
  %18 = load i8, i8* %arrayidx19, align 1, !dbg !1092
  %conv20 = zext i8 %18 to i64, !dbg !1092
  store i64 %conv20, i64* %pattern_id18, align 8, !dbg !1090
  call void @llvm.dbg.declare(metadata i32* %match_length, metadata !1093, metadata !DIExpression()), !dbg !1094
  store i32 0, i32* %match_length, align 4, !dbg !1094
  call void @llvm.dbg.declare(metadata %struct.regex_t** %regex, metadata !1095, metadata !DIExpression()), !dbg !1099
  %19 = load i64, i64* %pattern_id18, align 8, !dbg !1100
  %arrayidx21 = getelementptr inbounds [8 x %struct.RegexCase], [8 x %struct.RegexCase]* @k_cases, i64 0, i64 %19, !dbg !1101
  %pattern = getelementptr inbounds %struct.RegexCase, %struct.RegexCase* %arrayidx21, i32 0, i32 0, !dbg !1102
  %20 = load i8*, i8** %pattern, align 8, !dbg !1102
  %call22 = call %struct.regex_t* @re_compile(i8* %20), !dbg !1103
  store %struct.regex_t* %call22, %struct.regex_t** %regex, align 8, !dbg !1099
  call void @llvm.dbg.declare(metadata i32* %match_pos, metadata !1104, metadata !DIExpression()), !dbg !1105
  %21 = load %struct.regex_t*, %struct.regex_t** %regex, align 8, !dbg !1106
  %22 = load i64, i64* %corpus_id, align 8, !dbg !1107
  %arrayidx23 = getelementptr inbounds [4096 x i8*], [4096 x i8*]* %corpus, i64 0, i64 %22, !dbg !1108
  %23 = load i8*, i8** %arrayidx23, align 8, !dbg !1108
  %call24 = call i32 @re_matchp(%struct.regex_t* %21, i8* %23, i32* %match_length), !dbg !1109
  store i32 %call24, i32* %match_pos, align 4, !dbg !1105
  call void @llvm.dbg.declare(metadata i32* %matched, metadata !1110, metadata !DIExpression()), !dbg !1111
  %24 = load i32, i32* %match_pos, align 4, !dbg !1112
  %cmp25 = icmp sge i32 %24, 0, !dbg !1113
  %conv26 = zext i1 %cmp25 to i32, !dbg !1113
  store i32 %conv26, i32* %matched, align 4, !dbg !1111
  %25 = load i32, i32* %matched, align 4, !dbg !1114
  %26 = load i64, i64* %corpus_id, align 8, !dbg !1115
  %arrayidx27 = getelementptr inbounds [4096 x i32], [4096 x i32]* %expected_matches, i64 0, i64 %26, !dbg !1116
  %27 = load i32, i32* %arrayidx27, align 4, !dbg !1116
  %cmp28 = icmp eq i32 %25, %27, !dbg !1117
  %conv29 = zext i1 %cmp28 to i32, !dbg !1117
  %conv30 = sext i32 %conv29 to i64, !dbg !1118
  %28 = load i64, i64* %checksum, align 8, !dbg !1119
  %add = add i64 %28, %conv30, !dbg !1119
  store i64 %add, i64* %checksum, align 8, !dbg !1119
  %29 = load i32, i32* %match_length, align 4, !dbg !1120
  %add31 = add nsw i32 %29, 1, !dbg !1121
  %conv32 = sext i32 %add31 to i64, !dbg !1122
  %30 = load i64, i64* %pattern_id18, align 8, !dbg !1123
  %add33 = add i64 %30, 3, !dbg !1124
  %mul = mul i64 %conv32, %add33, !dbg !1125
  %31 = load i64, i64* %checksum, align 8, !dbg !1126
  %add34 = add i64 %31, %mul, !dbg !1126
  store i64 %add34, i64* %checksum, align 8, !dbg !1126
  br label %for.inc35, !dbg !1127

for.inc35:                                        ; preds = %for.body13
  %32 = load i64, i64* %i9, align 8, !dbg !1128
  %inc36 = add nsw i64 %32, 1, !dbg !1128
  store i64 %inc36, i64* %i9, align 8, !dbg !1128
  br label %for.cond10, !dbg !1129, !llvm.loop !1130

for.end37:                                        ; preds = %for.cond10
  %33 = load i64, i64* %checksum, align 8, !dbg !1132
  %call38 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.23, i64 0, i64 0), i64 %33), !dbg !1133
  ret i32 0, !dbg !1134
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @next_u32(i32* %state) #0 !dbg !1135 {
entry:
  %state.addr = alloca i32*, align 8
  %x = alloca i32, align 4
  store i32* %state, i32** %state.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %state.addr, metadata !1139, metadata !DIExpression()), !dbg !1140
  call void @llvm.dbg.declare(metadata i32* %x, metadata !1141, metadata !DIExpression()), !dbg !1142
  %0 = load i32*, i32** %state.addr, align 8, !dbg !1143
  %1 = load i32, i32* %0, align 4, !dbg !1144
  store i32 %1, i32* %x, align 4, !dbg !1142
  %2 = load i32, i32* %x, align 4, !dbg !1145
  %shl = shl i32 %2, 13, !dbg !1146
  %3 = load i32, i32* %x, align 4, !dbg !1147
  %xor = xor i32 %3, %shl, !dbg !1147
  store i32 %xor, i32* %x, align 4, !dbg !1147
  %4 = load i32, i32* %x, align 4, !dbg !1148
  %shr = lshr i32 %4, 17, !dbg !1149
  %5 = load i32, i32* %x, align 4, !dbg !1150
  %xor1 = xor i32 %5, %shr, !dbg !1150
  store i32 %xor1, i32* %x, align 4, !dbg !1150
  %6 = load i32, i32* %x, align 4, !dbg !1151
  %shl2 = shl i32 %6, 5, !dbg !1152
  %7 = load i32, i32* %x, align 4, !dbg !1153
  %xor3 = xor i32 %7, %shl2, !dbg !1153
  store i32 %xor3, i32* %x, align 4, !dbg !1153
  %8 = load i32, i32* %x, align 4, !dbg !1154
  %9 = load i32*, i32** %state.addr, align 8, !dbg !1155
  store i32 %8, i32* %9, align 4, !dbg !1156
  %10 = load i32, i32* %x, align 4, !dbg !1157
  ret i32 %10, !dbg !1158
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @read_repeats() #0 !dbg !1159 {
entry:
  %retval = alloca i64, align 8
  %raw = alloca i8*, align 8
  %end = alloca i8*, align 8
  %repeats = alloca i64, align 8
  call void @llvm.dbg.declare(metadata i8** %raw, metadata !1162, metadata !DIExpression()), !dbg !1163
  %call = call i8* @getenv(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @.str.25, i64 0, i64 0)) #7, !dbg !1164
  store i8* %call, i8** %raw, align 8, !dbg !1163
  %0 = load i8*, i8** %raw, align 8, !dbg !1165
  %cmp = icmp eq i8* %0, null, !dbg !1167
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !1168

lor.lhs.false:                                    ; preds = %entry
  %1 = load i8*, i8** %raw, align 8, !dbg !1169
  %arrayidx = getelementptr inbounds i8, i8* %1, i64 0, !dbg !1169
  %2 = load i8, i8* %arrayidx, align 1, !dbg !1169
  %conv = sext i8 %2 to i32, !dbg !1169
  %cmp1 = icmp eq i32 %conv, 0, !dbg !1170
  br i1 %cmp1, label %if.then, label %if.end, !dbg !1171

if.then:                                          ; preds = %lor.lhs.false, %entry
  store i64 2000000, i64* %retval, align 8, !dbg !1172
  br label %return, !dbg !1172

if.end:                                           ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i8** %end, metadata !1174, metadata !DIExpression()), !dbg !1176
  store i8* null, i8** %end, align 8, !dbg !1176
  call void @llvm.dbg.declare(metadata i64* %repeats, metadata !1177, metadata !DIExpression()), !dbg !1178
  %3 = load i8*, i8** %raw, align 8, !dbg !1179
  %call3 = call i64 @strtol(i8* %3, i8** %end, i32 10) #7, !dbg !1180
  store i64 %call3, i64* %repeats, align 8, !dbg !1178
  %4 = load i8*, i8** %end, align 8, !dbg !1181
  %5 = load i8*, i8** %raw, align 8, !dbg !1183
  %cmp4 = icmp eq i8* %4, %5, !dbg !1184
  br i1 %cmp4, label %if.then9, label %lor.lhs.false6, !dbg !1185

lor.lhs.false6:                                   ; preds = %if.end
  %6 = load i64, i64* %repeats, align 8, !dbg !1186
  %cmp7 = icmp sle i64 %6, 0, !dbg !1187
  br i1 %cmp7, label %if.then9, label %if.end10, !dbg !1188

if.then9:                                         ; preds = %lor.lhs.false6, %if.end
  store i64 2000000, i64* %retval, align 8, !dbg !1189
  br label %return, !dbg !1189

if.end10:                                         ; preds = %lor.lhs.false6
  %7 = load i64, i64* %repeats, align 8, !dbg !1191
  store i64 %7, i64* %retval, align 8, !dbg !1192
  br label %return, !dbg !1192

return:                                           ; preds = %if.end10, %if.then9, %if.then
  %8 = load i64, i64* %retval, align 8, !dbg !1193
  ret i64 %8, !dbg !1193
}

; Function Attrs: nounwind
declare dso_local i8* @getenv(i8*) #5

; Function Attrs: nounwind
declare dso_local i64 @strtol(i8*, i8**, i32) #5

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
!113 = !DILocation(line: 73, column: 26, scope: !108)
!114 = !DILocalVariable(name: "text", arg: 2, scope: !108, file: !3, line: 73, type: !19)
!115 = !DILocation(line: 73, column: 47, scope: !108)
!116 = !DILocalVariable(name: "matchlength", arg: 3, scope: !108, file: !3, line: 73, type: !111)
!117 = !DILocation(line: 73, column: 58, scope: !108)
!118 = !DILocation(line: 75, column: 31, scope: !108)
!119 = !DILocation(line: 75, column: 20, scope: !108)
!120 = !DILocation(line: 75, column: 41, scope: !108)
!121 = !DILocation(line: 75, column: 47, scope: !108)
!122 = !DILocation(line: 75, column: 10, scope: !108)
!123 = !DILocation(line: 75, column: 3, scope: !108)
!124 = !DILocalVariable(name: "pattern", arg: 1, scope: !2, file: !3, line: 109, type: !19)
!125 = !DILocation(line: 109, column: 29, scope: !2)
!126 = !DILocalVariable(name: "ccl_bufidx", scope: !2, file: !3, line: 116, type: !60)
!127 = !DILocation(line: 116, column: 7, scope: !2)
!128 = !DILocalVariable(name: "c", scope: !2, file: !3, line: 118, type: !21)
!129 = !DILocation(line: 118, column: 8, scope: !2)
!130 = !DILocalVariable(name: "i", scope: !2, file: !3, line: 119, type: !60)
!131 = !DILocation(line: 119, column: 7, scope: !2)
!132 = !DILocalVariable(name: "j", scope: !2, file: !3, line: 120, type: !60)
!133 = !DILocation(line: 120, column: 7, scope: !2)
!134 = !DILocation(line: 122, column: 3, scope: !2)
!135 = !DILocation(line: 122, column: 10, scope: !2)
!136 = !DILocation(line: 122, column: 18, scope: !2)
!137 = !DILocation(line: 122, column: 21, scope: !2)
!138 = !DILocation(line: 122, column: 29, scope: !2)
!139 = !DILocation(line: 122, column: 33, scope: !2)
!140 = !DILocation(line: 122, column: 34, scope: !2)
!141 = !DILocation(line: 122, column: 37, scope: !2)
!142 = !DILocation(line: 0, scope: !2)
!143 = !DILocation(line: 124, column: 9, scope: !144)
!144 = distinct !DILexicalBlock(scope: !2, file: !3, line: 123, column: 3)
!145 = !DILocation(line: 124, column: 17, scope: !144)
!146 = !DILocation(line: 124, column: 7, scope: !144)
!147 = !DILocation(line: 126, column: 13, scope: !144)
!148 = !DILocation(line: 126, column: 5, scope: !144)
!149 = !DILocation(line: 129, column: 34, scope: !150)
!150 = distinct !DILexicalBlock(scope: !151, file: !3, line: 129, column: 17)
!151 = distinct !DILexicalBlock(scope: !144, file: !3, line: 127, column: 5)
!152 = !DILocation(line: 129, column: 22, scope: !150)
!153 = !DILocation(line: 129, column: 37, scope: !150)
!154 = !DILocation(line: 129, column: 42, scope: !150)
!155 = !DILocation(line: 129, column: 63, scope: !151)
!156 = !DILocation(line: 130, column: 34, scope: !157)
!157 = distinct !DILexicalBlock(scope: !151, file: !3, line: 130, column: 17)
!158 = !DILocation(line: 130, column: 22, scope: !157)
!159 = !DILocation(line: 130, column: 37, scope: !157)
!160 = !DILocation(line: 130, column: 42, scope: !157)
!161 = !DILocation(line: 130, column: 63, scope: !151)
!162 = !DILocation(line: 131, column: 34, scope: !163)
!163 = distinct !DILexicalBlock(scope: !151, file: !3, line: 131, column: 17)
!164 = !DILocation(line: 131, column: 22, scope: !163)
!165 = !DILocation(line: 131, column: 37, scope: !163)
!166 = !DILocation(line: 131, column: 42, scope: !163)
!167 = !DILocation(line: 131, column: 63, scope: !151)
!168 = !DILocation(line: 132, column: 34, scope: !169)
!169 = distinct !DILexicalBlock(scope: !151, file: !3, line: 132, column: 17)
!170 = !DILocation(line: 132, column: 22, scope: !169)
!171 = !DILocation(line: 132, column: 37, scope: !169)
!172 = !DILocation(line: 132, column: 42, scope: !169)
!173 = !DILocation(line: 132, column: 63, scope: !151)
!174 = !DILocation(line: 133, column: 34, scope: !175)
!175 = distinct !DILexicalBlock(scope: !151, file: !3, line: 133, column: 17)
!176 = !DILocation(line: 133, column: 22, scope: !175)
!177 = !DILocation(line: 133, column: 37, scope: !175)
!178 = !DILocation(line: 133, column: 42, scope: !175)
!179 = !DILocation(line: 133, column: 63, scope: !151)
!180 = !DILocation(line: 134, column: 34, scope: !181)
!181 = distinct !DILexicalBlock(scope: !151, file: !3, line: 134, column: 17)
!182 = !DILocation(line: 134, column: 22, scope: !181)
!183 = !DILocation(line: 134, column: 37, scope: !181)
!184 = !DILocation(line: 134, column: 42, scope: !181)
!185 = !DILocation(line: 134, column: 63, scope: !151)
!186 = !DILocation(line: 140, column: 13, scope: !187)
!187 = distinct !DILexicalBlock(scope: !188, file: !3, line: 140, column: 13)
!188 = distinct !DILexicalBlock(scope: !151, file: !3, line: 139, column: 7)
!189 = !DILocation(line: 140, column: 21, scope: !187)
!190 = !DILocation(line: 140, column: 22, scope: !187)
!191 = !DILocation(line: 140, column: 26, scope: !187)
!192 = !DILocation(line: 140, column: 13, scope: !188)
!193 = !DILocation(line: 143, column: 13, scope: !194)
!194 = distinct !DILexicalBlock(scope: !187, file: !3, line: 141, column: 9)
!195 = !DILocation(line: 145, column: 19, scope: !194)
!196 = !DILocation(line: 145, column: 27, scope: !194)
!197 = !DILocation(line: 145, column: 11, scope: !194)
!198 = !DILocation(line: 148, column: 40, scope: !199)
!199 = distinct !DILexicalBlock(scope: !200, file: !3, line: 148, column: 23)
!200 = distinct !DILexicalBlock(scope: !194, file: !3, line: 146, column: 11)
!201 = !DILocation(line: 148, column: 28, scope: !199)
!202 = !DILocation(line: 148, column: 43, scope: !199)
!203 = !DILocation(line: 148, column: 48, scope: !199)
!204 = !DILocation(line: 148, column: 70, scope: !200)
!205 = !DILocation(line: 149, column: 40, scope: !206)
!206 = distinct !DILexicalBlock(scope: !200, file: !3, line: 149, column: 23)
!207 = !DILocation(line: 149, column: 28, scope: !206)
!208 = !DILocation(line: 149, column: 43, scope: !206)
!209 = !DILocation(line: 149, column: 48, scope: !206)
!210 = !DILocation(line: 149, column: 70, scope: !200)
!211 = !DILocation(line: 150, column: 40, scope: !212)
!212 = distinct !DILexicalBlock(scope: !200, file: !3, line: 150, column: 23)
!213 = !DILocation(line: 150, column: 28, scope: !212)
!214 = !DILocation(line: 150, column: 43, scope: !212)
!215 = !DILocation(line: 150, column: 48, scope: !212)
!216 = !DILocation(line: 150, column: 70, scope: !200)
!217 = !DILocation(line: 151, column: 40, scope: !218)
!218 = distinct !DILexicalBlock(scope: !200, file: !3, line: 151, column: 23)
!219 = !DILocation(line: 151, column: 28, scope: !218)
!220 = !DILocation(line: 151, column: 43, scope: !218)
!221 = !DILocation(line: 151, column: 48, scope: !218)
!222 = !DILocation(line: 151, column: 70, scope: !200)
!223 = !DILocation(line: 152, column: 40, scope: !224)
!224 = distinct !DILexicalBlock(scope: !200, file: !3, line: 152, column: 23)
!225 = !DILocation(line: 152, column: 28, scope: !224)
!226 = !DILocation(line: 152, column: 43, scope: !224)
!227 = !DILocation(line: 152, column: 48, scope: !224)
!228 = !DILocation(line: 152, column: 70, scope: !200)
!229 = !DILocation(line: 153, column: 40, scope: !230)
!230 = distinct !DILexicalBlock(scope: !200, file: !3, line: 153, column: 23)
!231 = !DILocation(line: 153, column: 28, scope: !230)
!232 = !DILocation(line: 153, column: 43, scope: !230)
!233 = !DILocation(line: 153, column: 48, scope: !230)
!234 = !DILocation(line: 153, column: 70, scope: !200)
!235 = !DILocation(line: 158, column: 27, scope: !236)
!236 = distinct !DILexicalBlock(scope: !200, file: !3, line: 157, column: 13)
!237 = !DILocation(line: 158, column: 15, scope: !236)
!238 = !DILocation(line: 158, column: 30, scope: !236)
!239 = !DILocation(line: 158, column: 35, scope: !236)
!240 = !DILocation(line: 159, column: 37, scope: !236)
!241 = !DILocation(line: 159, column: 45, scope: !236)
!242 = !DILocation(line: 159, column: 27, scope: !236)
!243 = !DILocation(line: 159, column: 15, scope: !236)
!244 = !DILocation(line: 159, column: 30, scope: !236)
!245 = !DILocation(line: 159, column: 32, scope: !236)
!246 = !DILocation(line: 159, column: 35, scope: !236)
!247 = !DILocation(line: 160, column: 15, scope: !200)
!248 = !DILocation(line: 162, column: 9, scope: !194)
!249 = !DILocation(line: 171, column: 9, scope: !151)
!250 = !DILocalVariable(name: "buf_begin", scope: !251, file: !3, line: 177, type: !60)
!251 = distinct !DILexicalBlock(scope: !151, file: !3, line: 175, column: 7)
!252 = !DILocation(line: 177, column: 13, scope: !251)
!253 = !DILocation(line: 177, column: 25, scope: !251)
!254 = !DILocation(line: 180, column: 13, scope: !255)
!255 = distinct !DILexicalBlock(scope: !251, file: !3, line: 180, column: 13)
!256 = !DILocation(line: 180, column: 21, scope: !255)
!257 = !DILocation(line: 180, column: 22, scope: !255)
!258 = !DILocation(line: 180, column: 26, scope: !255)
!259 = !DILocation(line: 180, column: 13, scope: !251)
!260 = !DILocation(line: 182, column: 23, scope: !261)
!261 = distinct !DILexicalBlock(scope: !255, file: !3, line: 181, column: 9)
!262 = !DILocation(line: 182, column: 11, scope: !261)
!263 = !DILocation(line: 182, column: 26, scope: !261)
!264 = !DILocation(line: 182, column: 31, scope: !261)
!265 = !DILocation(line: 183, column: 13, scope: !261)
!266 = !DILocation(line: 184, column: 15, scope: !267)
!267 = distinct !DILexicalBlock(scope: !261, file: !3, line: 184, column: 15)
!268 = !DILocation(line: 184, column: 23, scope: !267)
!269 = !DILocation(line: 184, column: 24, scope: !267)
!270 = !DILocation(line: 184, column: 28, scope: !267)
!271 = !DILocation(line: 184, column: 15, scope: !261)
!272 = !DILocation(line: 186, column: 13, scope: !273)
!273 = distinct !DILexicalBlock(scope: !267, file: !3, line: 185, column: 11)
!274 = !DILocation(line: 188, column: 9, scope: !261)
!275 = !DILocation(line: 191, column: 23, scope: !276)
!276 = distinct !DILexicalBlock(scope: !255, file: !3, line: 190, column: 9)
!277 = !DILocation(line: 191, column: 11, scope: !276)
!278 = !DILocation(line: 191, column: 26, scope: !276)
!279 = !DILocation(line: 191, column: 31, scope: !276)
!280 = !DILocation(line: 195, column: 9, scope: !251)
!281 = !DILocation(line: 195, column: 21, scope: !251)
!282 = !DILocation(line: 195, column: 29, scope: !251)
!283 = !DILocation(line: 195, column: 34, scope: !251)
!284 = !DILocation(line: 196, column: 17, scope: !251)
!285 = !DILocation(line: 196, column: 21, scope: !251)
!286 = !DILocation(line: 196, column: 29, scope: !251)
!287 = !DILocation(line: 196, column: 34, scope: !251)
!288 = !DILocation(line: 0, scope: !251)
!289 = !DILocation(line: 198, column: 15, scope: !290)
!290 = distinct !DILexicalBlock(scope: !291, file: !3, line: 198, column: 15)
!291 = distinct !DILexicalBlock(scope: !251, file: !3, line: 197, column: 9)
!292 = !DILocation(line: 198, column: 23, scope: !290)
!293 = !DILocation(line: 198, column: 26, scope: !290)
!294 = !DILocation(line: 198, column: 15, scope: !291)
!295 = !DILocation(line: 200, column: 17, scope: !296)
!296 = distinct !DILexicalBlock(scope: !297, file: !3, line: 200, column: 17)
!297 = distinct !DILexicalBlock(scope: !290, file: !3, line: 199, column: 11)
!298 = !DILocation(line: 200, column: 28, scope: !296)
!299 = !DILocation(line: 200, column: 17, scope: !297)
!300 = !DILocation(line: 203, column: 15, scope: !301)
!301 = distinct !DILexicalBlock(scope: !296, file: !3, line: 201, column: 13)
!302 = !DILocation(line: 205, column: 17, scope: !303)
!303 = distinct !DILexicalBlock(scope: !297, file: !3, line: 205, column: 17)
!304 = !DILocation(line: 205, column: 25, scope: !303)
!305 = !DILocation(line: 205, column: 26, scope: !303)
!306 = !DILocation(line: 205, column: 30, scope: !303)
!307 = !DILocation(line: 205, column: 17, scope: !297)
!308 = !DILocation(line: 207, column: 15, scope: !309)
!309 = distinct !DILexicalBlock(scope: !303, file: !3, line: 206, column: 13)
!310 = !DILocation(line: 209, column: 37, scope: !297)
!311 = !DILocation(line: 209, column: 46, scope: !297)
!312 = !DILocation(line: 209, column: 31, scope: !297)
!313 = !DILocation(line: 209, column: 13, scope: !297)
!314 = !DILocation(line: 209, column: 35, scope: !297)
!315 = !DILocation(line: 210, column: 11, scope: !297)
!316 = !DILocation(line: 211, column: 20, scope: !317)
!317 = distinct !DILexicalBlock(scope: !290, file: !3, line: 211, column: 20)
!318 = !DILocation(line: 211, column: 31, scope: !317)
!319 = !DILocation(line: 211, column: 20, scope: !290)
!320 = !DILocation(line: 214, column: 15, scope: !321)
!321 = distinct !DILexicalBlock(scope: !317, file: !3, line: 212, column: 11)
!322 = !DILocation(line: 216, column: 35, scope: !291)
!323 = !DILocation(line: 216, column: 43, scope: !291)
!324 = !DILocation(line: 216, column: 29, scope: !291)
!325 = !DILocation(line: 216, column: 11, scope: !291)
!326 = !DILocation(line: 216, column: 33, scope: !291)
!327 = distinct !{!327, !280, !328, !329}
!328 = !DILocation(line: 217, column: 9, scope: !251)
!329 = !{!"llvm.loop.mustprogress"}
!330 = !DILocation(line: 218, column: 13, scope: !331)
!331 = distinct !DILexicalBlock(scope: !251, file: !3, line: 218, column: 13)
!332 = !DILocation(line: 218, column: 24, scope: !331)
!333 = !DILocation(line: 218, column: 13, scope: !251)
!334 = !DILocation(line: 222, column: 13, scope: !335)
!335 = distinct !DILexicalBlock(scope: !331, file: !3, line: 219, column: 9)
!336 = !DILocation(line: 225, column: 27, scope: !251)
!337 = !DILocation(line: 225, column: 9, scope: !251)
!338 = !DILocation(line: 225, column: 31, scope: !251)
!339 = !DILocation(line: 226, column: 41, scope: !251)
!340 = !DILocation(line: 226, column: 33, scope: !251)
!341 = !DILocation(line: 226, column: 21, scope: !251)
!342 = !DILocation(line: 226, column: 9, scope: !251)
!343 = !DILocation(line: 226, column: 24, scope: !251)
!344 = !DILocation(line: 226, column: 26, scope: !251)
!345 = !DILocation(line: 226, column: 30, scope: !251)
!346 = !DILocation(line: 227, column: 9, scope: !151)
!347 = !DILocation(line: 232, column: 21, scope: !348)
!348 = distinct !DILexicalBlock(scope: !151, file: !3, line: 231, column: 7)
!349 = !DILocation(line: 232, column: 9, scope: !348)
!350 = !DILocation(line: 232, column: 24, scope: !348)
!351 = !DILocation(line: 232, column: 29, scope: !348)
!352 = !DILocation(line: 233, column: 31, scope: !348)
!353 = !DILocation(line: 233, column: 21, scope: !348)
!354 = !DILocation(line: 233, column: 9, scope: !348)
!355 = !DILocation(line: 233, column: 24, scope: !348)
!356 = !DILocation(line: 233, column: 26, scope: !348)
!357 = !DILocation(line: 233, column: 29, scope: !348)
!358 = !DILocation(line: 234, column: 9, scope: !151)
!359 = !DILocation(line: 237, column: 9, scope: !360)
!360 = distinct !DILexicalBlock(scope: !144, file: !3, line: 237, column: 9)
!361 = !DILocation(line: 237, column: 17, scope: !360)
!362 = !DILocation(line: 237, column: 20, scope: !360)
!363 = !DILocation(line: 237, column: 9, scope: !144)
!364 = !DILocation(line: 239, column: 7, scope: !365)
!365 = distinct !DILexicalBlock(scope: !360, file: !3, line: 238, column: 5)
!366 = !DILocation(line: 242, column: 7, scope: !144)
!367 = !DILocation(line: 243, column: 7, scope: !144)
!368 = distinct !{!368, !134, !369, !329}
!369 = !DILocation(line: 244, column: 3, scope: !2)
!370 = !DILocation(line: 246, column: 15, scope: !2)
!371 = !DILocation(line: 246, column: 3, scope: !2)
!372 = !DILocation(line: 246, column: 18, scope: !2)
!373 = !DILocation(line: 246, column: 23, scope: !2)
!374 = !DILocation(line: 248, column: 3, scope: !2)
!375 = !DILocation(line: 249, column: 1, scope: !2)
!376 = distinct !DISubprogram(name: "re_matchp", scope: !3, file: !3, line: 78, type: !377, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !22, retainedNodes: !68)
!377 = !DISubroutineType(types: !378)
!378 = !{!60, !6, !19, !111}
!379 = !DILocalVariable(name: "pattern", arg: 1, scope: !376, file: !3, line: 78, type: !6)
!380 = !DILocation(line: 78, column: 20, scope: !376)
!381 = !DILocalVariable(name: "text", arg: 2, scope: !376, file: !3, line: 78, type: !19)
!382 = !DILocation(line: 78, column: 41, scope: !376)
!383 = !DILocalVariable(name: "matchlength", arg: 3, scope: !376, file: !3, line: 78, type: !111)
!384 = !DILocation(line: 78, column: 52, scope: !376)
!385 = !DILocation(line: 80, column: 4, scope: !376)
!386 = !DILocation(line: 80, column: 16, scope: !376)
!387 = !DILocation(line: 81, column: 7, scope: !388)
!388 = distinct !DILexicalBlock(scope: !376, file: !3, line: 81, column: 7)
!389 = !DILocation(line: 81, column: 15, scope: !388)
!390 = !DILocation(line: 81, column: 7, scope: !376)
!391 = !DILocation(line: 83, column: 9, scope: !392)
!392 = distinct !DILexicalBlock(scope: !393, file: !3, line: 83, column: 9)
!393 = distinct !DILexicalBlock(scope: !388, file: !3, line: 82, column: 3)
!394 = !DILocation(line: 83, column: 20, scope: !392)
!395 = !DILocation(line: 83, column: 25, scope: !392)
!396 = !DILocation(line: 83, column: 9, scope: !393)
!397 = !DILocation(line: 85, column: 30, scope: !398)
!398 = distinct !DILexicalBlock(scope: !392, file: !3, line: 84, column: 5)
!399 = !DILocation(line: 85, column: 42, scope: !398)
!400 = !DILocation(line: 85, column: 48, scope: !398)
!401 = !DILocation(line: 85, column: 16, scope: !398)
!402 = !DILocation(line: 85, column: 15, scope: !398)
!403 = !DILocation(line: 85, column: 7, scope: !398)
!404 = !DILocalVariable(name: "idx", scope: !405, file: !3, line: 89, type: !60)
!405 = distinct !DILexicalBlock(scope: !392, file: !3, line: 88, column: 5)
!406 = !DILocation(line: 89, column: 11, scope: !405)
!407 = !DILocation(line: 91, column: 7, scope: !405)
!408 = !DILocation(line: 93, column: 13, scope: !409)
!409 = distinct !DILexicalBlock(scope: !405, file: !3, line: 92, column: 7)
!410 = !DILocation(line: 95, column: 26, scope: !411)
!411 = distinct !DILexicalBlock(scope: !409, file: !3, line: 95, column: 13)
!412 = !DILocation(line: 95, column: 35, scope: !411)
!413 = !DILocation(line: 95, column: 41, scope: !411)
!414 = !DILocation(line: 95, column: 13, scope: !411)
!415 = !DILocation(line: 95, column: 13, scope: !409)
!416 = !DILocation(line: 97, column: 15, scope: !417)
!417 = distinct !DILexicalBlock(scope: !418, file: !3, line: 97, column: 15)
!418 = distinct !DILexicalBlock(scope: !411, file: !3, line: 96, column: 9)
!419 = !DILocation(line: 97, column: 23, scope: !417)
!420 = !DILocation(line: 97, column: 15, scope: !418)
!421 = !DILocation(line: 98, column: 13, scope: !417)
!422 = !DILocation(line: 100, column: 18, scope: !418)
!423 = !DILocation(line: 100, column: 11, scope: !418)
!424 = !DILocation(line: 102, column: 7, scope: !409)
!425 = !DILocation(line: 103, column: 19, scope: !405)
!426 = !DILocation(line: 103, column: 14, scope: !405)
!427 = !DILocation(line: 103, column: 22, scope: !405)
!428 = distinct !{!428, !407, !429, !329}
!429 = !DILocation(line: 103, column: 29, scope: !405)
!430 = !DILocation(line: 105, column: 3, scope: !393)
!431 = !DILocation(line: 106, column: 3, scope: !376)
!432 = !DILocation(line: 107, column: 1, scope: !376)
!433 = distinct !DISubprogram(name: "matchpattern", scope: !3, file: !3, line: 493, type: !434, scopeLine: 494, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!434 = !DISubroutineType(types: !435)
!435 = !{!60, !436, !19, !111}
!436 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!437 = !DILocalVariable(name: "pattern", arg: 1, scope: !433, file: !3, line: 493, type: !436)
!438 = !DILocation(line: 493, column: 34, scope: !433)
!439 = !DILocalVariable(name: "text", arg: 2, scope: !433, file: !3, line: 493, type: !19)
!440 = !DILocation(line: 493, column: 55, scope: !433)
!441 = !DILocalVariable(name: "matchlength", arg: 3, scope: !433, file: !3, line: 493, type: !111)
!442 = !DILocation(line: 493, column: 66, scope: !433)
!443 = !DILocalVariable(name: "pre", scope: !433, file: !3, line: 495, type: !60)
!444 = !DILocation(line: 495, column: 7, scope: !433)
!445 = !DILocation(line: 495, column: 14, scope: !433)
!446 = !DILocation(line: 495, column: 13, scope: !433)
!447 = !DILocation(line: 496, column: 3, scope: !433)
!448 = !DILocation(line: 498, column: 10, scope: !449)
!449 = distinct !DILexicalBlock(scope: !450, file: !3, line: 498, column: 9)
!450 = distinct !DILexicalBlock(scope: !433, file: !3, line: 497, column: 3)
!451 = !DILocation(line: 498, column: 21, scope: !449)
!452 = !DILocation(line: 498, column: 26, scope: !449)
!453 = !DILocation(line: 498, column: 37, scope: !449)
!454 = !DILocation(line: 498, column: 41, scope: !449)
!455 = !DILocation(line: 498, column: 52, scope: !449)
!456 = !DILocation(line: 498, column: 57, scope: !449)
!457 = !DILocation(line: 498, column: 9, scope: !450)
!458 = !DILocation(line: 500, column: 28, scope: !459)
!459 = distinct !DILexicalBlock(scope: !449, file: !3, line: 499, column: 5)
!460 = !DILocation(line: 500, column: 41, scope: !459)
!461 = !DILocation(line: 500, column: 53, scope: !459)
!462 = !DILocation(line: 500, column: 59, scope: !459)
!463 = !DILocation(line: 500, column: 14, scope: !459)
!464 = !DILocation(line: 500, column: 7, scope: !459)
!465 = !DILocation(line: 502, column: 14, scope: !466)
!466 = distinct !DILexicalBlock(scope: !449, file: !3, line: 502, column: 14)
!467 = !DILocation(line: 502, column: 25, scope: !466)
!468 = !DILocation(line: 502, column: 30, scope: !466)
!469 = !DILocation(line: 502, column: 14, scope: !449)
!470 = !DILocation(line: 504, column: 24, scope: !471)
!471 = distinct !DILexicalBlock(scope: !466, file: !3, line: 503, column: 5)
!472 = !DILocation(line: 504, column: 37, scope: !471)
!473 = !DILocation(line: 504, column: 49, scope: !471)
!474 = !DILocation(line: 504, column: 55, scope: !471)
!475 = !DILocation(line: 504, column: 14, scope: !471)
!476 = !DILocation(line: 504, column: 7, scope: !471)
!477 = !DILocation(line: 506, column: 14, scope: !478)
!478 = distinct !DILexicalBlock(scope: !466, file: !3, line: 506, column: 14)
!479 = !DILocation(line: 506, column: 25, scope: !478)
!480 = !DILocation(line: 506, column: 30, scope: !478)
!481 = !DILocation(line: 506, column: 14, scope: !466)
!482 = !DILocation(line: 508, column: 24, scope: !483)
!483 = distinct !DILexicalBlock(scope: !478, file: !3, line: 507, column: 5)
!484 = !DILocation(line: 508, column: 37, scope: !483)
!485 = !DILocation(line: 508, column: 49, scope: !483)
!486 = !DILocation(line: 508, column: 55, scope: !483)
!487 = !DILocation(line: 508, column: 14, scope: !483)
!488 = !DILocation(line: 508, column: 7, scope: !483)
!489 = !DILocation(line: 510, column: 15, scope: !490)
!490 = distinct !DILexicalBlock(scope: !478, file: !3, line: 510, column: 14)
!491 = !DILocation(line: 510, column: 26, scope: !490)
!492 = !DILocation(line: 510, column: 31, scope: !490)
!493 = !DILocation(line: 510, column: 39, scope: !490)
!494 = !DILocation(line: 510, column: 42, scope: !490)
!495 = !DILocation(line: 510, column: 53, scope: !490)
!496 = !DILocation(line: 510, column: 58, scope: !490)
!497 = !DILocation(line: 510, column: 14, scope: !478)
!498 = !DILocation(line: 512, column: 15, scope: !499)
!499 = distinct !DILexicalBlock(scope: !490, file: !3, line: 511, column: 5)
!500 = !DILocation(line: 512, column: 23, scope: !499)
!501 = !DILocation(line: 512, column: 7, scope: !499)
!502 = !DILocation(line: 520, column: 5, scope: !450)
!503 = !DILocation(line: 520, column: 17, scope: !450)
!504 = !DILocation(line: 521, column: 3, scope: !450)
!505 = !DILocation(line: 522, column: 11, scope: !433)
!506 = !DILocation(line: 522, column: 19, scope: !433)
!507 = !DILocation(line: 522, column: 28, scope: !433)
!508 = !DILocation(line: 522, column: 48, scope: !433)
!509 = !DILocation(line: 522, column: 57, scope: !433)
!510 = !DILocation(line: 522, column: 52, scope: !433)
!511 = !DILocation(line: 522, column: 31, scope: !433)
!512 = !DILocation(line: 0, scope: !433)
!513 = distinct !{!513, !447, !514, !329}
!514 = !DILocation(line: 522, column: 60, scope: !433)
!515 = !DILocation(line: 524, column: 18, scope: !433)
!516 = !DILocation(line: 524, column: 4, scope: !433)
!517 = !DILocation(line: 524, column: 16, scope: !433)
!518 = !DILocation(line: 525, column: 3, scope: !433)
!519 = !DILocation(line: 526, column: 1, scope: !433)
!520 = distinct !DISubprogram(name: "matchquestion", scope: !3, file: !3, line: 438, type: !521, scopeLine: 439, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!521 = !DISubroutineType(types: !522)
!522 = !{!60, !70, !436, !19, !111}
!523 = !DILocalVariable(name: "p", arg: 1, scope: !520, file: !3, line: 438, type: !70)
!524 = !DILocation(line: 438, column: 34, scope: !520)
!525 = !DILocalVariable(name: "pattern", arg: 2, scope: !520, file: !3, line: 438, type: !436)
!526 = !DILocation(line: 438, column: 46, scope: !520)
!527 = !DILocalVariable(name: "text", arg: 3, scope: !520, file: !3, line: 438, type: !19)
!528 = !DILocation(line: 438, column: 67, scope: !520)
!529 = !DILocalVariable(name: "matchlength", arg: 4, scope: !520, file: !3, line: 438, type: !111)
!530 = !DILocation(line: 438, column: 78, scope: !520)
!531 = !DILocation(line: 440, column: 9, scope: !532)
!532 = distinct !DILexicalBlock(scope: !520, file: !3, line: 440, column: 7)
!533 = !DILocation(line: 440, column: 7, scope: !532)
!534 = !DILocation(line: 440, column: 14, scope: !532)
!535 = !DILocation(line: 440, column: 7, scope: !520)
!536 = !DILocation(line: 441, column: 5, scope: !532)
!537 = !DILocation(line: 442, column: 20, scope: !538)
!538 = distinct !DILexicalBlock(scope: !520, file: !3, line: 442, column: 7)
!539 = !DILocation(line: 442, column: 29, scope: !538)
!540 = !DILocation(line: 442, column: 35, scope: !538)
!541 = !DILocation(line: 442, column: 7, scope: !538)
!542 = !DILocation(line: 442, column: 7, scope: !520)
!543 = !DILocation(line: 443, column: 7, scope: !538)
!544 = !DILocation(line: 444, column: 8, scope: !545)
!545 = distinct !DILexicalBlock(scope: !520, file: !3, line: 444, column: 7)
!546 = !DILocation(line: 444, column: 7, scope: !545)
!547 = !DILocation(line: 444, column: 13, scope: !545)
!548 = !DILocation(line: 444, column: 33, scope: !545)
!549 = !DILocation(line: 444, column: 28, scope: !545)
!550 = !DILocation(line: 444, column: 16, scope: !545)
!551 = !DILocation(line: 444, column: 7, scope: !520)
!552 = !DILocation(line: 446, column: 22, scope: !553)
!553 = distinct !DILexicalBlock(scope: !554, file: !3, line: 446, column: 9)
!554 = distinct !DILexicalBlock(scope: !545, file: !3, line: 445, column: 3)
!555 = !DILocation(line: 446, column: 31, scope: !553)
!556 = !DILocation(line: 446, column: 37, scope: !553)
!557 = !DILocation(line: 446, column: 9, scope: !553)
!558 = !DILocation(line: 446, column: 9, scope: !554)
!559 = !DILocation(line: 448, column: 9, scope: !560)
!560 = distinct !DILexicalBlock(scope: !553, file: !3, line: 447, column: 5)
!561 = !DILocation(line: 448, column: 21, scope: !560)
!562 = !DILocation(line: 449, column: 7, scope: !560)
!563 = !DILocation(line: 451, column: 3, scope: !554)
!564 = !DILocation(line: 452, column: 3, scope: !520)
!565 = !DILocation(line: 453, column: 1, scope: !520)
!566 = distinct !DISubprogram(name: "matchstar", scope: !3, file: !3, line: 400, type: !521, scopeLine: 401, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!567 = !DILocalVariable(name: "p", arg: 1, scope: !566, file: !3, line: 400, type: !70)
!568 = !DILocation(line: 400, column: 30, scope: !566)
!569 = !DILocalVariable(name: "pattern", arg: 2, scope: !566, file: !3, line: 400, type: !436)
!570 = !DILocation(line: 400, column: 42, scope: !566)
!571 = !DILocalVariable(name: "text", arg: 3, scope: !566, file: !3, line: 400, type: !19)
!572 = !DILocation(line: 400, column: 63, scope: !566)
!573 = !DILocalVariable(name: "matchlength", arg: 4, scope: !566, file: !3, line: 400, type: !111)
!574 = !DILocation(line: 400, column: 74, scope: !566)
!575 = !DILocalVariable(name: "prelen", scope: !566, file: !3, line: 402, type: !60)
!576 = !DILocation(line: 402, column: 7, scope: !566)
!577 = !DILocation(line: 402, column: 17, scope: !566)
!578 = !DILocation(line: 402, column: 16, scope: !566)
!579 = !DILocalVariable(name: "prepoint", scope: !566, file: !3, line: 403, type: !19)
!580 = !DILocation(line: 403, column: 15, scope: !566)
!581 = !DILocation(line: 403, column: 26, scope: !566)
!582 = !DILocation(line: 404, column: 3, scope: !566)
!583 = !DILocation(line: 404, column: 11, scope: !566)
!584 = !DILocation(line: 404, column: 19, scope: !566)
!585 = !DILocation(line: 404, column: 28, scope: !566)
!586 = !DILocation(line: 404, column: 44, scope: !566)
!587 = !DILocation(line: 404, column: 43, scope: !566)
!588 = !DILocation(line: 404, column: 31, scope: !566)
!589 = !DILocation(line: 0, scope: !566)
!590 = !DILocation(line: 406, column: 9, scope: !591)
!591 = distinct !DILexicalBlock(scope: !566, file: !3, line: 405, column: 3)
!592 = !DILocation(line: 407, column: 7, scope: !591)
!593 = !DILocation(line: 407, column: 19, scope: !591)
!594 = distinct !{!594, !582, !595, !329}
!595 = !DILocation(line: 408, column: 3, scope: !566)
!596 = !DILocation(line: 409, column: 3, scope: !566)
!597 = !DILocation(line: 409, column: 10, scope: !566)
!598 = !DILocation(line: 409, column: 18, scope: !566)
!599 = !DILocation(line: 409, column: 15, scope: !566)
!600 = !DILocation(line: 411, column: 22, scope: !601)
!601 = distinct !DILexicalBlock(scope: !602, file: !3, line: 411, column: 9)
!602 = distinct !DILexicalBlock(scope: !566, file: !3, line: 410, column: 3)
!603 = !DILocation(line: 411, column: 35, scope: !601)
!604 = !DILocation(line: 411, column: 39, scope: !601)
!605 = !DILocation(line: 411, column: 9, scope: !601)
!606 = !DILocation(line: 411, column: 9, scope: !602)
!607 = !DILocation(line: 412, column: 7, scope: !601)
!608 = !DILocation(line: 413, column: 7, scope: !602)
!609 = !DILocation(line: 413, column: 19, scope: !602)
!610 = distinct !{!610, !596, !611, !329}
!611 = !DILocation(line: 414, column: 3, scope: !566)
!612 = !DILocation(line: 416, column: 18, scope: !566)
!613 = !DILocation(line: 416, column: 4, scope: !566)
!614 = !DILocation(line: 416, column: 16, scope: !566)
!615 = !DILocation(line: 417, column: 3, scope: !566)
!616 = !DILocation(line: 418, column: 1, scope: !566)
!617 = distinct !DISubprogram(name: "matchplus", scope: !3, file: !3, line: 420, type: !521, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!618 = !DILocalVariable(name: "p", arg: 1, scope: !617, file: !3, line: 420, type: !70)
!619 = !DILocation(line: 420, column: 30, scope: !617)
!620 = !DILocalVariable(name: "pattern", arg: 2, scope: !617, file: !3, line: 420, type: !436)
!621 = !DILocation(line: 420, column: 42, scope: !617)
!622 = !DILocalVariable(name: "text", arg: 3, scope: !617, file: !3, line: 420, type: !19)
!623 = !DILocation(line: 420, column: 63, scope: !617)
!624 = !DILocalVariable(name: "matchlength", arg: 4, scope: !617, file: !3, line: 420, type: !111)
!625 = !DILocation(line: 420, column: 74, scope: !617)
!626 = !DILocalVariable(name: "prepoint", scope: !617, file: !3, line: 422, type: !19)
!627 = !DILocation(line: 422, column: 15, scope: !617)
!628 = !DILocation(line: 422, column: 26, scope: !617)
!629 = !DILocation(line: 423, column: 3, scope: !617)
!630 = !DILocation(line: 423, column: 11, scope: !617)
!631 = !DILocation(line: 423, column: 19, scope: !617)
!632 = !DILocation(line: 423, column: 28, scope: !617)
!633 = !DILocation(line: 423, column: 44, scope: !617)
!634 = !DILocation(line: 423, column: 43, scope: !617)
!635 = !DILocation(line: 423, column: 31, scope: !617)
!636 = !DILocation(line: 0, scope: !617)
!637 = !DILocation(line: 425, column: 9, scope: !638)
!638 = distinct !DILexicalBlock(scope: !617, file: !3, line: 424, column: 3)
!639 = !DILocation(line: 426, column: 7, scope: !638)
!640 = !DILocation(line: 426, column: 19, scope: !638)
!641 = distinct !{!641, !629, !642, !329}
!642 = !DILocation(line: 427, column: 3, scope: !617)
!643 = !DILocation(line: 428, column: 3, scope: !617)
!644 = !DILocation(line: 428, column: 10, scope: !617)
!645 = !DILocation(line: 428, column: 17, scope: !617)
!646 = !DILocation(line: 428, column: 15, scope: !617)
!647 = !DILocation(line: 430, column: 22, scope: !648)
!648 = distinct !DILexicalBlock(scope: !649, file: !3, line: 430, column: 9)
!649 = distinct !DILexicalBlock(scope: !617, file: !3, line: 429, column: 3)
!650 = !DILocation(line: 430, column: 35, scope: !648)
!651 = !DILocation(line: 430, column: 39, scope: !648)
!652 = !DILocation(line: 430, column: 9, scope: !648)
!653 = !DILocation(line: 430, column: 9, scope: !649)
!654 = !DILocation(line: 431, column: 7, scope: !648)
!655 = !DILocation(line: 432, column: 7, scope: !649)
!656 = !DILocation(line: 432, column: 19, scope: !649)
!657 = distinct !{!657, !643, !658, !329}
!658 = !DILocation(line: 433, column: 3, scope: !617)
!659 = !DILocation(line: 435, column: 3, scope: !617)
!660 = !DILocation(line: 436, column: 1, scope: !617)
!661 = distinct !DISubprogram(name: "matchone", scope: !3, file: !3, line: 383, type: !662, scopeLine: 384, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!662 = !DISubroutineType(types: !663)
!663 = !{!60, !70, !21}
!664 = !DILocalVariable(name: "p", arg: 1, scope: !661, file: !3, line: 383, type: !70)
!665 = !DILocation(line: 383, column: 29, scope: !661)
!666 = !DILocalVariable(name: "c", arg: 2, scope: !661, file: !3, line: 383, type: !21)
!667 = !DILocation(line: 383, column: 37, scope: !661)
!668 = !DILocation(line: 385, column: 13, scope: !661)
!669 = !DILocation(line: 385, column: 11, scope: !661)
!670 = !DILocation(line: 385, column: 3, scope: !661)
!671 = !DILocation(line: 387, column: 42, scope: !672)
!672 = distinct !DILexicalBlock(scope: !661, file: !3, line: 386, column: 3)
!673 = !DILocation(line: 387, column: 33, scope: !672)
!674 = !DILocation(line: 387, column: 26, scope: !672)
!675 = !DILocation(line: 388, column: 49, scope: !672)
!676 = !DILocation(line: 388, column: 67, scope: !672)
!677 = !DILocation(line: 388, column: 69, scope: !672)
!678 = !DILocation(line: 388, column: 34, scope: !672)
!679 = !DILocation(line: 388, column: 26, scope: !672)
!680 = !DILocation(line: 389, column: 49, scope: !672)
!681 = !DILocation(line: 389, column: 67, scope: !672)
!682 = !DILocation(line: 389, column: 69, scope: !672)
!683 = !DILocation(line: 389, column: 34, scope: !672)
!684 = !DILocation(line: 389, column: 33, scope: !672)
!685 = !DILocation(line: 389, column: 26, scope: !672)
!686 = !DILocation(line: 390, column: 45, scope: !672)
!687 = !DILocation(line: 390, column: 34, scope: !672)
!688 = !DILocation(line: 390, column: 26, scope: !672)
!689 = !DILocation(line: 391, column: 45, scope: !672)
!690 = !DILocation(line: 391, column: 34, scope: !672)
!691 = !DILocation(line: 391, column: 33, scope: !672)
!692 = !DILocation(line: 391, column: 26, scope: !672)
!693 = !DILocation(line: 392, column: 48, scope: !672)
!694 = !DILocation(line: 392, column: 34, scope: !672)
!695 = !DILocation(line: 392, column: 26, scope: !672)
!696 = !DILocation(line: 393, column: 48, scope: !672)
!697 = !DILocation(line: 393, column: 34, scope: !672)
!698 = !DILocation(line: 393, column: 33, scope: !672)
!699 = !DILocation(line: 393, column: 26, scope: !672)
!700 = !DILocation(line: 394, column: 50, scope: !672)
!701 = !DILocation(line: 394, column: 34, scope: !672)
!702 = !DILocation(line: 394, column: 26, scope: !672)
!703 = !DILocation(line: 395, column: 50, scope: !672)
!704 = !DILocation(line: 395, column: 34, scope: !672)
!705 = !DILocation(line: 395, column: 33, scope: !672)
!706 = !DILocation(line: 395, column: 26, scope: !672)
!707 = !DILocation(line: 396, column: 37, scope: !672)
!708 = !DILocation(line: 396, column: 39, scope: !672)
!709 = !DILocation(line: 396, column: 35, scope: !672)
!710 = !DILocation(line: 396, column: 45, scope: !672)
!711 = !DILocation(line: 396, column: 42, scope: !672)
!712 = !DILocation(line: 396, column: 26, scope: !672)
!713 = !DILocation(line: 398, column: 1, scope: !661)
!714 = distinct !DISubprogram(name: "matchdot", scope: !3, file: !3, line: 317, type: !715, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!715 = !DISubroutineType(types: !716)
!716 = !{!60, !21}
!717 = !DILocalVariable(name: "c", arg: 1, scope: !714, file: !3, line: 317, type: !21)
!718 = !DILocation(line: 317, column: 26, scope: !714)
!719 = !DILocation(line: 320, column: 9, scope: !714)
!720 = !DILocation(line: 321, column: 3, scope: !714)
!721 = distinct !DISubprogram(name: "matchcharclass", scope: !3, file: !3, line: 345, type: !722, scopeLine: 346, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!722 = !DISubroutineType(types: !723)
!723 = !{!60, !21, !19}
!724 = !DILocalVariable(name: "c", arg: 1, scope: !721, file: !3, line: 345, type: !21)
!725 = !DILocation(line: 345, column: 32, scope: !721)
!726 = !DILocalVariable(name: "str", arg: 2, scope: !721, file: !3, line: 345, type: !19)
!727 = !DILocation(line: 345, column: 47, scope: !721)
!728 = !DILocation(line: 347, column: 3, scope: !721)
!729 = !DILocation(line: 349, column: 20, scope: !730)
!730 = distinct !DILexicalBlock(scope: !731, file: !3, line: 349, column: 9)
!731 = distinct !DILexicalBlock(scope: !721, file: !3, line: 348, column: 3)
!732 = !DILocation(line: 349, column: 23, scope: !730)
!733 = !DILocation(line: 349, column: 9, scope: !730)
!734 = !DILocation(line: 349, column: 9, scope: !731)
!735 = !DILocation(line: 351, column: 7, scope: !736)
!736 = distinct !DILexicalBlock(scope: !730, file: !3, line: 350, column: 5)
!737 = !DILocation(line: 353, column: 14, scope: !738)
!738 = distinct !DILexicalBlock(scope: !730, file: !3, line: 353, column: 14)
!739 = !DILocation(line: 353, column: 21, scope: !738)
!740 = !DILocation(line: 353, column: 14, scope: !730)
!741 = !DILocation(line: 356, column: 11, scope: !742)
!742 = distinct !DILexicalBlock(scope: !738, file: !3, line: 354, column: 5)
!743 = !DILocation(line: 357, column: 25, scope: !744)
!744 = distinct !DILexicalBlock(scope: !742, file: !3, line: 357, column: 11)
!745 = !DILocation(line: 357, column: 28, scope: !744)
!746 = !DILocation(line: 357, column: 11, scope: !744)
!747 = !DILocation(line: 357, column: 11, scope: !742)
!748 = !DILocation(line: 359, column: 9, scope: !749)
!749 = distinct !DILexicalBlock(scope: !744, file: !3, line: 358, column: 7)
!750 = !DILocation(line: 361, column: 17, scope: !751)
!751 = distinct !DILexicalBlock(scope: !744, file: !3, line: 361, column: 16)
!752 = !DILocation(line: 361, column: 22, scope: !751)
!753 = !DILocation(line: 361, column: 19, scope: !751)
!754 = !DILocation(line: 361, column: 30, scope: !751)
!755 = !DILocation(line: 361, column: 45, scope: !751)
!756 = !DILocation(line: 361, column: 34, scope: !751)
!757 = !DILocation(line: 361, column: 16, scope: !744)
!758 = !DILocation(line: 363, column: 9, scope: !759)
!759 = distinct !DILexicalBlock(scope: !751, file: !3, line: 362, column: 7)
!760 = !DILocation(line: 365, column: 5, scope: !742)
!761 = !DILocation(line: 366, column: 14, scope: !762)
!762 = distinct !DILexicalBlock(scope: !738, file: !3, line: 366, column: 14)
!763 = !DILocation(line: 366, column: 19, scope: !762)
!764 = !DILocation(line: 366, column: 16, scope: !762)
!765 = !DILocation(line: 366, column: 14, scope: !738)
!766 = !DILocation(line: 368, column: 11, scope: !767)
!767 = distinct !DILexicalBlock(scope: !768, file: !3, line: 368, column: 11)
!768 = distinct !DILexicalBlock(scope: !762, file: !3, line: 367, column: 5)
!769 = !DILocation(line: 368, column: 13, scope: !767)
!770 = !DILocation(line: 368, column: 11, scope: !768)
!771 = !DILocation(line: 370, column: 18, scope: !772)
!772 = distinct !DILexicalBlock(scope: !767, file: !3, line: 369, column: 7)
!773 = !DILocation(line: 370, column: 26, scope: !772)
!774 = !DILocation(line: 370, column: 35, scope: !772)
!775 = !DILocation(line: 370, column: 39, scope: !772)
!776 = !DILocation(line: 370, column: 46, scope: !772)
!777 = !DILocation(line: 370, column: 9, scope: !772)
!778 = !DILocation(line: 374, column: 9, scope: !779)
!779 = distinct !DILexicalBlock(scope: !767, file: !3, line: 373, column: 7)
!780 = !DILocation(line: 377, column: 3, scope: !731)
!781 = !DILocation(line: 378, column: 14, scope: !721)
!782 = !DILocation(line: 378, column: 10, scope: !721)
!783 = !DILocation(line: 378, column: 17, scope: !721)
!784 = distinct !{!784, !728, !785, !329}
!785 = !DILocation(line: 378, column: 24, scope: !721)
!786 = !DILocation(line: 380, column: 3, scope: !721)
!787 = !DILocation(line: 381, column: 1, scope: !721)
!788 = distinct !DISubprogram(name: "matchdigit", scope: !3, file: !3, line: 291, type: !715, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!789 = !DILocalVariable(name: "c", arg: 1, scope: !788, file: !3, line: 291, type: !21)
!790 = !DILocation(line: 291, column: 28, scope: !788)
!791 = !DILocation(line: 293, column: 10, scope: !788)
!792 = !DILocation(line: 293, column: 3, scope: !788)
!793 = distinct !DISubprogram(name: "matchalphanum", scope: !3, file: !3, line: 303, type: !715, scopeLine: 304, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!794 = !DILocalVariable(name: "c", arg: 1, scope: !793, file: !3, line: 303, type: !21)
!795 = !DILocation(line: 303, column: 31, scope: !793)
!796 = !DILocation(line: 305, column: 12, scope: !793)
!797 = !DILocation(line: 305, column: 14, scope: !793)
!798 = !DILocation(line: 305, column: 22, scope: !793)
!799 = !DILocation(line: 305, column: 36, scope: !793)
!800 = !DILocation(line: 305, column: 25, scope: !793)
!801 = !DILocation(line: 305, column: 39, scope: !793)
!802 = !DILocation(line: 305, column: 53, scope: !793)
!803 = !DILocation(line: 305, column: 42, scope: !793)
!804 = !DILocation(line: 305, column: 3, scope: !793)
!805 = distinct !DISubprogram(name: "matchwhitespace", scope: !3, file: !3, line: 299, type: !715, scopeLine: 300, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!806 = !DILocalVariable(name: "c", arg: 1, scope: !805, file: !3, line: 299, type: !21)
!807 = !DILocation(line: 299, column: 33, scope: !805)
!808 = !DILocation(line: 301, column: 10, scope: !805)
!809 = !DILocation(line: 301, column: 3, scope: !805)
!810 = distinct !DISubprogram(name: "matchalpha", scope: !3, file: !3, line: 295, type: !715, scopeLine: 296, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!811 = !DILocalVariable(name: "c", arg: 1, scope: !810, file: !3, line: 295, type: !21)
!812 = !DILocation(line: 295, column: 28, scope: !810)
!813 = !DILocation(line: 297, column: 10, scope: !810)
!814 = !DILocation(line: 297, column: 3, scope: !810)
!815 = distinct !DISubprogram(name: "matchrange", scope: !3, file: !3, line: 307, type: !722, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!816 = !DILocalVariable(name: "c", arg: 1, scope: !815, file: !3, line: 307, type: !21)
!817 = !DILocation(line: 307, column: 28, scope: !815)
!818 = !DILocalVariable(name: "str", arg: 2, scope: !815, file: !3, line: 307, type: !19)
!819 = !DILocation(line: 307, column: 43, scope: !815)
!820 = !DILocation(line: 309, column: 16, scope: !815)
!821 = !DILocation(line: 309, column: 18, scope: !815)
!822 = !DILocation(line: 310, column: 12, scope: !815)
!823 = !DILocation(line: 310, column: 16, scope: !815)
!824 = !DILocation(line: 310, column: 23, scope: !815)
!825 = !DILocation(line: 311, column: 12, scope: !815)
!826 = !DILocation(line: 311, column: 16, scope: !815)
!827 = !DILocation(line: 311, column: 23, scope: !815)
!828 = !DILocation(line: 312, column: 12, scope: !815)
!829 = !DILocation(line: 312, column: 16, scope: !815)
!830 = !DILocation(line: 312, column: 23, scope: !815)
!831 = !DILocation(line: 313, column: 12, scope: !815)
!832 = !DILocation(line: 313, column: 16, scope: !815)
!833 = !DILocation(line: 313, column: 23, scope: !815)
!834 = !DILocation(line: 314, column: 12, scope: !815)
!835 = !DILocation(line: 314, column: 21, scope: !815)
!836 = !DILocation(line: 314, column: 26, scope: !815)
!837 = !DILocation(line: 314, column: 23, scope: !815)
!838 = !DILocation(line: 315, column: 17, scope: !815)
!839 = !DILocation(line: 315, column: 21, scope: !815)
!840 = !DILocation(line: 315, column: 26, scope: !815)
!841 = !DILocation(line: 315, column: 23, scope: !815)
!842 = !DILocation(line: 0, scope: !815)
!843 = !DILocation(line: 309, column: 3, scope: !815)
!844 = distinct !DISubprogram(name: "matchmetachar", scope: !3, file: !3, line: 331, type: !722, scopeLine: 332, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!845 = !DILocalVariable(name: "c", arg: 1, scope: !844, file: !3, line: 331, type: !21)
!846 = !DILocation(line: 331, column: 31, scope: !844)
!847 = !DILocalVariable(name: "str", arg: 2, scope: !844, file: !3, line: 331, type: !19)
!848 = !DILocation(line: 331, column: 46, scope: !844)
!849 = !DILocation(line: 333, column: 11, scope: !844)
!850 = !DILocation(line: 333, column: 3, scope: !844)
!851 = !DILocation(line: 335, column: 34, scope: !852)
!852 = distinct !DILexicalBlock(scope: !844, file: !3, line: 334, column: 3)
!853 = !DILocation(line: 335, column: 23, scope: !852)
!854 = !DILocation(line: 335, column: 15, scope: !852)
!855 = !DILocation(line: 336, column: 34, scope: !852)
!856 = !DILocation(line: 336, column: 23, scope: !852)
!857 = !DILocation(line: 336, column: 22, scope: !852)
!858 = !DILocation(line: 336, column: 15, scope: !852)
!859 = !DILocation(line: 337, column: 37, scope: !852)
!860 = !DILocation(line: 337, column: 23, scope: !852)
!861 = !DILocation(line: 337, column: 15, scope: !852)
!862 = !DILocation(line: 338, column: 37, scope: !852)
!863 = !DILocation(line: 338, column: 23, scope: !852)
!864 = !DILocation(line: 338, column: 22, scope: !852)
!865 = !DILocation(line: 338, column: 15, scope: !852)
!866 = !DILocation(line: 339, column: 39, scope: !852)
!867 = !DILocation(line: 339, column: 23, scope: !852)
!868 = !DILocation(line: 339, column: 15, scope: !852)
!869 = !DILocation(line: 340, column: 39, scope: !852)
!870 = !DILocation(line: 340, column: 23, scope: !852)
!871 = !DILocation(line: 340, column: 22, scope: !852)
!872 = !DILocation(line: 340, column: 15, scope: !852)
!873 = !DILocation(line: 341, column: 23, scope: !852)
!874 = !DILocation(line: 341, column: 28, scope: !852)
!875 = !DILocation(line: 341, column: 25, scope: !852)
!876 = !DILocation(line: 341, column: 15, scope: !852)
!877 = !DILocation(line: 343, column: 1, scope: !844)
!878 = distinct !DISubprogram(name: "ismetachar", scope: !3, file: !3, line: 326, type: !715, scopeLine: 327, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!879 = !DILocalVariable(name: "c", arg: 1, scope: !878, file: !3, line: 326, type: !21)
!880 = !DILocation(line: 326, column: 28, scope: !878)
!881 = !DILocation(line: 328, column: 12, scope: !878)
!882 = !DILocation(line: 328, column: 14, scope: !878)
!883 = !DILocation(line: 328, column: 22, scope: !878)
!884 = !DILocation(line: 328, column: 26, scope: !878)
!885 = !DILocation(line: 328, column: 28, scope: !878)
!886 = !DILocation(line: 328, column: 36, scope: !878)
!887 = !DILocation(line: 328, column: 40, scope: !878)
!888 = !DILocation(line: 328, column: 42, scope: !878)
!889 = !DILocation(line: 328, column: 50, scope: !878)
!890 = !DILocation(line: 328, column: 54, scope: !878)
!891 = !DILocation(line: 328, column: 56, scope: !878)
!892 = !DILocation(line: 328, column: 64, scope: !878)
!893 = !DILocation(line: 328, column: 68, scope: !878)
!894 = !DILocation(line: 328, column: 70, scope: !878)
!895 = !DILocation(line: 328, column: 78, scope: !878)
!896 = !DILocation(line: 328, column: 82, scope: !878)
!897 = !DILocation(line: 328, column: 84, scope: !878)
!898 = !DILocation(line: 328, column: 3, scope: !878)
!899 = distinct !DISubprogram(name: "re_print", scope: !3, file: !3, line: 251, type: !900, scopeLine: 252, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !22, retainedNodes: !68)
!900 = !DISubroutineType(types: !901)
!901 = !{null, !436}
!902 = !DILocalVariable(name: "pattern", arg: 1, scope: !899, file: !3, line: 251, type: !436)
!903 = !DILocation(line: 251, column: 24, scope: !899)
!904 = !DILocalVariable(name: "types", scope: !899, file: !3, line: 253, type: !905)
!905 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 1088, elements: !906)
!906 = !{!907}
!907 = !DISubrange(count: 17)
!908 = !DILocation(line: 253, column: 15, scope: !899)
!909 = !DILocalVariable(name: "i", scope: !899, file: !3, line: 255, type: !60)
!910 = !DILocation(line: 255, column: 7, scope: !899)
!911 = !DILocalVariable(name: "j", scope: !899, file: !3, line: 256, type: !60)
!912 = !DILocation(line: 256, column: 7, scope: !899)
!913 = !DILocalVariable(name: "c", scope: !899, file: !3, line: 257, type: !21)
!914 = !DILocation(line: 257, column: 8, scope: !899)
!915 = !DILocation(line: 258, column: 10, scope: !916)
!916 = distinct !DILexicalBlock(scope: !899, file: !3, line: 258, column: 3)
!917 = !DILocation(line: 258, column: 8, scope: !916)
!918 = !DILocation(line: 258, column: 15, scope: !919)
!919 = distinct !DILexicalBlock(scope: !916, file: !3, line: 258, column: 3)
!920 = !DILocation(line: 258, column: 17, scope: !919)
!921 = !DILocation(line: 258, column: 3, scope: !916)
!922 = !DILocation(line: 260, column: 9, scope: !923)
!923 = distinct !DILexicalBlock(scope: !924, file: !3, line: 260, column: 9)
!924 = distinct !DILexicalBlock(scope: !919, file: !3, line: 259, column: 3)
!925 = !DILocation(line: 260, column: 17, scope: !923)
!926 = !DILocation(line: 260, column: 20, scope: !923)
!927 = !DILocation(line: 260, column: 25, scope: !923)
!928 = !DILocation(line: 260, column: 9, scope: !924)
!929 = !DILocation(line: 262, column: 7, scope: !930)
!930 = distinct !DILexicalBlock(scope: !923, file: !3, line: 261, column: 5)
!931 = !DILocation(line: 265, column: 30, scope: !924)
!932 = !DILocation(line: 265, column: 38, scope: !924)
!933 = !DILocation(line: 265, column: 41, scope: !924)
!934 = !DILocation(line: 265, column: 24, scope: !924)
!935 = !DILocation(line: 265, column: 5, scope: !924)
!936 = !DILocation(line: 266, column: 9, scope: !937)
!937 = distinct !DILexicalBlock(scope: !924, file: !3, line: 266, column: 9)
!938 = !DILocation(line: 266, column: 17, scope: !937)
!939 = !DILocation(line: 266, column: 20, scope: !937)
!940 = !DILocation(line: 266, column: 25, scope: !937)
!941 = !DILocation(line: 266, column: 39, scope: !937)
!942 = !DILocation(line: 266, column: 42, scope: !937)
!943 = !DILocation(line: 266, column: 50, scope: !937)
!944 = !DILocation(line: 266, column: 53, scope: !937)
!945 = !DILocation(line: 266, column: 58, scope: !937)
!946 = !DILocation(line: 266, column: 9, scope: !924)
!947 = !DILocation(line: 268, column: 7, scope: !948)
!948 = distinct !DILexicalBlock(scope: !937, file: !3, line: 267, column: 5)
!949 = !DILocation(line: 269, column: 14, scope: !950)
!950 = distinct !DILexicalBlock(scope: !948, file: !3, line: 269, column: 7)
!951 = !DILocation(line: 269, column: 12, scope: !950)
!952 = !DILocation(line: 269, column: 19, scope: !953)
!953 = distinct !DILexicalBlock(scope: !950, file: !3, line: 269, column: 7)
!954 = !DILocation(line: 269, column: 21, scope: !953)
!955 = !DILocation(line: 269, column: 7, scope: !950)
!956 = !DILocation(line: 271, column: 13, scope: !957)
!957 = distinct !DILexicalBlock(scope: !953, file: !3, line: 270, column: 7)
!958 = !DILocation(line: 271, column: 21, scope: !957)
!959 = !DILocation(line: 271, column: 24, scope: !957)
!960 = !DILocation(line: 271, column: 26, scope: !957)
!961 = !DILocation(line: 271, column: 30, scope: !957)
!962 = !DILocation(line: 271, column: 11, scope: !957)
!963 = !DILocation(line: 272, column: 14, scope: !964)
!964 = distinct !DILexicalBlock(scope: !957, file: !3, line: 272, column: 13)
!965 = !DILocation(line: 272, column: 16, scope: !964)
!966 = !DILocation(line: 272, column: 25, scope: !964)
!967 = !DILocation(line: 272, column: 29, scope: !964)
!968 = !DILocation(line: 272, column: 31, scope: !964)
!969 = !DILocation(line: 272, column: 13, scope: !957)
!970 = !DILocation(line: 274, column: 11, scope: !971)
!971 = distinct !DILexicalBlock(scope: !964, file: !3, line: 273, column: 9)
!972 = !DILocation(line: 276, column: 22, scope: !957)
!973 = !DILocation(line: 276, column: 9, scope: !957)
!974 = !DILocation(line: 277, column: 7, scope: !957)
!975 = !DILocation(line: 269, column: 43, scope: !953)
!976 = !DILocation(line: 269, column: 7, scope: !953)
!977 = distinct !{!977, !955, !978, !329}
!978 = !DILocation(line: 277, column: 7, scope: !950)
!979 = !DILocation(line: 278, column: 7, scope: !948)
!980 = !DILocation(line: 279, column: 5, scope: !948)
!981 = !DILocation(line: 280, column: 14, scope: !982)
!982 = distinct !DILexicalBlock(scope: !937, file: !3, line: 280, column: 14)
!983 = !DILocation(line: 280, column: 22, scope: !982)
!984 = !DILocation(line: 280, column: 25, scope: !982)
!985 = !DILocation(line: 280, column: 30, scope: !982)
!986 = !DILocation(line: 280, column: 14, scope: !937)
!987 = !DILocation(line: 282, column: 23, scope: !988)
!988 = distinct !DILexicalBlock(scope: !982, file: !3, line: 281, column: 5)
!989 = !DILocation(line: 282, column: 31, scope: !988)
!990 = !DILocation(line: 282, column: 34, scope: !988)
!991 = !DILocation(line: 282, column: 36, scope: !988)
!992 = !DILocation(line: 282, column: 7, scope: !988)
!993 = !DILocation(line: 283, column: 5, scope: !988)
!994 = !DILocation(line: 284, column: 5, scope: !924)
!995 = !DILocation(line: 285, column: 3, scope: !924)
!996 = !DILocation(line: 258, column: 39, scope: !919)
!997 = !DILocation(line: 258, column: 3, scope: !919)
!998 = distinct !{!998, !921, !999, !329}
!999 = !DILocation(line: 285, column: 3, scope: !916)
!1000 = !DILocation(line: 286, column: 1, scope: !899)
!1001 = distinct !DISubprogram(name: "main", scope: !88, file: !88, line: 52, type: !1002, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !75, retainedNodes: !68)
!1002 = !DISubroutineType(types: !1003)
!1003 = !{!60}
!1004 = !DILocalVariable(name: "corpus", scope: !1001, file: !88, line: 53, type: !1005)
!1005 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 262144, elements: !1006)
!1006 = !{!1007}
!1007 = !DISubrange(count: 4096)
!1008 = !DILocation(line: 53, column: 15, scope: !1001)
!1009 = !DILocalVariable(name: "pattern_ids", scope: !1001, file: !88, line: 54, type: !1010)
!1010 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 32768, elements: !1006)
!1011 = !DILocation(line: 54, column: 17, scope: !1001)
!1012 = !DILocalVariable(name: "expected_matches", scope: !1001, file: !88, line: 55, type: !1013)
!1013 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 131072, elements: !1006)
!1014 = !DILocation(line: 55, column: 7, scope: !1001)
!1015 = !DILocalVariable(name: "seed", scope: !1001, file: !88, line: 56, type: !1016)
!1016 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !79, line: 26, baseType: !1017)
!1017 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !81, line: 42, baseType: !26)
!1018 = !DILocation(line: 56, column: 12, scope: !1001)
!1019 = !DILocalVariable(name: "i", scope: !1020, file: !88, line: 58, type: !90)
!1020 = distinct !DILexicalBlock(scope: !1001, file: !88, line: 58, column: 3)
!1021 = !DILocation(line: 58, column: 15, scope: !1020)
!1022 = !DILocation(line: 58, column: 8, scope: !1020)
!1023 = !DILocation(line: 58, column: 22, scope: !1024)
!1024 = distinct !DILexicalBlock(scope: !1020, file: !88, line: 58, column: 3)
!1025 = !DILocation(line: 58, column: 24, scope: !1024)
!1026 = !DILocation(line: 58, column: 3, scope: !1020)
!1027 = !DILocalVariable(name: "r", scope: !1028, file: !88, line: 59, type: !1016)
!1028 = distinct !DILexicalBlock(scope: !1024, file: !88, line: 58, column: 44)
!1029 = !DILocation(line: 59, column: 14, scope: !1028)
!1030 = !DILocation(line: 59, column: 18, scope: !1028)
!1031 = !DILocalVariable(name: "pattern_id", scope: !1028, file: !88, line: 60, type: !90)
!1032 = !DILocation(line: 60, column: 12, scope: !1028)
!1033 = !DILocation(line: 60, column: 25, scope: !1028)
!1034 = !DILocation(line: 60, column: 27, scope: !1028)
!1035 = !DILocalVariable(name: "should_match", scope: !1028, file: !88, line: 61, type: !60)
!1036 = !DILocation(line: 61, column: 9, scope: !1028)
!1037 = !DILocation(line: 61, column: 26, scope: !1028)
!1038 = !DILocation(line: 61, column: 28, scope: !1028)
!1039 = !DILocation(line: 61, column: 34, scope: !1028)
!1040 = !DILocation(line: 61, column: 40, scope: !1028)
!1041 = !DILocation(line: 63, column: 37, scope: !1028)
!1042 = !DILocation(line: 63, column: 22, scope: !1028)
!1043 = !DILocation(line: 63, column: 17, scope: !1028)
!1044 = !DILocation(line: 63, column: 5, scope: !1028)
!1045 = !DILocation(line: 63, column: 20, scope: !1028)
!1046 = !DILocation(line: 64, column: 27, scope: !1028)
!1047 = !DILocation(line: 64, column: 22, scope: !1028)
!1048 = !DILocation(line: 64, column: 5, scope: !1028)
!1049 = !DILocation(line: 64, column: 25, scope: !1028)
!1050 = !DILocation(line: 65, column: 17, scope: !1028)
!1051 = !DILocation(line: 65, column: 40, scope: !1028)
!1052 = !DILocation(line: 65, column: 32, scope: !1028)
!1053 = !DILocation(line: 65, column: 52, scope: !1028)
!1054 = !DILocation(line: 66, column: 40, scope: !1028)
!1055 = !DILocation(line: 66, column: 32, scope: !1028)
!1056 = !DILocation(line: 66, column: 52, scope: !1028)
!1057 = !DILocation(line: 65, column: 12, scope: !1028)
!1058 = !DILocation(line: 65, column: 5, scope: !1028)
!1059 = !DILocation(line: 65, column: 15, scope: !1028)
!1060 = !DILocation(line: 67, column: 3, scope: !1028)
!1061 = !DILocation(line: 58, column: 39, scope: !1024)
!1062 = !DILocation(line: 58, column: 3, scope: !1024)
!1063 = distinct !{!1063, !1026, !1064, !329}
!1064 = !DILocation(line: 67, column: 3, scope: !1020)
!1065 = !DILocalVariable(name: "repeats", scope: !1001, file: !88, line: 69, type: !1066)
!1066 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!1067 = !DILocation(line: 69, column: 8, scope: !1001)
!1068 = !DILocation(line: 69, column: 18, scope: !1001)
!1069 = !DILocalVariable(name: "checksum", scope: !1001, file: !88, line: 70, type: !78)
!1070 = !DILocation(line: 70, column: 12, scope: !1001)
!1071 = !DILocation(line: 71, column: 8, scope: !1001)
!1072 = !DILocalVariable(name: "i", scope: !1073, file: !88, line: 73, type: !1066)
!1073 = distinct !DILexicalBlock(scope: !1001, file: !88, line: 73, column: 3)
!1074 = !DILocation(line: 73, column: 13, scope: !1073)
!1075 = !DILocation(line: 73, column: 8, scope: !1073)
!1076 = !DILocation(line: 73, column: 20, scope: !1077)
!1077 = distinct !DILexicalBlock(scope: !1073, file: !88, line: 73, column: 3)
!1078 = !DILocation(line: 73, column: 24, scope: !1077)
!1079 = !DILocation(line: 73, column: 22, scope: !1077)
!1080 = !DILocation(line: 73, column: 3, scope: !1073)
!1081 = !DILocalVariable(name: "r", scope: !1082, file: !88, line: 74, type: !1016)
!1082 = distinct !DILexicalBlock(scope: !1077, file: !88, line: 73, column: 38)
!1083 = !DILocation(line: 74, column: 14, scope: !1082)
!1084 = !DILocation(line: 74, column: 18, scope: !1082)
!1085 = !DILocalVariable(name: "corpus_id", scope: !1082, file: !88, line: 75, type: !90)
!1086 = !DILocation(line: 75, column: 12, scope: !1082)
!1087 = !DILocation(line: 75, column: 24, scope: !1082)
!1088 = !DILocation(line: 75, column: 26, scope: !1082)
!1089 = !DILocalVariable(name: "pattern_id", scope: !1082, file: !88, line: 76, type: !90)
!1090 = !DILocation(line: 76, column: 12, scope: !1082)
!1091 = !DILocation(line: 76, column: 37, scope: !1082)
!1092 = !DILocation(line: 76, column: 25, scope: !1082)
!1093 = !DILocalVariable(name: "match_length", scope: !1082, file: !88, line: 77, type: !60)
!1094 = !DILocation(line: 77, column: 9, scope: !1082)
!1095 = !DILocalVariable(name: "regex", scope: !1082, file: !88, line: 78, type: !1096)
!1096 = !DIDerivedType(tag: DW_TAG_typedef, name: "re_t", file: !7, line: 46, baseType: !1097)
!1097 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1098, size: 64)
!1098 = !DICompositeType(tag: DW_TAG_structure_type, name: "regex_t", file: !7, line: 46, flags: DIFlagFwdDecl)
!1099 = !DILocation(line: 78, column: 10, scope: !1082)
!1100 = !DILocation(line: 78, column: 37, scope: !1082)
!1101 = !DILocation(line: 78, column: 29, scope: !1082)
!1102 = !DILocation(line: 78, column: 49, scope: !1082)
!1103 = !DILocation(line: 78, column: 18, scope: !1082)
!1104 = !DILocalVariable(name: "match_pos", scope: !1082, file: !88, line: 79, type: !60)
!1105 = !DILocation(line: 79, column: 9, scope: !1082)
!1106 = !DILocation(line: 79, column: 31, scope: !1082)
!1107 = !DILocation(line: 79, column: 45, scope: !1082)
!1108 = !DILocation(line: 79, column: 38, scope: !1082)
!1109 = !DILocation(line: 79, column: 21, scope: !1082)
!1110 = !DILocalVariable(name: "matched", scope: !1082, file: !88, line: 80, type: !60)
!1111 = !DILocation(line: 80, column: 9, scope: !1082)
!1112 = !DILocation(line: 80, column: 19, scope: !1082)
!1113 = !DILocation(line: 80, column: 29, scope: !1082)
!1114 = !DILocation(line: 82, column: 28, scope: !1082)
!1115 = !DILocation(line: 82, column: 56, scope: !1082)
!1116 = !DILocation(line: 82, column: 39, scope: !1082)
!1117 = !DILocation(line: 82, column: 36, scope: !1082)
!1118 = !DILocation(line: 82, column: 17, scope: !1082)
!1119 = !DILocation(line: 82, column: 14, scope: !1082)
!1120 = !DILocation(line: 83, column: 28, scope: !1082)
!1121 = !DILocation(line: 83, column: 41, scope: !1082)
!1122 = !DILocation(line: 83, column: 17, scope: !1082)
!1123 = !DILocation(line: 83, column: 59, scope: !1082)
!1124 = !DILocation(line: 83, column: 70, scope: !1082)
!1125 = !DILocation(line: 83, column: 46, scope: !1082)
!1126 = !DILocation(line: 83, column: 14, scope: !1082)
!1127 = !DILocation(line: 84, column: 3, scope: !1082)
!1128 = !DILocation(line: 73, column: 33, scope: !1077)
!1129 = !DILocation(line: 73, column: 3, scope: !1077)
!1130 = distinct !{!1130, !1080, !1131, !329}
!1131 = !DILocation(line: 84, column: 3, scope: !1073)
!1132 = !DILocation(line: 86, column: 40, scope: !1001)
!1133 = !DILocation(line: 86, column: 3, scope: !1001)
!1134 = !DILocation(line: 87, column: 3, scope: !1001)
!1135 = distinct !DISubprogram(name: "next_u32", scope: !88, file: !88, line: 29, type: !1136, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !75, retainedNodes: !68)
!1136 = !DISubroutineType(types: !1137)
!1137 = !{!1016, !1138}
!1138 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1016, size: 64)
!1139 = !DILocalVariable(name: "state", arg: 1, scope: !1135, file: !88, line: 29, type: !1138)
!1140 = !DILocation(line: 29, column: 36, scope: !1135)
!1141 = !DILocalVariable(name: "x", scope: !1135, file: !88, line: 30, type: !1016)
!1142 = !DILocation(line: 30, column: 12, scope: !1135)
!1143 = !DILocation(line: 30, column: 17, scope: !1135)
!1144 = !DILocation(line: 30, column: 16, scope: !1135)
!1145 = !DILocation(line: 31, column: 8, scope: !1135)
!1146 = !DILocation(line: 31, column: 10, scope: !1135)
!1147 = !DILocation(line: 31, column: 5, scope: !1135)
!1148 = !DILocation(line: 32, column: 8, scope: !1135)
!1149 = !DILocation(line: 32, column: 10, scope: !1135)
!1150 = !DILocation(line: 32, column: 5, scope: !1135)
!1151 = !DILocation(line: 33, column: 8, scope: !1135)
!1152 = !DILocation(line: 33, column: 10, scope: !1135)
!1153 = !DILocation(line: 33, column: 5, scope: !1135)
!1154 = !DILocation(line: 34, column: 12, scope: !1135)
!1155 = !DILocation(line: 34, column: 4, scope: !1135)
!1156 = !DILocation(line: 34, column: 10, scope: !1135)
!1157 = !DILocation(line: 35, column: 10, scope: !1135)
!1158 = !DILocation(line: 35, column: 3, scope: !1135)
!1159 = distinct !DISubprogram(name: "read_repeats", scope: !88, file: !88, line: 38, type: !1160, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !75, retainedNodes: !68)
!1160 = !DISubroutineType(types: !1161)
!1161 = !{!1066}
!1162 = !DILocalVariable(name: "raw", scope: !1159, file: !88, line: 39, type: !19)
!1163 = !DILocation(line: 39, column: 15, scope: !1159)
!1164 = !DILocation(line: 39, column: 21, scope: !1159)
!1165 = !DILocation(line: 40, column: 7, scope: !1166)
!1166 = distinct !DILexicalBlock(scope: !1159, file: !88, line: 40, column: 7)
!1167 = !DILocation(line: 40, column: 11, scope: !1166)
!1168 = !DILocation(line: 40, column: 19, scope: !1166)
!1169 = !DILocation(line: 40, column: 22, scope: !1166)
!1170 = !DILocation(line: 40, column: 29, scope: !1166)
!1171 = !DILocation(line: 40, column: 7, scope: !1159)
!1172 = !DILocation(line: 41, column: 5, scope: !1173)
!1173 = distinct !DILexicalBlock(scope: !1166, file: !88, line: 40, column: 38)
!1174 = !DILocalVariable(name: "end", scope: !1159, file: !88, line: 44, type: !1175)
!1175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!1176 = !DILocation(line: 44, column: 9, scope: !1159)
!1177 = !DILocalVariable(name: "repeats", scope: !1159, file: !88, line: 45, type: !1066)
!1178 = !DILocation(line: 45, column: 8, scope: !1159)
!1179 = !DILocation(line: 45, column: 25, scope: !1159)
!1180 = !DILocation(line: 45, column: 18, scope: !1159)
!1181 = !DILocation(line: 46, column: 7, scope: !1182)
!1182 = distinct !DILexicalBlock(scope: !1159, file: !88, line: 46, column: 7)
!1183 = !DILocation(line: 46, column: 14, scope: !1182)
!1184 = !DILocation(line: 46, column: 11, scope: !1182)
!1185 = !DILocation(line: 46, column: 18, scope: !1182)
!1186 = !DILocation(line: 46, column: 21, scope: !1182)
!1187 = !DILocation(line: 46, column: 29, scope: !1182)
!1188 = !DILocation(line: 46, column: 7, scope: !1159)
!1189 = !DILocation(line: 47, column: 5, scope: !1190)
!1190 = distinct !DILexicalBlock(scope: !1182, file: !88, line: 46, column: 35)
!1191 = !DILocation(line: 49, column: 10, scope: !1159)
!1192 = !DILocation(line: 49, column: 3, scope: !1159)
!1193 = !DILocation(line: 50, column: 1, scope: !1159)
