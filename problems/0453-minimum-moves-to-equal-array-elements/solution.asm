; LeetCode 453. Minimum Moves to Equal Array Elements
; int minMoves(int *nums, int numsSize)
; 每次只能把一个元素加一，总步数等于所有元素相对最小值之差的和。
;
; System V AMD64 ABI

default rel

section .text
global minMoves
minMoves:
    mov     r8d, dword [rdi]
    movsxd  rdx, dword [rdi]
    mov     ecx, 1
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, dword [rdi + rcx * 4]
    add     rdx, rax
    cmp     eax, r8d
    cmovl   r8d, eax
    inc     ecx
    jmp     .loop
.done:
    movsxd  rax, r8d
    movsxd  rcx, esi
    imul    rax, rcx
    sub     rdx, rax
    mov     rax, rdx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
