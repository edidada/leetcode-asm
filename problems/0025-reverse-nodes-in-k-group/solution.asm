; LeetCode 25. Reverse Nodes in k-Group
; struct ListNode *reverseKGroup(struct ListNode *head, int k)
;
; 哑结点 + 每组先探到第 k 个节点，记下 groupNext，就地反转这一段，
; 再把 groupPrev.next 指向原第 k 个、并把 groupPrev 推到段尾。
;
; System V AMD64 ABI: rdi = head, esi = k

default rel

section .text

global reverseKGroup
reverseKGroup:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12d, esi               ; k
    mov     qword [rsp], 0
    mov     [rsp + 8], rdi          ; dummy.next = head
    mov     rbx, rsp                ; groupPrev = dummy

    cmp     r12d, 1
    jle     .done

.group:
    mov     r13, rbx                ; kth = groupPrev
    xor     ecx, ecx
.probe:
    cmp     ecx, r12d
    jge     .probe_ok
    mov     r13, [r13 + 8]
    test    r13, r13
    jz      .done
    inc     ecx
    jmp     .probe
.probe_ok:
    mov     r14, [r13 + 8]          ; groupNext
    mov     r15, r14                ; prev = groupNext
    mov     rcx, [rbx + 8]          ; cur = groupPrev.next
.rev:
    cmp     rcx, r14
    je      .rev_done
    mov     rdx, [rcx + 8]
    mov     [rcx + 8], r15
    mov     r15, rcx
    mov     rcx, rdx
    jmp     .rev
.rev_done:
    mov     rax, [rbx + 8]          ; 原段首 → 反转后段尾
    mov     [rbx + 8], r13          ; groupPrev.next = kth
    mov     rbx, rax                ; groupPrev = 段尾
    jmp     .group

.done:
    mov     rax, [rsp + 8]
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
