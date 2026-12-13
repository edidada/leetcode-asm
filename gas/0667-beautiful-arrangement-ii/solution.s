.intel_syntax noprefix
# LeetCode 667. Beautiful Arrangement II

.text
.extern malloc
.globl constructArray

# int *constructArray(int n, int k, int *returnSize)
# 前 k+1 项在 1..k+1 间高低交替造出 k 种差值，其余 k+2..n 顺序追加保持差值 1。
constructArray:
push rbx
push r12
push r13
push r14
push r15
mov r12d, edi
mov r13d, esi
mov r14, rdx
mov edi, r12d
shl edi, 2
call malloc@PLT
mov r15, rax
xor ebx, ebx
L_constructArray__gen1:
cmp ebx, r13d
jg L_constructArray__gen2
mov eax, ebx
shr eax, 1
test ebx, 1
jnz L_constructArray__odd
inc eax
jmp L_constructArray__st
L_constructArray__odd:
mov edx, r13d
inc edx
sub edx, eax
mov eax, edx
L_constructArray__st:
mov [r15 + rbx*4], eax
inc ebx
jmp L_constructArray__gen1
L_constructArray__gen2:
mov eax, r13d
add eax, 2
L_constructArray__rest:
cmp ebx, r12d
jge L_constructArray__done
mov [r15 + rbx*4], eax
inc eax
inc ebx
jmp L_constructArray__rest
L_constructArray__done:
mov [r14], r12d
mov rax, r15
pop r15
pop r14
pop r13
pop r12
pop rbx
ret

.section .note.GNU-stack,"",@progbits
