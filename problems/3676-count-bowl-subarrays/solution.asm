; LeetCode 3676. Count Bowl Subarrays
; int countBowlSubarrays(int *nums, int numsSize)
; 固定左端后向右扩张，一旦中间最大值不小于左端值就不再可能成碗，可提前剪枝。
;
; System V AMD64 ABI

default rel

section .text
global countBowlSubarrays
countBowlSubarrays:
    xor     eax, eax
    cmp     esi, 3
    jl      .done
    xor     ecx, ecx
.left:
    mov     edx, esi
    sub     edx, 3
    cmp     ecx, edx
    jg      .done
    mov     r8d, dword [rdi + rcx * 4 + 4]
    mov     r9d, dword [rdi + rcx * 4]
    mov     edx, ecx
    add     edx, 2
.right:
    cmp     edx, esi
    jge     .next_left
    cmp     r8d, r9d
    jge     .next_left
    cmp     dword [rdi + rdx * 4], r8d
    jle     .no_count
    inc     eax
.no_count:
    mov     r10d, dword [rdi + rdx * 4]
    cmp     r10d, r8d
    jle     .right_next
    mov     r8d, r10d
.right_next:
    inc     edx
    jmp     .right
.next_left:
    inc     ecx
    jmp     .left
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
