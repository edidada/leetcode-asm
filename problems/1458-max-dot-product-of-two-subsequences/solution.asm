; LeetCode 1458. Max Dot Product of Two Subsequences
; int maxDotProduct(int* nums1, int nums1Size, int* nums2, int nums2Size)
;
; dp[i][j] = max(dp[i-1][j], dp[i][j-1], max(dp[i-1][j-1],0) + a[i]*b[j])

section .bss
dp58: resd 255025

section .text
global maxDotProduct
maxDotProduct:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                 ; nums1
    mov     r12d, esi                ; n1
    mov     r13, rdx                 ; nums2
    mov     r14d, ecx                ; n2
    lea     r15, [rel dp58]
    mov     r11d, 505                ; 行宽
    xor     ecx, ecx
.il:
    cmp     ecx, r12d
    jge     .ild
    xor     edx, edx
.jl:
    cmp     edx, r14d
    jge     .jld
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    movsxd  rsi, edx
    imul    eax, [r13 + rsi*4]       ; p
    mov     r8d, eax
    mov     r9d, 0x80000000
    test    ecx, ecx
    jz      .no_up
    mov     eax, ecx
    dec     eax
    imul    eax, r11d
    add     eax, edx
    movsxd  rax, eax
    mov     r9d, [r15 + rax*4]
.no_up:
    test    edx, edx
    jz      .no_left
    mov     eax, ecx
    imul    eax, r11d
    add     eax, edx
    dec     eax
    movsxd  rax, eax
    mov     eax, [r15 + rax*4]
    cmp     eax, r9d
    jle     .no_left
    mov     r9d, eax
.no_left:
    test    ecx, ecx
    jz      .diag_done
    test    edx, edx
    jz      .diag_done
    mov     eax, ecx
    dec     eax
    imul    eax, r11d
    add     eax, edx
    dec     eax
    movsxd  rax, eax
    mov     eax, [r15 + rax*4]
    test    eax, eax
    jle     .diag_done
    add     eax, r8d
    mov     r8d, eax
.diag_done:
    cmp     r8d, r9d
    jle     .store
    mov     r9d, r8d
.store:
    mov     eax, ecx
    imul    eax, r11d
    add     eax, edx
    movsxd  rax, eax
    mov     [r15 + rax*4], r9d
    inc     edx
    jmp     .jl
.jld:
    inc     ecx
    jmp     .il
.ild:
    mov     eax, r12d
    dec     eax
    imul    eax, r11d
    add     eax, r14d
    dec     eax
    movsxd  rax, eax
    mov     eax, [r15 + rax*4]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
