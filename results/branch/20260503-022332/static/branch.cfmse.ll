; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/branch/static/branch.cfmse.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @classify(i32 %x) #0 !dbg !11 {
entry:
  call void @llvm.dbg.value(metadata i32 %x, metadata !16, metadata !DIExpression()), !dbg !17
  %cmp = icmp slt i32 %x, 200, !dbg !18
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 1, i32 0, i64 -1), !dbg !20
  br i1 %cmp, label %if.then, label %if.else, !dbg !20

if.then:                                          ; preds = %entry
  br label %return, !dbg !21

if.else:                                          ; preds = %entry
  %cmp1 = icmp slt i32 %x, 400, !dbg !22
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 2, i32 0, i64 -1), !dbg !24
  br i1 %cmp1, label %if.then2, label %if.else3, !dbg !24

if.then2:                                         ; preds = %if.else
  br label %return, !dbg !25

if.else3:                                         ; preds = %if.else
  %cmp4 = icmp slt i32 %x, 600, !dbg !26
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 3, i32 0, i64 -1), !dbg !28
  br i1 %cmp4, label %if.then5, label %if.else6, !dbg !28

if.then5:                                         ; preds = %if.else3
  br label %return, !dbg !29

if.else6:                                         ; preds = %if.else3
  %cmp7 = icmp slt i32 %x, 800, !dbg !30
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 4, i32 0, i64 -1), !dbg !32
  br i1 %cmp7, label %if.then8, label %if.else9, !dbg !32

if.then8:                                         ; preds = %if.else6
  br label %return, !dbg !33

if.else9:                                         ; preds = %if.else6
  br label %return, !dbg !34

return:                                           ; preds = %if.else9, %if.then8, %if.then5, %if.then2, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 2, %if.then2 ], [ 3, %if.then5 ], [ 4, %if.then8 ], [ 5, %if.else9 ], !dbg !35
  ret i32 %retval.0, !dbg !36
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !37 {
entry:
  call void @llvm.dbg.value(metadata i32 0, metadata !40, metadata !DIExpression()), !dbg !41
  call void @srand(i32 0) #5, !dbg !42
  call void @llvm.dbg.value(metadata i64 0, metadata !43, metadata !DIExpression()), !dbg !46
  br label %for.cond, !dbg !47

for.cond:                                         ; preds = %for.inc, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.inc ], !dbg !41
  %i.0 = phi i64 [ 0, %entry ], [ %inc, %for.inc ], !dbg !46
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !43, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 %sum.0, metadata !40, metadata !DIExpression()), !dbg !41
  %cmp = icmp slt i64 %i.0, 100000000, !dbg !48
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1), !dbg !50
  br i1 %cmp, label %for.body, label %for.end, !dbg !50

for.body:                                         ; preds = %for.cond
  %call = call i32 @rand() #5, !dbg !51
  %rem = srem i32 %call, 1000, !dbg !53
  call void @llvm.dbg.value(metadata i32 %rem, metadata !54, metadata !DIExpression()), !dbg !55
  %call1 = call i32 @classify(i32 %rem), !dbg !56
  %add = add nsw i32 %sum.0, %call1, !dbg !57
  call void @llvm.dbg.value(metadata i32 %add, metadata !40, metadata !DIExpression()), !dbg !41
  br label %for.inc, !dbg !58

for.inc:                                          ; preds = %for.body
  %inc = add nsw i64 %i.0, 1, !dbg !59
  call void @llvm.dbg.value(metadata i64 %inc, metadata !43, metadata !DIExpression()), !dbg !46
  br label %for.cond, !dbg !60, !llvm.loop !61

for.end:                                          ; preds = %for.cond
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str, i64 0, i64 0), i32 %sum.0), !dbg !64
  ret i32 0, !dbg !65
}

; Function Attrs: nounwind
declare dso_local void @srand(i32) #2

; Function Attrs: nounwind
declare dso_local i32 @rand() #2

declare dso_local i32 @printf(i8*, ...) #3

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

; Function Attrs: inaccessiblememonly nounwind willreturn
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #4

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { inaccessiblememonly nounwind willreturn }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.ident = !{!3}
!llvm.module.flags = !{!4, !5, !6, !7, !8}
!llvm.pseudo_probe_desc = !{!9, !10}

