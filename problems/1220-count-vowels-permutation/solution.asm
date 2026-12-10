; LeetCode 1220. Count Vowels Permutation
; int countVowelPermutation(int n)
;
; dp 记录「以某个元音结尾」的串数，按允许的后继转移：
;   a -> e;  e -> a,i;  i -> a,e,o,u;  o -> i,u;  u -> a
; 反推新状态：na = e+i+u, ne = a+i, ni = e+o, no = i, nu = i+o

section .bss
align 8
cv_n:    resd 1
cv_step: resd 1

section .text
global countVowelPermutation
countVowelPermutation:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     [rel cv_n], edi
    mov     r8, 1                     ; a
    mov     r9, 1                     ; e
    mov     r10, 1                    ; i
    mov     r11, 1                    ; o
    mov     rbx, 1                    ; u
    mov     dword [rel cv_step], 1
    mov     r13, 1000000007

.l:
    mov     eax, [rel cv_step]
    cmp     eax, [rel cv_n]
    jge     .done
    mov     r12, r9
    add     r12, r10
    add     r12, rbx
    mov     rax, r12
    xor     edx, edx
    div     r13
    mov     r12, rdx
    mov     r14, r8
    add     r14, r10
    mov     rax, r14
    xor     edx, edx
    div     r13
    mov     r14, rdx
    mov     r15, r9
    add     r15, r11
    mov     rax, r15
    xor     edx, edx
    div     r13
    mov     r15, rdx
    mov     rcx, r10
    mov     rsi, r10
    add     rsi, r11
    mov     rax, rsi
    xor     edx, edx
    div     r13
    mov     rsi, rdx

    mov     r8, r12
    mov     r9, r14
    mov     r10, r15
    mov     r11, rcx
    mov     rbx, rsi
    inc     dword [rel cv_step]
    jmp     .l
.done:
    mov     rax, r8
    add     rax, r9
    add     rax, r10
    add     rax, r11
    add     rax, rbx
    xor     edx, edx
    div     r13
    mov     rax, rdx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits