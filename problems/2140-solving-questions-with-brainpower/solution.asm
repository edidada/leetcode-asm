; LeetCode 2140. Solving Questions With Brainpower
; long long mostPoints(int** questions, int questionsSize, int* questionsColSize)
;
; 倒序 DP：dp[i] = max(dp[i+1], points[i] + dp[i + brain[i] + 1])

section .bss
dp40: resq 100005

section .text
global mostPoints
mostPoints:
    push    rbx
    mov     rbx, rdi
    movsxd  r8, esi                  ; n
    lea     r9, [rel dp40]
    mov     qword [r9 + r8*8], 0
    mov     rcx, r8
    dec     rcx
.loop:
    cmp     rcx, 0
    jl      .done
    mov     rax, [rbx + rcx*8]       ; questions[i]
    movsxd  r10, dword [rax]         ; points
    movsxd  r11, dword [rax + 4]     ; brainpower
    lea     rdx, [rcx + r11]
    inc     rdx
    xor     eax, eax
    cmp     rdx, r8
    jge     .nofar
    mov     rax, [r9 + rdx*8]
.nofar:
    add     r10, rax
    mov     rax, [r9 + rcx*8 + 8]    ; dp[i+1]
    cmp     rax, r10
    jge     .set
    mov     rax, r10
.set:
    mov     [r9 + rcx*8], rax
    dec     rcx
    jmp     .loop
.done:
    mov     rax, [r9]
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
