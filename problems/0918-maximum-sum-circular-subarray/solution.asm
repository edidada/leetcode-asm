; LeetCode 918. Maximum Sum Circular Subarray
; int maxSubarraySumCircular(int* nums, int numsSize)
;
; 环形最大子段和 = max(普通最大子段和, 总和 - 最小子段和)。
; 全为负数时只能取普通最大子段和。

section .text
global maxSubarraySumCircular
maxSubarraySumCircular:
    push    rbx
    push    r12

    mov     rbx, rdi
    mov     r12d, esi

    ; kadane 最大
    mov     r8d, [rbx]         ; curMax
    mov     r9d, r8d           ; bestMax
    ; kadane 最小
    mov     r10d, r8d          ; curMin
    mov     r11d, r8d          ; bestMin
    mov     eax, r8d           ; total
    mov     ecx, 1
.loop:
    cmp     ecx, r12d
    jge     .end
    movsxd  rdx, ecx
    mov     edx, [rbx + rdx*4]
    add     eax, edx
    ; curMax = max(v, curMax+v)
    add     r8d, edx
    cmp     r8d, edx
    jle     .setmax
    jmp     .maxdone
.setmax:
    mov     r8d, edx
.maxdone:
    cmp     r8d, r9d
    jle     .maxok
    mov     r9d, r8d
.maxok:
    ; curMin = min(v, curMin+v)
    add     r10d, edx
    cmp     r10d, edx
    jge     .setmin
    jmp     .mindone
.setmin:
    mov     r10d, edx
.mindone:
    cmp     r10d, r11d
    jge     .minok
    mov     r11d, r10d
.minok:
    inc     ecx
    jmp     .loop
.end:
    ; 若 bestMax <= 0，说明全为非正数
    test    r9d, r9d
    jg      .circ
    mov     eax, r9d
    jmp     .ret
.circ:
    mov     edx, eax
    sub     edx, r11d          ; total - bestMin
    cmp     edx, r9d
    jle     .retmax
    mov     r9d, edx
.retmax:
    mov     eax, r9d
.ret:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits