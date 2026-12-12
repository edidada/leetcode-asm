; LeetCode 3940. Limit Occurrences in Sorted Array
; int *limitOccurrences(int *nums, int numsSize, int k, int *returnSize)
; 数组已排序：顺序扫描，每个值最多写入 k 个。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize

default rel

section .bss
align 8
lo_out:     resd 100005

section .text
global limitOccurrences
limitOccurrences:
    push    rbx
    mov     rbx, rcx                ; returnSize
    lea     r8, [rel lo_out]
    xor     r9d, r9d                ; 输出个数
    xor     r10d, r10d              ; 当前值已保留个数
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, [rdi + rcx*4]
    test    ecx, ecx
    jz      .first
    mov     r11d, [rdi + rcx*4 - 4]
    cmp     eax, r11d
    je      .same
.first:
    xor     r10d, r10d
.same:
    cmp     r10d, edx
    jge     .skip
    movsxd  r11, r9d
    mov     [r8 + r11*4], eax
    inc     r9d
    inc     r10d
.skip:
    inc     ecx
    jmp     .loop
.done:
    mov     [rbx], r9d
    mov     rax, r8
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits