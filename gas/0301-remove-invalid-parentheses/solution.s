.intel_syntax noprefix
# LeetCode 301. Remove Invalid Parentheses

.bss
.balign 8
res301: .zero 32768
.balign 8
rc301: .zero 4
.balign 8
b301: .zero 64
.data
gS301: .quad 0
.text
.extern malloc
.extern strlen
.extern strcmp
.globl removeInvalidParentheses

# dfs301(edi=i, esi=open, edx=lrem, ecx=rrem, r8d=len)
dfs301:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov ebx, edi
mov ebp, esi
mov r12d, edx
mov r13d, ecx
mov r14d, r8d
mov r15, [rip+gS301]
movsxd rax, ebx
movzx eax, byte ptr [r15+rax]
test eax, eax
jnz L_dfs301__have
test r12d, r12d
jnz L_dfs301__ret
test r13d, r13d
jnz L_dfs301__ret
test ebp, ebp
jnz L_dfs301__ret
lea r10, [rip+b301]
movsxd rdx, r14d
mov byte ptr [r10+rdx], 0
mov dword ptr [rsp], 0
L_dfs301__ded:
mov ecx, [rsp]
cmp ecx, [rip+rc301]
jge L_dfs301__addnew
lea rax, [rip+res301]
movsxd rdx, ecx
mov rdi, [rax+rdx*8]
lea rsi, [rip+b301]
call strcmp@PLT
test eax, eax
jz L_dfs301__ret
inc dword ptr [rsp]
jmp L_dfs301__ded
L_dfs301__addnew:
cmp dword ptr [rip+rc301], 4095
jge L_dfs301__ret
movsxd rdi, r14d
inc rdi
call malloc@PLT
mov r8, rax
lea rsi, [rip+b301]
mov rdi, r8
movsxd rcx, r14d
rep movsb
mov byte ptr [rdi], 0
movsxd rcx, dword ptr [rip+rc301]
lea rax, [rip+res301]
mov [rax+rcx*8], r8
inc dword ptr [rip+rc301]
jmp L_dfs301__ret
L_dfs301__have:
cmp eax, '('
je L_dfs301__open
cmp eax, ')'
je L_dfs301__close
lea r10, [rip+b301]
movsxd rdx, r14d
mov [r10+rdx], al
mov edi, ebx
inc edi
mov esi, ebp
mov edx, r12d
mov ecx, r13d
mov r8d, r14d
inc r8d
call dfs301
jmp L_dfs301__ret
L_dfs301__open:
lea r10, [rip+b301]
movsxd rdx, r14d
mov byte ptr [r10+rdx], '('
mov edi, ebx
inc edi
mov esi, ebp
inc esi
mov edx, r12d
mov ecx, r13d
mov r8d, r14d
inc r8d
call dfs301
test r12d, r12d
jz L_dfs301__ret
mov edi, ebx
inc edi
mov esi, ebp
mov edx, r12d
dec edx
mov ecx, r13d
mov r8d, r14d
call dfs301
jmp L_dfs301__ret
L_dfs301__close:
test ebp, ebp
jz L_dfs301__rmclose
lea r10, [rip+b301]
movsxd rdx, r14d
mov byte ptr [r10+rdx], ')'
mov edi, ebx
inc edi
mov esi, ebp
dec esi
mov edx, r12d
mov ecx, r13d
mov r8d, r14d
inc r8d
call dfs301
L_dfs301__rmclose:
test r13d, r13d
jz L_dfs301__ret
mov edi, ebx
inc edi
mov esi, ebp
mov edx, r12d
mov ecx, r13d
dec ecx
mov r8d, r14d
call dfs301
L_dfs301__ret:
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# char **removeInvalidParentheses(char *s, int *returnSize)
removeInvalidParentheses:
push rbx
push rbp
push r12
push r13
sub rsp, 8
mov rbx, rdi
mov r12, rsi
mov [rip+gS301], rdi
mov dword ptr [rip+rc301], 0
call strlen@PLT
mov r13d, eax
xor ebp, ebp
xor r8d, r8d
xor ecx, ecx
L_removeInvalidParentheses__f:
cmp ecx, r13d
jge L_removeInvalidParentheses__fd
movsxd rax, ecx
movzx eax, byte ptr [rbx+rax]
cmp eax, '('
jne L_removeInvalidParentheses__f1
inc ebp
jmp L_removeInvalidParentheses__f2
L_removeInvalidParentheses__f1:
cmp eax, ')'
jne L_removeInvalidParentheses__f2
test ebp, ebp
jz L_removeInvalidParentheses__f3
dec ebp
jmp L_removeInvalidParentheses__f2
L_removeInvalidParentheses__f3:
inc r8d
L_removeInvalidParentheses__f2:
inc ecx
jmp L_removeInvalidParentheses__f
L_removeInvalidParentheses__fd:
xor ebp, ebp
xor r9d, r9d
mov ecx, r13d
dec ecx
L_removeInvalidParentheses__b:
test ecx, ecx
js L_removeInvalidParentheses__bd
movsxd rax, ecx
movzx eax, byte ptr [rbx+rax]
cmp eax, ')'
jne L_removeInvalidParentheses__b1
inc ebp
jmp L_removeInvalidParentheses__b2
L_removeInvalidParentheses__b1:
cmp eax, '('
jne L_removeInvalidParentheses__b2
test ebp, ebp
jz L_removeInvalidParentheses__b3
dec ebp
jmp L_removeInvalidParentheses__b2
L_removeInvalidParentheses__b3:
inc r9d
L_removeInvalidParentheses__b2:
dec ecx
jmp L_removeInvalidParentheses__b
L_removeInvalidParentheses__bd:
mov edx, r9d
mov ecx, r8d
xor edi, edi
xor esi, esi
xor r8d, r8d
call dfs301
mov eax, [rip+rc301]
mov [r12], eax
lea rax, [rip+res301]
add rsp, 8
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
