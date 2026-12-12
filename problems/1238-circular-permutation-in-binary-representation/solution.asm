; LeetCode 1238. Circular Permutation in Binary Representation
; int* circularPermutation(int n, int start, int* returnSize)
;
; 格雷码 g(i) = i ^ (i >> 1)，全部异或 start 后依然是合法循环排列。

extern malloc

section .text
global circularPermutation
circularPermutation:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi                 ; n
    mov     r13d, esi                 ; start
    mov     r14, rdx                  ; returnSize
    mov     eax, 1
    mov     ecx, r12d
    shl     eax, cl
    mov     r15d, eax                 ; size = 1 << n
    mov     [r14], eax

    movsxd  rdi, r15d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     rbx, rax

    xor     ecx, ecx
.l:
    cmp     ecx, r15d
    jge     .d
    mov     eax, ecx
    mov     edx, eax
    shr     edx, 1
    xor     eax, edx
    xor     eax, r13d
    movsxd  rdx, ecx
    mov     [rbx + rdx*4], eax
    inc     ecx
    jmp     .l
.d:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits