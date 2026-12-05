; LeetCode 3065. Minimum Operations to Exceed Threshold Value I
; int minOperationsThreshold(int *nums, int numsSize, int k)
; 每次只能移除一个严格小于 k 的元素，因此答案就是小于 k 的元素个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .text
global minOperationsThreshold
minOperationsThreshold:
    xor     eax, eax                ; count
    xor     ecx, ecx                ; index
.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, edx
    jge     .next
    inc     eax
.next:
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
