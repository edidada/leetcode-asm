; LeetCode 2044. Count Number of Maximum Bitwise-OR Subsets
; int countMaxOrSubsets(int *nums, int numsSize)
; 先求出所有元素或起来得到的最大 OR，再枚举全部非空子集统计达到该值的个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global countMaxOrSubsets
countMaxOrSubsets:
    xor     r8d, r8d                ; maximum OR
    xor     ecx, ecx
.or_loop:
    cmp     ecx, esi
    jge     .or_done
    or      r8d, dword [rdi + rcx*4]
    inc     ecx
    jmp     .or_loop
.or_done:
    mov     r11d, 1
    mov     ecx, esi
    shl     r11d, cl                ; 1 << n
    xor     r9d, r9d                ; answer
    xor     r10d, r10d              ; mask

.mask_loop:
    inc     r10d
    cmp     r10d, r11d
    jge     .done
    xor     eax, eax                ; subset OR
    xor     ecx, ecx
.bit_loop:
    cmp     ecx, esi
    jge     .check
    bt      r10d, ecx
    jnc     .bit_next
    or      eax, dword [rdi + rcx*4]
.bit_next:
    inc     ecx
    jmp     .bit_loop
.check:
    cmp     eax, r8d
    jne     .mask_loop
    inc     r9d
    jmp     .mask_loop

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
