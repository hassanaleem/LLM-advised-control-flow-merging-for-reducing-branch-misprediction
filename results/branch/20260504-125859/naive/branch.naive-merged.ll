; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/branch/naive/branch.naive-merged.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [6 x i8] c"%llu\0A\00", align 1
@cfmse.dci_gv = private global [8 x i8] zeroinitializer

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @classify(i32 %x) #0 !dbg !16 {
entry:
  call void @llvm.dbg.value(metadata i32 %x, metadata !21, metadata !DIExpression()), !dbg !22, !sourceFile !23, !mergedLineNum !24
  call void @llvm.dbg.value(metadata i32 0, metadata !25, metadata !DIExpression()), !dbg !22, !sourceFile !23, !mergedLineNum !24
  %and = and i32 %x, 1, !dbg !26, !sourceFile !23, !mergedLineNum !28
  %tobool = icmp ne i32 %and, 0, !dbg !26, !sourceFile !23, !mergedLineNum !28
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  %merged.select = select i1 %tobool, i32 3, i32 11, !dbg !29
  %0 = add nsw i32 0, %merged.select, !dbg !29, !sourceFile !23, !mergedLineNum !30
  %moved.sel = select i1 %tobool, i32 %0, i32 %0, !dbg !31
  br label %if.end

if.end:                                           ; preds = %entry
  call void @llvm.dbg.value(metadata i32 %moved.sel, metadata !25, metadata !DIExpression()), !dbg !22, !sourceFile !23, !mergedLineNum !24
  %and2 = and i32 %x, 4, !dbg !32, !sourceFile !23, !mergedLineNum !34
  %tobool3 = icmp ne i32 %and2, 0, !dbg !32, !sourceFile !23, !mergedLineNum !34
  %merged.select3 = select i1 %tobool3, i32 5, i32 13, !dbg !35
  %1 = add nsw i32 %moved.sel, %merged.select3, !dbg !35, !sourceFile !23, !mergedLineNum !36
  %moved.sel5 = select i1 %tobool3, i32 %1, i32 %1, !dbg !37
  br label %if.end8

if.end8:                                          ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 %moved.sel5, metadata !25, metadata !DIExpression()), !dbg !22, !sourceFile !23, !mergedLineNum !24
  %and9 = and i32 %x, 16, !dbg !38, !sourceFile !23, !mergedLineNum !40
  %tobool10 = icmp ne i32 %and9, 0, !dbg !38, !sourceFile !23, !mergedLineNum !40
  %merged.select7 = select i1 %tobool10, i32 7, i32 17, !dbg !41
  %2 = add nsw i32 %moved.sel5, %merged.select7, !dbg !41, !sourceFile !23, !mergedLineNum !42
  %moved.sel9 = select i1 %tobool10, i32 %2, i32 %2, !dbg !43
  br label %if.end15

if.end15:                                         ; preds = %if.end8
  call void @llvm.dbg.value(metadata i32 %moved.sel9, metadata !25, metadata !DIExpression()), !dbg !22, !sourceFile !23, !mergedLineNum !24
  %and16 = and i32 %x, 64, !dbg !44, !sourceFile !23, !mergedLineNum !46
  %tobool17 = icmp ne i32 %and16, 0, !dbg !44, !sourceFile !23, !mergedLineNum !46
  %merged.select11 = select i1 %tobool17, i32 19, i32 23, !dbg !47
  %3 = add nsw i32 %moved.sel9, %merged.select11, !dbg !47, !sourceFile !23, !mergedLineNum !48
  %moved.sel13 = select i1 %tobool17, i32 %3, i32 %3, !dbg !49
  br label %if.end22

if.end22:                                         ; preds = %if.end15
  call void @llvm.dbg.value(metadata i32 %moved.sel13, metadata !25, metadata !DIExpression()), !dbg !22, !sourceFile !23, !mergedLineNum !24
  %and23 = and i32 %x, 256, !dbg !50, !sourceFile !23, !mergedLineNum !52
  %tobool24 = icmp ne i32 %and23, 0, !dbg !50, !sourceFile !23, !mergedLineNum !52
  %merged.select15 = select i1 %tobool24, i32 29, i32 31, !dbg !53
  %4 = add nsw i32 %moved.sel13, %merged.select15, !dbg !53, !sourceFile !23, !mergedLineNum !54
  %moved.sel17 = select i1 %tobool24, i32 %4, i32 %4, !dbg !55
  br label %if.end29

