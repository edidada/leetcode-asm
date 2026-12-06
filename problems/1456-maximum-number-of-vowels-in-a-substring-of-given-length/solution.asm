; LeetCode 1456. Maximum Number of Vowels in a Substring of Given Length
; int maxVowels(char *s, int k)
; 滑动窗口维护长度为 k 的子串中元音的数量，取最大值。
;
; System V AMD64 ABI: rdi = s, esi 未使用, edx = k
; 元音位掩码：'a','e','i','o','u' 对应 (c - 'a') 的位 0,4,8,14,20。

default rel

section .text
global maxVowels
maxVowels:
    mov     r10d, 0x104111          ; 元音位掩码
    xor     eax, eax                ; 当前窗口元音数
    xor     r9d, r9d                ; 最大值
    xor     ecx, ecx                ; 下标
.init:
    cmp     ecx, edx
    jge     .init_done
    movzx   r8d, byte [rdi + rcx]
    sub     r8d, 'a'
    cmp     r8d, 20
    ja      .init_next
    bt      r10d, r8d
    jnc     .init_next
    inc     eax
.init_next:
    inc     ecx
    jmp     .init

.init_done:
    mov     r9d, eax
    mov     ecx, edx                ; 从第 k 个字符开始滑动
.slide:
    movzx   r8d, byte [rdi + rcx]
    test    r8b, r8b
    jz      .done
    mov     r11d, ecx
    sub     r11d, edx               ; i - k，移出窗口
    movzx   r8d, byte [rdi + r11]
    sub     r8d, 'a'
    cmp     r8d, 20
    ja      .add
    bt      r10d, r8d
    jnc     .add
    dec     eax
.add:
    movzx   r8d, byte [rdi + rcx]
    sub     r8d, 'a'
    cmp     r8d, 20
    ja      .after_add
    bt      r10d, r8d
    jnc     .after_add
    inc     eax
.after_add:
    cmp     eax, r9d
    jle     .slide_next
    mov     r9d, eax
.slide_next:
    inc     ecx
    jmp     .slide

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
