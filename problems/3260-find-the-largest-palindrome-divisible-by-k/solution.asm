; LeetCode 3260. Find the Largest Palindrome Divisible by K
; char *largestPalindrome(int n, int k)
; 长度为 n 的最大回文数按 k 分类构造：
;   k=1,3,9 : 全 9
;   k=2     : 两端放 8（n=1 放 8）
;   k=4     : 两端及次两端放 8（n=1 放 8）
;   k=5     : 两端放 5（n=1 放 5）
;   k=6     : n<=2 全 6；奇数长度 8+9^l+8+9^l+8，
;             偶数长度 8+9^l+77+9^l+8 （l 见下方）
;   k=8     : 两端各 3 位放 8（n<3 特判）
;   k=7     : 先全 9，再在中心对称位置减去最小的 d 使模 7 为 0
;
; System V AMD64 ABI: edi = n, esi = k, 返回静态缓冲区指针 rax

default rel

section .bss
p_buf:
    resb 100005

section .rodata
pow7:
    db 1, 3, 2, 6, 4, 5

section .text
global largestPalindrome
largestPalindrome:
    push    rbx
    push    r12

    mov     r12d, edi               ; n
    mov     ebx, esi                ; k
    lea     rdi, [rel p_buf]
    test    r12d, r12d
    jle     .empty

    ; 先全部填 9
    mov     ecx, r12d
    mov     al, '9'
    rep     stosb
    mov     byte [rdi], 0
    lea     rdi, [rel p_buf]

    cmp     ebx, 1
    je      .done
    cmp     ebx, 3
    je      .done
    cmp     ebx, 9
    je      .done
    cmp     ebx, 2
    je      .k2
    cmp     ebx, 4
    je      .k4
    cmp     ebx, 5
    je      .k5
    cmp     ebx, 6
    je      .k6
    cmp     ebx, 7
    je      .k7
    cmp     ebx, 8
    je      .k8
    jmp     .done

.k2:
    cmp     r12d, 1
    jne     .k2_multi
    mov     byte [rdi], '8'
    jmp     .done
.k2_multi:
    mov     byte [rdi], '8'
    mov     eax, r12d
    dec     eax
    mov     byte [rdi + rax], '8'
    jmp     .done

.k4:
    cmp     r12d, 1
    jne     .k4_multi
    mov     byte [rdi], '8'
    jmp     .done
.k4_multi:
    mov     byte [rdi], '8'
    mov     byte [rdi + 1], '8'
    mov     eax, r12d
    dec     eax
    mov     byte [rdi + rax], '8'
    mov     eax, r12d
    sub     eax, 2
    mov     byte [rdi + rax], '8'
    jmp     .done

.k5:
    cmp     r12d, 1
    jne     .k5_multi
    mov     byte [rdi], '5'
    jmp     .done
.k5_multi:
    mov     byte [rdi], '5'
    mov     eax, r12d
    dec     eax
    mov     byte [rdi + rax], '5'
    jmp     .done

.k6:
    cmp     r12d, 1
    jne     .k6_n2
    mov     byte [rdi], '6'
    jmp     .done
.k6_n2:
    cmp     r12d, 2
    jne     .k6_big
    mov     byte [rdi], '6'
    mov     byte [rdi + 1], '6'
    jmp     .done
.k6_big:
    ; n >= 3
    test    r12d, 1
    jz      .k6_even
    ; 奇数长度：8 + 9^l + 8 + 9^l + 8，l = n/2 - 1
    mov     eax, r12d
    shr     eax, 1
    dec     eax                     ; l
    mov     byte [rdi], '8'
    mov     byte [rdi + rax + 1], '8'
    mov     ecx, r12d
    dec     ecx
    mov     byte [rdi + rcx], '8'
    jmp     .done
.k6_even:
    ; 偶数长度：8 + 9^l + 77 + 9^l + 8，l = n/2 - 2
    mov     eax, r12d
    shr     eax, 1
    sub     eax, 2                  ; l
    mov     byte [rdi], '8'
    mov     byte [rdi + rax + 1], '7'
    mov     byte [rdi + rax + 2], '7'
    mov     ecx, r12d
    dec     ecx
    mov     byte [rdi + rcx], '8'
    jmp     .done

.k8:
    cmp     r12d, 1
    jne     .k8_n2
    mov     byte [rdi], '8'
    jmp     .done
.k8_n2:
    cmp     r12d, 2
    jne     .k8_big
    mov     byte [rdi], '8'
    mov     byte [rdi + 1], '8'
    jmp     .done
.k8_big:
    mov     byte [rdi], '8'
    mov     byte [rdi + 1], '8'
    mov     byte [rdi + 2], '8'
    mov     eax, r12d
    dec     eax
    mov     byte [rdi + rax], '8'
    mov     eax, r12d
    sub     eax, 2
    mov     byte [rdi + rax], '8'
    mov     eax, r12d
    sub     eax, 3
    mov     byte [rdi + rax], '8'
    jmp     .done

.k7:
    ; p = 10^n mod 7
    mov     r8d, 1
    xor     ecx, ecx
.p7_loop:
    cmp     ecx, r12d
    jge     .p7_done
    imul    r8d, 10
    mov     eax, r8d
    xor     edx, edx
    mov     esi, 7
    div     esi
    mov     r8d, edx
    inc     ecx
    jmp     .p7_loop
.p7_done:
    mov     r9d, r8d
    dec     r9d                     ; S = (10^n - 1) mod 7
    jns     .s_ok
    add     r9d, 7
.s_ok:
    test    r9d, r9d
    jz      .done                   ; 全 9 已经整除 7

    ; 选择中心对称位置 i、j
    mov     ecx, r12d
    shr     ecx, 1
    test    r12d, 1
    jz      .even_n
    mov     r10d, ecx               ; 奇数长度：中心单格
    mov     r11d, ecx
    jmp     .coord
.even_n:
    dec     ecx
    mov     r10d, ecx               ; i = n/2 - 1
    mov     r11d, r12d
    dec     r11d
    sub     r11d, r10d              ; j = n - 1 - i
.coord:
    lea     rsi, [rel pow7]
    mov     eax, r10d
    xor     edx, edx
    mov     ecx, 6
    div     ecx
    movzx   r8d, byte [rsi + rdx]   ; 10^i mod 7
    mov     eax, r11d
    xor     edx, edx
    div     ecx
    movzx   eax, byte [rsi + rdx]   ; 10^j mod 7
    mov     ecx, r8d
    cmp     r10d, r11d
    je      .c_ok
    add     ecx, eax
    cmp     ecx, 7
    jb      .c_ok
    sub     ecx, 7
.c_ok:
    ; 求最小 d in [1,6]，使 d*c ≡ S (mod 7)
    mov     r8d, 1
.solve:
    mov     eax, r8d
    imul    eax, ecx
    xor     edx, edx
    mov     esi, 7
    div     esi
    cmp     edx, r9d
    je      .found
    inc     r8d
    cmp     r8d, 6
    jle     .solve
.found:
    mov     eax, 57
    sub     eax, r8d                ; '9' - d
    mov     byte [rdi + r10], al
    mov     byte [rdi + r11], al
    jmp     .done

.empty:
    mov     byte [rdi], 0
.done:
    lea     rax, [rel p_buf]
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
