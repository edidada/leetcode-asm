; LeetCode 890. Find and Replace Pattern
; char** findAndReplacePattern(char** words, int wordsSize, char* pattern, int* returnSize)
;
; 每个单词与 pattern 必须构成双射：两个方向的单字符映射都不能冲突。

%define MAXW 200

section .bss
m1:   resb 256
m2:   resb 256
outw: resq MAXW

section .text
global findAndReplacePattern
findAndReplacePattern:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi           ; words
    mov     r12d, esi          ; wordsSize
    mov     r13, rdx           ; pattern
    mov     r14, rcx           ; returnSize
    xor     ebp, ebp           ; 命中数
    mov     [rsp], ebp         ; i

.wloop:
    mov     eax, [rsp]
    cmp     eax, r12d
    jge     .wdone
    ; 清空映射表
    lea     rdi, [rel m1]
    xor     ecx, ecx
.clr1:
    mov     byte [rdi + rcx], 0
    inc     ecx
    cmp     ecx, 256
    jl      .clr1
    lea     rdi, [rel m2]
    xor     ecx, ecx
.clr2:
    mov     byte [rdi + rcx], 0
    inc     ecx
    cmp     ecx, 256
    jl      .clr2
    ; 取单词指针
    movsxd  rax, dword [rsp]
    mov     r15, [rbx + rax*8]
    xor     ecx, ecx           ; 字符下标
.cloop:
    movzx   eax, byte [r15 + rcx]
    movzx   edx, byte [r13 + rcx]
    test    eax, eax
    jnz     .hasw
    test    edx, edx
    jnz     .nextw             ; 长度不同
    jmp     .match
.hasw:
    test    edx, edx
    jz      .nextw
    lea     rdi, [rel m1]
    movzx   r8d, byte [rdi + rax]
    test    r8d, r8d
    jnz     .chk1
    mov     [rdi + rax], dl
    jmp     .chk2
.chk1:
    cmp     r8d, edx
    jne     .nextw
.chk2:
    lea     rdi, [rel m2]
    movzx   r8d, byte [rdi + rdx]
    test    r8d, r8d
    jnz     .chk3
    mov     [rdi + rdx], al
    jmp     .adv
.chk3:
    cmp     r8d, eax
    jne     .nextw
.adv:
    inc     ecx
    jmp     .cloop
.match:
    lea     rdi, [rel outw]
    movsxd  rax, ebp
    mov     [rdi + rax*8], r15
    inc     ebp
.nextw:
    inc     dword [rsp]
    jmp     .wloop
.wdone:
    mov     [r14], ebp
    lea     rax, [rel outw]
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits