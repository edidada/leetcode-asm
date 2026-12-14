.intel_syntax noprefix
# LeetCode 722. Remove Comments

.bss
.balign 8
buf722: .zero 512
.balign 8
out722: .zero 1640
.text
.globl removeComments
.extern strdup

# removeComments(rdi = source, esi = n, rdx = returnSize) -> rax
removeComments:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi
mov r13d, esi
mov [rsp+8], rdx
mov dword ptr [rsp+16], 0
xor ebx, ebx
xor ebp, ebp
xor r15d, r15d
L_removeComments__line:
cmp ebp, r13d
jge L_removeComments__done
mov r10, [r12+rbp*8]
xor r14d, r14d
L_removeComments__li:
movsxd rcx, r14d
movzx eax, byte ptr [r10+rcx]
test eax, eax
jz L_removeComments__lend
test r15d, r15d
jnz L_removeComments__inblk
cmp eax, '/'
jne L_removeComments__app
mov ecx, r14d
inc ecx
movsxd rcx, ecx
movzx edx, byte ptr [r10+rcx]
cmp edx, '/'
je L_removeComments__lend
cmp edx, '*'
jne L_removeComments__app
mov r15d, 1
add r14d, 2
jmp L_removeComments__li
L_removeComments__inblk:
cmp eax, '*'
jne L_removeComments__ib2
mov ecx, r14d
inc ecx
movsxd rcx, ecx
movzx edx, byte ptr [r10+rcx]
cmp edx, '/'
jne L_removeComments__ib2
xor r15d, r15d
add r14d, 2
jmp L_removeComments__li
L_removeComments__ib2:
inc r14d
jmp L_removeComments__li
L_removeComments__app:
mov ecx, [rsp+16]
movsxd rcx, ecx
lea rdx, [rip+buf722]
mov [rdx+rcx], al
inc dword ptr [rsp+16]
inc r14d
jmp L_removeComments__li
L_removeComments__lend:
test r15d, r15d
jnz L_removeComments__lnx
mov ecx, [rsp+16]
test ecx, ecx
jz L_removeComments__lnx
movsxd rcx, ecx
lea rdx, [rip+buf722]
mov byte ptr [rdx+rcx], 0
lea rdi, [rip+buf722]
call strdup@PLT
lea rdx, [rip+out722]
movsxd rcx, ebx
mov [rdx+rcx*8], rax
inc ebx
mov dword ptr [rsp+16], 0
L_removeComments__lnx:
inc ebp
jmp L_removeComments__line
L_removeComments__done:
mov rax, [rsp+8]
mov [rax], ebx
lea rax, [rip+out722]
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

