; LeetCode 1048. Longest String Chain
; int longestStrChain(char** words, int wordsSize)
;
; 按长度排序后做 DP：dp[i] = 1 + max(dp[j])，其中 len[j] = len[i]-1 且 words[j] 是
; words[i] 删去一个字符得到的子序列。

section .bss
align 4
lp_len: resd 1024
lp_ord: resd 1024
lp_dp:  resd 1024

section .text
; lp_sub(rdi=短串, rsi=长串) 判断短串是否为长串的子序列 -> eax
lp_sub:
    xor     ecx, ecx
    xor     edx, edx
.l:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .yes
    movzx   r11d, byte [rsi + rdx]
    test    r11d, r11d
    jz      .no
    cmp     eax, r11d
    jne     .skip
    inc     ecx
.skip:
    inc     edx
    jmp     .l
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

global longestStrChain
longestStrChain:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    lea     r13, [rel lp_len]
    lea     r14, [rel lp_ord]
    lea     r15, [rel lp_dp]

    xor     r8d, r8d
.len:
    cmp     r8d, r12d
    jge     .lend
    movsxd  rax, r8d
    mov     rsi, [rbx + rax*8]
    xor     ecx, ecx
.c:
    cmp     byte [rsi + rcx], 0
    je      .cd
    inc     ecx
    jmp     .c
.cd:
    movsxd  rax, r8d
    mov     [r13 + rax*4], ecx
    mov     [r14 + rax*4], r8d
    inc     r8d
    jmp     .len
.lend:
    mov     r8d, 1
.s:
    cmp     r8d, r12d
    jge     .sd
    movsxd  rax, r8d
    mov     r9d, [r14 + rax*4]
    movsxd  rcx, r9d
    mov     r10d, [r13 + rcx*4]
    mov     ecx, r8d
    dec     ecx
.si:
    test    ecx, ecx
    js      .sip
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4]
    movsxd  rax, edx
    mov     r11d, [r13 + rax*4]
    cmp     r11d, r10d
    jle     .sip
    movsxd  rax, ecx
    mov     [r14 + rax*4 + 4], edx
    dec     ecx
    jmp     .si
.sip:
    inc     ecx
    movsxd  rcx, ecx
    mov     [r14 + rcx*4], r9d
    inc     r8d
    jmp     .s
.sd:
    xor     ebp, ebp
    xor     r8d, r8d
.i:
    cmp     r8d, r12d
    jge     .id
    movsxd  rax, r8d
    mov     dword [r15 + rax*4], 1
    xor     r9d, r9d
.j:
    cmp     r9d, r8d
    jge     .jd
    movsxd  rax, r9d
    mov     edx, [r14 + rax*4]
    movsxd  rcx, edx
    mov     r10d, [r13 + rcx*4]
    inc     r10d
    movsxd  rax, r8d
    mov     edx, [r14 + rax*4]
    movsxd  rcx, edx
    cmp     r10d, [r13 + rcx*4]
    jne     .jn
    movsxd  rax, r9d
    mov     edx, [r14 + rax*4]
    movsxd  rax, r8d
    mov     ecx, [r14 + rax*4]
    movsxd  rax, edx
    mov     rdi, [rbx + rax*8]
    movsxd  rax, ecx
    mov     rsi, [rbx + rax*8]
    call    lp_sub
    test    eax, eax
    jz      .jn
    movsxd  rax, r9d
    mov     r10d, [r15 + rax*4]
    inc     r10d
    movsxd  rax, r8d
    cmp     r10d, [r15 + rax*4]
    jle     .jn
    mov     [r15 + rax*4], r10d
.jn:
    inc     r9d
    jmp     .j
.jd:
    movsxd  rax, r8d
    mov     eax, [r15 + rax*4]
    cmp     eax, ebp
    jle     .in
    mov     ebp, eax
.in:
    inc     r8d
    jmp     .i
.id:
    mov     eax, ebp
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits