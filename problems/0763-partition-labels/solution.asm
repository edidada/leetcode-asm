; LeetCode 763. Partition Labels
; int *partitionLabels(char *s, int *returnSize)
; 先记录每个字母最后出现位置，再线性扫描：end 取当前区间内出现的所有字母的最后位置最大值，
; 走到 end 就切一段。
;
; System V AMD64 ABI: rdi = s, rsi = returnSize

default rel
%define LMAX 500

section .bss
align 4
pl_last: resd 26
pl_out:  resd LMAX

section .text
global partitionLabels
partitionLabels:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13, rsi                ; returnSize
    lea     rdi, [rel pl_last]
    mov     eax, -1
    mov     ecx, 26
    rep     stosd
    xor     ecx, ecx
.s1:
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .s1end
    sub     eax, 'a'
    lea     rdi, [rel pl_last]
    mov     [rdi + rax*4], ecx      ; 最后出现位置
    inc     ecx
    jmp     .s1
.s1end:
    mov     r14d, ecx               ; 长度
    xor     ebx, ebx                ; start
    xor     ebp, ebp                ; 段数
    lea     r15, [rel pl_out]
.seg:
    cmp     ebx, r14d
    jge     .done
    mov     r8d, ebx                ; end
    mov     ecx, ebx
.scan:
    cmp     ecx, r8d
    jg      .close
    movzx   eax, byte [r12 + rcx]
    sub     eax, 'a'
    lea     rdi, [rel pl_last]
    mov     edx, [rdi + rax*4]
    cmp     edx, r8d
    jle     .scannext
    mov     r8d, edx
.scannext:
    inc     ecx
    jmp     .scan
.close:
    mov     eax, r8d
    sub     eax, ebx
    inc     eax                     ; 段长
    movsxd  rdx, ebp
    mov     [r15 + rdx*4], eax
    inc     ebp
    lea     ebx, [r8d + 1]
    jmp     .seg
.done:
    mov     [r13], ebp
    lea     rax, [rel pl_out]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits