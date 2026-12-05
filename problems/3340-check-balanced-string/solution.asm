; LeetCode 3340. Check Balanced String
; bool isBalanced(char *num)
; 分别累加偶数下标与奇数下标的数字，比较两者是否相等。
;
; System V AMD64 ABI: rdi = num, 返回值 al

default rel

section .text
global isBalanced
isBalanced:
    xor     eax, eax                ; 偶数下标数字和
    xor     edx, edx                ; 奇数下标数字和
    xor     ecx, ecx                ; 下标

.loop:
    mov     r8b, byte [rdi + rcx]
    test    r8b, r8b
    je      .done
    sub     r8b, '0'
    movzx   r9d, r8b
    test    ecx, 1
    jnz     .odd
    add     eax, r9d
    jmp     .next
.odd:
    add     edx, r9d
.next:
    inc     ecx
    jmp     .loop

.done:
    cmp     eax, edx
    sete    al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
