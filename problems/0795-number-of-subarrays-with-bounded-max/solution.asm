; 795. Number of Subarrays with Bounded Max
; int numSubarrayBoundedMax(int *nums, int numsSize, int left, int right)
; 答案 = 全部元素 <= right 的子数组数 - 全部元素 <= left-1 的子数组数。
default rel
section .text
global numSubarrayBoundedMax
numSubarrayBoundedMax:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     ebx, ecx
    mov     esi, ebx
    call    cnt795
    mov     r14d, eax
    mov     eax, ebx
    sub     eax, 1
    mov     esi, eax
    call    cnt795
    mov     edx, eax
    mov     eax, r14d
    sub     eax, edx
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
cnt795:
    xor     r8d, r8d
    xor     r9d, r9d
    xor     ecx, ecx
.l:
    cmp     ecx, r13d
    jge     .ld
    movsxd  rax, ecx
    mov     eax, [r12 + rax*4]
    cmp     eax, esi
    jg      .rst
    inc     r8d
    add     r9, r8
    jmp     .n
.rst:
    xor     r8d, r8d
.n:
    inc     ecx
    jmp     .l
.ld:
    mov     eax, r9d
    ret
section .note.GNU-stack noalloc noexec nowrite progbits