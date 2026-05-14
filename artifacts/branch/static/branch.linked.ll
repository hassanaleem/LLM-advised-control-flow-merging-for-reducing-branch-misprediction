; ModuleID = '/home/hassan/Desktop/systems-proj/artifacts/branch/static/branch.linked.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [6 x i8] c"%llu\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @classify(i32 %x) #0 !dbg !16 {
entry:
  %x.addr = alloca i32, align 4
  %score = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %x.addr, metadata !21, metadata !DIExpression()), !dbg !22
  call void @llvm.dbg.declare(metadata i32* %score, metadata !23, metadata !DIExpression()), !dbg !24
  store i32 0, i32* %score, align 4, !dbg !24
  %0 = load i32, i32* %x.addr, align 4, !dbg !25
  %and = and i32 %0, 1, !dbg !27
  %tobool = icmp ne i32 %and, 0, !dbg !27
  br i1 %tobool, label %if.then, label %if.else, !dbg !28

if.then:                                          ; preds = %entry
  %1 = load i32, i32* %score, align 4, !dbg !29
  %add = add nsw i32 %1, 3, !dbg !29
  store i32 %add, i32* %score, align 4, !dbg !29
  br label %if.end, !dbg !30

if.else:                                          ; preds = %entry
  %2 = load i32, i32* %score, align 4, !dbg !31
  %add1 = add nsw i32 %2, 11, !dbg !31
  store i32 %add1, i32* %score, align 4, !dbg !31
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %3 = load i32, i32* %x.addr, align 4, !dbg !32
  %and2 = and i32 %3, 4, !dbg !34
  %tobool3 = icmp ne i32 %and2, 0, !dbg !34
  br i1 %tobool3, label %if.then4, label %if.else6, !dbg !35

if.then4:                                         ; preds = %if.end
  %4 = load i32, i32* %score, align 4, !dbg !36
  %add5 = add nsw i32 %4, 5, !dbg !36
  store i32 %add5, i32* %score, align 4, !dbg !36
  br label %if.end8, !dbg !37

if.else6:                                         ; preds = %if.end
  %5 = load i32, i32* %score, align 4, !dbg !38
  %add7 = add nsw i32 %5, 13, !dbg !38
  store i32 %add7, i32* %score, align 4, !dbg !38
  br label %if.end8

if.end8:                                          ; preds = %if.else6, %if.then4
  %6 = load i32, i32* %x.addr, align 4, !dbg !39
  %and9 = and i32 %6, 16, !dbg !41
  %tobool10 = icmp ne i32 %and9, 0, !dbg !41
  br i1 %tobool10, label %if.then11, label %if.else13, !dbg !42

if.then11:                                        ; preds = %if.end8
  %7 = load i32, i32* %score, align 4, !dbg !43
  %add12 = add nsw i32 %7, 7, !dbg !43
  store i32 %add12, i32* %score, align 4, !dbg !43
  br label %if.end15, !dbg !44

if.else13:                                        ; preds = %if.end8
  %8 = load i32, i32* %score, align 4, !dbg !45
  %add14 = add nsw i32 %8, 17, !dbg !45
  store i32 %add14, i32* %score, align 4, !dbg !45
  br label %if.end15

if.end15:                                         ; preds = %if.else13, %if.then11
  %9 = load i32, i32* %x.addr, align 4, !dbg !46
  %and16 = and i32 %9, 64, !dbg !48
  %tobool17 = icmp ne i32 %and16, 0, !dbg !48
  br i1 %tobool17, label %if.then18, label %if.else20, !dbg !49

if.then18:                                        ; preds = %if.end15
  %10 = load i32, i32* %score, align 4, !dbg !50
  %add19 = add nsw i32 %10, 19, !dbg !50
  store i32 %add19, i32* %score, align 4, !dbg !50
  br label %if.end22, !dbg !51

if.else20:                                        ; preds = %if.end15
  %11 = load i32, i32* %score, align 4, !dbg !52
  %add21 = add nsw i32 %11, 23, !dbg !52
  store i32 %add21, i32* %score, align 4, !dbg !52
  br label %if.end22

if.end22:                                         ; preds = %if.else20, %if.then18
  %12 = load i32, i32* %x.addr, align 4, !dbg !53
  %and23 = and i32 %12, 256, !dbg !55
  %tobool24 = icmp ne i32 %and23, 0, !dbg !55
  br i1 %tobool24, label %if.then25, label %if.else27, !dbg !56

if.then25:                                        ; preds = %if.end22
  %13 = load i32, i32* %score, align 4, !dbg !57
  %add26 = add nsw i32 %13, 29, !dbg !57
  store i32 %add26, i32* %score, align 4, !dbg !57
  br label %if.end29, !dbg !58

if.else27:                                        ; preds = %if.end22
  %14 = load i32, i32* %score, align 4, !dbg !59
  %add28 = add nsw i32 %14, 31, !dbg !59
  store i32 %add28, i32* %score, align 4, !dbg !59
  br label %if.end29

if.end29:                                         ; preds = %if.else27, %if.then25
  %15 = load i32, i32* %x.addr, align 4, !dbg !60
  %and30 = and i32 %15, 1024, !dbg !62
  %tobool31 = icmp ne i32 %and30, 0, !dbg !62
  br i1 %tobool31, label %if.then32, label %if.else34, !dbg !63

if.then32:                                        ; preds = %if.end29
  %16 = load i32, i32* %score, align 4, !dbg !64
  %add33 = add nsw i32 %16, 37, !dbg !64
  store i32 %add33, i32* %score, align 4, !dbg !64
  br label %if.end36, !dbg !65

if.else34:                                        ; preds = %if.end29
  %17 = load i32, i32* %score, align 4, !dbg !66
  %add35 = add nsw i32 %17, 41, !dbg !66
  store i32 %add35, i32* %score, align 4, !dbg !66
  br label %if.end36

if.end36:                                         ; preds = %if.else34, %if.then32
  %18 = load i32, i32* %x.addr, align 4, !dbg !67
  %and37 = and i32 %18, 4096, !dbg !69
  %tobool38 = icmp ne i32 %and37, 0, !dbg !69
  br i1 %tobool38, label %if.then39, label %if.else41, !dbg !70

if.then39:                                        ; preds = %if.end36
  %19 = load i32, i32* %score, align 4, !dbg !71
  %add40 = add nsw i32 %19, 43, !dbg !71
  store i32 %add40, i32* %score, align 4, !dbg !71
  br label %if.end43, !dbg !72

if.else41:                                        ; preds = %if.end36
  %20 = load i32, i32* %score, align 4, !dbg !73
  %add42 = add nsw i32 %20, 47, !dbg !73
  store i32 %add42, i32* %score, align 4, !dbg !73
  br label %if.end43

if.end43:                                         ; preds = %if.else41, %if.then39
  %21 = load i32, i32* %x.addr, align 4, !dbg !74
  %and44 = and i32 %21, 16384, !dbg !76
  %tobool45 = icmp ne i32 %and44, 0, !dbg !76
  br i1 %tobool45, label %if.then46, label %if.else48, !dbg !77

if.then46:                                        ; preds = %if.end43
  %22 = load i32, i32* %score, align 4, !dbg !78
  %add47 = add nsw i32 %22, 53, !dbg !78
  store i32 %add47, i32* %score, align 4, !dbg !78
  br label %if.end50, !dbg !79

if.else48:                                        ; preds = %if.end43
  %23 = load i32, i32* %score, align 4, !dbg !80
  %add49 = add nsw i32 %23, 59, !dbg !80
  store i32 %add49, i32* %score, align 4, !dbg !80
  br label %if.end50

