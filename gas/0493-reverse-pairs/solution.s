.intel_syntax noprefix
# LeetCode 493. Reverse Pairs

.bss
.balign 8
a493: .zero 200020
.balign 8
b493: .zero 200020
.balign 8
p493: .zero 8
.text
.globl reversePairs

# 归并排序的同时统计「左边元素 > 2*右边元素」的下标对数量。
# 用 int64 计算 2*nums[j]，避免 2^31 附近的溢出。
ms493:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov ebx, edi  # lo
mov ebp, esi  # hi
mov eax, ebp
sub eax, ebx
cmp eax, 1
jle L_ms493__zero
mov r12d, ebx
add r12d, ebp
sar r12d, 1  # mid
mov edi, ebx
mov esi, r12d
call ms493
mov r13, rax
mov edi, r12d
mov esi, ebp
call ms493
add r13, rax
mov rcx, [rip+p493]
mov r14d, r12d  # j = mid
mov r15d, ebx  # i = lo
L_ms493__cnt:
cmp r15d, r12d
jge L_ms493__mg
movsxd rax, dword ptr [rcx + r15*4]
L_ms493__adv:
cmp r14d, ebp
jge L_ms493__advd
movsxd rdx, dword ptr [rcx + r14*4]
add rdx, rdx
cmp rdx, rax
jge L_ms493__advd
inc r14d
jmp L_ms493__adv
L_ms493__advd:
mov eax, r14d
sub eax, r12d
movsxd rax, eax
add r13, rax
inc r15d
jmp L_ms493__cnt
L_ms493__mg:
mov rcx, [rip+p493]
mov rdx, [rip+b493]
mov r14d, ebx
mov r15d, r12d
mov r8d, ebx
L_ms493__ml:
cmp r14d, r12d
jge L_ms493__mr
cmp r15d, ebp
jge L_ms493__ml2
movsxd rax, dword ptr [rcx + r14*4]
movsxd r9, dword ptr [rcx + r15*4]
cmp rax, r9
jle L_ms493__mleft
mov dword ptr [rdx + r8*4], r9d
inc r15d
inc r8d
jmp L_ms493__ml
L_ms493__mleft:
mov dword ptr [rdx + r8*4], eax
inc r14d
inc r8d
jmp L_ms493__ml
L_ms493__mr:
cmp r15d, ebp
jge L_ms493__mc
movsxd r9, dword ptr [rcx + r15*4]
mov dword ptr [rdx + r8*4], r9d
inc r15d
inc r8d
jmp L_ms493__mr
L_ms493__ml2:
cmp r14d, r12d
jge L_ms493__mc
movsxd rax, dword ptr [rcx + r14*4]
mov dword ptr [rdx + r8*4], eax
inc r14d
inc r8d
jmp L_ms493__ml2
L_ms493__mc:
mov r8d, ebx
L_ms493__cb:
cmp r8d, ebp
jge L_ms493__done
mov eax, [rdx + r8*4]
mov [rcx + r8*4], eax
inc r8d
jmp L_ms493__cb
L_ms493__done:
mov rax, r13
jmp L_ms493__ret
L_ms493__zero:
xor eax, eax
L_ms493__ret:
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# int reversePairs(int *nums, int numsSize)
reversePairs:
push rbx
push r12
sub rsp, 8
mov [rip+p493], rdi
mov ebx, esi
xor ecx, ecx
L_reversePairs__cp:
cmp ecx, ebx
jge L_reversePairs__cpd
mov eax, [rdi + rcx*4]
lea rdx, [rip+a493]
mov [rdx + rcx*4], eax
inc ecx
jmp L_reversePairs__cp
L_reversePairs__cpd:
xor edi, edi
mov esi, ebx
call ms493
movsxd rax, eax
add rsp, 8
pop r12
pop rbx
ret

.section .note.GNU-stack,"",@progbits
