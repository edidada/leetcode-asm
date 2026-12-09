; LeetCode 4088. Difference Between Peaks and Valleys
; int peakValleyDifference(int *nums, int numsSize)
; 跳过首尾，中间元素同时大于两侧记为峰、同时小于两侧记为谷，最后做差。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global peakValleyDifference
peakValleyDifference:
    xor     r8d, r8d                ; 峰和
    xor     r9d, r9d                ; 谷和
    mov     ecx, 1
.loop:
    mov     eax, esi
    dec     eax
    cmp     ecx, eax
    jge     .done
    movsxd  rdx, ecx
    mov     eax, [rdi + rdx*4]
    mov     r10d, [rdi + rdx*4 - 4]
    mov     r11d, [rdi + rdx*4 + 4]
    cmp     eax, r10d
    jle     .checkvalley
    cmp     eax, r11d
    jle     .next
    add     r8d, eax
    jmp     .next
.checkvalley:
    cmp     eax, r10d
    jge     .next
    cmp     eax, r11d
    jge     .next
    add     r9d, eax
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r8d
    sub     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits