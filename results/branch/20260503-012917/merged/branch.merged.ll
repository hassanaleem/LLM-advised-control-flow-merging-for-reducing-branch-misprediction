; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/branch/merged/branch.merged.bc'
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
  br i1 %cmp, label %if.then, label %if.else, !dbg !21, !sourceFile !16, !mergedLineNum !20

if.then:                                          ; preds = %entry
  br label %return, !dbg !22, !sourceFile !16, !mergedLineNum !23

if.else:                                          ; preds = %entry
  %cmp1 = icmp slt i32 %x, 400, !dbg !24, !sourceFile !16, !mergedLineNum !26
  br i1 %cmp1, label %if.then2, label %if.else3, !dbg !27, !sourceFile !16, !mergedLineNum !26

if.then2:                                         ; preds = %if.else
  br label %return, !dbg !28, !sourceFile !16, !mergedLineNum !29

if.else3:                                         ; preds = %if.else
  %cmp4 = icmp slt i32 %x, 600, !dbg !30, !sourceFile !16, !mergedLineNum !32
  br i1 %cmp4, label %if.then5, label %if.else6, !dbg !33, !sourceFile !16, !mergedLineNum !32

if.then5:                                         ; preds = %if.else3
  br label %return, !dbg !34, !sourceFile !16, !mergedLineNum !35

if.else6:                                         ; preds = %if.else3
  %cmp7 = icmp slt i32 %x, 800, !dbg !36, !sourceFile !16, !mergedLineNum !38
  %moved.sel = select i1 %cmp7, i32 4, i32 5, !dbg !39
  br label %return

return:                                           ; preds = %if.else6, %if.then5, %if.then2, %if.then
  %retval.0 = phi i32 [ 1, %if.then ], [ 2, %if.then2 ], [ 3, %if.then5 ], [ %moved.sel, %if.else6 ], !dbg !39, !sourceFile !16, !mergedLineNum !17
  ret i32 %retval.0, !dbg !40, !sourceFile !16, !mergedLineNum !41
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !42 {
entry:
  call void @llvm.dbg.value(metadata i32 0, metadata !45, metadata !DIExpression()), !dbg !46, !sourceFile !16, !mergedLineNum !17
  call void @srand(i32 0) #4, !dbg !47, !sourceFile !16, !mergedLineNum !48
  call void @llvm.dbg.value(metadata i64 0, metadata !49, metadata !DIExpression()), !dbg !52, !sourceFile !16, !mergedLineNum !17
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %for.cond, !dbg !53, !sourceFile !16, !mergedLineNum !54

for.cond:                                         ; preds = %for.inc, %entry
  %sum.0 = phi i32 [ 0, %entry ], [ %add, %for.inc ], !dbg !46, !sourceFile !16, !mergedLineNum !17
  %i.0 = phi i64 [ 0, %entry ], [ %inc, %for.inc ], !dbg !52, !sourceFile !16, !mergedLineNum !17
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !49, metadata !DIExpression()), !dbg !52, !sourceFile !16, !mergedLineNum !17
  call void @llvm.dbg.value(metadata i32 %sum.0, metadata !45, metadata !DIExpression()), !dbg !46, !sourceFile !16, !mergedLineNum !17
  %cmp = icmp slt i64 %i.0, 100000000, !dbg !55, !sourceFile !16, !mergedLineNum !54
  br i1 %cmp, label %for.body, label %for.end, !dbg !57, !sourceFile !16, !mergedLineNum !54

for.body:                                         ; preds = %for.cond
  %call = call i32 @rand() #4, !dbg !58, !sourceFile !16, !mergedLineNum !60
  %rem = srem i32 %call, 1000, !dbg !61, !sourceFile !16, !mergedLineNum !60
  call void @llvm.dbg.value(metadata i32 %rem, metadata !62, metadata !DIExpression()), !dbg !63, !sourceFile !16, !mergedLineNum !17
  %call1 = call i32 @classify(i32 %rem), !dbg !64, !sourceFile !16, !mergedLineNum !65
  %add = add nsw i32 %sum.0, %call1, !dbg !66, !sourceFile !16, !mergedLineNum !65
  call void @llvm.dbg.value(metadata i32 %add, metadata !45, metadata !DIExpression()), !dbg !46, !sourceFile !16, !mergedLineNum !17
  br label %for.inc, !dbg !67, !sourceFile !16, !mergedLineNum !68

for.inc:                                          ; preds = %for.body
  %inc = add nsw i64 %i.0, 1, !dbg !69, !sourceFile !16, !mergedLineNum !54
  call void @llvm.dbg.value(metadata i64 %inc, metadata !49, metadata !DIExpression()), !dbg !52, !sourceFile !16, !mergedLineNum !17
  br label %for.cond, !dbg !70, !llvm.loop !71, !sourceFile !16, !mergedLineNum !54

for.end:                                          ; preds = %for.cond
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @.str, i64 0, i64 0), i32 %sum.0), !dbg !74, !sourceFile !16, !mergedLineNum !75
  ret i32 0, !dbg !76, !sourceFile !16, !mergedLineNum !77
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
!21 = !DILocation(line: 8, column: 9, scope: !9)
!22 = !DILocation(line: 9, column: 9, scope: !19)
!23 = !{!"9"}
!24 = !DILocation(line: 10, column: 16, scope: !25)
!25 = distinct !DILexicalBlock(scope: !19, file: !10, line: 10, column: 14)
!26 = !{!"10"}
!27 = !DILocation(line: 10, column: 14, scope: !19)
!28 = !DILocation(line: 11, column: 9, scope: !25)
!29 = !{!"11"}
!30 = !DILocation(line: 12, column: 16, scope: !31)
!31 = distinct !DILexicalBlock(scope: !25, file: !10, line: 12, column: 14)
!32 = !{!"12"}
!33 = !DILocation(line: 12, column: 14, scope: !25)
!34 = !DILocation(line: 13, column: 9, scope: !31)
!35 = !{!"13"}
!36 = !DILocation(line: 14, column: 16, scope: !37)
!37 = distinct !DILexicalBlock(scope: !31, file: !10, line: 14, column: 14)
!38 = !{!"14"}
!39 = !DILocation(line: 0, scope: !19)
!40 = !DILocation(line: 18, column: 1, scope: !9)
!41 = !{!"18"}
!42 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 20, type: !43, scopeLine: 20, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!43 = !DISubroutineType(types: !44)
!44 = !{!13}
!45 = !DILocalVariable(name: "sum", scope: !42, file: !10, line: 22, type: !13)
!46 = !DILocation(line: 0, scope: !42)
!47 = !DILocation(line: 24, column: 5, scope: !42)
!48 = !{!"24"}
!49 = !DILocalVariable(name: "i", scope: !50, file: !10, line: 26, type: !51)
!50 = distinct !DILexicalBlock(scope: !42, file: !10, line: 26, column: 5)
!51 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!52 = !DILocation(line: 0, scope: !50)
!53 = !DILocation(line: 26, column: 10, scope: !50)
!54 = !{!"26"}
!55 = !DILocation(line: 26, column: 24, scope: !56)
!56 = distinct !DILexicalBlock(scope: !50, file: !10, line: 26, column: 5)
!57 = !DILocation(line: 26, column: 5, scope: !50)
!58 = !DILocation(line: 27, column: 17, scope: !59)
!59 = distinct !DILexicalBlock(scope: !56, file: !10, line: 26, column: 34)
!60 = !{!"27"}
!61 = !DILocation(line: 27, column: 24, scope: !59)
!62 = !DILocalVariable(name: "x", scope: !59, file: !10, line: 27, type: !13)
!63 = !DILocation(line: 0, scope: !59)
!64 = !DILocation(line: 28, column: 16, scope: !59)
!65 = !{!"28"}
!66 = !DILocation(line: 28, column: 13, scope: !59)
!67 = !DILocation(line: 29, column: 5, scope: !59)
!68 = !{!"29"}
!69 = !DILocation(line: 26, column: 30, scope: !56)
!70 = !DILocation(line: 26, column: 5, scope: !56)
!71 = distinct !{!71, !57, !72, !73}
!72 = !DILocation(line: 29, column: 5, scope: !50)
!73 = !{!"llvm.loop.mustprogress"}
!74 = !DILocation(line: 31, column: 5, scope: !42)
!75 = !{!"31"}
!76 = !DILocation(line: 32, column: 1, scope: !42)
!77 = !{!"32"}
