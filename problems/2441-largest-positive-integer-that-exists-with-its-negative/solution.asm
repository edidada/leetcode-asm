; LeetCode 2441. Largest Positive Integer That Exists With Its Negative
; int findMaxK(int *nums, int numsSize)
; 用两个标记数组分别记录出现过的正整数和负整数绝对值，再从大到小找共同值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
findmaxk_pos:
    resb 1001
findmaxk_neg:
    resb 1001

section .text
global findMaxK
findMaxK:
    lea     r8, [rel findmaxk_pos]
    lea     r9, [rel findmaxk_neg]
    xor     ecx, ecx
.zero:
    cmp     ecx, 1001
    jge     .mark
    mov     byte [r8 + rcx], 0
    mov     byte [r9 + rcx], 0
    inc     ecx
    jmp     .zero

.mark:
    xor     ecx, ecx
.mark_loop:
    cmp     ecx, esi
    jge     .scan
    mov     eax, dword [rdi + rcx*4]
    test    eax, eax
    jz      .next
    jl      .negative
    mov     byte [r8 + rax], 1
    jmp     .next
.negative:
    neg     eax
    mov     byte [r9 + rax], 1
.next:
    inc     ecx
    jmp     .mark_loop

.scan:
    mov     ecx, 1000
.scan_loop:
    cmp     ecx, 1
    jl      .none
    cmp     byte [r8 + rcx], 0
    je      .s_next
    cmp     byte [r9 + rcx], 0
    je      .s_next
    mov     eax, ecx
    ret
.s_next:
    dec     ecx
    jmp     .scan_loop

.none:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
