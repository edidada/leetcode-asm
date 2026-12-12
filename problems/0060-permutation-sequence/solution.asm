; LeetCode 60. Permutation Sequence
; char *getPermutation(int n, int k)

default rel

extern malloc

section .bss
align 8
kp_avail: resb 16
kp_n:     resd 1

section .text

global getPermutation
getPermutation:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r13d, edi
    mov     r15d, esi
    lea     edi, [rdi + 1]
    call    malloc wrt ..plt
    mov     r12, rax
    mov     [rel kp_n], r13d

    lea     rbx, [rel kp_avail]
    xor     ecx, ecx
.fill:
    cmp     ecx, r13d
    jge     .fill_done
    mov     eax, ecx
    inc     eax
    add     eax, 48
    movsxd  rdx, ecx
    mov     [rbx + rdx], al
    inc     ecx
    jmp     .fill
.fill_done:
    xor     r14d, r14d
    mov     ecx, r13d
.pos_loop:
    cmp     r14d, r13d
    jge     .finish
    mov     eax, 1
    mov     edx, ecx
    dec     edx
.fac:
    test    edx, edx
    jz      .fac_done
    imul    eax, edx
    dec     edx
    jmp     .fac
.fac_done:
    mov     r9d, eax
    mov     eax, r15d
    dec     eax
    xor     edx, edx
    div     r9d
    mov     r15d, edx
    inc     r15d
    mov     r10d, eax
    xor     edx, edx
    xor     esi, esi
.find:
    cmp     esi, [rel kp_n]
    jge     .finish
    movsxd  rax, esi
    movzx   edi, byte [rbx + rax]
    test    edi, edi
    jz      .find_next
    cmp     edx, r10d
    je      .found
    inc     edx
.find_next:
    inc     esi
    jmp     .find
.found:
    movsxd  rax, r14d
    mov     [r12 + rax], dil
    movsxd  rax, esi
    mov     byte [rbx + rax], 0
    dec     ecx
    inc     r14d
    jmp     .pos_loop
.finish:
    movsxd  rax, r14d
    mov     byte [r12 + rax], 0
    mov     rax, r12

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

