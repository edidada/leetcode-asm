# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3335. Total Characters in String After Transformations I
    # int lengthAfterTransformations(char *s, int t)
    # 统计 26 个字母的出现次数，每次变换时 z 同时产生 a 和 b，
    # 其余字母整体后移一位。所有计数对 1e9+7 取模。
    #
    # System V AMD64 ABI: rdi = s, esi = t, 返回值 eax
    .bss
    .balign 4
tc_cnt:
    .zero 26 * 4
    .text
    .globl lengthAfterTransformations
lengthAfterTransformations:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdi, %r12  # s
    movl %esi, %r13d  # t
    leaq tc_cnt(%rip), %rbx
    # 清空计数数组
    xorl %ecx, %ecx
.LlengthAfterTransformationszero:
    movl $0, (%rbx,%rcx,4)
    incl %ecx
    cmpl $26, %ecx
    jl .LlengthAfterTransformationszero
    # 统计字符
.LlengthAfterTransformationscount:
    movzbl (%r12), %eax
    testb %al, %al
    jz .LlengthAfterTransformationscount_done
    subl $97, %eax
    incl (%rbx,%rax,4)
    incq %r12
    jmp .LlengthAfterTransformationscount
.LlengthAfterTransformationscount_done:
    movl $1000000007, %r8d
.LlengthAfterTransformationstransform:
    testl %r13d, %r13d
    jle .LlengthAfterTransformationssum
    movl 100(%rbx), %r9d  # z 的数量
    movl $25, %ecx
.LlengthAfterTransformationsshift:
    cmpl $2, %ecx
    jl .LlengthAfterTransformationsshift_done
    movl -4(%rbx,%rcx,4), %eax
    movl %eax, (%rbx,%rcx,4)
    decl %ecx
    jmp .LlengthAfterTransformationsshift
.LlengthAfterTransformationsshift_done:
    movl (%rbx), %eax  # 原来的 a
    addl %r9d, %eax  # 加上 z 生成的一个 a
    cmpl %r8d, %eax
    jl .LlengthAfterTransformationsno_mod
    subl %r8d, %eax
.LlengthAfterTransformationsno_mod:
    movl %eax, 4(%rbx)  # b = a + z
    movl %r9d, (%rbx)  # a = z
    decl %r13d
    jmp .LlengthAfterTransformationstransform
.LlengthAfterTransformationssum:
    xorl %r10d, %r10d  # 64 位累加
    xorl %ecx, %ecx
.LlengthAfterTransformationssum_loop:
    cmpl $26, %ecx
    jge .LlengthAfterTransformationssum_done
    movl (%rbx,%rcx,4), %eax
    addq %rax, %r10
    incl %ecx
    jmp .LlengthAfterTransformationssum_loop
.LlengthAfterTransformationssum_done:
    movq %r10, %rax
    xorl %edx, %edx
    movq $1000000007, %rcx
    divq %rcx
    movl %edx, %eax
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

