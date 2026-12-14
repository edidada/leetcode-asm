.intel_syntax noprefix
# 138. Copy List with Random Pointer
# struct RandomNode *copyRandomList(struct RandomNode *head)
# 「原地穿插」三步：
# 1) 每个原节点后面插入它的副本（o -> c -> o.next）；
# 2) 副本的 random = 原节点 random 的副本（即 random->next），无需哈希表；
# 3) 拆成两条链：还原原链表，同时把副本串成新链表。
.text
.globl copyRandomList

.extern calloc

copyRandomList:
push rbp
mov rbp, rsp
push rbx
push r12
push r13
push r14
push r15
sub rsp, 8
mov r14, rdi  # head
test r14, r14
jz L_copyRandomList__null

mov r12, r14
L_copyRandomList__p1:
test r12, r12
jz L_copyRandomList__p1_done
mov edi, 1
mov esi, 24
call calloc@PLT
mov r13, rax
mov eax, [r12]
mov [r13], eax  # 副本 val
mov rax, [r12 + 8]
mov [r13 + 8], rax  # 副本 next = 原 next
mov [r12 + 8], r13  # 原 next = 副本
mov r12, rax
jmp L_copyRandomList__p1
L_copyRandomList__p1_done:

mov r12, r14
L_copyRandomList__p2:
test r12, r12
jz L_copyRandomList__p2_done
mov r13, [r12 + 8]
mov rax, [r12 + 16]  # 原 random
test rax, rax
jz L_copyRandomList__p2_null
mov rax, [rax + 8]  # random 的副本
mov [r13 + 16], rax
jmp L_copyRandomList__p2_next
L_copyRandomList__p2_null:
mov qword ptr [r13 + 16], 0
L_copyRandomList__p2_next:
mov r12, [r13 + 8]
jmp L_copyRandomList__p2
L_copyRandomList__p2_done:

mov r15, [r14 + 8]  # 新头
mov r12, r14
L_copyRandomList__p3:
test r12, r12
jz L_copyRandomList__done
mov r13, [r12 + 8]  # 副本
mov rax, [r13 + 8]  # 下一个原节点
mov [r12 + 8], rax
test rax, rax
jz L_copyRandomList__p3_last
mov rdx, [rax + 8]
mov [r13 + 8], rdx
jmp L_copyRandomList__p3_next
L_copyRandomList__p3_last:
mov qword ptr [r13 + 8], 0
L_copyRandomList__p3_next:
mov r12, rax
jmp L_copyRandomList__p3
L_copyRandomList__done:
mov rax, r15
jmp L_copyRandomList__out
L_copyRandomList__null:
xor eax, eax
L_copyRandomList__out:
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbx
pop rbp
ret

.section .note.GNU-stack,"",@progbits

