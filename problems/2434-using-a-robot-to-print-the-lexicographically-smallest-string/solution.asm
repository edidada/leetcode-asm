; LeetCode 2434. Using a Robot to Print the Lexicographically Smallest String
; char *robotWithString(char *s)
; 预计算后缀最小字符；机器人不断把当前字符压栈，只要栈顶不大于剩余字符串的最小字符就出栈。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .bss
align 8
rw_out:
    resb 100005
rw_stack:
    resb 100005
rw_suf:
    resb 100005

section .text
global robotWithString
robotWithString:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r9, rdi                 ; s

    ; 求长度
    xor     r13d, r13d
.len:
    cmp     byte [r9 + r13], 0
    je      .len_done
    inc     r13d
    jmp     .len
.len_done:
    ; 后缀最小值，suf[n] = 255
    lea     r8, [rel rw_suf]
    mov     byte [r8 + r13], 255
    mov     ecx, r13d
    dec     ecx
.suf_loop:
    test    ecx, ecx
    js      .suf_done
    mov     al, byte [r9 + rcx]
    mov     dl, byte [r8 + rcx + 1]
    cmp     al, dl
    jbe     .suf_store
    mov     al, dl
.suf_store:
    mov     byte [r8 + rcx], al
    dec     ecx
    jmp     .suf_loop
.suf_done:
    lea     r14, [rel rw_stack]
    lea     r15, [rel rw_out]
    xor     ebx, ebx                ; 输入下标
    xor     ebp, ebp                ; 栈顶
    xor     r12d, r12d              ; 输出长度

.main:
    cmp     ebx, r13d
    jge     .flush
    mov     al, byte [r9 + rbx]
    mov     byte [r14 + rbp], al
    inc     ebp
    inc     ebx

.flush:
    test    ebp, ebp
    jz      .after_flush
    movzx   eax, byte [r14 + rbp - 1]
    movzx   edx, byte [r8 + rbx]
    cmp     eax, edx
    ja      .after_flush
    dec     ebp
    mov     byte [r15 + r12], al
    inc     r12d
    jmp     .flush

.after_flush:
    cmp     ebx, r13d
    jl      .main

.done:
    mov     byte [r15 + r12], 0
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
