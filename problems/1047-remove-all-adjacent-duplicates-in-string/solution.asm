; LeetCode 1047. Remove All Adjacent Duplicates In String
; char *removeDuplicates(char *s)
; 用结果缓冲区当栈：与栈顶相同就弹出，否则压栈；最后补零返回。
;
; System V AMD64 ABI

default rel

section .bss
rad_stack:
    resb 100002

section .text
global removeDuplicates
removeDuplicates:
    lea     r8, [rel rad_stack]
    xor     ecx, ecx
    xor     edx, edx
.loop:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .done
    test    edx, edx
    jz      .push
    mov     r10d, edx
    dec     r10d
    mov     r9b, byte [r8 + r10]
    cmp     r9b, al
    jne     .push
    dec     edx
    jmp     .next
.push:
    mov     byte [r8 + rdx], al
    inc     edx
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     byte [r8 + rdx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
