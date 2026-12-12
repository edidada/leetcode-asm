# LeetCode 3179. Find the N-th Value After K Seconds
# int valueAfterKSeconds(int n, int k)
# 初始全为 1，每秒令数组变为前缀和（模 1e9+7），共做 k 轮，返回第 n-1 项。
#
# System V AMD64 ABI: edi = n, esi = k, 返回值 eax

    .text
    .globl  valueAfterKSeconds
    .type   valueAfterKSeconds, @function
valueAfterKSeconds:
    leaq    vk(%rip), %r8
    xorl    %ecx, %ecx
.Lvk_ini:
    cmpl    %edi, %ecx
    jge     .Lvk_inid
    movl    $1, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lvk_ini
.Lvk_inid:
    xorl    %r9d, %r9d              # 轮次
.Lvk_kl:
    cmpl    %esi, %r9d
    jge     .Lvk_kd
    xorl    %r10d, %r10d            # 累计和
    xorl    %ecx, %ecx
.Lvk_pl:
    cmpl    %edi, %ecx
    jge     .Lvk_pld
    movl    %r10d, %eax
    addl    (%r8,%rcx,4), %eax
    cmpl    $1000000007, %eax
    jl      .Lvk_ok
    subl    $1000000007, %eax
.Lvk_ok:
    movl    %eax, %r10d
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lvk_pl
.Lvk_pld:
    incl    %r9d
    jmp     .Lvk_kl
.Lvk_kd:
    movl    %edi, %eax
    decl    %eax
    cltq
    movl    (%r8,%rax,4), %eax
    ret
    .size   valueAfterKSeconds, .-valueAfterKSeconds

    .bss
    .align  4
vk:
    .zero   4020

    .section .note.GNU-stack,"",@progbits