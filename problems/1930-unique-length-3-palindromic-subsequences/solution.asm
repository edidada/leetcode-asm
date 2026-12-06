; LeetCode 1930. Unique Length-3 Palindromic Subsequences
; int countPalindromicSubsequence(char *s)
; 对每个字符 c，记录它第一次和最后一次出现的下标。若两者之间存在若干
; 不同字符，则每个不同字符 d 都对应唯一的回文 "_d_"（两端为 c），
; 用位掩码统计中间出现过的字符种类数并累加。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global countPalindromicSubsequence
countPalindromicSubsequence:
    push    r14
    push    r15
    sub     rsp, 208                ; first[26] + last[26]

    lea     r8, [rsp]               ; first
    lea     r9, [rsp + 104]         ; last
    mov     ecx, 26
    mov     eax, -1
.init:
    mov     dword [r8 + rcx*4 - 4], eax
    mov     dword [r9 + rcx*4 - 4], eax
    dec     ecx
    jnz     .init

    ; 记录每个字符的首次/末次出现
    xor     ecx, ecx
.scan:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .scan_done
    sub     eax, 'a'
    cmp     dword [r8 + rax*4], -1
    jne     .set_last
    mov     dword [r8 + rax*4], ecx
.set_last:
    mov     dword [r9 + rax*4], ecx
    inc     ecx
    jmp     .scan

.scan_done:
    xor     r14d, r14d              ; 总数
    xor     r15d, r15d              ; 字符 c
.outer:
    cmp     r15d, 26
    jge     .done
    mov     eax, dword [r8 + r15*4]
    test    eax, eax
    js      .next_c
    mov     edx, dword [r9 + r15*4]
    cmp     edx, eax
    jle     .next_c

    xor     r11d, r11d              ; 中间字符位掩码
    lea     ecx, [rax + 1]
.inner:
    cmp     ecx, edx
    jge     .count
    movzx   eax, byte [rdi + rcx]
    sub     eax, 'a'
    bts     r11d, eax
    inc     ecx
    jmp     .inner

.count:
    xor     eax, eax
.pop:
    test    r11d, r11d
    jz      .pop_done
    mov     edx, r11d
    dec     edx
    and     r11d, edx
    inc     eax
    jmp     .pop
.pop_done:
    add     r14d, eax
.next_c:
    inc     r15d
    jmp     .outer

.done:
    mov     eax, r14d
    add     rsp, 208
    pop     r15
    pop     r14
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
