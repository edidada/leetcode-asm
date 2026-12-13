.intel_syntax noprefix
# LeetCode 954. Array of Doubled Pairs
# 计数法：正数按绝对值升序与 2x 配对，负数按绝对值升序与 2x 配对，0 的个数须为偶数

.bss
.balign 8
pos954: .zero 400020
.balign 8
neg954: .zero 400020
.balign 8
zero954: .zero 4
.text
.globl canReorderDoubled

# bool canReorderDoubled(int *arr, int arrSize)
canReorderDoubled:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov r12, rdi
mov r13d, esi
# 清零计数表
lea rdi, [rip+pos954]
xor eax, eax
mov ecx, 100005
rep stosd
lea rdi, [rip+neg954]
mov ecx, 100005
rep stosd
mov dword ptr [rip+zero954], 0
# 统计
xor ecx, ecx
L_canReorderDoubled__cnt:
cmp ecx, r13d
jge L_canReorderDoubled__pos
movsxd rax, dword ptr [r12 + rcx*4]
test rax, rax
jz L_canReorderDoubled__z
js L_canReorderDoubled__neg
lea rdx, [rip+pos954]
inc dword ptr [rdx + rax*4]
jmp L_canReorderDoubled__cnext
L_canReorderDoubled__neg:
neg rax
lea rdx, [rip+neg954]
inc dword ptr [rdx + rax*4]
jmp L_canReorderDoubled__cnext
L_canReorderDoubled__z:
inc dword ptr [rip+zero954]
L_canReorderDoubled__cnext:
inc ecx
jmp L_canReorderDoubled__cnt
L_canReorderDoubled__pos:
# 0 的个数必须为偶数
test dword ptr [rip+zero954], 1
jz L_canReorderDoubled__p2
xor eax, eax
jmp L_canReorderDoubled__out
L_canReorderDoubled__p2:
lea r14, [rip+pos954]
mov ebp, 1
L_canReorderDoubled__ploop:
cmp ebp, 100000
jg L_canReorderDoubled__n2
mov eax, [r14 + rbp*4]
test eax, eax
jz L_canReorderDoubled__pnext
lea edx, [rbp + rbp]
cmp edx, 100000
jg L_canReorderDoubled__false
cmp [r14 + rdx*4], eax
jl L_canReorderDoubled__false
sub [r14 + rdx*4], eax
L_canReorderDoubled__pnext:
inc ebp
jmp L_canReorderDoubled__ploop
L_canReorderDoubled__n2:
lea r14, [rip+neg954]
mov ebp, 1
L_canReorderDoubled__nloop:
cmp ebp, 100000
jg L_canReorderDoubled__true
mov eax, [r14 + rbp*4]
test eax, eax
jz L_canReorderDoubled__nnext
lea edx, [rbp + rbp]
cmp edx, 100000
jg L_canReorderDoubled__false
cmp [r14 + rdx*4], eax
jl L_canReorderDoubled__false
sub [r14 + rdx*4], eax
L_canReorderDoubled__nnext:
inc ebp
jmp L_canReorderDoubled__nloop
L_canReorderDoubled__true:
mov eax, 1
jmp L_canReorderDoubled__out
L_canReorderDoubled__false:
xor eax, eax
L_canReorderDoubled__out:
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