if.end29:                                         ; preds = %if.end22
  call void @llvm.dbg.value(metadata i32 %moved.sel17, metadata !25, metadata !DIExpression()), !dbg !22, !sourceFile !23, !mergedLineNum !24
  %and30 = and i32 %x, 1024, !dbg !56, !sourceFile !23, !mergedLineNum !58
  %tobool31 = icmp ne i32 %and30, 0, !dbg !56, !sourceFile !23, !mergedLineNum !58
  %merged.select19 = select i1 %tobool31, i32 37, i32 41, !dbg !59
  %5 = add nsw i32 %moved.sel17, %merged.select19, !dbg !59, !sourceFile !23, !mergedLineNum !60
  %moved.sel21 = select i1 %tobool31, i32 %5, i32 %5, !dbg !61
  br label %if.end36

if.end36:                                         ; preds = %if.end29
  call void @llvm.dbg.value(metadata i32 %moved.sel21, metadata !25, metadata !DIExpression()), !dbg !22, !sourceFile !23, !mergedLineNum !24
  %and37 = and i32 %x, 4096, !dbg !62, !sourceFile !23, !mergedLineNum !64
  %tobool38 = icmp ne i32 %and37, 0, !dbg !62, !sourceFile !23, !mergedLineNum !64
  %merged.select23 = select i1 %tobool38, i32 43, i32 47, !dbg !65
  %6 = add nsw i32 %moved.sel21, %merged.select23, !dbg !65, !sourceFile !23, !mergedLineNum !66
  %moved.sel25 = select i1 %tobool38, i32 %6, i32 %6, !dbg !67
  br label %if.end43

if.end43:                                         ; preds = %if.end36
  call void @llvm.dbg.value(metadata i32 %moved.sel25, metadata !25, metadata !DIExpression()), !dbg !22, !sourceFile !23, !mergedLineNum !24
  %and44 = and i32 %x, 16384, !dbg !68, !sourceFile !23, !mergedLineNum !70
  %tobool45 = icmp ne i32 %and44, 0, !dbg !68, !sourceFile !23, !mergedLineNum !70
  %merged.select27 = select i1 %tobool45, i32 53, i32 59, !dbg !71
  %7 = add nsw i32 %moved.sel25, %merged.select27, !dbg !71, !sourceFile !23, !mergedLineNum !72
  %moved.sel29 = select i1 %tobool45, i32 %7, i32 %7, !dbg !73
  br label %if.end50

if.end50:                                         ; preds = %if.end43
  call void @llvm.dbg.value(metadata i32 %moved.sel29, metadata !25, metadata !DIExpression()), !dbg !22, !sourceFile !23, !mergedLineNum !24
  ret i32 %moved.sel29, !dbg !74, !sourceFile !23, !mergedLineNum !75
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !76 {
entry:
  call void @llvm.dbg.value(metadata i32 305419896, metadata !79, metadata !DIExpression()), !dbg !80, !sourceFile !23, !mergedLineNum !24
  call void @llvm.dbg.value(metadata i64 0, metadata !81, metadata !DIExpression()), !dbg !80, !sourceFile !23, !mergedLineNum !24
  call void @llvm.dbg.value(metadata i64 0, metadata !85, metadata !DIExpression()), !dbg !88, !sourceFile !23, !mergedLineNum !24
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  br label %for.cond, !dbg !89, !sourceFile !23, !mergedLineNum !90

for.cond:                                         ; preds = %for.inc, %entry
  %sum.0 = phi i64 [ 0, %entry ], [ %add, %for.inc ], !dbg !80, !sourceFile !23, !mergedLineNum !24
  %state.0 = phi i32 [ 305419896, %entry ], [ %call, %for.inc ], !dbg !80, !sourceFile !23, !mergedLineNum !24
  %i.0 = phi i64 [ 0, %entry ], [ %inc, %for.inc ], !dbg !88, !sourceFile !23, !mergedLineNum !24
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !85, metadata !DIExpression()), !dbg !88, !sourceFile !23, !mergedLineNum !24
  call void @llvm.dbg.value(metadata i32 %state.0, metadata !79, metadata !DIExpression()), !dbg !80, !sourceFile !23, !mergedLineNum !24
  call void @llvm.dbg.value(metadata i64 %sum.0, metadata !81, metadata !DIExpression()), !dbg !80, !sourceFile !23, !mergedLineNum !24
  %cmp = icmp slt i64 %i.0, 100000000, !dbg !91, !sourceFile !23, !mergedLineNum !90
  br i1 %cmp, label %for.body, label %for.end, !dbg !93, !sourceFile !23, !mergedLineNum !90

