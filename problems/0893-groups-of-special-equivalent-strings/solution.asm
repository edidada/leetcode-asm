; LeetCode 893. Groups of Special-Equivalent Strings
; int numSpecialEquivGroups(char** words, int wordsSize)
;
; 两个串特殊等价 <=> 偶数位字符集合与奇数位字符集合分别相同。用 52 字节计数向量做键。

%define MAXW 1000

section .bss
align 4
keys:  resb MAXW * 52
dkeys: resb MAXW * 52

section .text
global numSpecialEquivGroups
numSpecialEquivGroups:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    xor     r13d, r13d         ; 单词下标
.wloop:
    cmp     r13d, r12d
    jge     .wdone
    movsxd  rax, r13d
    mov     rsi, [rbx + rax*8]
    ; 键基址 = keys + i*52
    mov     eax, r13d
    imul    eax, 52
    lea     rdi, [rel keys]
    movsxd  rax, eax
    add     rdi, rax
    ; 清零 52 字节
    xor     ecx, ecx
.kc:
    cmp     ecx, 52
    jge     .kcd
    mov     byte [rdi + rcx], 0
    inc     ecx
    jmp     .kc
.kcd:
    xor     ecx, ecx
.cnt:
    movzx   eax, byte [rsi + rcx]
    test    eax, eax
    jz      .cntd
    sub     eax, 'a'
    mov     edx, ecx
    and     edx, 1             ; 奇偶位
    imul    edx, 26
    add     edx, eax
    movsxd  rdx, edx
    inc     byte [rdi + rdx]
    inc     ecx
    jmp     .cnt
.cntd:
    inc     r13d
    jmp     .wloop
.wdone:
    xor     r14d, r14d         ; 去重后的组数
    xor     r13d, r13d
.dloop:
    cmp     r13d, r12d
    jge     .dlone
    mov     eax, r13d
    imul    eax, 52
    lea     rsi, [rel keys]
    movsxd  rax, eax
    add     rsi, rax
    xor     ebp, ebp           ; 已存键下标
.cmpl:
    cmp     ebp, r14d
    jge     .newkey
    mov     eax, ebp
    imul    eax, 52
    lea     rdi, [rel dkeys]
    movsxd  rax, eax
    add     rdi, rax
    xor     ecx, ecx
.bytes:
    cmp     ecx, 52
    jge     .dup
    movzx   eax, byte [rsi + rcx]
    cmp     al, [rdi + rcx]
    jne     .nextk
    inc     ecx
    jmp     .bytes
.nextk:
    inc     ebp
    jmp     .cmpl
.newkey:
    ; 复制到 dkeys[r14]
    mov     eax, r14d
    imul    eax, 52
    lea     rdi, [rel dkeys]
    movsxd  rax, eax
    add     rdi, rax
    xor     ecx, ecx
.cp:
    cmp     ecx, 52
    jge     .cpd
    movzx   eax, byte [rsi + rcx]
    mov     [rdi + rcx], al
    inc     ecx
    jmp     .cp
.cpd:
    inc     r14d
.dup:
    inc     r13d
    jmp     .dloop
.dlone:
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