; LeetCode 1721. Swapping Nodes in a Linked List
; struct ListNode *swapNodes(struct ListNode *head, int k)
; 找到正数第 k 个节点，再求链表长度，定位倒数第 k 个节点，交换两者的值。
;
; ListNode: val 在偏移 0，next 在偏移 8
; System V AMD64 ABI: rdi = head, esi = k, 返回值 rax = head

default rel

section .text
global swapNodes
swapNodes:
    ; first = 正数第 k 个节点
    mov     r8, rdi
    mov     ecx, esi
    dec     ecx
.find_first:
    test    ecx, ecx
    jz      .first_done
    mov     r8, [r8 + 8]
    dec     ecx
    jmp     .find_first

.first_done:
    ; 求链表长度
    mov     r9, rdi
    xor     eax, eax
.len_loop:
    test    r9, r9
    jz      .len_done
    inc     eax
    mov     r9, [r9 + 8]
    jmp     .len_loop

.len_done:
    ; second = 正数第 n-k+1 个节点，即从头走 n-k 步
    mov     ecx, eax
    sub     ecx, esi
    mov     r9, rdi
.find_second:
    test    ecx, ecx
    jz      .swap
    mov     r9, [r9 + 8]
    dec     ecx
    jmp     .find_second

.swap:
    mov     eax, [r8]
    mov     edx, [r9]
    mov     [r8], edx
    mov     [r9], eax
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
