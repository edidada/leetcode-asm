.intel_syntax noprefix
# LeetCode 690. Employee Importance

.bss
.balign 8
em690: .zero 8
.balign 8
esz690: .zero 4
.text
.globl getImportance

# dfs690(edi = 员工下标) -> eax = 重要度之和
dfs690:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov r14d, edi
mov rax, [rip+em690]
mov rax, [rax+r14*8]
mov rbp, rax
mov r12d, [rbp+4]
xor r15d, r15d
L_dfs690__loop:
cmp r15d, [rbp+16]
jge L_dfs690__done
mov rdx, [rbp+8]
mov edi, [rdx+r15*4]
mov rax, [rip+em690]
mov ecx, [rip+esz690]
xor ebx, ebx
L_dfs690__find:
cmp ebx, ecx
jge L_dfs690__next
mov rsi, [rax+rbx*8]
cmp dword ptr [rsi], edi
je L_dfs690__found
inc ebx
jmp L_dfs690__find
L_dfs690__found:
mov edi, ebx
call dfs690
add r12d, eax
L_dfs690__next:
inc r15d
jmp L_dfs690__loop
L_dfs690__done:
mov eax, r12d
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# getImportance(rdi = employees, esi = employeesSize, edx = id)
getImportance:
push rbx
push r12
sub rsp, 8
mov [rip+em690], rdi
mov [rip+esz690], esi
xor ebx, ebx
L_getImportance__f:
cmp ebx, esi
jge L_getImportance__nf
mov rax, [rdi+rbx*8]
cmp dword ptr [rax], edx
je L_getImportance__h
inc ebx
jmp L_getImportance__f
L_getImportance__h:
mov edi, ebx
call dfs690
jmp L_getImportance__out
L_getImportance__nf:
xor eax, eax
L_getImportance__out:
add rsp, 8
pop r12
pop rbx
ret

.section .note.GNU-stack,"",@progbits
