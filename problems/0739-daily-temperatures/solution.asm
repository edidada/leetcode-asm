; 739. Daily Temperatures
; int* dailyTemperatures(int *t, int n, int *returnSize)
; 单调栈存下标：栈内温度单调不增，遇到更高温度就弹栈回填距离。
default rel
extern malloc
section .text
global dailyTemperatures
dailyTemperatures:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    movsxd  r13, esi
    mov     [rdx], esi
    movsxd  rdi, esi
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     r15, rax
    movsxd  rdi, r13d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     rbx, rax
    xor     ecx, ecx
.zero:
    cmp     ecx, r13d
    jge     .scan
    movsxd  rax, ecx
    mov     dword [r15 + rax*4], 0
    inc     ecx
    jmp     .zero
.scan:
    xor     r14d, r14d
    xor     ecx, ecx
.loop:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
.while:
    test    r14d, r14d
    jz      .push
    movsxd  r8, r14d
    dec     r8
    movsxd  r9, dword [rbx + r8*4]
    mov     r10d, [r12 + r9*4]
    cmp     r10d, edx
    jge     .push
    mov     eax, ecx
    sub     eax, r9d
    mov     [r15 + r9*4], eax
    dec     r14d
    jmp     .while
.push:
    movsxd  r8, r14d
    mov     [rbx + r8*4], ecx
    inc     r14d
    inc     ecx
    jmp     .loop
.done:
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits