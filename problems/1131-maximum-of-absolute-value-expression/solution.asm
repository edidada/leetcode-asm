; LeetCode 1131. Maximum of Absolute Value Expression
; int maxAbsValExpr(int* arr1, int n1, int* arr2, int n2)
;
; |a[i]-a[j]| + |b[i]-b[j]| + |i-j| 去绝对值后有 4 种符号组合，
; 每种组合下最大值就是 (该组合表达式的最大值 - 最小值)。

section .bss
align 4
mave_mx: resd 4
mave_mn: resd 4

section .text
global maxAbsValExpr
maxAbsValExpr:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx

    lea     r14, [rel mave_mx]
    lea     r15, [rel mave_mn]
    mov     dword [r14], -2147483648
    mov     dword [r14 + 4], -2147483648
    mov     dword [r14 + 8], -2147483648
    mov     dword [r14 + 12], -2147483648
    mov     dword [r15], 2147483647
    mov     dword [r15 + 4], 2147483647
    mov     dword [r15 + 8], 2147483647
    mov     dword [r15 + 12], 2147483647

    xor     ebp, ebp
.loop:
    cmp     ebp, r12d
    jge     .done
    movsxd  rax, ebp
    mov     ecx, [rbx + rax*4]
    mov     edx, [r13 + rax*4]

    mov     r8d, ecx
    add     r8d, edx
    add     r8d, ebp
    mov     r9d, ecx
    sub     r9d, edx
    add     r9d, ebp
    mov     r10d, edx
    sub     r10d, ecx
    add     r10d, ebp
    mov     r11d, ebp
    sub     r11d, ecx
    sub     r11d, edx

    cmp     r8d, [r14]
    jle     .s1
    mov     [r14], r8d
.s1:
    cmp     r8d, [r15]
    jge     .s2
    mov     [r15], r8d
.s2:
    cmp     r9d, [r14 + 4]
    jle     .s3
    mov     [r14 + 4], r9d
.s3:
    cmp     r9d, [r15 + 4]
    jge     .s4
    mov     [r15 + 4], r9d
.s4:
    cmp     r10d, [r14 + 8]
    jle     .s5
    mov     [r14 + 8], r10d
.s5:
    cmp     r10d, [r15 + 8]
    jge     .s6
    mov     [r15 + 8], r10d
.s6:
    cmp     r11d, [r14 + 12]
    jle     .s7
    mov     [r14 + 12], r11d
.s7:
    cmp     r11d, [r15 + 12]
    jge     .nx
    mov     [r15 + 12], r11d
.nx:
    inc     ebp
    jmp     .loop
.done:
    xor     eax, eax
    xor     ecx, ecx
.ans:
    cmp     ecx, 4
    jge     .ad
    movsxd  rdx, ecx
    mov     edx, [r14 + rdx*4]
    movsxd  r8, ecx
    sub     edx, [r15 + r8*4]
    cmp     edx, eax
    jle     .an
    mov     eax, edx
.an:
    inc     ecx
    jmp     .ans
.ad:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits