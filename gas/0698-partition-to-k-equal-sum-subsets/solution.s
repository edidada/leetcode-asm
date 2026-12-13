.intel_syntax noprefix
# LeetCode 698. Partition to K Equal Sum Subsets

.bss
.balign 8
nums698: .zero 80
.balign 8
n698: .zero 4
.balign 8
tgt698: .zero 4
.balign 8
full698: .zero 4
.balign 8
memo698: .zero 65536
.text
.globl canPartitionKSubsets

# dfs698(edi = 已用掩码, esi = 当前桶已有和) -> eax 0/1
dfs698:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov ebx, edi
mov ebp, esi
cmp ebx, [rip+full698]
jne L_dfs698__nfull
mov eax, 1
jmp L_dfs698__ret
L_dfs698__nfull:
lea rdx, [rip+memo698]
movzx eax, byte ptr [rdx+rbx]
test eax, eax
jz L_dfs698__go
cmp eax, 2
sete al
movzx eax, al
jmp L_dfs698__ret
L_dfs698__go:
xor r12d, r12d
mov r13d, [rip+n698]
L_dfs698__loop:
cmp r12d, r13d
jge L_dfs698__fail
mov eax, 1
mov ecx, r12d
shl eax, cl
test ebx, eax
jnz L_dfs698__next
lea r8, [rip+nums698]
mov edx, [r8+r12*4]
add edx, ebp
cmp edx, [rip+tgt698]
jg L_dfs698__next
mov esi, edx
cmp edx, [rip+tgt698]
jne L_dfs698__noc
xor esi, esi
L_dfs698__noc:
mov edi, ebx
or edi, eax
call dfs698
test eax, eax
jz L_dfs698__next
lea rdx, [rip+memo698]
mov byte ptr [rdx+rbx], 2
mov eax, 1
jmp L_dfs698__ret
L_dfs698__next:
inc r12d
jmp L_dfs698__loop
L_dfs698__fail:
lea rdx, [rip+memo698]
mov byte ptr [rdx+rbx], 1
xor eax, eax
L_dfs698__ret:
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# canPartitionKSubsets(rdi = nums, esi = numsSize, edx = k)
canPartitionKSubsets:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov r12, rdi
mov r13d, esi
mov r14d, edx
xor eax, eax
xor ecx, ecx
L_canPartitionKSubsets__s:
cmp ecx, r13d
jge L_canPartitionKSubsets__sd
add eax, [r12+rcx*4]
inc ecx
jmp L_canPartitionKSubsets__s
L_canPartitionKSubsets__sd:
mov ebp, eax
xor edx, edx
mov eax, ebp
div r14d
test edx, edx
jnz L_canPartitionKSubsets__zero
mov [rip+tgt698], eax
xor ecx, ecx
L_canPartitionKSubsets__cp:
cmp ecx, r13d
jge L_canPartitionKSubsets__cpd
mov edx, [r12+rcx*4]
lea rsi, [rip+nums698]
mov [rsi+rcx*4], edx
inc ecx
jmp L_canPartitionKSubsets__cp
L_canPartitionKSubsets__cpd:
xor ecx, ecx
L_canPartitionKSubsets__i:
mov eax, r13d
dec eax
cmp ecx, eax
jge L_canPartitionKSubsets__id
mov edx, ecx
inc edx
lea rsi, [rip+nums698]
L_canPartitionKSubsets__j:
cmp edx, r13d
jge L_canPartitionKSubsets__jd
mov eax, [rsi+rdx*4]
cmp eax, [rsi+rcx*4]
jle L_canPartitionKSubsets__jc
mov r8d, [rsi+rcx*4]
mov [rsi+rcx*4], eax
mov [rsi+rdx*4], r8d
L_canPartitionKSubsets__jc:
inc edx
jmp L_canPartitionKSubsets__j
L_canPartitionKSubsets__jd:
inc ecx
jmp L_canPartitionKSubsets__i
L_canPartitionKSubsets__id:
mov eax, 1
mov ecx, r13d
shl eax, cl
dec eax
mov [rip+full698], eax
mov [rip+n698], r13d
lea rdi, [rip+memo698]
xor eax, eax
mov ecx, 65536
rep stosb
xor edi, edi
xor esi, esi
call dfs698
jmp L_canPartitionKSubsets__out
L_canPartitionKSubsets__zero:
xor eax, eax
L_canPartitionKSubsets__out:
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
