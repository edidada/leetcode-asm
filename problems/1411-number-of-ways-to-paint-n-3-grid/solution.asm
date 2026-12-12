; LeetCode 1411. Number of Ways to Paint N x 3 Grid
; int numOfWays(int n)
;
; 每行只有两类有效涂法：ABA（两端同色）与 ABC（三色互异）。
; a' = 3a + 2b，b' = 2a + 2b，初值 a = b = 6，答案 (a + b) mod 1e9+7。

section .text
global numOfWays
numOfWays:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     r14, 1000000007
    mov     rax, 6                    ; a（ABA）
    mov     rbx, 6                    ; b（ABC）
    mov     r13d, 1
.l:
    cmp     r13d, edi
    jge     .fin
    mov     r12, rax                  ; a_old
    lea     r10, [rbx + rbx]          ; 2b
    ; nb = 2a + 2b
    lea     r11, [r12 + r12]
    add     r11, r10
    mov     rax, r11
    xor     edx, edx
    div     r14
    mov     rbx, rdx
    ; na = 3a + 2b
    lea     r9, [r12 + r12*2]
    add     r9, r10
    mov     rax, r9
    xor     edx, edx
    div     r14
    mov     rax, rdx
    inc     r13d
    jmp     .l
.fin:
    add     rax, rbx
    xor     edx, edx
    div     r14
    mov     rax, rdx
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
