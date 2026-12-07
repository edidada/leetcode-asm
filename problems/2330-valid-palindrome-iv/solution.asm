; LeetCode 2330. Valid Palindrome IV
; bool makePalindrome(char *s)
; 双指针从两端向中间比较，统计不对称的字符对数。
; 每次操作可以修改任意一个字符，因此错配对数不超过 2 即可。
;
; System V AMD64 ABI: rdi = s, 返回值 al

default rel

section .text
global makePalindrome
makePalindrome:
    xor     eax, eax                ; mismatch count
    xor     edx, edx                ; length
.len:
    cmp     byte [rdi + rdx], 0
    je      .len_done
    inc     edx
    jmp     .len
.len_done:
    dec     edx                     ; j = n - 1
    xor     ecx, ecx                ; i = 0
.pair:
    cmp     ecx, edx
    jge     .done
    mov     r8b, [rdi + rcx]
    cmp     r8b, [rdi + rdx]
    je      .next
    inc     eax
.next:
    inc     ecx
    dec     edx
    jmp     .pair
.done:
    cmp     eax, 2
    setle   al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
