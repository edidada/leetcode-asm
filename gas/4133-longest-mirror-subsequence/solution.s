# LeetCode 4133. Longest Mirror Subsequence
# int longestMirrorSubsequence(int *nums, int numsSize)
#
# 镜像子序列 = 前 k 个元素与后 k 个元素和相等（奇数长度时中间元素不计入）。
# |nums[i]| <= 20、n <= 50，所以子集和的取值范围是 [-1000, 1000]，平移到 [0, 2000]。
#
# A[i][s] 的第 c 个二进制位 = 「用前 i 个元素能选出恰好 c 个、和为 s」
# B[i][s] 的第 c 个二进制位 = 「用第 i..n-1 个元素能选出恰好 c 个、和为 s」
# 偶数长度取 A[i][s] & B[i][s] 的最高位 c -> 2c；
# 奇数长度取 A[p][s] & B[p+1][s] 的最高位 c -> 2c+1（nums[p] 作为中间元素）。
#
# System V AMD64 ABI: rdi = nums, esi = n
# GAS (AT&T syntax)

    .equ    SZ, 2001                # 和的范围大小
    .equ    OFF, 1000               # 0 和的偏移
    .equ    MAXN, 51                # n <= 50
    .equ    STRIDE, 16008           # 一行的字节数 = SZ * 8

    .text
    .globl  longestMirrorSubsequence
    .type   longestMirrorSubsequence, @function
longestMirrorSubsequence:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # nums
    movl    %esi, %r12d             # n

    # ---- A[0] 行：只有「0 个元素、和为 0」可行 ----
    leaq    Abuf(%rip), %rdi
    xorl    %eax, %eax
    movl    $SZ, %ecx
    rep stosq
    movq    $1, Abuf+8000(%rip)

    # ---- 前缀 DP ----
    xorl    %r13d, %r13d            # i
.Las_pf_i:
    cmpl    %r12d, %r13d
    jge     .Las_pf_done
    movslq  %r13d, %rax
    movslq  (%rbx,%rax,4), %rbp     # a = nums[i]
    movl    %r13d, %eax
    imull   $STRIDE, %eax, %eax
    leaq    Abuf(%rip), %rsi
    addq    %rax, %rsi              # prev = A[i]
    leaq    STRIDE(%rsi), %rdi      # cur  = A[i+1]
    xorl    %r14d, %r14d            # s
.Las_pf_s:
    cmpl    $SZ, %r14d
    jge     .Las_pf_s_done
    movslq  %r14d, %r15
    movq    (%rsi,%r15,8), %r8
    movl    %r14d, %eax
    subl    %ebp, %eax
    js      .Las_pf_store
    movslq  %eax, %rax
    movq    (%rsi,%rax,8), %r9
    shlq    $1, %r9
    orq     %r9, %r8
.Las_pf_store:
    movq    %r8, (%rdi,%r15,8)
    incl    %r14d
    jmp     .Las_pf_s
.Las_pf_s_done:
    incl    %r13d
    jmp     .Las_pf_i
.Las_pf_done:

    # ---- B[n] 行 ----
    movl    %r12d, %eax
    imull   $STRIDE, %eax, %eax
    leaq    Bbuf(%rip), %rdi
    addq    %rax, %rdi
    xorl    %eax, %eax
    movl    $SZ, %ecx
    rep stosq
    movl    %r12d, %eax
    imull   $STRIDE, %eax, %eax
    leaq    Bbuf(%rip), %rcx
    addq    %rax, %rcx
    movq    $1, 8000(%rcx)

    # ---- 后缀 DP ----
    movl    %r12d, %r13d
    decl    %r13d
.Las_sf_i:
    cmpl    $0, %r13d
    jl      .Las_sf_done
    movslq  %r13d, %rax
    movslq  (%rbx,%rax,4), %rbp
    movl    %r13d, %eax
    incl    %eax
    imull   $STRIDE, %eax, %eax
    leaq    Bbuf(%rip), %rsi
    addq    %rax, %rsi              # next = B[i+1]
    movl    %r13d, %eax
    imull   $STRIDE, %eax, %eax
    leaq    Bbuf(%rip), %rdi
    addq    %rax, %rdi              # cur = B[i]
    xorl    %r14d, %r14d
.Las_sf_s:
    cmpl    $SZ, %r14d
    jge     .Las_sf_s_done
    movslq  %r14d, %r15
    movq    (%rsi,%r15,8), %r8
    movl    %r14d, %eax
    subl    %ebp, %eax
    js      .Las_sf_store
    movslq  %eax, %rax
    movq    (%rsi,%rax,8), %r9
    shlq    $1, %r9
    orq     %r9, %r8
.Las_sf_store:
    movq    %r8, (%rdi,%r15,8)
    incl    %r14d
    jmp     .Las_sf_s
.Las_sf_s_done:
    decl    %r13d
    jmp     .Las_sf_i
.Las_sf_done:

    # ---- 偶数长度 ----
    movl    $1, %r13d               # best
    xorl    %r14d, %r14d            # i
.Las_ev_i:
    cmpl    %r12d, %r14d
    jg      .Las_ev_done
    movl    %r14d, %eax
    imull   $STRIDE, %eax, %eax
    leaq    Abuf(%rip), %rsi
    addq    %rax, %rsi
    leaq    Bbuf(%rip), %rdi
    addq    %rax, %rdi
    xorl    %r15d, %r15d
.Las_ev_s:
    cmpl    $SZ, %r15d
    jge     .Las_ev_s_done
    movslq  %r15d, %rax
    movq    (%rsi,%rax,8), %r8
    andq    (%rdi,%rax,8), %r8
    jz      .Las_ev_next
    bsrq    %r8, %r9
    addl    %r9d, %r9d
    cmpl    %r13d, %r9d
    jle     .Las_ev_next
    movl    %r9d, %r13d
.Las_ev_next:
    incl    %r15d
    jmp     .Las_ev_s
.Las_ev_s_done:
    incl    %r14d
    jmp     .Las_ev_i
.Las_ev_done:

    # ---- 奇数长度 ----
    xorl    %r14d, %r14d
.Las_od_p:
    cmpl    %r12d, %r14d
    jge     .Las_od_done
    movl    %r14d, %eax
    imull   $STRIDE, %eax, %eax
    leaq    Abuf(%rip), %rsi
    addq    %rax, %rsi
    leaq    Bbuf(%rip), %rdi
    addq    %rax, %rdi
    addq    $STRIDE, %rdi           # B[p+1]
    xorl    %r15d, %r15d
.Las_od_s:
    cmpl    $SZ, %r15d
    jge     .Las_od_s_done
    movslq  %r15d, %rax
    movq    (%rsi,%rax,8), %r8
    andq    (%rdi,%rax,8), %r8
    jz      .Las_od_next
    bsrq    %r8, %r9
    addl    %r9d, %r9d
    incl    %r9d
    cmpl    %r13d, %r9d
    jle     .Las_od_next
    movl    %r9d, %r13d
.Las_od_next:
    incl    %r15d
    jmp     .Las_od_s
.Las_od_s_done:
    incl    %r14d
    jmp     .Las_od_p
.Las_od_done:

    movl    %r13d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  8
Abuf:
    .zero   816408
Bbuf:
    .zero   816408

    .section .note.GNU-stack,"",@progbits
