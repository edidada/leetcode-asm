# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3621. Number of Integers With Popcount-Depth Equal to K I
    # long long popcountDepth(long long n, int k)
    # 定义 depth(1)=0，depth(x)=1+depth(popcount(x)) (x>1)。
    # 对 x>1，depth 只取决于 popcount(x)，而 popcount(x) <= 63。
    # 因此枚举 c = 1..63，若 1+depth(c)==k，就把 [1,n] 中 popcount 恰好为 c
    # 的整数个数累加。个数用组合数 C[bit][need] 按二进制位统计。
    #
    # System V AMD64 ABI: rdi = n, esi = k
    .bss
    .balign 8
binom:
    .zero 4096 * 8
    .text
    # edi = c，返回 eax = depth(c)
depth_of:
    movl %edi, %eax
    xorl %edx, %edx
    cmpl $1, %eax
    jle .Ldepth_ofdone
.Ldepth_ofloop:
    xorl %ecx, %ecx
    movl %eax, %esi
.Ldepth_ofpc:
    testl %esi, %esi
    jz .Ldepth_ofpc_done
    movl %esi, %r8d
    andl $1, %r8d
    addl %r8d, %ecx
    shrl $1, %esi
    jmp .Ldepth_ofpc
.Ldepth_ofpc_done:
    movl %ecx, %eax
    incl %edx
    cmpl $1, %eax
    jg .Ldepth_ofloop
.Ldepth_ofdone:
    movl %edx, %eax
    ret
    # rdi = n，esi = c，返回 rax = [1,n] 中 popcount 恰为 c 的个数
count_le:
    movq %rdi, %r9
    movl %esi, %r10d
    xorq %r11, %r11  # 计数
    xorl %r8d, %r8d  # 已用 1 的个数
    movl $62, %ecx
.Lcount_lebit:
    testl %ecx, %ecx
    js .Lcount_lefinish
    btq %rcx, %r9
    jnc .Lcount_lenext_bit
    movl %r10d, %edx
    subl %r8d, %edx
    js .Lcount_lefinish
    cmpl %ecx, %edx
    jg .Lcount_leno_contrib
    movl %ecx, %eax
    imull $64, %eax
    addl %edx, %eax
    movslq %eax, %rax
    addq (%r14,%rax,8), %r11
.Lcount_leno_contrib:
    incl %r8d
    cmpl %r10d, %r8d
    jg .Lcount_lefinish
.Lcount_lenext_bit:
    decl %ecx
    jmp .Lcount_lebit
.Lcount_lefinish:
    cmpl %r10d, %r8d
    jne .Lcount_leret
    incq %r11
.Lcount_leret:
    movq %r11, %rax
    ret
    .globl popcountDepth
popcountDepth:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # n
    movl %esi, %r13d  # k
    leaq binom(%rip), %r14
    # 组合数表
    xorl %ecx, %ecx
.LpopcountDepthfill_i:
    cmpl $64, %ecx
    jge .LpopcountDepthfilled
    movl %ecx, %eax
    imull $64, %eax
    movslq %eax, %r8
    movq $1, (%r14,%r8,8)  # C[i][0] = 1
    movl %ecx, %eax
    imull $64, %eax
    addl %ecx, %eax
    movslq %eax, %r9
    movq $1, (%r14,%r9,8)  # C[i][i] = 1
    movl $1, %edx
.LpopcountDepthinner:
    cmpl %ecx, %edx
    jge .LpopcountDepthnext_i
    movl %ecx, %eax
    decl %eax
    imull $64, %eax
    movslq %eax, %r8
    leaq (%r14,%r8,8), %r10
    movl %edx, %eax
    decl %eax
    movslq %eax, %rax
    movq (%r10,%rax,8), %r11  # C[i-1][j-1]
    movq (%r10,%rdx,8), %rax  # C[i-1][j]
    addq %rax, %r11
    movl %ecx, %eax
    imull $64, %eax
    movslq %eax, %r9
    leaq (%r14,%r9,8), %r10
    movq %r11, (%r10,%rdx,8)
    incl %edx
    jmp .LpopcountDepthinner
.LpopcountDepthnext_i:
    incl %ecx
    jmp .LpopcountDepthfill_i
.LpopcountDepthfilled:
    testl %r13d, %r13d
    jnz .LpopcountDepthnonzero
    # k == 0：只有 x = 1
    movl $1, %eax
    cmpq $1, %r12
    jge .LpopcountDepthret
    xorl %eax, %eax
    jmp .LpopcountDepthret
.LpopcountDepthnonzero:
    xorq %r15, %r15  # 答案
    movl $1, %ebp  # c
.LpopcountDepthc_loop:
    cmpl $63, %ebp
    jg .LpopcountDepthc_done
    movl %ebp, %edi
    call depth_of
    movl %r13d, %edx
    decl %edx
    cmpl %edx, %eax
    jne .LpopcountDepthc_next
    movq %r12, %rdi
    movl %ebp, %esi
    call count_le
    addq %rax, %r15
.LpopcountDepthc_next:
    incl %ebp
    jmp .LpopcountDepthc_loop
.LpopcountDepthc_done:
    # x = 1 在 c = 1 中被统计，但它的 depth 为 0
    cmpl $1, %r13d
    jne .LpopcountDepthfin
    cmpq $1, %r12
    jl .LpopcountDepthfin
    decq %r15
.LpopcountDepthfin:
    movq %r15, %rax
.LpopcountDepthret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

