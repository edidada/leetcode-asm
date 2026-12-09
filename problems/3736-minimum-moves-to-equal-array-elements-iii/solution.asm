; LeetCode 3736. Minimum Moves to Equal Array Elements III
; int minMoves(int *nums, int numsSize)
; 只能加 1，因此所有元素最终都要到达最大值，答案 = sum(max - nums[i])。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global minMoves
minMoves:
    movsxd  r8, dword [rdi]         ; max
    mov     r9, r8                  ; sum
    xor     ecx, ecx
    inc     ecx
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, dword [rdi + rcx*4]
    add     r9, rax
    cmp     rax, r8
    jle     .next
    mov     r8, rax
.next:
    inc     ecx
    jmp     .loop
.done:
    movsxd  rax, esi
    imul    rax, r8
    sub     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
