; LeetCode 402. Remove K Digits
; char *removeKdigits(char *num, int k)
;
; 单调栈：栈顶比当前位大且还能删就弹出；剩余删除次数从末尾截掉；最后去掉前导零。

default rel

section .bss
align 1
stk402: resb 100002
out402: resb 100002

section .text

global removeKdigits
removeKdigits:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel stk402]
    lea     r15, [rel out402]

    xor     ebx, ebx
    xor     ecx, ecx
.scan:
    movzx   eax, byte [r12 + rcx]
    test    al, al
    jz      .scan_done
    mov     ebp, eax
.pop:
    test    r13d, r13d
    jle     .push
    test    ebx, ebx
    jz      .push
    movzx   eax, byte [r14 + rbx - 1]
    cmp     eax, ebp
    jle     .push
    dec     ebx
    dec     r13d
    jmp     .pop
.push:
    mov     [r14 + rbx], bpl
    inc     ebx
    inc     ecx
    jmp     .scan
.scan_done:
    sub     ebx, r13d
    cmp     ebx, 0
    jge     .strip
    xor     ebx, ebx
.strip:
    xor     ecx, ecx
.strip_loop:
    cmp     ecx, ebx
    jge     .zero
    cmp     byte [r14 + rcx], '0'
    jne     .emit
    inc     ecx
    jmp     .strip_loop
.zero:
    mov     byte [r15], '0'
    mov     byte [r15 + 1], 0
    mov     rax, r15
    jmp     .ret
.emit:
    xor     edx, edx
.emit_loop:
    cmp     ecx, ebx
    jge     .emit_done
    mov     al, [r14 + rcx]
    mov     [r15 + rdx], al
    inc     ecx
    inc     edx
    jmp     .emit_loop
.emit_done:
    mov     byte [r15 + rdx], 0
    mov     rax, r15
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret