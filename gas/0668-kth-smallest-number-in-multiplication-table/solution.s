.intel_syntax noprefix
# LeetCode 668. Kth Smallest Number in Multiplication Table

.text
.globl findKthNumberII

# cnt668(edi = m, esi = n, edx = v) -> eax = 表中 <= v 的个数
cnt668:
mov r10d, edx
xor r8d, r8d
mov r9d, 1
L_cnt668__l:
cmp r9d, edi
jg L_cnt668__d
mov eax, r10d
xor edx, edx
mov ecx, r9d
div ecx
cmp eax, esi
jle L_cnt668__add
mov eax, esi
L_cnt668__add:
add r8d, eax
inc r9d
jmp L_cnt668__l
L_cnt668__d:
mov eax, r8d
ret

# findKthNumberII(edi = m, esi = n, edx = k) -> eax
findKthNumberII:
push rbx
push rbp
push r12
push r13
push r14
sub rsp, 24
mov ebx, edi
mov ebp, esi
mov r12d, edx
mov r13, 1
mov eax, ebx
imul eax, ebp
movsxd r14, eax
L_findKthNumberII__w:
cmp r13, r14
jge L_findKthNumberII__done
mov rax, r13
add rax, r14
shr rax, 1
mov [rsp], rax
mov edi, ebx
mov esi, ebp
mov rdx, rax
call cnt668
movsxd rax, eax
cmp rax, r12
jge L_findKthNumberII__hi
mov rax, [rsp]
inc rax
mov r13, rax
jmp L_findKthNumberII__w
L_findKthNumberII__hi:
mov r14, [rsp]
jmp L_findKthNumberII__w
L_findKthNumberII__done:
mov rax, r13
add rsp, 24
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
