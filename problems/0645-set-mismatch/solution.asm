; LeetCode 645. Set Mismatch
; int *findErrorNums(int *nums, int numsSize, int *returnSize)
; 统计 1..n 的出现次数，找出出现两次和出现零次的数字。
;
; System V AMD64 ABI: rdi = nums, esi = n, rdx = returnSize

default rel

section .bss
align 4
mismatch_counts:
    resd 10001
mismatch_result:
    resd 2

section .text
global findErrorNums
findErrorNums:
    mov     r10, rdx                ; returnSize
    lea     r8, [rel mismatch_counts]

    xor     eax, eax
.zero:
    cmp     eax, esi
    jg      .count
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zero

.count:
    xor     eax, eax
.count_loop:
    cmp     eax, esi
    jge     .scan
    mov     edx, dword [rdi + rax*4]
    inc     dword [r8 + rdx*4]
    inc     eax
    jmp     .count_loop

.scan:
    lea     r9, [rel mismatch_result]
    xor     ecx, ecx                ; duplicate
    xor     edx, edx                ; missing
    mov     eax, 1
.scan_loop:
    cmp     eax, esi
    jg      .done
    cmp     dword [r8 + rax*4], 2
    jne     .not_duplicate
    mov     ecx, eax
.not_duplicate:
    cmp     dword [r8 + rax*4], 0
    jne     .next
    mov     edx, eax
.next:
    inc     eax
    jmp     .scan_loop

.done:
    mov     dword [r9], ecx
    mov     dword [r9 + 4], edx
    mov     dword [r10], 2
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
