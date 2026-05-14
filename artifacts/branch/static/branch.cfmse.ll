; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/branch/static/branch.cfmse.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [6 x i8] c"%llu\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @classify(i32 %x) #0 !dbg !18 {
entry:
  call void @llvm.dbg.value(metadata i32 %x, metadata !23, metadata !DIExpression()), !dbg !24
  call void @llvm.dbg.value(metadata i32 0, metadata !25, metadata !DIExpression()), !dbg !24
  %and = and i32 %x, 1, !dbg !26
  %tobool = icmp ne i32 %and, 0, !dbg !26
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 1, i32 0, i64 -1), !dbg !28
  br i1 %tobool, label %if.then, label %if.else, !dbg !28

if.then:                                          ; preds = %entry
  %add = add nsw i32 0, 3, !dbg !29
  call void @llvm.dbg.value(metadata i32 %add, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end, !dbg !30

if.else:                                          ; preds = %entry
  %add1 = add nsw i32 0, 11, !dbg !31
  call void @llvm.dbg.value(metadata i32 %add1, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %score.0 = phi i32 [ %add, %if.then ], [ %add1, %if.else ], !dbg !32
  call void @llvm.dbg.value(metadata i32 %score.0, metadata !25, metadata !DIExpression()), !dbg !24
  %and2 = and i32 %x, 4, !dbg !33
  %tobool3 = icmp ne i32 %and2, 0, !dbg !33
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 2, i32 0, i64 -1), !dbg !35
  br i1 %tobool3, label %if.then4, label %if.else6, !dbg !35

if.then4:                                         ; preds = %if.end
  %add5 = add nsw i32 %score.0, 5, !dbg !36
  call void @llvm.dbg.value(metadata i32 %add5, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end8, !dbg !37

if.else6:                                         ; preds = %if.end
  %add7 = add nsw i32 %score.0, 13, !dbg !38
  call void @llvm.dbg.value(metadata i32 %add7, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end8

if.end8:                                          ; preds = %if.else6, %if.then4
  %score.1 = phi i32 [ %add5, %if.then4 ], [ %add7, %if.else6 ], !dbg !39
  call void @llvm.dbg.value(metadata i32 %score.1, metadata !25, metadata !DIExpression()), !dbg !24
  %and9 = and i32 %x, 16, !dbg !40
  %tobool10 = icmp ne i32 %and9, 0, !dbg !40
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 3, i32 0, i64 -1), !dbg !42
  br i1 %tobool10, label %if.then11, label %if.else13, !dbg !42

if.then11:                                        ; preds = %if.end8
  %add12 = add nsw i32 %score.1, 7, !dbg !43
  call void @llvm.dbg.value(metadata i32 %add12, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end15, !dbg !44

if.else13:                                        ; preds = %if.end8
  %add14 = add nsw i32 %score.1, 17, !dbg !45
  call void @llvm.dbg.value(metadata i32 %add14, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end15

if.end15:                                         ; preds = %if.else13, %if.then11
  %score.2 = phi i32 [ %add12, %if.then11 ], [ %add14, %if.else13 ], !dbg !46
  call void @llvm.dbg.value(metadata i32 %score.2, metadata !25, metadata !DIExpression()), !dbg !24
  %and16 = and i32 %x, 64, !dbg !47
  %tobool17 = icmp ne i32 %and16, 0, !dbg !47
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 4, i32 0, i64 -1), !dbg !49
  br i1 %tobool17, label %if.then18, label %if.else20, !dbg !49

if.then18:                                        ; preds = %if.end15
  %add19 = add nsw i32 %score.2, 19, !dbg !50
  call void @llvm.dbg.value(metadata i32 %add19, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end22, !dbg !51

if.else20:                                        ; preds = %if.end15
  %add21 = add nsw i32 %score.2, 23, !dbg !52
  call void @llvm.dbg.value(metadata i32 %add21, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end22

if.end22:                                         ; preds = %if.else20, %if.then18
  %score.3 = phi i32 [ %add19, %if.then18 ], [ %add21, %if.else20 ], !dbg !53
  call void @llvm.dbg.value(metadata i32 %score.3, metadata !25, metadata !DIExpression()), !dbg !24
  %and23 = and i32 %x, 256, !dbg !54
  %tobool24 = icmp ne i32 %and23, 0, !dbg !54
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 5, i32 0, i64 -1), !dbg !56
  br i1 %tobool24, label %if.then25, label %if.else27, !dbg !56

if.then25:                                        ; preds = %if.end22
  %add26 = add nsw i32 %score.3, 29, !dbg !57
  call void @llvm.dbg.value(metadata i32 %add26, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end29, !dbg !58

if.else27:                                        ; preds = %if.end22
  %add28 = add nsw i32 %score.3, 31, !dbg !59
  call void @llvm.dbg.value(metadata i32 %add28, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end29

if.end29:                                         ; preds = %if.else27, %if.then25
  %score.4 = phi i32 [ %add26, %if.then25 ], [ %add28, %if.else27 ], !dbg !60
  call void @llvm.dbg.value(metadata i32 %score.4, metadata !25, metadata !DIExpression()), !dbg !24
  %and30 = and i32 %x, 1024, !dbg !61
  %tobool31 = icmp ne i32 %and30, 0, !dbg !61
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 6, i32 0, i64 -1), !dbg !63
  br i1 %tobool31, label %if.then32, label %if.else34, !dbg !63

if.then32:                                        ; preds = %if.end29
  %add33 = add nsw i32 %score.4, 37, !dbg !64
  call void @llvm.dbg.value(metadata i32 %add33, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end36, !dbg !65

if.else34:                                        ; preds = %if.end29
  %add35 = add nsw i32 %score.4, 41, !dbg !66
  call void @llvm.dbg.value(metadata i32 %add35, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end36

if.end36:                                         ; preds = %if.else34, %if.then32
  %score.5 = phi i32 [ %add33, %if.then32 ], [ %add35, %if.else34 ], !dbg !67
  call void @llvm.dbg.value(metadata i32 %score.5, metadata !25, metadata !DIExpression()), !dbg !24
  %and37 = and i32 %x, 4096, !dbg !68
  %tobool38 = icmp ne i32 %and37, 0, !dbg !68
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 7, i32 0, i64 -1), !dbg !70
  br i1 %tobool38, label %if.then39, label %if.else41, !dbg !70

if.then39:                                        ; preds = %if.end36
  %add40 = add nsw i32 %score.5, 43, !dbg !71
  call void @llvm.dbg.value(metadata i32 %add40, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end43, !dbg !72

if.else41:                                        ; preds = %if.end36
  %add42 = add nsw i32 %score.5, 47, !dbg !73
  call void @llvm.dbg.value(metadata i32 %add42, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end43

if.end43:                                         ; preds = %if.else41, %if.then39
  %score.6 = phi i32 [ %add40, %if.then39 ], [ %add42, %if.else41 ], !dbg !74
  call void @llvm.dbg.value(metadata i32 %score.6, metadata !25, metadata !DIExpression()), !dbg !24
  %and44 = and i32 %x, 16384, !dbg !75
  %tobool45 = icmp ne i32 %and44, 0, !dbg !75
  call void @llvm.pseudoprobe(i64 -6761552294068852299, i64 8, i32 0, i64 -1), !dbg !77
  br i1 %tobool45, label %if.then46, label %if.else48, !dbg !77

if.then46:                                        ; preds = %if.end43
  %add47 = add nsw i32 %score.6, 53, !dbg !78
  call void @llvm.dbg.value(metadata i32 %add47, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end50, !dbg !79

if.else48:                                        ; preds = %if.end43
  %add49 = add nsw i32 %score.6, 59, !dbg !80
  call void @llvm.dbg.value(metadata i32 %add49, metadata !25, metadata !DIExpression()), !dbg !24
  br label %if.end50

if.end50:                                         ; preds = %if.else48, %if.then46
  %score.7 = phi i32 [ %add47, %if.then46 ], [ %add49, %if.else48 ], !dbg !81
  call void @llvm.dbg.value(metadata i32 %score.7, metadata !25, metadata !DIExpression()), !dbg !24
  ret i32 %score.7, !dbg !82
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !83 {
entry:
  call void @llvm.dbg.value(metadata i32 305419896, metadata !86, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i64 0, metadata !88, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i64 0, metadata !92, metadata !DIExpression()), !dbg !95
  br label %for.cond, !dbg !96

for.cond:                                         ; preds = %for.inc, %entry
  %sum.0 = phi i64 [ 0, %entry ], [ %add, %for.inc ], !dbg !87
  %state.0 = phi i32 [ 305419896, %entry ], [ %call, %for.inc ], !dbg !87
  %i.0 = phi i64 [ 0, %entry ], [ %inc, %for.inc ], !dbg !95
  call void @llvm.dbg.value(metadata i64 %i.0, metadata !92, metadata !DIExpression()), !dbg !95
  call void @llvm.dbg.value(metadata i32 %state.0, metadata !86, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i64 %sum.0, metadata !88, metadata !DIExpression()), !dbg !87
  %cmp = icmp slt i64 %i.0, 100000000, !dbg !97
  call void @llvm.pseudoprobe(i64 -2624081020897602054, i64 1, i32 0, i64 -1), !dbg !99
  br i1 %cmp, label %for.body, label %for.end, !dbg !99

for.body:                                         ; preds = %for.cond
  %call = call i32 @next_value(i32 %state.0), !dbg !100
  call void @llvm.dbg.value(metadata i32 %call, metadata !86, metadata !DIExpression()), !dbg !87
  %call1 = call i32 @classify(i32 %call), !dbg !102
  %conv = zext i32 %call1 to i64, !dbg !103
  %add = add i64 %sum.0, %conv, !dbg !104
  call void @llvm.dbg.value(metadata i64 %add, metadata !88, metadata !DIExpression()), !dbg !87
  br label %for.inc, !dbg !105

for.inc:                                          ; preds = %for.body
  %inc = add nsw i64 %i.0, 1, !dbg !106
  call void @llvm.dbg.value(metadata i64 %inc, metadata !92, metadata !DIExpression()), !dbg !95
  br label %for.cond, !dbg !107, !llvm.loop !108

for.end:                                          ; preds = %for.cond
  %conv2 = zext i32 %state.0 to i64, !dbg !111
  %add3 = add i64 %sum.0, %conv2, !dbg !112
  %call4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str, i64 0, i64 0), i64 %add3), !dbg !113
  ret i32 0, !dbg !114
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @next_value(i32 %x) #0 !dbg !115 {
entry:
  call void @llvm.dbg.value(metadata i32 %x, metadata !118, metadata !DIExpression()), !dbg !119
  %shl = shl i32 %x, 13, !dbg !120
  %xor = xor i32 %x, %shl, !dbg !121
  call void @llvm.dbg.value(metadata i32 %xor, metadata !118, metadata !DIExpression()), !dbg !119
  %shr = lshr i32 %xor, 17, !dbg !122
  %xor1 = xor i32 %xor, %shr, !dbg !123
  call void @llvm.dbg.value(metadata i32 %xor1, metadata !118, metadata !DIExpression()), !dbg !119
  %shl2 = shl i32 %xor1, 5, !dbg !124
  %xor3 = xor i32 %xor1, %shl2, !dbg !125
  call void @llvm.dbg.value(metadata i32 %xor3, metadata !118, metadata !DIExpression()), !dbg !119
  ret i32 %xor3, !dbg !126
}

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

; Function Attrs: inaccessiblememonly nounwind willreturn
declare void @llvm.pseudoprobe(i64, i64, i32, i64) #3

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { inaccessiblememonly nounwind willreturn }

!llvm.dbg.cu = !{!0}
!llvm.ident = !{!10}
!llvm.module.flags = !{!11, !12, !13, !14, !15}
!llvm.pseudo_probe_desc = !{!16, !17}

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
!16 = !{i64 -6761552294068852299, i64 552126118973, !"classify"}
!17 = !{i64 -2624081020897602054, i64 88680961901, !"main"}
!18 = distinct !DISubprogram(name: "classify", scope: !19, file: !19, line: 13, type: !20, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!19 = !DIFile(filename: "branch.c", directory: "/home/hassan/Desktop/systems-proj/benchmarks/branch")
!20 = !DISubroutineType(types: !21)
!21 = !{!22, !4}
!22 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!23 = !DILocalVariable(name: "x", arg: 1, scope: !18, file: !19, line: 13, type: !4)
!24 = !DILocation(line: 0, scope: !18)
!25 = !DILocalVariable(name: "score", scope: !18, file: !19, line: 14, type: !22)
!26 = !DILocation(line: 16, column: 11, scope: !27)
!27 = distinct !DILexicalBlock(scope: !18, file: !19, line: 16, column: 9)
!28 = !DILocation(line: 16, column: 9, scope: !18)
!29 = !DILocation(line: 17, column: 15, scope: !27)
!30 = !DILocation(line: 17, column: 9, scope: !27)
!31 = !DILocation(line: 19, column: 15, scope: !27)
!32 = !DILocation(line: 0, scope: !27)
!33 = !DILocation(line: 21, column: 11, scope: !34)
!34 = distinct !DILexicalBlock(scope: !18, file: !19, line: 21, column: 9)
!35 = !DILocation(line: 21, column: 9, scope: !18)
!36 = !DILocation(line: 22, column: 15, scope: !34)
!37 = !DILocation(line: 22, column: 9, scope: !34)
!38 = !DILocation(line: 24, column: 15, scope: !34)
!39 = !DILocation(line: 0, scope: !34)
!40 = !DILocation(line: 26, column: 11, scope: !41)
!41 = distinct !DILexicalBlock(scope: !18, file: !19, line: 26, column: 9)
!42 = !DILocation(line: 26, column: 9, scope: !18)
!43 = !DILocation(line: 27, column: 15, scope: !41)
!44 = !DILocation(line: 27, column: 9, scope: !41)
!45 = !DILocation(line: 29, column: 15, scope: !41)
!46 = !DILocation(line: 0, scope: !41)
!47 = !DILocation(line: 31, column: 11, scope: !48)
!48 = distinct !DILexicalBlock(scope: !18, file: !19, line: 31, column: 9)
!49 = !DILocation(line: 31, column: 9, scope: !18)
!50 = !DILocation(line: 32, column: 15, scope: !48)
!51 = !DILocation(line: 32, column: 9, scope: !48)
!52 = !DILocation(line: 34, column: 15, scope: !48)
!53 = !DILocation(line: 0, scope: !48)
!54 = !DILocation(line: 36, column: 11, scope: !55)
!55 = distinct !DILexicalBlock(scope: !18, file: !19, line: 36, column: 9)
!56 = !DILocation(line: 36, column: 9, scope: !18)
!57 = !DILocation(line: 37, column: 15, scope: !55)
!58 = !DILocation(line: 37, column: 9, scope: !55)
!59 = !DILocation(line: 39, column: 15, scope: !55)
!60 = !DILocation(line: 0, scope: !55)
!61 = !DILocation(line: 41, column: 11, scope: !62)
!62 = distinct !DILexicalBlock(scope: !18, file: !19, line: 41, column: 9)
!63 = !DILocation(line: 41, column: 9, scope: !18)
!64 = !DILocation(line: 42, column: 15, scope: !62)
!65 = !DILocation(line: 42, column: 9, scope: !62)
!66 = !DILocation(line: 44, column: 15, scope: !62)
!67 = !DILocation(line: 0, scope: !62)
!68 = !DILocation(line: 46, column: 11, scope: !69)
!69 = distinct !DILexicalBlock(scope: !18, file: !19, line: 46, column: 9)
!70 = !DILocation(line: 46, column: 9, scope: !18)
!71 = !DILocation(line: 47, column: 15, scope: !69)
!72 = !DILocation(line: 47, column: 9, scope: !69)
!73 = !DILocation(line: 49, column: 15, scope: !69)
!74 = !DILocation(line: 0, scope: !69)
!75 = !DILocation(line: 51, column: 11, scope: !76)
!76 = distinct !DILexicalBlock(scope: !18, file: !19, line: 51, column: 9)
!77 = !DILocation(line: 51, column: 9, scope: !18)
!78 = !DILocation(line: 52, column: 15, scope: !76)
!79 = !DILocation(line: 52, column: 9, scope: !76)
!80 = !DILocation(line: 54, column: 15, scope: !76)
!81 = !DILocation(line: 0, scope: !76)
!82 = !DILocation(line: 56, column: 5, scope: !18)
!83 = distinct !DISubprogram(name: "main", scope: !19, file: !19, line: 59, type: !84, scopeLine: 59, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!84 = !DISubroutineType(types: !85)
!85 = !{!22}
!86 = !DILocalVariable(name: "state", scope: !83, file: !19, line: 60, type: !4)
!87 = !DILocation(line: 0, scope: !83)
!88 = !DILocalVariable(name: "sum", scope: !83, file: !19, line: 61, type: !89)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !5, line: 27, baseType: !90)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !7, line: 45, baseType: !91)
!91 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!92 = !DILocalVariable(name: "i", scope: !93, file: !19, line: 63, type: !94)
!93 = distinct !DILexicalBlock(scope: !83, file: !19, line: 63, column: 5)
!94 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!95 = !DILocation(line: 0, scope: !93)
!96 = !DILocation(line: 63, column: 10, scope: !93)
!97 = !DILocation(line: 63, column: 24, scope: !98)
!98 = distinct !DILexicalBlock(scope: !93, file: !19, line: 63, column: 5)
!99 = !DILocation(line: 63, column: 5, scope: !93)
!100 = !DILocation(line: 64, column: 17, scope: !101)
!101 = distinct !DILexicalBlock(scope: !98, file: !19, line: 63, column: 34)
!102 = !DILocation(line: 65, column: 26, scope: !101)
!103 = !DILocation(line: 65, column: 16, scope: !101)
!104 = !DILocation(line: 65, column: 13, scope: !101)
!105 = !DILocation(line: 66, column: 5, scope: !101)
!106 = !DILocation(line: 63, column: 29, scope: !98)
!107 = !DILocation(line: 63, column: 5, scope: !98)
!108 = distinct !{!108, !99, !109, !110}
!109 = !DILocation(line: 66, column: 5, scope: !93)
!110 = !{!"llvm.loop.mustprogress"}
!111 = !DILocation(line: 68, column: 49, scope: !83)
!112 = !DILocation(line: 68, column: 47, scope: !83)
!113 = !DILocation(line: 68, column: 5, scope: !83)
!114 = !DILocation(line: 69, column: 1, scope: !83)
!115 = distinct !DISubprogram(name: "next_value", scope: !19, file: !19, line: 6, type: !116, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!116 = !DISubroutineType(types: !117)
!117 = !{!4, !4}
!118 = !DILocalVariable(name: "x", arg: 1, scope: !115, file: !19, line: 6, type: !4)
!119 = !DILocation(line: 0, scope: !115)
!120 = !DILocation(line: 7, column: 12, scope: !115)
!121 = !DILocation(line: 7, column: 7, scope: !115)
!122 = !DILocation(line: 8, column: 12, scope: !115)
!123 = !DILocation(line: 8, column: 7, scope: !115)
!124 = !DILocation(line: 9, column: 12, scope: !115)
!125 = !DILocation(line: 9, column: 7, scope: !115)
!126 = !DILocation(line: 10, column: 5, scope: !115)
