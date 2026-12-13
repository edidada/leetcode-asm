.intel_syntax noprefix
# LeetCode 952. Largest Component Size by Common Factor

.bss
.balign 8
spf952: .zero 400004  # 最小质因子表（0 表示未建）
.balign 8
rep952: .zero 400004  # 每个质因子首次出现的下标
.balign 8
par952: .zero 80004  # 并查集父指针
.balign 8
sz952: .zero 80004  # 并查集大小
.text
.globl largestComponentSize

# int largestComponentSize(int *nums, int numsSize)
largestComponentSize:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi  # nums
mov r13d, esi  # n
lea r14, [rip+spf952]
cmp dword ptr [r14+8], 0  # spf[2] 已建则跳过筛
jne L_largestComponentSize__nosieve
mov ebx, 2
L_largestComponentSize__si:
cmp ebx, 100000
ja L_largestComponentSize__sd
mov eax, [r14+rbx*4]
test eax, eax
jnz L_largestComponentSize__snext
mov [r14+rbx*4], ebx
mov eax, ebx
imul eax, ebx
cmp eax, 100000
ja L_largestComponentSize__snext
mov r15d, eax
L_largestComponentSize__sm:
cmp r15d, 100000
ja L_largestComponentSize__snext
cmp dword ptr [r14+r15*4], 0
jne L_largestComponentSize__smc
mov [r14+r15*4], ebx
L_largestComponentSize__smc:
add r15d, ebx
jmp L_largestComponentSize__sm
L_largestComponentSize__snext:
inc ebx
jmp L_largestComponentSize__si
L_largestComponentSize__sd:
L_largestComponentSize__nosieve:
lea r15, [rip+rep952]
xor ecx, ecx
L_largestComponentSize__r1:
cmp ecx, 100001
jge L_largestComponentSize__rd
mov dword ptr [r15+rcx*4], -1
inc ecx
jmp L_largestComponentSize__r1
L_largestComponentSize__rd:
lea rbx, [rip+par952]
lea rbp, [rip+sz952]
xor ecx, ecx
L_largestComponentSize__p1:
cmp ecx, r13d
jge L_largestComponentSize__pd
mov [rbx+rcx*4], ecx
mov dword ptr [rbp+rcx*4], 1
inc ecx
jmp L_largestComponentSize__p1
L_largestComponentSize__pd:
mov [rsp], r15  # rep base
mov [rsp+8], r14  # spf base
xor r15d, r15d
L_largestComponentSize__ml:
cmp r15d, r13d
jge L_largestComponentSize__md
mov eax, [r12 + r15*4]
mov [rsp+16], eax  # v
L_largestComponentSize__w:
mov eax, [rsp+16]
cmp eax, 1
jbe L_largestComponentSize__mn
mov rcx, [rsp+8]
mov ecx, [rcx + rax*4]  # p = spf[v]
L_largestComponentSize__dv:
mov eax, [rsp+16]
xor edx, edx
div ecx
test edx, edx
jnz L_largestComponentSize__dvd
mov [rsp+16], eax
jmp L_largestComponentSize__dv
L_largestComponentSize__dvd:
mov rdi, [rsp]
mov edx, [rdi + rcx*4]  # 该质因子首次出现的下标
cmp edx, -1
jne L_largestComponentSize__u
mov [rdi + rcx*4], r15d
jmp L_largestComponentSize__w
L_largestComponentSize__u:
mov edi, r15d
mov esi, edx
call union952
jmp L_largestComponentSize__w
L_largestComponentSize__mn:
inc r15d
jmp L_largestComponentSize__ml
L_largestComponentSize__md:
mov dword ptr [rsp+24], 0  # best
xor r15d, r15d
L_largestComponentSize__f:
cmp r15d, r13d
jge L_largestComponentSize__fdone
mov edi, r15d
call find952
lea rdx, [rip+sz952]
mov eax, [rdx+rax*4]
cmp eax, [rsp+24]
jle L_largestComponentSize__fn
mov [rsp+24], eax
L_largestComponentSize__fn:
inc r15d
jmp L_largestComponentSize__f
L_largestComponentSize__fdone:
mov eax, [rsp+24]
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# find952(x) -> 根下标
find952:
lea rcx, [rip+par952]
L_find952__fl:
mov edx, [rcx+rax*4]
cmp edx, eax
je L_find952__fd
mov r8d, [rcx+rdx*4]  # 路径折半
mov [rcx+rax*4], r8d
mov eax, r8d
jmp L_find952__fl
L_find952__fd:
ret

# union952(a, b)：按大小合并
union952:
push rbx
push rbp
sub rsp, 8
mov ebx, edi
mov ebp, esi
mov eax, ebx
call find952
mov ebx, eax
mov eax, ebp
call find952
cmp ebx, eax
je L_union952__ud
lea rcx, [rip+sz952]
lea rdx, [rip+par952]
mov r8d, [rcx+rax*4]
mov r9d, [rcx+rbx*4]
cmp r9d, r8d
jge L_union952__ua
mov [rdx+rbx*4], eax
add [rcx+rax*4], r9d
jmp L_union952__ud
L_union952__ua:
mov [rdx+rax*4], ebx
add [rcx+rbx*4], r8d
L_union952__ud:
add rsp, 8
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
