; LeetCode 31. Next Permutation
; void nextPermutation(int *nums, int numsSize)
;
; 原地算法：从右往左找第一个 nums[i] < nums[i+1] 的位置 i；
;   - 找不到说明整个数组降序，直接整体反转；
;   - 找到则再从右往左找第一个 nums[j] > nums[i]，交换后反转 i+1 到末尾。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text

global nextPermutation
nextPermutation:
    movsxd  rsi, esi                ; n
    mov     rax, rdi                ; nums
    lea     rcx, [rsi - 2]          ; i = n-2
.find_i:
    cmp     rcx, 0
    jl      .reverse_all
    mov     edx, dword [rax + rcx*4]
    mov     r8d, dword [rax + rcx*4 + 4]
    cmp     edx, r8d
    jl      .found
    dec     rcx
    jmp     .find_i
.found:
    lea     r9, [rsi - 1]           ; j = n-1
.find_j:
    mov     r8d, dword [rax + r9*4]
    mov     edx, dword [rax + rcx*4]
    cmp     r8d, edx
    jg      .swap
    dec     r9
    jmp     .find_j
.swap:
    mov     edx, dword [rax + rcx*4]
    mov     r8d, dword [rax + r9*4]
    mov     dword [rax + rcx*4], r8d
    mov     dword [rax + r9*4], edx
    lea     r9, [rcx + 1]
    lea     r10, [rsi - 1]
    jmp     .reverse
.reverse_all:
    xor     r9d, r9d
    lea     r10, [rsi - 1]
.reverse:
    cmp     r9, r10
    jge     .ret
    mov     edx, dword [rax + r9*4]
    mov     r8d, dword [rax + r10*4]
    mov     dword [rax + r9*4], r8d
    mov     dword [rax + r10*4], edx
    inc     r9
    dec     r10
    jmp     .reverse
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
