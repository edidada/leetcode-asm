; LeetCode 1431. Kids With the Greatest Number of Candies
; bool *kidsWithCandies(int *candies, int candiesSize, int extraCandies,
;                       int *returnSize)
; 先求当前最大糖果数，再判断每个孩子加上额外糖果后能否达到最大值。
;
; System V AMD64 ABI: rdi = candies, esi = candiesSize,
;                     edx = extraCandies, rcx = returnSize

default rel

section .bss
align 1
kids_buffer:
    resb 200

section .text
global kidsWithCandies
kidsWithCandies:
    lea     r8, [rel kids_buffer]
    mov     dword [rcx], esi        ; returnSize = candiesSize

    xor     r9d, r9d                ; max candies
    xor     r10d, r10d
.max_loop:
    cmp     r10d, esi
    jge     .fill_init
    mov     eax, dword [rdi + r10*4]
    cmp     eax, r9d
    jle     .m_next
    mov     r9d, eax
.m_next:
    inc     r10d
    jmp     .max_loop

.fill_init:
    xor     r10d, r10d
.fill:
    cmp     r10d, esi
    jge     .done
    mov     eax, dword [rdi + r10*4]
    add     eax, edx
    cmp     eax, r9d
    setge   al
    mov     byte [r8 + r10], al
    inc     r10d
    jmp     .fill

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
