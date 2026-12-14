.intel_syntax noprefix
# LeetCode 629. K Inverse Pairs Array

.bss
.balign 8
p629: .zero 8040
.balign 8
c629: .zero 8040
.text
.globl kInversePairs

# kInversePairs(edi = n, esi = k) -> eax
kInversePairs:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov ebx, edi
mov ebp, esi
test ebp, ebp
jz L_kInversePairs__one
test ebx, ebx
jz L_kInversePairs__zero
lea rdi, [rip+p629]
xor eax, eax
mov ecx, 1005
rep stosq
mov qword ptr [rip+p629], 1
mov r12d, 1
L_kInversePairs__i:
cmp r12d, ebx
jg L_kInversePairs__done
mov qword ptr [rip+c629], 1
mov r13d, 1
L_kInversePairs__j:
cmp r13d, ebp
jg L_kInversePairs__jend
lea rsi, [rip+p629]
lea rdx, [rip+c629]
movsxd rcx, r13d
mov rax, [rdx+rcx*8-8]
add rax, [rsi+rcx*8]
mov r14d, r13d
sub r14d, r12d
jl L_kInversePairs__mod
movsxd r14, r14d
sub rax, [rsi+r14*8]
L_kInversePairs__mod:
mov r15, 1000000007
cmp rax, 0
jge L_kInversePairs__pos
add rax, r15
L_kInversePairs__pos:
cmp rax, r15
jl L_kInversePairs__store
sub rax, r15
L_kInversePairs__store:
mov [rdx+rcx*8], rax
inc r13d
jmp L_kInversePairs__j
L_kInversePairs__jend:
lea rsi, [rip+c629]
lea rdi, [rip+p629]
mov ecx, ebp
inc ecx
L_kInversePairs__cp:
test ecx, ecx
jz L_kInversePairs__cpd
mov rax, [rsi]
mov [rdi], rax
add rsi, 8
add rdi, 8
dec ecx
jmp L_kInversePairs__cp
L_kInversePairs__cpd:
inc r12d
jmp L_kInversePairs__i
L_kInversePairs__done:
lea rdx, [rip+p629]
movsxd rcx, ebp
mov rax, [rdx+rcx*8]
jmp L_kInversePairs__ret
L_kInversePairs__one:
mov eax, 1
jmp L_kInversePairs__ret
L_kInversePairs__zero:
xor eax, eax
L_kInversePairs__ret:
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