!0 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, producer: "clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/home/hassan/Desktop/systems-proj/benchmarks/branch/branch.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/branch")
!2 = !{}
!3 = !{!"clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)"}
!4 = !{i32 7, !"Dwarf Version", i32 4}
!5 = !{i32 2, !"Debug Info Version", i32 3}
!6 = !{i32 1, !"wchar_size", i32 4}
!7 = !{i32 7, !"uwtable", i32 1}
!8 = !{i32 7, !"frame-pointer", i32 2}
!9 = !{i64 -6761552294068852299, i64 226257124941, !"classify"}
!10 = !{i64 -2624081020897602054, i64 88680961901, !"main"}
!11 = distinct !DISubprogram(name: "classify", scope: !12, file: !12, line: 7, type: !13, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!12 = !DIFile(filename: "branch.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/branch")
!13 = !DISubroutineType(types: !14)
!14 = !{!15, !15}
!15 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!16 = !DILocalVariable(name: "x", arg: 1, scope: !11, file: !12, line: 7, type: !15)
!17 = !DILocation(line: 0, scope: !11)
!18 = !DILocation(line: 8, column: 11, scope: !19)
!19 = distinct !DILexicalBlock(scope: !11, file: !12, line: 8, column: 9)
!20 = !DILocation(line: 8, column: 9, scope: !11)
!21 = !DILocation(line: 9, column: 9, scope: !19)
!22 = !DILocation(line: 10, column: 16, scope: !23)
!23 = distinct !DILexicalBlock(scope: !19, file: !12, line: 10, column: 14)
!24 = !DILocation(line: 10, column: 14, scope: !19)
!25 = !DILocation(line: 11, column: 9, scope: !23)
!26 = !DILocation(line: 12, column: 16, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !12, line: 12, column: 14)
!28 = !DILocation(line: 12, column: 14, scope: !23)
!29 = !DILocation(line: 13, column: 9, scope: !27)
!30 = !DILocation(line: 14, column: 16, scope: !31)
!31 = distinct !DILexicalBlock(scope: !27, file: !12, line: 14, column: 14)
!32 = !DILocation(line: 14, column: 14, scope: !27)
!33 = !DILocation(line: 15, column: 9, scope: !31)
!34 = !DILocation(line: 17, column: 9, scope: !31)
!35 = !DILocation(line: 0, scope: !19)
!36 = !DILocation(line: 18, column: 1, scope: !11)
!37 = distinct !DISubprogram(name: "main", scope: !12, file: !12, line: 20, type: !38, scopeLine: 20, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!38 = !DISubroutineType(types: !39)
!39 = !{!15}
!40 = !DILocalVariable(name: "sum", scope: !37, file: !12, line: 22, type: !15)
!41 = !DILocation(line: 0, scope: !37)
!42 = !DILocation(line: 24, column: 5, scope: !37)
!43 = !DILocalVariable(name: "i", scope: !44, file: !12, line: 26, type: !45)
!44 = distinct !DILexicalBlock(scope: !37, file: !12, line: 26, column: 5)
!45 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!46 = !DILocation(line: 0, scope: !44)
!47 = !DILocation(line: 26, column: 10, scope: !44)
!48 = !DILocation(line: 26, column: 24, scope: !49)
!49 = distinct !DILexicalBlock(scope: !44, file: !12, line: 26, column: 5)
!50 = !DILocation(line: 26, column: 5, scope: !44)
!51 = !DILocation(line: 27, column: 17, scope: !52)
!52 = distinct !DILexicalBlock(scope: !49, file: !12, line: 26, column: 34)
!53 = !DILocation(line: 27, column: 24, scope: !52)
!54 = !DILocalVariable(name: "x", scope: !52, file: !12, line: 27, type: !15)
!55 = !DILocation(line: 0, scope: !52)
!56 = !DILocation(line: 28, column: 16, scope: !52)
!57 = !DILocation(line: 28, column: 13, scope: !52)
!58 = !DILocation(line: 29, column: 5, scope: !52)
!59 = !DILocation(line: 26, column: 30, scope: !49)
!60 = !DILocation(line: 26, column: 5, scope: !49)
!61 = distinct !{!61, !50, !62, !63}
!62 = !DILocation(line: 29, column: 5, scope: !44)
!63 = !{!"llvm.loop.mustprogress"}
!64 = !DILocation(line: 31, column: 5, scope: !37)
!65 = !DILocation(line: 32, column: 1, scope: !37)
