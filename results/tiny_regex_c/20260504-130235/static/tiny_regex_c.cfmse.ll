; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/tiny_regex_c/static/tiny_regex_c.cfmse.bc'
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
define dso_local i32 @re_match(i8* %pattern, i8* %text, i32* %matchlength) #0 !dbg !121 {
entry:
  call void @llvm.dbg.value(metadata i8* %pattern, metadata !125, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.value(metadata i8* %text, metadata !127, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !128, metadata !DIExpression()), !dbg !126
  %call = call %struct.regex_t* @re_compile(i8* %pattern), !dbg !129
  %call1 = call i32 @re_matchp(%struct.regex_t* %call, i8* %text, i32* %matchlength), !dbg !130
  ret i32 %call1, !dbg !131
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local %struct.regex_t* @re_compile(i8* %pattern) #0 !dbg !2 {
entry:
  call void @llvm.dbg.value(metadata i8* %pattern, metadata !132, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.value(metadata i32 1, metadata !134, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.value(metadata i32 0, metadata !135, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.value(metadata i32 0, metadata !136, metadata !DIExpression()), !dbg !133
  br label %while.cond, !dbg !137

while.cond:                                       ; preds = %if.end171, %entry
  %i.0 = phi i32 [ 0, %entry ], [ %add172, %if.end171 ], !dbg !133
  %ccl_bufidx.0 = phi i32 [ 1, %entry ], [ %ccl_bufidx.3, %if.end171 ], !dbg !138
  %j.0 = phi i32 [ 0, %entry ], [ %add173, %if.end171 ], !dbg !133
  call void @llvm.dbg.value(metadata i32 %j.0, metadata !136, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.0, metadata !134, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.value(metadata i32 %i.0, metadata !135, metadata !DIExpression()), !dbg !133
  %idxprom = sext i32 %i.0 to i64, !dbg !139
  %arrayidx = getelementptr inbounds i8, i8* %pattern, i64 %idxprom, !dbg !139
  %0 = load i8, i8* %arrayidx, align 1, !dbg !139
  %conv = sext i8 %0 to i32, !dbg !139
  %cmp = icmp ne i32 %conv, 0, !dbg !140
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 1, i32 0, i64 -1), !dbg !141
  br i1 %cmp, label %land.rhs, label %replicated.bb, !dbg !141

land.rhs:                                         ; preds = %while.cond
  %add = add nsw i32 %j.0, 1, !dbg !142
  %cmp2 = icmp slt i32 %add, 30, !dbg !143
  br label %land.end

land.end:                                         ; preds = %replicated.bb, %land.rhs
  %1 = phi i1 [ false, %replicated.bb ], [ %cmp2, %land.rhs ], !dbg !133
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 2, i32 0, i64 -1), !dbg !137
  br i1 %1, label %while.body, label %while.end174, !dbg !137

while.body:                                       ; preds = %land.end
  %idxprom4 = sext i32 %i.0 to i64, !dbg !144
  %arrayidx5 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom4, !dbg !144
  %2 = load i8, i8* %arrayidx5, align 1, !dbg !144
  call void @llvm.dbg.value(metadata i8 %2, metadata !146, metadata !DIExpression()), !dbg !133
  %conv6 = sext i8 %2 to i32, !dbg !147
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
  %idxprom7 = sext i32 %j.0 to i64, !dbg !149
  %arrayidx8 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom7, !dbg !149
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx8, i32 0, i32 0, !dbg !152
  store i8 2, i8* %type, align 16, !dbg !153
  br label %sw.epilog164, !dbg !154

sw.bb9:                                           ; preds = %while.body
  %idxprom10 = sext i32 %j.0 to i64, !dbg !155
  %arrayidx11 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom10, !dbg !155
  %type12 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx11, i32 0, i32 0, !dbg !157
  store i8 3, i8* %type12, align 16, !dbg !158
  br label %sw.epilog164, !dbg !159

sw.bb13:                                          ; preds = %while.body
  %idxprom14 = sext i32 %j.0 to i64, !dbg !160
  %arrayidx15 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom14, !dbg !160
  %type16 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx15, i32 0, i32 0, !dbg !162
  store i8 1, i8* %type16, align 16, !dbg !163
  br label %sw.epilog164, !dbg !164

sw.bb17:                                          ; preds = %while.body
  %idxprom18 = sext i32 %j.0 to i64, !dbg !165
  %arrayidx19 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom18, !dbg !165
  %type20 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx19, i32 0, i32 0, !dbg !167
  store i8 5, i8* %type20, align 16, !dbg !168
  br label %sw.epilog164, !dbg !169

sw.bb21:                                          ; preds = %while.body
  %idxprom22 = sext i32 %j.0 to i64, !dbg !170
  %arrayidx23 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom22, !dbg !170
  %type24 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx23, i32 0, i32 0, !dbg !172
  store i8 6, i8* %type24, align 16, !dbg !173
  br label %sw.epilog164, !dbg !174

sw.bb25:                                          ; preds = %while.body
  %idxprom26 = sext i32 %j.0 to i64, !dbg !175
  %arrayidx27 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom26, !dbg !175
  %type28 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx27, i32 0, i32 0, !dbg !177
  store i8 4, i8* %type28, align 16, !dbg !178
  br label %sw.epilog164, !dbg !179

sw.bb29:                                          ; preds = %while.body
  %add30 = add nsw i32 %i.0, 1, !dbg !180
  %idxprom31 = sext i32 %add30 to i64, !dbg !183
  %arrayidx32 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom31, !dbg !183
  %3 = load i8, i8* %arrayidx32, align 1, !dbg !183
  %conv33 = sext i8 %3 to i32, !dbg !183
  %cmp34 = icmp ne i32 %conv33, 0, !dbg !184
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 3, i32 0, i64 -1), !dbg !185
  br i1 %cmp34, label %if.then, label %if.end, !dbg !185

if.then:                                          ; preds = %sw.bb29
  %add36 = add nsw i32 %i.0, 1, !dbg !186
  call void @llvm.dbg.value(metadata i32 %add36, metadata !135, metadata !DIExpression()), !dbg !133
  %idxprom37 = sext i32 %add36 to i64, !dbg !188
  %arrayidx38 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom37, !dbg !188
  %4 = load i8, i8* %arrayidx38, align 1, !dbg !188
  %conv39 = sext i8 %4 to i32, !dbg !188
  switch i32 %conv39, label %sw.default [
    i32 100, label %sw.bb40
    i32 68, label %sw.bb44
    i32 119, label %sw.bb48
    i32 87, label %sw.bb52
    i32 115, label %sw.bb56
    i32 83, label %sw.bb60
  ], !dbg !189

sw.bb40:                                          ; preds = %if.then
  %idxprom41 = sext i32 %j.0 to i64, !dbg !190
  %arrayidx42 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom41, !dbg !190
  %type43 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx42, i32 0, i32 0, !dbg !193
  store i8 10, i8* %type43, align 16, !dbg !194
  br label %sw.epilog, !dbg !195

sw.bb44:                                          ; preds = %if.then
  %idxprom45 = sext i32 %j.0 to i64, !dbg !196
  %arrayidx46 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom45, !dbg !196
  %type47 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx46, i32 0, i32 0, !dbg !198
  store i8 11, i8* %type47, align 16, !dbg !199
  br label %sw.epilog, !dbg !200

sw.bb48:                                          ; preds = %if.then
  %idxprom49 = sext i32 %j.0 to i64, !dbg !201
  %arrayidx50 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom49, !dbg !201
  %type51 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx50, i32 0, i32 0, !dbg !203
  store i8 12, i8* %type51, align 16, !dbg !204
  br label %sw.epilog, !dbg !205

sw.bb52:                                          ; preds = %if.then
  %idxprom53 = sext i32 %j.0 to i64, !dbg !206
  %arrayidx54 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom53, !dbg !206
  %type55 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx54, i32 0, i32 0, !dbg !208
  store i8 13, i8* %type55, align 16, !dbg !209
  br label %sw.epilog, !dbg !210

sw.bb56:                                          ; preds = %if.then
  %idxprom57 = sext i32 %j.0 to i64, !dbg !211
  %arrayidx58 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom57, !dbg !211
  %type59 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx58, i32 0, i32 0, !dbg !213
  store i8 14, i8* %type59, align 16, !dbg !214
  br label %sw.epilog, !dbg !215

sw.bb60:                                          ; preds = %if.then
  %idxprom61 = sext i32 %j.0 to i64, !dbg !216
  %arrayidx62 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom61, !dbg !216
  %type63 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx62, i32 0, i32 0, !dbg !218
  store i8 15, i8* %type63, align 16, !dbg !219
  br label %sw.epilog, !dbg !220

sw.default:                                       ; preds = %if.then
  %idxprom64 = sext i32 %j.0 to i64, !dbg !221
  %arrayidx65 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom64, !dbg !221
  %type66 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx65, i32 0, i32 0, !dbg !223
  store i8 7, i8* %type66, align 16, !dbg !224
  %idxprom67 = sext i32 %add36 to i64, !dbg !225
  %arrayidx68 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom67, !dbg !225
  %5 = load i8, i8* %arrayidx68, align 1, !dbg !225
  %idxprom69 = sext i32 %j.0 to i64, !dbg !226
  %arrayidx70 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom69, !dbg !226
  %u = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx70, i32 0, i32 1, !dbg !227
  %ch = bitcast %union.anon* %u to i8*, !dbg !228
  store i8 %5, i8* %ch, align 8, !dbg !229
  br label %sw.epilog, !dbg !230

sw.epilog:                                        ; preds = %sw.default, %sw.bb60, %sw.bb56, %sw.bb52, %sw.bb48, %sw.bb44, %sw.bb40
  br label %if.end, !dbg !231

if.end:                                           ; preds = %sw.epilog, %sw.bb29
  %i.1 = phi i32 [ %add36, %sw.epilog ], [ %i.0, %sw.bb29 ], !dbg !133
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !135, metadata !DIExpression()), !dbg !133
  br label %sw.epilog164, !dbg !232

sw.bb71:                                          ; preds = %while.body
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.0, metadata !233, metadata !DIExpression()), !dbg !235
  %add72 = add nsw i32 %i.0, 1, !dbg !236
  %idxprom73 = sext i32 %add72 to i64, !dbg !238
  %arrayidx74 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom73, !dbg !238
  %6 = load i8, i8* %arrayidx74, align 1, !dbg !238
  %conv75 = sext i8 %6 to i32, !dbg !238
  %cmp76 = icmp eq i32 %conv75, 94, !dbg !239
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 4, i32 0, i64 -1), !dbg !240
  br i1 %cmp76, label %if.then78, label %if.else, !dbg !240

if.then78:                                        ; preds = %sw.bb71
  %idxprom79 = sext i32 %j.0 to i64, !dbg !241
  %arrayidx80 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom79, !dbg !241
  %type81 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx80, i32 0, i32 0, !dbg !243
  store i8 9, i8* %type81, align 16, !dbg !244
  %add82 = add nsw i32 %i.0, 1, !dbg !245
  call void @llvm.dbg.value(metadata i32 %add82, metadata !135, metadata !DIExpression()), !dbg !133
  %add83 = add nsw i32 %add82, 1, !dbg !246
  %idxprom84 = sext i32 %add83 to i64, !dbg !248
  %arrayidx85 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom84, !dbg !248
  %7 = load i8, i8* %arrayidx85, align 1, !dbg !248
  %conv86 = sext i8 %7 to i32, !dbg !248
  %cmp87 = icmp eq i32 %conv86, 0, !dbg !249
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 5, i32 0, i64 -1), !dbg !250
  br i1 %cmp87, label %if.then89, label %if.end90, !dbg !250

if.then89:                                        ; preds = %if.then78
  br label %return, !dbg !251

if.end90:                                         ; preds = %if.then78
  br label %if.end94, !dbg !253

if.else:                                          ; preds = %sw.bb71
  %idxprom91 = sext i32 %j.0 to i64, !dbg !254
  %arrayidx92 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom91, !dbg !254
  %type93 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx92, i32 0, i32 0, !dbg !256
  store i8 8, i8* %type93, align 16, !dbg !257
  br label %if.end94

if.end94:                                         ; preds = %if.else, %if.end90
  %i.2 = phi i32 [ %add82, %if.end90 ], [ %i.0, %if.else ], !dbg !133
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !135, metadata !DIExpression()), !dbg !133
  br label %while.cond95, !dbg !258

while.cond95:                                     ; preds = %if.end138, %if.end94
  %i.3 = phi i32 [ %i.2, %if.end94 ], [ %i.4, %if.end138 ], !dbg !235
  %ccl_bufidx.1 = phi i32 [ %ccl_bufidx.0, %if.end94 ], [ %inc141, %if.end138 ], !dbg !133
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.1, metadata !134, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.value(metadata i32 %i.3, metadata !135, metadata !DIExpression()), !dbg !133
  %inc = add nsw i32 %i.3, 1, !dbg !259
  call void @llvm.dbg.value(metadata i32 %inc, metadata !135, metadata !DIExpression()), !dbg !133
  %idxprom96 = sext i32 %inc to i64, !dbg !260
  %arrayidx97 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom96, !dbg !260
  %8 = load i8, i8* %arrayidx97, align 1, !dbg !260
  %conv98 = sext i8 %8 to i32, !dbg !260
  %cmp99 = icmp ne i32 %conv98, 93, !dbg !261
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 6, i32 0, i64 -1), !dbg !262
  br i1 %cmp99, label %land.rhs101, label %replicated.bb1, !dbg !262

land.rhs101:                                      ; preds = %while.cond95
  %idxprom102 = sext i32 %inc to i64, !dbg !263
  %arrayidx103 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom102, !dbg !263
  %9 = load i8, i8* %arrayidx103, align 1, !dbg !263
  %conv104 = sext i8 %9 to i32, !dbg !263
  %cmp105 = icmp ne i32 %conv104, 0, !dbg !264
  br label %land.end107

land.end107:                                      ; preds = %replicated.bb1, %land.rhs101
  %10 = phi i1 [ false, %replicated.bb1 ], [ %cmp105, %land.rhs101 ], !dbg !235
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 7, i32 0, i64 -1), !dbg !258
  br i1 %10, label %while.body108, label %while.end, !dbg !258

while.body108:                                    ; preds = %land.end107
  %idxprom109 = sext i32 %inc to i64, !dbg !265
  %arrayidx110 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom109, !dbg !265
  %11 = load i8, i8* %arrayidx110, align 1, !dbg !265
  %conv111 = sext i8 %11 to i32, !dbg !265
  %cmp112 = icmp eq i32 %conv111, 92, !dbg !268
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 8, i32 0, i64 -1), !dbg !269
  br i1 %cmp112, label %if.then114, label %if.else133, !dbg !269

if.then114:                                       ; preds = %while.body108
  %cmp115 = icmp sge i32 %ccl_bufidx.1, 39, !dbg !270
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 9, i32 0, i64 -1), !dbg !273
  br i1 %cmp115, label %if.then117, label %if.end118, !dbg !273

if.then117:                                       ; preds = %if.then114
  br label %return, !dbg !274

if.end118:                                        ; preds = %if.then114
  %add119 = add nsw i32 %inc, 1, !dbg !276
  %idxprom120 = sext i32 %add119 to i64, !dbg !278
  %arrayidx121 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom120, !dbg !278
  %12 = load i8, i8* %arrayidx121, align 1, !dbg !278
  %conv122 = sext i8 %12 to i32, !dbg !278
  %cmp123 = icmp eq i32 %conv122, 0, !dbg !279
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 10, i32 0, i64 -1), !dbg !280
  br i1 %cmp123, label %if.then125, label %if.end126, !dbg !280

if.then125:                                       ; preds = %if.end118
  br label %return, !dbg !281

if.end126:                                        ; preds = %if.end118
  %inc127 = add nsw i32 %inc, 1, !dbg !283
  call void @llvm.dbg.value(metadata i32 %inc127, metadata !135, metadata !DIExpression()), !dbg !133
  %idxprom128 = sext i32 %inc to i64, !dbg !284
  %arrayidx129 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom128, !dbg !284
  %13 = load i8, i8* %arrayidx129, align 1, !dbg !284
  %inc130 = add nsw i32 %ccl_bufidx.1, 1, !dbg !285
  call void @llvm.dbg.value(metadata i32 %inc130, metadata !134, metadata !DIExpression()), !dbg !133
  %idxprom131 = sext i32 %ccl_bufidx.1 to i64, !dbg !286
  %arrayidx132 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom131, !dbg !286
  store i8 %13, i8* %arrayidx132, align 1, !dbg !287
  br label %if.end138, !dbg !288

if.else133:                                       ; preds = %while.body108
  %cmp134 = icmp sge i32 %ccl_bufidx.1, 40, !dbg !289
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 11, i32 0, i64 -1), !dbg !291
  br i1 %cmp134, label %if.then136, label %if.end137, !dbg !291

if.then136:                                       ; preds = %if.else133
  br label %return, !dbg !292

if.end137:                                        ; preds = %if.else133
  br label %if.end138

if.end138:                                        ; preds = %if.end137, %if.end126
  %i.4 = phi i32 [ %inc127, %if.end126 ], [ %inc, %if.end137 ], !dbg !235
  %ccl_bufidx.2 = phi i32 [ %inc130, %if.end126 ], [ %ccl_bufidx.1, %if.end137 ], !dbg !133
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.2, metadata !134, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.value(metadata i32 %i.4, metadata !135, metadata !DIExpression()), !dbg !133
  %idxprom139 = sext i32 %i.4 to i64, !dbg !294
  %arrayidx140 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom139, !dbg !294
  %14 = load i8, i8* %arrayidx140, align 1, !dbg !294
  %inc141 = add nsw i32 %ccl_bufidx.2, 1, !dbg !295
  call void @llvm.dbg.value(metadata i32 %inc141, metadata !134, metadata !DIExpression()), !dbg !133
  %idxprom142 = sext i32 %ccl_bufidx.2 to i64, !dbg !296
  %arrayidx143 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom142, !dbg !296
  store i8 %14, i8* %arrayidx143, align 1, !dbg !297
  br label %while.cond95, !dbg !258, !llvm.loop !298

while.end:                                        ; preds = %land.end107
  %cmp144 = icmp sge i32 %ccl_bufidx.1, 40, !dbg !301
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 12, i32 0, i64 -1), !dbg !303
  br i1 %cmp144, label %if.then146, label %if.end147, !dbg !303

if.then146:                                       ; preds = %while.end
  br label %return, !dbg !304

if.end147:                                        ; preds = %while.end
  %inc148 = add nsw i32 %ccl_bufidx.1, 1, !dbg !306
  call void @llvm.dbg.value(metadata i32 %inc148, metadata !134, metadata !DIExpression()), !dbg !133
  %idxprom149 = sext i32 %ccl_bufidx.1 to i64, !dbg !307
  %arrayidx150 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom149, !dbg !307
  store i8 0, i8* %arrayidx150, align 1, !dbg !308
  %idxprom151 = sext i32 %ccl_bufidx.0 to i64, !dbg !309
  %arrayidx152 = getelementptr inbounds [40 x i8], [40 x i8]* @re_compile.ccl_buf, i64 0, i64 %idxprom151, !dbg !309
  %idxprom153 = sext i32 %j.0 to i64, !dbg !310
  %arrayidx154 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom153, !dbg !310
  %u155 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx154, i32 0, i32 1, !dbg !311
  %ccl = bitcast %union.anon* %u155 to i8**, !dbg !312
  store i8* %arrayidx152, i8** %ccl, align 8, !dbg !313
  br label %sw.epilog164, !dbg !314

sw.default156:                                    ; preds = %while.body
  %idxprom157 = sext i32 %j.0 to i64, !dbg !315
  %arrayidx158 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom157, !dbg !315
  %type159 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx158, i32 0, i32 0, !dbg !317
  store i8 7, i8* %type159, align 16, !dbg !318
  %idxprom160 = sext i32 %j.0 to i64, !dbg !319
  %arrayidx161 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom160, !dbg !319
  %u162 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx161, i32 0, i32 1, !dbg !320
  %ch163 = bitcast %union.anon* %u162 to i8*, !dbg !321
  store i8 %2, i8* %ch163, align 8, !dbg !322
  br label %sw.epilog164, !dbg !323

sw.epilog164:                                     ; preds = %sw.default156, %if.end147, %if.end, %sw.bb25, %sw.bb21, %sw.bb17, %sw.bb13, %sw.bb9, %sw.bb
  %i.5 = phi i32 [ %i.0, %sw.default156 ], [ %inc, %if.end147 ], [ %i.1, %if.end ], [ %i.0, %sw.bb25 ], [ %i.0, %sw.bb21 ], [ %i.0, %sw.bb17 ], [ %i.0, %sw.bb13 ], [ %i.0, %sw.bb9 ], [ %i.0, %sw.bb ], !dbg !133
  %ccl_bufidx.3 = phi i32 [ %ccl_bufidx.0, %sw.default156 ], [ %inc148, %if.end147 ], [ %ccl_bufidx.0, %if.end ], [ %ccl_bufidx.0, %sw.bb25 ], [ %ccl_bufidx.0, %sw.bb21 ], [ %ccl_bufidx.0, %sw.bb17 ], [ %ccl_bufidx.0, %sw.bb13 ], [ %ccl_bufidx.0, %sw.bb9 ], [ %ccl_bufidx.0, %sw.bb ], !dbg !133
  call void @llvm.dbg.value(metadata i32 %ccl_bufidx.3, metadata !134, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.value(metadata i32 %i.5, metadata !135, metadata !DIExpression()), !dbg !133
  %idxprom165 = sext i32 %i.5 to i64, !dbg !324
  %arrayidx166 = getelementptr inbounds i8, i8* %pattern, i64 %idxprom165, !dbg !324
  %15 = load i8, i8* %arrayidx166, align 1, !dbg !324
  %conv167 = sext i8 %15 to i32, !dbg !324
  %cmp168 = icmp eq i32 %conv167, 0, !dbg !326
  call void @llvm.pseudoprobe(i64 -3160237883566560241, i64 13, i32 0, i64 -1), !dbg !327
  br i1 %cmp168, label %if.then170, label %if.end171, !dbg !327

if.then170:                                       ; preds = %sw.epilog164
  br label %return, !dbg !328

if.end171:                                        ; preds = %sw.epilog164
  %add172 = add nsw i32 %i.5, 1, !dbg !330
  call void @llvm.dbg.value(metadata i32 %add172, metadata !135, metadata !DIExpression()), !dbg !133
  %add173 = add nsw i32 %j.0, 1, !dbg !331
  call void @llvm.dbg.value(metadata i32 %add173, metadata !136, metadata !DIExpression()), !dbg !133
  br label %while.cond, !dbg !137, !llvm.loop !332

while.end174:                                     ; preds = %land.end
  %idxprom175 = sext i32 %j.0 to i64, !dbg !334
  %arrayidx176 = getelementptr inbounds [30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 %idxprom175, !dbg !334
  %type177 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx176, i32 0, i32 0, !dbg !335
  store i8 0, i8* %type177, align 16, !dbg !336
  br label %return, !dbg !337

return:                                           ; preds = %while.end174, %if.then170, %if.then146, %if.then136, %if.then125, %if.then117, %if.then89
  %retval.0 = phi %struct.regex_t* [ null, %if.then170 ], [ null, %if.then89 ], [ null, %if.then117 ], [ null, %if.then125 ], [ null, %if.then136 ], [ null, %if.then146 ], [ getelementptr inbounds ([30 x %struct.regex_t], [30 x %struct.regex_t]* @re_compile.re_compiled, i64 0, i64 0), %while.end174 ], !dbg !133
  ret %struct.regex_t* %retval.0, !dbg !338

replicated.bb:                                    ; preds = %while.cond
  br label %land.end

replicated.bb1:                                   ; preds = %while.cond95
  br label %land.end107
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @re_matchp(%struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !339 {
entry:
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !342, metadata !DIExpression()), !dbg !343
  call void @llvm.dbg.value(metadata i8* %text, metadata !344, metadata !DIExpression()), !dbg !343
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !345, metadata !DIExpression()), !dbg !343
  store i32 0, i32* %matchlength, align 4, !dbg !346
  %cmp = icmp ne %struct.regex_t* %pattern, null, !dbg !347
  call void @llvm.pseudoprobe(i64 6156376879687507410, i64 1, i32 0, i64 -1), !dbg !349
  br i1 %cmp, label %if.then, label %if.end18, !dbg !349

if.then:                                          ; preds = %entry
  %arrayidx = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 0, !dbg !350
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx, i32 0, i32 0, !dbg !353
  %0 = load i8, i8* %type, align 8, !dbg !353
  %conv = zext i8 %0 to i32, !dbg !350
  %cmp1 = icmp eq i32 %conv, 2, !dbg !354
  call void @llvm.pseudoprobe(i64 6156376879687507410, i64 2, i32 0, i64 -1), !dbg !355
  br i1 %cmp1, label %if.then3, label %if.else, !dbg !355

if.then3:                                         ; preds = %if.then
  %arrayidx4 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 1, !dbg !356
  %call = call i32 @matchpattern(%struct.regex_t* %arrayidx4, i8* %text, i32* %matchlength), !dbg !358
  %tobool = icmp ne i32 %call, 0, !dbg !359
  %1 = zext i1 %tobool to i64, !dbg !359
  %cond = select i1 %tobool, i32 0, i32 -1, !dbg !359
  br label %return, !dbg !360

if.else:                                          ; preds = %if.then
  call void @llvm.dbg.value(metadata i32 -1, metadata !361, metadata !DIExpression()), !dbg !363
  br label %do.body, !dbg !364

do.body:                                          ; preds = %do.cond, %if.else
  %text.addr.0 = phi i8* [ %text, %if.else ], [ %incdec.ptr, %do.cond ]
  %idx.0 = phi i32 [ -1, %if.else ], [ %add, %do.cond ], !dbg !363
  call void @llvm.dbg.value(metadata i32 %idx.0, metadata !361, metadata !DIExpression()), !dbg !363
  call void @llvm.dbg.value(metadata i8* %text.addr.0, metadata !344, metadata !DIExpression()), !dbg !343
  %add = add nsw i32 %idx.0, 1, !dbg !365
  call void @llvm.dbg.value(metadata i32 %add, metadata !361, metadata !DIExpression()), !dbg !363
  %call5 = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %text.addr.0, i32* %matchlength), !dbg !367
  %tobool6 = icmp ne i32 %call5, 0, !dbg !367
  call void @llvm.pseudoprobe(i64 6156376879687507410, i64 3, i32 0, i64 -1), !dbg !369
  br i1 %tobool6, label %if.then7, label %if.end13, !dbg !369

if.then7:                                         ; preds = %do.body
  %arrayidx8 = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !370
  %2 = load i8, i8* %arrayidx8, align 1, !dbg !370
  %conv9 = sext i8 %2 to i32, !dbg !370
  %cmp10 = icmp eq i32 %conv9, 0, !dbg !373
  call void @llvm.pseudoprobe(i64 6156376879687507410, i64 4, i32 0, i64 -1), !dbg !374
  br i1 %cmp10, label %if.then12, label %if.end, !dbg !374

if.then12:                                        ; preds = %if.then7
  br label %return, !dbg !375

if.end:                                           ; preds = %if.then7
  br label %return, !dbg !376

if.end13:                                         ; preds = %do.body
  br label %do.cond, !dbg !377

do.cond:                                          ; preds = %if.end13
  %incdec.ptr = getelementptr inbounds i8, i8* %text.addr.0, i32 1, !dbg !378
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !344, metadata !DIExpression()), !dbg !343
  %3 = load i8, i8* %text.addr.0, align 1, !dbg !379
  %conv14 = sext i8 %3 to i32, !dbg !379
  %cmp15 = icmp ne i32 %conv14, 0, !dbg !380
  call void @llvm.pseudoprobe(i64 6156376879687507410, i64 5, i32 0, i64 -1), !dbg !377
  br i1 %cmp15, label %do.body, label %do.end, !dbg !377, !llvm.loop !381

do.end:                                           ; preds = %do.cond
  br label %if.end17

if.end17:                                         ; preds = %do.end
  br label %if.end18, !dbg !383

if.end18:                                         ; preds = %if.end17, %entry
  br label %return, !dbg !384

return:                                           ; preds = %if.end18, %if.end, %if.then12, %if.then3
  %retval.0 = phi i32 [ %cond, %if.then3 ], [ -1, %if.then12 ], [ %add, %if.end ], [ -1, %if.end18 ], !dbg !343
  ret i32 %retval.0, !dbg !385
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchpattern(%struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !386 {
entry:
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !390, metadata !DIExpression()), !dbg !391
  call void @llvm.dbg.value(metadata i8* %text, metadata !392, metadata !DIExpression()), !dbg !391
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !393, metadata !DIExpression()), !dbg !391
  %0 = load i32, i32* %matchlength, align 4, !dbg !394
  call void @llvm.dbg.value(metadata i32 %0, metadata !395, metadata !DIExpression()), !dbg !391
  br label %do.body, !dbg !396

do.body:                                          ; preds = %land.end, %entry
  %text.addr.0 = phi i8* [ %text, %entry ], [ %text.addr.1, %land.end ]
  %pattern.addr.0 = phi %struct.regex_t* [ %pattern, %entry ], [ %pattern.addr.1, %land.end ]
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern.addr.0, metadata !390, metadata !DIExpression()), !dbg !391
  call void @llvm.dbg.value(metadata i8* %text.addr.0, metadata !392, metadata !DIExpression()), !dbg !391
  %arrayidx = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !397
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx, i32 0, i32 0, !dbg !400
  %1 = load i8, i8* %type, align 8, !dbg !400
  %conv = zext i8 %1 to i32, !dbg !397
  %cmp = icmp eq i32 %conv, 0, !dbg !401
  call void @llvm.pseudoprobe(i64 -5811047634379329610, i64 1, i32 0, i64 -1), !dbg !402
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !402

lor.lhs.false:                                    ; preds = %do.body
  %arrayidx2 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 1, !dbg !403
  %type3 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx2, i32 0, i32 0, !dbg !404
  %2 = load i8, i8* %type3, align 8, !dbg !404
  %conv4 = zext i8 %2 to i32, !dbg !403
  %cmp5 = icmp eq i32 %conv4, 4, !dbg !405
  call void @llvm.pseudoprobe(i64 -5811047634379329610, i64 2, i32 0, i64 -1), !dbg !406
  br i1 %cmp5, label %if.then, label %if.else, !dbg !406

if.then:                                          ; preds = %lor.lhs.false, %do.body
  %arrayidx7 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !407
  %arrayidx8 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 2, !dbg !409
  %3 = bitcast %struct.regex_t* %arrayidx7 to { i8, i8* }*, !dbg !410
  %4 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %3, i32 0, i32 0, !dbg !410
  %5 = load i8, i8* %4, align 8, !dbg !410
  %6 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %3, i32 0, i32 1, !dbg !410
  %7 = load i8*, i8** %6, align 8, !dbg !410
  %call = call i32 @matchquestion(i8 %5, i8* %7, %struct.regex_t* %arrayidx8, i8* %text.addr.0, i32* %matchlength), !dbg !410
  br label %return, !dbg !411

if.else:                                          ; preds = %lor.lhs.false
  %arrayidx9 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 1, !dbg !412
  %type10 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx9, i32 0, i32 0, !dbg !414
  %8 = load i8, i8* %type10, align 8, !dbg !414
  %conv11 = zext i8 %8 to i32, !dbg !412
  %cmp12 = icmp eq i32 %conv11, 5, !dbg !415
  call void @llvm.pseudoprobe(i64 -5811047634379329610, i64 3, i32 0, i64 -1), !dbg !416
  br i1 %cmp12, label %if.then14, label %if.else18, !dbg !416

if.then14:                                        ; preds = %if.else
  %arrayidx15 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !417
  %arrayidx16 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 2, !dbg !419
  %9 = bitcast %struct.regex_t* %arrayidx15 to { i8, i8* }*, !dbg !420
  %10 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %9, i32 0, i32 0, !dbg !420
  %11 = load i8, i8* %10, align 8, !dbg !420
  %12 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %9, i32 0, i32 1, !dbg !420
  %13 = load i8*, i8** %12, align 8, !dbg !420
  %call17 = call i32 @matchstar(i8 %11, i8* %13, %struct.regex_t* %arrayidx16, i8* %text.addr.0, i32* %matchlength), !dbg !420
  br label %return, !dbg !421

if.else18:                                        ; preds = %if.else
  %arrayidx19 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 1, !dbg !422
  %type20 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx19, i32 0, i32 0, !dbg !424
  %14 = load i8, i8* %type20, align 8, !dbg !424
  %conv21 = zext i8 %14 to i32, !dbg !422
  %cmp22 = icmp eq i32 %conv21, 6, !dbg !425
  call void @llvm.pseudoprobe(i64 -5811047634379329610, i64 4, i32 0, i64 -1), !dbg !426
  br i1 %cmp22, label %if.then24, label %if.else28, !dbg !426

if.then24:                                        ; preds = %if.else18
  %arrayidx25 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !427
  %arrayidx26 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 2, !dbg !429
  %15 = bitcast %struct.regex_t* %arrayidx25 to { i8, i8* }*, !dbg !430
  %16 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %15, i32 0, i32 0, !dbg !430
  %17 = load i8, i8* %16, align 8, !dbg !430
  %18 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %15, i32 0, i32 1, !dbg !430
  %19 = load i8*, i8** %18, align 8, !dbg !430
  %call27 = call i32 @matchplus(i8 %17, i8* %19, %struct.regex_t* %arrayidx26, i8* %text.addr.0, i32* %matchlength), !dbg !430
  br label %return, !dbg !431

if.else28:                                        ; preds = %if.else18
  %arrayidx29 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 0, !dbg !432
  %type30 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx29, i32 0, i32 0, !dbg !434
  %20 = load i8, i8* %type30, align 8, !dbg !434
  %conv31 = zext i8 %20 to i32, !dbg !432
  %cmp32 = icmp eq i32 %conv31, 3, !dbg !435
  call void @llvm.pseudoprobe(i64 -5811047634379329610, i64 5, i32 0, i64 -1), !dbg !436
  br i1 %cmp32, label %land.lhs.true, label %if.end, !dbg !436

land.lhs.true:                                    ; preds = %if.else28
  %arrayidx34 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i64 1, !dbg !437
  %type35 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx34, i32 0, i32 0, !dbg !438
  %21 = load i8, i8* %type35, align 8, !dbg !438
  %conv36 = zext i8 %21 to i32, !dbg !437
  %cmp37 = icmp eq i32 %conv36, 0, !dbg !439
  call void @llvm.pseudoprobe(i64 -5811047634379329610, i64 6, i32 0, i64 -1), !dbg !440
  br i1 %cmp37, label %if.then39, label %if.end, !dbg !440

if.then39:                                        ; preds = %land.lhs.true
  %arrayidx40 = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !441
  %22 = load i8, i8* %arrayidx40, align 1, !dbg !441
  %conv41 = sext i8 %22 to i32, !dbg !441
  %cmp42 = icmp eq i32 %conv41, 0, !dbg !443
  %conv43 = zext i1 %cmp42 to i32, !dbg !443
  br label %return, !dbg !444

if.end:                                           ; preds = %land.lhs.true, %if.else28
  br label %if.end44

if.end44:                                         ; preds = %if.end
  br label %if.end45

if.end45:                                         ; preds = %if.end44
  br label %if.end46

if.end46:                                         ; preds = %if.end45
  %23 = load i32, i32* %matchlength, align 4, !dbg !445
  %inc = add nsw i32 %23, 1, !dbg !445
  store i32 %inc, i32* %matchlength, align 4, !dbg !445
  br label %do.cond, !dbg !446

do.cond:                                          ; preds = %if.end46
  %arrayidx47 = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !447
  %24 = load i8, i8* %arrayidx47, align 1, !dbg !447
  %conv48 = sext i8 %24 to i32, !dbg !447
  %cmp49 = icmp ne i32 %conv48, 0, !dbg !448
  call void @llvm.pseudoprobe(i64 -5811047634379329610, i64 7, i32 0, i64 -1), !dbg !449
  br i1 %cmp49, label %land.rhs, label %land.end, !dbg !449

land.rhs:                                         ; preds = %do.cond
  %incdec.ptr = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern.addr.0, i32 1, !dbg !450
  call void @llvm.dbg.value(metadata %struct.regex_t* %incdec.ptr, metadata !390, metadata !DIExpression()), !dbg !391
  %incdec.ptr51 = getelementptr inbounds i8, i8* %text.addr.0, i32 1, !dbg !451
  call void @llvm.dbg.value(metadata i8* %incdec.ptr51, metadata !392, metadata !DIExpression()), !dbg !391
  %25 = load i8, i8* %text.addr.0, align 1, !dbg !452
  %26 = bitcast %struct.regex_t* %pattern.addr.0 to { i8, i8* }*, !dbg !453
  %27 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %26, i32 0, i32 0, !dbg !453
  %28 = load i8, i8* %27, align 8, !dbg !453
  %29 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %26, i32 0, i32 1, !dbg !453
  %30 = load i8*, i8** %29, align 8, !dbg !453
  %call52 = call i32 @matchone(i8 %28, i8* %30, i8 signext %25), !dbg !453
  %tobool = icmp ne i32 %call52, 0, !dbg !449
  br label %land.end

land.end:                                         ; preds = %land.rhs, %do.cond
  %text.addr.1 = phi i8* [ %incdec.ptr51, %land.rhs ], [ %text.addr.0, %do.cond ]
  %pattern.addr.1 = phi %struct.regex_t* [ %incdec.ptr, %land.rhs ], [ %pattern.addr.0, %do.cond ]
  %31 = phi i1 [ false, %do.cond ], [ %tobool, %land.rhs ], !dbg !391
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern.addr.1, metadata !390, metadata !DIExpression()), !dbg !391
  call void @llvm.dbg.value(metadata i8* %text.addr.1, metadata !392, metadata !DIExpression()), !dbg !391
  call void @llvm.pseudoprobe(i64 -5811047634379329610, i64 8, i32 0, i64 -1), !dbg !446
  br i1 %31, label %do.body, label %do.end, !dbg !446, !llvm.loop !454

do.end:                                           ; preds = %land.end
  store i32 %0, i32* %matchlength, align 4, !dbg !456
  br label %return, !dbg !457

return:                                           ; preds = %do.end, %if.then39, %if.then24, %if.then14, %if.then
  %retval.0 = phi i32 [ %call, %if.then ], [ %call17, %if.then14 ], [ %call27, %if.then24 ], [ %conv43, %if.then39 ], [ 0, %do.end ], !dbg !391
  ret i32 %retval.0, !dbg !458
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchquestion(i8 %p.coerce0, i8* %p.coerce1, %struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !459 {
entry:
  %p = alloca %struct.regex_t, align 8
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0
  store i8 %p.coerce0, i8* %1, align 8
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1
  store i8* %p.coerce1, i8** %2, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !462, metadata !DIExpression()), !dbg !463
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !464, metadata !DIExpression()), !dbg !465
  call void @llvm.dbg.value(metadata i8* %text, metadata !466, metadata !DIExpression()), !dbg !465
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !467, metadata !DIExpression()), !dbg !465
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 0, !dbg !468
  %3 = load i8, i8* %type, align 8, !dbg !468
  %conv = zext i8 %3 to i32, !dbg !470
  %cmp = icmp eq i32 %conv, 0, !dbg !471
  call void @llvm.pseudoprobe(i64 -3030304867602452348, i64 1, i32 0, i64 -1), !dbg !472
  br i1 %cmp, label %if.then, label %if.end, !dbg !472

if.then:                                          ; preds = %entry
  br label %return, !dbg !473

if.end:                                           ; preds = %entry
  %call = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %text, i32* %matchlength), !dbg !474
  %tobool = icmp ne i32 %call, 0, !dbg !474
  call void @llvm.pseudoprobe(i64 -3030304867602452348, i64 2, i32 0, i64 -1), !dbg !476
  br i1 %tobool, label %if.then2, label %if.end3, !dbg !476

if.then2:                                         ; preds = %if.end
  br label %return, !dbg !477

if.end3:                                          ; preds = %if.end
  %4 = load i8, i8* %text, align 1, !dbg !478
  %conv4 = sext i8 %4 to i32, !dbg !478
  %tobool5 = icmp ne i32 %conv4, 0, !dbg !478
  call void @llvm.pseudoprobe(i64 -3030304867602452348, i64 3, i32 0, i64 -1), !dbg !480
  br i1 %tobool5, label %land.lhs.true, label %if.end13, !dbg !480

land.lhs.true:                                    ; preds = %if.end3
  %incdec.ptr = getelementptr inbounds i8, i8* %text, i32 1, !dbg !481
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !466, metadata !DIExpression()), !dbg !465
  %5 = load i8, i8* %text, align 1, !dbg !482
  %6 = bitcast %struct.regex_t* %p to { i8, i8* }*, !dbg !483
  %7 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %6, i32 0, i32 0, !dbg !483
  %8 = load i8, i8* %7, align 8, !dbg !483
  %9 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %6, i32 0, i32 1, !dbg !483
  %10 = load i8*, i8** %9, align 8, !dbg !483
  %call6 = call i32 @matchone(i8 %8, i8* %10, i8 signext %5), !dbg !483
  %tobool7 = icmp ne i32 %call6, 0, !dbg !483
  call void @llvm.pseudoprobe(i64 -3030304867602452348, i64 4, i32 0, i64 -1), !dbg !484
  br i1 %tobool7, label %if.then8, label %if.end13, !dbg !484

if.then8:                                         ; preds = %land.lhs.true
  %call9 = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %incdec.ptr, i32* %matchlength), !dbg !485
  %tobool10 = icmp ne i32 %call9, 0, !dbg !485
  call void @llvm.pseudoprobe(i64 -3030304867602452348, i64 5, i32 0, i64 -1), !dbg !488
  br i1 %tobool10, label %if.then11, label %if.end12, !dbg !488

if.then11:                                        ; preds = %if.then8
  %11 = load i32, i32* %matchlength, align 4, !dbg !489
  %inc = add nsw i32 %11, 1, !dbg !489
  store i32 %inc, i32* %matchlength, align 4, !dbg !489
  br label %return, !dbg !491

if.end12:                                         ; preds = %if.then8
  br label %if.end13, !dbg !492

if.end13:                                         ; preds = %if.end12, %land.lhs.true, %if.end3
  br label %return, !dbg !493

return:                                           ; preds = %if.end13, %if.then11, %if.then2, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 1, %if.then2 ], [ 1, %if.then11 ], [ 0, %if.end13 ], !dbg !465
  ret i32 %retval.0, !dbg !494
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchstar(i8 %p.coerce0, i8* %p.coerce1, %struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !495 {
entry:
  %p = alloca %struct.regex_t, align 8
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0
  store i8 %p.coerce0, i8* %1, align 8
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1
  store i8* %p.coerce1, i8** %2, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !496, metadata !DIExpression()), !dbg !497
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !498, metadata !DIExpression()), !dbg !499
  call void @llvm.dbg.value(metadata i8* %text, metadata !500, metadata !DIExpression()), !dbg !499
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !501, metadata !DIExpression()), !dbg !499
  %3 = load i32, i32* %matchlength, align 4, !dbg !502
  call void @llvm.dbg.value(metadata i32 %3, metadata !503, metadata !DIExpression()), !dbg !499
  call void @llvm.dbg.value(metadata i8* %text, metadata !504, metadata !DIExpression()), !dbg !499
  br label %while.cond, !dbg !505

while.cond:                                       ; preds = %while.body, %entry
  %text.addr.0 = phi i8* [ %text, %entry ], [ %incdec.ptr, %while.body ]
  call void @llvm.dbg.value(metadata i8* %text.addr.0, metadata !500, metadata !DIExpression()), !dbg !499
  %arrayidx = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !506
  %4 = load i8, i8* %arrayidx, align 1, !dbg !506
  %conv = sext i8 %4 to i32, !dbg !506
  %cmp = icmp ne i32 %conv, 0, !dbg !507
  call void @llvm.pseudoprobe(i64 4854222882649785262, i64 1, i32 0, i64 -1), !dbg !508
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !508

land.rhs:                                         ; preds = %while.cond
  %5 = load i8, i8* %text.addr.0, align 1, !dbg !509
  %6 = bitcast %struct.regex_t* %p to { i8, i8* }*, !dbg !510
  %7 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %6, i32 0, i32 0, !dbg !510
  %8 = load i8, i8* %7, align 8, !dbg !510
  %9 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %6, i32 0, i32 1, !dbg !510
  %10 = load i8*, i8** %9, align 8, !dbg !510
  %call = call i32 @matchone(i8 %8, i8* %10, i8 signext %5), !dbg !510
  %tobool = icmp ne i32 %call, 0, !dbg !508
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %11 = phi i1 [ false, %while.cond ], [ %tobool, %land.rhs ], !dbg !499
  call void @llvm.pseudoprobe(i64 4854222882649785262, i64 2, i32 0, i64 -1), !dbg !505
  br i1 %11, label %while.body, label %while.end, !dbg !505

while.body:                                       ; preds = %land.end
  %incdec.ptr = getelementptr inbounds i8, i8* %text.addr.0, i32 1, !dbg !511
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !500, metadata !DIExpression()), !dbg !499
  %12 = load i32, i32* %matchlength, align 4, !dbg !513
  %inc = add nsw i32 %12, 1, !dbg !513
  store i32 %inc, i32* %matchlength, align 4, !dbg !513
  br label %while.cond, !dbg !505, !llvm.loop !514

while.end:                                        ; preds = %land.end
  br label %while.cond2, !dbg !516

while.cond2:                                      ; preds = %if.end, %while.end
  %text.addr.1 = phi i8* [ %text.addr.0, %while.end ], [ %incdec.ptr6, %if.end ]
  call void @llvm.dbg.value(metadata i8* %text.addr.1, metadata !500, metadata !DIExpression()), !dbg !499
  %cmp3 = icmp uge i8* %text.addr.1, %text, !dbg !517
  call void @llvm.pseudoprobe(i64 4854222882649785262, i64 3, i32 0, i64 -1), !dbg !516
  br i1 %cmp3, label %while.body5, label %while.end9, !dbg !516

while.body5:                                      ; preds = %while.cond2
  %incdec.ptr6 = getelementptr inbounds i8, i8* %text.addr.1, i32 -1, !dbg !518
  call void @llvm.dbg.value(metadata i8* %incdec.ptr6, metadata !500, metadata !DIExpression()), !dbg !499
  %call7 = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %text.addr.1, i32* %matchlength), !dbg !521
  %tobool8 = icmp ne i32 %call7, 0, !dbg !521
  call void @llvm.pseudoprobe(i64 4854222882649785262, i64 4, i32 0, i64 -1), !dbg !522
  br i1 %tobool8, label %if.then, label %if.end, !dbg !522

if.then:                                          ; preds = %while.body5
  br label %return, !dbg !523

if.end:                                           ; preds = %while.body5
  %13 = load i32, i32* %matchlength, align 4, !dbg !524
  %dec = add nsw i32 %13, -1, !dbg !524
  store i32 %dec, i32* %matchlength, align 4, !dbg !524
  br label %while.cond2, !dbg !516, !llvm.loop !525

while.end9:                                       ; preds = %while.cond2
  store i32 %3, i32* %matchlength, align 4, !dbg !527
  br label %return, !dbg !528

return:                                           ; preds = %while.end9, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 0, %while.end9 ], !dbg !499
  ret i32 %retval.0, !dbg !529
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchplus(i8 %p.coerce0, i8* %p.coerce1, %struct.regex_t* %pattern, i8* %text, i32* %matchlength) #0 !dbg !530 {
entry:
  %p = alloca %struct.regex_t, align 8
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0
  store i8 %p.coerce0, i8* %1, align 8
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1
  store i8* %p.coerce1, i8** %2, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !531, metadata !DIExpression()), !dbg !532
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !533, metadata !DIExpression()), !dbg !534
  call void @llvm.dbg.value(metadata i8* %text, metadata !535, metadata !DIExpression()), !dbg !534
  call void @llvm.dbg.value(metadata i32* %matchlength, metadata !536, metadata !DIExpression()), !dbg !534
  call void @llvm.dbg.value(metadata i8* %text, metadata !537, metadata !DIExpression()), !dbg !534
  br label %while.cond, !dbg !538

while.cond:                                       ; preds = %while.body, %entry
  %text.addr.0 = phi i8* [ %text, %entry ], [ %incdec.ptr, %while.body ]
  call void @llvm.dbg.value(metadata i8* %text.addr.0, metadata !535, metadata !DIExpression()), !dbg !534
  %arrayidx = getelementptr inbounds i8, i8* %text.addr.0, i64 0, !dbg !539
  %3 = load i8, i8* %arrayidx, align 1, !dbg !539
  %conv = sext i8 %3 to i32, !dbg !539
  %cmp = icmp ne i32 %conv, 0, !dbg !540
  call void @llvm.pseudoprobe(i64 2267040911913859296, i64 1, i32 0, i64 -1), !dbg !541
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !541

land.rhs:                                         ; preds = %while.cond
  %4 = load i8, i8* %text.addr.0, align 1, !dbg !542
  %5 = bitcast %struct.regex_t* %p to { i8, i8* }*, !dbg !543
  %6 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %5, i32 0, i32 0, !dbg !543
  %7 = load i8, i8* %6, align 8, !dbg !543
  %8 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %5, i32 0, i32 1, !dbg !543
  %9 = load i8*, i8** %8, align 8, !dbg !543
  %call = call i32 @matchone(i8 %7, i8* %9, i8 signext %4), !dbg !543
  %tobool = icmp ne i32 %call, 0, !dbg !541
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %10 = phi i1 [ false, %while.cond ], [ %tobool, %land.rhs ], !dbg !534
  call void @llvm.pseudoprobe(i64 2267040911913859296, i64 2, i32 0, i64 -1), !dbg !538
  br i1 %10, label %while.body, label %while.end, !dbg !538

while.body:                                       ; preds = %land.end
  %incdec.ptr = getelementptr inbounds i8, i8* %text.addr.0, i32 1, !dbg !544
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !535, metadata !DIExpression()), !dbg !534
  %11 = load i32, i32* %matchlength, align 4, !dbg !546
  %inc = add nsw i32 %11, 1, !dbg !546
  store i32 %inc, i32* %matchlength, align 4, !dbg !546
  br label %while.cond, !dbg !538, !llvm.loop !547

while.end:                                        ; preds = %land.end
  br label %while.cond2, !dbg !549

while.cond2:                                      ; preds = %if.end, %while.end
  %text.addr.1 = phi i8* [ %text.addr.0, %while.end ], [ %incdec.ptr6, %if.end ]
  call void @llvm.dbg.value(metadata i8* %text.addr.1, metadata !535, metadata !DIExpression()), !dbg !534
  %cmp3 = icmp ugt i8* %text.addr.1, %text, !dbg !550
  call void @llvm.pseudoprobe(i64 2267040911913859296, i64 3, i32 0, i64 -1), !dbg !549
  br i1 %cmp3, label %while.body5, label %while.end9, !dbg !549

while.body5:                                      ; preds = %while.cond2
  %incdec.ptr6 = getelementptr inbounds i8, i8* %text.addr.1, i32 -1, !dbg !551
  call void @llvm.dbg.value(metadata i8* %incdec.ptr6, metadata !535, metadata !DIExpression()), !dbg !534
  %call7 = call i32 @matchpattern(%struct.regex_t* %pattern, i8* %text.addr.1, i32* %matchlength), !dbg !554
  %tobool8 = icmp ne i32 %call7, 0, !dbg !554
  call void @llvm.pseudoprobe(i64 2267040911913859296, i64 4, i32 0, i64 -1), !dbg !555
  br i1 %tobool8, label %if.then, label %if.end, !dbg !555

if.then:                                          ; preds = %while.body5
  br label %return, !dbg !556

if.end:                                           ; preds = %while.body5
  %12 = load i32, i32* %matchlength, align 4, !dbg !557
  %dec = add nsw i32 %12, -1, !dbg !557
  store i32 %dec, i32* %matchlength, align 4, !dbg !557
  br label %while.cond2, !dbg !549, !llvm.loop !558

while.end9:                                       ; preds = %while.cond2
  br label %return, !dbg !560

return:                                           ; preds = %while.end9, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 0, %while.end9 ], !dbg !534
  ret i32 %retval.0, !dbg !561
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchone(i8 %p.coerce0, i8* %p.coerce1, i8 signext %c) #0 !dbg !562 {
entry:
  %p = alloca %struct.regex_t, align 8
  %0 = bitcast %struct.regex_t* %p to { i8, i8* }*
  %1 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 0
  store i8 %p.coerce0, i8* %1, align 8
  %2 = getelementptr inbounds { i8, i8* }, { i8, i8* }* %0, i32 0, i32 1
  store i8* %p.coerce1, i8** %2, align 8
  call void @llvm.dbg.declare(metadata %struct.regex_t* %p, metadata !565, metadata !DIExpression()), !dbg !566
  call void @llvm.dbg.value(metadata i8 %c, metadata !567, metadata !DIExpression()), !dbg !568
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 0, !dbg !569
  %3 = load i8, i8* %type, align 8, !dbg !569
  %conv = zext i8 %3 to i32, !dbg !570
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
  ], !dbg !571

sw.bb:                                            ; preds = %entry
  %call = call i32 @matchdot(i8 signext %c), !dbg !572
  br label %return, !dbg !574

sw.bb1:                                           ; preds = %entry
  %u = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 1, !dbg !575
  %ccl = bitcast %union.anon* %u to i8**, !dbg !576
  %4 = load i8*, i8** %ccl, align 8, !dbg !576
  %call2 = call i32 @matchcharclass(i8 signext %c, i8* %4), !dbg !577
  br label %return, !dbg !578

sw.bb3:                                           ; preds = %entry
  %u4 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 1, !dbg !579
  %ccl5 = bitcast %union.anon* %u4 to i8**, !dbg !580
  %5 = load i8*, i8** %ccl5, align 8, !dbg !580
  %call6 = call i32 @matchcharclass(i8 signext %c, i8* %5), !dbg !581
  %tobool = icmp ne i32 %call6, 0, !dbg !582
  %lnot = xor i1 %tobool, true, !dbg !582
  %lnot.ext = zext i1 %lnot to i32, !dbg !582
  br label %return, !dbg !583

sw.bb7:                                           ; preds = %entry
  %call8 = call i32 @matchdigit(i8 signext %c), !dbg !584
  br label %return, !dbg !585

sw.bb9:                                           ; preds = %entry
  %call10 = call i32 @matchdigit(i8 signext %c), !dbg !586
  %tobool11 = icmp ne i32 %call10, 0, !dbg !587
  %lnot12 = xor i1 %tobool11, true, !dbg !587
  %lnot.ext13 = zext i1 %lnot12 to i32, !dbg !587
  br label %return, !dbg !588

sw.bb14:                                          ; preds = %entry
  %call15 = call i32 @matchalphanum(i8 signext %c), !dbg !589
  br label %return, !dbg !590

sw.bb16:                                          ; preds = %entry
  %call17 = call i32 @matchalphanum(i8 signext %c), !dbg !591
  %tobool18 = icmp ne i32 %call17, 0, !dbg !592
  %lnot19 = xor i1 %tobool18, true, !dbg !592
  %lnot.ext20 = zext i1 %lnot19 to i32, !dbg !592
  br label %return, !dbg !593

sw.bb21:                                          ; preds = %entry
  %call22 = call i32 @matchwhitespace(i8 signext %c), !dbg !594
  br label %return, !dbg !595

sw.bb23:                                          ; preds = %entry
  %call24 = call i32 @matchwhitespace(i8 signext %c), !dbg !596
  %tobool25 = icmp ne i32 %call24, 0, !dbg !597
  %lnot26 = xor i1 %tobool25, true, !dbg !597
  %lnot.ext27 = zext i1 %lnot26 to i32, !dbg !597
  br label %return, !dbg !598

sw.default:                                       ; preds = %entry
  %u28 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %p, i32 0, i32 1, !dbg !599
  %ch = bitcast %union.anon* %u28 to i8*, !dbg !600
  %6 = load i8, i8* %ch, align 8, !dbg !600
  %conv29 = zext i8 %6 to i32, !dbg !601
  %conv30 = sext i8 %c to i32, !dbg !602
  %cmp = icmp eq i32 %conv29, %conv30, !dbg !603
  %conv31 = zext i1 %cmp to i32, !dbg !603
  br label %return, !dbg !604

return:                                           ; preds = %sw.default, %sw.bb23, %sw.bb21, %sw.bb16, %sw.bb14, %sw.bb9, %sw.bb7, %sw.bb3, %sw.bb1, %sw.bb
  %retval.0 = phi i32 [ %conv31, %sw.default ], [ %lnot.ext27, %sw.bb23 ], [ %call22, %sw.bb21 ], [ %lnot.ext20, %sw.bb16 ], [ %call15, %sw.bb14 ], [ %lnot.ext13, %sw.bb9 ], [ %call8, %sw.bb7 ], [ %lnot.ext, %sw.bb3 ], [ %call2, %sw.bb1 ], [ %call, %sw.bb ], !dbg !605
  ret i32 %retval.0, !dbg !606
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchdot(i8 signext %c) #0 !dbg !607 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !610, metadata !DIExpression()), !dbg !611
  ret i32 1, !dbg !612
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchcharclass(i8 signext %c, i8* %str) #0 !dbg !613 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !616, metadata !DIExpression()), !dbg !617
  call void @llvm.dbg.value(metadata i8* %str, metadata !618, metadata !DIExpression()), !dbg !617
  br label %do.body, !dbg !619

do.body:                                          ; preds = %do.cond, %entry
  %str.addr.0 = phi i8* [ %str, %entry ], [ %incdec.ptr, %do.cond ]
  call void @llvm.dbg.value(metadata i8* %str.addr.0, metadata !618, metadata !DIExpression()), !dbg !617
  %call = call i32 @matchrange(i8 signext %c, i8* %str.addr.0), !dbg !620
  %tobool = icmp ne i32 %call, 0, !dbg !620
  call void @llvm.pseudoprobe(i64 7114929739497098041, i64 1, i32 0, i64 -1), !dbg !623
  br i1 %tobool, label %if.then, label %if.else, !dbg !623

if.then:                                          ; preds = %do.body
  br label %return, !dbg !624

if.else:                                          ; preds = %do.body
  %arrayidx = getelementptr inbounds i8, i8* %str.addr.0, i64 0, !dbg !626
  %0 = load i8, i8* %arrayidx, align 1, !dbg !626
  %conv = sext i8 %0 to i32, !dbg !626
  %cmp = icmp eq i32 %conv, 92, !dbg !628
  call void @llvm.pseudoprobe(i64 7114929739497098041, i64 2, i32 0, i64 -1), !dbg !629
  br i1 %cmp, label %if.then2, label %if.else16, !dbg !629

if.then2:                                         ; preds = %if.else
  %add.ptr = getelementptr inbounds i8, i8* %str.addr.0, i64 1, !dbg !630
  call void @llvm.dbg.value(metadata i8* %add.ptr, metadata !618, metadata !DIExpression()), !dbg !617
  %call3 = call i32 @matchmetachar(i8 signext %c, i8* %add.ptr), !dbg !632
  %tobool4 = icmp ne i32 %call3, 0, !dbg !632
  call void @llvm.pseudoprobe(i64 7114929739497098041, i64 3, i32 0, i64 -1), !dbg !634
  br i1 %tobool4, label %if.then5, label %if.else6, !dbg !634

if.then5:                                         ; preds = %if.then2
  br label %return, !dbg !635

if.else6:                                         ; preds = %if.then2
  %conv7 = sext i8 %c to i32, !dbg !637
  %arrayidx8 = getelementptr inbounds i8, i8* %add.ptr, i64 0, !dbg !639
  %1 = load i8, i8* %arrayidx8, align 1, !dbg !639
  %conv9 = sext i8 %1 to i32, !dbg !639
  %cmp10 = icmp eq i32 %conv7, %conv9, !dbg !640
  call void @llvm.pseudoprobe(i64 7114929739497098041, i64 4, i32 0, i64 -1), !dbg !641
  br i1 %cmp10, label %land.lhs.true, label %if.end, !dbg !641

land.lhs.true:                                    ; preds = %if.else6
  %call12 = call i32 @ismetachar(i8 signext %c), !dbg !642
  %tobool13 = icmp ne i32 %call12, 0, !dbg !642
  call void @llvm.pseudoprobe(i64 7114929739497098041, i64 5, i32 0, i64 -1), !dbg !643
  br i1 %tobool13, label %if.end, label %if.then14, !dbg !643

if.then14:                                        ; preds = %land.lhs.true
  br label %return, !dbg !644

if.end:                                           ; preds = %land.lhs.true, %if.else6
  br label %if.end15

if.end15:                                         ; preds = %if.end
  br label %if.end37, !dbg !646

if.else16:                                        ; preds = %if.else
  %conv17 = sext i8 %c to i32, !dbg !647
  %arrayidx18 = getelementptr inbounds i8, i8* %str.addr.0, i64 0, !dbg !649
  %2 = load i8, i8* %arrayidx18, align 1, !dbg !649
  %conv19 = sext i8 %2 to i32, !dbg !649
  %cmp20 = icmp eq i32 %conv17, %conv19, !dbg !650
  call void @llvm.pseudoprobe(i64 7114929739497098041, i64 6, i32 0, i64 -1), !dbg !651
  br i1 %cmp20, label %if.then22, label %if.end36, !dbg !651

if.then22:                                        ; preds = %if.else16
  %conv23 = sext i8 %c to i32, !dbg !652
  %cmp24 = icmp eq i32 %conv23, 45, !dbg !655
  call void @llvm.pseudoprobe(i64 7114929739497098041, i64 7, i32 0, i64 -1), !dbg !656
  br i1 %cmp24, label %if.then26, label %if.else35, !dbg !656

if.then26:                                        ; preds = %if.then22
  %arrayidx27 = getelementptr inbounds i8, i8* %str.addr.0, i64 -1, !dbg !657
  %3 = load i8, i8* %arrayidx27, align 1, !dbg !657
  %conv28 = sext i8 %3 to i32, !dbg !657
  %cmp29 = icmp eq i32 %conv28, 0, !dbg !659
  call void @llvm.pseudoprobe(i64 7114929739497098041, i64 8, i32 0, i64 -1), !dbg !660
  br i1 %cmp29, label %replicated.bb, label %lor.rhs, !dbg !660

lor.rhs:                                          ; preds = %if.then26
  %arrayidx31 = getelementptr inbounds i8, i8* %str.addr.0, i64 1, !dbg !661
  %4 = load i8, i8* %arrayidx31, align 1, !dbg !661
  %conv32 = sext i8 %4 to i32, !dbg !661
  %cmp33 = icmp eq i32 %conv32, 0, !dbg !662
  br label %lor.end, !dbg !660

lor.end:                                          ; preds = %replicated.bb, %lor.rhs
  %5 = phi i1 [ true, %replicated.bb ], [ %cmp33, %lor.rhs ]
  %lor.ext = zext i1 %5 to i32, !dbg !660
  br label %return, !dbg !663

if.else35:                                        ; preds = %if.then22
  br label %return, !dbg !664

if.end36:                                         ; preds = %if.else16
  br label %if.end37

