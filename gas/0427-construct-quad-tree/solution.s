.intel_syntax noprefix
# LeetCode 427. Construct Quad Tree

.bss
.balign 8
grid427: .zero 8
.text
.globl construct
.extern malloc

# at427(edi = row, esi = col) -> eax = grid[row][col]
at427:
movsxd rax, edi
mov rdx, [rip+grid427]
mov rdx, [rdx + rax*8]
movsxd rax, esi
mov eax, [rdx + rax*4]
ret

# build427(edi = r0, esi = c0, edx = size) -> rax = 子树
build427:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov ebx, edi
mov ebp, esi
mov r12d, edx
mov edi, ebx
mov esi, ebp
call at427
mov r13d, eax
xor r14d, r14d
L_build427__ci:
cmp r14d, r12d
jge L_build427__leaf
xor r15d, r15d
L_build427__cj:
cmp r15d, r12d
jge L_build427__cin
mov edi, ebx
add edi, r14d
mov esi, ebp
add esi, r15d
call at427
cmp eax, r13d
jne L_build427__inner
inc r15d
jmp L_build427__cj
L_build427__cin:
inc r14d
jmp L_build427__ci
L_build427__inner:
mov edi, 48
call malloc@PLT
mov [rsp], rax
mov dword ptr [rax], 1
mov dword ptr [rax+4], 0
mov edi, ebx
mov esi, ebp
mov edx, r12d
shr edx, 1
call build427
mov rcx, [rsp]
mov [rcx+8], rax
mov edi, ebx
mov esi, ebp
add esi, r12d
shr esi, 1
mov edx, r12d
shr edx, 1
call build427
mov rcx, [rsp]
mov [rcx+16], rax
mov edi, ebx
add edi, r12d
shr edi, 1
mov esi, ebp
mov edx, r12d
shr edx, 1
call build427
mov rcx, [rsp]
mov [rcx+24], rax
mov edi, ebx
add edi, r12d
shr edi, 1
mov esi, ebp
add esi, r12d
shr esi, 1
mov edx, r12d
shr edx, 1
call build427
mov rcx, [rsp]
mov [rcx+32], rax
mov rax, [rsp]
jmp L_build427__ret
L_build427__leaf:
mov edi, 48
call malloc@PLT
mov dword ptr [rax], r13d
mov dword ptr [rax+4], 1
mov qword ptr [rax+8], 0
mov qword ptr [rax+16], 0
mov qword ptr [rax+24], 0
mov qword ptr [rax+32], 0
mov qword ptr [rax+40], 0
L_build427__ret:
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

construct:
push rbx
mov [rip+grid427], rdi
mov edx, esi
xor edi, edi
xor esi, esi
call build427
pop rbx
ret

.section .note.GNU-stack,"",@progbits
