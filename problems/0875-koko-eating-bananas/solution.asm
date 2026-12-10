; LeetCode 875. Koko Eating Bananas
; int minEatingSpeed(int* piles, int pilesSize, int h)
;
; 二分答案：速度 k 可行 <=> sum(ceil(pile/k)) <= h。

section .text
global minEatingSpeed
minEatingSpeed:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx

    ; hi = 最大堆
    mov     r14d, 1
    xor     ecx, ecx
.mx:
    cmp     ecx, r12d
    jge     .mxd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    cmp     eax, r14d
    jle     .mxn
    mov     r14d, eax
.mxn:
    inc     ecx
    jmp     .mx
.mxd:
    mov     r8d, 1             ; lo
.loop:
    cmp     r8d, r14d
    jge     .out
    mov     eax, r8d
    add     eax, r14d
    sar     eax, 1             ; mid
    ; 统计耗时
    xor     r9, r9
    xor     ecx, ecx
.sum:
    cmp     ecx, r12d
    jge     .chk
    movsxd  rdx, ecx
    mov     r10d, [rbx + rdx*4]
    mov     eax, r10d
    xor     edx, edx
    mov     r11d, eax          ; 备份? 不需要
    ; 用 mid 做除数：mid 存在 ebx? 先放进 esi
    jmp     .divi
.divi:
    ; 重新取 mid
    mov     eax, r8d
    add     eax, r14d
    sar     eax, 1
    mov     r11d, eax
    mov     eax, r10d
    xor     edx, edx
    div     r11d
    test    edx, edx
    jz      .noceil
    inc     eax
.noceil:
    add     r9, rax
    inc     ecx
    jmp     .sum
.chk:
    ; 重新算 mid
    mov     eax, r8d
    add     eax, r14d
    sar     eax, 1
    cmp     r9, r13
    jle     .ok
    ; 太慢，提高下界
    inc     eax
    mov     r8d, eax
    jmp     .loop
.ok:
    mov     r14d, eax
    jmp     .loop
.out:
    mov     eax, r8d
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits