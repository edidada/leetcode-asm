; LeetCode 3819. Rotate Non Negative Elements
; int *rotateElements(int *nums, int numsSize, int k, int *returnSize)
; 把非负元素按原顺序取出，左旋 k % m 位后填回原来的非负位置，其它位置保持负数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize

default rel

section .bss
align 8
rn_buf:     resd 100005
rn_res:     resd 100005

section .text
global rotateElements
rotateElements:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r15, rcx                ; returnSize
    lea     r14, [rel rn_buf]

    xor     r8d, r8d                ; 非负元素个数
    xor     ecx, ecx
.collect:
    cmp     ecx, r13d
    jge     .rotate_prep
    mov     eax, dword [r12 + rcx*4]
    test    eax, eax
    js      .cnext
    mov     dword [r14 + r8*4], eax
    inc     r8d
.cnext:
    inc     ecx
    jmp     .collect

.rotate_prep:
    test    r8d, r8d
    jz      .write_back
    mov     eax, edx                ; k
    xor     edx, edx
    div     r8d                     ; k % m
    mov     r11d, edx               ; 偏移
.write_back:
    xor     ecx, ecx                ; 数组下标
    xor     r9d, r9d                ; 非负元素序号
.fill:
    cmp     ecx, r13d
    jge     .copy_out
    mov     eax, dword [r12 + rcx*4]
    test    eax, eax
    js      .fnext
    mov     eax, r9d
    add     eax, r11d
    cmp     eax, r8d
    jl      .no_wrap
    sub     eax, r8d
.no_wrap:
    cdqe
    mov     eax, dword [r14 + rax*4]
    mov     dword [r12 + rcx*4], eax
    inc     r9d
.fnext:
    inc     ecx
    jmp     .fill

.copy_out:
    lea     r10, [rel rn_res]
    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .fin
    mov     eax, dword [r12 + rcx*4]
    mov     dword [r10 + rcx*4], eax
    inc     ecx
    jmp     .copy
.fin:
    mov     dword [r15], r13d
    mov     rax, r10
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits