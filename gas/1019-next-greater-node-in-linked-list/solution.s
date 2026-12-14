.intel_syntax noprefix
# 1019. Next Greater Node In Linked List
# int *nextLargerNodes(struct ListNode *head, int *returnSize)
# 先把链表值摊成数组，再从右往左扫一个单调递减栈：
# 弹掉栈里所有 <= 当前值的下标，剩下的栈顶就是右侧第一个更大值。
.text
.globl nextLargerNodes

nextLargerNodes:
push rbx
push r12
push r13
push r14

lea rbx, [rip+buf1019]
lea r12, [rip+stk1019]
mov r14, rdi  # head
xor r13d, r13d  # n
L_nextLargerNodes__collect:
test r14, r14
jz L_nextLargerNodes__collect_done
mov eax, [r14]
mov [rbx + r13 * 4], eax
inc r13d
mov r14, [r14 + 8]
jmp L_nextLargerNodes__collect
L_nextLargerNodes__collect_done:
mov [rsi], r13d

xor r8d, r8d  # 栈顶指针（元素个数）
mov eax, r13d
dec eax  # i = n - 1
L_nextLargerNodes__scan:
cmp eax, 0
jl L_nextLargerNodes__done
mov edx, [rbx + rax * 4]  # 当前值
L_nextLargerNodes__pop:
test r8d, r8d
jz L_nextLargerNodes__pop_done
mov ecx, [r12 + r8 * 4 - 4]  # 栈顶下标
cmp [rbx + rcx * 4], edx
jg L_nextLargerNodes__pop_done
dec r8d
jmp L_nextLargerNodes__pop
L_nextLargerNodes__pop_done:
test r8d, r8d
jz L_nextLargerNodes__none
mov ecx, [r12 + r8 * 4 - 4]
mov ecx, [rbx + rcx * 4]
jmp L_nextLargerNodes__store
L_nextLargerNodes__none:
xor ecx, ecx
L_nextLargerNodes__store:
lea r9, [rip+ans1019]
mov [r9 + rax * 4], ecx
mov [r12 + r8 * 4], eax
inc r8d
dec eax
jmp L_nextLargerNodes__scan
L_nextLargerNodes__done:
lea rax, [rip+ans1019]
pop r14
pop r13
pop r12
pop rbx
ret

.bss
.balign 8
buf1019: .zero 40020
.balign 8
ans1019: .zero 40020
.balign 8
stk1019: .zero 40020

.section .note.GNU-stack,"",@progbits

