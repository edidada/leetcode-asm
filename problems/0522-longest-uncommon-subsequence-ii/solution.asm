; LeetCode 522. Longest Uncommon Subsequence II
; int findLUSlengthII(char **strs, int strsSize)
;
; 对每个串检查是否为其他串的子序列，都不是则以它的长度更新答案。

default rel

section .text

; int isSub522(char *a, char *b)  a 是否为 b 的子序列
isSub522:
    xor     ecx, ecx                 ; i
.loop:
    movsx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .yes
.scan:
    movsx   edx, byte [rsi]
    test    edx, edx
    jz      .no
    inc     rsi
    cmp     edx, eax
    jne     .scan
    inc     ecx
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

global findLUSlengthII
findLUSlengthII:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    xor     r14d, r14d               ; answer
    xor     ebx, ebx
.outer:
    cmp     ebx, r13d
    jge     .done
    xor     ebp, ebp                 ; 是否被其他串包含
    xor     r15d, r15d
.inner:
    cmp     r15d, r13d
    jge     .innerd
    cmp     r15d, ebx
    je      .nxt
    movsxd  rax, ebx
    mov     rdi, [r12 + rax*8]
    movsxd  rax, r15d
    mov     rsi, [r12 + rax*8]
    call    isSub522
    test    eax, eax
    jz      .nxt
    mov     ebp, 1
.nxt:
    inc     r15d
    jmp     .inner
.innerd:
    test    ebp, ebp
    jnz     .nextout
    movsxd  rax, ebx
    mov     rdx, [r12 + rax*8]
    xor     ecx, ecx
.len:
    cmp     byte [rdx + rcx], 0
    je      .lend
    inc     ecx
    jmp     .len
.lend:
    cmp     ecx, r14d
    jle     .nextout
    mov     r14d, ecx
.nextout:
    inc     ebx
    jmp     .outer
.done:
    cmp     r14d, 0
    jne     .ret
    mov     r14d, -1
.ret:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret