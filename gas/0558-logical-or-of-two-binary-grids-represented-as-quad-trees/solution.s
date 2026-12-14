.intel_syntax noprefix
# LeetCode 558. Logical OR of Two Binary Grids Represented as Quad-Trees

.text
.globl quadTreeOr
.extern malloc

# quadTreeOr(rdi = q1, rsi = q2) -> rax = 结果树
quadTreeOr:
push rbx
push r12
sub rsp, 8
mov rbx, rdi
mov r12, rsi
cmp dword ptr [rbx+4], 1
jne L_quadTreeOr__intern1
cmp dword ptr [rbx], 1
je L_quadTreeOr__retq1
mov rax, r12
jmp L_quadTreeOr__ret
L_quadTreeOr__intern1:
cmp dword ptr [r12+4], 1
jne L_quadTreeOr__both
cmp dword ptr [r12], 1
je L_quadTreeOr__retq2
mov rax, rbx
jmp L_quadTreeOr__ret
L_quadTreeOr__both:
mov edi, 48
call malloc@PLT
mov [rsp], rax
mov dword ptr [rax], 1
mov dword ptr [rax+4], 0
mov qword ptr [rax+40], 0
mov rdi, [rbx+8]
mov rsi, [r12+8]
call quadTreeOr
mov rcx, [rsp]
mov [rcx+8], rax
mov rdi, [rbx+16]
mov rsi, [r12+16]
call quadTreeOr
mov rcx, [rsp]
mov [rcx+16], rax
mov rdi, [rbx+24]
mov rsi, [r12+24]
call quadTreeOr
mov rcx, [rsp]
mov [rcx+24], rax
mov rdi, [rbx+32]
mov rsi, [r12+32]
call quadTreeOr
mov rcx, [rsp]
mov [rcx+32], rax
mov rax, [rsp]
jmp L_quadTreeOr__ret
L_quadTreeOr__retq1:
mov rax, rbx
jmp L_quadTreeOr__ret
L_quadTreeOr__retq2:
mov rax, r12
L_quadTreeOr__ret:
add rsp, 8
pop r12
pop rbx
ret

.section .note.GNU-stack,"",@progbits
