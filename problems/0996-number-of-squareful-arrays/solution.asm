; LeetCode 996. Number of Squareful Arrays
; int numSquarefulPerms(int* nums, int numsSize)
;
; 排序 + 回溯。先预处理任意两个下标之和是否为完全平方数，
; 回溯时同层跳过重复数字，避免重复计数。

section .bss
align 4
arr:  resd 16
used: resb 16
adj:  resb 256
res:  resd 1
gN:   resd 1

section .text
global numSquarefulPerms
numSquarefulPerms:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     [rel gN], esi

    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    lea     rdx, [rel arr]
    movsxd  r8, ecx
    mov     [rdx + r8*4], eax
    inc     ecx
    jmp     .cp
.cpd:
    mov     ecx, 1
.oi:
    cmp     ecx, r12d
    jge     .oid
    lea     rdx, [rel arr]
    movsxd  r8, ecx
    mov     eax, [rdx + r8*4]
    mov     r8d, ecx
.ins:
    test    r8d, r8d
    jle     .insd
    movsxd  r9, r8d
    mov     r10d, [rdx + r9*4 - 4]
    cmp     r10d, eax
    jle     .insd
    mov     [rdx + r9*4], r10d
    dec     r8d
    jmp     .ins
.insd:
    movsxd  r9, r8d
    mov     [rdx + r9*4], eax
    inc     ecx
    jmp     .oi
.oid:
    xor     r13d, r13d
.ai:
    cmp     r13d, r12d
    jge     .aid
    xor     r14d, r14d
.aj:
    cmp     r14d, r12d
    jge     .ajd
    lea     rdx, [rel arr]
    movsxd  rax, r13d
    mov     edi, [rdx + rax*4]
    movsxd  rax, r14d
    add     edi, [rdx + rax*4]
    call    issq
    lea     rdx, [rel adj]
    mov     ecx, r13d
    imul    ecx, r12d
    add     ecx, r14d
    movsxd  rcx, ecx
    mov     [rdx + rcx], al
    inc     r14d
    jmp     .aj
.ajd:
    inc     r13d
    jmp     .ai
.aid:
    mov     dword [rel res], 0
    lea     rdi, [rel used]
    xor     eax, eax
    mov     ecx, 16
    rep stosb
    mov     edi, -1
    xor     esi, esi
    call    dfs
    mov     eax, [rel res]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; issq(edi=v) -> eax 0/1
issq:
    xor     eax, eax
    xor     ecx, ecx
.l:
    mov     edx, ecx
    imul    edx, ecx
    cmp     edx, edi
    jg      .no
    je      .yes
    inc     ecx
    jmp     .l
.yes:
    mov     eax, 1
.no:
    ret

; dfs(edi=prevIdx, esi=depth)
dfs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     ebx, edi
    mov     ebp, esi
    mov     eax, [rel gN]
    cmp     ebp, eax
    jne     .go
    inc     dword [rel res]
    jmp     .out
.go:
    xor     r12d, r12d
.loop:
    cmp     r12d, [rel gN]
    jge     .out
    lea     rax, [rel used]
    movsxd  rcx, r12d
    cmp     byte [rax + rcx], 0
    jne     .next
    test    r12d, r12d
    jz      .nodup
    lea     rax, [rel arr]
    mov     edx, [rax + rcx*4]
    movsxd  r8, r12d
    mov     edi, [rax + r8*4 - 4]
    cmp     edx, edi
    jne     .nodup
    lea     rax, [rel used]
    movzx   edi, byte [rax + r8 - 1]
    test    edi, edi
    jz      .next
.nodup:
    test    ebp, ebp
    jz      .take
    mov     eax, ebx
    imul    eax, [rel gN]
    add     eax, r12d
    lea     rcx, [rel adj]
    movsxd  rax, eax
    cmp     byte [rcx + rax], 0
    je      .next
.take:
    lea     rax, [rel used]
    movsxd  rcx, r12d
    mov     byte [rax + rcx], 1
    mov     edi, r12d
    mov     esi, ebp
    inc     esi
    call    dfs
    lea     rax, [rel used]
    movsxd  rcx, r12d
    mov     byte [rax + rcx], 0
.next:
    inc     r12d
    jmp     .loop
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits