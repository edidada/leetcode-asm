; LeetCode 873. Length of Longest Fibonacci Subsequence
; int lenLongestFibSubseq(int* arr, int arrSize)
;
; dp[i][j] = 以 arr[i], arr[j] 结尾的斐波那契序列长度。
; 对每个 (i<j) 二分查找 arr[j]-arr[i] 是否在 arr[:i] 中，出现则 dp[i][j] = dp[k][i] + 1。

%define MAXN 1000

section .bss
align 4
dp: resd MAXN * MAXN

section .text
global lenLongestFibSubseq
lenLongestFibSubseq:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi

    ; 清空 dp（n*n 个 dword）
    mov     eax, r12d
    imul    eax, r12d
    lea     rdi, [rel dp]
    xor     ecx, ecx
.clr:
    cmp     ecx, eax
    jge     .clrd
    mov     dword [rdi + rcx*4], 0
    inc     ecx
    jmp     .clr
.clrd:
    xor     r14d, r14d         ; best
    mov     r15d, 2            ; j
.outer:
    cmp     r15d, r12d
    jge     .done
    mov     ebp, 1             ; i
.inner:
    cmp     ebp, r15d
    jge     .onext
    movsxd  rax, r15d
    mov     eax, [rbx + rax*4]
    movsxd  rcx, ebp
    sub     eax, [rbx + rcx*4]  ; target
    ; 在 [0, i-1] 中二分
    xor     r8d, r8d
    mov     r9d, ebp
    dec     r9d
    mov     r10d, -1
.bs:
    cmp     r8d, r9d
    jg      .bsd
    mov     r11d, r8d
    add     r11d, r9d
    sar     r11d, 1
    movsxd  rcx, r11d
    mov     edx, [rbx + rcx*4]
    cmp     edx, eax
    jl      .bslo
    jg      .bshi
    mov     r10d, r11d
    jmp     .bsd
.bslo:
    lea     r8d, [r11d + 1]
    jmp     .bs
.bshi:
    lea     r9d, [r11d - 1]
    jmp     .bs
.bsd:
    test    r10d, r10d
    js      .noext
    ; idx1 = k*n+i ; idx2 = i*n+j
    mov     eax, r10d
    imul    eax, r12d
    add     eax, ebp
    mov     ecx, ebp
    imul    ecx, r12d
    add     ecx, r15d
    lea     rdi, [rel dp]
    movsxd  rax, eax
    movsxd  rcx, ecx
    mov     edx, [rdi + rax*4]
    test    edx, edx
    jz      .two
    inc     edx
    jmp     .set
.two:
    mov     edx, 3
.set:
    mov     [rdi + rcx*4], edx
    cmp     edx, 3
    jl      .noext
    cmp     edx, r14d
    jle     .noext
    mov     r14d, edx
.noext:
    inc     ebp
    jmp     .inner
.onext:
    inc     r15d
    jmp     .outer
.done:
    mov     eax, r14d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits