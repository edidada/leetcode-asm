.intel_syntax noprefix
# LeetCode 546. Remove Boxes

.bss
.balign 8
dp546: .zero 4080400
.balign 8
bx546: .zero 420
.text
.globl removeBoxes

# 记忆化搜索：edi=l, esi=r, edx=k（右侧已有 k 个与 boxes[r] 相同的盒子）
rb546:
push rbx
push rbp
push r12
push r13
sub rsp, 24
mov ebx, edi
mov ebp, esi
mov r12d, edx
cmp ebx, ebp
jg L_rb546__zero
mov eax, ebx
imul eax, eax, 101
add eax, ebp
imul eax, eax, 101
add eax, r12d
movsxd rax, eax
lea rdx, [rip+dp546]
mov ecx, [rdx + rax*4]
cmp ecx, -1
jne L_rb546__save
# best = f(l, r-1, 0) + (k+1)^2
mov edi, ebx
lea esi, [rbp - 1]
xor edx, edx
call rb546
lea ecx, [r12 + 1]
imul ecx, ecx
add eax, ecx
mov r13d, eax
mov [rsp], ebx  # m = l
L_rb546__mloop:
mov eax, [rsp]
cmp eax, ebp
jge L_rb546__mdone
movsxd rdx, eax
lea rcx, [rip+bx546]
mov r8d, [rcx + rdx*4]
movsxd rdx, ebp
cmp r8d, [rcx + rdx*4]
jne L_rb546__mnext
mov edi, ebx
mov esi, [rsp]
lea edx, [r12 + 1]
call rb546
mov [rsp+8], eax
mov edi, [rsp]
inc edi
lea esi, [rbp - 1]
xor edx, edx
call rb546
add eax, [rsp+8]
cmp eax, r13d
jle L_rb546__mnext
mov r13d, eax
L_rb546__mnext:
inc dword ptr [rsp]
jmp L_rb546__mloop
L_rb546__mdone:
mov eax, ebx
imul eax, eax, 101
add eax, ebp
imul eax, eax, 101
add eax, r12d
movsxd rax, eax
lea rdx, [rip+dp546]
mov [rdx + rax*4], r13d
mov eax, r13d
jmp L_rb546__out
L_rb546__zero:
xor eax, eax
jmp L_rb546__out
L_rb546__save:
mov eax, ecx
L_rb546__out:
add rsp, 24
pop r13
pop r12
pop rbp
pop rbx
ret

# int removeBoxes(int *boxes, int boxesSize)
removeBoxes:
push rbx
push r12
sub rsp, 8
mov rbx, rdi
mov r12d, esi
lea rdi, [rip+dp546]
mov ecx, 1020100
mov eax, -1
rep stosd
lea rdi, [rip+bx546]
mov rsi, rbx
movsxd rcx, r12d
rep movsd
xor edi, edi
lea esi, [r12 - 1]
xor edx, edx
call rb546
add rsp, 8
pop r12
pop rbx
ret

.section .note.GNU-stack,"",@progbits
