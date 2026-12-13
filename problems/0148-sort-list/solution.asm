; LeetCode 148. Sort List
; struct ListNode *sortList(struct ListNode *head)
; 把链表值收集进静态数组，自底向上归并排序，再写回链表节点。
;
; System V AMD64 ABI: rdi = head, 返回值 rax

default rel

section .text
global sortList
sortList:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    lea     r13, [rel a148]
    xor     ecx, ecx
    mov     rax, rdi
.collect:
    test    rax, rax
    jz      .cdone
    mov     edx, [rax]
    mov     [r13 + rcx*4], edx
    inc     ecx
    mov     rax, [rax + 8]
    jmp     .collect
.cdone:
    mov     r14d, ecx
    mov     ebx, 1
.outer:
    cmp     ebx, r14d
    jge     .sorted
    xor     ebp, ebp
.looplo:
    cmp     ebp, r14d
    jge     .nextwidth
    lea     eax, [rbp + rbx]
    cmp     eax, r14d
    jle     .midok
    mov     eax, r14d
.midok:
    mov     r8d, eax
    lea     eax, [rbp + rbx*2]
    cmp     eax, r14d
    jle     .hiok
    mov     eax, r14d
.hiok:
    mov     r9d, eax
    mov     r10d, ebp
    mov     r11d, r8d
    mov     ecx, ebp
.merge:
    cmp     r10d, r8d
    jge     .takejonly
    cmp     r11d, r9d
    jge     .takeionly
    mov     eax, [r13 + r10*4]
    mov     edx, [r13 + r11*4]
    cmp     eax, edx
    jg      .takej
    lea     rsi, [rel tmp148]
    mov     [rsi + rcx*4], eax
    inc     r10d
    inc     ecx
    jmp     .merge
.takej:
    lea     rsi, [rel tmp148]
    mov     [rsi + rcx*4], edx
    inc     r11d
    inc     ecx
    jmp     .merge
.takeionly:
    cmp     r10d, r8d
    jge     .copydone
    mov     eax, [r13 + r10*4]
    lea     rsi, [rel tmp148]
    mov     [rsi + rcx*4], eax
    inc     r10d
    inc     ecx
    jmp     .takeionly
.takejonly:
    cmp     r11d, r9d
    jge     .copydone
    mov     eax, [r13 + r11*4]
    lea     rsi, [rel tmp148]
    mov     [rsi + rcx*4], eax
    inc     r11d
    inc     ecx
    jmp     .takejonly
.copydone:
    mov     ecx, ebp
    lea     rsi, [rel tmp148]
.cp:
    cmp     ecx, r9d
    jge     .cpdone
    mov     eax, [rsi + rcx*4]
    mov     [r13 + rcx*4], eax
    inc     ecx
    jmp     .cp
.cpdone:
    lea     ebp, [rbp + rbx*2]
    jmp     .looplo
.nextwidth:
    shl     ebx, 1
    jmp     .outer
.sorted:
    mov     rax, r12
    xor     ecx, ecx
.wb:
    test    rax, rax
    jz      .done
    mov     edx, [r13 + rcx*4]
    mov     [rax], edx
    inc     ecx
    mov     rax, [rax + 8]
    jmp     .wb
.done:
    mov     rax, r12
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
a148:   resd 50005
tmp148: resd 50005

section .note.GNU-stack noalloc noexec nowrite progbits