.intel_syntax noprefix
# LeetCode 639. Decode Ways II

.bss
.balign 8
dp639: .zero 1040
.text
.globl numDecodings
.extern strlen

# f639(edi = 单字符) -> eax = 该位单独成字母的方案数
f639:
cmp edi, '*'
je L_f639__star
cmp edi, '1'
jl L_f639__zero
cmp edi, '9'
jg L_f639__zero
mov eax, 1
ret
L_f639__star:
mov eax, 9
ret
L_f639__zero:
xor eax, eax
ret

# g639(edi = 前一位, esi = 后一位) -> eax = 两位合成一个字母的方案数
g639:
xor eax, eax
cmp edi, '1'
je L_g639__one
cmp edi, '2'
je L_g639__two
cmp edi, '*'
je L_g639__star
ret
L_g639__one:
cmp esi, '*'
je L_g639__nine
mov eax, 1
ret
L_g639__two:
cmp esi, '*'
je L_g639__six
mov eax, 1
cmp esi, '6'
jle L_g639__ok2
xor eax, eax
L_g639__ok2:
ret
L_g639__six:
mov eax, 6
ret
L_g639__nine:
mov eax, 9
ret
L_g639__star:
cmp esi, '*'
je L_g639__fifteen
cmp esi, '6'
jle L_g639__both
mov eax, 1
ret
L_g639__both:
mov eax, 2
ret
L_g639__fifteen:
mov eax, 15
ret

# numDecodings(rdi = s) -> eax
numDecodings:
push rbx
push rbp
push r12
push r13
push r14
sub rsp, 32
mov rbx, rdi
call strlen@PLT
mov r12d, eax
test r12d, r12d
jz L_numDecodings__zero
mov r13, 1000000007
mov qword ptr [rip+dp639], 1
movsx edi, byte ptr [rbx]
call f639
movsxd rcx, eax
mov [rip+dp639+8], rcx
mov r14d, 2
L_numDecodings__i:
cmp r14d, r12d
jg L_numDecodings__done
mov eax, r14d
dec eax
cdqe
movsx edi, byte ptr [rbx+rax]
mov [rsp], rdi
call f639
movsxd rcx, eax
movsxd rdx, r14d
dec rdx
lea r8, [rip+dp639]
mov rax, [r8+rdx*8]
imul rax, rcx
mov [rsp+8], rax
mov eax, r14d
sub eax, 2
cdqe
movsx edi, byte ptr [rbx+rax]
mov esi, [rsp]
call g639
movsxd rcx, eax
movsxd rdx, r14d
sub rdx, 2
lea r8, [rip+dp639]
mov rax, [r8+rdx*8]
imul rax, rcx
add rax, [rsp+8]
xor edx, edx
div r13
lea r8, [rip+dp639]
movsxd rcx, r14d
mov [r8+rcx*8], rdx
inc r14d
jmp L_numDecodings__i
L_numDecodings__done:
lea r8, [rip+dp639]
movsxd rcx, r12d
mov rax, [r8+rcx*8]
jmp L_numDecodings__ret
L_numDecodings__zero:
xor eax, eax
L_numDecodings__ret:
add rsp, 32
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
