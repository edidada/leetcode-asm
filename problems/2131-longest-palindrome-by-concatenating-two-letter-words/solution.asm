; LeetCode 2131. Longest Palindrome by Concatenating Two Letter Words
; int longestPalindrome(char **words, int wordsSize)
; 统计 26x26 的词频。互为反转的两个词可以成对使用（每对贡献 4），
; 同字母词按对使用（每对贡献 4），最后若有剩余可放一个中心（贡献 2）。

default rel

section .bss
align 4
word_count:
    resd 676

section .text
global longestPalindrome
longestPalindrome:
    lea     r8, [rel word_count]
    xor     ecx, ecx
.clear:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, 676
    jl      .clear

    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .count_done
    mov     rdx, qword [rdi + rcx*8]
    movzx   eax, byte [rdx]
    sub     eax, 'a'
    imul    eax, eax, 26
    movzx   r9d, byte [rdx + 1]
    sub     r9d, 'a'
    add     eax, r9d
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.count_done:
    xor     eax, eax                ; answer
    xor     esi, esi                ; 是否有可用的中心
    xor     ecx, ecx                ; a = 0..25

.outer:
    cmp     ecx, 26
    jge     .done
    xor     edx, edx                ; b = 0..25

.inner:
    cmp     edx, 26
    jge     .next_a
    imul    r9d, ecx, 26
    add     r9d, edx
    mov     r10d, dword [r8 + r9*4]
    test    r10d, r10d
    jz      .next_b
    cmp     ecx, edx
    jl      .next_b                 ; 只处理 a >= b 的组合
    je      .same

    ; a > b：与 (b, a) 配对，取二者较小值
    imul    r11d, edx, 26
    add     r11d, ecx
    mov     r11d, dword [r8 + r11*4]
    cmp     r11d, r10d
    cmovg   r10d, r11d
    lea     eax, [rax + r10*4]
    jmp     .next_b

.same:
    ; a == b：每对贡献 4，奇数个时可以留一个作中心
    mov     r11d, r10d
    shr     r10d, 1
    shl     r10d, 2
    add     eax, r10d
    test    r11d, 1
    jz      .next_b
    mov     esi, 1

.next_b:
    inc     edx
    jmp     .inner

.next_a:
    inc     ecx
    jmp     .outer

.done:
    test    esi, esi
    jz      .ret
    add     eax, 2
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
