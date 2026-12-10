; LeetCode 1111. Maximum Nesting Depth of Two Valid Parentheses Strings
; int* maxDepthAfterSplit(char* seq, int* returnSize)
;
; 按当前深度的奇偶分组：'(' 用分层前的深度取奇偶、')' 用分层后的深度取奇偶。
; 这样同一组的深度都摊到 0/1 之间，最大值就是 ceil(原最大深度 / 2)。

extern malloc

section .bss
align 4
md_out: resd 10005

section .text
global maxDepthAfterSplit
maxDepthAfterSplit:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12, rsi
    xor     ecx, ecx
.ln:
    cmp     byte [rbx + rcx], 0
    je      .lnd
    inc     ecx
    jmp     .ln
.lnd:
    mov     r13d, ecx
    lea     r14, [rel md_out]
    xor     r15d, r15d
    xor     ecx, ecx
.s:
    cmp     ecx, r13d
    jge     .sd
    movsxd  rax, ecx
    movzx   eax, byte [rbx + rax]
    cmp     al, '('
    jne     .close
    mov     eax, r15d
    and     eax, 1
    movsxd  rdx, ecx
    mov     [r14 + rdx*4], eax
    inc     r15d
    jmp     .n
.close:
    dec     r15d
    mov     eax, r15d
    and     eax, 1
    movsxd  rdx, ecx
    mov     [r14 + rdx*4], eax
.n:
    inc     ecx
    jmp     .s
.sd:
    movsxd  rdi, r13d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     rbx, rax
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    mov     [r12], r13d
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits