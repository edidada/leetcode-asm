; LeetCode 812. Largest Triangle Area
; double largestTriangleArea(int** points, int pointsSize, int* pointsColSize)
;
; 枚举三点，叉积绝对值取最大，最后除以 2。

section .text
global largestTriangleArea
largestTriangleArea:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r13d, esi          ; n
    xorpd   xmm0, xmm0
    xor     ecx, ecx
.i:
    cmp     ecx, r13d
    jge     .done
    lea     edx, [ecx + 1]
.j:
    cmp     edx, r13d
    jge     .i_next
    lea     r8d, [edx + 1]
.k:
    cmp     r8d, r13d
    jge     .j_next

    mov     rax, [rdi + rcx*8]
    mov     r9d, [rax]
    mov     r10d, [rax + 4]
    mov     rax, [rdi + rdx*8]
    mov     r11d, [rax]
    mov     ebx, [rax + 4]
    mov     rax, [rdi + r8*8]
    mov     r14d, [rax]
    mov     ebp, [rax + 4]

    mov     esi, r11d
    sub     esi, r9d
    mov     eax, ebp
    sub     eax, r10d
    imul    esi, eax
    mov     r15d, r14d
    sub     r15d, r9d
    mov     r12d, ebx
    sub     r12d, r10d
    imul    r15d, r12d
    sub     esi, r15d
    mov     eax, esi
    sar     eax, 31
    xor     esi, eax
    sub     esi, eax
    cvtsi2sd xmm1, esi
    comisd  xmm1, xmm0
    jbe     .kn
    movapd  xmm0, xmm1
.kn:
    inc     r8d
    jmp     .k
.j_next:
    inc     edx
    jmp     .j
.i_next:
    inc     ecx
    jmp     .i
.done:
    movsd   xmm1, [rel half]
    mulsd   xmm0, xmm1
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .rodata
align 8
half: dq 0x3FE0000000000000

section .note.GNU-stack noalloc noexec nowrite progbits