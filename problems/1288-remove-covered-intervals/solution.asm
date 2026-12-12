; LeetCode 1288. Remove Covered Intervals
; int removeCoveredIntervals(int** intervals, int intervalsSize, int* intervalsColSize)
;
; 按「起点升序、终点降序」排序，随后扫描：只有终点大于此前最大终点的区间才不被覆盖。

section .bss
align 16
iv88: resd 2000

section .text
global removeCoveredIntervals
removeCoveredIntervals:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    lea     r13, [rel iv88]

    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .srt
    mov     rax, [rbx + rcx*8]
    mov     edx, ecx
    shl     edx, 3
    movsxd  rdx, edx
    mov     r8d, [rax]
    mov     [r13 + rdx], r8d
    mov     r9d, [rax+4]
    mov     [r13 + rdx + 4], r9d
    inc     ecx
    jmp     .cp

.srt:
    mov     ebx, 1
.oi:
    cmp     ebx, r12d
    jge     .scan
    mov     eax, ebx
    shl     eax, 3
    movsxd  rax, eax
    mov     r8d, [r13 + rax]
    mov     r9d, [r13 + rax + 4]
    mov     ecx, ebx
.pk:
    test    ecx, ecx
    jle     .pl
    mov     edx, ecx
    dec     edx
    shl     edx, 3
    movsxd  rdx, edx
    mov     r10d, [r13 + rdx]
    mov     r11d, [r13 + rdx + 4]
    cmp     r10d, r8d
    jg      .shift
    jl      .pl
    cmp     r11d, r9d
    jge     .pl
.shift:
    mov     [r13 + rax], r10d
    mov     [r13 + rax + 4], r11d
    mov     eax, edx
    dec     ecx
    jmp     .pk
.pl:
    mov     [r13 + rax], r8d
    mov     [r13 + rax + 4], r9d
    inc     ebx
    jmp     .oi

.scan:
    mov     r14d, -1                  ; 目前最大终点
    xor     r15d, r15d                ; 计数
    xor     ecx, ecx
.sc:
    cmp     ecx, r12d
    jge     .done
    mov     eax, ecx
    shl     eax, 3
    movsxd  rax, eax
    mov     r9d, [r13 + rax + 4]
    cmp     r9d, r14d
    jle     .sn
    inc     r15d
    mov     r14d, r9d
.sn:
    inc     ecx
    jmp     .sc
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits