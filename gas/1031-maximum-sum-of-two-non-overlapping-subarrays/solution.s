# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1031. Maximum Sum of Two Non-Overlapping Subarrays
    # int maxSumTwoNoOverlap(int* nums, int numsSize, int firstLen, int secondLen)
    #
    # 前缀和 + 左右最大窗口。分别考虑「firstLen 在左、secondLen 在右」和反过来：
    # pre[i] 是前缀 [0..i] 内长 L 窗口的最大和，suf[i] 是后缀 [i..n) 内同理。
    .bss
    .balign 4
ms_P:
    .zero 1024 * 4
ms_preL:
    .zero 1024 * 4
ms_sufL:
    .zero 1024 * 4
ms_preM:
    .zero 1024 * 4
ms_sufM:
    .zero 1024 * 4
    .text
    # build_pre(esi=n, edx=len, rcx=out)
build_pre:
    pushq %rbx
    pushq %r14
    leaq ms_P(%rip), %r14
    xorl %r8d, %r8d
    movl $-2000000000, %ebx
.LmaxSumTwoNoOverlapl:
    cmpl %edx, %r8d
    jl .LmaxSumTwoNoOverlapst
    movslq %r8d, %r9
    movl (%r14,%r9,4), %eax
    movl %r8d, %r10d
    subl %edx, %r10d
    movslq %r10d, %r10
    movl (%r14,%r10,4), %r11d
    subl %r11d, %eax
    cmpl %ebx, %eax
    jle .LmaxSumTwoNoOverlapn1
    movl %eax, %ebx
.LmaxSumTwoNoOverlapn1:
.LmaxSumTwoNoOverlapst:
    movl %ebx, (%rcx,%r8,4)
    incl %r8d
    cmpl %esi, %r8d
    jle .LmaxSumTwoNoOverlapl
    popq %r14
    popq %rbx
    ret
    # build_suf(esi=n, edx=len, rcx=out)
build_suf:
    pushq %rbx
    pushq %r14
    leaq ms_P(%rip), %r14
    movl %esi, %r8d
    movl $-2000000000, %ebx
.LmaxSumTwoNoOverlapl:
    testl %r8d, %r8d
    js .LmaxSumTwoNoOverlapd
    movl %esi, %eax
    subl %edx, %eax
    cmpl %eax, %r8d
    jg .LmaxSumTwoNoOverlapst
    movslq %r8d, %r9
    movl (%r14,%r9,4), %eax
    movl %r8d, %r10d
    addl %edx, %r10d
    movslq %r10d, %r10
    movl (%r14,%r10,4), %r11d
    subl %eax, %r11d
    cmpl %ebx, %r11d
    jle .LmaxSumTwoNoOverlapn1
    movl %r11d, %ebx
.LmaxSumTwoNoOverlapn1:
.LmaxSumTwoNoOverlapst:
    movl %ebx, (%rcx,%r9,4)
    decl %r8d
    jmp .LmaxSumTwoNoOverlapl
.LmaxSumTwoNoOverlapd:
    popq %r14
    popq %rbx
    ret
    .globl maxSumTwoNoOverlap
maxSumTwoNoOverlap:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    movl %ecx, %r14d
    leaq ms_P(%rip), %r15
    movl $0, (%r15)
    movl $1, %ecx
.LmaxSumTwoNoOverlapp:
    cmpl %r12d, %ecx
    jg .LmaxSumTwoNoOverlappd
    movslq %ecx, %rax
    movl -4(%rbx,%rax,4), %edx
    movl -4(%r15,%rax,4), %r8d
    addl %r8d, %edx
    movl %edx, (%r15,%rax,4)
    incl %ecx
    jmp .LmaxSumTwoNoOverlapp
.LmaxSumTwoNoOverlappd:
    movl %r12d, %esi
    movl %r13d, %edx
    leaq ms_preL(%rip), %rcx
    call build_pre
    movl %r12d, %esi
    movl %r13d, %edx
    leaq ms_sufL(%rip), %rcx
    call build_suf
    movl %r12d, %esi
    movl %r14d, %edx
    leaq ms_preM(%rip), %rcx
    call build_pre
    movl %r12d, %esi
    movl %r14d, %edx
    leaq ms_sufM(%rip), %rcx
    call build_suf
    movl $-2000000000, %ebp
    xorl %r8d, %r8d
    leaq ms_preL(%rip), %r10
    leaq ms_sufM(%rip), %r11
.LmaxSumTwoNoOverlapm1:
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %r8d
    jg .LmaxSumTwoNoOverlapm1d
    movslq %r8d, %rax
    movl (%r10,%rax,4), %ecx
    movl (%r11,%rax,4), %edx
    addl %edx, %ecx
    cmpl %ebp, %ecx
    jle .LmaxSumTwoNoOverlapm1n
    movl %ecx, %ebp
.LmaxSumTwoNoOverlapm1n:
    incl %r8d
    jmp .LmaxSumTwoNoOverlapm1
.LmaxSumTwoNoOverlapm1d:
    xorl %r8d, %r8d
    leaq ms_preM(%rip), %r10
    leaq ms_sufL(%rip), %r11
.LmaxSumTwoNoOverlapm2:
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %r8d
    jg .LmaxSumTwoNoOverlapm2d
    movslq %r8d, %rax
    movl (%r10,%rax,4), %ecx
    movl (%r11,%rax,4), %edx
    addl %edx, %ecx
    cmpl %ebp, %ecx
    jle .LmaxSumTwoNoOverlapm2n
    movl %ecx, %ebp
.LmaxSumTwoNoOverlapm2n:
    incl %r8d
    jmp .LmaxSumTwoNoOverlapm2
.LmaxSumTwoNoOverlapm2d:
    movl %ebp, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

