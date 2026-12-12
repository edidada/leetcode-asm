; LeetCode 71. Simplify Path
; char *simplifyPath(char *path)

default rel

extern malloc

section .bss
align 8
sp_out:  resb 8192
sp_lens: resd 512

section .text

global simplifyPath
simplifyPath:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    xor     r12d, r12d
    xor     r13d, r13d
    xor     r14d, r14d
    lea     r15, [rel sp_out]

.loop:
    movsxd  rax, r12d
    movzx   ecx, byte [rbx + rax]
    test    ecx, ecx
    jz      .done
    cmp     ecx, 47
    jne     .token
    inc     r12d
    jmp     .loop

.token:
    mov     r8d, r12d
.scan:
    movsxd  rax, r8d
    movzx   ecx, byte [rbx + rax]
    test    ecx, ecx
    jz      .scan_done
    cmp     ecx, 47
    je      .scan_done
    inc     r8d
    jmp     .scan
.scan_done:
    mov     r9d, r8d
    sub     r9d, r12d
    cmp     r9d, 1
    jne     .not_dot
    movsxd  rax, r12d
    cmp     byte [rbx + rax], 46
    je      .skip
.not_dot:
    cmp     r9d, 2
    jne     .push
    movsxd  rax, r12d
    cmp     byte [rbx + rax], 46
    jne     .push
    cmp     byte [rbx + rax + 1], 46
    jne     .push
    test    r14d, r14d
    jz      .skip
    dec     r14d
    test    r14d, r14d
    jz      .pop_zero
    lea     rax, [rel sp_lens]
    movsxd  rcx, r14d
    dec     rcx
    mov     r13d, [rax + rcx*4]
    jmp     .skip
.pop_zero:
    xor     r13d, r13d
    jmp     .skip

.push:
    movsxd  rax, r13d
    mov     byte [r15 + rax], 47
    inc     r13d
    mov     r10d, r12d
.copy:
    cmp     r10d, r8d
    jge     .copy_done
    movsxd  rax, r10d
    movzx   ecx, byte [rbx + rax]
    movsxd  rdx, r13d
    mov     [r15 + rdx], cl
    inc     r13d
    inc     r10d
    jmp     .copy
.copy_done:
    lea     rax, [rel sp_lens]
    movsxd  rcx, r14d
    mov     [rax + rcx*4], r13d
    inc     r14d

.skip:
    mov     r12d, r8d
    jmp     .loop

.done:
    test    r13d, r13d
    jnz     .term
    mov     byte [r15], 47
    mov     r13d, 1
.term:
    movsxd  rax, r13d
    mov     byte [r15 + rax], 0
    mov     edi, r13d
    inc     edi
    call    malloc wrt ..plt
    xor     ecx, ecx
.dup:
    cmp     ecx, r13d
    jg      .dup_done
    movsxd  rdx, ecx
    movzx   esi, byte [r15 + rdx]
    mov     [rax + rdx], sil
    inc     ecx
    jmp     .dup
.dup_done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
