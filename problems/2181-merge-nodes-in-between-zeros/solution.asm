; LeetCode 2181. Merge Nodes in Between Zeros
; struct ListNode *mergeNodes(struct ListNode *head)
; 跳过开头的 0，把每段非零节点的和写回该段第一个节点，
; 再把各段首节点依次连接起来。
;
; ListNode: val 在偏移 0，next 在偏移 8

default rel

section .text
global mergeNodes
mergeNodes:
    mov     rdi, qword [rdi + 8]    ; cur = head->next
    test    rdi, rdi
    jz      .null
    cmp     dword [rdi], 0
    je      .null                   ; 只有末尾的 0

    xor     r8, r8                  ; 新链表头
    xor     r9, r9                  ; 新链表尾
    mov     r10, rdi                ; cur

.loop:
    test    r10, r10
    jz      .done
    mov     r11, r10                ; 当前段首节点
    xor     eax, eax                ; 段内和

.sum:
    mov     ecx, dword [r10]
    test    ecx, ecx
    jz      .segment_end
    add     eax, ecx
    mov     r10, qword [r10 + 8]
    jmp     .sum

.segment_end:
    mov     dword [r11], eax        ; 段首写入和
    mov     rdx, qword [r10 + 8]    ; 下一个 0 之后的节点
    mov     qword [r11 + 8], rdx
    test    r8, r8
    jnz     .link_tail
    mov     r8, r11
    jmp     .set_tail
.link_tail:
    mov     qword [r9 + 8], r11
.set_tail:
    mov     r9, r11
    mov     r10, rdx
    jmp     .loop

.done:
    mov     rax, r8
    ret

.null:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
