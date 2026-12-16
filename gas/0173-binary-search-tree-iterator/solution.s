.intel_syntax noprefix
# 173. Binary Search Tree Iterator
# 结构体：{ struct TreeNode **stk; int top; } —— stk 0、top 8
# 构造时把根到最左叶子的整条链压栈；next 弹出栈顶后，把它右子树的左脊链再压栈。
.text
.globl bstIteratorCreate
.globl bstIteratorNext
.globl bstIteratorHasNext

.extern malloc

# void pushLeft173(BSTIterator *it, struct TreeNode *node)
pushLeft173:
mov ecx, [rdi + 8]  # top
mov rdx, [rdi]  # stk
L_pushLeft173__loop:
test rsi, rsi
jz L_pushLeft173__done
mov [rdx + rcx * 8], rsi
inc ecx
mov rsi, [rsi + 8]  # node->left
jmp L_pushLeft173__loop
L_pushLeft173__done:
mov [rdi + 8], ecx
ret

# BSTIterator *bstIteratorCreate(struct TreeNode *root)
bstIteratorCreate:
push rbx
push r12
sub rsp, 8
mov r12, rdi  # root
mov edi, 16
call malloc@PLT
mov rbx, rax
mov dword ptr [rbx + 8], 0  # top = 0
mov edi, 10005 * 8
call malloc@PLT
mov [rbx], rax
mov rdi, rbx
mov rsi, r12
call pushLeft173
mov rax, rbx
add rsp, 8
pop r12
pop rbx
ret

# int bstIteratorNext(BSTIterator *obj)
bstIteratorNext:
mov ecx, [rdi + 8]
dec ecx
mov [rdi + 8], ecx
mov rdx, [rdi]
mov r8, [rdx + rcx * 8]  # 当前最小节点
mov eax, [r8]  # 返回值
mov rsi, [r8 + 16]  # 右子树
mov ecx, [rdi + 8]  # top（已减一）
L_bstIteratorNext__lp:
test rsi, rsi
jz L_bstIteratorNext__done
mov [rdx + rcx * 8], rsi
inc ecx
mov rsi, [rsi + 8]
jmp L_bstIteratorNext__lp
L_bstIteratorNext__done:
mov [rdi + 8], ecx
ret

# bool bstIteratorHasNext(BSTIterator *obj)
bstIteratorHasNext:
mov eax, [rdi + 8]
test eax, eax
setne al
movzx eax, al
ret

.section .note.GNU-stack,"",@progbits
