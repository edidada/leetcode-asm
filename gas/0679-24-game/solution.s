.intel_syntax noprefix
# LeetCode 679. 24 Game

.section .rodata
c24_679: .quad 0x4038000000000000
ceps679: .quad 0x3EB0C6F7A0B5ED8D
.text
.globl judgePoint24

# dfs679(rdi = double 数组, esi = n) -> eax 0/1
dfs679:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 56
mov rbp, rdi
mov ebx, esi
cmp ebx, 1
jne L_dfs679__multi
movsd xmm0, [rbp]
subsd xmm0, [rip+c24_679]
movq rax, xmm0
btr rax, 63
movq xmm0, rax
ucomisd xmm0, [rip+ceps679]
jb L_dfs679__t
xor eax, eax
jmp L_dfs679__ret
L_dfs679__t:
mov eax, 1
jmp L_dfs679__ret
L_dfs679__multi:
xor r12d, r12d
L_dfs679__i:
cmp r12d, ebx
jge L_dfs679__f
mov r13d, r12d
inc r13d
L_dfs679__j:
cmp r13d, ebx
jge L_dfs679__inext
xor r14d, r14d
xor r15d, r15d
L_dfs679__cp:
cmp r14d, ebx
jge L_dfs679__cpd
cmp r14d, r12d
je L_dfs679__skip
cmp r14d, r13d
je L_dfs679__skip
movsxd rax, r14d
movsd xmm0, [rbp+rax*8]
movsxd rcx, r15d
movsd [rsp+rcx*8], xmm0
inc r15d
L_dfs679__skip:
inc r14d
jmp L_dfs679__cp
L_dfs679__cpd:
# a + b
movsd xmm0, [rbp+r12*8]
addsd xmm0, [rbp+r13*8]
lea rdi, [rsp]
mov esi, ebx
call store679
test eax, eax
jnz L_dfs679__t
# a - b
movsd xmm0, [rbp+r12*8]
subsd xmm0, [rbp+r13*8]
lea rdi, [rsp]
mov esi, ebx
call store679
test eax, eax
jnz L_dfs679__t
# b - a
movsd xmm0, [rbp+r13*8]
subsd xmm0, [rbp+r12*8]
lea rdi, [rsp]
mov esi, ebx
call store679
test eax, eax
jnz L_dfs679__t
# a * b
movsd xmm0, [rbp+r12*8]
mulsd xmm0, [rbp+r13*8]
lea rdi, [rsp]
mov esi, ebx
call store679
test eax, eax
jnz L_dfs679__t
# a / b
movsd xmm3, [rbp+r13*8]
xorpd xmm1, xmm1
ucomisd xmm3, xmm1
je L_dfs679__noab
movsd xmm0, [rbp+r12*8]
divsd xmm0, xmm3
lea rdi, [rsp]
mov esi, ebx
call store679
test eax, eax
jnz L_dfs679__t
L_dfs679__noab:
# b / a
movsd xmm2, [rbp+r12*8]
xorpd xmm1, xmm1
ucomisd xmm2, xmm1
je L_dfs679__next
movsd xmm0, [rbp+r13*8]
divsd xmm0, xmm2
lea rdi, [rsp]
mov esi, ebx
call store679
test eax, eax
jnz L_dfs679__t
L_dfs679__next:
inc r13d
jmp L_dfs679__j
L_dfs679__inext:
inc r12d
jmp L_dfs679__i
L_dfs679__f:
xor eax, eax
L_dfs679__ret:
add rsp, 56
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# store679(rdi = 目标数组, esi = n, xmm0 = 结果) -> eax = dfs 结果
store679:
push rbx
sub rsp, 8
mov eax, esi
sub eax, 2
movsxd rbx, eax
movsd [rdi+rbx*8], xmm0
mov eax, esi
dec eax
mov esi, eax
call dfs679
add rsp, 8
pop rbx
ret

judgePoint24:
push rbx
sub rsp, 48
movsxd rcx, esi
xor eax, eax
L_judgePoint24__cv:
cmp eax, ecx
jge L_judgePoint24__go
movsxd rdx, eax
mov r8d, [rdi+rdx*4]
cvtsi2sd xmm0, r8d
movsd [rsp+rdx*8], xmm0
inc eax
jmp L_judgePoint24__cv
L_judgePoint24__go:
mov rdi, rsp
mov esi, ecx
call dfs679
add rsp, 48
pop rbx
ret

.section .note.GNU-stack,"",@progbits
