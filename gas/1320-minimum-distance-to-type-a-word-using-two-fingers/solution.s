# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1320. Minimum Distance to Type a Word Using Two Fingers
    # int minimumDistance(char* word)
    #
    # dp[c]：打完当前字符后，一只手指停在当前字符上，另一只手指停在 c（26 表示还没用过）。
    # 每次转移有两种选择：用同一只手指继续、或换另一只手指去按。
    .section .rodata
rowt:
    .long 0,0,0,0,0,0,1,1,1,1,1,1,2,2,2,2,2,2,3,3,3,3,3,3,4,4,0
colt:
    .long 0,1,2,3,4,5,0,1,2,3,4,5,0,1,2,3,4,5,0,1,2,3,4,5,0,1,0
    .bss
    .balign 16
dA20:
    .zero 27 * 4
dB20:
    .zero 27 * 4
    .equ INF, 100000000
    # eax = a, edx = b  =>  esi = 距离（有 26 时为 0）
    .text
    .globl minimumDistance
minimumDistance:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    xorl %r12d, %r12d
.LminimumDistancelen:
    cmpb $0, (%rbx,%r12,1)
    je .LminimumDistancego
    incl %r12d
    jmp .LminimumDistancelen
.LminimumDistancego:
    cmpl $1, %r12d
    jg .LminimumDistanceinit
    xorl %eax, %eax
    jmp .LminimumDistanceret
.LminimumDistanceinit:
    leaq dA20(%rip), %rdi
    movl $27, %ecx
    movl $100000000, %eax
    rep stosl
    movl $0, dA20+104(%rip)
    movl $1, %r13d
.LminimumDistanceloop:
    cmpl %r12d, %r13d
    jge .LminimumDistancefin
    movzbl -1(%rbx,%r13,1), %r14d
    subl $65, %r14d
    movzbl (%rbx,%r13,1), %r15d
    subl $65, %r15d
    leaq dB20(%rip), %rdi
    movl $27, %ecx
    movl $100000000, %eax
    rep stosl
    movl %r14d, %eax
    movl %r15d, %edx
    cmpl $26, %eax
    je .LminimumDistancemacro_DIST_1z
    cmpl $26, %edx
    je .LminimumDistancemacro_DIST_1z
    leaq rowt(%rip), %rdi
    movl (%rdi,%rax,4), %r8d
    movl (%rdi,%rdx,4), %r9d
    subl %r9d, %r8d
    jge .LminimumDistancemacro_DIST_1r
    negl %r8d
.LminimumDistancemacro_DIST_1r:
    leaq colt(%rip), %rdi
    movl (%rdi,%rax,4), %r9d
    movl (%rdi,%rdx,4), %r10d
    subl %r10d, %r9d
    jge .LminimumDistancemacro_DIST_1c
    negl %r9d
.LminimumDistancemacro_DIST_1c:
    leal (%r8d,%r9d,1), %esi
    jmp .LminimumDistancemacro_DIST_1e
.LminimumDistancemacro_DIST_1z:
    xorl %esi, %esi
.LminimumDistancemacro_DIST_1e:
    movl %esi, (%rsp)  # d1
    xorl %ecx, %ecx
.LminimumDistancecl:
    cmpl $27, %ecx
    jge .LminimumDistancecln
    leaq dA20(%rip), %rdi
    movl (%rdi,%rcx,4), %r8d
    cmpl $100000000, %r8d
    jge .LminimumDistancecln2
    movl %r8d, 8(%rsp)  # v
    # 同一只手指继续
    movl %r8d, %edx
    addl (%rsp), %edx
    leaq dB20(%rip), %rdi
    cmpl (%rdi,%rcx,4), %edx
    jge .LminimumDistancesf
    movl %edx, (%rdi,%rcx,4)
.LminimumDistancesf:
    # 另一只手指（停在 c）去按当前字符
    movl %ecx, %eax
    movl %r15d, %edx
    cmpl $26, %eax
    je .LminimumDistancemacro_DIST_2z
    cmpl $26, %edx
    je .LminimumDistancemacro_DIST_2z
    leaq rowt(%rip), %rdi
    movl (%rdi,%rax,4), %r8d
    movl (%rdi,%rdx,4), %r9d
    subl %r9d, %r8d
    jge .LminimumDistancemacro_DIST_2r
    negl %r8d
.LminimumDistancemacro_DIST_2r:
    leaq colt(%rip), %rdi
    movl (%rdi,%rax,4), %r9d
    movl (%rdi,%rdx,4), %r10d
    subl %r10d, %r9d
    jge .LminimumDistancemacro_DIST_2c
    negl %r9d
.LminimumDistancemacro_DIST_2c:
    leal (%r8d,%r9d,1), %esi
    jmp .LminimumDistancemacro_DIST_2e
.LminimumDistancemacro_DIST_2z:
    xorl %esi, %esi
.LminimumDistancemacro_DIST_2e:
    addl 8(%rsp), %esi
    leaq dB20(%rip), %rdi
    movslq %r14d, %rdx
    cmpl (%rdi,%rdx,4), %esi
    jge .LminimumDistancecln2
    movl %esi, (%rdi,%rdx,4)
.LminimumDistancecln2:
    incl %ecx
    jmp .LminimumDistancecl
.LminimumDistancecln:
    leaq dB20(%rip), %rsi
    leaq dA20(%rip), %rdi
    movl $27, %ecx
    rep movsl
    incl %r13d
    jmp .LminimumDistanceloop
.LminimumDistancefin:
    leaq dA20(%rip), %rdi
    movl (%rdi), %eax
    movl $1, %ecx
.LminimumDistancemn:
    cmpl $27, %ecx
    jge .LminimumDistanceret
    movl (%rdi,%rcx,4), %edx
    cmpl %eax, %edx
    jge .LminimumDistancemnn
    movl %edx, %eax
.LminimumDistancemnn:
    incl %ecx
    jmp .LminimumDistancemn
.LminimumDistanceret:
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

