.intel_syntax noprefix
.globl maxSumSubmatrix

.bss
.balign 8
cs363: .zero 420
.balign 8
p363: .zero 440
.balign 8
s363: .zero 440

.text
# matrix=rdi, m=esi, colSize=rdx, k=ecx -> int
maxSumSubmatrix:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi
mov r13d, esi
mov r15d, ecx
mov eax, [rdx]
mov [rsp+8], eax
mov dword ptr [rsp], 0x80000000
xor ebx, ebx
L_maxSumSubmatrix__top:
cmp ebx, r13d
jge L_maxSumSubmatrix__topd
xor ecx, ecx
L_maxSumSubmatrix__cc:
mov eax, [rsp+8]
cmp ecx, eax
jge L_maxSumSubmatrix__ccd
lea rdx, [rip+cs363]
mov dword ptr [rdx+rcx*4], 0
inc ecx
jmp L_maxSumSubmatrix__cc
L_maxSumSubmatrix__ccd:
mov ebp, ebx
L_maxSumSubmatrix__bot:
cmp ebp, r13d
jge L_maxSumSubmatrix__botd
mov rax, [r12+rbp*8]
lea rdx, [rip+cs363]
xor ecx, ecx
L_maxSumSubmatrix__ad:
mov r8d, [rsp+8]
cmp ecx, r8d
jge L_maxSumSubmatrix__add
mov r9d, [rax+rcx*4]
add [rdx+rcx*4], r9d
inc ecx
jmp L_maxSumSubmatrix__ad
L_maxSumSubmatrix__add:
lea rsi, [rip+p363]
mov dword ptr [rsi], 0
xor ecx, ecx
xor r8d, r8d
L_maxSumSubmatrix__pf:
mov r9d, [rsp+8]
cmp ecx, r9d
jge L_maxSumSubmatrix__pfd
mov r10d, [rdx+rcx*4]
add r8d, r10d
mov [rsi+rcx*4+4], r8d
inc ecx
jmp L_maxSumSubmatrix__pf
L_maxSumSubmatrix__pfd:
lea rdi, [rip+s363]
mov dword ptr [rdi], 0
mov dword ptr [rsp+24], 1
mov dword ptr [rsp+32], 1
L_maxSumSubmatrix__jl:
mov r9d, [rsp+8]
mov ecx, [rsp+32]
cmp ecx, r9d
jg L_maxSumSubmatrix__jld
mov eax, [rsi+rcx*4]
mov [rsp+16], eax
sub eax, r15d
mov [rsp+20], eax
xor edx, edx
mov r10d, [rsp+24]
L_maxSumSubmatrix__bs:
cmp edx, r10d
jge L_maxSumSubmatrix__bsd
mov r11d, edx
add r11d, r10d
sar r11d, 1
mov eax, [rdi+r11*4]
cmp eax, [rsp+20]
jl L_maxSumSubmatrix__blo
mov r10d, r11d
jmp L_maxSumSubmatrix__bs
L_maxSumSubmatrix__blo:
mov edx, r11d
inc edx
jmp L_maxSumSubmatrix__bs
L_maxSumSubmatrix__bsd:
cmp edx, [rsp+24]
jge L_maxSumSubmatrix__noch
mov eax, [rdi+rdx*4]
mov r8d, [rsp+16]
sub r8d, eax
cmp r8d, [rsp]
jle L_maxSumSubmatrix__noch
mov [rsp], r8d
L_maxSumSubmatrix__noch:
mov r10d, [rsp+24]
L_maxSumSubmatrix__ins:
test r10d, r10d
jle L_maxSumSubmatrix__insd
mov eax, [rdi+r10*4-4]
cmp eax, [rsp+16]
jle L_maxSumSubmatrix__insd
mov [rdi+r10*4], eax
dec r10d
jmp L_maxSumSubmatrix__ins
L_maxSumSubmatrix__insd:
mov eax, [rsp+16]
mov [rdi+r10*4], eax
inc r10d
mov [rsp+24], r10d
mov eax, [rsp+32]
inc eax
mov [rsp+32], eax
jmp L_maxSumSubmatrix__jl
L_maxSumSubmatrix__jld:
inc ebp
jmp L_maxSumSubmatrix__bot
L_maxSumSubmatrix__botd:
inc ebx
jmp L_maxSumSubmatrix__top
L_maxSumSubmatrix__topd:
mov eax, [rsp]
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
