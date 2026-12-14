.intel_syntax noprefix
# LeetCode 782. Transform to Chessboard

.text
.globl movesToChessboard

# movesToChessboard(rdi = board, esi = n, rdx = colSize) -> eax
movesToChessboard:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov r12, rdi
mov r13d, esi
mov rax, [r12]
mov r14d, [rax]
xor ebx, ebx
L_movesToChessboard__i:
cmp ebx, r13d
jge L_movesToChessboard__next1
mov rax, [r12+rbx*8]
mov r15d, [rax]
xor ebp, ebp
L_movesToChessboard__j:
cmp ebp, r13d
jge L_movesToChessboard__inext
mov rdx, [r12+rbx*8]
movsxd rcx, ebp
mov edx, [rdx+rcx*4]
mov rax, [r12]
movsxd rcx, ebp
xor edx, [rax+rcx*4]
xor edx, r15d
xor edx, r14d
test edx, edx
jnz L_movesToChessboard__bad
inc ebp
jmp L_movesToChessboard__j
L_movesToChessboard__inext:
inc ebx
jmp L_movesToChessboard__i
L_movesToChessboard__next1:
xor ebx, ebx
xor ebp, ebp
L_movesToChessboard__c1:
cmp ebx, r13d
jge L_movesToChessboard__c2
mov rax, [r12+rbx*8]
mov ecx, [rax]
add ebp, ecx
inc ebx
jmp L_movesToChessboard__c1
L_movesToChessboard__c2:
mov r15d, ebp
mov rax, [r12]
xor ebx, ebx
xor ebp, ebp
L_movesToChessboard__c3:
cmp ebx, r13d
jge L_movesToChessboard__c4
movsxd rcx, ebx
add ebp, [rax+rcx*4]
inc ebx
jmp L_movesToChessboard__c3
L_movesToChessboard__c4:
mov ecx, r13d
shr ecx, 1
test r13d, 1
jnz L_movesToChessboard__odd
cmp r15d, ecx
jne L_movesToChessboard__bad
cmp ebp, ecx
jne L_movesToChessboard__bad
xor r8d, r8d
xor r9d, r9d
xor ebx, ebx
L_movesToChessboard__e1:
cmp ebx, r13d
jge L_movesToChessboard__e2
mov rax, [r12+rbx*8]
mov r10d, [rax]
test ebx, 1
jz L_movesToChessboard__even
test r10d, r10d
jz L_movesToChessboard__e1n
inc r8d
jmp L_movesToChessboard__e1n
L_movesToChessboard__even:
test r10d, r10d
jz L_movesToChessboard__e1n
inc r9d
L_movesToChessboard__e1n:
inc ebx
jmp L_movesToChessboard__e1
L_movesToChessboard__e2:
mov rax, [r12]
mov r11d, 0
mov r10d, 0
xor ebx, ebx
L_movesToChessboard__f1:
cmp ebx, r13d
jge L_movesToChessboard__f2
movsxd rcx, ebx
mov edx, [rax+rcx*4]
test ebx, 1
jz L_movesToChessboard__feven
test edx, edx
jz L_movesToChessboard__f1n
inc r11d
jmp L_movesToChessboard__f1n
L_movesToChessboard__feven:
test edx, edx
jz L_movesToChessboard__f1n
inc r10d
L_movesToChessboard__f1n:
inc ebx
jmp L_movesToChessboard__f1
L_movesToChessboard__f2:
mov eax, r8d
cmp eax, r9d
jle L_movesToChessboard__r_ok
mov eax, r9d
L_movesToChessboard__r_ok:
mov ecx, r11d
cmp ecx, r10d
jle L_movesToChessboard__c_ok
mov ecx, r10d
L_movesToChessboard__c_ok:
add eax, ecx
jmp L_movesToChessboard__ret
L_movesToChessboard__odd:
mov edx, ecx
inc edx
cmp r15d, ecx
je L_movesToChessboard__orf
cmp r15d, edx
jne L_movesToChessboard__bad
xor r8d, r8d
xor ebx, ebx
L_movesToChessboard__o1:
cmp ebx, r13d
jge L_movesToChessboard__o2
test ebx, 1
jz L_movesToChessboard__o1n
mov rax, [r12+rbx*8]
mov r10d, [rax]
add r8d, r10d
L_movesToChessboard__o1n:
inc ebx
jmp L_movesToChessboard__o1
L_movesToChessboard__orf:
xor r8d, r8d
xor ebx, ebx
L_movesToChessboard__o3:
cmp ebx, r13d
jge L_movesToChessboard__o2
test ebx, 1
jnz L_movesToChessboard__o3n
mov rax, [r12+rbx*8]
mov r10d, [rax]
add r8d, r10d
L_movesToChessboard__o3n:
inc ebx
jmp L_movesToChessboard__o3
L_movesToChessboard__o2:
mov rax, [r12]
cmp ebp, ecx
je L_movesToChessboard__ocf
cmp ebp, edx
jne L_movesToChessboard__bad
xor r9d, r9d
xor ebx, ebx
L_movesToChessboard__o4:
cmp ebx, r13d
jge L_movesToChessboard__o5
test ebx, 1
jz L_movesToChessboard__o4n
movsxd rcx, ebx
add r9d, [rax+rcx*4]
L_movesToChessboard__o4n:
inc ebx
jmp L_movesToChessboard__o4
L_movesToChessboard__ocf:
xor r9d, r9d
xor ebx, ebx
L_movesToChessboard__o6:
cmp ebx, r13d
jge L_movesToChessboard__o5
test ebx, 1
jnz L_movesToChessboard__o6n
movsxd rcx, ebx
add r9d, [rax+rcx*4]
L_movesToChessboard__o6n:
inc ebx
jmp L_movesToChessboard__o6
L_movesToChessboard__o5:
mov eax, r8d
add eax, r9d
jmp L_movesToChessboard__ret
L_movesToChessboard__bad:
mov eax, -1
L_movesToChessboard__ret:
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

