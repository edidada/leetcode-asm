; LeetCode 1081. Smallest Subsequence of Distinct Characters
; char* smallestSubsequence(char* s)
;
; 单调栈：先统计每个字符的剩余次数，从左到右扫描：
;   1. 当前字符剩余次数减一；
;   2. 如果它已经在栈里就跳过；
;   3. 否则在"栈顶字符更大且后面还会出现"时不断弹栈；
;   4. 把当前字符入栈。

extern malloc

section .bss
align 4
sd_cnt:  resd 32
sd_used: resd 32
sd_stk:  resd 32

section .text
global smallestSubsequence
smallestSubsequence:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    lea     rdi, [rel sd_cnt]
    xor     eax, eax
    mov     ecx, 64
    rep stosd

    lea     r8, [rel sd_cnt]
    mov     r9, rbx
.cnt:
    movzx   eax, byte [r9]
    test    al, al
    jz      .cntd
    sub     eax, 97
    movsxd  rax, eax
    inc     dword [r8 + rax*4]
    inc     r9
    jmp     .cnt
.cntd:
    lea     r12, [rel sd_cnt]
    lea     r13, [rel sd_used]
    lea     r14, [rel sd_stk]
    xor     r15d, r15d
    mov     r9, rbx
.scan:
    movzx   eax, byte [r9]
    test    al, al
    jz      .scand
    sub     eax, 97
    movsxd  rax, eax
    dec     dword [r12 + rax*4]
    cmp     dword [r13 + rax*4], 0
    jne     .next
.pop:
    test    r15d, r15d
    jz      .push
    mov     ecx, r15d
    dec     ecx
    movsxd  rcx, ecx
    mov     edx, [r14 + rcx*4]
    cmp     edx, eax
    jle     .push
    movsxd  rdx, edx
    cmp     dword [r12 + rdx*4], 0
    jle     .push
    mov     ecx, r15d
    dec     ecx
    movsxd  rcx, ecx
    mov     edx, [r14 + rcx*4]
    movsxd  rdx, edx
    mov     dword [r13 + rdx*4], 0
    dec     r15d
    jmp     .pop
.push:
    movsxd  rax, eax
    mov     [r14 + r15*4], eax
    mov     dword [r13 + rax*4], 1
    inc     r15d
.next:
    inc     r9
    jmp     .scan
.scand:
    movsxd  rdi, r15d
    inc     rdi
    call    malloc wrt ..plt
    mov     rbx, rax
    xor     ecx, ecx
.out:
    cmp     ecx, r15d
    jge     .outd
    movsxd  rax, ecx
    mov     eax, [r14 + rax*4]
    add     eax, 97
    mov     [rbx + rcx], al
    inc     ecx
    jmp     .out
.outd:
    movsxd  rax, r15d
    mov     byte [rbx + rax], 0
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits