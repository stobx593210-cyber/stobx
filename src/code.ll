; ModuleID = 'StobxModule'
source_filename = "StobxModule"

@intFormat = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1
@uintFormat = private unnamed_addr constant [4 x i8] c"%u\0A\00", align 1
@i64Format = private unnamed_addr constant [6 x i8] c"%lld\0A\00", align 1
@u64Format = private unnamed_addr constant [6 x i8] c"%llu\0A\00", align 1
@floatFormat = private unnamed_addr constant [4 x i8] c"%f\0A\00", align 1
@ptrFormat = private unnamed_addr constant [4 x i8] c"%p\0A\00", align 1
@stringFormat = private unnamed_addr constant [4 x i8] c"%s\0A\00", align 1
@nullString = private unnamed_addr constant [7 x i8] c"(null)\00", align 1
@trueString = private unnamed_addr constant [5 x i8] c"true\00", align 1
@falseString = private unnamed_addr constant [6 x i8] c"false\00", align 1
@0 = private unnamed_addr constant [12 x i8] c"First floor\00", align 1
@1 = private unnamed_addr constant [13 x i8] c"Second floor\00", align 1
@2 = private unnamed_addr constant [12 x i8] c"Third floor\00", align 1
@3 = private unnamed_addr constant [14 x i8] c"Unknown floor\00", align 1
@4 = private unnamed_addr constant [17 x i8] c"State one passed\00", align 1
@5 = private unnamed_addr constant [17 x i8] c"State two passed\00", align 1
@6 = private unnamed_addr constant [19 x i8] c"State three passed\00", align 1
@7 = private unnamed_addr constant [21 x i8] c"Default state passed\00", align 1
@8 = private unnamed_addr constant [11 x i8] c"One passed\00", align 1
@9 = private unnamed_addr constant [11 x i8] c"Two passed\00", align 1
@10 = private unnamed_addr constant [15 x i8] c"Default passed\00", align 1

define i32 @main() {
entry:
  %vl = alloca i32, align 4
  store i32 1, ptr %vl, align 4
  %vl1 = load i32, ptr %vl, align 4
  %pat.icmp = icmp eq i32 %vl1, 1
  br i1 %pat.icmp, label %match.arm.0, label %match.next.0

match.done:                                       ; preds = %str.after12, %str.after9, %str.after5, %str.after
  %st = alloca i32, align 4
  store i32 2, ptr %st, align 4
  %st13 = load i32, ptr %st, align 4
  %pat.icmp17 = icmp eq i32 %st13, 1
  br i1 %pat.icmp17, label %match.arm.015, label %match.next.016

match.arm.0:                                      ; preds = %entry
  br i1 false, label %str.null, label %str.nonnull

match.next.0:                                     ; preds = %entry
  %pat.icmp2 = icmp eq i32 %vl1, 2
  br i1 %pat.icmp2, label %match.arm.1, label %match.next.1

str.null:                                         ; preds = %match.arm.0
  %0 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @nullString)
  br label %str.after

str.nonnull:                                      ; preds = %match.arm.0
  %1 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @0)
  br label %str.after

str.after:                                        ; preds = %str.nonnull, %str.null
  br label %match.done

match.arm.1:                                      ; preds = %match.next.0
  br i1 false, label %str.null3, label %str.nonnull4

match.next.1:                                     ; preds = %match.next.0
  %pat.icmp6 = icmp eq i32 %vl1, 3
  br i1 %pat.icmp6, label %match.arm.2, label %match.next.2

str.null3:                                        ; preds = %match.arm.1
  %2 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @nullString)
  br label %str.after5

str.nonnull4:                                     ; preds = %match.arm.1
  %3 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @1)
  br label %str.after5

str.after5:                                       ; preds = %str.nonnull4, %str.null3
  br label %match.done

match.arm.2:                                      ; preds = %match.next.1
  br i1 false, label %str.null7, label %str.nonnull8

match.next.2:                                     ; preds = %match.next.1
  br label %match.arm.3

str.null7:                                        ; preds = %match.arm.2
  %4 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @nullString)
  br label %str.after9

str.nonnull8:                                     ; preds = %match.arm.2
  %5 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @2)
  br label %str.after9

str.after9:                                       ; preds = %str.nonnull8, %str.null7
  br label %match.done

match.arm.3:                                      ; preds = %match.next.2
  br i1 false, label %str.null10, label %str.nonnull11

str.null10:                                       ; preds = %match.arm.3
  %6 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @nullString)
  br label %str.after12

str.nonnull11:                                    ; preds = %match.arm.3
  %7 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @3)
  br label %str.after12

str.after12:                                      ; preds = %str.nonnull11, %str.null10
  br label %match.done

match.done14:                                     ; preds = %str.after36, %str.after32, %str.after26, %str.after20
  %nm = alloca i32, align 4
  store i32 9, ptr %nm, align 4
  %nm37 = load i32, ptr %nm, align 4
  %pat.icmp41 = icmp eq i32 %nm37, 1
  br i1 %pat.icmp41, label %match.arm.039, label %match.next.040

match.arm.015:                                    ; preds = %match.done
  br i1 false, label %str.null18, label %str.nonnull19

match.next.016:                                   ; preds = %match.done
  %pat.icmp23 = icmp eq i32 %st13, 2
  br i1 %pat.icmp23, label %match.arm.121, label %match.next.122

str.null18:                                       ; preds = %match.arm.015
  %8 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @nullString)
  br label %str.after20

str.nonnull19:                                    ; preds = %match.arm.015
  %9 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @4)
  br label %str.after20

str.after20:                                      ; preds = %str.nonnull19, %str.null18
  br label %match.done14

match.arm.121:                                    ; preds = %match.next.016
  br i1 false, label %str.null24, label %str.nonnull25

match.next.122:                                   ; preds = %match.next.016
  %pat.icmp29 = icmp eq i32 %st13, 3
  br i1 %pat.icmp29, label %match.arm.227, label %match.next.228

str.null24:                                       ; preds = %match.arm.121
  %10 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @nullString)
  br label %str.after26

str.nonnull25:                                    ; preds = %match.arm.121
  %11 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @5)
  br label %str.after26

str.after26:                                      ; preds = %str.nonnull25, %str.null24
  br label %match.done14

match.arm.227:                                    ; preds = %match.next.122
  br i1 false, label %str.null30, label %str.nonnull31

match.next.228:                                   ; preds = %match.next.122
  br label %match.arm.333

str.null30:                                       ; preds = %match.arm.227
  %12 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @nullString)
  br label %str.after32

str.nonnull31:                                    ; preds = %match.arm.227
  %13 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @6)
  br label %str.after32

str.after32:                                      ; preds = %str.nonnull31, %str.null30
  br label %match.done14

match.arm.333:                                    ; preds = %match.next.228
  br i1 false, label %str.null34, label %str.nonnull35

str.null34:                                       ; preds = %match.arm.333
  %14 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @nullString)
  br label %str.after36

str.nonnull35:                                    ; preds = %match.arm.333
  %15 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @7)
  br label %str.after36

str.after36:                                      ; preds = %str.nonnull35, %str.null34
  br label %match.done14

match.done38:                                     ; preds = %str.after54, %str.after50, %str.after44
  ret i32 0

match.arm.039:                                    ; preds = %match.done14
  br i1 false, label %str.null42, label %str.nonnull43

match.next.040:                                   ; preds = %match.done14
  %pat.icmp47 = icmp eq i32 %nm37, 2
  br i1 %pat.icmp47, label %match.arm.145, label %match.next.146

str.null42:                                       ; preds = %match.arm.039
  %16 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @nullString)
  br label %str.after44

str.nonnull43:                                    ; preds = %match.arm.039
  %17 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @8)
  br label %str.after44

str.after44:                                      ; preds = %str.nonnull43, %str.null42
  br label %match.done38

match.arm.145:                                    ; preds = %match.next.040
  br i1 false, label %str.null48, label %str.nonnull49

match.next.146:                                   ; preds = %match.next.040
  br label %match.arm.251

str.null48:                                       ; preds = %match.arm.145
  %18 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @nullString)
  br label %str.after50

str.nonnull49:                                    ; preds = %match.arm.145
  %19 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @9)
  br label %str.after50

str.after50:                                      ; preds = %str.nonnull49, %str.null48
  br label %match.done38

match.arm.251:                                    ; preds = %match.next.146
  br i1 false, label %str.null52, label %str.nonnull53

str.null52:                                       ; preds = %match.arm.251
  %20 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @nullString)
  br label %str.after54

str.nonnull53:                                    ; preds = %match.arm.251
  %21 = call i32 (ptr, ...) @printf(ptr @stringFormat, ptr @10)
  br label %str.after54

str.after54:                                      ; preds = %str.nonnull53, %str.null52
  br label %match.done38

after.return:                                     ; No predecessors!
  unreachable
}

declare i32 @printf(ptr, ...)
