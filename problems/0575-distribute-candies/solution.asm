; LeetCode 575. Distribute Candies
; int distributeCandies(int *candyType, int candyTypeSize)
; 统计不同糖果种类数，答案为 min(种类数, n / 2)。
;
; System V AMD64 ABI: rdi = candyType, esi = size, 返回值 eax

default rel

section .bss
distribute_seen:
    resb 200001

section .text
global distributeCandies
distributeCandies:
    lea     r8, [rel distribute_seen]
    xor     eax, eax
.zero:
    mov     byte [r8 + rax], 0
    inc     eax
    cmp     eax, 200001
    jl      .zero

    xor     eax, eax                ; index
    xor     ecx, ecx                ; distinct count
.loop:
    cmp     eax, esi
    jge     .calculate
    mov     edx, dword [rdi + rax*4]
    add     edx, 100000
    cmp     byte [r8 + rdx], 0
    jne     .skip
    mov     byte [r8 + rdx], 1
    inc     ecx
.skip:
    inc     eax
    jmp     .loop

.calculate:
    mov     eax, esi
    shr     eax, 1
    cmp     ecx, eax
    cmovl   eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
