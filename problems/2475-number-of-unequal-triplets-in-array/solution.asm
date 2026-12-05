; LeetCode 2475. Number of Unequal Triplets in Array
; int unequalTriplets(int *nums, int numsSize)
; 三重循环枚举 i < j < k，统计三个元素两两不相等的三元组数量。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global unequalTriplets
unequalTriplets:
    xor     eax, eax                ; count
    xor     ecx, ecx                ; i
.i_loop:
    cmp     ecx, esi
    jge     .done
    lea     edx, [rcx + 1]          ; j
.j_loop:
    cmp     edx, esi
    jge     .i_next
    lea     r8d, [rdx + 1]          ; k
.k_loop:
    cmp     r8d, esi
    jge     .j_next
    mov     r9d, dword [rdi + rcx*4]
    cmp     r9d, dword [rdi + rdx*4]
    je      .k_next
    cmp     r9d, dword [rdi + r8*4]
    je      .k_next
    mov     r10d, dword [rdi + rdx*4]
    cmp     r10d, dword [rdi + r8*4]
    je      .k_next
    inc     eax
.k_next:
    inc     r8d
    jmp     .k_loop
.j_next:
    inc     edx
    jmp     .j_loop
.i_next:
    inc     ecx
    jmp     .i_loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
