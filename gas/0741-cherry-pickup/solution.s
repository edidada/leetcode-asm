.intel_syntax noprefix
# LeetCode 741. Cherry Pickup

.bss
.balign 8
pr741: .zero 10404
.balign 8
cu741: .zero 10404
.text
.globl cherryPickup

# %define NEG741 -1000000

# cherryPickup(rdi = grid, esi = n, rdx = colSize) -> eax
cherryPickup:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov r12, rdi
mov r13d, esi
lea r14, [rip+pr741]
lea r15, [rip+cu741]
xor ecx, ecx
L_cherryPickup__fp:
cmp ecx, 2601
jge L_cherryPickup__fp2
mov dword ptr [r14+rcx*4], -1000000
inc ecx
jmp L_cherryPickup__fp
L_cherryPickup__fp2:
mov rax, [r12]
mov eax, [rax]
mov [r14], eax
mov ebx, 1
L_cherryPickup__k:
mov eax, r13d
dec eax
lea edx, [eax+eax]
cmp ebx, edx
jg L_cherryPickup__end
xor ecx, ecx
L_cherryPickup__fc:
cmp ecx, 2601
jge L_cherryPickup__bnd
mov dword ptr [r15+rcx*4], -1000000
inc ecx
jmp L_cherryPickup__fc
L_cherryPickup__bnd:
mov esi, ebx
sub esi, eax
cmp esi, 0
jge L_cherryPickup__lo
xor esi, esi
L_cherryPickup__lo:
mov edi, eax
cmp edi, ebx
jle L_cherryPickup__hi
mov edi, ebx
L_cherryPickup__hi:
mov ebp, esi
L_cherryPickup__r1:
cmp ebp, edi
jg L_cherryPickup__knext
mov r9d, ebx
sub r9d, ebp
mov rax, [r12+rbp*8]
movsxd rcx, r9d
cmp dword ptr [rax+rcx*4], -1
je L_cherryPickup__r1n
mov r8d, esi
L_cherryPickup__r2:
cmp r8d, edi
jg L_cherryPickup__r1n
mov r10d, ebx
sub r10d, r8d
mov rax, [r12+r8*8]
movsxd rcx, r10d
cmp dword ptr [rax+rcx*4], -1
je L_cherryPickup__r2n
mov eax, -1000000
imul ecx, ebp, 51
add ecx, r8d
movsxd rcx, ecx
mov edx, [r14+rcx*4]
cmp edx, eax
jle L_cherryPickup__c1
mov eax, edx
L_cherryPickup__c1:
cmp ebp, 0
jle L_cherryPickup__c2
mov ecx, ebp
dec ecx
imul ecx, ecx, 51
add ecx, r8d
movsxd rcx, ecx
mov edx, [r14+rcx*4]
cmp edx, eax
jle L_cherryPickup__c2
mov eax, edx
L_cherryPickup__c2:
cmp r8d, 0
jle L_cherryPickup__c3
imul ecx, ebp, 51
add ecx, r8d
dec ecx
movsxd rcx, ecx
mov edx, [r14+rcx*4]
cmp edx, eax
jle L_cherryPickup__c3
mov eax, edx
L_cherryPickup__c3:
cmp ebp, 0
jle L_cherryPickup__c4
cmp r8d, 0
jle L_cherryPickup__c4
mov ecx, ebp
dec ecx
imul ecx, ecx, 51
add ecx, r8d
dec ecx
movsxd rcx, ecx
mov edx, [r14+rcx*4]
cmp edx, eax
jle L_cherryPickup__c4
mov eax, edx
L_cherryPickup__c4:
cmp eax, -900000
jl L_cherryPickup__r2n
mov r11d, eax
mov rax, [r12+rbp*8]
movsxd rcx, r9d
add r11d, [rax+rcx*4]
cmp ebp, r8d
je L_cherryPickup__same
mov rax, [r12+r8*8]
movsxd rcx, r10d
add r11d, [rax+rcx*4]
L_cherryPickup__same:
mov ecx, ebp
imul ecx, ecx, 51
add ecx, r8d
movsxd rcx, ecx
mov eax, [r15+rcx*4]
cmp r11d, eax
jle L_cherryPickup__r2n
mov [r15+rcx*4], r11d
L_cherryPickup__r2n:
inc r8d
jmp L_cherryPickup__r2
L_cherryPickup__r1n:
inc ebp
jmp L_cherryPickup__r1
L_cherryPickup__knext:
xchg r14, r15
inc ebx
jmp L_cherryPickup__k
L_cherryPickup__end:
mov eax, r13d
dec eax
imul ecx, eax, 51
add ecx, eax
movsxd rcx, ecx
mov eax, [r14+rcx*4]
cmp eax, 0
jge L_cherryPickup__ret
xor eax, eax
L_cherryPickup__ret:
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

