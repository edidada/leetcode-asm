; LeetCode 2929. Distribute Candies Among Children II
; long long distributeCandies(int n, int limit)
;
default rel

section .text
global distributeCandies
distributeCandies:
    push    rbx
    push    r12
    push    r13
    push    r14
    movsxd  rbx, edi
    movsxd  r12, esi
    mov     rdi, rbx
    call    g29
    mov     r13, rax
    mov     rdi, rbx
    sub     rdi, r12
    dec     rdi
    call    g29
    lea     r14, [rax + rax*2]
    sub     r13, r14
    mov     rdi, r12
    add     rdi, r12
    mov     rax, rbx
    sub     rax, rdi
    sub     rax, 2
    mov     rdi, rax
    call    g29
    lea     r14, [rax + rax*2]
    add     r13, r14
    lea     rdi, [r12 + r12*2]
    mov     rax, rbx
    sub     rax, rdi
    sub     rax, 3
    mov     rdi, rax
    call    g29
    sub     r13, rax
    mov     rax, r13
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---- g29: rdi = m，返回 (m+1)(m+2)/2（m<0 时为 0）----
g29:
    test    rdi, rdi
    js      .zero
    lea     rax, [rdi + 1]
    lea     rdx, [rdi + 2]
    imul    rax, rdx
    sar     rax, 1
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
