; LeetCode 3453. Separate Squares I
; double separateSquares(int** squares, int squaresSize, int* squaresColSize)
;
default rel

section .text
global separateSquares
separateSquares:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32
    mov     r12, rdi
    mov     r13d, esi
    xor     r14d, r14d
    mov     r8d, 0x7fffffff
    xor     r9d, r9d
    xor     ecx, ecx
.tl:
    cmp     ecx, r13d
    jge     .td
    movsxd  rax, ecx
    mov     rax, [r12 + rax*8]
    mov     edx, [rax + 4]
    mov     esi, [rax + 8]
    movsxd  rdx, edx
    movsxd  rsi, esi
    mov     rax, rsi
    imul    rax, rsi
    add     r14, rax
    cmp     edx, r8d
    jge     .n1
    mov     r8d, edx
.n1:
    add     edx, esi
    cmp     edx, r9d
    jle     .n2
    mov     r9d, edx
.n2:
    inc     ecx
    jmp     .tl
.td:
    cvtsi2sd xmm0, r8d
    cvtsi2sd xmm1, r9d
    cvtsi2sd xmm4, r14
    mov     eax, 2
    cvtsi2sd xmm5, eax
    divsd   xmm4, xmm5
    mov     r15d, 200
.bs:
    movapd  xmm2, xmm0
    addsd   xmm2, xmm1
    divsd   xmm2, xmm5
    xorpd   xmm3, xmm3
    xor     ecx, ecx
.al:
    cmp     ecx, r13d
    jge     .ald
    movsxd  rax, ecx
    mov     rax, [r12 + rax*8]
    mov     edx, [rax + 4]
    mov     esi, [rax + 8]
    cvtsi2sd xmm6, edx
    cvtsi2sd xmm7, esi
    movapd  xmm8, xmm2
    subsd   xmm8, xmm6
    xorpd   xmm9, xmm9
    comisd  xmm8, xmm9
    jbe     .skip
    comisd  xmm8, xmm7
    jbe     .keep
    movapd  xmm8, xmm7
.keep:
    mulsd   xmm8, xmm7
    addsd   xmm3, xmm8
.skip:
    inc     ecx
    jmp     .al
.ald:
    comisd  xmm3, xmm4
    jae     .gohi
    movapd  xmm0, xmm2
    jmp     .next
.gohi:
    movapd  xmm1, xmm2
.next:
    dec     r15d
    jnz     .bs
    movapd  xmm0, xmm1
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
