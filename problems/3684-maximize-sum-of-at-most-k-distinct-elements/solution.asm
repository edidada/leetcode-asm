; LeetCode 3684. Maximize Sum of At Most K Distinct Elements
; int *maxKDistinct(int *nums, int numsSize, int k, int *returnSize)
; 去重 -> 降序排序 -> 取前 min(k, 去重个数) 个。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize

default rel

section .bss
align 4
distinct_buf:   resd 105

section .text
global maxKDistinct
maxKDistinct:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    mov     r15, rcx                ; returnSize
    lea     rbx, [rel distinct_buf]

    xor     ecx, ecx                ; i
    xor     r10d, r10d              ; 去重后个数
.scan:
    cmp     ecx, r13d
    jge     .sort
    mov     eax, dword [r12 + rcx*4]
    xor     edx, edx
    jmp     .find
.find:
    cmp     edx, r10d
    jge     .add
    cmp     eax, dword [rbx + rdx*4]
    je      .next
    inc     edx
    jmp     .find
.add:
    mov     dword [rbx + r10*4], eax
    inc     r10d
.next:
    inc     ecx
    jmp     .scan

.sort:
    xor     ecx, ecx
.outer:
    lea     edx, [rcx + 1]
.inner:
    cmp     edx, r10d
    jge     .next_i
    mov     eax, dword [rbx + rcx*4]
    mov     esi, dword [rbx + rdx*4]
    cmp     esi, eax
    jle     .skip
    mov     dword [rbx + rcx*4], esi
    mov     dword [rbx + rdx*4], eax
.skip:
    inc     edx
    jmp     .inner
.next_i:
    inc     ecx
    cmp     ecx, r10d
    jl      .outer

    mov     eax, r14d
    cmp     eax, r10d
    jle     .have
    mov     eax, r10d
.have:
    test    eax, eax
    js      .zero
    mov     dword [r15], eax
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.zero:
    mov     dword [r15], 0
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
