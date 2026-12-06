; LeetCode 1669. Merge In Between Linked Lists
; struct ListNode *mergeInBetween(struct ListNode *list1, int a, int b,
;                                 struct ListNode *list2)
; 找到第 a-1 个节点和第 b+1 个节点，把 list2 拼接进中间。
;
; ListNode: val 在偏移 0，next 在偏移 8
; System V AMD64 ABI: rdi = list1, esi = a, edx = b, rcx = list2

default rel

section .text
global mergeInBetween
mergeInBetween:
    ; prev = 第 a-1 个节点
    mov     r8, rdi
    mov     r9d, esi
    dec     r9d
.find_prev:
    test    r9d, r9d
    jle     .prev_done
    mov     r8, [r8 + 8]
    dec     r9d
    jmp     .find_prev

.prev_done:
    ; after = 第 b+1 个节点，从 list1 头开始走 b+1 步
    mov     r9, rdi
    mov     r10d, edx
    inc     r10d
.find_after:
    test    r10d, r10d
    jle     .after_done
    mov     r9, [r9 + 8]
    dec     r10d
    jmp     .find_after

.after_done:
    mov     [r8 + 8], rcx           ; prev->next = list2
    mov     rax, rcx
.find_tail:
    mov     r10, [rax + 8]
    test    r10, r10
    jz      .splice
    mov     rax, r10
    jmp     .find_tail

.splice:
    mov     [rax + 8], r9           ; list2 尾节点 -> after
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
