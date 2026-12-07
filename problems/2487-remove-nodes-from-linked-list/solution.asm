; LeetCode 2487. Remove Nodes From Linked List
; struct ListNode *removeNodes(struct ListNode *head)
; 先反转链表，再从头扫描并保留不小于已见最大值的节点，最后再反转回来。
; 效果等同于保留每个“右侧没有更大值”的节点。
;
; ListNode：val 在偏移 0，next 在偏移 8
; System V AMD64 ABI: rdi = head, 返回值 rax

default rel

section .text
global removeNodes
removeNodes:
    ; 第一次反转
    xor     eax, eax                ; prev
    mov     rdx, rdi                ; cur
.rev1:
    test    rdx, rdx
    jz      .rev1_done
    mov     rcx, qword [rdx + 8]
    mov     qword [rdx + 8], rax
    mov     rax, rdx
    mov     rdx, rcx
    jmp     .rev1
.rev1_done:
    mov     rdx, rax                ; cur
    xor     r8d, r8d                ; result head
    xor     r10d, r10d              ; result tail
    mov     r9d, 0x80000000         ; max seen
.filt:
    test    rdx, rdx
    jz      .filt_done
    mov     r11, qword [rdx + 8]    ; next
    mov     ecx, dword [rdx]
    cmp     ecx, r9d
    jl      .skip
    mov     r9d, ecx
    mov     qword [rdx + 8], 0
    test    r10, r10
    jz      .first
    mov     qword [r10 + 8], rdx
    mov     r10, rdx
    jmp     .next
.first:
    mov     r8, rdx
    mov     r10, rdx
    jmp     .next
.skip:
.next:
    mov     rdx, r11
    jmp     .filt
.filt_done:
    ; 第二次反转
    xor     eax, eax
    mov     rdx, r8
.rev2:
    test    rdx, rdx
    jz      .rev2_done
    mov     rcx, qword [rdx + 8]
    mov     qword [rdx + 8], rax
    mov     rax, rdx
    mov     rdx, rcx
    jmp     .rev2
.rev2_done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
