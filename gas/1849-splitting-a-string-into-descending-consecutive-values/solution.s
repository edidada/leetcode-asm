# LeetCode 1849. Splitting a String Into Descending Consecutive Values
# bool splitString(char *s)
# 回溯枚举第一个数的结束位置，之后每一段都必须等于前一段的值减 1。
# 使用 64 位无符号整数解析，超出范围或值不再变小时剪枝。
#
# System V AMD64 ABI: rdi = s, 返回值 al

    .text
    .globl  splitString
    .type   splitString, @function
splitString:
    xorl    %ecx, %ecx
.Lss_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Lss_have
    incl    %ecx
    jmp     .Lss_len
.Lss_have:
    movl    %ecx, %r8d              # 字符串长度
    xorl    %esi, %esi              # start = 0
    movq    $-1, %rdx               # prev 哨兵（无符号最大值）
    xorl    %ecx, %ecx              # depth = 0
    jmp     .Ldfs

# int dfs(char *s, int start, unsigned long prev, int depth, int len)
.Ldfs:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12              # s
    movl    %esi, %r13d             # start
    movq    %rdx, %r14              # prev
    movl    %ecx, %r15d             # depth
    movl    %r8d, %ebx              # len

    movl    %r13d, %r9d             # 当前段结束下标
    xorl    %r10d, %r10d            # 当前段数值
    cmpl    %ebx, %r9d
    jge     .Ldfs_false

.Ldfs_val_loop:
    cmpl    %ebx, %r9d
    jge     .Ldfs_false
    movzbl  (%r12,%r9), %eax
    subl    $48, %eax
    movabsq $0x1999999999999998, %rcx
    cmpq    %rcx, %r10
    ja      .Ldfs_false             # 溢出，继续延长只会更大
    imulq   $10, %r10, %r10
    addq    %rax, %r10

    # 第一段无约束；后续每一段必须恰好等于 prev - 1
    testl   %r15d, %r15d
    jz      .Ldfs_constraint_ok
    movq    %r14, %rcx
    decq    %rcx                    # prev - 1
    cmpq    %rcx, %r10
    jb      .Ldfs_try_longer        # 还太小，继续延长
    ja      .Ldfs_false             # 已超过，延长只会更大
.Ldfs_constraint_ok:
    leal    1(%r9), %eax
    cmpl    %ebx, %eax
    jne     .Ldfs_recurse
    testl   %r15d, %r15d
    jz      .Ldfs_false             # 至少要拆成两段
    movl    $1, %eax
    jmp     .Ldfs_ret

.Ldfs_try_longer:
    incl    %r9d
    jmp     .Ldfs_val_loop
.Ldfs_recurse:
    pushq   %r9
    pushq   %r10
    movq    %r12, %rdi
    leal    1(%r9), %esi
    movq    %r10, %rdx
    leal    1(%r15), %ecx
    movl    %ebx, %r8d
    call    .Ldfs
    popq    %r10
    popq    %r9
    testl   %eax, %eax
    jnz     .Ldfs_true
    incl    %r9d
    jmp     .Ldfs_val_loop

.Ldfs_false:
    xorl    %eax, %eax
    jmp     .Ldfs_ret
.Ldfs_true:
    movl    $1, %eax
.Ldfs_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   splitString, .-splitString

    .section .note.GNU-stack,"",@progbits