.intel_syntax noprefix
# LeetCode 282. Expression Add Operators

.bss
.balign 8
res282: .zero 160000
.balign 8
rc282: .zero 4
.balign 8
b282: .zero 64
.data
gNum282: .quad 0
gN282: .long 0
gTgt282: .long 0
.text
.extern malloc
.extern strlen
.globl addOperators

# dfs282(edi=i, rsi=val, rdx=prev, ecx=len)
dfs282:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov ebx, edi
mov r12, rsi
mov r13, rdx
mov r14d, ecx
mov ebp, [rip+gN282]
mov r15, [rip+gNum282]
cmp ebx, ebp
jl L_dfs282__loop
movsxd rax, dword ptr [rip+gTgt282]
cmp r12, rax
jne L_dfs282__ret
cmp dword ptr [rip+rc282], 19999
jge L_dfs282__ret
movsxd rdi, r14d
inc rdi
call malloc@PLT
mov r8, rax
lea rsi, [rip+b282]
mov rdi, r8
movsxd rcx, r14d
rep movsb
mov byte ptr [rdi], 0
movsxd rcx, dword ptr [rip+rc282]
lea rax, [rip+res282]
mov [rax + rcx*8], r8
inc dword ptr [rip+rc282]
jmp L_dfs282__ret
L_dfs282__loop:
mov eax, r14d
test ebx, ebx
jz L_dfs282__nooff
inc eax
L_dfs282__nooff:
mov [rsp], eax
mov [rsp+8], r14d
mov [rsp+16], ebx
L_dfs282__jl:
mov eax, [rsp+16]
cmp eax, ebp
jge L_dfs282__ret
cmp eax, ebx
je L_dfs282__nz
movsxd rcx, ebx
cmp byte ptr [r15+rcx], '0'
je L_dfs282__ret
L_dfs282__nz:
lea r10, [rip+b282]
mov ecx, [rsp]
mov edx, [rsp+16]
sub edx, ebx
add ecx, edx
movsxd rdx, ecx
mov eax, [rsp+16]
movsxd rax, eax
mov al, [r15+rax]
mov [r10+rdx], al
inc ecx
mov [rsp+32], ecx
xor r8d, r8d
mov ecx, ebx
L_dfs282__pl:
cmp ecx, [rsp+16]
jg L_dfs282__pld
movsxd rax, ecx
movzx edx, byte ptr [r15+rax]
sub edx, 48
imul r8d, r8d, 10
add r8d, edx
inc ecx
jmp L_dfs282__pl
L_dfs282__pld:
movsxd r8, r8d
mov [rsp+24], r8
mov ecx, [rsp+32]
movsxd rdx, ecx
mov byte ptr [r10+rdx], 0
test ebx, ebx
jnz L_dfs282__ops
mov edi, [rsp+16]
inc edi
mov rsi, r8
mov rdx, r8
mov ecx, [rsp+32]
call dfs282
jmp L_dfs282__next
L_dfs282__ops:
lea r10, [rip+b282]
mov ecx, [rsp+8]
movsxd rdx, ecx
mov byte ptr [r10+rdx], '+'
mov edi, [rsp+16]
inc edi
mov rsi, r12
add rsi, [rsp+24]
mov rdx, [rsp+24]
mov ecx, [rsp+32]
call dfs282
lea r10, [rip+b282]
mov ecx, [rsp+8]
movsxd rdx, ecx
mov byte ptr [r10+rdx], '-'
mov edi, [rsp+16]
inc edi
mov rsi, r12
sub rsi, [rsp+24]
mov rdx, [rsp+24]
neg rdx
mov ecx, [rsp+32]
call dfs282
lea r10, [rip+b282]
mov ecx, [rsp+8]
movsxd rdx, ecx
mov byte ptr [r10+rdx], '*'
mov edi, [rsp+16]
inc edi
mov rax, [rsp+24]
mov rdx, r13
imul rdx, rax
mov rsi, r12
sub rsi, r13
add rsi, rdx
mov ecx, [rsp+32]
call dfs282
L_dfs282__next:
inc dword ptr [rsp+16]
jmp L_dfs282__jl
L_dfs282__ret:
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# char **addOperators(char *num, int target, int *returnSize)
addOperators:
push rbx
push r12
sub rsp, 8
mov rbx, rdx
mov [rip+gNum282], rdi
mov [rip+gTgt282], esi
mov dword ptr [rip+rc282], 0
call strlen@PLT
mov [rip+gN282], eax
xor edi, edi
xor esi, esi
xor edx, edx
xor ecx, ecx
call dfs282
mov eax, [rip+rc282]
mov [rbx], eax
lea rax, [rip+res282]
add rsp, 8
pop r12
pop rbx
ret

.section .note.GNU-stack,"",@progbits
