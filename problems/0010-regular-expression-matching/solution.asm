; LeetCode 10. Regular Expression Matching
; bool isMatch(char *s, char *p)
;
; 经典 DP：dp[i][j] 表示 s[0..i) 与 p[0..j) 是否匹配，表 21x21（题面 |s|,|p| <= 20）。
;   p[j-1] == '*'  : dp[i][j] = dp[i][j-2] || (dp[i-1][j] && (p[j-2]=='.' || p[j-2]==s[i-1]))
;   否则           : dp[i][j] = dp[i-1][j-1] && (p[j-1]=='.' || p[j-1]==s[i-1])
;
; System V AMD64 ABI: rdi = s, rsi = p

default rel

%define W 21

section .bss
align 8
dp: resb 512

section .text

global isMatch
isMatch:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13, rsi                ; p
    xor     r14d, r14d              ; n = |s|
.ls:
    cmp     byte [r12 + r14], 0
    je      .ls_done
    inc     r14d
    jmp     .ls
.ls_done:
    xor     r15d, r15d              ; m = |p|
.lp:
    cmp     byte [r13 + r15], 0
    je      .lp_done
    inc     r15d
    jmp     .lp
.lp_done:

    lea     rbx, [rel dp]
    mov     rdi, rbx
    xor     eax, eax
    mov     ecx, 64
    rep stosq

    mov     byte [rbx], 1

    mov     ecx, 1                  ; 首行：空串对 p[0..j)
.z1:
    cmp     ecx, r15d
    jg      .z1_done
    movsxd  rax, ecx
    movzx   edx, byte [r13 + rax - 1]
    cmp     dl, '*'
    jne     .z1_next
    cmp     ecx, 2
    jl      .z1_next
    mov     eax, ecx
    sub     eax, 2
    movsxd  rax, eax
    movzx   edx, byte [rbx + rax]
    movsxd  rax, ecx
    mov     byte [rbx + rax], dl
.z1_next:
    inc     ecx
    jmp     .z1
.z1_done:

    mov     r8d, 1                  ; i
.i_loop:
    cmp     r8d, r14d
    jg      .i_done
    mov     ecx, 1                  ; j
.j_loop:
    cmp     ecx, r15d
    jg      .j_done

    movsxd  rax, ecx
    movzx   edx, byte [r13 + rax - 1]   ; p[j-1]
    cmp     dl, '*'
    je      .star

    mov     eax, r8d                ; dp[i-1][j-1]
    dec     eax
    imul    eax, eax, W
    add     eax, ecx
    dec     eax
    movsxd  rax, eax
    cmp     byte [rbx + rax], 0
    je      .j_next
    cmp     dl, '.'
    je      .set1
    mov     eax, r8d
    dec     eax
    movsxd  rax, eax
    movzx   r11d, byte [r12 + rax]      ; s[i-1]
    cmp     edx, r11d
    jne     .j_next
    jmp     .set1

.star:
    cmp     ecx, 2
    jl      .j_next
    mov     eax, r8d                ; dp[i][j-2]
    imul    eax, eax, W
    add     eax, ecx
    sub     eax, 2
    movsxd  rax, eax
    cmp     byte [rbx + rax], 0
    jne     .set1
    mov     eax, r8d                ; dp[i-1][j]
    dec     eax
    imul    eax, eax, W
    add     eax, ecx
    movsxd  rax, eax
    cmp     byte [rbx + rax], 0
    je      .j_next
    movsxd  rax, ecx
    movzx   edx, byte [r13 + rax - 2]   ; p[j-2]
    cmp     dl, '.'
    je      .set1
    mov     eax, r8d
    dec     eax
    movsxd  rax, eax
    movzx   r11d, byte [r12 + rax]      ; s[i-1]
    cmp     edx, r11d
    jne     .j_next

.set1:
    mov     eax, r8d
    imul    eax, eax, W
    add     eax, ecx
    movsxd  rax, eax
    mov     byte [rbx + rax], 1
.j_next:
    inc     ecx
    jmp     .j_loop
.j_done:
    inc     r8d
    jmp     .i_loop
.i_done:
    mov     eax, r14d
    imul    eax, eax, W
    add     eax, r15d
    movsxd  rax, eax
    movzx   eax, byte [rbx + rax]

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
