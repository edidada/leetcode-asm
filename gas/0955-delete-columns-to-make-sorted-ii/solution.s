.intel_syntax noprefix
# LeetCode 955. Delete Columns to Make Sorted II

.bss
.balign 8
sep955: .zero 1005
.text
.globl minDeletionSize
.extern strlen

# int minDeletionSize(char **strs, int strsSize)
minDeletionSize:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov r12, rdi
mov r13d, esi  # n
mov rdi, [r12]
call strlen@PLT
mov r14, rax  # m
lea r15, [rip+sep955]
xor ecx, ecx
xor eax, eax
L_minDeletionSize__clr:
cmp ecx, r13d
jge L_minDeletionSize__col
mov [r15 + rcx], al
inc ecx
jmp L_minDeletionSize__clr
L_minDeletionSize__col:
xor ebx, ebx  # 列
xor ebp, ebp  # 答案
L_minDeletionSize__colloop:
cmp rbx, r14
jge L_minDeletionSize__done
# 先判断该列是否必须删除
xor ecx, ecx
L_minDeletionSize__need:
lea eax, [rcx+1]
cmp eax, r13d
jge L_minDeletionSize__mark
cmp byte ptr [r15 + rcx], 0
jne L_minDeletionSize__nx1
mov rdi, [r12 + rcx*8]
movzx eax, byte ptr [rdi + rbx]
mov rdi, [r12 + rcx*8 + 8]
movzx edx, byte ptr [rdi + rbx]
cmp eax, edx
jg L_minDeletionSize__del
L_minDeletionSize__nx1:
inc ecx
jmp L_minDeletionSize__need
L_minDeletionSize__del:
inc ebp
jmp L_minDeletionSize__nextcol
L_minDeletionSize__mark:
xor ecx, ecx
L_minDeletionSize__m2:
lea eax, [rcx+1]
cmp eax, r13d
jge L_minDeletionSize__nextcol
cmp byte ptr [r15 + rcx], 0
jne L_minDeletionSize__nx2
mov rdi, [r12 + rcx*8]
movzx eax, byte ptr [rdi + rbx]
mov rdi, [r12 + rcx*8 + 8]
movzx edx, byte ptr [rdi + rbx]
cmp eax, edx
jge L_minDeletionSize__nx2
mov byte ptr [r15 + rcx], 1
L_minDeletionSize__nx2:
inc ecx
jmp L_minDeletionSize__m2
L_minDeletionSize__nextcol:
inc rbx
jmp L_minDeletionSize__colloop
L_minDeletionSize__done:
mov eax, ebp
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

