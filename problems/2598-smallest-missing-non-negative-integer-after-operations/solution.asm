; LeetCode 2598. Smallest Missing Non-negative Integer After Operations
; int findSmallestInteger(int *nums, int numsSize, int value)
; 统计每个余数出现的次数，然后从 0 开始逐个消耗对应余数的计数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = value

default rel

section .bss
align 4
smi_cnt: resd 100001

section .text
global findSmallestInteger
findSmallestInteger:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    lea     rbx, [rel smi_cnt]

    ; 清空 value 个桶
    mov     rdi, rbx
    xor     eax, eax
    mov     ecx, r14d
    rep stosd

    xor     ecx, ecx
.count:
    cmp     ecx, r13d
    jge     .find
    mov     eax, dword [r12 + rcx*4]
    cdq
    idiv    r14d
    test    edx, edx
    jns     .nonneg
    add     edx, r14d
.nonneg:
    inc     dword [rbx + rdx*4]
    inc     ecx
    jmp     .count

.find:
    xor     r15d, r15d              ; m = 0
.scan:
    mov     eax, r15d
    cdq
    idiv    r14d
    cmp     dword [rbx + rdx*4], 0
    jle     .done
    dec     dword [rbx + rdx*4]
    inc     r15d
    jmp     .scan

.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
