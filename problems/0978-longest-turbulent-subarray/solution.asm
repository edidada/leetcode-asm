; LeetCode 978. Longest Turbulent Subarray
; int maxTurbulenceSize(int* arr, int arrSize)
;
; 相邻比较的符号交替出现即可延长湍流段，否则重新开始。

section .text
global maxTurbulenceSize
maxTurbulenceSize:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi

    mov     r13d, 1            ; 最优
    mov     r14d, 1            ; 当前长度
    xor     r15d, r15d         ; 上一个符号
    mov     ecx, 1             ; i
.loop:
    cmp     ecx, r12d
    jge     .done
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]      ; 当前
    mov     eax, ecx
    dec     eax
    movsxd  rax, eax
    mov     eax, [rbx + rax*4]      ; 前一个
    xor     r8d, r8d
    cmp     edx, eax
    jg      .up
    jl      .dn
    jmp     .zero
.up:
    mov     r8d, 1
    jmp     .chk
.dn:
    mov     r8d, -1
.chk:
    test    r15d, r15d
    jz      .restart
    mov     eax, r15d
    imul    eax, r8d
    cmp     eax, 0
    jge     .restart
    inc     r14d
    jmp     .upd
.restart:
    mov     r14d, 2
.upd:
    mov     r15d, r8d
    cmp     r14d, r13d
    jle     .n
    mov     r13d, r14d
.n:
    inc     ecx
    jmp     .loop
.zero:
    mov     r14d, 1
    xor     r15d, r15d
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r13d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits