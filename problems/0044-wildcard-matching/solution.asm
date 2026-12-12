; LeetCode 44. Wildcard Matching
; bool isMatch(char *s, char *p)
; 单行 DP，从左到右扫并用 saved 保存上一行 dp[j-1]

default rel

%define MAXL 2048

section .bss
align 8
wm_dp: resb MAXL

section .text

global isMatch
isMatch:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13, rsi

    xor     r14d, r14d
.ls:
    movsxd  rax, r14d
    cmp     byte [r12 + rax], 0
    je      .ls_done
    inc     r14d
    jmp     .ls
.ls_done:
    xor     r15d, r15d
.lp:
    movsxd  rax, r15d
    cmp     byte [r13 + rax], 0
    je      .lp_done
    inc     r15d
    jmp     .lp
.lp_done:
    lea     rdi, [rel wm_dp]
    mov     byte [rdi], 1
    mov     r9d, 1
.init:
    cmp     r9d, r15d
    jg      .init_done
    movsxd  rax, r9d
    movzx   edx, byte [r13 + rax - 1]
    cmp     edx, 42
    jne     .iz
    cmp     byte [rdi + rax - 1], 0
    je      .iz
    mov     byte [rdi + rax], 1
    inc     r9d
    jmp     .init
.iz:
    mov     byte [rdi + rax], 0
    inc     r9d
    jmp     .init
.init_done:
    mov     r9d, 1
.i_loop:
    cmp     r9d, r14d
    jg      .res
    lea     rdi, [rel wm_dp]
    movzx   r11d, byte [rdi]
    mov     byte [rdi], 0
    mov     r10d, 1
.j_loop:
    cmp     r10d, r15d
    jg      .row_done
    movsxd  rax, r10d
    movzx   ebx, byte [rdi + rax]
    movzx   edx, byte [r13 + rax - 1]
    cmp     edx, 42
    je      .star
    cmp     edx, 63
    je      .single
    movsxd  rcx, r9d
    movzx   ecx, byte [r12 + rcx - 1]
    cmp     edx, ecx
    jne     .zero
.single:
    mov     [rdi + rax], r11b
    mov     r11d, ebx
    inc     r10d
    jmp     .j_loop
.star:
    movzx   ecx, byte [rdi + rax]
    movzx   edx, byte [rdi + rax - 1]
    or      ecx, edx
    test    ecx, ecx
    jz      .star_zero
    mov     byte [rdi + rax], 1
    jmp     .star_next
.star_zero:
    mov     byte [rdi + rax], 0
.star_next:
    mov     r11d, ebx
    inc     r10d
    jmp     .j_loop
.zero:
    mov     byte [rdi + rax], 0
    mov     r11d, ebx
    inc     r10d
    jmp     .j_loop
.row_done:
    inc     r9d
    jmp     .i_loop

.res:
    lea     rdi, [rel wm_dp]
    movsxd  rax, r15d
    movzx   eax, byte [rdi + rax]

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
