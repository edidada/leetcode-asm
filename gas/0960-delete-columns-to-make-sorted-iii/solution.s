.intel_syntax noprefix
# LeetCode 960. Delete Columns to Make Sorted III

.bss
.balign 8
dp960: .zero 4020
.text
.globl minDeletionSize
.extern strlen

# minDeletionSize(rdi = strs, esi = n) -> eax
minDeletionSize:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov r12, rdi
mov r13d, esi
mov rdi, [r12]
call strlen@PLT
mov ebp, eax  # 列数
xor ebx, ebx
mov r15d, 1
L_minDeletionSize__i:
cmp ebx, ebp
jge L_minDeletionSize__done
lea rdx, [rip+dp960]
movsxd rcx, ebx
mov dword ptr [rdx+rcx*4], 1
xor r14d, r14d
L_minDeletionSize__j:
cmp r14d, ebx
jge L_minDeletionSize__imax
xor ecx, ecx
L_minDeletionSize__k:
cmp ecx, r13d
jge L_minDeletionSize__ok
mov rax, [r12+rcx*8]
movsxd rdx, r14d
movzx r8d, byte ptr [rax+rdx]
movsxd r9, ebx
movzx r10d, byte ptr [rax+r9]
cmp r8d, r10d
jg L_minDeletionSize__jnext
inc ecx
jmp L_minDeletionSize__k
L_minDeletionSize__ok:
lea rdx, [rip+dp960]
movsxd rcx, r14d
mov eax, [rdx+rcx*4]
inc eax
movsxd rcx, ebx
cmp eax, [rdx+rcx*4]
jle L_minDeletionSize__jnext
mov [rdx+rcx*4], eax
L_minDeletionSize__jnext:
inc r14d
jmp L_minDeletionSize__j
L_minDeletionSize__imax:
lea rdx, [rip+dp960]
movsxd rcx, ebx
mov eax, [rdx+rcx*4]
cmp eax, r15d
jle L_minDeletionSize__inext
mov r15d, eax
L_minDeletionSize__inext:
inc ebx
jmp L_minDeletionSize__i
L_minDeletionSize__done:
mov eax, ebp
sub eax, r15d
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

