; LeetCode 1027. Longest Arithmetic Subsequence
; int longestArithSeqLength(int* nums, int numsSize)
;
; dp[i][d] = 以 i 结尾、公差为 d 的最长等差子序列长度。
; d 范围 [-500,500]，平移 500 后放到 1001 列（用 1024 列便于移位），
; dp 为 1000*1024 的字表，0 表示未设置（等价于单元素长度 1）。

section .bss
align 2
dp: resw 1024000

section .text
global longestArithSeqLength
longestArithSeqLength:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    cmp     r12d, 2
    jg      .go
    mov     eax, r12d
    jmp     .out
.go:
    lea     rdi, [rel dp]
    xor     eax, eax
    mov     rcx, r12
    shl     rcx, 10
    rep stosw
    mov     r15d, 2
    mov     r13d, 1
.iloop:
    cmp     r13d, r12d
    jge     .idone
    movsxd  rax, r13d
    mov     r11d, [rbx + rax*4]
    lea     r10, [rel dp]
    mov     rax, r13
    shl     rax, 10
    lea     r9, [r10 + rax*2]
    xor     r14d, r14d
.jloop:
    cmp     r14d, r13d
    jge     .jdone
    movsxd  rcx, r14d
    mov     edx, [rbx + rcx*4]
    mov     eax, r11d
    sub     eax, edx
    add     eax, 500
    movsxd  rdx, eax
    lea     rcx, [r9 + rdx*2]
    mov     rax, r14
    shl     rax, 10
    lea     r8, [r10 + rax*2]
    lea     r8, [r8 + rdx*2]
    movzx   eax, word [r8]
    test    eax, eax
    jnz     .h
    mov     eax, 1
.h:
    inc     eax
    movzx   edx, word [rcx]
    cmp     eax, edx
    jle     .nost
    mov     [rcx], ax
    cmp     eax, r15d
    jle     .nost
    mov     r15d, eax
.nost:
    inc     r14d
    jmp     .jloop
.jdone:
    inc     r13d
    jmp     .iloop
.idone:
    mov     eax, r15d
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits