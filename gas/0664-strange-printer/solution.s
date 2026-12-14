.intel_syntax noprefix
# LeetCode 664. Strange Printer

.bss
.balign 8
dp664: .zero 40000
.text
.globl strangePrinter
.extern strlen

# strangePrinter(rdi = s) -> eax
strangePrinter:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov rbx, rdi
call strlen@PLT
mov ebp, eax
test ebp, ebp
jz L_strangePrinter__zero
mov r12d, 1
L_strangePrinter__len:
cmp r12d, ebp
jg L_strangePrinter__done
xor r13d, r13d
L_strangePrinter__i:
mov r14d, r13d
add r14d, r12d
dec r14d
cmp r14d, ebp
jge L_strangePrinter__inext
cmp r12d, 1
jne L_strangePrinter__wide
mov eax, r13d
imul eax, 100
add eax, r14d
movsxd rax, eax
lea rdx, [rip+dp664]
mov dword ptr [rdx+rax*4], 1
jmp L_strangePrinter__nexti
L_strangePrinter__wide:
mov eax, r13d
imul eax, 100
add eax, r14d
movsxd r8, eax
mov r9d, r13d
imul r9d, 100
mov ecx, r14d
dec ecx
add r9d, ecx
movsxd r9, r9d
lea rdx, [rip+dp664]
mov eax, [rdx+r9*4]
inc eax
mov [rdx+r8*4], eax
mov r15d, r13d
L_strangePrinter__k:
cmp r15d, r14d
jge L_strangePrinter__nexti
movsxd rax, r15d
movzx ecx, byte ptr [rbx+rax]
movsxd rax, r14d
movzx edx, byte ptr [rbx+rax]
cmp ecx, edx
jne L_strangePrinter__knext
mov eax, r13d
imul eax, 100
add eax, r15d
movsxd rax, eax
lea rdx, [rip+dp664]
mov ecx, [rdx+rax*4]
mov eax, r15d
inc eax
cmp eax, r14d
jge L_strangePrinter__nopart
mov eax, r15d
inc eax
imul eax, 100
mov edx, r14d
dec edx
add eax, edx
movsxd rax, eax
lea rdx, [rip+dp664]
add ecx, [rdx+rax*4]
L_strangePrinter__nopart:
mov eax, r13d
imul eax, 100
add eax, r14d
movsxd rax, eax
lea rdx, [rip+dp664]
cmp ecx, [rdx+rax*4]
jge L_strangePrinter__knext
mov [rdx+rax*4], ecx
L_strangePrinter__knext:
inc r15d
jmp L_strangePrinter__k
L_strangePrinter__nexti:
inc r13d
jmp L_strangePrinter__i
L_strangePrinter__inext:
inc r12d
jmp L_strangePrinter__len
L_strangePrinter__done:
lea rdx, [rip+dp664]
movsxd rcx, ebp
dec ecx
mov eax, [rdx+rcx*4]
jmp L_strangePrinter__ret
L_strangePrinter__zero:
xor eax, eax
L_strangePrinter__ret:
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
