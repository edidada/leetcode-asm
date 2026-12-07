; LeetCode 2384. Largest Palindromic Number
; char *largestPalindromic(char *num)
; 统计每个数字出现次数。从 9 到 0 取成对的数字构成回文串的左半部分，
; 并记录最大的、出现奇数次的数字作为中间字符。
; 注意左半部分不能以 0 开头：当左半部分为空时跳过数字 0。
;
; System V AMD64 ABI: rdi = num, 返回值 rax = 静态缓冲区

default rel

section .bss
lp_cnt:
    resd 10
lp_buf:
    resb 100002

section .text
global largestPalindromic
largestPalindromic:
    push    r12
    push    r13
    lea     r8, [rel lp_cnt]
    xor     ecx, ecx
.zero:
    cmp     ecx, 10
    jge     .zero_done
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero
.zero_done:
    xor     ecx, ecx
.count:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .count_done
    sub     eax, '0'
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count
.count_done:
    lea     r9, [rel lp_buf]
    xor     r11d, r11d              ; half length
    mov     r12d, -1                ; middle digit
    mov     ecx, 9
.pairs:
    cmp     ecx, 0
    jl      .pairs_done
    mov     eax, [r8 + rcx*4]
    test    eax, 1
    jz      .no_mid
    cmp     r12d, -1
    jne     .no_mid
    mov     r12d, ecx
.no_mid:
    shr     eax, 1                  ; number of pairs
    test    eax, eax
    jz      .next_d
    cmp     ecx, 0
    jne     .emit
    test    r11d, r11d              ; no leading zero in the left half
    jz      .next_d
.emit:
    mov     edx, eax
.write:
    test    edx, edx
    jz      .next_d
    mov     eax, ecx
    add     eax, '0'
    mov     [r9 + r11], al
    inc     r11d
    dec     edx
    jmp     .write
.next_d:
    dec     ecx
    jmp     .pairs
.pairs_done:
    test    r11d, r11d
    jnz     .build
    cmp     r12d, -1
    je      .only_zero
    mov     eax, r12d
    add     eax, '0'
    mov     [r9], al
    mov     byte [r9 + 1], 0
    jmp     .ret
.only_zero:
    mov     byte [r9], '0'
    mov     byte [r9 + 1], 0
    jmp     .ret
.build:
    mov     r13d, r11d              ; remember half length
    cmp     r12d, -1
    je      .mirror
    mov     eax, r12d
    add     eax, '0'
    mov     [r9 + r11], al
    inc     r11d
.mirror:
    dec     r13d
.mloop:
    cmp     r13d, 0
    jl      .finish
    mov     al, [r9 + r13]
    mov     [r9 + r11], al
    inc     r11d
    dec     r13d
    jmp     .mloop
.finish:
    mov     byte [r9 + r11], 0
.ret:
    lea     rax, [rel lp_buf]
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
