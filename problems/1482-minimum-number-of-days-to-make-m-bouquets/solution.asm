; LeetCode 1482. Minimum Number of Days to Make m Bouquets
; int minDays(int* bloomDay, int bloomDaySize, int m, int k)
;
; 二分答案：判定函数按顺序贪心数出能扎多少束花。

section .text
global minDays
minDays:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     rbx, rdi
    mov     r12d, esi
    mov     [rsp], edx               ; m
    mov     [rsp+4], ecx             ; k
    mov     eax, edx
    imul    rax, rcx
    cmp     rax, r12
    jg      .neg

    xor     r13d, r13d               ; 最小值
    mov     r14d, 0x7FFFFFFF         ; 最大值
    xor     ecx, ecx
.mm:
    cmp     ecx, r12d
    jge     .mmd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    cmp     eax, r13d
    jge     .mmn
    mov     r13d, eax
.mmn:
    cmp     eax, r14d
    jle     .mmn2
    mov     r14d, eax
.mmn2:
    inc     ecx
    jmp     .mm
.mmd:
.bs:
    cmp     r13d, r14d
    jge     .bsd
    mov     eax, r13d
    add     eax, r14d
    shr     eax, 1                   ; mid
    ; 判定
    mov     r8d, 0                   ; 连续花数
    mov     r9d, 0                   ; 束数
    xor     ecx, ecx
.ch:
    cmp     ecx, r12d
    jge     .chd
    movsxd  rdx, ecx
    mov     edx, [rbx + rdx*4]
    cmp     edx, eax
    jg      .brk
    inc     r8d
    cmp     r8d, [rsp+4]
    jl      .chn
    xor     r8d, r8d
    inc     r9d
    jmp     .chn
.brk:
    xor     r8d, r8d
.chn:
    inc     ecx
    jmp     .ch
.chd:
    cmp     r9d, [rsp]
    jl      .low
    mov     r14d, eax
    jmp     .bs
.low:
    lea     r13d, [eax + 1]
    jmp     .bs
.bsd:
    mov     eax, r13d
    jmp     .ret
.neg:
    mov     eax, -1
.ret:
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
