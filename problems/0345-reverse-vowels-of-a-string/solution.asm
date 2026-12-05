; LeetCode 345. Reverse Vowels of a String
; char *reverseVowels(char *s)
; 双指针从两端找到元音后交换。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .text
global reverseVowels
reverseVowels:
    xor     ecx, ecx
.find_end:
    cmp     byte [rdi + rcx], 0
    je      .setup
    inc     ecx
    jmp     .find_end

.setup:
    dec     ecx                     ; right
    xor     edx, edx                ; left

.loop:
    cmp     edx, ecx
    jge     .done

.skip_left:
    cmp     edx, ecx
    jge     .done
    mov     al, byte [rdi + rdx]
    mov     r8b, al
    or      r8b, 32
    cmp     r8b, 'a'
    je      .left_ok
    cmp     r8b, 'e'
    je      .left_ok
    cmp     r8b, 'i'
    je      .left_ok
    cmp     r8b, 'o'
    je      .left_ok
    cmp     r8b, 'u'
    je      .left_ok
    inc     edx
    jmp     .skip_left

.left_ok:
    mov     al, byte [rdi + rdx]
.skip_right:
    cmp     edx, ecx
    jge     .done
    mov     r8b, byte [rdi + rcx]
    mov     r9b, r8b
    or      r9b, 32
    cmp     r9b, 'a'
    je      .right_ok
    cmp     r9b, 'e'
    je      .right_ok
    cmp     r9b, 'i'
    je      .right_ok
    cmp     r9b, 'o'
    je      .right_ok
    cmp     r9b, 'u'
    je      .right_ok
    dec     ecx
    jmp     .skip_right

.right_ok:
    mov     byte [rdi + rdx], r8b
    mov     byte [rdi + rcx], al
    inc     edx
    dec     ecx
    jmp     .loop

.done:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
