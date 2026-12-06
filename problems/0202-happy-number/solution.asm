; LeetCode 202. Happy Number
; bool isHappy(int n)
; 把数位平方和看成链，用快慢指针判环；环入口为 1 即快乐数。
;
; System V AMD64 ABI

default rel

section .text
global isHappy
isHappy:
    push    rbx
    push    r12
    sub     rsp, 8
    mov     ebx, edi
    mov     r12d, edi
.loop:
    mov     edi, r12d
    call    digit_sq_sum
    mov     r12d, eax
    mov     edi, ebx
    call    digit_sq_sum
    mov     ebx, eax
    mov     edi, ebx
    call    digit_sq_sum
    mov     ebx, eax
    cmp     r12d, ebx
    jne     .loop
    cmp     r12d, 1
    sete    al
    movzx   eax, al
    add     rsp, 8
    pop     r12
    pop     rbx
    ret

digit_sq_sum:
    xor     r9d, r9d
    mov     eax, edi
    mov     r8d, 10
.loop:
    test    eax, eax
    jz      .done
    xor     edx, edx
    div     r8d
    mov     ecx, edx
    imul    ecx, ecx
    add     r9d, ecx
    jmp     .loop
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
