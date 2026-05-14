; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/branch/naive/branch.naive-merged.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1
@cfmse.dci_gv = private global [8 x i8] zeroinitializer

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @classify(i32 %x) #0 !dbg !9 {
entry:
  call void @llvm.dbg.value(metadata i32 %x, metadata !14, metadata !DIExpression()), !dbg !15, !sourceFile !16, !mergedLineNum !17
  %cmp = icmp slt i32 %x, 200, !dbg !18, !sourceFile !16, !mergedLineNum !20
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  %0 = icmp slt i32 %x, 400, !dbg !21, !sourceFile !16, !mergedLineNum !23
  %1 = select i1 %cmp, i1 true, i1 %0
  br i1 %1, label %merged.bb, label %merged.bb13

return:                                           ; preds = %merged.bb
  ret i32 %moved.sel16, !dbg !24, !sourceFile !16, !mergedLineNum !25

merged.bb:                                        ; preds = %merged.bb12, %merged.bb13, %entry
  %2 = phi i32 [ 2, %entry ], [ 3, %merged.bb13 ], [ %moved.sel, %merged.bb12 ]
  %3 = phi i32 [ 2, %entry ], [ 3, %merged.bb13 ], [ %moved.sel15, %merged.bb12 ]
  %moved.sel16 = select i1 %cmp, i32 1, i32 %3, !dbg !26
  br label %return

merged.bb12:                                      ; preds = %merged.bb13
  %4 = icmp slt i32 %x, 800, !dbg !27, !sourceFile !16, !mergedLineNum !30
  %5 = select i1 %cmp, i1 true, i1 %4
  %moved.sel = select i1 %5, i32 4, i32 5
  %moved.sel15 = select i1 %5, i32 4, i32 5
  br label %merged.bb

merged.bb13:                                      ; preds = %entry
  %6 = icmp slt i32 %x, 600, !dbg !31, !sourceFile !16, !mergedLineNum !32
  %7 = select i1 %cmp, i1 true, i1 %6
  br i1 %7, label %merged.bb, label %merged.bb12
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !33 {
entry:
  call void @llvm.dbg.value(metadata i32 0, metadata !36, metadata !DIExpression()), !dbg !37, !sourceFile !16, !mergedLineNum !17
  call void @srand(i32 0) #4, !dbg !38, !sourceFile !16, !mergedLineNum !39
  call void @llvm.dbg.value(metadata i64 0, metadata !40, metadata !DIExpression()), !dbg !43, !sourceFile !16, !mergedLineNum !17
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %for.cond, !dbg !44, !sourceFile !16, !mergedLineNum !45

for.cond:                                         ; preds = %for.inc, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.inc ], !dbg !37, !sourceFile !16, !mergedLineNum !17
  %i.0 = phi i64 [ 0, %entry ], [ %inc, %for.inc ], !dbg !43, !sourceFile !16, !mergedLineNum !17
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !40, metadata !DIExpression()), !dbg !43, !sourceFile !16, !mergedLineNum !17
  call void @llvm.dbg.value(metadata i32 %sum.0, metadata !36, metadata !DIExpression()), !dbg !37, !sourceFile !16, !mergedLineNum !17
  %cmp = icmp slt i64 %i.0, 100000000, !dbg !46, !sourceFile !16, !mergedLineNum !45
  br i1 %cmp, label %for.body, label %for.end, !dbg !48, !sourceFile !16, !mergedLineNum !45

for.body:                                         ; preds = %for.cond
  %call = call i32 @rand() #4, !dbg !49, !sourceFile !16, !mergedLineNum !51
  %rem = srem i32 %call, 1000, !dbg !52, !sourceFile !16, !mergedLineNum !51
  call void @llvm.dbg.value(metadata i32 %rem, metadata !53, metadata !DIExpression()), !dbg !54, !sourceFile !16, !mergedLineNum !17
  %call1 = call i32 @classify(i32 %rem), !dbg !55, !sourceFile !16, !mergedLineNum !56
  %add = add nsw i32 %sum.0, %call1, !dbg !57, !sourceFile !16, !mergedLineNum !56
  call void @llvm.dbg.value(metadata i32 %add, metadata !36, metadata !DIExpression()), !dbg !37, !sourceFile !16, !mergedLineNum !17
  br label %for.inc, !dbg !58, !sourceFile !16, !mergedLineNum !59

for.inc:                                          ; preds = %for.body
  %inc = add nsw i64 %i.0, 1, !dbg !60, !sourceFile !16, !mergedLineNum !45
  call void @llvm.dbg.value(metadata i64 %inc, metadata !40, metadata !DIExpression()), !dbg !43, !sourceFile !16, !mergedLineNum !17
  br label %for.cond, !dbg !61, !llvm.loop !62, !sourceFile !16, !mergedLineNum !45

for.end:                                          ; preds = %for.cond
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str, i64 0, i64 0), i32 %sum.0), !dbg !65, !sourceFile !16, !mergedLineNum !66
  ret i32 0, !dbg !67, !sourceFile !16, !mergedLineNum !68
}

; Function Attrs: nounwind
declare dso_local void @srand(i32) #2

; Function Attrs: nounwind
declare dso_local i32 @rand() #2

declare dso_local i32 @printf(i8*, ...) #3

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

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
!15 = !DILocation(line: 0, scope: !9)
!16 = !{!"branch.c"}
!17 = !{!"0"}
!18 = !DILocation(line: 8, column: 11, scope: !19)
!19 = distinct !DILexicalBlock(scope: !9, file: !10, line: 8, column: 9)
!20 = !{!"8"}
!21 = !DILocation(line: 10, column: 16, scope: !22)
!22 = distinct !DILexicalBlock(scope: !19, file: !10, line: 10, column: 14)
!23 = !{!"10,-2"}
!24 = !DILocation(line: 18, column: 1, scope: !9)
!25 = !{!"18"}
!26 = !DILocation(line: 0, scope: !19)
!27 = !DILocation(line: 14, column: 16, scope: !28)
!28 = distinct !DILexicalBlock(scope: !29, file: !10, line: 14, column: 14)
!29 = distinct !DILexicalBlock(scope: !22, file: !10, line: 12, column: 14)
!30 = !{!"14,-2"}
!31 = !DILocation(line: 12, column: 16, scope: !29)
!32 = !{!"12,-2"}
!33 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 20, type: !34, scopeLine: 20, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!34 = !DISubroutineType(types: !35)
!35 = !{!13}
!36 = !DILocalVariable(name: "sum", scope: !33, file: !10, line: 22, type: !13)
!37 = !DILocation(line: 0, scope: !33)
!38 = !DILocation(line: 24, column: 5, scope: !33)
!39 = !{!"24"}
!40 = !DILocalVariable(name: "i", scope: !41, file: !10, line: 26, type: !42)
!41 = distinct !DILexicalBlock(scope: !33, file: !10, line: 26, column: 5)
!42 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!43 = !DILocation(line: 0, scope: !41)
!44 = !DILocation(line: 26, column: 10, scope: !41)
!45 = !{!"26"}
!46 = !DILocation(line: 26, column: 24, scope: !47)
!47 = distinct !DILexicalBlock(scope: !41, file: !10, line: 26, column: 5)
!48 = !DILocation(line: 26, column: 5, scope: !41)
!49 = !DILocation(line: 27, column: 17, scope: !50)
!50 = distinct !DILexicalBlock(scope: !47, file: !10, line: 26, column: 34)
!51 = !{!"27"}
!52 = !DILocation(line: 27, column: 24, scope: !50)
!53 = !DILocalVariable(name: "x", scope: !50, file: !10, line: 27, type: !13)
!54 = !DILocation(line: 0, scope: !50)
!55 = !DILocation(line: 28, column: 16, scope: !50)
!56 = !{!"28"}
!57 = !DILocation(line: 28, column: 13, scope: !50)
!58 = !DILocation(line: 29, column: 5, scope: !50)
!59 = !{!"29"}
!60 = !DILocation(line: 26, column: 30, scope: !47)
!61 = !DILocation(line: 26, column: 5, scope: !47)
!62 = distinct !{!62, !48, !63, !64}
!63 = !DILocation(line: 29, column: 5, scope: !41)
!64 = !{!"llvm.loop.mustprogress"}
!65 = !DILocation(line: 31, column: 5, scope: !33)
!66 = !{!"31"}
!67 = !DILocation(line: 32, column: 1, scope: !33)
!68 = !{!"32"}
