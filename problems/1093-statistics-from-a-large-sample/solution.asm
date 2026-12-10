; LeetCode 1093. Statistics from a Large Sample
; double* sampleStats(int* count, int countSize, int* returnSize)
;
; count[i] 表示数值 i 出现了多少次（i 取 0..255）。
; 一趟遍历求 min / max / mode / 总和 / 总数，再按"第 k 个样本落在哪个桶"求中位数。

extern malloc

section .bss
align 8
ss_out:  resq 5
ss_arg:  resq 1
ss_cnt:  resd 256

section .text
global sampleStats
sampleStats:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12, rdx
    lea     rdi, [rel ss_cnt]
    xor     eax, eax
    mov     ecx, 256
    rep stosd
    lea     rdi, [rel ss_cnt]
    mov     rsi, rbx
    mov     ecx, 256
    rep movsd

    mov     dword [rsp + 0], 256
    mov     dword [rsp + 8], -1
    xor     r13d, r13d
    xor     r14d, r14d
    xor     ebp, ebp
    xor     r15d, r15d
    xor     ecx, ecx
    lea     r11, [rel ss_cnt]
.l:
    movsxd  rax, ecx
    mov     edx, [r11 + rax*4]
    movsxd  rdx, edx
    add     r13, rdx
    movsxd  r8, ecx
    imul    r8, rdx
    add     r14, r8
    cmp     dword [r11 + rax*4], 0
    jle     .n
    cmp     ecx, [rsp + 0]
    jge     .m1
    mov     [rsp + 0], ecx
.m1:
    mov     [rsp + 8], ecx
    mov     edx, [r11 + rax*4]
    cmp     edx, r15d
    jle     .n
    mov     r15d, edx
    mov     ebp, ecx
.n:
    inc     ecx
    cmp     ecx, 256
    jl      .l

    mov     eax, [rsp + 0]
    cvtsi2sd xmm0, eax
    movsd   [rel ss_out + 0], xmm0
    mov     eax, [rsp + 8]
    cvtsi2sd xmm0, eax
    movsd   [rel ss_out + 8], xmm0

    cvtsi2sd xmm0, r14
    cvtsi2sd xmm1, r13
    divsd   xmm0, xmm1
    movsd   [rel ss_out + 16], xmm0

    mov     rax, r13
    dec     rax
    shr     rax, 1
    mov     rdi, rax
    call    ss_kth
    cvtsi2sd xmm2, eax
    mov     rax, r13
    shr     rax, 1
    mov     rdi, rax
    call    ss_kth
    cvtsi2sd xmm3, eax
    addsd   xmm2, xmm3
    movsd   xmm4, [rel ss_half]
    mulsd   xmm2, xmm4
    movsd   [rel ss_out + 24], xmm2

    mov     eax, ebp
    cvtsi2sd xmm0, eax
    movsd   [rel ss_out + 32], xmm0

    mov     rdi, 40
    call    malloc wrt ..plt
    mov     rcx, rax
    lea     rsi, [rel ss_out]
    mov     rdx, [rsi + 0]
    mov     [rcx + 0], rdx
    mov     rdx, [rsi + 8]
    mov     [rcx + 8], rdx
    mov     rdx, [rsi + 16]
    mov     [rcx + 16], rdx
    mov     rdx, [rsi + 24]
    mov     [rcx + 24], rdx
    mov     rdx, [rsi + 32]
    mov     [rcx + 32], rdx
    mov     dword [r12], 5
    mov     rax, rcx
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; int ss_kth(long k)：返回第 k 个（0 基）样本的值
ss_kth:
    lea     r8, [rel ss_cnt]
    xor     ecx, ecx
    xor     eax, eax
.k:
    movsxd  rdx, ecx
    mov     edx, [r8 + rdx*4]
    movsxd  rdx, edx
    add     rax, rdx
    cmp     rax, rdi
    jg      .kd
    inc     ecx
    jmp     .k
.kd:
    mov     eax, ecx
    ret

section .data
align 8
ss_half: dq 0x3FE0000000000000

section .note.GNU-stack noalloc noexec nowrite progbits