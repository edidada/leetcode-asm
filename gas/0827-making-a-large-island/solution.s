.intel_syntax noprefix
# LeetCode 827. Making A Large Island

.bss
.balign 8
par827: .zero 1000020
.balign 8
sz827: .zero 1000020
.text
.globl largestIsland

# find827(edi = x) -> eax 根（路径减半）
find827:
L_find827__l:
lea rdx, [rip+par827]
movsxd rax, edi
mov eax, [rdx+rax*4]
cmp eax, edi
je L_find827__d
movsxd rcx, eax
mov ecx, [rdx+rcx*4]
movsxd r8, edi
mov [rdx+r8*4], ecx
mov edi, ecx
jmp L_find827__l
L_find827__d:
ret

# uni827(edi = a, esi = b)
uni827:
push rbx
push r12
sub rsp, 8
mov r12d, esi
call find827
mov ebx, eax
mov edi, r12d
call find827
cmp eax, ebx
je L_uni827__ret
lea rcx, [rip+sz827]
movsxd rdx, eax
movsxd r8, ebx
mov r9d, [rcx+rdx*4]
mov r10d, [rcx+r8*4]
cmp r9d, r10d
jbe L_uni827__bBig
lea rdi, [rip+par827]
mov [rdi+r8*4], eax
add [rcx+rdx*4], r10d
jmp L_uni827__ret
L_uni827__bBig:
lea rdi, [rip+par827]
mov [rdi+rdx*4], ebx
add [rcx+r8*4], r9d
L_uni827__ret:
add rsp, 8
pop r12
pop rbx
ret

