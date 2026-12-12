# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3337. Total Characters in String After Transformations II
    # int lengthAfterTransformations(char *s, int t, int *nums, int numsSize)
    # 构造 26x26 转移矩阵 M，M[i][j] = 1 表示字母 i 会生成字母 j，
    # 用快速幂求 M^t，再乘初始字母计数向量并求和，全部对 1e9+7 取模。
    #
    # System V AMD64 ABI: rdi = s, esi = t, rdx = nums, ecx = numsSize
    .bss
    .balign 4
tm_a:
    .zero 676 * 4
tm_b:
    .zero 676 * 4
tm_c:
    .zero 676 * 4
    .text
    .globl lengthAfterTransformations
lengthAfterTransformations:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # s
    movl %esi, %r13d  # t
    movq %rdx, %r14  # nums
    # 清空三个 26x26 矩阵
    leaq tm_a(%rip), %rdi
    xorl %eax, %eax
    movl $676, %ecx
    rep stosl
    leaq tm_b(%rip), %rdi
    xorl %eax, %eax
    movl $676, %ecx
    rep stosl
    leaq tm_c(%rip), %rdi
    xorl %eax, %eax
    movl $676, %ecx
    rep stosl
    # 构造转移矩阵 tm_a
    xorl %ebx, %ebx  # i
.LlengthAfterTransformationsbuild_i:
    cmpl $26, %ebx
    jge .LlengthAfterTransformationsbuild_done
    movl (%r14,%rbx,4), %eax  # nums[i]
    xorl %ecx, %ecx  # k
.LlengthAfterTransformationsbuild_k:
    cmpl %eax, %ecx
    jge .LlengthAfterTransformationsbuild_next_i
    leal 1(%rbx), %edx
    addl %ecx, %edx  # j = i + 1 + k
    cmpl $26, %edx
    jl .LlengthAfterTransformationsno_wrap
    subl $26, %edx
.LlengthAfterTransformationsno_wrap:
    movl %ebx, %r8d
    imull $26, %r8d
    addl %edx, %r8d
    leaq tm_a(%rip), %r9
    movl $1, (%r9,%r8,4)
    incl %ecx
    jmp .LlengthAfterTransformationsbuild_k
.LlengthAfterTransformationsbuild_next_i:
    incl %ebx
    jmp .LlengthAfterTransformationsbuild_i
.LlengthAfterTransformationsbuild_done:
    # 单位矩阵 tm_b
    xorl %ecx, %ecx
.LlengthAfterTransformationsident:
    cmpl $26, %ecx
    jge .LlengthAfterTransformationsident_done
    movl %ecx, %eax
    imull $26, %eax
    addl %ecx, %eax
    leaq tm_b(%rip), %r9
    movl $1, (%r9,%rax,4)
    incl %ecx
    jmp .LlengthAfterTransformationsident
.LlengthAfterTransformationsident_done:
    # 矩阵快速幂
.LlengthAfterTransformationspow:
    testl %r13d, %r13d
    jle .LlengthAfterTransformationspow_done
    testl $1, %r13d
    jz .LlengthAfterTransformationssquare
    leaq tm_c(%rip), %rdi
    leaq tm_b(%rip), %rsi
    leaq tm_a(%rip), %rdx
    call mat_mul
    leaq tm_c(%rip), %rsi
    leaq tm_b(%rip), %rdi
    movl $676, %ecx
    rep movsl
.LlengthAfterTransformationssquare:
    leaq tm_c(%rip), %rdi
    leaq tm_a(%rip), %rsi
    leaq tm_a(%rip), %rdx
    call mat_mul
    leaq tm_c(%rip), %rsi
    leaq tm_a(%rip), %rdi
    movl $676, %ecx
    rep movsl
    shrl $1, %r13d
    jmp .LlengthAfterTransformationspow
.LlengthAfterTransformationspow_done:
    # 对字符串中每个字符，累加 M^t 对应行的所有元素
    xorl %r15d, %r15d
    movq %r12, %rbx
.LlengthAfterTransformationschar_loop:
    movzbl (%rbx), %eax
    testb %al, %al
    jz .LlengthAfterTransformationschar_done
    subl $97, %eax
    imull $26, %eax
    movl %eax, %r8d
    xorl %ecx, %ecx
    leaq tm_b(%rip), %r9
.LlengthAfterTransformationscol_loop:
    cmpl $26, %ecx
    jge .LlengthAfterTransformationscol_done
    movl %r8d, %eax
    addl %ecx, %eax
    movl (%r9,%rax,4), %edx
    addq %rdx, %r15
    incl %ecx
    jmp .LlengthAfterTransformationscol_loop
.LlengthAfterTransformationscol_done:
    incq %rbx
    jmp .LlengthAfterTransformationschar_loop
.LlengthAfterTransformationschar_done:
    movq %r15, %rax
    xorl %edx, %edx
    movq $1000000007, %rcx
    divq %rcx
    movl %edx, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # void mat_mul(int *dst, int *x, int *y)
    # dst = (x * y) mod 1e9+7，固定 26x26
    # rdi = dst, rsi = x, rdx = y
mat_mul:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # dst
    movq %rsi, %r13  # x
    movq %rdx, %r14  # y
    xorl %r15d, %r15d  # i
.Lmat_mulmi:
    cmpl $26, %r15d
    jge .Lmat_mulmdone
    xorl %ebx, %ebx  # j
.Lmat_mulmj:
    cmpl $26, %ebx
    jge .Lmat_mulmj_next
    xorl %r8d, %r8d  # sum
    xorl %r9d, %r9d  # k
.Lmat_mulmk:
    cmpl $26, %r9d
    jge .Lmat_mulmk_done
    movl %r15d, %eax
    imull $26, %eax
    addl %r9d, %eax
    movl (%r13,%rax,4), %eax  # x[i][k]
    movl %r9d, %ecx
    imull $26, %ecx
    addl %ebx, %ecx
    movl (%r14,%rcx,4), %ecx  # y[k][j]
    imulq %rcx, %rax
    xorl %edx, %edx
    movq $1000000007, %r10
    divq %r10
    addq %rdx, %r8
    incl %r9d
    jmp .Lmat_mulmk
.Lmat_mulmk_done:
    movq %r8, %rax
    xorl %edx, %edx
    movq $1000000007, %r10
    divq %r10
    movl %r15d, %eax
    imull $26, %eax
    addl %ebx, %eax
    movl %edx, (%r12,%rax,4)
    incl %ebx
    jmp .Lmat_mulmj
.Lmat_mulmj_next:
    incl %r15d
    jmp .Lmat_mulmi
.Lmat_mulmdone:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

