# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1292. Maximum Side Length of a Square with Sum <= Threshold
    # int maxSideLength(int** mat, int matSize, int* matColSize, int threshold)
    #
    # 二维前缀和 + 对边长二分。元素非负 => 边长越小和越小，可行域单调。
    .bss
    .balign 16
pre92:
    .zero 90601 * 4
    .text
    .globl maxSideLength
maxSideLength:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d  # rows
    movl (%rdx), %r13d  # cols
    movl %ecx, %r14d  # threshold
    leaq pre92(%rip), %r15
    leal 1(%r13d), %eax
    movl %eax, (%rsp)  # stride
    # ---- 二维前缀和 ----
    xorl %ecx, %ecx
.LmaxSideLengthfi:
    cmpl %r12d, %ecx
    jge .LmaxSideLengthfb
    movq (%rbx,%rcx,8), %rax
    xorl %edx, %edx
.LmaxSideLengthfj:
    cmpl %r13d, %edx
    jge .LmaxSideLengthfin
    movl %ecx, %r8d
    imull (%rsp), %r8d
    addl %edx, %r8d  # base0 = i*stride + j
    movl (%rax,%rdx,4), %r9d
    addl 4(%r15,%r8,4), %r9d
    movl %r8d, %r10d
    addl (%rsp), %r10d
    addl (%r15,%r10,4), %r9d
    subl (%r15,%r8,4), %r9d
    movl %r9d, 4(%r15,%r10,4)
    incl %edx
    jmp .LmaxSideLengthfj
.LmaxSideLengthfin:
    incl %ecx
    jmp .LmaxSideLengthfi
.LmaxSideLengthfb:
    movl %r12d, %eax
    cmpl %eax, %r13d
    jge .LmaxSideLengthhok
    movl %r13d, %eax
.LmaxSideLengthhok:
    movl %eax, 16(%rsp)  # hi
    movl $1, 8(%rsp)  # lo
    xorl %r11d, %r11d  # ans
.LmaxSideLengthbs:
    movl 8(%rsp), %eax
    cmpl 16(%rsp), %eax
    jg .LmaxSideLengthbd
    addl 16(%rsp), %eax
    shrl $1, %eax
    movl %eax, %r10d  # mid
    movl %r10d, %ecx  # i = mid
.LmaxSideLengthci:
    cmpl %r12d, %ecx
    jg .LmaxSideLengthno
    movl %r10d, %edx  # j = mid
.LmaxSideLengthcj:
    cmpl %r13d, %edx
    jg .LmaxSideLengthcin
    movl %ecx, %eax
    imull (%rsp), %eax
    addl %edx, %eax  # idxA
    movl (%r15,%rax,4), %esi
    movl %ecx, %edi
    subl %r10d, %edi
    imull (%rsp), %edi
    addl %edx, %edi  # idxB
    subl (%r15,%rdi,4), %esi
    movl %eax, %r8d
    subl %r10d, %r8d  # idxC = idxA - s
    subl (%r15,%r8,4), %esi
    movl %edi, %r8d
    subl %r10d, %r8d  # idxD
    addl (%r15,%r8,4), %esi
    cmpl %r14d, %esi
    jle .LmaxSideLengthyes
    incl %edx
    jmp .LmaxSideLengthcj
.LmaxSideLengthcin:
    incl %ecx
    jmp .LmaxSideLengthci
.LmaxSideLengthyes:
    movl %r10d, %r11d
    leal 1(%r10d), %eax
    movl %eax, 8(%rsp)
    jmp .LmaxSideLengthbs
.LmaxSideLengthno:
    leal -1(%r10d), %eax
    movl %eax, 16(%rsp)
    jmp .LmaxSideLengthbs
.LmaxSideLengthbd:
    movl %r11d, %eax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

