; LeetCode 2357. Make Array Zero by Subtracting Equal Amounts
; int minimumOperationsZero(int *nums, int numsSize)
; 每次操作只能选一个正数 x，把所有正数减去 x。答案就是不同正数的个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
minops_seen:
    resb 101

section .text
global minimumOperationsZero
minimumOperationsZero:
    lea     r8, [rel minops_seen]
    xor     ecx, ecx
.zero:
    cmp     ecx, 101
    jge     .scan
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .zero

.scan:
    xor     eax, eax                ; distinct positive count
    xor     ecx, ecx
.scan_loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    test    edx, edx
    jle     .next
    cmp     byte [r8 + rdx], 0
    jne     .next
    mov     byte [r8 + rdx], 1
    inc     eax
.next:
    inc     ecx
    jmp     .scan_loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
