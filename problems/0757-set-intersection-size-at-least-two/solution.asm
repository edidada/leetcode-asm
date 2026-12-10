; LeetCode 757. Set Intersection Size At Least Two
; int intersectionSizeTwo(int **intervals, int intervalsSize, int *intervalsColSize)
; 区间按右端点升序排序，贪心维护已选的两个最大点 p1 < p2：
;   l <= p1 已满足；l <= p2 只需补右端点；否则补 r-1 与 r。
;
; System V AMD64 ABI: rdi = intervals, esi = n, rdx = colSize

default rel
%define IMAX 100000

section .bss
align 8
si_rows: resq IMAX

section .text
global intersectionSizeTwo
intersectionSizeTwo:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    lea     rbx, [rel si_rows]

    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .sortinit
    movsxd  rax, ecx
    mov     rdx, [r12 + rax*8]
    mov     [rbx + rax*8], rdx
    inc     ecx
    jmp     .copy

.sortinit:
    mov     r8d, 1
.sout:
    cmp     r8d, r13d
    jge     .greedy
    movsxd  rax, r8d
    mov     r9, [rbx + rax*8]
    mov     r10d, [r9 + 4]          ; 右端点
    mov     ecx, r8d
.shift:
    test    ecx, ecx
    jle     .place
    movsxd  rax, ecx
    mov     r11, [rbx + rax*8 - 8]
    mov     edi, [r11 + 4]
    cmp     edi, r10d
    jle     .place
    mov     [rbx + rax*8], r11
    dec     ecx
    jmp     .shift
.place:
    movsxd  rax, ecx
    mov     [rbx + rax*8], r9
    inc     r8d
    jmp     .sout

.greedy:
    xor     eax, eax                ; 计数
    mov     r8d, -1                 ; p1
    mov     r9d, -1                 ; p2
    xor     ecx, ecx
.loop:
    cmp     ecx, r13d
    jge     .done
    movsxd  rdx, ecx
    mov     rdx, [rbx + rdx*8]
    mov     r10d, [rdx]             ; l
    mov     r11d, [rdx + 4]         ; r
    cmp     r10d, r8d
    jle     .next                   ; 已有两点都在区间内
    cmp     r10d, r9d
    jg      .addtwo
    ; 只缺一个点：补 r
    add     eax, 1
    mov     r8d, r9d
    mov     r9d, r11d
    jmp     .next
.addtwo:
    add     eax, 2
    mov     r8d, r11d
    dec     r8d
    mov     r9d, r11d
.next:
    inc     ecx
    jmp     .loop
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits