; LeetCode 1552. Magnetic Force Between Two Balls
; int maxDistance(int* position, int positionSize, int m)
;
; 排序后二分最小磁力 d，判定能否放下 m 个球。

section .text
extern qsort
cmp1552:
    mov     eax, [rdi]
    mov     edx, [rsi]
    cmp     eax, edx
    jl      .lt
    jg      .gt
    xor     eax, eax
    ret
.lt:
    mov     eax, -1
    ret
.gt:
    mov     eax, 1
    ret

global maxDistance
maxDistance:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     rbx, rdi
    mov     r12d, esi                ; n
    mov     r13d, edx                ; m

    mov     rdi, rbx
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp1552]
    call    qsort wrt ..plt

    mov     r14d, 1                  ; lo = 1
    movsxd  rax, r12d
    mov     eax, [rbx + rax*4 - 4]
    sub     eax, [rbx]
    mov     r15d, eax                ; hi
.bs:
    cmp     r14d, r15d
    jge     .bsd
    mov     eax, r14d
    add     eax, r15d
    inc     eax
    shr     eax, 1                   ; mid（向上取整）
    ; 判定：贪心放球
    mov     r8d, 1                   ; 已放数量
    mov     r9d, [rbx]               ; 上一个位置
    mov     ecx, 1
.ch:
    cmp     ecx, r12d
    jge     .chd
    cmp     r8d, r13d
    jge     .chd
    movsxd  rdx, ecx
    mov     edx, [rbx + rdx*4]
    mov     esi, edx
    sub     esi, r9d
    cmp     esi, eax
    jl      .chn
    mov     r9d, edx
    inc     r8d
.chn:
    inc     ecx
    jmp     .ch
.chd:
    cmp     r8d, r13d
    jl      .low
    mov     r14d, eax
    jmp     .bs
.low:
    lea     r15d, [eax - 1]
    jmp     .bs
.bsd:
    mov     eax, r14d
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
