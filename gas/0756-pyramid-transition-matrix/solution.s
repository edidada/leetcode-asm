# LeetCode 756. Pyramid Transition Matrix
# int pyramidTransition(char *bottom, char **allowed, int allowedSize)
#
# 把 26x26 的字母对映射成一个 32 位掩码（bit c 表示允许 (a,b)->c）。
# 行与行之间 DFS：从下一行位置 0 开始，枚举所有合法顶块，铺满后递归处理再上一层。
#
# System V AMD64 ABI: rdi = bottom, rsi = allowed, edx = allowedSize

    .text
    .globl  pyramidTransition
    .type   pyramidTransition, @function
pyramidTransition:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13

    movq    %rdi, %r12              # bottom
    movq    %rsi, %r13              # allowed
    movl    %edx, %ebp              # allowedSize

    leaq    g_map(%rip), %rdi
    xorl    %eax, %eax
    movl    $676, %ecx
    cld
    rep stosl

    xorl    %ebx, %ebx
.Lpy_build:
    cmpl    %ebp, %ebx
    jge     .Lpy_copy
    movslq  %ebx, %rax
    movq    (%r13,%rax,8), %rsi
    movzbl  (%rsi), %eax
    subl    $65, %eax               # 'A'
    imull   $26, %eax
    movzbl  1(%rsi), %ecx
    subl    $65, %ecx
    addl    %ecx, %eax
    movzbl  2(%rsi), %edx
    subl    $65, %edx
    movl    %edx, %ecx
    movl    $1, %edx
    shll    %cl, %edx
    leaq    g_map(%rip), %rsi
    movslq  %eax, %rax
    orl     %edx, (%rsi,%rax,4)
    incl    %ebx
    jmp     .Lpy_build

.Lpy_copy:
    leaq    g_rows(%rip), %rsi
    xorl    %ecx, %ecx
.Lpy_clen:
    movb    (%r12,%rcx), %al
    testb   %al, %al
    jz      .Lpy_len_done
    subb    $65, %al                # 'A'
    movb    %al, (%rsi,%rcx)
    incl    %ecx
    jmp     .Lpy_clen
.Lpy_len_done:
    xorl    %edi, %edi              # depth 0
    movl    %ecx, %esi              # len
    call    .Lpy_can

    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   pyramidTransition, .-pyramidTransition

# can(depth=edi, len=esi) -> eax
.Lpy_can:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movl    %edi, %r12d
    movl    %esi, %r13d
    cmpl    $1, %r13d
    jle     .Lpy_ctrue
    movl    %r12d, %edi
    movl    %r13d, %esi
    xorl    %edx, %edx
    call    .Lpy_gen
    jmp     .Lpy_cout
.Lpy_ctrue:
    movl    $1, %eax
.Lpy_cout:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# gen(depth=edi, len=esi, pos=edx) -> eax
.Lpy_gen:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movl    %edi, %r12d
    movl    %esi, %r13d
    movl    %edx, %r14d

    leaq    g_rows(%rip), %rbx
    movl    %r12d, %eax
    imull   $12, %eax
    addq    %rax, %rbx
    movslq  %r14d, %rax
    movzbl  (%rbx,%rax), %ecx
    imull   $26, %ecx
    movzbl  1(%rbx,%rax), %edx
    addl    %edx, %ecx
    leaq    g_map(%rip), %rdx
    movslq  %ecx, %rcx
    movl    (%rdx,%rcx,4), %r15d

    xorl    %ebp, %ebp
.Lpy_gloop:
    cmpl    $26, %ebp
    jge     .Lpy_gfalse
    movl    %ebp, %ecx
    movl    $1, %eax
    shll    %cl, %eax
    testl   %r15d, %eax
    jz      .Lpy_gnext
    movl    %r12d, %eax
    incl    %eax
    imull   $12, %eax
    leaq    g_rows(%rip), %rdx
    addq    %rax, %rdx
    movslq  %r14d, %rax
    movb    %bpl, (%rdx,%rax)
    movl    %r13d, %eax
    subl    $2, %eax
    cmpl    %eax, %r14d
    jne     .Lpy_grec
    leal    1(%r12), %edi
    leal    -1(%r13), %esi
    call    .Lpy_can
    testl   %eax, %eax
    jnz     .Lpy_gtrue
    jmp     .Lpy_gnext
.Lpy_grec:
    movl    %r12d, %edi
    movl    %r13d, %esi
    leal    1(%r14), %edx
    call    .Lpy_gen
    testl   %eax, %eax
    jnz     .Lpy_gtrue
.Lpy_gnext:
    incl    %ebp
    jmp     .Lpy_gloop
.Lpy_gtrue:
    movl    $1, %eax
    jmp     .Lpy_gout
.Lpy_gfalse:
    xorl    %eax, %eax
.Lpy_gout:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  4
g_map:
    .zero   2704
g_rows:
    .zero   144

    .section .note.GNU-stack,"",@progbits
