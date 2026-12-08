; LeetCode 3196. Maximize Total Cost of Alternating Subarrays
; long long maximumTotalCost(int *nums, int numsSize)
; dp_plus  = 以 + 号结束当前子数组时的最大总代价
; dp_minus = 以 - 号结束当前子数组时的最大总代价
; 每个元素可以开启新子数组（+），也可以延续上一个子数组（符号取反）。

default rel

section .text
global maximumTotalCost
maximumTotalCost:
    test    esi, esi
    jle     .zero
    movsxd  r8, dword [rdi]         ; dp_plus
    mov     r9, 0x8000000000000000  ; dp_minus = -inf
    mov     ecx, 1
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  r10, dword [rdi + rcx * 4]
    mov     rax, r8
    cmp     rax, r9
    cmovl   rax, r9
    add     rax, r10                ; 新 dp_plus
    mov     r11, r8
    sub     r11, r10                ; 新 dp_minus
    mov     r8, rax
    mov     r9, r11
    inc     ecx
    jmp     .loop
.done:
    mov     rax, r8
    cmp     rax, r9
    cmovl   rax, r9
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
