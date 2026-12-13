; 940. Distinct Subsequences II
; int distinctSubseqII(char *s)
; total 为当前不重复子序列数（含空串），last[c] 记录以 c 结尾的方案数。
default rel
section .bss
align 16
last940: resq 26
section .text
global distinctSubseqII
distinctSubseqII:
    push    rbx
    push    r12
    push    r13
    lea     rbx, [rel last940]
    mov     ecx, 26
    xor     eax, eax
.z:
    mov     [rbx + rcx*8 - 8], rax
    dec     ecx
    jnz     .z
    mov     r12, 1
    mov     r13, rdi
.lp:
    movzx   eax, byte [r13]
    test    al, al
    jz      .d
    sub     eax, 97
    movsxd  rax, eax
    mov     r8, [rbx + rax*8]
    mov     r9, r12
    add     r12, r12
    sub     r12, r8
    jns     .pos
    add     r12, 1000000007
.pos:
    cmp     r12, 1000000007
    jb      .nm
    sub     r12, 1000000007
.nm:
    mov     [rbx + rax*8], r9
    inc     r13
    jmp     .lp
.d:
    mov     rax, r12
    dec     rax
    jns     .ok
    add     rax, 1000000007
.ok:
    pop     r13
    pop     r12
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits