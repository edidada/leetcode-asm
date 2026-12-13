.intel_syntax noprefix
.globl strongPasswordChecker

.text
strongPasswordChecker:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi
xor r13d, r13d
L_strongPasswordChecker__ln:
cmp byte ptr [r12+r13], 0
je L_strongPasswordChecker__lnd
inc r13d
jmp L_strongPasswordChecker__ln
L_strongPasswordChecker__lnd:
xor r14d, r14d
xor r15d, r15d
xor ebx, ebx
xor ecx, ecx
L_strongPasswordChecker__ch:
cmp ecx, r13d
jge L_strongPasswordChecker__chd
movzx eax, byte ptr [r12+rcx]
cmp eax, 'a'
jl L_strongPasswordChecker__nu
cmp eax, 'z'
jg L_strongPasswordChecker__nu
mov r14d, 1
L_strongPasswordChecker__nu:
cmp eax, 'A'
jl L_strongPasswordChecker__nl
cmp eax, 'Z'
jg L_strongPasswordChecker__nl
mov r15d, 1
L_strongPasswordChecker__nl:
cmp eax, '0'
jl L_strongPasswordChecker__nx
cmp eax, '9'
jg L_strongPasswordChecker__nx
mov ebx, 1
L_strongPasswordChecker__nx:
inc ecx
jmp L_strongPasswordChecker__ch
L_strongPasswordChecker__chd:
mov eax, 3
sub eax, r14d
sub eax, r15d
sub eax, ebx
mov [rsp+8], eax
cmp r13d, 6
jge L_strongPasswordChecker__ge6
mov eax, 6
sub eax, r13d
mov ecx, [rsp+8]
cmp eax, ecx
jge L_strongPasswordChecker__r1
mov eax, ecx
L_strongPasswordChecker__r1:
jmp L_strongPasswordChecker__out
L_strongPasswordChecker__ge6:
mov dword ptr [rsp+16], 0
mov dword ptr [rsp+20], 0
mov dword ptr [rsp+24], 0
mov dword ptr [rsp+28], 0
xor ecx, ecx
L_strongPasswordChecker__run:
cmp ecx, r13d
jge L_strongPasswordChecker__rund
mov edx, ecx
L_strongPasswordChecker__rx:
cmp edx, r13d
jge L_strongPasswordChecker__rxd
movzx eax, byte ptr [r12+rdx]
movzx r8d, byte ptr [r12+rcx]
cmp eax, r8d
jne L_strongPasswordChecker__rxd
inc edx
jmp L_strongPasswordChecker__rx
L_strongPasswordChecker__rxd:
mov eax, edx
sub eax, ecx
mov r8d, eax
cmp eax, 3
jl L_strongPasswordChecker__rnext
xor edx, edx
mov r10d, 3
div r10d
add [rsp+16], eax
mov eax, r8d
xor edx, edx
mov r10d, 3
div r10d
test edx, edx
jnz L_strongPasswordChecker__c1
inc dword ptr [rsp+20]
jmp L_strongPasswordChecker__rnext
L_strongPasswordChecker__c1:
cmp edx, 1
jne L_strongPasswordChecker__rnext
inc dword ptr [rsp+24]
L_strongPasswordChecker__rnext:
add ecx, r8d
jmp L_strongPasswordChecker__run

L_strongPasswordChecker__rund:
cmp r13d, 20
jle L_strongPasswordChecker__le20
mov eax, r13d
sub eax, 20
mov [rsp+32], eax
mov ecx, [rsp+20]
cmp eax, ecx
jle L_strongPasswordChecker__u1b
mov ecx, eax
L_strongPasswordChecker__u1b:
sub [rsp+16], ecx
sub eax, ecx
mov edx, eax
sar edx, 1
mov ecx, [rsp+24]
cmp edx, ecx
jle L_strongPasswordChecker__u2b
mov edx, ecx
L_strongPasswordChecker__u2b:
sub [rsp+16], edx
mov ecx, edx
add ecx, ecx
sub eax, ecx
xor edx, edx
mov r10d, 3
div r10d
mov edx, eax
mov ecx, [rsp+16]
cmp edx, ecx
jle L_strongPasswordChecker__u3b
mov edx, ecx
L_strongPasswordChecker__u3b:
sub [rsp+16], edx
mov eax, [rsp+32]
mov ecx, [rsp+8]
mov edx, [rsp+16]
cmp ecx, edx
jge L_strongPasswordChecker__mm
mov ecx, edx
L_strongPasswordChecker__mm:
add eax, ecx
jmp L_strongPasswordChecker__out
L_strongPasswordChecker__le20:
mov eax, [rsp+8]
mov ecx, [rsp+16]
cmp eax, ecx
jge L_strongPasswordChecker__out
mov eax, ecx
L_strongPasswordChecker__out:
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
