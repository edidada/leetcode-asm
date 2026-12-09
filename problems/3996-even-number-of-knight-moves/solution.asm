; LeetCode 3996. Even Number of Knight Moves
; bool canReach(int *start, int startSize, int *target, int targetSize)
; 马每次移动改变 (x + y) 的奇偶性，所以偶数步可达 <=> 两点的 (x + y) 奇偶性相同。
;
; System V AMD64 ABI: rdi = start, esi = startSize, rdx = target, ecx = targetSize

default rel

section .text
global canReach
canReach:
    mov     eax, [rdi]
    add     eax, [rdi + 4]
    and     eax, 1
    mov     r8d, [rdx]
    add     r8d, [rdx + 4]
    and     r8d, 1
    cmp     eax, r8d
    jne     .no
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits