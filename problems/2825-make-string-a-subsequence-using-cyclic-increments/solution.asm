; LeetCode 2825. Make String a Subsequence Using Cyclic Increments
; bool canMakeSubsequence(char *str1, char *str2)
; 双指针：str1 的字符可以保持不变，或加一后循环（'z' 变 'a'）。
;
; System V AMD64 ABI: rdi = str1, rsi = str2, 返回值 eax

default rel

section .text
global canMakeSubsequence
canMakeSubsequence:
    xor     ecx, ecx                ; str1 下标
    xor     edx, edx                ; str2 下标
.loop:
    mov     r8b, byte [rsi + rdx]
    test    r8b, r8b
    jz      .true
    mov     r9b, byte [rdi + rcx]
    test    r9b, r9b
    jz      .false
    cmp     r9b, r8b
    je      .advance
    mov     r10b, r9b
    inc     r10b
    cmp     r10b, 'z'
    jle     .check_next
    mov     r10b, 'a'
.check_next:
    cmp     r10b, r8b
    jne     .next_i
.advance:
    inc     edx
.next_i:
    inc     ecx
    jmp     .loop
.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
