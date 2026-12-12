; LeetCode 5. Longest Palindromic Substring
; char *longestPalindrome(char *s)
;
; 中心扩展：对每个中心（奇数中心 i,i；偶数中心 i,i+1）向两侧扩散，
; 记录最长回文的起点与长度（只在严格更长时更新，等价于「最早出现的最长」）。
; 结果拷进 .bss 静态缓冲（s.length <= 1000）。
;
; System V AMD64 ABI: rdi = s

default rel

section .bss
lp_buf: resb 1024

section .text

global longestPalindrome
longestPalindrome:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    xor     r13d, r13d              ; len
.len:
    cmp     byte [r12 + r13], 0
    je      .len_done
    inc     r13d
    jmp     .len
.len_done:
    xor     r14d, r14d              ; best start
    xor     ebx, ebx                ; best len
    test    r13d, r13d
    jz      .copy
    mov     ebx, 1

    xor     r8d, r8d                ; center
.center:
    cmp     r8d, r13d
    jge     .copy
    mov     r9d, r8d                ; 奇数中心
    mov     r10d, r8d
    call    .expand
    mov     r9d, r8d                ; 偶数中心
    mov     r10d, r8d
    inc     r10d
    call    .expand
    inc     r8d
    jmp     .center

; r9d = l, r10d = r；更新 best start(r14d)/best len(ebx)。clobber rax,rcx,rdx,r11
.expand:
    cmp     r9d, 0
    jl      .ex_done
    cmp     r10d, r13d
    jge     .ex_done
    movsxd  rax, r9d
    movzx   ecx, byte [r12 + rax]
    movsxd  rax, r10d
    movzx   edx, byte [r12 + rax]
    cmp     ecx, edx
    jne     .ex_done
    dec     r9d
    inc     r10d
    jmp     .expand
.ex_done:
    mov     eax, r9d
    inc     eax                     ; start = l + 1
    mov     ecx, r10d
    sub     ecx, r9d
    dec     ecx                     ; len = r - l - 1
    cmp     ecx, ebx
    jle     .ex_ret
    mov     ebx, ecx
    mov     r14d, eax
.ex_ret:
    ret

.copy:
    lea     r15, [rel lp_buf]
    xor     ecx, ecx
.cp:
    cmp     ecx, ebx
    jge     .cp_done
    movsxd  rax, r14d
    add     rax, rcx
    mov     dl, byte [r12 + rax]
    movsxd  rax, ecx
    mov     byte [r15 + rax], dl
    inc     ecx
    jmp     .cp
.cp_done:
    movsxd  rax, ebx
    mov     byte [r15 + rax], 0

    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
