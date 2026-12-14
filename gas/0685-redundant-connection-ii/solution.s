.intel_syntax noprefix
# LeetCode 685. Redundant Connection II

.bss
.balign 8
par685: .zero 4020
.balign 8
r685: .zero 4
.balign 8
ans685: .zero 8
.balign 8
c685: .zero 4020
.text
.globl findRedundantDirectedConnection
# 使用静态答案缓冲区

# find685(edi = x) -> eax 根
find685:
L_find685__l:
mov eax, edi
movsxd rax, eax
lea rdx, [rip+par685]
mov eax, [rdx+rax*4]
cmp eax, edi
je L_find685__d
mov edi, eax
jmp L_find685__l
L_find685__d:
ret

# uni685(edi = a, esi = b) -> eax 1 成环 / 0 合并成功
uni685:
push rbx
push r12
sub rsp, 8
mov r12d, esi
call find685
mov ebx, eax
mov edi, r12d
call find685
cmp eax, ebx
je L_uni685__cyc
lea rdx, [rip+par685]
movsxd rcx, eax
mov [rdx+rcx*4], ebx
xor eax, eax
jmp L_uni685__ret
L_uni685__cyc:
mov eax, 1
L_uni685__ret:
add rsp, 8
pop r12
pop rbx
ret

# findRedundantDirectedConnection(rdi = edges, esi = n, rdx = colSize, rcx = returnSize) -> rax
findRedundantDirectedConnection:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi
mov r13d, esi
mov [rsp+8], rcx
# firstEdge[] = -1
lea rdi, [rip+c685]
mov ecx, 1005
mov eax, -1
rep stosd
xor ebx, ebx  # i
xor r14d, r14d  # c1
mov r15d, -1  # c2
L_findRedundantDirectedConnection__sc:
cmp ebx, r13d
jge L_findRedundantDirectedConnection__scd
mov rax, [r12+rbx*8]
movsxd rcx, ebx
mov eax, [rax+4]
movsxd rdx, eax
lea r8, [rip+c685]
mov edi, [r8+rdx*4]
cmp edi, -1
je L_findRedundantDirectedConnection__first
mov r14d, edi
mov r15d, ebx
jmp L_findRedundantDirectedConnection__next
L_findRedundantDirectedConnection__first:
mov [r8+rdx*4], ebx
L_findRedundantDirectedConnection__next:
inc ebx
jmp L_findRedundantDirectedConnection__sc
L_findRedundantDirectedConnection__scd:
# 初始化并查集
lea rdi, [rip+par685]
xor eax, eax
mov ecx, 1005
xor edx, edx
L_findRedundantDirectedConnection__init:
mov [rdi], edx
add rdi, 4
inc edx
dec ecx
jnz L_findRedundantDirectedConnection__init
cmp r15d, -1
je L_findRedundantDirectedConnection__purecycle
# 尝试跳过 c2
xor ebx, ebx
L_findRedundantDirectedConnection__ub:
cmp ebx, r13d
jge L_findRedundantDirectedConnection__noCyc
cmp ebx, r15d
je L_findRedundantDirectedConnection__ubn
mov rax, [r12+rbx*8]
mov edi, [rax]
mov esi, [rax+4]
call uni685
test eax, eax
jz L_findRedundantDirectedConnection__ubn
# 跳过 c2 仍成环 -> 答案为 c1
mov ebx, r14d
jmp L_findRedundantDirectedConnection__answer
L_findRedundantDirectedConnection__ubn:
inc ebx
jmp L_findRedundantDirectedConnection__ub
L_findRedundantDirectedConnection__noCyc:
mov ebx, r15d
jmp L_findRedundantDirectedConnection__answer
L_findRedundantDirectedConnection__purecycle:
xor ebx, ebx
L_findRedundantDirectedConnection__pc:
cmp ebx, r13d
jge L_findRedundantDirectedConnection__answer
mov rax, [r12+rbx*8]
mov edi, [rax]
mov esi, [rax+4]
call uni685
test eax, eax
jnz L_findRedundantDirectedConnection__answer
inc ebx
jmp L_findRedundantDirectedConnection__pc
L_findRedundantDirectedConnection__answer:
lea rdi, [rip+ans685]
mov rax, [r12+rbx*8]
mov ecx, [rax]
mov [rdi], ecx
mov ecx, [rax+4]
mov [rdi+4], ecx
mov rax, [rsp+8]
mov dword ptr [rax], 2
lea rax, [rip+ans685]
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
