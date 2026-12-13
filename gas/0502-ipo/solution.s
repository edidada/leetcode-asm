.intel_syntax noprefix
# LeetCode 502. IPO

.bss
.balign 8
k502: .zero 800040
.balign 8
h502: .zero 400020
.balign 8
gcap502: .zero 8
.text
.globl findMaximizedCapital
.extern qsort

# qsort 比较：按所需资本升序比较两个 project 下标
cmp502:
mov r8, [rip+gcap502]
mov eax, [rdi]
mov ecx, [rsi]
mov edx, [r8 + rax*4]
mov r9d, [r8 + rcx*4]
cmp edx, r9d
jl L_cmp502__lt
jg L_cmp502__gt
cmp eax, ecx
jl L_cmp502__lt
jg L_cmp502__gt
xor eax, eax
ret
L_cmp502__lt:
mov eax, -1
ret
L_cmp502__gt:
mov eax, 1
ret

# 大顶堆上浮：edi=位置，rsi=堆数组
up502:
mov ecx, edi
L_up502__ul:
test ecx, ecx
jz L_up502__ud
mov edx, ecx
dec edx
sar edx, 1
mov eax, [rsi + rcx*4]
mov r8d, [rsi + rdx*4]
cmp eax, r8d
jle L_up502__ud
mov [rsi + rcx*4], r8d
mov [rsi + rdx*4], eax
mov ecx, edx
jmp L_up502__ul
L_up502__ud:
ret

# 大顶堆下沉：edi=堆大小，rsi=堆数组
dn502:
xor ecx, ecx
L_dn502__dl:
lea edx, [rcx + rcx + 1]
cmp edx, edi
jge L_dn502__dd
lea r8d, [rdx + 1]
cmp r8d, edi
jge L_dn502__dn
mov eax, [rsi + r8*4]
cmp eax, [rsi + rdx*4]
jle L_dn502__dn
mov edx, r8d
L_dn502__dn:
mov eax, [rsi + rcx*4]
mov r8d, [rsi + rdx*4]
cmp eax, r8d
jge L_dn502__dd
mov [rsi + rcx*4], r8d
mov [rsi + rdx*4], eax
mov ecx, edx
jmp L_dn502__dl
L_dn502__dd:
ret

# int findMaximizedCapital(int k, int w, int *profits, int profitsSize, int *capital, int capitalSize)
findMaximizedCapital:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 56
mov [rsp], rdi  # k
mov [rsp+8], rdx  # profits
mov [rsp+16], ecx  # profitsSize
mov [rsp+32], r8  # capital
mov [rsp+40], rsi  # 当前资本 w
mov dword ptr [rsp+48], 0  # 等候堆大小
lea r12, [rip+k502]
xor ecx, ecx
L_findMaximizedCapital__mk:
cmp ecx, [rsp+16]
jge L_findMaximizedCapital__mkd
mov [r12 + rcx*8], rcx
inc ecx
jmp L_findMaximizedCapital__mk
L_findMaximizedCapital__mkd:
mov rax, [rsp+32]
mov [rip+gcap502], rax
lea rdi, [rip+k502]
movsxd rsi, dword ptr [rsp+16]
mov edx, 8
lea rcx, [rip+cmp502]
call qsort@PLT
mov ebx, [rsp]  # 剩余轮数
xor ebp, ebp  # 已扫过的项目数
lea r15, [rip+k502]  # 排序后的下标数组
mov r14, [rsp+32]  # 资本数组
lea r13, [rip+h502]  # 等候堆
L_findMaximizedCapital__outer:
test ebx, ebx
jz L_findMaximizedCapital__fin
L_findMaximizedCapital__pull:
cmp ebp, [rsp+16]
jge L_findMaximizedCapital__pulld
mov eax, [r15 + rbp*8]
movsxd rdx, eax
mov ecx, [r14 + rdx*4]
mov edx, [rsp+40]
cmp rcx, rdx
ja L_findMaximizedCapital__pulld
mov rax, [r15 + rbp*8]
movsxd rax, eax
mov rcx, [rsp+8]
mov edx, [rcx + rax*4]
mov ecx, [rsp+48]
mov [r13 + rcx*4], edx
mov edi, ecx
mov rsi, r13
call up502
inc dword ptr [rsp+48]
inc ebp
jmp L_findMaximizedCapital__pull
L_findMaximizedCapital__pulld:
mov ecx, [rsp+48]
test ecx, ecx
jz L_findMaximizedCapital__fin
mov edx, [r13]
movsxd rdx, edx
add [rsp+40], rdx
dec ecx
test ecx, ecx
jz L_findMaximizedCapital__popd
mov eax, [r13 + rcx*4]
mov [r13], eax
L_findMaximizedCapital__popd:
mov [rsp+48], ecx
mov edi, ecx
mov rsi, r13
call dn502
dec ebx
jmp L_findMaximizedCapital__outer
L_findMaximizedCapital__fin:
mov rax, [rsp+40]
add rsp, 56
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
