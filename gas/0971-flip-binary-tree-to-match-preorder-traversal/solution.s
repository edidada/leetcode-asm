.intel_syntax noprefix
# LeetCode 971. Flip Binary Tree To Match Preorder Traversal

.bss
.balign 8
idx971: .zero 4
.balign 8
ok971: .zero 4
.balign 8
cnt971: .zero 4
.balign 8
out971: .zero 512
.balign 8
empty971: .zero 4
.text
.globl flipMatchVoyage
.extern malloc

# int *flipMatchVoyage(struct TreeNode *root, int *voyage, int voyageSize,
# int *returnSize)
flipMatchVoyage:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov r12, rdi  # root
mov r13, rsi  # voyage
mov r14d, edx  # voyageSize
mov [rsp], rcx  # returnSize
mov dword ptr [rip+idx971], 0
mov dword ptr [rip+ok971], 1
mov dword ptr [rip+cnt971], 0
mov rdi, r12
call dfs971
cmp dword ptr [rip+ok971], 0
jne L_flipMatchVoyage__good
mov rcx, [rsp]
mov dword ptr [rcx], 0
lea rax, [rip+empty971]
jmp L_flipMatchVoyage__out
L_flipMatchVoyage__good:
mov eax, [rip+cnt971]
mov rcx, [rsp]
mov [rcx], eax
mov edi, eax
shl rdi, 2
test rdi, rdi
jnz L_flipMatchVoyage__alloc
mov edi, 4
L_flipMatchVoyage__alloc:
call malloc@PLT
mov r15, rax
xor ecx, ecx
L_flipMatchVoyage__copy:
cmp ecx, [rip+cnt971]
jge L_flipMatchVoyage__done
lea rdi, [rip+out971]
mov edx, [rdi + rcx*4]
mov [r15 + rcx*4], edx
inc ecx
jmp L_flipMatchVoyage__copy
L_flipMatchVoyage__done:
mov rax, r15
L_flipMatchVoyage__out:
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# dfs971(node)；用 r12/r13/r14 全局寄存器（由调用者保存）
dfs971:
push rbx
test rdi, rdi
jz L_dfs971__ret
cmp dword ptr [rip+ok971], 0
je L_dfs971__ret
mov eax, [rip+idx971]
cmp eax, r14d
jge L_dfs971__bad
mov edx, [rdi]
cmp edx, [r13 + rax*4]
jne L_dfs971__bad
inc eax
mov [rip+idx971], eax
# 若左孩子存在且与下一个前序元素不符，则必须翻转
mov rbx, [rdi+8]
test rbx, rbx
jz L_dfs971__plain
cmp eax, r14d
jge L_dfs971__plain
mov edx, [rbx]
cmp edx, [r13 + rax*4]
je L_dfs971__plain
# 记录翻转
mov ecx, [rip+cnt971]
mov edx, [rdi]
lea rdi, [rip+out971]
mov [rdi + rcx*4], edx
inc ecx
mov [rip+cnt971], ecx
mov rbx, rdi
mov rdi, [rbx+16]  # 先右
call dfs971
mov rdi, [rbx+8]  # 再左
call dfs971
jmp L_dfs971__ret
L_dfs971__plain:
mov rbx, rdi
mov rdi, [rbx+8]
call dfs971
mov rdi, [rbx+16]
call dfs971
jmp L_dfs971__ret
L_dfs971__bad:
mov dword ptr [rip+ok971], 0
L_dfs971__ret:
pop rbx
ret

.section .note.GNU-stack,"",@progbits