# largestIsland(rdi = grid, esi = n, rdx = colSize) -> eax
largestIsland:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 56
mov r12, rdi
mov r13d, esi
mov eax, r13d
imul eax, eax
mov [rsp+8], eax
xor ebx, ebx
lea r14, [rip+par827]
lea r15, [rip+sz827]
L_largestIsland__ini:
cmp ebx, [rsp+8]
jge L_largestIsland__uni
mov [r14+rbx*4], ebx
mov dword ptr [r15+rbx*4], 1
inc ebx
jmp L_largestIsland__ini
L_largestIsland__uni:
xor ebp, ebp
L_largestIsland__ur:
cmp ebp, r13d
jge L_largestIsland__scan
xor ebx, ebx
L_largestIsland__uc:
cmp ebx, r13d
jge L_largestIsland__urn
mov rax, [r12+rbp*8]
movsxd rcx, ebx
cmp dword ptr [rax+rcx*4], 1
jne L_largestIsland__ucn
mov edi, ebp
imul edi, r13d
add edi, ebx
mov eax, ebx
inc eax
cmp eax, r13d
jge L_largestIsland__down
mov rdx, [r12+rbp*8]
movsxd rcx, eax
cmp dword ptr [rdx+rcx*4], 1
jne L_largestIsland__down
mov esi, ebp
imul esi, r13d
add esi, ebx
inc esi
call uni827
L_largestIsland__down:
mov eax, ebp
inc eax
cmp eax, r13d
jge L_largestIsland__ucn
mov rdx, [r12+rax*8]
movsxd rcx, ebx
cmp dword ptr [rdx+rcx*4], 1
jne L_largestIsland__ucn
mov edi, ebp
imul edi, r13d
add edi, ebx
mov esi, edi
add esi, r13d
call uni827
L_largestIsland__ucn:
inc ebx
jmp L_largestIsland__uc
L_largestIsland__urn:
inc ebp
jmp L_largestIsland__ur
L_largestIsland__scan:
mov dword ptr [rsp+16], 0
xor ebp, ebp
L_largestIsland__sr:
cmp ebp, r13d
jge L_largestIsland__sr3
xor ebx, ebx
L_largestIsland__sc:
cmp ebx, r13d
jge L_largestIsland__srn
mov rax, [r12+rbp*8]
movsxd rcx, ebx
cmp dword ptr [rax+rcx*4], 1
jne L_largestIsland__zero
mov edi, ebp
imul edi, r13d
add edi, ebx
call find827
movsxd rdx, eax
mov ecx, [r15+rdx*4]
cmp ecx, [rsp+16]
jle L_largestIsland__scn
mov [rsp+16], ecx
jmp L_largestIsland__scn
L_largestIsland__zero:
mov dword ptr [rsp+40], 0
# 上邻
mov eax, ebp
dec eax
cmp eax, 0
jl L_largestIsland__zdown
mov rdx, [r12+rax*8]
movsxd rcx, ebx
cmp dword ptr [rdx+rcx*4], 1
jne L_largestIsland__zdown
mov edi, ebp
imul edi, r13d
add edi, ebx
sub edi, r13d
call find827
lea rdx, [rsp+24]
xor ecx, ecx
L_largestIsland__du1:
cmp ecx, [rsp+40]
jge L_largestIsland__nu1
mov r8d, [rdx+rcx*4]
cmp r8d, eax
je L_largestIsland__zdown
inc ecx
jmp L_largestIsland__du1
L_largestIsland__nu1:
movsxd rcx, dword ptr [rsp+40]
mov [rdx+rcx*4], eax
inc dword ptr [rsp+40]
L_largestIsland__zdown:
mov eax, ebp
inc eax
cmp eax, r13d
jge L_largestIsland__zleft
mov rdx, [r12+rax*8]
movsxd rcx, ebx
cmp dword ptr [rdx+rcx*4], 1
jne L_largestIsland__zleft
mov edi, ebp
imul edi, r13d
add edi, ebx
add edi, r13d
call find827
lea rdx, [rsp+24]
xor ecx, ecx
L_largestIsland__du2:
cmp ecx, [rsp+40]
jge L_largestIsland__nu2
mov r8d, [rdx+rcx*4]
cmp r8d, eax
je L_largestIsland__zleft
inc ecx
jmp L_largestIsland__du2
L_largestIsland__nu2:
movsxd rcx, dword ptr [rsp+40]
mov [rdx+rcx*4], eax
inc dword ptr [rsp+40]
L_largestIsland__zleft:
mov eax, ebx
dec eax
cmp eax, 0
jl L_largestIsland__zright
mov rdx, [r12+rbp*8]
movsxd rcx, eax
cmp dword ptr [rdx+rcx*4], 1
jne L_largestIsland__zright
mov edi, ebp
imul edi, r13d
add edi, ebx
dec edi
call find827
lea rdx, [rsp+24]
xor ecx, ecx
L_largestIsland__du3:
cmp ecx, [rsp+40]
jge L_largestIsland__nu3
mov r8d, [rdx+rcx*4]
cmp r8d, eax
je L_largestIsland__zright
inc ecx
jmp L_largestIsland__du3
L_largestIsland__nu3:
movsxd rcx, dword ptr [rsp+40]
mov [rdx+rcx*4], eax
inc dword ptr [rsp+40]
L_largestIsland__zright:
mov eax, ebx
inc eax
cmp eax, r13d
jge L_largestIsland__zsum
mov rdx, [r12+rbp*8]
movsxd rcx, eax
cmp dword ptr [rdx+rcx*4], 1
jne L_largestIsland__zsum
mov edi, ebp
imul edi, r13d
add edi, ebx
inc edi
call find827
lea rdx, [rsp+24]
xor ecx, ecx
L_largestIsland__du4:
cmp ecx, [rsp+40]
jge L_largestIsland__nu4
mov r8d, [rdx+rcx*4]
cmp r8d, eax
je L_largestIsland__zsum
inc ecx
jmp L_largestIsland__du4
L_largestIsland__nu4:
movsxd rcx, dword ptr [rsp+40]
mov [rdx+rcx*4], eax
inc dword ptr [rsp+40]
L_largestIsland__zsum:
mov ecx, 1
xor edx, edx
L_largestIsland__zs:
cmp edx, [rsp+40]
jge L_largestIsland__zdone
lea r8, [rsp+24]
mov eax, [r8+rdx*4]
movsxd rax, eax
add ecx, [r15+rax*4]
inc edx
jmp L_largestIsland__zs
L_largestIsland__zdone:
cmp ecx, [rsp+16]
jle L_largestIsland__scn
mov [rsp+16], ecx
L_largestIsland__scn:
inc ebx
jmp L_largestIsland__sc
L_largestIsland__srn:
inc ebp
jmp L_largestIsland__sr
L_largestIsland__sr3:
mov eax, [rsp+16]
add rsp, 56
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

