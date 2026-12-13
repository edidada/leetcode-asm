.intel_syntax noprefix
# LeetCode 655. Print Binary Tree

.bss
.balign 8
p655_res: .zero 8
.balign 8
p655_col: .zero 8
.balign 8
m655: .zero 4
.balign 8
n655: .zero 4
.balign 8
rsz655: .zero 8
.balign 8
rcol655: .zero 8
.text
.globl printTree
.extern malloc

# h655(rdi = 节点) -> eax 高度
h655:
test rdi, rdi
jnz L_h655__n
xor eax, eax
ret
L_h655__n:
push rbx
push r12
sub rsp, 8
mov rbx, rdi
mov rdi, [rbx+8]
call h655
mov r12d, eax
mov rdi, [rbx+16]
call h655
cmp eax, r12d
jge L_h655__m
mov eax, r12d
L_h655__m:
inc eax
add rsp, 8
pop r12
pop rbx
ret

# itoa655(edi = 值, rsi = 缓冲区)
itoa655:
mov r8, rsi
mov eax, edi
test eax, eax
jns L_itoa655__pos
mov byte ptr [r8], '-'
inc r8
neg eax
L_itoa655__pos:
xor r9d, r9d
mov ecx, 10
L_itoa655__dl:
xor edx, edx
div ecx
add edx, '0'
mov [r8+r9], dl
inc r9d
test eax, eax
jnz L_itoa655__dl
xor ecx, ecx
mov edx, r9d
dec edx
L_itoa655__rv:
cmp ecx, edx
jge L_itoa655__rvd
mov al, [r8+rcx]
mov r10b, [r8+rdx]
mov [r8+rcx], r10b
mov [r8+rdx], al
inc ecx
dec edx
jmp L_itoa655__rv
L_itoa655__rvd:
mov byte ptr [r8+r9], 0
ret

# fill655(rdi = 节点, esi = 行, edx = lo, ecx = hi)
fill655:
test rdi, rdi
jz L_fill655__null
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov rbx, rdi
mov ebp, esi
mov r12d, edx
mov r13d, ecx
mov eax, r12d
add eax, r13d
sar eax, 1
mov r14d, eax
mov rdx, [rip+p655_res]
mov rdx, [rdx+rbp*8]
mov r15, [rdx+r14*8]
mov edi, [rbx]
mov rsi, r15
call itoa655
mov rdi, [rbx+8]
mov esi, ebp
inc esi
mov edx, r12d
mov ecx, r14d
dec ecx
call fill655
mov rdi, [rbx+16]
mov esi, ebp
inc esi
mov edx, r14d
inc edx
mov ecx, r13d
call fill655
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
L_fill655__null:
ret

# printTree(rdi = root, rsi = returnSize, rdx = returnColumnSizes)
printTree:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov r12, rdi
mov [rip+rsz655], rsi
mov [rip+rcol655], rdx
mov rdi, r12
call h655
mov [rip+m655], eax
mov ecx, eax
mov eax, 1
shl eax, cl
dec eax
mov [rip+n655], eax
mov edi, [rip+m655]
shl rdi, 3
call malloc@PLT
mov [rip+p655_res], rax
mov edi, [rip+m655]
shl rdi, 2
call malloc@PLT
mov [rip+p655_col], rax
xor r13d, r13d
L_printTree__row:
cmp r13d, [rip+m655]
jge L_printTree__rowd
mov edi, [rip+n655]
shl rdi, 3
call malloc@PLT
mov rdx, [rip+p655_res]
mov [rdx+r13*8], rax
mov r14, rax
mov rdx, [rip+p655_col]
mov eax, [rip+n655]
mov [rdx+r13*4], eax
xor r15d, r15d
L_printTree__cell:
cmp r15d, [rip+n655]
jge L_printTree__celld
mov edi, 12
call malloc@PLT
mov byte ptr [rax], 0
mov [r14+r15*8], rax
inc r15d
jmp L_printTree__cell
L_printTree__celld:
inc r13d
jmp L_printTree__row
L_printTree__rowd:
mov rdi, r12
xor esi, esi
xor edx, edx
mov ecx, [rip+n655]
dec ecx
call fill655
mov rdx, [rip+rsz655]
mov eax, [rip+m655]
mov [rdx], eax
mov rdx, [rip+rcol655]
mov rax, [rip+p655_col]
mov [rdx], rax
mov rax, [rip+p655_res]
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
