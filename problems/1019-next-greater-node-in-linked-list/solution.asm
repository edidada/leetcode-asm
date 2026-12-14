; 1019. Next Greater Node In Linked List
; int *nextLargerNodes(struct ListNode *head, int *returnSize)
; 先把链表值摊成数组，再从右往左扫一个单调递减栈：
; 弹掉栈里所有 <= 当前值的下标，剩下的栈顶就是右侧第一个更大值。
section .text
global nextLargerNodes

nextLargerNodes:
    push rbx
    push r12
    push r13
    push r14

    lea rbx, [rel buf1019]
    lea r12, [rel stk1019]
    mov r14, rdi                 ; head
    xor r13d, r13d               ; n
.collect:
    test r14, r14
    jz .collect_done
    mov eax, [r14]
    mov [rbx + r13 * 4], eax
    inc r13d
    mov r14, [r14 + 8]
    jmp .collect
.collect_done:
    mov [rsi], r13d

    xor r8d, r8d                 ; 栈顶指针（元素个数）
    mov eax, r13d
    dec eax                      ; i = n - 1
.scan:
    cmp eax, 0
    jl .done
    mov edx, [rbx + rax * 4]     ; 当前值
.pop:
    test r8d, r8d
    jz .pop_done
    mov ecx, [r12 + r8 * 4 - 4]  ; 栈顶下标
    cmp [rbx + rcx * 4], edx
    jg .pop_done
    dec r8d
    jmp .pop
.pop_done:
    test r8d, r8d
    jz .none
    mov ecx, [r12 + r8 * 4 - 4]
    mov ecx, [rbx + rcx * 4]
    jmp .store
.none:
    xor ecx, ecx
.store:
    lea r9, [rel ans1019]
    mov [r9 + rax * 4], ecx
    mov [r12 + r8 * 4], eax
    inc r8d
    dec eax
    jmp .scan
.done:
    lea rax, [rel ans1019]
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .bss
buf1019: resd 10005
ans1019: resd 10005
stk1019: resd 10005

section .note.GNU-stack noalloc noexec nowrite progbits
