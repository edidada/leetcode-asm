; LeetCode 1170. Compare Strings by Frequency of the Smallest Character
; int* numSmallerByFrequency(char** queries, int qn, char** words, int wn, int* returnSize)
;
; f(s) = s 里最小字符出现的次数。把 words 的 f 值排序后，
; 对每个 query 二分出第一个 > f(query) 的位置，答案就是剩余个数。

extern malloc

section .bss
align 4
csf_wf: resd 2005

section .text
; int str_freq(char* s)
str_freq:
    movzx   eax, byte [rdi]
    test    al, al
    je      .zero
    mov     r8b, al
    mov     rsi, rdi
.scan:
    movzx   eax, byte [rsi]
    test    al, al
    je      .sd
    cmp     al, r8b
    jge     .sn
    mov     r8b, al
.sn:
    inc     rsi
    jmp     .scan
.sd:
    xor     eax, eax
.cnt:
    movzx   ecx, byte [rdi]
    test    cl, cl
    je      .cd
    cmp     cl, r8b
    jne     .cn
    inc     eax
.cn:
    inc     rdi
    jmp     .cnt
.cd:
    ret
.zero:
    xor     eax, eax
    ret

global numSmallerByFrequency
numSmallerByFrequency:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx
    mov     r14d, ecx
    mov     [rsp], r8

    lea     r15, [rel csf_wf]
    xor     ebp, ebp
.wl:
    cmp     ebp, r14d
    jge     .wd
    movsxd  rax, ebp
    mov     rdi, [r13 + rax*8]
    call    str_freq
    movsxd  rdx, ebp
    mov     [r15 + rdx*4], eax
    inc     ebp
    jmp     .wl
.wd:
    ; 插入排序
    mov     ecx, 1
.si:
    cmp     ecx, r14d
    jge     .sd2
    movsxd  rax, ecx
    mov     edx, [r15 + rax*4]
    mov     r8d, ecx
.sh:
    test    r8d, r8d
    jle     .shd
    movsxd  rax, r8d
    mov     r9d, [r15 + rax*4 - 4]
    cmp     r9d, edx
    jle     .shd
    mov     [r15 + rax*4], r9d
    dec     r8d
    jmp     .sh
.shd:
    movsxd  rax, r8d
    mov     [r15 + rax*4], edx
    inc     ecx
    jmp     .si
.sd2:
    mov     edi, r12d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     r13, rax

    xor     ebp, ebp
.ql:
    cmp     ebp, r12d
    jge     .qd
    movsxd  rax, ebp
    mov     rdi, [rbx + rax*8]
    call    str_freq
    ; 二分：第一个 > eax 的下标
    xor     ecx, ecx
    mov     edx, r14d
.bs:
    cmp     ecx, edx
    jge     .bsd
    mov     r8d, ecx
    add     r8d, edx
    shr     r8d, 1
    movsxd  r9, r8d
    mov     r9d, [r15 + r9*4]
    cmp     r9d, eax
    jle     .bl
    mov     edx, r8d
    jmp     .bs
.bl:
    lea     ecx, [r8d + 1]
    jmp     .bs
.bsd:
    mov     r8d, r14d
    sub     r8d, ecx
    movsxd  rax, ebp
    mov     [r13 + rax*4], r8d
    inc     ebp
    jmp     .ql
.qd:
    mov     rax, [rsp]
    mov     [rax], r12d
    mov     rax, r13
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits