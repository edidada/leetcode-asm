.intel_syntax noprefix
# LeetCode 652. Find Duplicate Subtrees

.bss
.balign 8
kL652: .zero 65536
.balign 8
kV652: .zero 65536
.balign 8
kR652: .zero 65536
.balign 8
id652: .zero 65536
.balign 8
cnt652: .zero 65536
.balign 8
used652: .zero 16384
.balign 8
gid652: .zero 4
.balign 8
rc652: .zero 4
.balign 8
rsz652: .zero 8
.balign 8
res652: .zero 40040
.text
.globl findDuplicateSubtrees
.extern malloc

# dfs652(rdi = 节点) -> eax = 该子树编号（空树为 0）
dfs652:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov rbx, rdi
test rbx, rbx
jnz L_dfs652__nn
xor eax, eax
jmp L_dfs652__ret
L_dfs652__nn:
mov rdi, [rbx+8]
call dfs652
mov r12d, eax
mov rdi, [rbx+16]
call dfs652
mov r13d, eax
mov r14d, [rbx]
# 哈希槽
mov eax, r12d
imul eax, eax, 31
add eax, r14d
imul eax, eax, 31
add eax, r13d
and eax, 16383
mov r15d, eax
L_dfs652__probe:
lea rdx, [rip+used652]
cmp byte ptr [rdx+r15], 0
je L_dfs652__ins
lea rdx, [rip+kL652]
cmp dword ptr [rdx+r15*4], r12d
jne L_dfs652__next
lea rdx, [rip+kV652]
cmp dword ptr [rdx+r15*4], r14d
jne L_dfs652__next
lea rdx, [rip+kR652]
cmp dword ptr [rdx+r15*4], r13d
jne L_dfs652__next
lea rdx, [rip+cnt652]
inc dword ptr [rdx+r15*4]
mov eax, [rdx+r15*4]
cmp eax, 2
jne L_dfs652__got
mov rdx, [rip+rsz652]
mov ecx, [rip+rc652]
lea rdx, [rip+res652]
mov [rdx+rcx*8], rbx
inc ecx
mov [rip+rc652], ecx
L_dfs652__got:
lea rdx, [rip+id652]
mov eax, [rdx+r15*4]
jmp L_dfs652__ret
L_dfs652__next:
inc r15d
and r15d, 16383
jmp L_dfs652__probe
L_dfs652__ins:
lea rdx, [rip+used652]
mov byte ptr [rdx+r15], 1
lea rdx, [rip+kL652]
mov [rdx+r15*4], r12d
lea rdx, [rip+kV652]
mov [rdx+r15*4], r14d
lea rdx, [rip+kR652]
mov [rdx+r15*4], r13d
lea rdx, [rip+gid652]
mov eax, [rdx]
inc eax
mov [rdx], eax
lea rdx, [rip+id652]
mov [rdx+r15*4], eax
lea rdx, [rip+cnt652]
mov dword ptr [rdx+r15*4], 1
L_dfs652__ret:
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# findDuplicateSubtrees(rdi = root, rsi = returnSize) -> rax = TreeNode**
findDuplicateSubtrees:
push rbx
push r12
sub rsp, 8
mov rbx, rdi
mov [rip+rsz652], rsi
lea rdi, [rip+used652]
xor eax, eax
mov ecx, 16384
rep stosb
lea rdi, [rip+cnt652]
xor eax, eax
mov ecx, 16384
rep stosd
mov dword ptr [rip+gid652], 0
mov dword ptr [rip+rc652], 0
mov rdi, rbx
call dfs652
mov rdx, [rip+rsz652]
mov eax, [rip+rc652]
mov [rdx], eax
lea rax, [rip+res652]
add rsp, 8
pop r12
pop rbx
ret

.section .note.GNU-stack,"",@progbits
