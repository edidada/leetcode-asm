; LeetCode 135. Candy
; int candy(int *ratings, int ratingsSize)
;
; 先全给 1 颗，再从左到右、从右到左各修正一次，最后求和。

default rel

extern malloc
extern free

section .text

global candy
candy:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14

    mov     r12, rdi
    mov     r13d, esi
    test    r13d, r13d
    jz      .zero

    imul    edi, r13d, 4
    call    malloc wrt ..plt
    mov     r14, rax

    xor     ecx, ecx
.init:
    cmp     ecx, r13d
    jge     .init2
    mov     dword [r14 + rcx*4], 1
    inc     ecx
    jmp     .init
.init2:
    mov     ecx, 1
.ll:
    cmp     ecx, r13d
    jge     .ll2
    mov     eax, [r12 + rcx*4]
    mov     edx, [r12 + rcx*4 - 4]
    cmp     eax, edx
    jle     .lln
    mov     eax, [r14 + rcx*4 - 4]
    inc     eax
    mov     [r14 + rcx*4], eax
.lln:
    inc     ecx
    jmp     .ll
.ll2:
    mov     ecx, r13d
    sub     ecx, 2
.rl:
    test    ecx, ecx
    js      .rl2
    mov     eax, [r12 + rcx*4]
    mov     edx, [r12 + rcx*4 + 4]
    cmp     eax, edx
    jle     .rln
    mov     eax, [r14 + rcx*4]
    mov     edx, [r14 + rcx*4 + 4]
    cmp     eax, edx
    jg      .rln
    lea     edx, [rdx + 1]
    mov     [r14 + rcx*4], edx
.rln:
    dec     ecx
    jmp     .rl
.rl2:
    xor     ebx, ebx
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .sd
    add     ebx, [r14 + rcx*4]
    inc     ecx
    jmp     .sum
.sd:
    mov     rdi, r14
    call    free wrt ..plt
    mov     eax, ebx
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits