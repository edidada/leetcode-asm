; LeetCode 2108. Find First Palindromic String in the Array
; char *firstPalindrome(char **words, int wordsSize)
; 按顺序检查每个单词，用双指针判断是否回文，返回第一个回文串；
; 若不存在则返回指向空字符串的静态指针。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 rax

default rel

section .rodata
first_palindrome_empty:
    db 0

section .text
global firstPalindrome
firstPalindrome:
    xor     ecx, ecx                ; 单词下标
.outer:
    cmp     ecx, esi
    jge     .none
    mov     r8, qword [rdi + rcx*8] ; 当前单词指针

    xor     edx, edx                ; 求长度
.len:
    cmp     byte [r8 + rdx], 0
    je      .check
    inc     edx
    jmp     .len

.check:
    xor     eax, eax                ; 左指针
    lea     r9d, [rdx - 1]          ; 右指针
.pal:
    cmp     eax, r9d
    jge     .found
    mov     r10b, byte [r8 + rax]
    cmp     r10b, byte [r8 + r9]
    jne     .next
    inc     eax
    dec     r9d
    jmp     .pal

.found:
    mov     rax, r8
    ret

.next:
    inc     ecx
    jmp     .outer

.none:
    lea     rax, [rel first_palindrome_empty]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
