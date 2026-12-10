; LeetCode 1410. HTML Entity Parser
; char* entityParser(char* text)
;
; 扫一遍字符串，遇到 '&' 尝试匹配 6 种实体，匹配上就输出对应字符。

section .bss
align 16
ob10: resb 100005

section .text
global entityParser
entityParser:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    lea     r8, [rel ob10]
    xor     r9d, r9d
    xor     r10d, r10d
.l:
    movsxd  rax, r9d
    movzx   ecx, byte [rbx + rax]
    test    ecx, ecx
    jz      .done
    cmp     ecx, '&'
    jne     .emit

    ; "&quot;"
    cmp     dword [rbx + rax + 1], 0x746f7571
    jne     .t2
    cmp     byte [rbx + rax + 5], ';'
    jne     .t2
    mov     cl, 34
    add     r9d, 5
    jmp     .emit
.t2:
    ; "&apos;"
    cmp     dword [rbx + rax + 1], 0x736f7061
    jne     .t3
    cmp     byte [rbx + rax + 5], ';'
    jne     .t3
    mov     cl, 39
    add     r9d, 5
    jmp     .emit
.t3:
    ; "&amp;"
    cmp     dword [rbx + rax + 1], 0x3b706d61
    jne     .t4
    mov     cl, '&'
    add     r9d, 4
    jmp     .emit
.t4:
    ; "&gt;"
    cmp     byte [rbx + rax + 1], 'g'
    jne     .t5
    cmp     word [rbx + rax + 2], 0x3b74
    jne     .t5
    mov     cl, '>'
    add     r9d, 3
    jmp     .emit
.t5:
    ; "&lt;"
    cmp     byte [rbx + rax + 1], 'l'
    jne     .t6
    cmp     word [rbx + rax + 2], 0x3b74
    jne     .t6
    mov     cl, '<'
    add     r9d, 3
    jmp     .emit
.t6:
    ; "&frasl;"
    cmp     dword [rbx + rax + 1], 0x73617266
    jne     .amp
    cmp     byte [rbx + rax + 5], 'l'
    jne     .amp
    cmp     byte [rbx + rax + 6], ';'
    jne     .amp
    mov     cl, '/'
    add     r9d, 6
    jmp     .emit
.amp:
    mov     cl, '&'
.emit:
    movsxd  rax, r10d
    mov     [r8 + rax], cl
    inc     r10d
    inc     r9d
    jmp     .l
.done:
    movsxd  rax, r10d
    mov     byte [r8 + rax], 0
    mov     rax, r8
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