if.end37:                                         ; preds = %if.end36, %if.end15
  %str.addr.1 = phi i8* [ %add.ptr, %if.end15 ], [ %str.addr.0, %if.end36 ]
  call void @llvm.dbg.value(metadata i8* %str.addr.1, metadata !618, metadata !DIExpression()), !dbg !617
  br label %if.end38

if.end38:                                         ; preds = %if.end37
  br label %do.cond, !dbg !666

do.cond:                                          ; preds = %if.end38
  %incdec.ptr = getelementptr inbounds i8, i8* %str.addr.1, i32 1, !dbg !667
  call void @llvm.dbg.value(metadata i8* %incdec.ptr, metadata !618, metadata !DIExpression()), !dbg !617
  %6 = load i8, i8* %str.addr.1, align 1, !dbg !668
  %conv39 = sext i8 %6 to i32, !dbg !668
  %cmp40 = icmp ne i32 %conv39, 0, !dbg !669
  call void @llvm.pseudoprobe(i64 7114929739497098041, i64 9, i32 0, i64 -1), !dbg !666
  br i1 %cmp40, label %do.body, label %do.end, !dbg !666, !llvm.loop !670

do.end:                                           ; preds = %do.cond
  br label %return, !dbg !672

return:                                           ; preds = %do.end, %if.else35, %lor.end, %if.then14, %if.then5, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 1, %if.then5 ], [ 0, %do.end ], [ 1, %if.then14 ], [ %lor.ext, %lor.end ], [ 1, %if.else35 ], !dbg !617
  ret i32 %retval.0, !dbg !673

replicated.bb:                                    ; preds = %if.then26
  br label %lor.end
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchdigit(i8 signext %c) #0 !dbg !674 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !675, metadata !DIExpression()), !dbg !676
  %call = call i16** @__ctype_b_loc() #7, !dbg !677
  %0 = load i16*, i16** %call, align 8, !dbg !677
  %conv = sext i8 %c to i32, !dbg !677
  %idxprom = sext i32 %conv to i64, !dbg !677
  %arrayidx = getelementptr inbounds i16, i16* %0, i64 %idxprom, !dbg !677
  %1 = load i16, i16* %arrayidx, align 2, !dbg !677
  %conv1 = zext i16 %1 to i32, !dbg !677
  %and = and i32 %conv1, 2048, !dbg !677
  ret i32 %and, !dbg !678
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchalphanum(i8 signext %c) #0 !dbg !679 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !680, metadata !DIExpression()), !dbg !681
  %conv = sext i8 %c to i32, !dbg !682
  %cmp = icmp eq i32 %conv, 95, !dbg !683
  call void @llvm.pseudoprobe(i64 2959158454053725647, i64 1, i32 0, i64 -1), !dbg !684
  br i1 %cmp, label %lor.end, label %lor.lhs.false, !dbg !684

lor.lhs.false:                                    ; preds = %entry
  %call = call i32 @matchalpha(i8 signext %c), !dbg !685
  %tobool = icmp ne i32 %call, 0, !dbg !685
  call void @llvm.pseudoprobe(i64 2959158454053725647, i64 2, i32 0, i64 -1), !dbg !686
  br i1 %tobool, label %lor.end, label %lor.rhs, !dbg !686

lor.rhs:                                          ; preds = %lor.lhs.false
  %call2 = call i32 @matchdigit(i8 signext %c), !dbg !687
  %tobool3 = icmp ne i32 %call2, 0, !dbg !686
  br label %lor.end, !dbg !686

lor.end:                                          ; preds = %lor.rhs, %lor.lhs.false, %entry
  %0 = phi i1 [ true, %lor.lhs.false ], [ true, %entry ], [ %tobool3, %lor.rhs ]
  %lor.ext = zext i1 %0 to i32, !dbg !686
  ret i32 %lor.ext, !dbg !688
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchwhitespace(i8 signext %c) #0 !dbg !689 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !690, metadata !DIExpression()), !dbg !691
  %call = call i16** @__ctype_b_loc() #7, !dbg !692
  %0 = load i16*, i16** %call, align 8, !dbg !692
  %conv = sext i8 %c to i32, !dbg !692
  %idxprom = sext i32 %conv to i64, !dbg !692
  %arrayidx = getelementptr inbounds i16, i16* %0, i64 %idxprom, !dbg !692
  %1 = load i16, i16* %arrayidx, align 2, !dbg !692
  %conv1 = zext i16 %1 to i32, !dbg !692
  %and = and i32 %conv1, 8192, !dbg !692
  ret i32 %and, !dbg !693
}

; Function Attrs: nounwind readnone willreturn
declare dso_local i16** @__ctype_b_loc() #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchalpha(i8 signext %c) #0 !dbg !694 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !695, metadata !DIExpression()), !dbg !696
  %call = call i16** @__ctype_b_loc() #7, !dbg !697
  %0 = load i16*, i16** %call, align 8, !dbg !697
  %conv = sext i8 %c to i32, !dbg !697
  %idxprom = sext i32 %conv to i64, !dbg !697
  %arrayidx = getelementptr inbounds i16, i16* %0, i64 %idxprom, !dbg !697
  %1 = load i16, i16* %arrayidx, align 2, !dbg !697
  %conv1 = zext i16 %1 to i32, !dbg !697
  %and = and i32 %conv1, 1024, !dbg !697
  ret i32 %and, !dbg !698
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchrange(i8 signext %c, i8* %str) #0 !dbg !699 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !700, metadata !DIExpression()), !dbg !701
  call void @llvm.dbg.value(metadata i8* %str, metadata !702, metadata !DIExpression()), !dbg !701
  %conv = sext i8 %c to i32, !dbg !703
  %cmp = icmp ne i32 %conv, 45, !dbg !704
  call void @llvm.pseudoprobe(i64 -3448199240109051954, i64 1, i32 0, i64 -1), !dbg !705
  br i1 %cmp, label %land.lhs.true, label %land.end31, !dbg !705

land.lhs.true:                                    ; preds = %entry
  %arrayidx = getelementptr inbounds i8, i8* %str, i64 0, !dbg !706
  %0 = load i8, i8* %arrayidx, align 1, !dbg !706
  %conv2 = sext i8 %0 to i32, !dbg !706
  %cmp3 = icmp ne i32 %conv2, 0, !dbg !707
  call void @llvm.pseudoprobe(i64 -3448199240109051954, i64 2, i32 0, i64 -1), !dbg !708
  br i1 %cmp3, label %land.lhs.true5, label %land.end31, !dbg !708

land.lhs.true5:                                   ; preds = %land.lhs.true
  %arrayidx6 = getelementptr inbounds i8, i8* %str, i64 0, !dbg !709
  %1 = load i8, i8* %arrayidx6, align 1, !dbg !709
  %conv7 = sext i8 %1 to i32, !dbg !709
  %cmp8 = icmp ne i32 %conv7, 45, !dbg !710
  call void @llvm.pseudoprobe(i64 -3448199240109051954, i64 3, i32 0, i64 -1), !dbg !711
  br i1 %cmp8, label %land.lhs.true10, label %land.end31, !dbg !711

land.lhs.true10:                                  ; preds = %land.lhs.true5
  %arrayidx11 = getelementptr inbounds i8, i8* %str, i64 1, !dbg !712
  %2 = load i8, i8* %arrayidx11, align 1, !dbg !712
  %conv12 = sext i8 %2 to i32, !dbg !712
  %cmp13 = icmp eq i32 %conv12, 45, !dbg !713
  call void @llvm.pseudoprobe(i64 -3448199240109051954, i64 4, i32 0, i64 -1), !dbg !714
  br i1 %cmp13, label %land.lhs.true15, label %land.end31, !dbg !714

land.lhs.true15:                                  ; preds = %land.lhs.true10
  %arrayidx16 = getelementptr inbounds i8, i8* %str, i64 2, !dbg !715
  %3 = load i8, i8* %arrayidx16, align 1, !dbg !715
  %conv17 = sext i8 %3 to i32, !dbg !715
  %cmp18 = icmp ne i32 %conv17, 0, !dbg !716
  call void @llvm.pseudoprobe(i64 -3448199240109051954, i64 5, i32 0, i64 -1), !dbg !717
  br i1 %cmp18, label %land.rhs, label %land.end31, !dbg !717

land.rhs:                                         ; preds = %land.lhs.true15
  %conv20 = sext i8 %c to i32, !dbg !718
  %arrayidx21 = getelementptr inbounds i8, i8* %str, i64 0, !dbg !719
  %4 = load i8, i8* %arrayidx21, align 1, !dbg !719
  %conv22 = sext i8 %4 to i32, !dbg !719
  %cmp23 = icmp sge i32 %conv20, %conv22, !dbg !720
  call void @llvm.pseudoprobe(i64 -3448199240109051954, i64 6, i32 0, i64 -1), !dbg !721
  br i1 %cmp23, label %land.rhs25, label %replicated.bb, !dbg !721

land.rhs25:                                       ; preds = %land.rhs
  %conv26 = sext i8 %c to i32, !dbg !722
  %arrayidx27 = getelementptr inbounds i8, i8* %str, i64 2, !dbg !723
  %5 = load i8, i8* %arrayidx27, align 1, !dbg !723
  %conv28 = sext i8 %5 to i32, !dbg !723
  %cmp29 = icmp sle i32 %conv26, %conv28, !dbg !724
  br label %land.end

land.end:                                         ; preds = %replicated.bb, %land.rhs25
  %6 = phi i1 [ false, %replicated.bb ], [ %cmp29, %land.rhs25 ], !dbg !701
  br label %land.end31

land.end31:                                       ; preds = %land.end, %land.lhs.true15, %land.lhs.true10, %land.lhs.true5, %land.lhs.true, %entry
  %7 = phi i1 [ false, %land.lhs.true15 ], [ false, %land.lhs.true10 ], [ false, %land.lhs.true5 ], [ false, %land.lhs.true ], [ false, %entry ], [ %6, %land.end ], !dbg !701
  %land.ext = zext i1 %7 to i32, !dbg !717
  ret i32 %land.ext, !dbg !725

replicated.bb:                                    ; preds = %land.rhs
  br label %land.end
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @matchmetachar(i8 signext %c, i8* %str) #0 !dbg !726 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !727, metadata !DIExpression()), !dbg !728
  call void @llvm.dbg.value(metadata i8* %str, metadata !729, metadata !DIExpression()), !dbg !728
  %arrayidx = getelementptr inbounds i8, i8* %str, i64 0, !dbg !730
  %0 = load i8, i8* %arrayidx, align 1, !dbg !730
  %conv = sext i8 %0 to i32, !dbg !730
  switch i32 %conv, label %sw.default [
    i32 100, label %sw.bb
    i32 68, label %sw.bb1
    i32 119, label %sw.bb3
    i32 87, label %sw.bb5
    i32 115, label %sw.bb10
    i32 83, label %sw.bb12
  ], !dbg !731

sw.bb:                                            ; preds = %entry
  %call = call i32 @matchdigit(i8 signext %c), !dbg !732
  br label %return, !dbg !734

sw.bb1:                                           ; preds = %entry
  %call2 = call i32 @matchdigit(i8 signext %c), !dbg !735
  %tobool = icmp ne i32 %call2, 0, !dbg !736
  %lnot = xor i1 %tobool, true, !dbg !736
  %lnot.ext = zext i1 %lnot to i32, !dbg !736
  br label %return, !dbg !737

sw.bb3:                                           ; preds = %entry
  %call4 = call i32 @matchalphanum(i8 signext %c), !dbg !738
  br label %return, !dbg !739

sw.bb5:                                           ; preds = %entry
  %call6 = call i32 @matchalphanum(i8 signext %c), !dbg !740
  %tobool7 = icmp ne i32 %call6, 0, !dbg !741
  %lnot8 = xor i1 %tobool7, true, !dbg !741
  %lnot.ext9 = zext i1 %lnot8 to i32, !dbg !741
  br label %return, !dbg !742

sw.bb10:                                          ; preds = %entry
  %call11 = call i32 @matchwhitespace(i8 signext %c), !dbg !743
  br label %return, !dbg !744

sw.bb12:                                          ; preds = %entry
  %call13 = call i32 @matchwhitespace(i8 signext %c), !dbg !745
  %tobool14 = icmp ne i32 %call13, 0, !dbg !746
  %lnot15 = xor i1 %tobool14, true, !dbg !746
  %lnot.ext16 = zext i1 %lnot15 to i32, !dbg !746
  br label %return, !dbg !747

sw.default:                                       ; preds = %entry
  %conv17 = sext i8 %c to i32, !dbg !748
  %arrayidx18 = getelementptr inbounds i8, i8* %str, i64 0, !dbg !749
  %1 = load i8, i8* %arrayidx18, align 1, !dbg !749
  %conv19 = sext i8 %1 to i32, !dbg !749
  %cmp = icmp eq i32 %conv17, %conv19, !dbg !750
  %conv20 = zext i1 %cmp to i32, !dbg !750
  br label %return, !dbg !751

return:                                           ; preds = %sw.default, %sw.bb12, %sw.bb10, %sw.bb5, %sw.bb3, %sw.bb1, %sw.bb
  %retval.0 = phi i32 [ %conv20, %sw.default ], [ %lnot.ext16, %sw.bb12 ], [ %call11, %sw.bb10 ], [ %lnot.ext9, %sw.bb5 ], [ %call4, %sw.bb3 ], [ %lnot.ext, %sw.bb1 ], [ %call, %sw.bb ], !dbg !752
  ret i32 %retval.0, !dbg !753
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @ismetachar(i8 signext %c) #0 !dbg !754 {
entry:
  call void @llvm.dbg.value(metadata i8 %c, metadata !755, metadata !DIExpression()), !dbg !756
  %conv = sext i8 %c to i32, !dbg !757
  %cmp = icmp eq i32 %conv, 115, !dbg !758
  call void @llvm.pseudoprobe(i64 566044644853591191, i64 1, i32 0, i64 -1), !dbg !759
  br i1 %cmp, label %lor.end, label %lor.lhs.false, !dbg !759

lor.lhs.false:                                    ; preds = %entry
  %conv2 = sext i8 %c to i32, !dbg !760
  %cmp3 = icmp eq i32 %conv2, 83, !dbg !761
  call void @llvm.pseudoprobe(i64 566044644853591191, i64 2, i32 0, i64 -1), !dbg !762
  br i1 %cmp3, label %lor.end, label %lor.lhs.false5, !dbg !762

lor.lhs.false5:                                   ; preds = %lor.lhs.false
  %conv6 = sext i8 %c to i32, !dbg !763
  %cmp7 = icmp eq i32 %conv6, 119, !dbg !764
  call void @llvm.pseudoprobe(i64 566044644853591191, i64 3, i32 0, i64 -1), !dbg !765
  br i1 %cmp7, label %lor.end, label %lor.lhs.false9, !dbg !765

lor.lhs.false9:                                   ; preds = %lor.lhs.false5
  %conv10 = sext i8 %c to i32, !dbg !766
  %cmp11 = icmp eq i32 %conv10, 87, !dbg !767
  call void @llvm.pseudoprobe(i64 566044644853591191, i64 4, i32 0, i64 -1), !dbg !768
  br i1 %cmp11, label %lor.end, label %lor.lhs.false13, !dbg !768

lor.lhs.false13:                                  ; preds = %lor.lhs.false9
  %conv14 = sext i8 %c to i32, !dbg !769
  %cmp15 = icmp eq i32 %conv14, 100, !dbg !770
  call void @llvm.pseudoprobe(i64 566044644853591191, i64 5, i32 0, i64 -1), !dbg !771
  br i1 %cmp15, label %replicated.bb, label %lor.rhs, !dbg !771

lor.rhs:                                          ; preds = %lor.lhs.false13
  %conv17 = sext i8 %c to i32, !dbg !772
  %cmp18 = icmp eq i32 %conv17, 68, !dbg !773
  br label %lor.end, !dbg !771

lor.end:                                          ; preds = %replicated.bb, %lor.rhs, %lor.lhs.false9, %lor.lhs.false5, %lor.lhs.false, %entry
  %0 = phi i1 [ true, %replicated.bb ], [ true, %lor.lhs.false9 ], [ true, %lor.lhs.false5 ], [ true, %lor.lhs.false ], [ true, %entry ], [ %cmp18, %lor.rhs ]
  %lor.ext = zext i1 %0 to i32, !dbg !771
  ret i32 %lor.ext, !dbg !774

replicated.bb:                                    ; preds = %lor.lhs.false13
  br label %lor.end
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @re_print(%struct.regex_t* %pattern) #0 !dbg !775 {
entry:
  %types = alloca [17 x i8*], align 16
  call void @llvm.dbg.value(metadata %struct.regex_t* %pattern, metadata !778, metadata !DIExpression()), !dbg !779
  call void @llvm.dbg.declare(metadata [17 x i8*]* %types, metadata !780, metadata !DIExpression()), !dbg !784
  %0 = bitcast [17 x i8*]* %types to i8*, !dbg !784
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 16 %0, i8* align 16 bitcast ([17 x i8*]* @__const.re_print.types to i8*), i64 136, i1 false), !dbg !784
  call void @llvm.dbg.value(metadata i32 0, metadata !785, metadata !DIExpression()), !dbg !779
  br label %for.cond, !dbg !786

for.cond:                                         ; preds = %for.inc57, %entry
  %i.0 = phi i32 [ 0, %entry ], [ %inc58, %for.inc57 ], !dbg !788
  call void @llvm.dbg.value(metadata i32 %i.0, metadata !785, metadata !DIExpression()), !dbg !779
  %cmp = icmp slt i32 %i.0, 30, !dbg !789
  call void @llvm.pseudoprobe(i64 -5920538410136741927, i64 1, i32 0, i64 -1), !dbg !791
  br i1 %cmp, label %for.body, label %for.end59, !dbg !791

for.body:                                         ; preds = %for.cond
  %idxprom = sext i32 %i.0 to i64, !dbg !792
  %arrayidx = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom, !dbg !792
  %type = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx, i32 0, i32 0, !dbg !795
  %1 = load i8, i8* %type, align 8, !dbg !795
  %conv = zext i8 %1 to i32, !dbg !792
  %cmp1 = icmp eq i32 %conv, 0, !dbg !796
  call void @llvm.pseudoprobe(i64 -5920538410136741927, i64 2, i32 0, i64 -1), !dbg !797
  br i1 %cmp1, label %if.then, label %if.end, !dbg !797

if.then:                                          ; preds = %for.body
  br label %for.end59, !dbg !798

if.end:                                           ; preds = %for.body
  %idxprom3 = sext i32 %i.0 to i64, !dbg !800
  %arrayidx4 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom3, !dbg !800
  %type5 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx4, i32 0, i32 0, !dbg !801
  %2 = load i8, i8* %type5, align 8, !dbg !801
  %idxprom6 = zext i8 %2 to i64, !dbg !802
  %arrayidx7 = getelementptr inbounds [17 x i8*], [17 x i8*]* %types, i64 0, i64 %idxprom6, !dbg !802
  %3 = load i8*, i8** %arrayidx7, align 8, !dbg !802
  %call = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @.str.17, i64 0, i64 0), i8* %3), !dbg !803
  %idxprom8 = sext i32 %i.0 to i64, !dbg !804
  %arrayidx9 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom8, !dbg !804
  %type10 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx9, i32 0, i32 0, !dbg !806
  %4 = load i8, i8* %type10, align 8, !dbg !806
  %conv11 = zext i8 %4 to i32, !dbg !804
  %cmp12 = icmp eq i32 %conv11, 8, !dbg !807
  call void @llvm.pseudoprobe(i64 -5920538410136741927, i64 3, i32 0, i64 -1), !dbg !808
  br i1 %cmp12, label %if.then20, label %lor.lhs.false, !dbg !808

lor.lhs.false:                                    ; preds = %if.end
  %idxprom14 = sext i32 %i.0 to i64, !dbg !809
  %arrayidx15 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom14, !dbg !809
  %type16 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx15, i32 0, i32 0, !dbg !810
  %5 = load i8, i8* %type16, align 8, !dbg !810
  %conv17 = zext i8 %5 to i32, !dbg !809
  %cmp18 = icmp eq i32 %conv17, 9, !dbg !811
  call void @llvm.pseudoprobe(i64 -5920538410136741927, i64 4, i32 0, i64 -1), !dbg !812
  br i1 %cmp18, label %if.then20, label %if.else, !dbg !812

if.then20:                                        ; preds = %lor.lhs.false, %if.end
  %call21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.str.18, i64 0, i64 0)), !dbg !813
  call void @llvm.dbg.value(metadata i32 0, metadata !815, metadata !DIExpression()), !dbg !779
  br label %for.cond22, !dbg !816

for.cond22:                                       ; preds = %for.inc, %if.then20
  %j.0 = phi i32 [ 0, %if.then20 ], [ %inc, %for.inc ], !dbg !818
  call void @llvm.dbg.value(metadata i32 %j.0, metadata !815, metadata !DIExpression()), !dbg !779
  %cmp23 = icmp slt i32 %j.0, 40, !dbg !819
  call void @llvm.pseudoprobe(i64 -5920538410136741927, i64 5, i32 0, i64 -1), !dbg !821
  br i1 %cmp23, label %for.body25, label %for.end, !dbg !821

