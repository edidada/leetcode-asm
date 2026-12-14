.intel_syntax noprefix
# LeetCode 956. Tallest Billboard

.bss
.balign 8
dpA956: .zero 160020
.balign 8
dpB956: .zero 160020
.text
.globl tallestBillboard

# 下标偏移 20000，d 范围 [-20000, 20000]
# %define OFF956 20000
# %define MAXD956 40000

# tallestBillboard(rdi = rods, esi = n) -> eax
tallestBillboard:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov r12, rdi
mov r13d, esi
lea r14, [rip+dpA956]
lea r15, [rip+dpB956]
xor ecx, ecx
L_tallestBillboard__fa:
cmp ecx, 40005
jge L_tallestBillboard__fa2
mov dword ptr [r14+rcx*4], -1
inc ecx
jmp L_tallestBillboard__fa
L_tallestBillboard__fa2:
mov dword ptr [r14+20000*4], 0
xor edi, edi
L_tallestBillboard__rod:
cmp edi, r13d
jge L_tallestBillboard__done
mov esi, [r12+rdi*4]
xor ecx, ecx
L_tallestBillboard__fb:
cmp ecx, 40005
jge L_tallestBillboard__dstart
mov dword ptr [r15+rcx*4], -1
inc ecx
jmp L_tallestBillboard__fb
L_tallestBillboard__dstart:
xor ebx, ebx
L_tallestBillboard__d:
cmp ebx, 40000
jg L_tallestBillboard__nxtrod
mov eax, [r14+rbx*4]
cmp eax, -1
je L_tallestBillboard__dn
mov edx, [r15+rbx*4]
cmp eax, edx
jle L_tallestBillboard__tall
mov [r15+rbx*4], eax
L_tallestBillboard__tall:
mov ecx, ebx
add ecx, esi
cmp ecx, 40000
jg L_tallestBillboard__short
lea edx, [rax+rsi]
mov r8d, [r15+rcx*4]
cmp edx, r8d
jle L_tallestBillboard__short
mov [r15+rcx*4], edx
L_tallestBillboard__short:
mov ecx, ebx
sub ecx, esi
cmp ecx, 0
jl L_tallestBillboard__dn
mov r8d, [r15+rcx*4]
cmp eax, r8d
jle L_tallestBillboard__dn
mov [r15+rcx*4], eax
L_tallestBillboard__dn:
inc ebx
jmp L_tallestBillboard__d
L_tallestBillboard__nxtrod:
xchg r14, r15
inc edi
jmp L_tallestBillboard__rod
L_tallestBillboard__done:
mov eax, [r14+20000*4]
cmp eax, 0
jge L_tallestBillboard__ret
xor eax, eax
L_tallestBillboard__ret:
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

