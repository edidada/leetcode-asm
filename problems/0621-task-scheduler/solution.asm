; LeetCode 621. Task Scheduler
; int leastInterval(char *tasks, int tasksSize, int n)
; 统计最多频次 maxf 及其任务种类 cnt，答案为 max(tasksSize, (maxf-1)*(n+1)+cnt)。
;
; System V AMD64 ABI: rdi = tasks, esi = tasksSize, edx = n, 返回值 eax

default rel

section .text
global leastInterval
leastInterval:
    lea     r8, [rel f621]
    xor     eax, eax
    mov     ecx, 26
.z:
    mov     [r8 + rcx*4 - 4], eax
    dec     ecx
    jnz     .z
    xor     ecx, ecx
.cnt:
    cmp     ecx, esi
    jge     .cntd
    movsxd  rax, ecx
    movzx   eax, byte [rdi + rax]
    sub     eax, 'A'
    movsxd  rax, eax
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .cnt
.cntd:
    xor     r9d, r9d
    xor     r10d, r10d
    xor     ecx, ecx
.m:
    cmp     ecx, 26
    jge     .md
    mov     eax, [r8 + rcx*4]
    cmp     eax, r9d
    jle     .notmore
    mov     r9d, eax
    mov     r10d, 1
    jmp     .mn
.notmore:
    cmp     eax, r9d
    jne     .mn
    inc     r10d
.mn:
    inc     ecx
    jmp     .m
.md:
    mov     eax, r9d
    dec     eax
    lea     ecx, [rdx + 1]
    imul    eax, ecx
    add     eax, r10d
    cmp     eax, esi
    jge     .ret
    mov     eax, esi
.ret:
    ret

section .bss
f621: resd 26

section .note.GNU-stack noalloc noexec nowrite progbits
