; LeetCode 2657. Find the Prefix Common Array of Two Arrays
; int *findThePrefixCommonArray(int *A, int ASize, int *B, int BSize,
;                               int *returnSize)
; 维护两个数组的已见标记，逐个前缀统计公共元素个数。
;
; System V AMD64 ABI: rdi = A, esi = ASize, rdx = B, ecx = BSize, r8 = returnSize

default rel

section .bss
align 1
pc_seen_a: resb 1005
pc_seen_b: resb 1005

align 4
pc_res: resd 1005

section .text
global findThePrefixCommonArray
findThePrefixCommonArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; A
    mov     r14, rdx                ; B
    mov     r15d, esi               ; ASize
    mov     r10, r8                 ; returnSize
    lea     rbx, [rel pc_seen_a]
    lea     rbp, [rel pc_seen_b]
    lea     r9, [rel pc_res]

    mov     dword [r10], r15d

    ; 清空标记
    xor     eax, eax
.clear:
    cmp     eax, 1005
    jge     .loop_setup
    mov     byte [rbx + rax], 0
    mov     byte [rbp + rax], 0
    inc     eax
    jmp     .clear

.loop_setup:
    xor     ecx, ecx                ; i
    xor     r11d, r11d              ; common

.loop:
    cmp     ecx, r15d
    jge     .done
    mov     eax, dword [r12 + rcx*4] ; a
    mov     edx, dword [r14 + rcx*4] ; b

    cmp     eax, edx
    jne     .different
    inc     r11d
    mov     byte [rbx + rax], 1
    mov     byte [rbp + rdx], 1
    jmp     .store

.different:
    cmp     byte [rbp + rax], 0
    je      .mark_a
    inc     r11d
.mark_a:
    mov     byte [rbx + rax], 1
    cmp     byte [rbx + rdx], 0
    je      .mark_b
    inc     r11d
.mark_b:
    mov     byte [rbp + rdx], 1

.store:
    mov     dword [r9 + rcx*4], r11d
    inc     ecx
    jmp     .loop

.done:
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
