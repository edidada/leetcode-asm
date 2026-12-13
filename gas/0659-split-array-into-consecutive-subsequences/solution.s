.intel_syntax noprefix
# LeetCode 659. Split Array into Consecutive Subsequences

.bss
.balign 8
cnt659: .zero 8020
.balign 8
end659: .zero 8020
.text
.globl isPossible

# isPossible(rdi = nums, esi = numsSize) -> al
isPossible:
push rbx
push r12
push r13
push r14
push r15
mov rbx, rdi
mov r15d, esi
lea r12, [rip+cnt659]
lea r13, [rip+end659]
xor eax, eax
mov ecx, 2005
mov rdi, r12
rep stosd
mov ecx, 2005
mov rdi, r13
rep stosd
xor ecx, ecx
L_isPossible__fill:
cmp ecx, r15d
jge L_isPossible__filld
movsxd rdx, ecx
mov eax, [rbx+rdx*4]
add eax, 1000
cdqe
inc dword ptr [r12+rax*4]
inc ecx
jmp L_isPossible__fill
L_isPossible__filld:
xor r14d, r14d
L_isPossible__vl:
cmp r14d, 2005
jge L_isPossible__vld
L_isPossible__wl:
cmp dword ptr [r12+r14*4], 0
jle L_isPossible__wld
test r14d, r14d
jz L_isPossible__new
mov eax, r14d
dec eax
cdqe
cmp dword ptr [r13+rax*4], 0
jle L_isPossible__new
dec dword ptr [r13+rax*4]
mov eax, r14d
cdqe
inc dword ptr [r13+rax*4]
dec dword ptr [r12+rax*4]
jmp L_isPossible__wl
L_isPossible__new:
mov eax, r14d
add eax, 2
cmp eax, 2004
jg L_isPossible__fail
mov eax, r14d
inc eax
cdqe
cmp dword ptr [r12+rax*4], 0
jle L_isPossible__fail
mov eax, r14d
add eax, 2
cdqe
cmp dword ptr [r12+rax*4], 0
jle L_isPossible__fail
mov eax, r14d
cdqe
dec dword ptr [r12+rax*4]
mov eax, r14d
inc eax
cdqe
dec dword ptr [r12+rax*4]
mov eax, r14d
add eax, 2
cdqe
dec dword ptr [r12+rax*4]
inc dword ptr [r13+rax*4]
jmp L_isPossible__wl
L_isPossible__wld:
inc r14d
jmp L_isPossible__vl
L_isPossible__fail:
xor eax, eax
jmp L_isPossible__out
L_isPossible__vld:
mov eax, 1
L_isPossible__out:
pop r15
pop r14
pop r13
pop r12
pop rbx
ret

.section .note.GNU-stack,"",@progbits
