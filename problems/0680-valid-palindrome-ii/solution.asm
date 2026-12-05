; LeetCode 680. Valid Palindrome II
; bool validPalindrome(char *s)
; 双指针；遇到不匹配时，尝试跳过左边或右边一个字符。
;
; System V AMD64 ABI: rdi = s, 返回值 al

default rel

section .text
global validPalindrome
validPalindrome:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi

    xor     eax, eax
.find_end:
    cmp     byte [rbx + rax], 0
    je      .setup
    inc     eax
    jmp     .find_end

.setup:
    xor     r12d, r12d
    lea     r13d, [rax - 1]

.loop:
    cmp     r12d, r13d
    jge     .true
    mov     al, byte [rbx + r12]
    cmp     al, byte [rbx + r13]
    jne     .mismatch
    inc     r12d
    dec     r13d
    jmp     .loop

.mismatch:
    mov     rdi, rbx
    lea     esi, [r12 + 1]
    mov     edx, r13d
    call    pal_range
    test    al, al
    jnz     .true

    mov     rdi, rbx
    mov     esi, r12d
    lea     edx, [r13 - 1]
    call    pal_range
    test    al, al
    jnz     .true

    xor     eax, eax
    jmp     .done

.true:
    mov     eax, 1

.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

; bool pal_range(char *s, int l, int r)
pal_range:
.loop:
    cmp     esi, edx
    jge     .yes
    mov     al, byte [rdi + rsi]
    cmp     al, byte [rdi + rdx]
    jne     .no
    inc     esi
    dec     edx
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
