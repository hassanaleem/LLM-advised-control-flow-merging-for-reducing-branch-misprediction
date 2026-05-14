; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/branch/static/branch.cfmse.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @classify(i32 %x) #0 !dbg !10 {
entry:
  call void @llvm.dbg.value(metadata i32 %x, metadata !15, metadata !DIExpression()), !dbg !16
  %cmp = icmp slt i32 %x, 200, !dbg !17
  br i1 %cmp, label %if.then, label %if.else, !dbg !19

if.then:                                          ; preds = %entry
  br label %return, !dbg !20

if.else:                                          ; preds = %entry
  %cmp1 = icmp slt i32 %x, 400, !dbg !21
  br i1 %cmp1, label %if.then2, label %if.else3, !dbg !23

if.then2:                                         ; preds = %if.else
  br label %return, !dbg !24

if.else3:                                         ; preds = %if.else
  %cmp4 = icmp slt i32 %x, 600, !dbg !25
  br i1 %cmp4, label %if.then5, label %if.else6, !dbg !27

if.then5:                                         ; preds = %if.else3
  br label %return, !dbg !28

if.else6:                                         ; preds = %if.else3
  %cmp7 = icmp slt i32 %x, 800, !dbg !29
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 1, i32 0, i64 -1), !dbg !31
  br i1 %cmp7, label %if.then8, label %if.else9, !dbg !31

if.then8:                                         ; preds = %if.else6
  br label %return, !dbg !32

if.else9:                                         ; preds = %if.else6
  br label %return, !dbg !33

return:                                           ; preds = %if.else9, %if.then8, %if.then5, %if.then2, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 2, %if.then2 ], [ 3, %if.then5 ], [ 4, %if.then8 ], [ 5, %if.else9 ], !dbg !34
  ret i32 %retval.0, !dbg !35
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !36 {
entry:
  call void @llvm.dbg.value(metadata i32 0, metadata !39, metadata !DIExpression()), !dbg !40
  call void @srand(i32 0) #5, !dbg !41
  call void @llvm.dbg.value(metadata i64 0, metadata !42, metadata !DIExpression()), !dbg !45
  br label %for.cond, !dbg !46

for.cond:                                         ; preds = %for.inc, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.inc ], !dbg !40
  %i.0 = phi i64 [ 0, %entry ], [ %inc, %for.inc ], !dbg !45
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !42, metadata !DIExpression()), !dbg !45
  call void @llvm.dbg.value(metadata i32 %sum.0, metadata !39, metadata !DIExpression()), !dbg !40
  %cmp = icmp slt i64 %i.0, 100000000, !dbg !47
  br i1 %cmp, label %for.body, label %for.end, !dbg !49

for.body:                                         ; preds = %for.cond
  %call = call i32 @rand() #5, !dbg !50
  %rem = srem i32 %call, 1000, !dbg !52
  call void @llvm.dbg.value(metadata i32 %rem, metadata !53, metadata !DIExpression()), !dbg !54
  %call1 = call i32 @classify(i32 %rem), !dbg !55
  %add = add nsw i32 %sum.0, %call1, !dbg !56
  call void @llvm.dbg.value(metadata i32 %add, metadata !39, metadata !DIExpression()), !dbg !40
  br label %for.inc, !dbg !57

for.inc:                                          ; preds = %for.body
  %inc = add nsw i64 %i.0, 1, !dbg !58
  call void @llvm.dbg.value(metadata i64 %inc, metadata !42, metadata !DIExpression()), !dbg !45
  br label %for.cond, !dbg !59, !llvm.loop !60

for.end:                                          ; preds = %for.cond
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str, i64 0, i64 0), i32 %sum.0), !dbg !63
  ret i32 0, !dbg !64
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
!llvm.pseudo_probe_desc = !{!9}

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
!10 = distinct !DISubprogram(name: "classify", scope: !11, file: !11, line: 7, type: !12, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!11 = !DIFile(filename: "branch.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/branch")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !14}
!14 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!15 = !DILocalVariable(name: "x", arg: 1, scope: !10, file: !11, line: 7, type: !14)
!16 = !DILocation(line: 0, scope: !10)
!17 = !DILocation(line: 8, column: 11, scope: !18)
!18 = distinct !DILexicalBlock(scope: !10, file: !11, line: 8, column: 9)
!19 = !DILocation(line: 8, column: 9, scope: !10)
!20 = !DILocation(line: 9, column: 9, scope: !18)
!21 = !DILocation(line: 10, column: 16, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !11, line: 10, column: 14)
!23 = !DILocation(line: 10, column: 14, scope: !18)
!24 = !DILocation(line: 11, column: 9, scope: !22)
!25 = !DILocation(line: 12, column: 16, scope: !26)
!26 = distinct !DILexicalBlock(scope: !22, file: !11, line: 12, column: 14)
!27 = !DILocation(line: 12, column: 14, scope: !22)
!28 = !DILocation(line: 13, column: 9, scope: !26)
!29 = !DILocation(line: 14, column: 16, scope: !30)
!30 = distinct !DILexicalBlock(scope: !26, file: !11, line: 14, column: 14)
!31 = !DILocation(line: 14, column: 14, scope: !26)
!32 = !DILocation(line: 15, column: 9, scope: !30)
!33 = !DILocation(line: 17, column: 9, scope: !30)
!34 = !DILocation(line: 0, scope: !18)
!35 = !DILocation(line: 18, column: 1, scope: !10)
!36 = distinct !DISubprogram(name: "main", scope: !11, file: !11, line: 20, type: !37, scopeLine: 20, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!37 = !DISubroutineType(types: !38)
!38 = !{!14}
!39 = !DILocalVariable(name: "sum", scope: !36, file: !11, line: 22, type: !14)
!40 = !DILocation(line: 0, scope: !36)
!41 = !DILocation(line: 24, column: 5, scope: !36)
!42 = !DILocalVariable(name: "i", scope: !43, file: !11, line: 26, type: !44)
!43 = distinct !DILexicalBlock(scope: !36, file: !11, line: 26, column: 5)
!44 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!45 = !DILocation(line: 0, scope: !43)
!46 = !DILocation(line: 26, column: 10, scope: !43)
!47 = !DILocation(line: 26, column: 24, scope: !48)
!48 = distinct !DILexicalBlock(scope: !43, file: !11, line: 26, column: 5)
!49 = !DILocation(line: 26, column: 5, scope: !43)
!50 = !DILocation(line: 27, column: 17, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !11, line: 26, column: 34)
!52 = !DILocation(line: 27, column: 24, scope: !51)
!53 = !DILocalVariable(name: "x", scope: !51, file: !11, line: 27, type: !14)
!54 = !DILocation(line: 0, scope: !51)
!55 = !DILocation(line: 28, column: 16, scope: !51)
!56 = !DILocation(line: 28, column: 13, scope: !51)
!57 = !DILocation(line: 29, column: 5, scope: !51)
!58 = !DILocation(line: 26, column: 30, scope: !48)
!59 = !DILocation(line: 26, column: 5, scope: !48)
!60 = distinct !{!60, !49, !61, !62}
!61 = !DILocation(line: 29, column: 5, scope: !43)
!62 = !{!"llvm.loop.mustprogress"}
!63 = !DILocation(line: 31, column: 5, scope: !36)
!64 = !DILocation(line: 32, column: 1, scope: !36)
