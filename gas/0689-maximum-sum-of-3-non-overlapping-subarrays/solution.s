.intel_syntax noprefix
# LeetCode 689. Maximum Sum of 3 Non-Overlapping Subarrays

.bss
.balign 8
w689: .zero 80020
.balign 8
l689: .zero 80020
.balign 8
r689: .zero 80020
.text
.globl maxSumOfThreeSubarrays
.extern malloc

# maxSumOfThreeSubarrays(rdi = nums, esi = n, edx = k, rcx = returnSize) -> rax
maxSumOfThreeSubarrays:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi
mov r13d, esi
mov r14d, edx
mov [rsp+8], rcx
mov eax, r13d
sub eax, r14d
inc eax
mov [rsp+16], eax
xor ebx, ebx
xor ebp, ebp
L_maxSumOfThreeSubarrays__p1:
cmp ebx, r14d
jge L_maxSumOfThreeSubarrays__p2
movsxd rax, ebx
add ebp, [r12+rax*4]
inc ebx
jmp L_maxSumOfThreeSubarrays__p1
L_maxSumOfThreeSubarrays__p2:
lea rdx, [rip+w689]
mov [rdx], ebp
mov ebx, 1
L_maxSumOfThreeSubarrays__p3:
cmp ebx, [rsp+16]
jge L_maxSumOfThreeSubarrays__p4
mov eax, ebx
add eax, r14d
dec eax
cdqe
mov ecx, [r12+rax*4]
mov eax, ebx
dec eax
cdqe
mov edx, [r12+rax*4]
sub ecx, edx
add ebp, ecx
lea rdx, [rip+w689]
movsxd rax, ebx
mov [rdx+rax*4], ebp
inc ebx
jmp L_maxSumOfThreeSubarrays__p3
L_maxSumOfThreeSubarrays__p4:
lea r8, [rip+l689]
mov dword ptr [r8], 0
mov ebx, 1
L_maxSumOfThreeSubarrays__l1:
cmp ebx, [rsp+16]
jge L_maxSumOfThreeSubarrays__l2
mov eax, ebx
dec eax
cdqe
mov ecx, [r8+rax*4]
lea r9, [rip+w689]
movsxd rax, ebx
mov edx, [r9+rax*4]
movsxd rax, ecx
cmp edx, [r9+rax*4]
jle L_maxSumOfThreeSubarrays__lkeep
mov [r8+rbx*4], ebx
jmp L_maxSumOfThreeSubarrays__lnext
L_maxSumOfThreeSubarrays__lkeep:
mov [r8+rbx*4], ecx
L_maxSumOfThreeSubarrays__lnext:
inc ebx
jmp L_maxSumOfThreeSubarrays__l1
L_maxSumOfThreeSubarrays__l2:
lea r8, [rip+r689]
mov eax, [rsp+16]
dec eax
movsxd rcx, eax
mov [r8+rcx*4], eax
mov ebx, eax
dec ebx
L_maxSumOfThreeSubarrays__r1:
test ebx, ebx
jl L_maxSumOfThreeSubarrays__r2
mov eax, ebx
inc eax
cdqe
mov ecx, [r8+rax*4]
lea r9, [rip+w689]
movsxd rax, ebx
mov edx, [r9+rax*4]
movsxd rax, ecx
cmp edx, [r9+rax*4]
jl L_maxSumOfThreeSubarrays__rkeep
mov [r8+rbx*4], ebx
jmp L_maxSumOfThreeSubarrays__rnext
L_maxSumOfThreeSubarrays__rkeep:
mov [r8+rbx*4], ecx
L_maxSumOfThreeSubarrays__rnext:
dec ebx
jmp L_maxSumOfThreeSubarrays__r1
L_maxSumOfThreeSubarrays__r2:
mov dword ptr [rsp+24], -1
mov dword ptr [rsp+28], 0
mov dword ptr [rsp+32], 0
mov dword ptr [rsp+36], 0
mov ebx, r14d
L_maxSumOfThreeSubarrays__m:
mov eax, [rsp+16]
sub eax, r14d
cmp ebx, eax
jge L_maxSumOfThreeSubarrays__md
lea r9, [rip+l689]
mov ecx, ebx
sub ecx, r14d
movsxd rcx, ecx
mov ecx, [r9+rcx*4]
lea r9, [rip+r689]
mov eax, ebx
add eax, r14d
cdqe
mov edx, [r9+rax*4]
lea r9, [rip+w689]
movsxd rax, ecx
mov ebp, [r9+rax*4]
movsxd rax, ebx
add ebp, [r9+rax*4]
movsxd rax, edx
add ebp, [r9+rax*4]
cmp ebp, [rsp+24]
jle L_maxSumOfThreeSubarrays__mnext
mov [rsp+24], ebp
mov [rsp+28], ecx
mov [rsp+32], ebx
mov [rsp+36], edx
L_maxSumOfThreeSubarrays__mnext:
inc ebx
jmp L_maxSumOfThreeSubarrays__m
L_maxSumOfThreeSubarrays__md:
mov edi, 12
call malloc@PLT
mov ecx, [rsp+28]
mov [rax], ecx
mov ecx, [rsp+32]
mov [rax+4], ecx
mov ecx, [rsp+36]
mov [rax+8], ecx
mov rdx, [rsp+8]
mov dword ptr [rdx], 3
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
