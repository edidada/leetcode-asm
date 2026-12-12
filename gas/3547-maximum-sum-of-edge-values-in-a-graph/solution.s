# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3547. Maximum Sum of Edge Values in a Graph
    # long long maxScore(int n, int **edges, int edgesSize, int *edgesColSize)
    # 图连通且每个点度数至多 2，所以整体是一条链或一个环。
    # 最优填法把最大值放在度数高的位置：沿链/环按 “大、次大、大、次大” 的锯齿顺序填。
    # 用双端窗口模拟该贪心：
    #   a = b = n
    #   for v = n-1 downto 1: score += a*v; a = b; b = v;
    #   若是环，最后再加 a*b。
    #
    # System V AMD64 ABI:
    #   rdi = n, rsi = edges, edx = edgesSize, ecx = edgesColSize
    .bss
    .balign 4
me_deg:
    .zero 50005 * 4
    .text
    .globl maxScore
maxScore:
    leaq me_deg(%rip), %r8
    movl %edi, %r9d  # n
    movl %edx, %r10d  # edgesSize
    # 度数清零
    xorl %ecx, %ecx
.LmaxScoreclr:
    cmpl %r9d, %ecx
    jge .LmaxScoreclr_done
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LmaxScoreclr
.LmaxScoreclr_done:
    # 统计度数
    xorl %ecx, %ecx
.LmaxScoredeg:
    cmpl %r10d, %ecx
    jge .LmaxScoredeg_done
    movslq %ecx, %rax
    movq (%rsi,%rax,8), %r11
    movl (%r11), %edx
    movslq %edx, %rdx
    incl (%r8,%rdx,4)
    movl 4(%r11), %edi
    movslq %edi, %rdi
    incl (%r8,%rdi,4)
    incl %ecx
    jmp .LmaxScoredeg
.LmaxScoredeg_done:
    # 判断是否所有点度数都是 2（环）
    xorl %ecx, %ecx
.LmaxScorecyc:
    cmpl %r9d, %ecx
    jge .LmaxScoreis_cycle
    cmpl $2, (%r8,%rcx,4)
    jne .LmaxScoreis_path
    incl %ecx
    jmp .LmaxScorecyc
.LmaxScoreis_cycle:
    movl $1, %r11d
    jmp .LmaxScorescore
.LmaxScoreis_path:
    xorl %r11d, %r11d
.LmaxScorescore:
    movslq %r9d, %rax  # right = n
    movq %rax, %r10  # a
    movq %rax, %rsi  # b
    xorl %edi, %edi  # score
    movq %rax, %rdx
    decq %rdx  # v = n-1
.LmaxScoreloop:
    cmpq $1, %rdx
    jl .LmaxScoreloop_done
    movq %r10, %rax
    imulq %rdx, %rax
    addq %rax, %rdi
    movq %rsi, %r10
    movq %rdx, %rsi
    decq %rdx
    jmp .LmaxScoreloop
.LmaxScoreloop_done:
    testl %r11d, %r11d
    jz .LmaxScoreret
    movq %r10, %rax
    imulq %rsi, %rax
    addq %rax, %rdi
.LmaxScoreret:
    movq %rdi, %rax
    ret
    .section .note.GNU-stack,"",@progbits

