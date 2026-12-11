# LeetCode 2453. Destroy Sequential Targets
# int destroyTargets(int *nums, int numsSize, int space)
# 按 nums[i] % space 分组，取元素最多的组，返回该组中最小的元素。
# 余数范围可能很大，使用开放寻址哈希表统计。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = space, 返回值 eax

    .text
    .globl  destroyTargets
    .type   destroyTargets, @function
destroyTargets:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # nums
    movl    %esi, %r14d             # numsSize
    movl    %edx, %r15d             # space
    leaq    dt_keys(%rip), %r8
    leaq    dt_count(%rip), %r9
    leaq    dt_min(%rip), %r10
    movl    $262143, %r11d

    leaq    dt_keys(%rip), %rdi
    xorl    %eax, %eax
    movl    $262144, %ecx
    cld
    rep stosq
    leaq    dt_count(%rip), %rdi
    movl    $262144, %ecx
    rep stosl

    xorl    %r13d, %r13d            # 下标
.Ldt_build:
    cmpl    %r14d, %r13d
    jge     .Ldt_scan_setup

    movl    (%r12,%r13,4), %ebp     # 当前值
    movl    %ebp, %eax
    xorl    %edx, %edx
    movl    %r15d, %ecx
    divl    %ecx                    # edx = value % space

    incl    %edx                    # key = remainder + 1，0 表示空槽
    movq    %rdx, %rbx
    movq    %rbx, %rax
    movl    $0x9E3779B1, %ecx
    imulq   %rcx, %rax
    andq    %r11, %rax              # 哈希到表内
.Ldt_probe:
    movq    (%r8,%rax,8), %rcx
    testq   %rcx, %rcx
    jz      .Ldt_empty
    cmpq    %rbx, %rcx
    je      .Ldt_found
    incq    %rax
    andq    %r11, %rax
    jmp     .Ldt_probe

.Ldt_empty:
    movq    %rbx, (%r8,%rax,8)
    movl    $1, (%r9,%rax,4)
    movl    %ebp, (%r10,%rax,4)
    jmp     .Ldt_next
.Ldt_found:
    incl    (%r9,%rax,4)
    movl    (%r10,%rax,4), %ecx
    cmpl    %ecx, %ebp
    jge     .Ldt_next
    movl    %ebp, (%r10,%rax,4)
.Ldt_next:
    incl    %r13d
    jmp     .Ldt_build

.Ldt_scan_setup:
    xorl    %ebp, %ebp              # 最大组大小
    movl    $0x7fffffff, %r13d      # 最大组中的最小值
    xorl    %ecx, %ecx
.Ldt_scan:
    cmpl    $262144, %ecx
    jge     .Ldt_done
    movl    (%r9,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Ldt_scan_next
    cmpl    %ebp, %eax
    jl      .Ldt_scan_next
    jg      .Ldt_new_best
    movl    (%r10,%rcx,4), %edx
    cmpl    %r13d, %edx
    jge     .Ldt_scan_next
    movl    %edx, %r13d
    jmp     .Ldt_scan_next
.Ldt_new_best:
    movl    %eax, %ebp
    movl    (%r10,%rcx,4), %r13d
.Ldt_scan_next:
    incl    %ecx
    jmp     .Ldt_scan

.Ldt_done:
    movl    %r13d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   destroyTargets, .-destroyTargets

    .bss
    .align  8
dt_keys:
    .zero   2097152
dt_count:
    .zero   1048576
dt_min:
    .zero   1048576

    .section .note.GNU-stack,"",@progbits