for.body25:                                       ; preds = %for.cond22
  %idxprom26 = sext i32 %i.0 to i64, !dbg !822
  %arrayidx27 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom26, !dbg !822
  %u = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx27, i32 0, i32 1, !dbg !824
  %ccl = bitcast %union.anon* %u to i8**, !dbg !825
  %6 = load i8*, i8** %ccl, align 8, !dbg !825
  %idxprom28 = sext i32 %j.0 to i64, !dbg !822
  %arrayidx29 = getelementptr inbounds i8, i8* %6, i64 %idxprom28, !dbg !822
  %7 = load i8, i8* %arrayidx29, align 1, !dbg !822
  call void @llvm.dbg.value(metadata i8 %7, metadata !826, metadata !DIExpression()), !dbg !779
  %conv30 = sext i8 %7 to i32, !dbg !827
  %cmp31 = icmp eq i32 %conv30, 0, !dbg !829
  call void @llvm.pseudoprobe(i64 -5920538410136741927, i64 6, i32 0, i64 -1), !dbg !830
  br i1 %cmp31, label %if.then37, label %lor.lhs.false33, !dbg !830

lor.lhs.false33:                                  ; preds = %for.body25
  %conv34 = sext i8 %7 to i32, !dbg !831
  %cmp35 = icmp eq i32 %conv34, 93, !dbg !832
  call void @llvm.pseudoprobe(i64 -5920538410136741927, i64 7, i32 0, i64 -1), !dbg !833
  br i1 %cmp35, label %if.then37, label %if.end38, !dbg !833

if.then37:                                        ; preds = %lor.lhs.false33, %for.body25
  br label %for.end, !dbg !834

if.end38:                                         ; preds = %lor.lhs.false33
  %conv39 = sext i8 %7 to i32, !dbg !836
  %call40 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.str.19, i64 0, i64 0), i32 %conv39), !dbg !837
  br label %for.inc, !dbg !838

for.inc:                                          ; preds = %if.end38
  %inc = add nsw i32 %j.0, 1, !dbg !839
  call void @llvm.dbg.value(metadata i32 %inc, metadata !815, metadata !DIExpression()), !dbg !779
  br label %for.cond22, !dbg !840, !llvm.loop !841

for.end:                                          ; preds = %if.then37, %for.cond22
  %call41 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str.20, i64 0, i64 0)), !dbg !843
  br label %if.end55, !dbg !844

if.else:                                          ; preds = %lor.lhs.false
  %idxprom42 = sext i32 %i.0 to i64, !dbg !845
  %arrayidx43 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom42, !dbg !845
  %type44 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx43, i32 0, i32 0, !dbg !847
  %8 = load i8, i8* %type44, align 8, !dbg !847
  %conv45 = zext i8 %8 to i32, !dbg !845
  %cmp46 = icmp eq i32 %conv45, 7, !dbg !848
  call void @llvm.pseudoprobe(i64 -5920538410136741927, i64 8, i32 0, i64 -1), !dbg !849
  br i1 %cmp46, label %if.then48, label %if.end54, !dbg !849

if.then48:                                        ; preds = %if.else
  %idxprom49 = sext i32 %i.0 to i64, !dbg !850
  %arrayidx50 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %pattern, i64 %idxprom49, !dbg !850
  %u51 = getelementptr inbounds %struct.regex_t, %struct.regex_t* %arrayidx50, i32 0, i32 1, !dbg !852
  %ch = bitcast %union.anon* %u51 to i8*, !dbg !853
  %9 = load i8, i8* %ch, align 8, !dbg !853
  %conv52 = zext i8 %9 to i32, !dbg !850
  %call53 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.21, i64 0, i64 0), i32 %conv52), !dbg !854
  br label %if.end54, !dbg !855

if.end54:                                         ; preds = %if.then48, %if.else
  br label %if.end55

if.end55:                                         ; preds = %if.end54, %for.end
  %call56 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str.22, i64 0, i64 0)), !dbg !856
  br label %for.inc57, !dbg !857

for.inc57:                                        ; preds = %if.end55
  %inc58 = add nsw i32 %i.0, 1, !dbg !858
  call void @llvm.dbg.value(metadata i32 %inc58, metadata !785, metadata !DIExpression()), !dbg !779
  br label %for.cond, !dbg !859, !llvm.loop !860

for.end59:                                        ; preds = %if.then, %for.cond
  ret void, !dbg !862
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #3

declare dso_local i32 @printf(i8*, ...) #4

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !863 {
entry:
  %corpus = alloca [4096 x i8*], align 16
  %pattern_ids = alloca [4096 x i8], align 16
  %expected_matches = alloca [4096 x i32], align 16
  %seed = alloca i32, align 4
  %match_length = alloca i32, align 4
  call void @llvm.dbg.declare(metadata [4096 x i8*]* %corpus, metadata !866, metadata !DIExpression()), !dbg !870
  call void @llvm.dbg.declare(metadata [4096 x i8]* %pattern_ids, metadata !871, metadata !DIExpression()), !dbg !873
  call void @llvm.dbg.declare(metadata [4096 x i32]* %expected_matches, metadata !874, metadata !DIExpression()), !dbg !876
  call void @llvm.dbg.declare(metadata i32* %seed, metadata !877, metadata !DIExpression()), !dbg !880
  store i32 -1640531527, i32* %seed, align 4, !dbg !880
  call void @llvm.dbg.value(metadata i64 0, metadata !881, metadata !DIExpression()), !dbg !883
  br label %for.cond, !dbg !884

for.cond:                                         ; preds = %for.inc, %entry
  %i.0 = phi i64 [ 0, %entry ], [ %inc, %for.inc ], !dbg !883
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !881, metadata !DIExpression()), !dbg !883
  %cmp = icmp ult i64 %i.0, 4096, !dbg !885
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1), !dbg !887
  br i1 %cmp, label %for.body, label %for.end, !dbg !887

for.body:                                         ; preds = %for.cond
  %call = call i32 @next_u32(i32* %seed), !dbg !888
  call void @llvm.dbg.value(metadata i32 %call, metadata !890, metadata !DIExpression()), !dbg !891
  %conv = zext i32 %call to i64, !dbg !892
  %rem = urem i64 %conv, 8, !dbg !893
  call void @llvm.dbg.value(metadata i64 %rem, metadata !894, metadata !DIExpression()), !dbg !891
  %shr = lshr i32 %call, 8, !dbg !895
  %and = and i32 %shr, 1, !dbg !896
  %cmp1 = icmp ne i32 %and, 0, !dbg !897
  %conv2 = zext i1 %cmp1 to i32, !dbg !897
  call void @llvm.dbg.value(metadata i32 %conv2, metadata !898, metadata !DIExpression()), !dbg !891
  %conv3 = trunc i64 %rem to i8, !dbg !899
  %arrayidx = getelementptr inbounds [4096 x i8], [4096 x i8]* %pattern_ids, i64 0, i64 %i.0, !dbg !900
  store i8 %conv3, i8* %arrayidx, align 1, !dbg !901
  %arrayidx4 = getelementptr inbounds [4096 x i32], [4096 x i32]* %expected_matches, i64 0, i64 %i.0, !dbg !902
  store i32 %conv2, i32* %arrayidx4, align 4, !dbg !903
  %tobool = icmp ne i32 %conv2, 0, !dbg !904
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 2, i32 0, i64 -1), !dbg !904
  br i1 %tobool, label %cond.true, label %cond.false, !dbg !904

cond.true:                                        ; preds = %for.body
  %arrayidx5 = getelementptr inbounds [8 x %struct.RegexCase], [8 x %struct.RegexCase]* @k_cases, i64 0, i64 %rem, !dbg !905
  %matching_text = getelementptr inbounds %struct.RegexCase, %struct.RegexCase* %arrayidx5, i32 0, i32 1, !dbg !906
  %0 = load i8*, i8** %matching_text, align 8, !dbg !906
  br label %cond.end, !dbg !904

cond.false:                                       ; preds = %for.body
  %arrayidx6 = getelementptr inbounds [8 x %struct.RegexCase], [8 x %struct.RegexCase]* @k_cases, i64 0, i64 %rem, !dbg !907
  %failing_text = getelementptr inbounds %struct.RegexCase, %struct.RegexCase* %arrayidx6, i32 0, i32 2, !dbg !908
  %1 = load i8*, i8** %failing_text, align 8, !dbg !908
  br label %cond.end, !dbg !904

cond.end:                                         ; preds = %cond.false, %cond.true
  %cond = phi i8* [ %0, %cond.true ], [ %1, %cond.false ], !dbg !904
  %arrayidx7 = getelementptr inbounds [4096 x i8*], [4096 x i8*]* %corpus, i64 0, i64 %i.0, !dbg !909
  store i8* %cond, i8** %arrayidx7, align 8, !dbg !910
  br label %for.inc, !dbg !911

for.inc:                                          ; preds = %cond.end
  %inc = add i64 %i.0, 1, !dbg !912
  call void @llvm.dbg.value(metadata i64 %inc, metadata !881, metadata !DIExpression()), !dbg !883
  br label %for.cond, !dbg !913, !llvm.loop !914

for.end:                                          ; preds = %for.cond
  %call8 = call i64 @read_repeats(), !dbg !916
  call void @llvm.dbg.value(metadata i64 %call8, metadata !917, metadata !DIExpression()), !dbg !919
  call void @llvm.dbg.value(metadata i64 0, metadata !920, metadata !DIExpression()), !dbg !919
  store i32 608135816, i32* %seed, align 4, !dbg !921
  call void @llvm.dbg.value(metadata i64 0, metadata !922, metadata !DIExpression()), !dbg !924
  br label %for.cond10, !dbg !925

for.cond10:                                       ; preds = %for.inc35, %for.end
  %checksum.0 = phi i64 [ 0, %for.end ], [ %add34, %for.inc35 ], !dbg !919
  %i9.0 = phi i64 [ 0, %for.end ], [ %inc36, %for.inc35 ], !dbg !924
  call void @llvm.dbg.value(metadata i64 %i9.0, metadata !922, metadata !DIExpression()), !dbg !924
  call void @llvm.dbg.value(metadata i64 %checksum.0, metadata !920, metadata !DIExpression()), !dbg !919
  %cmp11 = icmp slt i64 %i9.0, %call8, !dbg !926
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 3, i32 0, i64 -1), !dbg !928
  br i1 %cmp11, label %for.body13, label %for.end37, !dbg !928

for.body13:                                       ; preds = %for.cond10
  %call15 = call i32 @next_u32(i32* %seed), !dbg !929
  call void @llvm.dbg.value(metadata i32 %call15, metadata !931, metadata !DIExpression()), !dbg !932
  %and16 = and i32 %call15, 4095, !dbg !933
  %conv17 = zext i32 %and16 to i64, !dbg !934
  call void @llvm.dbg.value(metadata i64 %conv17, metadata !935, metadata !DIExpression()), !dbg !932
  %arrayidx19 = getelementptr inbounds [4096 x i8], [4096 x i8]* %pattern_ids, i64 0, i64 %conv17, !dbg !936
  %2 = load i8, i8* %arrayidx19, align 1, !dbg !936
  %conv20 = zext i8 %2 to i64, !dbg !936
  call void @llvm.dbg.value(metadata i64 %conv20, metadata !937, metadata !DIExpression()), !dbg !932
  call void @llvm.dbg.declare(metadata i32* %match_length, metadata !938, metadata !DIExpression()), !dbg !939
  store i32 0, i32* %match_length, align 4, !dbg !939
  %arrayidx21 = getelementptr inbounds [8 x %struct.RegexCase], [8 x %struct.RegexCase]* @k_cases, i64 0, i64 %conv20, !dbg !940
  %pattern = getelementptr inbounds %struct.RegexCase, %struct.RegexCase* %arrayidx21, i32 0, i32 0, !dbg !941
  %3 = load i8*, i8** %pattern, align 8, !dbg !941
  %call22 = call %struct.regex_t* @re_compile(i8* %3), !dbg !942
  call void @llvm.dbg.value(metadata %struct.regex_t* %call22, metadata !943, metadata !DIExpression()), !dbg !932
  %arrayidx23 = getelementptr inbounds [4096 x i8*], [4096 x i8*]* %corpus, i64 0, i64 %conv17, !dbg !947
  %4 = load i8*, i8** %arrayidx23, align 8, !dbg !947
  %call24 = call i32 @re_matchp(%struct.regex_t* %call22, i8* %4, i32* %match_length), !dbg !948
  call void @llvm.dbg.value(metadata i32 %call24, metadata !949, metadata !DIExpression()), !dbg !932
  %cmp25 = icmp sge i32 %call24, 0, !dbg !950
  %conv26 = zext i1 %cmp25 to i32, !dbg !950
  call void @llvm.dbg.value(metadata i32 %conv26, metadata !951, metadata !DIExpression()), !dbg !932
  %arrayidx27 = getelementptr inbounds [4096 x i32], [4096 x i32]* %expected_matches, i64 0, i64 %conv17, !dbg !952
  %5 = load i32, i32* %arrayidx27, align 4, !dbg !952
  %cmp28 = icmp eq i32 %conv26, %5, !dbg !953
  %conv29 = zext i1 %cmp28 to i32, !dbg !953
  %conv30 = sext i32 %conv29 to i64, !dbg !954
  %add = add i64 %checksum.0, %conv30, !dbg !955
  call void @llvm.dbg.value(metadata i64 %add, metadata !920, metadata !DIExpression()), !dbg !919
  %6 = load i32, i32* %match_length, align 4, !dbg !956
  %add31 = add nsw i32 %6, 1, !dbg !957
  %conv32 = sext i32 %add31 to i64, !dbg !958
  %add33 = add i64 %conv20, 3, !dbg !959
  %mul = mul i64 %conv32, %add33, !dbg !960
  %add34 = add i64 %add, %mul, !dbg !961
  call void @llvm.dbg.value(metadata i64 %add34, metadata !920, metadata !DIExpression()), !dbg !919
  br label %for.inc35, !dbg !962

for.inc35:                                        ; preds = %for.body13
  %inc36 = add nsw i64 %i9.0, 1, !dbg !963
  call void @llvm.dbg.value(metadata i64 %inc36, metadata !922, metadata !DIExpression()), !dbg !924
  br label %for.cond10, !dbg !964, !llvm.loop !965

for.end37:                                        ; preds = %for.cond10
  %call38 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str.23, i64 0, i64 0), i64 %checksum.0), !dbg !967
  ret i32 0, !dbg !968
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @next_u32(i32* %state) #0 !dbg !969 {
entry:
  call void @llvm.dbg.value(metadata i32* %state, metadata !973, metadata !DIExpression()), !dbg !974
  %0 = load i32, i32* %state, align 4, !dbg !975
  call void @llvm.dbg.value(metadata i32 %0, metadata !976, metadata !DIExpression()), !dbg !974
  %shl = shl i32 %0, 13, !dbg !977
  %xor = xor i32 %0, %shl, !dbg !978
  call void @llvm.dbg.value(metadata i32 %xor, metadata !976, metadata !DIExpression()), !dbg !974
  %shr = lshr i32 %xor, 17, !dbg !979
  %xor1 = xor i32 %xor, %shr, !dbg !980
  call void @llvm.dbg.value(metadata i32 %xor1, metadata !976, metadata !DIExpression()), !dbg !974
  %shl2 = shl i32 %xor1, 5, !dbg !981
  %xor3 = xor i32 %xor1, %shl2, !dbg !982
  call void @llvm.dbg.value(metadata i32 %xor3, metadata !976, metadata !DIExpression()), !dbg !974
  store i32 %xor3, i32* %state, align 4, !dbg !983
  ret i32 %xor3, !dbg !984
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @read_repeats() #0 !dbg !985 {
entry:
  %end = alloca i8*, align 8
  %call = call i8* @getenv(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @.str.25, i64 0, i64 0)) #8, !dbg !988
  call void @llvm.dbg.value(metadata i8* %call, metadata !989, metadata !DIExpression()), !dbg !990
  %cmp = icmp eq i8* %call, null, !dbg !991
  call void @llvm.pseudoprobe(i64 2349780079100891653, i64 1, i32 0, i64 -1), !dbg !993
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !993

lor.lhs.false:                                    ; preds = %entry
  %arrayidx = getelementptr inbounds i8, i8* %call, i64 0, !dbg !994
  %0 = load i8, i8* %arrayidx, align 1, !dbg !994
  %conv = sext i8 %0 to i32, !dbg !994
  %cmp1 = icmp eq i32 %conv, 0, !dbg !995
  call void @llvm.pseudoprobe(i64 2349780079100891653, i64 2, i32 0, i64 -1), !dbg !996
  br i1 %cmp1, label %if.then, label %if.end, !dbg !996

if.then:                                          ; preds = %lor.lhs.false, %entry
  br label %return, !dbg !997

if.end:                                           ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i8** %end, metadata !999, metadata !DIExpression()), !dbg !1001
  store i8* null, i8** %end, align 8, !dbg !1001
  %call3 = call i64 @strtol(i8* %call, i8** %end, i32 10) #8, !dbg !1002
  call void @llvm.dbg.value(metadata i64 %call3, metadata !1003, metadata !DIExpression()), !dbg !990
  %1 = load i8*, i8** %end, align 8, !dbg !1004
  %cmp4 = icmp eq i8* %1, %call, !dbg !1006
  call void @llvm.pseudoprobe(i64 2349780079100891653, i64 3, i32 0, i64 -1), !dbg !1007
  br i1 %cmp4, label %if.then9, label %lor.lhs.false6, !dbg !1007

lor.lhs.false6:                                   ; preds = %if.end
  %cmp7 = icmp sle i64 %call3, 0, !dbg !1008
  call void @llvm.pseudoprobe(i64 2349780079100891653, i64 4, i32 0, i64 -1), !dbg !1009
  br i1 %cmp7, label %if.then9, label %if.end10, !dbg !1009

if.then9:                                         ; preds = %lor.lhs.false6, %if.end
  br label %return, !dbg !1010

if.end10:                                         ; preds = %lor.lhs.false6
  br label %return, !dbg !1012

return:                                           ; preds = %if.end10, %if.then9, %if.then
  %retval.0 = phi i64 [ 2000000, %if.then ], [ 2000000, %if.then9 ], [ %call3, %if.end10 ], !dbg !990
  ret i64 %retval.0, !dbg !1013
}

; Function Attrs: nounwind
declare dso_local i8* @getenv(i8*) #5

; Function Attrs: nounwind
declare dso_local i64 @strtol(i8*, i8**, i32) #5

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

; Function Attrs: inaccessiblememonly nounwind willreturn
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #6

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { nounwind readnone willreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { argmemonly nofree nounwind willreturn }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { inaccessiblememonly nounwind willreturn }
attributes #7 = { nounwind readnone willreturn }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!22, !75}
!llvm.ident = !{!102, !102}
!llvm.module.flags = !{!103, !104, !105, !106, !107}
!llvm.pseudo_probe_desc = !{!108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120}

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
!108 = !{i64 -3160237883566560241, i64 1344112468873, !"re_compile"}
!109 = !{i64 6156376879687507410, i64 311937358064, !"re_matchp"}
!110 = !{i64 -5811047634379329610, i64 468069720532, !"matchpattern"}
!111 = !{i64 -3030304867602452348, i64 260366254133, !"matchquestion"}
!112 = !{i64 4854222882649785262, i64 258929051734, !"matchstar"}
!113 = !{i64 2267040911913859296, i64 258929051734, !"matchplus"}
!114 = !{i64 7114929739497098041, i64 551161333618, !"matchcharclass"}
!115 = !{i64 2959158454053725647, i64 86898377091, !"matchalphanum"}
!116 = !{i64 -3448199240109051954, i64 260532414771, !"matchrange"}
!117 = !{i64 566044644853591191, i64 209782519957, !"ismetachar"}
!118 = !{i64 -5920538410136741927, i64 465404461393, !"re_print"}
!119 = !{i64 -2624081020897602054, i64 241458331556, !"main"}
!120 = !{i64 2349780079100891653, i64 189875178440, !"read_repeats"}
!121 = distinct !DISubprogram(name: "re_match", scope: !3, file: !3, line: 73, type: !122, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !22, retainedNodes: !68)
!122 = !DISubroutineType(types: !123)
!123 = !{!60, !19, !19, !124}
!124 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!125 = !DILocalVariable(name: "pattern", arg: 1, scope: !121, file: !3, line: 73, type: !19)
!126 = !DILocation(line: 0, scope: !121)
!127 = !DILocalVariable(name: "text", arg: 2, scope: !121, file: !3, line: 73, type: !19)
!128 = !DILocalVariable(name: "matchlength", arg: 3, scope: !121, file: !3, line: 73, type: !124)
!129 = !DILocation(line: 75, column: 20, scope: !121)
!130 = !DILocation(line: 75, column: 10, scope: !121)
!131 = !DILocation(line: 75, column: 3, scope: !121)
!132 = !DILocalVariable(name: "pattern", arg: 1, scope: !2, file: !3, line: 109, type: !19)
!133 = !DILocation(line: 0, scope: !2)
!134 = !DILocalVariable(name: "ccl_bufidx", scope: !2, file: !3, line: 116, type: !60)
!135 = !DILocalVariable(name: "i", scope: !2, file: !3, line: 119, type: !60)
!136 = !DILocalVariable(name: "j", scope: !2, file: !3, line: 120, type: !60)
!137 = !DILocation(line: 122, column: 3, scope: !2)
!138 = !DILocation(line: 116, column: 7, scope: !2)
!139 = !DILocation(line: 122, column: 10, scope: !2)
!140 = !DILocation(line: 122, column: 21, scope: !2)
!141 = !DILocation(line: 122, column: 29, scope: !2)
!142 = !DILocation(line: 122, column: 34, scope: !2)
!143 = !DILocation(line: 122, column: 37, scope: !2)
!144 = !DILocation(line: 124, column: 9, scope: !145)
!145 = distinct !DILexicalBlock(scope: !2, file: !3, line: 123, column: 3)
!146 = !DILocalVariable(name: "c", scope: !2, file: !3, line: 118, type: !21)
!147 = !DILocation(line: 126, column: 13, scope: !145)
!148 = !DILocation(line: 126, column: 5, scope: !145)
!149 = !DILocation(line: 129, column: 22, scope: !150)
!150 = distinct !DILexicalBlock(scope: !151, file: !3, line: 129, column: 17)
!151 = distinct !DILexicalBlock(scope: !145, file: !3, line: 127, column: 5)
!152 = !DILocation(line: 129, column: 37, scope: !150)
!153 = !DILocation(line: 129, column: 42, scope: !150)
!154 = !DILocation(line: 129, column: 63, scope: !151)
!155 = !DILocation(line: 130, column: 22, scope: !156)
!156 = distinct !DILexicalBlock(scope: !151, file: !3, line: 130, column: 17)
!157 = !DILocation(line: 130, column: 37, scope: !156)
!158 = !DILocation(line: 130, column: 42, scope: !156)
!159 = !DILocation(line: 130, column: 63, scope: !151)
!160 = !DILocation(line: 131, column: 22, scope: !161)
!161 = distinct !DILexicalBlock(scope: !151, file: !3, line: 131, column: 17)
!162 = !DILocation(line: 131, column: 37, scope: !161)
!163 = !DILocation(line: 131, column: 42, scope: !161)
!164 = !DILocation(line: 131, column: 63, scope: !151)
!165 = !DILocation(line: 132, column: 22, scope: !166)
!166 = distinct !DILexicalBlock(scope: !151, file: !3, line: 132, column: 17)
!167 = !DILocation(line: 132, column: 37, scope: !166)
!168 = !DILocation(line: 132, column: 42, scope: !166)
!169 = !DILocation(line: 132, column: 63, scope: !151)
!170 = !DILocation(line: 133, column: 22, scope: !171)
!171 = distinct !DILexicalBlock(scope: !151, file: !3, line: 133, column: 17)
!172 = !DILocation(line: 133, column: 37, scope: !171)
!173 = !DILocation(line: 133, column: 42, scope: !171)
!174 = !DILocation(line: 133, column: 63, scope: !151)
!175 = !DILocation(line: 134, column: 22, scope: !176)
!176 = distinct !DILexicalBlock(scope: !151, file: !3, line: 134, column: 17)
!177 = !DILocation(line: 134, column: 37, scope: !176)
!178 = !DILocation(line: 134, column: 42, scope: !176)
!179 = !DILocation(line: 134, column: 63, scope: !151)
!180 = !DILocation(line: 140, column: 22, scope: !181)
!181 = distinct !DILexicalBlock(scope: !182, file: !3, line: 140, column: 13)
!182 = distinct !DILexicalBlock(scope: !151, file: !3, line: 139, column: 7)
!183 = !DILocation(line: 140, column: 13, scope: !181)
!184 = !DILocation(line: 140, column: 26, scope: !181)
!185 = !DILocation(line: 140, column: 13, scope: !182)
!186 = !DILocation(line: 143, column: 13, scope: !187)
!187 = distinct !DILexicalBlock(scope: !181, file: !3, line: 141, column: 9)
!188 = !DILocation(line: 145, column: 19, scope: !187)
!189 = !DILocation(line: 145, column: 11, scope: !187)
!190 = !DILocation(line: 148, column: 28, scope: !191)
!191 = distinct !DILexicalBlock(scope: !192, file: !3, line: 148, column: 23)
!192 = distinct !DILexicalBlock(scope: !187, file: !3, line: 146, column: 11)
!193 = !DILocation(line: 148, column: 43, scope: !191)
!194 = !DILocation(line: 148, column: 48, scope: !191)
!195 = !DILocation(line: 148, column: 70, scope: !192)
!196 = !DILocation(line: 149, column: 28, scope: !197)
!197 = distinct !DILexicalBlock(scope: !192, file: !3, line: 149, column: 23)
!198 = !DILocation(line: 149, column: 43, scope: !197)
!199 = !DILocation(line: 149, column: 48, scope: !197)
!200 = !DILocation(line: 149, column: 70, scope: !192)
!201 = !DILocation(line: 150, column: 28, scope: !202)
!202 = distinct !DILexicalBlock(scope: !192, file: !3, line: 150, column: 23)
!203 = !DILocation(line: 150, column: 43, scope: !202)
!204 = !DILocation(line: 150, column: 48, scope: !202)
!205 = !DILocation(line: 150, column: 70, scope: !192)
!206 = !DILocation(line: 151, column: 28, scope: !207)
!207 = distinct !DILexicalBlock(scope: !192, file: !3, line: 151, column: 23)
!208 = !DILocation(line: 151, column: 43, scope: !207)
!209 = !DILocation(line: 151, column: 48, scope: !207)
!210 = !DILocation(line: 151, column: 70, scope: !192)
!211 = !DILocation(line: 152, column: 28, scope: !212)
!212 = distinct !DILexicalBlock(scope: !192, file: !3, line: 152, column: 23)
!213 = !DILocation(line: 152, column: 43, scope: !212)
!214 = !DILocation(line: 152, column: 48, scope: !212)
!215 = !DILocation(line: 152, column: 70, scope: !192)
!216 = !DILocation(line: 153, column: 28, scope: !217)
!217 = distinct !DILexicalBlock(scope: !192, file: !3, line: 153, column: 23)
!218 = !DILocation(line: 153, column: 43, scope: !217)
!219 = !DILocation(line: 153, column: 48, scope: !217)
!220 = !DILocation(line: 153, column: 70, scope: !192)
!221 = !DILocation(line: 158, column: 15, scope: !222)
!222 = distinct !DILexicalBlock(scope: !192, file: !3, line: 157, column: 13)
!223 = !DILocation(line: 158, column: 30, scope: !222)
!224 = !DILocation(line: 158, column: 35, scope: !222)
!225 = !DILocation(line: 159, column: 37, scope: !222)
!226 = !DILocation(line: 159, column: 15, scope: !222)
!227 = !DILocation(line: 159, column: 30, scope: !222)
!228 = !DILocation(line: 159, column: 32, scope: !222)
!229 = !DILocation(line: 159, column: 35, scope: !222)
!230 = !DILocation(line: 160, column: 15, scope: !192)
!231 = !DILocation(line: 162, column: 9, scope: !187)
!232 = !DILocation(line: 171, column: 9, scope: !151)
!233 = !DILocalVariable(name: "buf_begin", scope: !234, file: !3, line: 177, type: !60)
!234 = distinct !DILexicalBlock(scope: !151, file: !3, line: 175, column: 7)
!235 = !DILocation(line: 0, scope: !234)
!236 = !DILocation(line: 180, column: 22, scope: !237)
!237 = distinct !DILexicalBlock(scope: !234, file: !3, line: 180, column: 13)
!238 = !DILocation(line: 180, column: 13, scope: !237)
!239 = !DILocation(line: 180, column: 26, scope: !237)
!240 = !DILocation(line: 180, column: 13, scope: !234)
!241 = !DILocation(line: 182, column: 11, scope: !242)
!242 = distinct !DILexicalBlock(scope: !237, file: !3, line: 181, column: 9)
!243 = !DILocation(line: 182, column: 26, scope: !242)
!244 = !DILocation(line: 182, column: 31, scope: !242)
!245 = !DILocation(line: 183, column: 13, scope: !242)
!246 = !DILocation(line: 184, column: 24, scope: !247)
!247 = distinct !DILexicalBlock(scope: !242, file: !3, line: 184, column: 15)
!248 = !DILocation(line: 184, column: 15, scope: !247)
!249 = !DILocation(line: 184, column: 28, scope: !247)
!250 = !DILocation(line: 184, column: 15, scope: !242)
!251 = !DILocation(line: 186, column: 13, scope: !252)
!252 = distinct !DILexicalBlock(scope: !247, file: !3, line: 185, column: 11)
!253 = !DILocation(line: 188, column: 9, scope: !242)
!254 = !DILocation(line: 191, column: 11, scope: !255)
!255 = distinct !DILexicalBlock(scope: !237, file: !3, line: 190, column: 9)
!256 = !DILocation(line: 191, column: 26, scope: !255)
!257 = !DILocation(line: 191, column: 31, scope: !255)
!258 = !DILocation(line: 195, column: 9, scope: !234)
!259 = !DILocation(line: 195, column: 29, scope: !234)
!260 = !DILocation(line: 195, column: 21, scope: !234)
!261 = !DILocation(line: 195, column: 34, scope: !234)
!262 = !DILocation(line: 196, column: 17, scope: !234)
!263 = !DILocation(line: 196, column: 21, scope: !234)
!264 = !DILocation(line: 196, column: 34, scope: !234)
!265 = !DILocation(line: 198, column: 15, scope: !266)
!266 = distinct !DILexicalBlock(scope: !267, file: !3, line: 198, column: 15)
!267 = distinct !DILexicalBlock(scope: !234, file: !3, line: 197, column: 9)
!268 = !DILocation(line: 198, column: 26, scope: !266)
!269 = !DILocation(line: 198, column: 15, scope: !267)
!270 = !DILocation(line: 200, column: 28, scope: !271)
!271 = distinct !DILexicalBlock(scope: !272, file: !3, line: 200, column: 17)
!272 = distinct !DILexicalBlock(scope: !266, file: !3, line: 199, column: 11)
!273 = !DILocation(line: 200, column: 17, scope: !272)
!274 = !DILocation(line: 203, column: 15, scope: !275)
!275 = distinct !DILexicalBlock(scope: !271, file: !3, line: 201, column: 13)
!276 = !DILocation(line: 205, column: 26, scope: !277)
!277 = distinct !DILexicalBlock(scope: !272, file: !3, line: 205, column: 17)
!278 = !DILocation(line: 205, column: 17, scope: !277)
!279 = !DILocation(line: 205, column: 30, scope: !277)
!280 = !DILocation(line: 205, column: 17, scope: !272)
!281 = !DILocation(line: 207, column: 15, scope: !282)
!282 = distinct !DILexicalBlock(scope: !277, file: !3, line: 206, column: 13)
!283 = !DILocation(line: 209, column: 46, scope: !272)
!284 = !DILocation(line: 209, column: 37, scope: !272)
!285 = !DILocation(line: 209, column: 31, scope: !272)
!286 = !DILocation(line: 209, column: 13, scope: !272)
!287 = !DILocation(line: 209, column: 35, scope: !272)
!288 = !DILocation(line: 210, column: 11, scope: !272)
!289 = !DILocation(line: 211, column: 31, scope: !290)
!290 = distinct !DILexicalBlock(scope: !266, file: !3, line: 211, column: 20)
!291 = !DILocation(line: 211, column: 20, scope: !266)
!292 = !DILocation(line: 214, column: 15, scope: !293)
!293 = distinct !DILexicalBlock(scope: !290, file: !3, line: 212, column: 11)
!294 = !DILocation(line: 216, column: 35, scope: !267)
!295 = !DILocation(line: 216, column: 29, scope: !267)
!296 = !DILocation(line: 216, column: 11, scope: !267)
!297 = !DILocation(line: 216, column: 33, scope: !267)
!298 = distinct !{!298, !258, !299, !300}
!299 = !DILocation(line: 217, column: 9, scope: !234)
!300 = !{!"llvm.loop.mustprogress"}
!301 = !DILocation(line: 218, column: 24, scope: !302)
!302 = distinct !DILexicalBlock(scope: !234, file: !3, line: 218, column: 13)
!303 = !DILocation(line: 218, column: 13, scope: !234)
!304 = !DILocation(line: 222, column: 13, scope: !305)
!305 = distinct !DILexicalBlock(scope: !302, file: !3, line: 219, column: 9)
!306 = !DILocation(line: 225, column: 27, scope: !234)
!307 = !DILocation(line: 225, column: 9, scope: !234)
!308 = !DILocation(line: 225, column: 31, scope: !234)
!309 = !DILocation(line: 226, column: 33, scope: !234)
!310 = !DILocation(line: 226, column: 9, scope: !234)
!311 = !DILocation(line: 226, column: 24, scope: !234)
!312 = !DILocation(line: 226, column: 26, scope: !234)
!313 = !DILocation(line: 226, column: 30, scope: !234)
!314 = !DILocation(line: 227, column: 9, scope: !151)
!315 = !DILocation(line: 232, column: 9, scope: !316)
!316 = distinct !DILexicalBlock(scope: !151, file: !3, line: 231, column: 7)
!317 = !DILocation(line: 232, column: 24, scope: !316)
!318 = !DILocation(line: 232, column: 29, scope: !316)
!319 = !DILocation(line: 233, column: 9, scope: !316)
!320 = !DILocation(line: 233, column: 24, scope: !316)
!321 = !DILocation(line: 233, column: 26, scope: !316)
!322 = !DILocation(line: 233, column: 29, scope: !316)
!323 = !DILocation(line: 234, column: 9, scope: !151)
!324 = !DILocation(line: 237, column: 9, scope: !325)
!325 = distinct !DILexicalBlock(scope: !145, file: !3, line: 237, column: 9)
!326 = !DILocation(line: 237, column: 20, scope: !325)
!327 = !DILocation(line: 237, column: 9, scope: !145)
!328 = !DILocation(line: 239, column: 7, scope: !329)
!329 = distinct !DILexicalBlock(scope: !325, file: !3, line: 238, column: 5)
!330 = !DILocation(line: 242, column: 7, scope: !145)
!331 = !DILocation(line: 243, column: 7, scope: !145)
!332 = distinct !{!332, !137, !333, !300}
!333 = !DILocation(line: 244, column: 3, scope: !2)
!334 = !DILocation(line: 246, column: 3, scope: !2)
!335 = !DILocation(line: 246, column: 18, scope: !2)
!336 = !DILocation(line: 246, column: 23, scope: !2)
!337 = !DILocation(line: 248, column: 3, scope: !2)
!338 = !DILocation(line: 249, column: 1, scope: !2)
!339 = distinct !DISubprogram(name: "re_matchp", scope: !3, file: !3, line: 78, type: !340, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !22, retainedNodes: !68)
!340 = !DISubroutineType(types: !341)
!341 = !{!60, !6, !19, !124}
!342 = !DILocalVariable(name: "pattern", arg: 1, scope: !339, file: !3, line: 78, type: !6)
!343 = !DILocation(line: 0, scope: !339)
!344 = !DILocalVariable(name: "text", arg: 2, scope: !339, file: !3, line: 78, type: !19)
!345 = !DILocalVariable(name: "matchlength", arg: 3, scope: !339, file: !3, line: 78, type: !124)
!346 = !DILocation(line: 80, column: 16, scope: !339)
!347 = !DILocation(line: 81, column: 15, scope: !348)
!348 = distinct !DILexicalBlock(scope: !339, file: !3, line: 81, column: 7)
!349 = !DILocation(line: 81, column: 7, scope: !339)
!350 = !DILocation(line: 83, column: 9, scope: !351)
!351 = distinct !DILexicalBlock(scope: !352, file: !3, line: 83, column: 9)
!352 = distinct !DILexicalBlock(scope: !348, file: !3, line: 82, column: 3)
!353 = !DILocation(line: 83, column: 20, scope: !351)
!354 = !DILocation(line: 83, column: 25, scope: !351)
!355 = !DILocation(line: 83, column: 9, scope: !352)
!356 = !DILocation(line: 85, column: 30, scope: !357)
!357 = distinct !DILexicalBlock(scope: !351, file: !3, line: 84, column: 5)
!358 = !DILocation(line: 85, column: 16, scope: !357)
!359 = !DILocation(line: 85, column: 15, scope: !357)
!360 = !DILocation(line: 85, column: 7, scope: !357)
!361 = !DILocalVariable(name: "idx", scope: !362, file: !3, line: 89, type: !60)
!362 = distinct !DILexicalBlock(scope: !351, file: !3, line: 88, column: 5)
!363 = !DILocation(line: 0, scope: !362)
!364 = !DILocation(line: 91, column: 7, scope: !362)
!365 = !DILocation(line: 93, column: 13, scope: !366)
!366 = distinct !DILexicalBlock(scope: !362, file: !3, line: 92, column: 7)
!367 = !DILocation(line: 95, column: 13, scope: !368)
!368 = distinct !DILexicalBlock(scope: !366, file: !3, line: 95, column: 13)
!369 = !DILocation(line: 95, column: 13, scope: !366)
!370 = !DILocation(line: 97, column: 15, scope: !371)
!371 = distinct !DILexicalBlock(scope: !372, file: !3, line: 97, column: 15)
!372 = distinct !DILexicalBlock(scope: !368, file: !3, line: 96, column: 9)
!373 = !DILocation(line: 97, column: 23, scope: !371)
!374 = !DILocation(line: 97, column: 15, scope: !372)
!375 = !DILocation(line: 98, column: 13, scope: !371)
!376 = !DILocation(line: 100, column: 11, scope: !372)
!377 = !DILocation(line: 102, column: 7, scope: !366)
!378 = !DILocation(line: 103, column: 19, scope: !362)
!379 = !DILocation(line: 103, column: 14, scope: !362)
!380 = !DILocation(line: 103, column: 22, scope: !362)
!381 = distinct !{!381, !364, !382, !300}
!382 = !DILocation(line: 103, column: 29, scope: !362)
!383 = !DILocation(line: 105, column: 3, scope: !352)
!384 = !DILocation(line: 106, column: 3, scope: !339)
!385 = !DILocation(line: 107, column: 1, scope: !339)
!386 = distinct !DISubprogram(name: "matchpattern", scope: !3, file: !3, line: 493, type: !387, scopeLine: 494, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!387 = !DISubroutineType(types: !388)
!388 = !{!60, !389, !19, !124}
!389 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!390 = !DILocalVariable(name: "pattern", arg: 1, scope: !386, file: !3, line: 493, type: !389)
!391 = !DILocation(line: 0, scope: !386)
!392 = !DILocalVariable(name: "text", arg: 2, scope: !386, file: !3, line: 493, type: !19)
!393 = !DILocalVariable(name: "matchlength", arg: 3, scope: !386, file: !3, line: 493, type: !124)
!394 = !DILocation(line: 495, column: 13, scope: !386)
!395 = !DILocalVariable(name: "pre", scope: !386, file: !3, line: 495, type: !60)
!396 = !DILocation(line: 496, column: 3, scope: !386)
!397 = !DILocation(line: 498, column: 10, scope: !398)
!398 = distinct !DILexicalBlock(scope: !399, file: !3, line: 498, column: 9)
!399 = distinct !DILexicalBlock(scope: !386, file: !3, line: 497, column: 3)
!400 = !DILocation(line: 498, column: 21, scope: !398)
!401 = !DILocation(line: 498, column: 26, scope: !398)
!402 = !DILocation(line: 498, column: 37, scope: !398)
!403 = !DILocation(line: 498, column: 41, scope: !398)
!404 = !DILocation(line: 498, column: 52, scope: !398)
!405 = !DILocation(line: 498, column: 57, scope: !398)
!406 = !DILocation(line: 498, column: 9, scope: !399)
!407 = !DILocation(line: 500, column: 28, scope: !408)
!408 = distinct !DILexicalBlock(scope: !398, file: !3, line: 499, column: 5)
!409 = !DILocation(line: 500, column: 41, scope: !408)
!410 = !DILocation(line: 500, column: 14, scope: !408)
!411 = !DILocation(line: 500, column: 7, scope: !408)
!412 = !DILocation(line: 502, column: 14, scope: !413)
!413 = distinct !DILexicalBlock(scope: !398, file: !3, line: 502, column: 14)
!414 = !DILocation(line: 502, column: 25, scope: !413)
!415 = !DILocation(line: 502, column: 30, scope: !413)
!416 = !DILocation(line: 502, column: 14, scope: !398)
!417 = !DILocation(line: 504, column: 24, scope: !418)
!418 = distinct !DILexicalBlock(scope: !413, file: !3, line: 503, column: 5)
!419 = !DILocation(line: 504, column: 37, scope: !418)
!420 = !DILocation(line: 504, column: 14, scope: !418)
!421 = !DILocation(line: 504, column: 7, scope: !418)
!422 = !DILocation(line: 506, column: 14, scope: !423)
!423 = distinct !DILexicalBlock(scope: !413, file: !3, line: 506, column: 14)
!424 = !DILocation(line: 506, column: 25, scope: !423)
!425 = !DILocation(line: 506, column: 30, scope: !423)
!426 = !DILocation(line: 506, column: 14, scope: !413)
!427 = !DILocation(line: 508, column: 24, scope: !428)
!428 = distinct !DILexicalBlock(scope: !423, file: !3, line: 507, column: 5)
!429 = !DILocation(line: 508, column: 37, scope: !428)
!430 = !DILocation(line: 508, column: 14, scope: !428)
!431 = !DILocation(line: 508, column: 7, scope: !428)
!432 = !DILocation(line: 510, column: 15, scope: !433)
!433 = distinct !DILexicalBlock(scope: !423, file: !3, line: 510, column: 14)
!434 = !DILocation(line: 510, column: 26, scope: !433)
!435 = !DILocation(line: 510, column: 31, scope: !433)
!436 = !DILocation(line: 510, column: 39, scope: !433)
!437 = !DILocation(line: 510, column: 42, scope: !433)
!438 = !DILocation(line: 510, column: 53, scope: !433)
!439 = !DILocation(line: 510, column: 58, scope: !433)
!440 = !DILocation(line: 510, column: 14, scope: !423)
!441 = !DILocation(line: 512, column: 15, scope: !442)
!442 = distinct !DILexicalBlock(scope: !433, file: !3, line: 511, column: 5)
!443 = !DILocation(line: 512, column: 23, scope: !442)
!444 = !DILocation(line: 512, column: 7, scope: !442)
!445 = !DILocation(line: 520, column: 17, scope: !399)
!446 = !DILocation(line: 521, column: 3, scope: !399)
!447 = !DILocation(line: 522, column: 11, scope: !386)
!448 = !DILocation(line: 522, column: 19, scope: !386)
!449 = !DILocation(line: 522, column: 28, scope: !386)
!450 = !DILocation(line: 522, column: 48, scope: !386)
!451 = !DILocation(line: 522, column: 57, scope: !386)
!452 = !DILocation(line: 522, column: 52, scope: !386)
!453 = !DILocation(line: 522, column: 31, scope: !386)
!454 = distinct !{!454, !396, !455, !300}
!455 = !DILocation(line: 522, column: 60, scope: !386)
!456 = !DILocation(line: 524, column: 16, scope: !386)
!457 = !DILocation(line: 525, column: 3, scope: !386)
!458 = !DILocation(line: 526, column: 1, scope: !386)
!459 = distinct !DISubprogram(name: "matchquestion", scope: !3, file: !3, line: 438, type: !460, scopeLine: 439, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!460 = !DISubroutineType(types: !461)
!461 = !{!60, !70, !389, !19, !124}
!462 = !DILocalVariable(name: "p", arg: 1, scope: !459, file: !3, line: 438, type: !70)
!463 = !DILocation(line: 438, column: 34, scope: !459)
!464 = !DILocalVariable(name: "pattern", arg: 2, scope: !459, file: !3, line: 438, type: !389)
!465 = !DILocation(line: 0, scope: !459)
!466 = !DILocalVariable(name: "text", arg: 3, scope: !459, file: !3, line: 438, type: !19)
!467 = !DILocalVariable(name: "matchlength", arg: 4, scope: !459, file: !3, line: 438, type: !124)
!468 = !DILocation(line: 440, column: 9, scope: !469)
!469 = distinct !DILexicalBlock(scope: !459, file: !3, line: 440, column: 7)
!470 = !DILocation(line: 440, column: 7, scope: !469)
!471 = !DILocation(line: 440, column: 14, scope: !469)
!472 = !DILocation(line: 440, column: 7, scope: !459)
!473 = !DILocation(line: 441, column: 5, scope: !469)
!474 = !DILocation(line: 442, column: 7, scope: !475)
!475 = distinct !DILexicalBlock(scope: !459, file: !3, line: 442, column: 7)
!476 = !DILocation(line: 442, column: 7, scope: !459)
!477 = !DILocation(line: 443, column: 7, scope: !475)
!478 = !DILocation(line: 444, column: 7, scope: !479)
!479 = distinct !DILexicalBlock(scope: !459, file: !3, line: 444, column: 7)
!480 = !DILocation(line: 444, column: 13, scope: !479)
!481 = !DILocation(line: 444, column: 33, scope: !479)
!482 = !DILocation(line: 444, column: 28, scope: !479)
!483 = !DILocation(line: 444, column: 16, scope: !479)
!484 = !DILocation(line: 444, column: 7, scope: !459)
!485 = !DILocation(line: 446, column: 9, scope: !486)
!486 = distinct !DILexicalBlock(scope: !487, file: !3, line: 446, column: 9)
!487 = distinct !DILexicalBlock(scope: !479, file: !3, line: 445, column: 3)
!488 = !DILocation(line: 446, column: 9, scope: !487)
!489 = !DILocation(line: 448, column: 21, scope: !490)
!490 = distinct !DILexicalBlock(scope: !486, file: !3, line: 447, column: 5)
!491 = !DILocation(line: 449, column: 7, scope: !490)
!492 = !DILocation(line: 451, column: 3, scope: !487)
!493 = !DILocation(line: 452, column: 3, scope: !459)
!494 = !DILocation(line: 453, column: 1, scope: !459)
!495 = distinct !DISubprogram(name: "matchstar", scope: !3, file: !3, line: 400, type: !460, scopeLine: 401, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!496 = !DILocalVariable(name: "p", arg: 1, scope: !495, file: !3, line: 400, type: !70)
!497 = !DILocation(line: 400, column: 30, scope: !495)
!498 = !DILocalVariable(name: "pattern", arg: 2, scope: !495, file: !3, line: 400, type: !389)
!499 = !DILocation(line: 0, scope: !495)
!500 = !DILocalVariable(name: "text", arg: 3, scope: !495, file: !3, line: 400, type: !19)
!501 = !DILocalVariable(name: "matchlength", arg: 4, scope: !495, file: !3, line: 400, type: !124)
!502 = !DILocation(line: 402, column: 16, scope: !495)
!503 = !DILocalVariable(name: "prelen", scope: !495, file: !3, line: 402, type: !60)
!504 = !DILocalVariable(name: "prepoint", scope: !495, file: !3, line: 403, type: !19)
!505 = !DILocation(line: 404, column: 3, scope: !495)
!506 = !DILocation(line: 404, column: 11, scope: !495)
!507 = !DILocation(line: 404, column: 19, scope: !495)
!508 = !DILocation(line: 404, column: 28, scope: !495)
!509 = !DILocation(line: 404, column: 43, scope: !495)
!510 = !DILocation(line: 404, column: 31, scope: !495)
!511 = !DILocation(line: 406, column: 9, scope: !512)
!512 = distinct !DILexicalBlock(scope: !495, file: !3, line: 405, column: 3)
!513 = !DILocation(line: 407, column: 19, scope: !512)
!514 = distinct !{!514, !505, !515, !300}
!515 = !DILocation(line: 408, column: 3, scope: !495)
!516 = !DILocation(line: 409, column: 3, scope: !495)
!517 = !DILocation(line: 409, column: 15, scope: !495)
!518 = !DILocation(line: 411, column: 35, scope: !519)
!519 = distinct !DILexicalBlock(scope: !520, file: !3, line: 411, column: 9)
!520 = distinct !DILexicalBlock(scope: !495, file: !3, line: 410, column: 3)
!521 = !DILocation(line: 411, column: 9, scope: !519)
!522 = !DILocation(line: 411, column: 9, scope: !520)
!523 = !DILocation(line: 412, column: 7, scope: !519)
!524 = !DILocation(line: 413, column: 19, scope: !520)
!525 = distinct !{!525, !516, !526, !300}
!526 = !DILocation(line: 414, column: 3, scope: !495)
!527 = !DILocation(line: 416, column: 16, scope: !495)
!528 = !DILocation(line: 417, column: 3, scope: !495)
!529 = !DILocation(line: 418, column: 1, scope: !495)
!530 = distinct !DISubprogram(name: "matchplus", scope: !3, file: !3, line: 420, type: !460, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!531 = !DILocalVariable(name: "p", arg: 1, scope: !530, file: !3, line: 420, type: !70)
!532 = !DILocation(line: 420, column: 30, scope: !530)
!533 = !DILocalVariable(name: "pattern", arg: 2, scope: !530, file: !3, line: 420, type: !389)
!534 = !DILocation(line: 0, scope: !530)
!535 = !DILocalVariable(name: "text", arg: 3, scope: !530, file: !3, line: 420, type: !19)
!536 = !DILocalVariable(name: "matchlength", arg: 4, scope: !530, file: !3, line: 420, type: !124)
!537 = !DILocalVariable(name: "prepoint", scope: !530, file: !3, line: 422, type: !19)
!538 = !DILocation(line: 423, column: 3, scope: !530)
!539 = !DILocation(line: 423, column: 11, scope: !530)
!540 = !DILocation(line: 423, column: 19, scope: !530)
!541 = !DILocation(line: 423, column: 28, scope: !530)
!542 = !DILocation(line: 423, column: 43, scope: !530)
!543 = !DILocation(line: 423, column: 31, scope: !530)
!544 = !DILocation(line: 425, column: 9, scope: !545)
!545 = distinct !DILexicalBlock(scope: !530, file: !3, line: 424, column: 3)
!546 = !DILocation(line: 426, column: 19, scope: !545)
!547 = distinct !{!547, !538, !548, !300}
!548 = !DILocation(line: 427, column: 3, scope: !530)
!549 = !DILocation(line: 428, column: 3, scope: !530)
!550 = !DILocation(line: 428, column: 15, scope: !530)
!551 = !DILocation(line: 430, column: 35, scope: !552)
!552 = distinct !DILexicalBlock(scope: !553, file: !3, line: 430, column: 9)
!553 = distinct !DILexicalBlock(scope: !530, file: !3, line: 429, column: 3)
!554 = !DILocation(line: 430, column: 9, scope: !552)
!555 = !DILocation(line: 430, column: 9, scope: !553)
!556 = !DILocation(line: 431, column: 7, scope: !552)
!557 = !DILocation(line: 432, column: 19, scope: !553)
!558 = distinct !{!558, !549, !559, !300}
!559 = !DILocation(line: 433, column: 3, scope: !530)
!560 = !DILocation(line: 435, column: 3, scope: !530)
!561 = !DILocation(line: 436, column: 1, scope: !530)
!562 = distinct !DISubprogram(name: "matchone", scope: !3, file: !3, line: 383, type: !563, scopeLine: 384, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!563 = !DISubroutineType(types: !564)
!564 = !{!60, !70, !21}
!565 = !DILocalVariable(name: "p", arg: 1, scope: !562, file: !3, line: 383, type: !70)
!566 = !DILocation(line: 383, column: 29, scope: !562)
!567 = !DILocalVariable(name: "c", arg: 2, scope: !562, file: !3, line: 383, type: !21)
!568 = !DILocation(line: 0, scope: !562)
!569 = !DILocation(line: 385, column: 13, scope: !562)
!570 = !DILocation(line: 385, column: 11, scope: !562)
!571 = !DILocation(line: 385, column: 3, scope: !562)
!572 = !DILocation(line: 387, column: 33, scope: !573)
!573 = distinct !DILexicalBlock(scope: !562, file: !3, line: 386, column: 3)
!574 = !DILocation(line: 387, column: 26, scope: !573)
!575 = !DILocation(line: 388, column: 67, scope: !573)
!576 = !DILocation(line: 388, column: 69, scope: !573)
!577 = !DILocation(line: 388, column: 34, scope: !573)
!578 = !DILocation(line: 388, column: 26, scope: !573)
!579 = !DILocation(line: 389, column: 67, scope: !573)
!580 = !DILocation(line: 389, column: 69, scope: !573)
!581 = !DILocation(line: 389, column: 34, scope: !573)
!582 = !DILocation(line: 389, column: 33, scope: !573)
!583 = !DILocation(line: 389, column: 26, scope: !573)
!584 = !DILocation(line: 390, column: 34, scope: !573)
!585 = !DILocation(line: 390, column: 26, scope: !573)
!586 = !DILocation(line: 391, column: 34, scope: !573)
!587 = !DILocation(line: 391, column: 33, scope: !573)
!588 = !DILocation(line: 391, column: 26, scope: !573)
!589 = !DILocation(line: 392, column: 34, scope: !573)
!590 = !DILocation(line: 392, column: 26, scope: !573)
!591 = !DILocation(line: 393, column: 34, scope: !573)
!592 = !DILocation(line: 393, column: 33, scope: !573)
!593 = !DILocation(line: 393, column: 26, scope: !573)
!594 = !DILocation(line: 394, column: 34, scope: !573)
!595 = !DILocation(line: 394, column: 26, scope: !573)
!596 = !DILocation(line: 395, column: 34, scope: !573)
!597 = !DILocation(line: 395, column: 33, scope: !573)
!598 = !DILocation(line: 395, column: 26, scope: !573)
!599 = !DILocation(line: 396, column: 37, scope: !573)
!600 = !DILocation(line: 396, column: 39, scope: !573)
!601 = !DILocation(line: 396, column: 35, scope: !573)
!602 = !DILocation(line: 396, column: 45, scope: !573)
!603 = !DILocation(line: 396, column: 42, scope: !573)
!604 = !DILocation(line: 396, column: 26, scope: !573)
!605 = !DILocation(line: 0, scope: !573)
!606 = !DILocation(line: 398, column: 1, scope: !562)
!607 = distinct !DISubprogram(name: "matchdot", scope: !3, file: !3, line: 317, type: !608, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!608 = !DISubroutineType(types: !609)
!609 = !{!60, !21}
!610 = !DILocalVariable(name: "c", arg: 1, scope: !607, file: !3, line: 317, type: !21)
!611 = !DILocation(line: 0, scope: !607)
!612 = !DILocation(line: 321, column: 3, scope: !607)
!613 = distinct !DISubprogram(name: "matchcharclass", scope: !3, file: !3, line: 345, type: !614, scopeLine: 346, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!614 = !DISubroutineType(types: !615)
!615 = !{!60, !21, !19}
!616 = !DILocalVariable(name: "c", arg: 1, scope: !613, file: !3, line: 345, type: !21)
!617 = !DILocation(line: 0, scope: !613)
!618 = !DILocalVariable(name: "str", arg: 2, scope: !613, file: !3, line: 345, type: !19)
!619 = !DILocation(line: 347, column: 3, scope: !613)
!620 = !DILocation(line: 349, column: 9, scope: !621)
!621 = distinct !DILexicalBlock(scope: !622, file: !3, line: 349, column: 9)
!622 = distinct !DILexicalBlock(scope: !613, file: !3, line: 348, column: 3)
!623 = !DILocation(line: 349, column: 9, scope: !622)
!624 = !DILocation(line: 351, column: 7, scope: !625)
!625 = distinct !DILexicalBlock(scope: !621, file: !3, line: 350, column: 5)
!626 = !DILocation(line: 353, column: 14, scope: !627)
!627 = distinct !DILexicalBlock(scope: !621, file: !3, line: 353, column: 14)
!628 = !DILocation(line: 353, column: 21, scope: !627)
!629 = !DILocation(line: 353, column: 14, scope: !621)
!630 = !DILocation(line: 356, column: 11, scope: !631)
!631 = distinct !DILexicalBlock(scope: !627, file: !3, line: 354, column: 5)
!632 = !DILocation(line: 357, column: 11, scope: !633)
!633 = distinct !DILexicalBlock(scope: !631, file: !3, line: 357, column: 11)
!634 = !DILocation(line: 357, column: 11, scope: !631)
!635 = !DILocation(line: 359, column: 9, scope: !636)
!636 = distinct !DILexicalBlock(scope: !633, file: !3, line: 358, column: 7)
!637 = !DILocation(line: 361, column: 17, scope: !638)
!638 = distinct !DILexicalBlock(scope: !633, file: !3, line: 361, column: 16)
!639 = !DILocation(line: 361, column: 22, scope: !638)
!640 = !DILocation(line: 361, column: 19, scope: !638)
!641 = !DILocation(line: 361, column: 30, scope: !638)
!642 = !DILocation(line: 361, column: 34, scope: !638)
!643 = !DILocation(line: 361, column: 16, scope: !633)
!644 = !DILocation(line: 363, column: 9, scope: !645)
!645 = distinct !DILexicalBlock(scope: !638, file: !3, line: 362, column: 7)
!646 = !DILocation(line: 365, column: 5, scope: !631)
!647 = !DILocation(line: 366, column: 14, scope: !648)
!648 = distinct !DILexicalBlock(scope: !627, file: !3, line: 366, column: 14)
!649 = !DILocation(line: 366, column: 19, scope: !648)
!650 = !DILocation(line: 366, column: 16, scope: !648)
!651 = !DILocation(line: 366, column: 14, scope: !627)
!652 = !DILocation(line: 368, column: 11, scope: !653)
!653 = distinct !DILexicalBlock(scope: !654, file: !3, line: 368, column: 11)
!654 = distinct !DILexicalBlock(scope: !648, file: !3, line: 367, column: 5)
!655 = !DILocation(line: 368, column: 13, scope: !653)
!656 = !DILocation(line: 368, column: 11, scope: !654)
!657 = !DILocation(line: 370, column: 18, scope: !658)
!658 = distinct !DILexicalBlock(scope: !653, file: !3, line: 369, column: 7)
!659 = !DILocation(line: 370, column: 26, scope: !658)
!660 = !DILocation(line: 370, column: 35, scope: !658)
!661 = !DILocation(line: 370, column: 39, scope: !658)
!662 = !DILocation(line: 370, column: 46, scope: !658)
!663 = !DILocation(line: 370, column: 9, scope: !658)
!664 = !DILocation(line: 374, column: 9, scope: !665)
!665 = distinct !DILexicalBlock(scope: !653, file: !3, line: 373, column: 7)
!666 = !DILocation(line: 377, column: 3, scope: !622)
!667 = !DILocation(line: 378, column: 14, scope: !613)
!668 = !DILocation(line: 378, column: 10, scope: !613)
!669 = !DILocation(line: 378, column: 17, scope: !613)
!670 = distinct !{!670, !619, !671, !300}
!671 = !DILocation(line: 378, column: 24, scope: !613)
!672 = !DILocation(line: 380, column: 3, scope: !613)
!673 = !DILocation(line: 381, column: 1, scope: !613)
!674 = distinct !DISubprogram(name: "matchdigit", scope: !3, file: !3, line: 291, type: !608, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!675 = !DILocalVariable(name: "c", arg: 1, scope: !674, file: !3, line: 291, type: !21)
!676 = !DILocation(line: 0, scope: !674)
!677 = !DILocation(line: 293, column: 10, scope: !674)
!678 = !DILocation(line: 293, column: 3, scope: !674)
!679 = distinct !DISubprogram(name: "matchalphanum", scope: !3, file: !3, line: 303, type: !608, scopeLine: 304, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!680 = !DILocalVariable(name: "c", arg: 1, scope: !679, file: !3, line: 303, type: !21)
!681 = !DILocation(line: 0, scope: !679)
!682 = !DILocation(line: 305, column: 12, scope: !679)
!683 = !DILocation(line: 305, column: 14, scope: !679)
!684 = !DILocation(line: 305, column: 22, scope: !679)
!685 = !DILocation(line: 305, column: 25, scope: !679)
!686 = !DILocation(line: 305, column: 39, scope: !679)
!687 = !DILocation(line: 305, column: 42, scope: !679)
!688 = !DILocation(line: 305, column: 3, scope: !679)
!689 = distinct !DISubprogram(name: "matchwhitespace", scope: !3, file: !3, line: 299, type: !608, scopeLine: 300, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!690 = !DILocalVariable(name: "c", arg: 1, scope: !689, file: !3, line: 299, type: !21)
!691 = !DILocation(line: 0, scope: !689)
!692 = !DILocation(line: 301, column: 10, scope: !689)
!693 = !DILocation(line: 301, column: 3, scope: !689)
!694 = distinct !DISubprogram(name: "matchalpha", scope: !3, file: !3, line: 295, type: !608, scopeLine: 296, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!695 = !DILocalVariable(name: "c", arg: 1, scope: !694, file: !3, line: 295, type: !21)
!696 = !DILocation(line: 0, scope: !694)
!697 = !DILocation(line: 297, column: 10, scope: !694)
!698 = !DILocation(line: 297, column: 3, scope: !694)
!699 = distinct !DISubprogram(name: "matchrange", scope: !3, file: !3, line: 307, type: !614, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!700 = !DILocalVariable(name: "c", arg: 1, scope: !699, file: !3, line: 307, type: !21)
!701 = !DILocation(line: 0, scope: !699)
!702 = !DILocalVariable(name: "str", arg: 2, scope: !699, file: !3, line: 307, type: !19)
!703 = !DILocation(line: 309, column: 16, scope: !699)
!704 = !DILocation(line: 309, column: 18, scope: !699)
!705 = !DILocation(line: 310, column: 12, scope: !699)
!706 = !DILocation(line: 310, column: 16, scope: !699)
!707 = !DILocation(line: 310, column: 23, scope: !699)
!708 = !DILocation(line: 311, column: 12, scope: !699)
!709 = !DILocation(line: 311, column: 16, scope: !699)
!710 = !DILocation(line: 311, column: 23, scope: !699)
!711 = !DILocation(line: 312, column: 12, scope: !699)
!712 = !DILocation(line: 312, column: 16, scope: !699)
!713 = !DILocation(line: 312, column: 23, scope: !699)
!714 = !DILocation(line: 313, column: 12, scope: !699)
!715 = !DILocation(line: 313, column: 16, scope: !699)
!716 = !DILocation(line: 313, column: 23, scope: !699)
!717 = !DILocation(line: 314, column: 12, scope: !699)
!718 = !DILocation(line: 314, column: 21, scope: !699)
!719 = !DILocation(line: 314, column: 26, scope: !699)
!720 = !DILocation(line: 314, column: 23, scope: !699)
!721 = !DILocation(line: 315, column: 17, scope: !699)
!722 = !DILocation(line: 315, column: 21, scope: !699)
!723 = !DILocation(line: 315, column: 26, scope: !699)
!724 = !DILocation(line: 315, column: 23, scope: !699)
!725 = !DILocation(line: 309, column: 3, scope: !699)
!726 = distinct !DISubprogram(name: "matchmetachar", scope: !3, file: !3, line: 331, type: !614, scopeLine: 332, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!727 = !DILocalVariable(name: "c", arg: 1, scope: !726, file: !3, line: 331, type: !21)
!728 = !DILocation(line: 0, scope: !726)
!729 = !DILocalVariable(name: "str", arg: 2, scope: !726, file: !3, line: 331, type: !19)
!730 = !DILocation(line: 333, column: 11, scope: !726)
!731 = !DILocation(line: 333, column: 3, scope: !726)
!732 = !DILocation(line: 335, column: 23, scope: !733)
!733 = distinct !DILexicalBlock(scope: !726, file: !3, line: 334, column: 3)
!734 = !DILocation(line: 335, column: 15, scope: !733)
!735 = !DILocation(line: 336, column: 23, scope: !733)
!736 = !DILocation(line: 336, column: 22, scope: !733)
!737 = !DILocation(line: 336, column: 15, scope: !733)
!738 = !DILocation(line: 337, column: 23, scope: !733)
!739 = !DILocation(line: 337, column: 15, scope: !733)
!740 = !DILocation(line: 338, column: 23, scope: !733)
!741 = !DILocation(line: 338, column: 22, scope: !733)
!742 = !DILocation(line: 338, column: 15, scope: !733)
!743 = !DILocation(line: 339, column: 23, scope: !733)
!744 = !DILocation(line: 339, column: 15, scope: !733)
!745 = !DILocation(line: 340, column: 23, scope: !733)
!746 = !DILocation(line: 340, column: 22, scope: !733)
!747 = !DILocation(line: 340, column: 15, scope: !733)
!748 = !DILocation(line: 341, column: 23, scope: !733)
!749 = !DILocation(line: 341, column: 28, scope: !733)
!750 = !DILocation(line: 341, column: 25, scope: !733)
!751 = !DILocation(line: 341, column: 15, scope: !733)
!752 = !DILocation(line: 0, scope: !733)
!753 = !DILocation(line: 343, column: 1, scope: !726)
!754 = distinct !DISubprogram(name: "ismetachar", scope: !3, file: !3, line: 326, type: !608, scopeLine: 327, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !22, retainedNodes: !68)
!755 = !DILocalVariable(name: "c", arg: 1, scope: !754, file: !3, line: 326, type: !21)
!756 = !DILocation(line: 0, scope: !754)
!757 = !DILocation(line: 328, column: 12, scope: !754)
!758 = !DILocation(line: 328, column: 14, scope: !754)
!759 = !DILocation(line: 328, column: 22, scope: !754)
!760 = !DILocation(line: 328, column: 26, scope: !754)
!761 = !DILocation(line: 328, column: 28, scope: !754)
!762 = !DILocation(line: 328, column: 36, scope: !754)
!763 = !DILocation(line: 328, column: 40, scope: !754)
!764 = !DILocation(line: 328, column: 42, scope: !754)
!765 = !DILocation(line: 328, column: 50, scope: !754)
!766 = !DILocation(line: 328, column: 54, scope: !754)
!767 = !DILocation(line: 328, column: 56, scope: !754)
!768 = !DILocation(line: 328, column: 64, scope: !754)
!769 = !DILocation(line: 328, column: 68, scope: !754)
!770 = !DILocation(line: 328, column: 70, scope: !754)
!771 = !DILocation(line: 328, column: 78, scope: !754)
!772 = !DILocation(line: 328, column: 82, scope: !754)
!773 = !DILocation(line: 328, column: 84, scope: !754)
!774 = !DILocation(line: 328, column: 3, scope: !754)
!775 = distinct !DISubprogram(name: "re_print", scope: !3, file: !3, line: 251, type: !776, scopeLine: 252, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !22, retainedNodes: !68)
!776 = !DISubroutineType(types: !777)
!777 = !{null, !389}
!778 = !DILocalVariable(name: "pattern", arg: 1, scope: !775, file: !3, line: 251, type: !389)
!779 = !DILocation(line: 0, scope: !775)
!780 = !DILocalVariable(name: "types", scope: !775, file: !3, line: 253, type: !781)
!781 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 1088, elements: !782)
!782 = !{!783}
!783 = !DISubrange(count: 17)
!784 = !DILocation(line: 253, column: 15, scope: !775)
!785 = !DILocalVariable(name: "i", scope: !775, file: !3, line: 255, type: !60)
!786 = !DILocation(line: 258, column: 8, scope: !787)
!787 = distinct !DILexicalBlock(scope: !775, file: !3, line: 258, column: 3)
!788 = !DILocation(line: 0, scope: !787)
!789 = !DILocation(line: 258, column: 17, scope: !790)
!790 = distinct !DILexicalBlock(scope: !787, file: !3, line: 258, column: 3)
!791 = !DILocation(line: 258, column: 3, scope: !787)
!792 = !DILocation(line: 260, column: 9, scope: !793)
!793 = distinct !DILexicalBlock(scope: !794, file: !3, line: 260, column: 9)
!794 = distinct !DILexicalBlock(scope: !790, file: !3, line: 259, column: 3)
!795 = !DILocation(line: 260, column: 20, scope: !793)
!796 = !DILocation(line: 260, column: 25, scope: !793)
!797 = !DILocation(line: 260, column: 9, scope: !794)
!798 = !DILocation(line: 262, column: 7, scope: !799)
!799 = distinct !DILexicalBlock(scope: !793, file: !3, line: 261, column: 5)
!800 = !DILocation(line: 265, column: 30, scope: !794)
!801 = !DILocation(line: 265, column: 41, scope: !794)
!802 = !DILocation(line: 265, column: 24, scope: !794)
!803 = !DILocation(line: 265, column: 5, scope: !794)
!804 = !DILocation(line: 266, column: 9, scope: !805)
!805 = distinct !DILexicalBlock(scope: !794, file: !3, line: 266, column: 9)
!806 = !DILocation(line: 266, column: 20, scope: !805)
!807 = !DILocation(line: 266, column: 25, scope: !805)
!808 = !DILocation(line: 266, column: 39, scope: !805)
!809 = !DILocation(line: 266, column: 42, scope: !805)
!810 = !DILocation(line: 266, column: 53, scope: !805)
!811 = !DILocation(line: 266, column: 58, scope: !805)
!812 = !DILocation(line: 266, column: 9, scope: !794)
!813 = !DILocation(line: 268, column: 7, scope: !814)
!814 = distinct !DILexicalBlock(scope: !805, file: !3, line: 267, column: 5)
!815 = !DILocalVariable(name: "j", scope: !775, file: !3, line: 256, type: !60)
!816 = !DILocation(line: 269, column: 12, scope: !817)
!817 = distinct !DILexicalBlock(scope: !814, file: !3, line: 269, column: 7)
!818 = !DILocation(line: 0, scope: !817)
!819 = !DILocation(line: 269, column: 21, scope: !820)
!820 = distinct !DILexicalBlock(scope: !817, file: !3, line: 269, column: 7)
!821 = !DILocation(line: 269, column: 7, scope: !817)
!822 = !DILocation(line: 271, column: 13, scope: !823)
!823 = distinct !DILexicalBlock(scope: !820, file: !3, line: 270, column: 7)
!824 = !DILocation(line: 271, column: 24, scope: !823)
!825 = !DILocation(line: 271, column: 26, scope: !823)
!826 = !DILocalVariable(name: "c", scope: !775, file: !3, line: 257, type: !21)
!827 = !DILocation(line: 272, column: 14, scope: !828)
!828 = distinct !DILexicalBlock(scope: !823, file: !3, line: 272, column: 13)
!829 = !DILocation(line: 272, column: 16, scope: !828)
!830 = !DILocation(line: 272, column: 25, scope: !828)
!831 = !DILocation(line: 272, column: 29, scope: !828)
!832 = !DILocation(line: 272, column: 31, scope: !828)
!833 = !DILocation(line: 272, column: 13, scope: !823)
!834 = !DILocation(line: 274, column: 11, scope: !835)
!835 = distinct !DILexicalBlock(scope: !828, file: !3, line: 273, column: 9)
!836 = !DILocation(line: 276, column: 22, scope: !823)
!837 = !DILocation(line: 276, column: 9, scope: !823)
!838 = !DILocation(line: 277, column: 7, scope: !823)
!839 = !DILocation(line: 269, column: 43, scope: !820)
!840 = !DILocation(line: 269, column: 7, scope: !820)
!841 = distinct !{!841, !821, !842, !300}
!842 = !DILocation(line: 277, column: 7, scope: !817)
!843 = !DILocation(line: 278, column: 7, scope: !814)
!844 = !DILocation(line: 279, column: 5, scope: !814)
!845 = !DILocation(line: 280, column: 14, scope: !846)
!846 = distinct !DILexicalBlock(scope: !805, file: !3, line: 280, column: 14)
!847 = !DILocation(line: 280, column: 25, scope: !846)
!848 = !DILocation(line: 280, column: 30, scope: !846)
!849 = !DILocation(line: 280, column: 14, scope: !805)
!850 = !DILocation(line: 282, column: 23, scope: !851)
!851 = distinct !DILexicalBlock(scope: !846, file: !3, line: 281, column: 5)
!852 = !DILocation(line: 282, column: 34, scope: !851)
!853 = !DILocation(line: 282, column: 36, scope: !851)
!854 = !DILocation(line: 282, column: 7, scope: !851)
!855 = !DILocation(line: 283, column: 5, scope: !851)
!856 = !DILocation(line: 284, column: 5, scope: !794)
!857 = !DILocation(line: 285, column: 3, scope: !794)
!858 = !DILocation(line: 258, column: 39, scope: !790)
!859 = !DILocation(line: 258, column: 3, scope: !790)
!860 = distinct !{!860, !791, !861, !300}
!861 = !DILocation(line: 285, column: 3, scope: !787)
!862 = !DILocation(line: 286, column: 1, scope: !775)
!863 = distinct !DISubprogram(name: "main", scope: !88, file: !88, line: 52, type: !864, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !75, retainedNodes: !68)
!864 = !DISubroutineType(types: !865)
!865 = !{!60}
!866 = !DILocalVariable(name: "corpus", scope: !863, file: !88, line: 53, type: !867)
!867 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 262144, elements: !868)
!868 = !{!869}
!869 = !DISubrange(count: 4096)
!870 = !DILocation(line: 53, column: 15, scope: !863)
!871 = !DILocalVariable(name: "pattern_ids", scope: !863, file: !88, line: 54, type: !872)
!872 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 32768, elements: !868)
!873 = !DILocation(line: 54, column: 17, scope: !863)
!874 = !DILocalVariable(name: "expected_matches", scope: !863, file: !88, line: 55, type: !875)
!875 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 131072, elements: !868)
!876 = !DILocation(line: 55, column: 7, scope: !863)
!877 = !DILocalVariable(name: "seed", scope: !863, file: !88, line: 56, type: !878)
!878 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !79, line: 26, baseType: !879)
!879 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !81, line: 42, baseType: !26)
!880 = !DILocation(line: 56, column: 12, scope: !863)
!881 = !DILocalVariable(name: "i", scope: !882, file: !88, line: 58, type: !90)
!882 = distinct !DILexicalBlock(scope: !863, file: !88, line: 58, column: 3)
!883 = !DILocation(line: 0, scope: !882)
!884 = !DILocation(line: 58, column: 8, scope: !882)
!885 = !DILocation(line: 58, column: 24, scope: !886)
!886 = distinct !DILexicalBlock(scope: !882, file: !88, line: 58, column: 3)
!887 = !DILocation(line: 58, column: 3, scope: !882)
!888 = !DILocation(line: 59, column: 18, scope: !889)
!889 = distinct !DILexicalBlock(scope: !886, file: !88, line: 58, column: 44)
!890 = !DILocalVariable(name: "r", scope: !889, file: !88, line: 59, type: !878)
!891 = !DILocation(line: 0, scope: !889)
!892 = !DILocation(line: 60, column: 25, scope: !889)
!893 = !DILocation(line: 60, column: 27, scope: !889)
!894 = !DILocalVariable(name: "pattern_id", scope: !889, file: !88, line: 60, type: !90)
!895 = !DILocation(line: 61, column: 28, scope: !889)
!896 = !DILocation(line: 61, column: 34, scope: !889)
!897 = !DILocation(line: 61, column: 40, scope: !889)
!898 = !DILocalVariable(name: "should_match", scope: !889, file: !88, line: 61, type: !60)
!899 = !DILocation(line: 63, column: 22, scope: !889)
!900 = !DILocation(line: 63, column: 5, scope: !889)
!901 = !DILocation(line: 63, column: 20, scope: !889)
!902 = !DILocation(line: 64, column: 5, scope: !889)
!903 = !DILocation(line: 64, column: 25, scope: !889)
!904 = !DILocation(line: 65, column: 17, scope: !889)
!905 = !DILocation(line: 65, column: 32, scope: !889)
!906 = !DILocation(line: 65, column: 52, scope: !889)
!907 = !DILocation(line: 66, column: 32, scope: !889)
!908 = !DILocation(line: 66, column: 52, scope: !889)
!909 = !DILocation(line: 65, column: 5, scope: !889)
!910 = !DILocation(line: 65, column: 15, scope: !889)
!911 = !DILocation(line: 67, column: 3, scope: !889)
!912 = !DILocation(line: 58, column: 39, scope: !886)
!913 = !DILocation(line: 58, column: 3, scope: !886)
!914 = distinct !{!914, !887, !915, !300}
!915 = !DILocation(line: 67, column: 3, scope: !882)
!916 = !DILocation(line: 69, column: 18, scope: !863)
!917 = !DILocalVariable(name: "repeats", scope: !863, file: !88, line: 69, type: !918)
!918 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!919 = !DILocation(line: 0, scope: !863)
!920 = !DILocalVariable(name: "checksum", scope: !863, file: !88, line: 70, type: !78)
!921 = !DILocation(line: 71, column: 8, scope: !863)
!922 = !DILocalVariable(name: "i", scope: !923, file: !88, line: 73, type: !918)
!923 = distinct !DILexicalBlock(scope: !863, file: !88, line: 73, column: 3)
!924 = !DILocation(line: 0, scope: !923)
!925 = !DILocation(line: 73, column: 8, scope: !923)
!926 = !DILocation(line: 73, column: 22, scope: !927)
!927 = distinct !DILexicalBlock(scope: !923, file: !88, line: 73, column: 3)
!928 = !DILocation(line: 73, column: 3, scope: !923)
!929 = !DILocation(line: 74, column: 18, scope: !930)
!930 = distinct !DILexicalBlock(scope: !927, file: !88, line: 73, column: 38)
!931 = !DILocalVariable(name: "r", scope: !930, file: !88, line: 74, type: !878)
!932 = !DILocation(line: 0, scope: !930)
!933 = !DILocation(line: 75, column: 26, scope: !930)
!934 = !DILocation(line: 75, column: 24, scope: !930)
!935 = !DILocalVariable(name: "corpus_id", scope: !930, file: !88, line: 75, type: !90)
!936 = !DILocation(line: 76, column: 25, scope: !930)
!937 = !DILocalVariable(name: "pattern_id", scope: !930, file: !88, line: 76, type: !90)
!938 = !DILocalVariable(name: "match_length", scope: !930, file: !88, line: 77, type: !60)
!939 = !DILocation(line: 77, column: 9, scope: !930)
!940 = !DILocation(line: 78, column: 29, scope: !930)
!941 = !DILocation(line: 78, column: 49, scope: !930)
!942 = !DILocation(line: 78, column: 18, scope: !930)
!943 = !DILocalVariable(name: "regex", scope: !930, file: !88, line: 78, type: !944)
!944 = !DIDerivedType(tag: DW_TAG_typedef, name: "re_t", file: !7, line: 46, baseType: !945)
!945 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !946, size: 64)
!946 = !DICompositeType(tag: DW_TAG_structure_type, name: "regex_t", file: !7, line: 46, flags: DIFlagFwdDecl)
!947 = !DILocation(line: 79, column: 38, scope: !930)
!948 = !DILocation(line: 79, column: 21, scope: !930)
!949 = !DILocalVariable(name: "match_pos", scope: !930, file: !88, line: 79, type: !60)
!950 = !DILocation(line: 80, column: 29, scope: !930)
!951 = !DILocalVariable(name: "matched", scope: !930, file: !88, line: 80, type: !60)
!952 = !DILocation(line: 82, column: 39, scope: !930)
!953 = !DILocation(line: 82, column: 36, scope: !930)
!954 = !DILocation(line: 82, column: 17, scope: !930)
!955 = !DILocation(line: 82, column: 14, scope: !930)
!956 = !DILocation(line: 83, column: 28, scope: !930)
!957 = !DILocation(line: 83, column: 41, scope: !930)
!958 = !DILocation(line: 83, column: 17, scope: !930)
!959 = !DILocation(line: 83, column: 70, scope: !930)
!960 = !DILocation(line: 83, column: 46, scope: !930)
!961 = !DILocation(line: 83, column: 14, scope: !930)
!962 = !DILocation(line: 84, column: 3, scope: !930)
!963 = !DILocation(line: 73, column: 33, scope: !927)
!964 = !DILocation(line: 73, column: 3, scope: !927)
!965 = distinct !{!965, !928, !966, !300}
!966 = !DILocation(line: 84, column: 3, scope: !923)
!967 = !DILocation(line: 86, column: 3, scope: !863)
!968 = !DILocation(line: 87, column: 3, scope: !863)
!969 = distinct !DISubprogram(name: "next_u32", scope: !88, file: !88, line: 29, type: !970, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !75, retainedNodes: !68)
!970 = !DISubroutineType(types: !971)
!971 = !{!878, !972}
!972 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !878, size: 64)
!973 = !DILocalVariable(name: "state", arg: 1, scope: !969, file: !88, line: 29, type: !972)
!974 = !DILocation(line: 0, scope: !969)
!975 = !DILocation(line: 30, column: 16, scope: !969)
!976 = !DILocalVariable(name: "x", scope: !969, file: !88, line: 30, type: !878)
!977 = !DILocation(line: 31, column: 10, scope: !969)
!978 = !DILocation(line: 31, column: 5, scope: !969)
!979 = !DILocation(line: 32, column: 10, scope: !969)
!980 = !DILocation(line: 32, column: 5, scope: !969)
!981 = !DILocation(line: 33, column: 10, scope: !969)
!982 = !DILocation(line: 33, column: 5, scope: !969)
!983 = !DILocation(line: 34, column: 10, scope: !969)
!984 = !DILocation(line: 35, column: 3, scope: !969)
!985 = distinct !DISubprogram(name: "read_repeats", scope: !88, file: !88, line: 38, type: !986, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !75, retainedNodes: !68)
!986 = !DISubroutineType(types: !987)
!987 = !{!918}
!988 = !DILocation(line: 39, column: 21, scope: !985)
!989 = !DILocalVariable(name: "raw", scope: !985, file: !88, line: 39, type: !19)
!990 = !DILocation(line: 0, scope: !985)
!991 = !DILocation(line: 40, column: 11, scope: !992)
!992 = distinct !DILexicalBlock(scope: !985, file: !88, line: 40, column: 7)
!993 = !DILocation(line: 40, column: 19, scope: !992)
!994 = !DILocation(line: 40, column: 22, scope: !992)
!995 = !DILocation(line: 40, column: 29, scope: !992)
!996 = !DILocation(line: 40, column: 7, scope: !985)
!997 = !DILocation(line: 41, column: 5, scope: !998)
!998 = distinct !DILexicalBlock(scope: !992, file: !88, line: 40, column: 38)
!999 = !DILocalVariable(name: "end", scope: !985, file: !88, line: 44, type: !1000)
!1000 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!1001 = !DILocation(line: 44, column: 9, scope: !985)
!1002 = !DILocation(line: 45, column: 18, scope: !985)
!1003 = !DILocalVariable(name: "repeats", scope: !985, file: !88, line: 45, type: !918)
!1004 = !DILocation(line: 46, column: 7, scope: !1005)
!1005 = distinct !DILexicalBlock(scope: !985, file: !88, line: 46, column: 7)
!1006 = !DILocation(line: 46, column: 11, scope: !1005)
!1007 = !DILocation(line: 46, column: 18, scope: !1005)
!1008 = !DILocation(line: 46, column: 29, scope: !1005)
!1009 = !DILocation(line: 46, column: 7, scope: !985)
!1010 = !DILocation(line: 47, column: 5, scope: !1011)
!1011 = distinct !DILexicalBlock(scope: !1005, file: !88, line: 46, column: 35)
!1012 = !DILocation(line: 49, column: 3, scope: !985)
!1013 = !DILocation(line: 50, column: 1, scope: !985)
