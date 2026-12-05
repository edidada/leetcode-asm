; LeetCode 9. Palindrome Number
; bool isPalindrome(int x)
; 负数一定不是回文；非负数用 64 位累加器反转后与原文比较。
;
; System V AMD64 ABI: edi = x, 返回值 al

default rel

section .text
global isPalindrome
isPalindrome:
    test    edi, edi
    js      .false
    movsxd  r11, edi                ; original
    movsxd  r8, edi                 ; value
    xor     r9d, r9d                ; reversed = 0
    mov     r10d, 10

.loop:
    test    r8, r8
    jz      .check
    mov     rax, r8
    xor     edx, edx
    div     r10                     ; rax = value / 10, rdx = value % 10
    mov     r8, rax
    imul    r9, r9, 10
    add     r9, rdx
    jmp     .loop

.check:
    cmp     r9, r11
    sete    al
    movzx   eax, al
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
