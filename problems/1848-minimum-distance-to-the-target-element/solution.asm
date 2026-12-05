; LeetCode 1848. Minimum Distance to the Target Element
; int getMinDistance(int *nums, int numsSize, int target, int start)
; 扫描数组，对所有等于 target 的位置计算 |i - start|，取最小值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target, ecx = start,
;                     返回值 eax

default rel

section .text
global getMinDistance
getMinDistance:
    mov     r8d, 0x7fffffff         ; 最小距离
    xor     eax, eax                ; 下标

.loop:
    cmp     eax, esi
    jge     .done
    cmp     dword [rdi + rax*4], edx
    jne     .next

    mov     r9d, eax
    sub     r9d, ecx                ; i - start
    mov     r10d, r9d
    neg     r10d
    cmovs   r10d, r9d               ; |i - start|
    cmp     r10d, r8d
    jge     .next
    mov     r8d, r10d

.next:
    inc     eax
    jmp     .loop

.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
