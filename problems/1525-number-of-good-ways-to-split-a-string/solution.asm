; LeetCode 1525. Number of Good Ways to Split a String
; int numSplits(char* s)
;
; 统计左右两侧不同字符数，从左到右移动分割点并比较。

section .bss
cl1525: resd 26
cr1525: resd 26

section .text
global numSplits
numSplits:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    lea     r12, [rel cl1525]
    lea     r13, [rel cr1525]
    xor     eax, eax
    mov     ecx, 26
    mov     rdi, r12
    rep stosd
    mov     rdi, r13
    mov     ecx, 26
    rep stosd

    xor     ecx, ecx
.cnt:
    movzx   eax, byte [rbx + rcx]
    test    eax, eax
    jz      .cntd
    sub     eax, 'a'
    movsxd  rdx, eax
    inc     dword [r13 + rdx*4]
    inc     ecx
    jmp     .cnt
.cntd:
    mov     r14d, ecx                ; 长度
    xor     r8d, r8d                 ; 左不同数
    xor     r9d, r9d                 ; 右不同数
    xor     ecx, ecx
.rd:
    cmp     ecx, 26
    jge     .rdd
    movsxd  rax, ecx
    cmp     dword [r13 + rax*4], 0
    jle     .rdn
    inc     r9d
.rdn:
    inc     ecx
    jmp     .rd
.rdd:
    xor     r15d, r15d               ; 答案
    xor     ecx, ecx
.sp:
    mov     eax, r14d
    dec     eax
    cmp     ecx, eax
    jge     .spd
    movzx   eax, byte [rbx + rcx]
    sub     eax, 'a'
    movsxd  rdx, eax
    inc     dword [r12 + rdx*4]
    cmp     dword [r12 + rdx*4], 1
    jne     .nleft
    inc     r8d
.nleft:
    dec     dword [r13 + rdx*4]
    cmp     dword [r13 + rdx*4], 0
    jne     .nright
    dec     r9d
.nright:
    cmp     r8d, r9d
    jne     .spn
    inc     r15d
.spn:
    inc     ecx
    jmp     .sp
.spd:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
