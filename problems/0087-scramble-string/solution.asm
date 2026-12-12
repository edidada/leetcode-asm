; LeetCode 87. Scramble String
; bool isScramble(char *s1, char *s2)

default rel

section .bss
align 8
sc_s1:   resq 1
sc_s2:   resq 1
sc_memo: resd 29791

section .text

; sc_solve(edi = i, esi = j, edx = len) -> eax
sc_solve:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx

    mov     eax, r14d
    imul    eax, eax, 31
    add     eax, r12d
    imul    eax, eax, 31
    add     eax, r13d
    lea     rbx, [rel sc_memo]
    movsxd  rcx, eax
    mov     edx, [rbx + rcx*4]
    cmp     edx, -1
    jne     .ret_memo

    xor     r15d, r15d
    cmp     r14d, 1
    jne     .split

    mov     rax, [rel sc_s1]
    movsxd  rcx, r12d
    movzx   edx, byte [rax + rcx]
    mov     rax, [rel sc_s2]
    movsxd  rcx, r13d
    movzx   eax, byte [rax + rcx]
    cmp     edx, eax
    jne     .store
    mov     r15d, 1
    jmp     .store

.split:
    mov     ebp, 1
.k_loop:
    cmp     ebp, r14d
    jge     .store

    mov     edi, r12d
    mov     esi, r13d
    mov     edx, ebp
    call    sc_solve
    test    eax, eax
    jz      .try2
    mov     edi, r12d
    add     edi, ebp
    mov     esi, r13d
    add     esi, ebp
    mov     edx, r14d
    sub     edx, ebp
    call    sc_solve
    test    eax, eax
    jnz     .found
.try2:
    mov     edi, r12d
    mov     esi, r13d
    add     esi, r14d
    sub     esi, ebp
    mov     edx, ebp
    call    sc_solve
    test    eax, eax
    jz      .k_next
    mov     edi, r12d
    add     edi, ebp
    mov     esi, r13d
    mov     edx, r14d
    sub     edx, ebp
    call    sc_solve
    test    eax, eax
    jnz     .found
.k_next:
    inc     ebp
    jmp     .k_loop

.found:
    mov     r15d, 1

.store:
    mov     eax, r14d
    imul    eax, eax, 31
    add     eax, r12d
    imul    eax, eax, 31
    add     eax, r13d
    lea     rbx, [rel sc_memo]
    movsxd  rcx, eax
    mov     [rbx + rcx*4], r15d
    mov     eax, r15d
    jmp     .done

.ret_memo:
    mov     eax, edx

.done:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global isScramble
isScramble:
    push    rbx
    push    r12
    sub     rsp, 8

    mov     [rel sc_s1], rdi
    mov     [rel sc_s2], rsi

    lea     rdi, [rel sc_memo]
    mov     eax, -1
    mov     ecx, 29791
    rep stosd

    mov     rbx, [rel sc_s1]
    xor     r12d, r12d
.len:
    movsxd  rax, r12d
    cmp     byte [rbx + rax], 0
    je      .len_done
    inc     r12d
    jmp     .len
.len_done:
    xor     edi, edi
    xor     esi, esi
    mov     edx, r12d
    call    sc_solve

    test    eax, eax
    setne   al
    movzx   eax, al

    add     rsp, 8
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