if.end50:                                         ; preds = %if.else48, %if.then46
  %24 = load i32, i32* %score, align 4, !dbg !81
  ret i32 %24, !dbg !82
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !83 {
entry:
  %retval = alloca i32, align 4
  %state = alloca i32, align 4
  %sum = alloca i64, align 8
  %i = alloca i64, align 8
  store i32 0, i32* %retval, align 4
  call void @llvm.dbg.declare(metadata i32* %state, metadata !86, metadata !DIExpression()), !dbg !87
  store i32 305419896, i32* %state, align 4, !dbg !87
  call void @llvm.dbg.declare(metadata i64* %sum, metadata !88, metadata !DIExpression()), !dbg !92
  store i64 0, i64* %sum, align 8, !dbg !92
  call void @llvm.dbg.declare(metadata i64* %i, metadata !93, metadata !DIExpression()), !dbg !96
  store i64 0, i64* %i, align 8, !dbg !96
  br label %for.cond, !dbg !97

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i64, i64* %i, align 8, !dbg !98
  %cmp = icmp slt i64 %0, 100000000, !dbg !100
  br i1 %cmp, label %for.body, label %for.end, !dbg !101

for.body:                                         ; preds = %for.cond
  %1 = load i32, i32* %state, align 4, !dbg !102
  %call = call i32 @next_value(i32 %1), !dbg !104
  store i32 %call, i32* %state, align 4, !dbg !105
  %2 = load i32, i32* %state, align 4, !dbg !106
  %call1 = call i32 @classify(i32 %2), !dbg !107
  %conv = zext i32 %call1 to i64, !dbg !108
  %3 = load i64, i64* %sum, align 8, !dbg !109
  %add = add i64 %3, %conv, !dbg !109
  store i64 %add, i64* %sum, align 8, !dbg !109
  br label %for.inc, !dbg !110

for.inc:                                          ; preds = %for.body
  %4 = load i64, i64* %i, align 8, !dbg !111
  %inc = add nsw i64 %4, 1, !dbg !111
  store i64 %inc, i64* %i, align 8, !dbg !111
  br label %for.cond, !dbg !112, !llvm.loop !113

for.end:                                          ; preds = %for.cond
  %5 = load i64, i64* %sum, align 8, !dbg !116
  %6 = load i32, i32* %state, align 4, !dbg !117
  %conv2 = zext i32 %6 to i64, !dbg !117
  %add3 = add i64 %5, %conv2, !dbg !118
  %call4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @.str, i64 0, i64 0), i64 %add3), !dbg !119
  %7 = load i32, i32* %retval, align 4, !dbg !120
  ret i32 %7, !dbg !120
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @next_value(i32 %x) #0 !dbg !121 {
entry:
  %x.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %x.addr, metadata !124, metadata !DIExpression()), !dbg !125
  %0 = load i32, i32* %x.addr, align 4, !dbg !126
  %shl = shl i32 %0, 13, !dbg !127
  %1 = load i32, i32* %x.addr, align 4, !dbg !128
  %xor = xor i32 %1, %shl, !dbg !128
  store i32 %xor, i32* %x.addr, align 4, !dbg !128
  %2 = load i32, i32* %x.addr, align 4, !dbg !129
  %shr = lshr i32 %2, 17, !dbg !130
  %3 = load i32, i32* %x.addr, align 4, !dbg !131
  %xor1 = xor i32 %3, %shr, !dbg !131
  store i32 %xor1, i32* %x.addr, align 4, !dbg !131
  %4 = load i32, i32* %x.addr, align 4, !dbg !132
  %shl2 = shl i32 %4, 5, !dbg !133
  %5 = load i32, i32* %x.addr, align 4, !dbg !134
  %xor3 = xor i32 %5, %shl2, !dbg !134
  store i32 %xor3, i32* %x.addr, align 4, !dbg !134
  %6 = load i32, i32* %x.addr, align 4, !dbg !135
  ret i32 %6, !dbg !136
}

