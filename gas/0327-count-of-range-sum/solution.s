.intel_syntax noprefix
.globl countRangeSum

.bss
.balign 8
pref327: .zero 800040
.balign 8
tmp327: .zero 800040

.data
lower327: .quad 0
upper327: .quad 0

.text
# esi=lo, edx=hi -> rax = count
cdq327:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
lea rax, [rip+pref327]
mov [rsp], rax
lea rax, [rip+tmp327]
mov [rsp+8], rax
mov rax, [rip+lower327]
mov [rsp+16], rax
mov rax, [rip+upper327]
mov [rsp+24], rax
mov ebx, esi
mov ebp, edx
mov eax, ebp
sub eax, ebx
cmp eax, 2
jl L_cdq327__zero
mov r12d, ebx
add r12d, ebp
shr r12d, 1
mov esi, ebx
mov edx, r12d
call cdq327
mov r13, rax
mov esi, r12d
mov edx, ebp
call cdq327
add r13, rax
mov r14d, r12d
mov r15d, r12d
mov ecx, ebx
L_cdq327__cl:
cmp ecx, r12d
jge L_cdq327__cld
mov rdx, [rsp]
mov rax, [rdx+rcx*8]
add rax, [rsp+16]
L_cdq327__a1:
cmp r14d, ebp
jge L_cdq327__a1d
mov rdi, [rdx+r14*8]
cmp rdi, rax
jge L_cdq327__a1d
inc r14d
jmp L_cdq327__a1
L_cdq327__a1d:
mov rax, [rdx+rcx*8]
add rax, [rsp+24]
L_cdq327__a2:
cmp r15d, ebp
jge L_cdq327__a2d
mov rdi, [rdx+r15*8]
cmp rdi, rax
jg L_cdq327__a2d
inc r15d
jmp L_cdq327__a2
L_cdq327__a2d:
mov eax, r15d
sub eax, r14d
cdqe
add r13, rax
inc ecx
jmp L_cdq327__cl
L_cdq327__cld:
mov r14d, ebx
mov r15d, r12d
xor ecx, ecx
L_cdq327__ml:
cmp r14d, r12d
jge L_cdq327__mrestb
cmp r15d, ebp
jge L_cdq327__mresta
mov rdx, [rsp]
mov rax, [rdx+r14*8]
mov rdi, [rdx+r15*8]
cmp rax, rdi
jle L_cdq327__takea
mov rsi, [rsp+8]
mov [rsi+rcx*8], rdi
inc r15d
jmp L_cdq327__mnext
L_cdq327__takea:
mov rsi, [rsp+8]
mov [rsi+rcx*8], rax
inc r14d
L_cdq327__mnext:
inc ecx
jmp L_cdq327__ml
L_cdq327__mresta:
cmp r14d, r12d
jge L_cdq327__md
mov rdx, [rsp]
mov rax, [rdx+r14*8]
mov rsi, [rsp+8]
mov [rsi+rcx*8], rax
inc r14d
inc ecx
jmp L_cdq327__mresta
L_cdq327__mrestb:
cmp r15d, ebp
jge L_cdq327__md
mov rdx, [rsp]
mov rax, [rdx+r15*8]
mov rsi, [rsp+8]
mov [rsi+rcx*8], rax
inc r15d
inc ecx
jmp L_cdq327__mrestb
L_cdq327__md:
xor ecx, ecx
mov rdx, [rsp]
mov rsi, [rsp+8]
L_cdq327__cb:
mov eax, ebp
sub eax, ebx
cmp ecx, eax
jge L_cdq327__cbd
mov rax, [rsi+rcx*8]
mov edi, ebx
add edi, ecx
mov [rdx+rdi*8], rax
inc ecx
jmp L_cdq327__cb
L_cdq327__cbd:
mov rax, r13
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret
L_cdq327__zero:
xor eax, eax
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

countRangeSum:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov r12, rdi
mov r13d, esi
movsxd rax, edx
mov [rip+lower327], rax
movsxd rax, ecx
mov [rip+upper327], rax
lea rdx, [rip+pref327]
mov qword ptr [rdx], 0
xor ecx, ecx
L_countRangeSum__l:
cmp ecx, r13d
jge L_countRangeSum__d
movsxd rax, dword ptr [r12+rcx*4]
add rax, [rdx+rcx*8]
mov [rdx+rcx*8+8], rax
inc ecx
jmp L_countRangeSum__l
L_countRangeSum__d:
xor esi, esi
lea edx, [r13+1]
call cdq327
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