for.body:                                         ; preds = %for.cond
  %call = call i32 @next_value(i32 %state.0), !dbg !94, !sourceFile !23, !mergedLineNum !96
  call void @llvm.dbg.value(metadata i32 %call, metadata !79, metadata !DIExpression()), !dbg !80, !sourceFile !23, !mergedLineNum !24
  %call1 = call i32 @classify(i32 %call), !dbg !97, !sourceFile !23, !mergedLineNum !98
  %conv = zext i32 %call1 to i64, !dbg !99, !sourceFile !23, !mergedLineNum !98
  %add = add i64 %sum.0, %conv, !dbg !100, !sourceFile !23, !mergedLineNum !98
  call void @llvm.dbg.value(metadata i64 %add, metadata !81, metadata !DIExpression()), !dbg !80, !sourceFile !23, !mergedLineNum !24
  br label %for.inc, !dbg !101, !sourceFile !23, !mergedLineNum !102

for.inc:                                          ; preds = %for.body
  %inc = add nsw i64 %i.0, 1, !dbg !103, !sourceFile !23, !mergedLineNum !90
  call void @llvm.dbg.value(metadata i64 %inc, metadata !85, metadata !DIExpression()), !dbg !88, !sourceFile !23, !mergedLineNum !24
  br label %for.cond, !dbg !104, !llvm.loop !105, !sourceFile !23, !mergedLineNum !90

for.end:                                          ; preds = %for.cond
  %conv2 = zext i32 %state.0 to i64, !dbg !108, !sourceFile !23, !mergedLineNum !109
  %add3 = add i64 %sum.0, %conv2, !dbg !110, !sourceFile !23, !mergedLineNum !109
  %call4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str, i64 0, i64 0), i64 %add3), !dbg !111, !sourceFile !23, !mergedLineNum !109
  ret i32 0, !dbg !112, !sourceFile !23, !mergedLineNum !113
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @next_value(i32 %x) #0 !dbg !114 {
entry:
  call void @llvm.dbg.value(metadata i32 %x, metadata !117, metadata !DIExpression()), !dbg !118, !sourceFile !23, !mergedLineNum !24
  %shl = shl i32 %x, 13, !dbg !119, !sourceFile !23, !mergedLineNum !120
  %xor = xor i32 %x, %shl, !dbg !121, !sourceFile !23, !mergedLineNum !120
  call void @llvm.dbg.value(metadata i32 %xor, metadata !117, metadata !DIExpression()), !dbg !118, !sourceFile !23, !mergedLineNum !24
  %shr = lshr i32 %xor, 17, !dbg !122, !sourceFile !23, !mergedLineNum !123
  %xor1 = xor i32 %xor, %shr, !dbg !124, !sourceFile !23, !mergedLineNum !123
  call void @llvm.dbg.value(metadata i32 %xor1, metadata !117, metadata !DIExpression()), !dbg !118, !sourceFile !23, !mergedLineNum !24
  %shl2 = shl i32 %xor1, 5, !dbg !125, !sourceFile !23, !mergedLineNum !126
  %xor3 = xor i32 %xor1, %shl2, !dbg !127, !sourceFile !23, !mergedLineNum !126
  call void @llvm.dbg.value(metadata i32 %xor3, metadata !117, metadata !DIExpression()), !dbg !118, !sourceFile !23, !mergedLineNum !24
  %cfmse.dci_gep = getelementptr [8 x i8], [8 x i8]* @cfmse.dci_gv, i64 0, i64 0
  ret i32 %xor3, !dbg !128, !sourceFile !23, !mergedLineNum !129
}

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.ident = !{!10}
!llvm.module.flags = !{!11, !12, !13, !14, !15}

!0 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, producer: "clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !2, retainedTypes: !3, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/home/hassan/Desktop/systems-proj/benchmarks/branch/branch.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/branch")
!2 = !{}
!3 = !{!4, !9}
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !5, line: 26, baseType: !6)
!5 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "")
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !7, line: 42, baseType: !8)
!7 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "")
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !DIBasicType(name: "long long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!10 = !{!"clang version 14.0.0 (https://github.com/kirshanthans/llvm-project-exp.git 3b74c1d027562c9ef84f89112ec3710d3e169ab5)"}
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{i32 7, !"uwtable", i32 1}
!15 = !{i32 7, !"frame-pointer", i32 2}
!16 = distinct !DISubprogram(name: "classify", scope: !17, file: !17, line: 13, type: !18, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!17 = !DIFile(filename: "branch.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/branch")
!18 = !DISubroutineType(types: !19)
!19 = !{!20, !4}
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !DILocalVariable(name: "x", arg: 1, scope: !16, file: !17, line: 13, type: !4)
!22 = !DILocation(line: 0, scope: !16)
!23 = !{!"branch.c"}
!24 = !{!"0"}
!25 = !DILocalVariable(name: "score", scope: !16, file: !17, line: 14, type: !20)
!26 = !DILocation(line: 16, column: 11, scope: !27)
!27 = distinct !DILexicalBlock(scope: !16, file: !17, line: 16, column: 9)
!28 = !{!"16"}
!29 = !DILocation(line: 17, column: 15, scope: !27)
!30 = !{!"17,19"}
!31 = !DILocation(line: 0, scope: !27)
!32 = !DILocation(line: 21, column: 11, scope: !33)
!33 = distinct !DILexicalBlock(scope: !16, file: !17, line: 21, column: 9)
!34 = !{!"21"}
!35 = !DILocation(line: 22, column: 15, scope: !33)
!36 = !{!"22,24"}
!37 = !DILocation(line: 0, scope: !33)
!38 = !DILocation(line: 26, column: 11, scope: !39)
!39 = distinct !DILexicalBlock(scope: !16, file: !17, line: 26, column: 9)
!40 = !{!"26"}
!41 = !DILocation(line: 27, column: 15, scope: !39)
!42 = !{!"27,29"}
!43 = !DILocation(line: 0, scope: !39)
!44 = !DILocation(line: 31, column: 11, scope: !45)
!45 = distinct !DILexicalBlock(scope: !16, file: !17, line: 31, column: 9)
!46 = !{!"31"}
!47 = !DILocation(line: 32, column: 15, scope: !45)
!48 = !{!"32,34"}
!49 = !DILocation(line: 0, scope: !45)
!50 = !DILocation(line: 36, column: 11, scope: !51)
!51 = distinct !DILexicalBlock(scope: !16, file: !17, line: 36, column: 9)
!52 = !{!"36"}
!53 = !DILocation(line: 37, column: 15, scope: !51)
!54 = !{!"37,39"}
!55 = !DILocation(line: 0, scope: !51)
!56 = !DILocation(line: 41, column: 11, scope: !57)
!57 = distinct !DILexicalBlock(scope: !16, file: !17, line: 41, column: 9)
!58 = !{!"41"}
!59 = !DILocation(line: 42, column: 15, scope: !57)
!60 = !{!"42,44"}
!61 = !DILocation(line: 0, scope: !57)
!62 = !DILocation(line: 46, column: 11, scope: !63)
!63 = distinct !DILexicalBlock(scope: !16, file: !17, line: 46, column: 9)
!64 = !{!"46"}
!65 = !DILocation(line: 47, column: 15, scope: !63)
!66 = !{!"47,49"}
!67 = !DILocation(line: 0, scope: !63)
!68 = !DILocation(line: 51, column: 11, scope: !69)
!69 = distinct !DILexicalBlock(scope: !16, file: !17, line: 51, column: 9)
!70 = !{!"51"}
!71 = !DILocation(line: 52, column: 15, scope: !69)
!72 = !{!"52,54"}
!73 = !DILocation(line: 0, scope: !69)
!74 = !DILocation(line: 56, column: 5, scope: !16)
!75 = !{!"56"}
!76 = distinct !DISubprogram(name: "main", scope: !17, file: !17, line: 59, type: !77, scopeLine: 59, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!77 = !DISubroutineType(types: !78)
!78 = !{!20}
!79 = !DILocalVariable(name: "state", scope: !76, file: !17, line: 60, type: !4)
!80 = !DILocation(line: 0, scope: !76)
!81 = !DILocalVariable(name: "sum", scope: !76, file: !17, line: 61, type: !82)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !5, line: 27, baseType: !83)
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !7, line: 45, baseType: !84)
!84 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!85 = !DILocalVariable(name: "i", scope: !86, file: !17, line: 63, type: !87)
!86 = distinct !DILexicalBlock(scope: !76, file: !17, line: 63, column: 5)
!87 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!88 = !DILocation(line: 0, scope: !86)
!89 = !DILocation(line: 63, column: 10, scope: !86)
!90 = !{!"63"}
!91 = !DILocation(line: 63, column: 24, scope: !92)
!92 = distinct !DILexicalBlock(scope: !86, file: !17, line: 63, column: 5)
!93 = !DILocation(line: 63, column: 5, scope: !86)
!94 = !DILocation(line: 64, column: 17, scope: !95)
!95 = distinct !DILexicalBlock(scope: !92, file: !17, line: 63, column: 34)
!96 = !{!"64"}
!97 = !DILocation(line: 65, column: 26, scope: !95)
!98 = !{!"65"}
!99 = !DILocation(line: 65, column: 16, scope: !95)
!100 = !DILocation(line: 65, column: 13, scope: !95)
!101 = !DILocation(line: 66, column: 5, scope: !95)
!102 = !{!"66"}
!103 = !DILocation(line: 63, column: 29, scope: !92)
!104 = !DILocation(line: 63, column: 5, scope: !92)
!105 = distinct !{!105, !93, !106, !107}
!106 = !DILocation(line: 66, column: 5, scope: !86)
!107 = !{!"llvm.loop.mustprogress"}
!108 = !DILocation(line: 68, column: 49, scope: !76)
!109 = !{!"68"}
!110 = !DILocation(line: 68, column: 47, scope: !76)
!111 = !DILocation(line: 68, column: 5, scope: !76)
!112 = !DILocation(line: 69, column: 1, scope: !76)
!113 = !{!"69"}
!114 = distinct !DISubprogram(name: "next_value", scope: !17, file: !17, line: 6, type: !115, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!115 = !DISubroutineType(types: !116)
!116 = !{!4, !4}
!117 = !DILocalVariable(name: "x", arg: 1, scope: !114, file: !17, line: 6, type: !4)
!118 = !DILocation(line: 0, scope: !114)
!119 = !DILocation(line: 7, column: 12, scope: !114)
!120 = !{!"7"}
!121 = !DILocation(line: 7, column: 7, scope: !114)
!122 = !DILocation(line: 8, column: 12, scope: !114)
!123 = !{!"8"}
!124 = !DILocation(line: 8, column: 7, scope: !114)
!125 = !DILocation(line: 9, column: 12, scope: !114)
!126 = !{!"9"}
!127 = !DILocation(line: 9, column: 7, scope: !114)
!128 = !DILocation(line: 10, column: 5, scope: !114)
!129 = !{!"10"}