declare dso_local i32 @printf(i8*, ...) #2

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
!22 = !DILocation(line: 13, column: 23, scope: !16)
!23 = !DILocalVariable(name: "score", scope: !16, file: !17, line: 14, type: !20)
!24 = !DILocation(line: 14, column: 9, scope: !16)
!25 = !DILocation(line: 16, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !16, file: !17, line: 16, column: 9)
!27 = !DILocation(line: 16, column: 11, scope: !26)
!28 = !DILocation(line: 16, column: 9, scope: !16)
!29 = !DILocation(line: 17, column: 15, scope: !26)
!30 = !DILocation(line: 17, column: 9, scope: !26)
!31 = !DILocation(line: 19, column: 15, scope: !26)
!32 = !DILocation(line: 21, column: 9, scope: !33)
!33 = distinct !DILexicalBlock(scope: !16, file: !17, line: 21, column: 9)
!34 = !DILocation(line: 21, column: 11, scope: !33)
!35 = !DILocation(line: 21, column: 9, scope: !16)
!36 = !DILocation(line: 22, column: 15, scope: !33)
!37 = !DILocation(line: 22, column: 9, scope: !33)
!38 = !DILocation(line: 24, column: 15, scope: !33)
!39 = !DILocation(line: 26, column: 9, scope: !40)
!40 = distinct !DILexicalBlock(scope: !16, file: !17, line: 26, column: 9)
!41 = !DILocation(line: 26, column: 11, scope: !40)
!42 = !DILocation(line: 26, column: 9, scope: !16)
!43 = !DILocation(line: 27, column: 15, scope: !40)
!44 = !DILocation(line: 27, column: 9, scope: !40)
!45 = !DILocation(line: 29, column: 15, scope: !40)
!46 = !DILocation(line: 31, column: 9, scope: !47)
!47 = distinct !DILexicalBlock(scope: !16, file: !17, line: 31, column: 9)
!48 = !DILocation(line: 31, column: 11, scope: !47)
!49 = !DILocation(line: 31, column: 9, scope: !16)
!50 = !DILocation(line: 32, column: 15, scope: !47)
!51 = !DILocation(line: 32, column: 9, scope: !47)
!52 = !DILocation(line: 34, column: 15, scope: !47)
!53 = !DILocation(line: 36, column: 9, scope: !54)
!54 = distinct !DILexicalBlock(scope: !16, file: !17, line: 36, column: 9)
!55 = !DILocation(line: 36, column: 11, scope: !54)
!56 = !DILocation(line: 36, column: 9, scope: !16)
!57 = !DILocation(line: 37, column: 15, scope: !54)
!58 = !DILocation(line: 37, column: 9, scope: !54)
!59 = !DILocation(line: 39, column: 15, scope: !54)
!60 = !DILocation(line: 41, column: 9, scope: !61)
!61 = distinct !DILexicalBlock(scope: !16, file: !17, line: 41, column: 9)
!62 = !DILocation(line: 41, column: 11, scope: !61)
!63 = !DILocation(line: 41, column: 9, scope: !16)
!64 = !DILocation(line: 42, column: 15, scope: !61)
!65 = !DILocation(line: 42, column: 9, scope: !61)
!66 = !DILocation(line: 44, column: 15, scope: !61)
!67 = !DILocation(line: 46, column: 9, scope: !68)
!68 = distinct !DILexicalBlock(scope: !16, file: !17, line: 46, column: 9)
!69 = !DILocation(line: 46, column: 11, scope: !68)
!70 = !DILocation(line: 46, column: 9, scope: !16)
!71 = !DILocation(line: 47, column: 15, scope: !68)
!72 = !DILocation(line: 47, column: 9, scope: !68)
!73 = !DILocation(line: 49, column: 15, scope: !68)
!74 = !DILocation(line: 51, column: 9, scope: !75)
!75 = distinct !DILexicalBlock(scope: !16, file: !17, line: 51, column: 9)
!76 = !DILocation(line: 51, column: 11, scope: !75)
!77 = !DILocation(line: 51, column: 9, scope: !16)
!78 = !DILocation(line: 52, column: 15, scope: !75)
!79 = !DILocation(line: 52, column: 9, scope: !75)
!80 = !DILocation(line: 54, column: 15, scope: !75)
!81 = !DILocation(line: 56, column: 12, scope: !16)
!82 = !DILocation(line: 56, column: 5, scope: !16)
!83 = distinct !DISubprogram(name: "main", scope: !17, file: !17, line: 59, type: !84, scopeLine: 59, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!84 = !DISubroutineType(types: !85)
!85 = !{!20}
!86 = !DILocalVariable(name: "state", scope: !83, file: !17, line: 60, type: !4)
!87 = !DILocation(line: 60, column: 14, scope: !83)
!88 = !DILocalVariable(name: "sum", scope: !83, file: !17, line: 61, type: !89)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !5, line: 27, baseType: !90)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !7, line: 45, baseType: !91)
!91 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!92 = !DILocation(line: 61, column: 14, scope: !83)
!93 = !DILocalVariable(name: "i", scope: !94, file: !17, line: 63, type: !95)
!94 = distinct !DILexicalBlock(scope: !83, file: !17, line: 63, column: 5)
!95 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!96 = !DILocation(line: 63, column: 15, scope: !94)
!97 = !DILocation(line: 63, column: 10, scope: !94)
!98 = !DILocation(line: 63, column: 22, scope: !99)
!99 = distinct !DILexicalBlock(scope: !94, file: !17, line: 63, column: 5)
!100 = !DILocation(line: 63, column: 24, scope: !99)
!101 = !DILocation(line: 63, column: 5, scope: !94)
!102 = !DILocation(line: 64, column: 28, scope: !103)
!103 = distinct !DILexicalBlock(scope: !99, file: !17, line: 63, column: 34)
!104 = !DILocation(line: 64, column: 17, scope: !103)
!105 = !DILocation(line: 64, column: 15, scope: !103)
!106 = !DILocation(line: 65, column: 35, scope: !103)
!107 = !DILocation(line: 65, column: 26, scope: !103)
!108 = !DILocation(line: 65, column: 16, scope: !103)
!109 = !DILocation(line: 65, column: 13, scope: !103)
!110 = !DILocation(line: 66, column: 5, scope: !103)
!111 = !DILocation(line: 63, column: 29, scope: !99)
!112 = !DILocation(line: 63, column: 5, scope: !99)
!113 = distinct !{!113, !101, !114, !115}
!114 = !DILocation(line: 66, column: 5, scope: !94)
!115 = !{!"llvm.loop.mustprogress"}
!116 = !DILocation(line: 68, column: 43, scope: !83)
!117 = !DILocation(line: 68, column: 49, scope: !83)
!118 = !DILocation(line: 68, column: 47, scope: !83)
!119 = !DILocation(line: 68, column: 5, scope: !83)
!120 = !DILocation(line: 69, column: 1, scope: !83)
!121 = distinct !DISubprogram(name: "next_value", scope: !17, file: !17, line: 6, type: !122, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !0, retainedNodes: !2)
!122 = !DISubroutineType(types: !123)
!123 = !{!4, !4}
!124 = !DILocalVariable(name: "x", arg: 1, scope: !121, file: !17, line: 6, type: !4)
!125 = !DILocation(line: 6, column: 37, scope: !121)
!126 = !DILocation(line: 7, column: 10, scope: !121)
!127 = !DILocation(line: 7, column: 12, scope: !121)
!128 = !DILocation(line: 7, column: 7, scope: !121)
!129 = !DILocation(line: 8, column: 10, scope: !121)
!130 = !DILocation(line: 8, column: 12, scope: !121)
!131 = !DILocation(line: 8, column: 7, scope: !121)
!132 = !DILocation(line: 9, column: 10, scope: !121)
!133 = !DILocation(line: 9, column: 12, scope: !121)
!134 = !DILocation(line: 9, column: 7, scope: !121)
!135 = !DILocation(line: 10, column: 12, scope: !121)
!136 = !DILocation(line: 10, column: 5, scope: !121)
