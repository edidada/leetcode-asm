.intel_syntax noprefix
# LeetCode 842. Split Array Into Fibonacci Sequence

.bss
.balign 8
gS842: .zero 8
.balign 8
gLen842: .zero 4
.balign 8
gK842: .zero 4
.balign 8
gOut842: .zero 240
.text
.globl splitIntoFibonacci
.extern strlen

# dfs842(edi = pos, esi = a, edx = b) -> eax 1 成功 / 0 失败
dfs842:
sub rsp, 56
mov [rsp+0], edi
mov [rsp+4], esi
mov [rsp+8], edx
cmp edi, [rip+gLen842]
jge L_dfs842__succ
# sum = a + b，须 <= INT_MAX
movsxd rax, esi
movsxd rcx, edx
add rax, rcx
cmp rax, 2147483647
jg L_dfs842__fail
mov [rsp+12], eax
# 拆十进制数位到 [rsp+24]（低位在前）
xor ecx, ecx
lea r9, [rsp+24]
mov eax, [rsp+12]
L_dfs842__dig:
xor edx, edx
mov r10d, 10
div r10d
mov [r9+rcx], dl
inc ecx
test eax, eax
jnz L_dfs842__dig
mov [rsp+16], ecx
# 逐位与 S 比对
mov esi, [rsp+0]
xor ecx, ecx
L_dfs842__cmpl:
cmp ecx, [rsp+16]
jge L_dfs842__match
mov eax, esi
add eax, ecx
cmp eax, [rip+gLen842]
jge L_dfs842__fail
mov rdx, [rip+gS842]
movsxd r11, eax
movzx edx, byte ptr [rdx+r11]
sub edx, 48
mov r10d, [rsp+16]
sub r10d, ecx
dec r10d
lea r9, [rsp+24]
movsxd r10, r10d
movzx r11d, byte ptr [r9+r10]
cmp edx, r11d
jne L_dfs842__fail
inc ecx
jmp L_dfs842__cmpl
L_dfs842__match:
lea r9, [rip+gOut842]
movsxd r10, dword ptr [rip+gK842]
mov ecx, [rsp+12]
mov [r9+r10*4], ecx
inc dword ptr [rip+gK842]
mov edi, [rsp+0]
add edi, [rsp+16]
cmp edi, [rip+gLen842]
jge L_dfs842__succ
mov esi, [rsp+8]
mov edx, [rsp+12]
call dfs842
test eax, eax
jnz L_dfs842__succ
dec dword ptr [rip+gK842]
L_dfs842__fail:
xor eax, eax
add rsp, 56
ret
L_dfs842__succ:
mov eax, 1
add rsp, 56
ret

# pv842(edi = start, esi = end) -> eax 数值，-1 表示非法（前导零/溢出）
pv842:
mov rax, [rip+gS842]
mov ecx, esi
sub ecx, edi
test ecx, ecx
jle L_pv842__err
movsxd rdx, edi
movzx r8d, byte ptr [rax+rdx]
cmp ecx, 1
je L_pv842__go
cmp r8d, '0'
je L_pv842__err
L_pv842__go:
xor r10d, r10d
L_pv842__l:
cmp edi, esi
jge L_pv842__done
movsxd rdx, edi
movzx r8d, byte ptr [rax+rdx]
sub r8d, '0'
mov r9d, r10d
imul r9d, r9d, 10
add r9d, r8d
cmp r9d, 0
jl L_pv842__err
mov r10d, r9d
inc edi
jmp L_pv842__l
L_pv842__done:
mov eax, r10d
ret
L_pv842__err:
mov eax, -1
ret

# splitIntoFibonacci(rdi = S, rsi = returnSize) -> rax
splitIntoFibonacci:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov r12, rdi
mov r13, rsi
mov [rip+gS842], rdi
call strlen@PLT
mov [rip+gLen842], eax
mov ebx, 1
L_splitIntoFibonacci__li:
mov eax, [rip+gLen842]
dec eax
cmp ebx, eax
jge L_splitIntoFibonacci__fail
mov edi, 0
mov esi, ebx
call pv842
cmp eax, -1
je L_splitIntoFibonacci__lnext
mov ebp, eax
mov r14d, ebx
inc r14d
L_splitIntoFibonacci__lj:
mov eax, [rip+gLen842]
cmp r14d, eax
jge L_splitIntoFibonacci__lnext
mov edi, ebx
mov esi, r14d
call pv842
cmp eax, -1
je L_splitIntoFibonacci__ljnext
mov r15d, eax
lea rdx, [rip+gOut842]
mov [rdx], ebp
mov [rdx+4], r15d
mov dword ptr [rip+gK842], 2
mov edi, r14d
mov esi, ebp
mov edx, r15d
call dfs842
test eax, eax
jnz L_splitIntoFibonacci__found
L_splitIntoFibonacci__ljnext:
inc r14d
jmp L_splitIntoFibonacci__lj
L_splitIntoFibonacci__lnext:
inc ebx
jmp L_splitIntoFibonacci__li
L_splitIntoFibonacci__found:
mov eax, [rip+gK842]
mov [r13], eax
lea rax, [rip+gOut842]
jmp L_splitIntoFibonacci__ret
L_splitIntoFibonacci__fail:
mov dword ptr [r13], 0
xor eax, eax
L_splitIntoFibonacci__ret:
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

