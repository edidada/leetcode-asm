; LeetCode 946. Validate Stack Sequences
; bool validateStackSequences(int* pushed, int pushedSize, int* popped, int poppedSize)
;
; 模拟：按 pushed 顺序入栈，只要栈顶等于 popped[j] 就不断出栈，最后检查 j 是否走完。

%define MAXS 1024

section .bss
align 4
stk: resd MAXS

section .text
global validateStackSequences
validateStackSequences:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi           ; pushed
    mov     r12d, esi
    mov     r13, rdx           ; popped
    mov     r14d, ecx          ; poppedSize
    lea     rbp, [rel stk]
    xor     r15d, r15d         ; 栈顶
    xor     r8d, r8d           ; i
    xor     r9d, r9d           ; j
.push:
    cmp     r8d, r12d
    jge     .done
    movsxd  rax, r8d
    mov     edx, [rbx + rax*4]
    movsxd  rax, r15d
    mov     [rbp + rax*4], edx
    inc     r15d
    inc     r8d
.pop:
    test    r15d, r15d
    jz      .push
    cmp     r9d, r14d
    jge     .push
    mov     eax, r15d
    dec     eax
    movsxd  rax, eax
    mov     edx, [rbp + rax*4]
    movsxd  rax, r9d
    cmp     edx, [r13 + rax*4]
    jne     .push
    dec     r15d
    inc     r9d
    jmp     .pop
.done:
    xor     eax, eax
    cmp     r9d, r14d
    jne     .ret
    mov     eax, 1
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits