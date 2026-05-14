; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/branch/static/branch.linked.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @classify(i32 %x) #0 !dbg !9 {
entry:
  %retval = alloca i32, align 4
  %x.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %x.addr, metadata !14, metadata !DIExpression()), !dbg !15
  %0 = load i32, i32* %x.addr, align 4, !dbg !16
  %cmp = icmp slt i32 %0, 200, !dbg !18
  br i1 %cmp, label %if.then, label %if.else, !dbg !19

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !20
  br label %return, !dbg !20

if.else:                                          ; preds = %entry
  %1 = load i32, i32* %x.addr, align 4, !dbg !21
  %cmp1 = icmp slt i32 %1, 400, !dbg !23
  br i1 %cmp1, label %if.then2, label %if.else3, !dbg !24

if.then2:                                         ; preds = %if.else
  store i32 2, i32* %retval, align 4, !dbg !25
  br label %return, !dbg !25

if.else3:                                         ; preds = %if.else
  %2 = load i32, i32* %x.addr, align 4, !dbg !26
  %cmp4 = icmp slt i32 %2, 600, !dbg !28
  br i1 %cmp4, label %if.then5, label %if.else6, !dbg !29

if.then5:                                         ; preds = %if.else3
  store i32 3, i32* %retval, align 4, !dbg !30
  br label %return, !dbg !30

if.else6:                                         ; preds = %if.else3
  %3 = load i32, i32* %x.addr, align 4, !dbg !31
  %cmp7 = icmp slt i32 %3, 800, !dbg !33
  br i1 %cmp7, label %if.then8, label %if.else9, !dbg !34

if.then8:                                         ; preds = %if.else6
  store i32 4, i32* %retval, align 4, !dbg !35
  br label %return, !dbg !35

if.else9:                                         ; preds = %if.else6
  store i32 5, i32* %retval, align 4, !dbg !36
  br label %return, !dbg !36

return:                                           ; preds = %if.else9, %if.then8, %if.then5, %if.then2, %if.then
  %4 = load i32, i32* %retval, align 4, !dbg !37
  ret i32 %4, !dbg !37
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !38 {
entry:
  %retval = alloca i32, align 4
  %sum = alloca i32, align 4
  %i = alloca i64, align 8
  %x = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !41, metadata !DIExpression()), !dbg !42
  store i32 0, i32* %sum, align 4, !dbg !42
  call void @srand(i32 0) #4, !dbg !43
  call void @llvm.dbg.declare(metadata i64* %i, metadata !44, metadata !DIExpression()), !dbg !47
  store i64 0, i64* %i, align 8, !dbg !47
  br label %for.cond, !dbg !48

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i64, i64* %i, align 8, !dbg !49
  %cmp = icmp slt i64 %0, 100000000, !dbg !51
  br i1 %cmp, label %for.body, label %for.end, !dbg !52

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %x, metadata !53, metadata !DIExpression()), !dbg !55
  %call = call i32 @rand() #4, !dbg !56
  %rem = srem i32 %call, 1000, !dbg !57
  store i32 %rem, i32* %x, align 4, !dbg !55
  %1 = load i32, i32* %x, align 4, !dbg !58
  %call1 = call i32 @classify(i32 %1), !dbg !59
  %2 = load i32, i32* %sum, align 4, !dbg !60
  %add = add nsw i32 %2, %call1, !dbg !60
  store i32 %add, i32* %sum, align 4, !dbg !60
  br label %for.inc, !dbg !61

for.inc:                                          ; preds = %for.body
  %3 = load i64, i64* %i, align 8, !dbg !62
  %inc = add nsw i64 %3, 1, !dbg !62
  store i64 %inc, i64* %i, align 8, !dbg !62
  br label %for.cond, !dbg !63, !llvm.loop !64

for.end:                                          ; preds = %for.cond
  %4 = load i32, i32* %sum, align 4, !dbg !67
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str, i64 0, i64 0), i32 %4), !dbg !68
  %5 = load i32, i32* %retval, align 4, !dbg !69
  ret i32 %5, !dbg !69
}

; Function Attrs: nounwind
declare dso_local void @srand(i32) #2

; Function Attrs: nounwind
declare dso_local i32 @rand() #2

declare dso_local i32 @printf(i8*, ...) #3

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.ident = !{!3}
!llvm.module.flags = !{!4, !5, !6, !7, !8}

!0 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, producer: "clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/home/hassan/Desktop/systems-proj/benchmarks/branch/branch.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/branch")
!2 = !{}
!3 = !{!"clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)"}
!4 = !{i32 7, !"Dwarf Version", i32 4}
!5 = !{i32 2, !"Debug Info Version", i32 3}
!6 = !{i32 1, !"wchar_size", i32 4}
!7 = !{i32 7, !"uwtable", i32 1}
!8 = !{i32 7, !"frame-pointer", i32 2}
!9 = distinct !DISubprogram(name: "classify", scope: !10, file: !10, line: 7, type: !11, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!10 = !DIFile(filename: "branch.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/branch")
!11 = !DISubroutineType(types: !12)
!12 = !{!13, !13}
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "x", arg: 1, scope: !9, file: !10, line: 7, type: !13)
!15 = !DILocation(line: 7, column: 18, scope: !9)
!16 = !DILocation(line: 8, column: 9, scope: !17)
!17 = distinct !DILexicalBlock(scope: !9, file: !10, line: 8, column: 9)
!18 = !DILocation(line: 8, column: 11, scope: !17)
!19 = !DILocation(line: 8, column: 9, scope: !9)
!20 = !DILocation(line: 9, column: 9, scope: !17)
!21 = !DILocation(line: 10, column: 14, scope: !22)
!22 = distinct !DILexicalBlock(scope: !17, file: !10, line: 10, column: 14)
!23 = !DILocation(line: 10, column: 16, scope: !22)
!24 = !DILocation(line: 10, column: 14, scope: !17)
!25 = !DILocation(line: 11, column: 9, scope: !22)
!26 = !DILocation(line: 12, column: 14, scope: !27)
!27 = distinct !DILexicalBlock(scope: !22, file: !10, line: 12, column: 14)
!28 = !DILocation(line: 12, column: 16, scope: !27)
!29 = !DILocation(line: 12, column: 14, scope: !22)
!30 = !DILocation(line: 13, column: 9, scope: !27)
!31 = !DILocation(line: 14, column: 14, scope: !32)
!32 = distinct !DILexicalBlock(scope: !27, file: !10, line: 14, column: 14)
!33 = !DILocation(line: 14, column: 16, scope: !32)
!34 = !DILocation(line: 14, column: 14, scope: !27)
!35 = !DILocation(line: 15, column: 9, scope: !32)
!36 = !DILocation(line: 17, column: 9, scope: !32)
!37 = !DILocation(line: 18, column: 1, scope: !9)
!38 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 20, type: !39, scopeLine: 20, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!39 = !DISubroutineType(types: !40)
!40 = !{!13}
!41 = !DILocalVariable(name: "sum", scope: !38, file: !10, line: 22, type: !13)
!42 = !DILocation(line: 22, column: 9, scope: !38)
!43 = !DILocation(line: 24, column: 5, scope: !38)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 26, type: !46)
!45 = distinct !DILexicalBlock(scope: !38, file: !10, line: 26, column: 5)
!46 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!47 = !DILocation(line: 26, column: 15, scope: !45)
!48 = !DILocation(line: 26, column: 10, scope: !45)
!49 = !DILocation(line: 26, column: 22, scope: !50)
!50 = distinct !DILexicalBlock(scope: !45, file: !10, line: 26, column: 5)
!51 = !DILocation(line: 26, column: 24, scope: !50)
!52 = !DILocation(line: 26, column: 5, scope: !45)
!53 = !DILocalVariable(name: "x", scope: !54, file: !10, line: 27, type: !13)
!54 = distinct !DILexicalBlock(scope: !50, file: !10, line: 26, column: 34)
!55 = !DILocation(line: 27, column: 13, scope: !54)
!56 = !DILocation(line: 27, column: 17, scope: !54)
!57 = !DILocation(line: 27, column: 24, scope: !54)
!58 = !DILocation(line: 28, column: 25, scope: !54)
!59 = !DILocation(line: 28, column: 16, scope: !54)
!60 = !DILocation(line: 28, column: 13, scope: !54)
!61 = !DILocation(line: 29, column: 5, scope: !54)
!62 = !DILocation(line: 26, column: 30, scope: !50)
!63 = !DILocation(line: 26, column: 5, scope: !50)
!64 = distinct !{!64, !52, !65, !66}
!65 = !DILocation(line: 29, column: 5, scope: !45)
!66 = !{!"llvm.loop.mustprogress"}
!67 = !DILocation(line: 31, column: 20, scope: !38)
!68 = !DILocation(line: 31, column: 5, scope: !38)
!69 = !DILocation(line: 32, column: 1, scope: !38)
