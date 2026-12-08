; LeetCode 3361. Shift Distance Between Two Strings
; long long shiftDistance(char *s, char *t, int *nextCost, int nextCostSize,
;                         int *previousCost, int previousCostSize)
; 把 nextCost / previousCost 重复两遍做前缀和，即可 O(1) 求出任意字母到
; 任意字母向前或向后的代价，逐位取较小值累加。
;
; System V AMD64 ABI: rdi = s, rsi = t, rdx = nextCost, rcx = previousCost

default rel

section .bss
align 8
sd_s1:
    resq 53
sd_s2:
    resq 53

section .text
global shiftDistance
shiftDistance:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; s
    mov     r13, rsi                ; t
    mov     r14, rdx                ; nextCost
    mov     r15, r8                 ; previousCost
    lea     rbp, [rel sd_s1]
    lea     rax, [rel sd_s2]
    mov     qword [rsp], rax        ; s2 基址

    ; 清空前缀和数组
    mov     rdi, rbp
    xor     eax, eax
    mov     ecx, 53
    rep stosq
    mov     rdi, qword [rsp]
    xor     eax, eax
    mov     ecx, 53
    rep stosq

    ; s1[i+1] = s1[i] + nextCost[i % 26]
    xor     r8d, r8d
.s1_loop:
    cmp     r8d, 52
    jge     .s1_done
    mov     r9d, r8d
    cmp     r9d, 26
    jl      .s1_idx
    sub     r9d, 26
.s1_idx:
    mov     edx, dword [r14 + r9*4]
    mov     rax, qword [rbp + r8*8]
    add     rax, rdx
    mov     qword [rbp + r8*8 + 8], rax
    inc     r8d
    jmp     .s1_loop
.s1_done:
    mov     r10, qword [rsp]

    ; s2[i+1] = s2[i] + previousCost[(i+1) % 26]
    xor     r8d, r8d
.s2_loop:
    cmp     r8d, 52
    jge     .s2_done
    mov     r9d, r8d
    cmp     r9d, 26
    jl      .s2_mod
    sub     r9d, 26
.s2_mod:
    inc     r9d
    cmp     r9d, 26
    jl      .s2_idx
    xor     r9d, r9d
.s2_idx:
    mov     edx, dword [r15 + r9*4]
    mov     rax, qword [r10 + r8*8]
    add     rax, rdx
    mov     qword [r10 + r8*8 + 8], rax
    inc     r8d
    jmp     .s2_loop
.s2_done:

    xor     ebx, ebx                ; 总代价
.char_loop:
    movzx   eax, byte [r12]
    test    al, al
    jz      .char_done
    sub     eax, 'a'                ; x
    movzx   ecx, byte [r13]
    sub     ecx, 'a'                ; y

    ; 向前：s1[y + (y < x ? 26 : 0)] - s1[x]
    mov     edx, ecx
    cmp     ecx, eax
    jge     .forward_idx
    add     edx, 26
.forward_idx:
    mov     r8, qword [rbp + rdx*8]
    mov     r9, qword [rbp + rax*8]
    sub     r8, r9

    ; 向后：s2[x + (x < y ? 26 : 0)] - s2[y]
    mov     edx, eax
    cmp     eax, ecx
    jge     .backward_idx
    add     edx, 26
.backward_idx:
    mov     r10, qword [rsp]
    mov     r9, qword [r10 + rdx*8]
    mov     r11, qword [r10 + rcx*8]
    sub     r9, r11

    cmp     r9, r8
    cmovl   r8, r9
    add     rbx, r8
    inc     r12
    inc     r13
    jmp     .char_loop
.char_done:
    mov     rax, rbx

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
