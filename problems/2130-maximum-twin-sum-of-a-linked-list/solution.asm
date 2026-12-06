; LeetCode 2130. Maximum Twin Sum of a Linked List
; int pairSum(struct ListNode *head)
; 把链表的值复制到数组，再用双指针从两端向中间求最大和。
;
; ListNode: val 在偏移 0，next 在偏移 8

default rel

section .bss
align 4
twin_values:
    resd 100000

section .text
global pairSum
pairSum:
    lea     r8, [rel twin_values]
    xor     ecx, ecx                ; 节点数

.copy:
    test    rdi, rdi
    jz      .copied
    mov     eax, dword [rdi]
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    mov     rdi, qword [rdi + 8]
    jmp     .copy

.copied:
    mov     eax, 0x80000000         ; best = INT_MIN
    xor     edx, edx                ; left
    lea     esi, [rcx - 1]          ; right

.loop:
    cmp     edx, esi
    jge     .done
    mov     r9d, dword [r8 + rdx*4]
    mov     r10d, dword [r8 + rsi*4]
    add     r9d, r10d
    cmp     r9d, eax
    cmovg   eax, r9d
    inc     edx
    dec     esi
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
