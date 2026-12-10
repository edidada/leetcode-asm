; LeetCode 1328. Break a Palindrome
; char* breakPalindrome(char* palindrome)
;
; 长度为 1 直接返回空串；否则把前半部分第一个非 'a' 改成 'a'；
; 若前半部分全是 'a'，把最后一个字符改成 'b'。

section .rodata
empty28: db 0

section .text
global breakPalindrome
breakPalindrome:
    push    rbx
    push    r12

    mov     rbx, rdi
    xor     r12d, r12d
.len:
    cmp     byte [rbx + r12], 0
    je      .go
    inc     r12d
    jmp     .len
.go:
    cmp     r12d, 1
    jle     .empty

    mov     ecx, r12d
    shr     ecx, 1                    ; 前半长度
    xor     edx, edx
.f:
    cmp     edx, ecx
    jge     .lastb
    cmp     byte [rbx + rdx], 97
    je      .n
    mov     byte [rbx + rdx], 97
    mov     rax, rbx
    jmp     .out
.n:
    inc     edx
    jmp     .f
.lastb:
    mov     eax, r12d
    dec     eax
    movsxd  rax, eax
    mov     byte [rbx + rax], 98
    mov     rax, rbx
    jmp     .out
.empty:
    lea     rax, [rel empty28]
.out:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits