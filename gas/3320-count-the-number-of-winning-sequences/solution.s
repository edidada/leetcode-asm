# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3320. Count The Number of Winning Sequences
    # int countWinningSequences(char *s)
    # 设 gap = Alice 得分 - Bob 得分，Bob 每轮的得分变化由双方出招决定。
    # dp[last][gap] 滚动更新，最后统计 gap < 0 的方案数。
    #
    # 映射：F = 0, W = 1, E = 2（与题意中的 calc 一致）
    #
    # System V AMD64 ABI: rdi = s, 返回值 eax
    .section .rodata
    .balign 4
    # score[alice * 3 + bob] = Alice - Bob 的得分变化
t3320_score:
    .long 0, -1, 1
    .long 1, 0, -1
    .long -1, 1, 0
    .balign 1
t3320_map:
    .fill 69, 1, 255
    .byte 2
    .fill 0, 1, 255
    .byte 0
    .fill 16, 1, 255
    .byte 1
    .fill 168, 1, 255
    .bss
    .balign 4
t3320_dp:
    .zero 6036 * 4
t3320_ndp:
    .zero 6036 * 4
    .text
    .globl countWinningSequences
countWinningSequences:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    xorl %r13d, %r13d
.LcountWinningSequencesslen:
    cmpb $0, (%r12,%r13,1)
    je .LcountWinningSequencesslen_done
    incl %r13d
    jmp .LcountWinningSequencesslen
.LcountWinningSequencesslen_done:
    testl %r13d, %r13d
    jz .LcountWinningSequenceszero
    leaq t3320_dp(%rip), %rdi
    xorl %eax, %eax
    movl $6036, %ecx
    rep stosl
    leaq t3320_dp(%rip), %rbp
    leaq t3320_ndp(%rip), %rbx
    leaq t3320_score(%rip), %r8
    leaq t3320_map(%rip), %r9
    # 第 0 轮
    movzbl (%r12), %eax
    movzbl (%r9,%rax,1), %eax  # alice0
    xorl %ecx, %ecx  # bob 的出招
.LcountWinningSequencesinitloop:
    cmpl $3, %ecx
    jge .LcountWinningSequencesrows
    leal (%rcx,%rcx,2), %edx
    addl %eax, %edx
    movslq (%r8,%rdx,4), %rdx
    movl %ecx, %esi
    imull $2011, %esi
    addl $1005, %esi
    addl %edx, %esi
    movl $1, (%rbp,%rsi,4)
    incl %ecx
    jmp .LcountWinningSequencesinitloop
.LcountWinningSequencesrows:
    movl $1, %r14d  # i
.LcountWinningSequencesrowloop:
    cmpl %r13d, %r14d
    jge .LcountWinningSequencesanswer
    movq %rbx, %rdi
    xorl %eax, %eax
    movl $6036, %ecx
    rep stosl
    movzbl (%r12,%r14,1), %eax
    movzbl (%r9,%rax,1), %eax
    movl %eax, %r15d  # alice
    xorl %edx, %edx  # prev bob
.LcountWinningSequencesprev:
    cmpl $3, %edx
    jge .LcountWinningSequencesnext_row
    movl %edx, %ecx
    imull $2011, %ecx
    leaq (%rbp,%rcx,4), %rcx
    xorl %esi, %esi  # gap 下标
.LcountWinningSequencesdloop:
    cmpl $2011, %esi
    jge .LcountWinningSequencesprev_next
    movl (%rcx,%rsi,4), %eax
    testl %eax, %eax
    jz .LcountWinningSequencesdnext
    xorl %edi, %edi  # cur bob
.LcountWinningSequencescur:
    cmpl $3, %edi
    jge .LcountWinningSequencesdnext
    cmpl %edx, %edi
    je .LcountWinningSequencescur_next
    leal (%rdi,%rdi,2), %r10d
    addl %r15d, %r10d
    movslq (%r8,%r10,4), %r10  # 本轮的得分变化
    movl %edi, %r11d
    imull $2011, %r11d
    addl %esi, %r11d
    addq %r10, %r11  # 目标下标
    movl (%rbx,%r11,4), %r10d
    addl %eax, %r10d
    cmpl $1000000007, %r10d
    jl .LcountWinningSequencesnostore
    subl $1000000007, %r10d
.LcountWinningSequencesnostore:
    movl %r10d, (%rbx,%r11,4)
.LcountWinningSequencescur_next:
    incl %edi
    jmp .LcountWinningSequencescur
.LcountWinningSequencesdnext:
    incl %esi
    jmp .LcountWinningSequencesdloop
.LcountWinningSequencesprev_next:
    incl %edx
    jmp .LcountWinningSequencesprev
.LcountWinningSequencesnext_row:
    xchgq %rbx, %rbp
    incl %r14d
    jmp .LcountWinningSequencesrowloop
.LcountWinningSequencesanswer:
    xorl %r11d, %r11d
    xorl %ecx, %ecx
.LcountWinningSequencesaloop:
    cmpl $3, %ecx
    jge .LcountWinningSequencesdone
    movl %ecx, %edx
    imull $2011, %edx
    leaq (%rbp,%rdx,4), %rdi
    xorl %esi, %esi
.LcountWinningSequencesasum:
    cmpl $1005, %esi
    jge .LcountWinningSequencesanext
    movl (%rdi,%rsi,4), %eax
    addl %eax, %r11d
    cmpl $1000000007, %r11d
    jl .LcountWinningSequencesasnext
    subl $1000000007, %r11d
.LcountWinningSequencesasnext:
    incl %esi
    jmp .LcountWinningSequencesasum
.LcountWinningSequencesanext:
    incl %ecx
    jmp .LcountWinningSequencesaloop
.LcountWinningSequencesdone:
    movl %r11d, %eax
    jmp .LcountWinningSequencesret
.LcountWinningSequenceszero:
    xorl %eax, %eax
.LcountWinningSequencesret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

