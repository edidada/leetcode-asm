; LeetCode 1760. Minimum Limit of Balls in a Bag
; int minimumSize(int *nums, int numsSize, int maxOperations)
; 二分答案：对候选上限 limit，装满大小为 x 的袋子需要 (x-1)/limit 次操作。
; 若总操作数不超过 maxOperations，则答案可以更小。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = maxOperations

default rel

section .text
global minimumSize
minimumSize:
    push    rbx
    mov     r11d, edx               ; maxOperations
    xor     r8d, r8d                ; hi = max(nums)
    xor     ecx, ecx

.max:
    cmp     ecx, esi
    jge     .bs_init
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, r8d
    jle     .max_next
    mov     r8d, eax
.max_next:
    inc     ecx
    jmp     .max

.bs_init:
    mov     ebx, 1                  ; lo = 1

.bs:
    cmp     ebx, r8d
    jge     .bs_done
    mov     r10d, ebx
    add     r10d, r8d
    shr     r10d, 1                 ; mid
    xor     r9d, r9d                ; operations
    xor     ecx, ecx

.count:
    cmp     ecx, esi
    jge     .check
    mov     eax, dword [rdi + rcx*4]
    dec     eax
    xor     edx, edx
    div     r10d
    add     r9d, eax
    inc     ecx
    jmp     .count

.check:
    cmp     r9d, r11d
    jle     .shrink
    mov     ebx, r10d
    inc     ebx
    jmp     .bs

.shrink:
    mov     r8d, r10d
    jmp     .bs

.bs_done:
    mov     eax, ebx
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
