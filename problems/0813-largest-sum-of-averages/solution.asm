; LeetCode 813. Largest Sum of Averages
default rel
section .bss
pre813: resq 105
dp813:  resq 11025
section .text
global largestSumOfAverages

; double largestSumOfAverages(int *nums, int numsSize, int k)
; 前缀和 + 区间 DP：dp[i][j] 表示前 i 个数分成 j 段的最大平均值之和。
largestSumOfAverages:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi
    mov r14d, edx
    cmp r14d, r13d
    jle .k_ok
    mov r14d, r13d
.k_ok:
    ; 前缀和
    lea r15, [rel pre813]
    xorpd xmm0, xmm0
    movsd [r15], xmm0
    xor ebx, ebx
.prefix:
    cmp ebx, r13d
    jge .dp_init
    cvtsi2sd xmm1, dword [r12 + rbx*4]
    addsd xmm0, xmm1
    movsd [r15 + rbx*8 + 8], xmm0
    inc ebx
    jmp .prefix
.dp_init:
    lea rdi, [rel dp813]
    mov ecx, 1
.i1:
    cmp ecx, r13d
    jg .i1_done
    movsd xmm0, [r15 + rcx*8]
    cvtsi2sd xmm1, ecx
    divsd xmm0, xmm1
    mov eax, ecx
    imul eax, 101
    add eax, 1
    movsd [rdi + rax*8], xmm0
    inc ecx
    jmp .i1
.i1_done:
    mov r8d, 2
.jloop:
    cmp r8d, r14d
    jg .answer
    mov ecx, r8d
.iloop:
    cmp ecx, r13d
    jg .jnext
    movsd xmm7, [r15 + rcx*8]      ; pre[i]
    ; 最佳值初值 -1
    mov rax, 0xBFF0000000000000
    movq xmm6, rax
    mov ebx, r8d
    dec ebx
.mloop:
    cmp ebx, ecx
    jge .m_done
    mov eax, ebx
    imul eax, 101
    mov edx, r8d
    dec edx
    add eax, edx
    movsd xmm0, [rdi + rax*8]      ; dp[m][j-1]
    movsd xmm1, xmm7
    subsd xmm1, [r15 + rbx*8]      ; pre[i]-pre[m]
    mov eax, ecx
    sub eax, ebx
    cvtsi2sd xmm2, eax
    divsd xmm1, xmm2
    addsd xmm0, xmm1
    comisd xmm0, xmm6
    jbe .m_next
    movapd xmm6, xmm0
.m_next:
    inc ebx
    jmp .mloop
.m_done:
    mov eax, ecx
    imul eax, 101
    add eax, r8d
    movsd [rdi + rax*8], xmm6
    inc ecx
    jmp .iloop
.jnext:
    inc r8d
    jmp .jloop
.answer:
    mov eax, r13d
    imul eax, 101
    add eax, r14d
    movsd xmm0, [rdi + rax*8]
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits