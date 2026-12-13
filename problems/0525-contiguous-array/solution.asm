; LeetCode 525. Contiguous Array
; int findMaxLength(int *nums, int numsSize)
; 把 0 看成 -1，求前缀和相同的最远下标距离。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global findMaxLength
findMaxLength:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel first525]
    mov     ecx, r13d
    add     ecx, r13d
    inc     ecx
    xor     eax, eax
.z:
    cmp     eax, ecx
    jge     .zd
    mov     dword [r14 + rax*4], -1
    inc     eax
    jmp     .z
.zd:
    xor     r8d, r8d                ; 前缀和
    xor     r9d, r9d                ; i
    xor     r10d, r10d              ; best
.loop:
    cmp     r9d, r13d
    jge     .done
    mov     eax, [r12 + r9*4]
    test    eax, eax
    jz      .dec
    inc     r8d
    jmp     .after
.dec:
    dec     r8d
.after:
    test    r8d, r8d
    jne     .notzero
    mov     eax, r9d
    inc     eax
    cmp     eax, r10d
    jle     .next
    mov     r10d, eax
    jmp     .next
.notzero:
    mov     eax, r8d
    add     eax, r13d
    mov     edx, [r14 + rax*4]
    cmp     edx, -1
    jne     .seen
    mov     [r14 + rax*4], r9d
    jmp     .next
.seen:
    mov     ecx, r9d
    sub     ecx, edx
    cmp     ecx, r10d
    jle     .next
    mov     r10d, ecx
.next:
    inc     r9d
    jmp     .loop
.done:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
first525: resd 200005

section .note.GNU-stack noalloc noexec nowrite progbits