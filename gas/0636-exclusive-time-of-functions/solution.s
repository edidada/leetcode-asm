.intel_syntax noprefix
# LeetCode 636. Exclusive Time of Functions

.text
.extern malloc
.globl exclusiveTime

# int *exclusiveTime(int n, char **logs, int logsSize, int *returnSize)
# 用两个栈（函数 id、起始时间戳）模拟调用。start 先结算栈顶，end 结算当前函数并把栈顶时间置 ts+1。
exclusiveTime:
push rbp
push rbx
push r12
push r13
push r14
push r15
sub rsp, 72
# [rsp+0]=res [rsp+8]=ids [rsp+16]=times [rsp+24]=top [rsp+32]=i
# [rsp+40]=id [rsp+48]=ts [rsp+56]=log
mov r12d, edi
mov r13, rsi
mov r14d, edx
mov r15, rcx
mov edi, r12d
shl edi, 2
call malloc@PLT
mov [rsp+0], rax
xor ecx, ecx
L_exclusiveTime__z1:
cmp ecx, r12d
jge L_exclusiveTime__z2
mov dword ptr [rax + rcx*4], 0
inc ecx
jmp L_exclusiveTime__z1
L_exclusiveTime__z2:
mov edi, r14d
shl edi, 3
call malloc@PLT
mov [rsp+8], rax
mov edi, r14d
shl edi, 3
call malloc@PLT
mov [rsp+16], rax
mov dword ptr [rsp+24], 0
mov dword ptr [rsp+32], 0
L_exclusiveTime__loop:
mov eax, [rsp+32]
cmp eax, r14d
jge L_exclusiveTime__done
mov rdx, [r13 + rax*8]
mov [rsp+56], rdx
xor ecx, ecx
L_exclusiveTime__pid:
movzx eax, byte ptr [rdx]
cmp al, ':'
je L_exclusiveTime__pid_end
imul ecx, ecx, 10
sub eax, '0'
add ecx, eax
inc rdx
jmp L_exclusiveTime__pid
L_exclusiveTime__pid_end:
inc rdx
mov [rsp+40], ecx
mov r8b, [rdx]
L_exclusiveTime__fc:
cmp byte ptr [rdx], ':'
je L_exclusiveTime__fc_done
inc rdx
jmp L_exclusiveTime__fc
L_exclusiveTime__fc_done:
inc rdx
xor ecx, ecx
L_exclusiveTime__pts:
movzx eax, byte ptr [rdx]
test al, al
jz L_exclusiveTime__pts_end
imul ecx, ecx, 10
sub eax, '0'
add ecx, eax
inc rdx
jmp L_exclusiveTime__pts
L_exclusiveTime__pts_end:
mov [rsp+48], ecx
mov ebx, [rsp+24]
cmp r8b, 's'
jne L_exclusiveTime__is_end
test ebx, ebx
jz L_exclusiveTime__push
mov rax, [rsp+8]
mov ecx, [rax + rbx*8 - 8]
mov rax, [rsp+16]
mov edx, [rsp+48]
sub edx, [rax + rbx*8 - 8]
mov rax, [rsp+0]
add [rax + rcx*4], edx
L_exclusiveTime__push:
mov rax, [rsp+8]
mov ecx, [rsp+40]
mov [rax + rbx*8], ecx
mov rax, [rsp+16]
mov edx, [rsp+48]
mov [rax + rbx*8], edx
inc ebx
mov [rsp+24], ebx
jmp L_exclusiveTime__next
L_exclusiveTime__is_end:
dec ebx
mov rax, [rsp+8]
mov ecx, [rax + rbx*8]
mov rax, [rsp+16]
mov edx, [rsp+48]
sub edx, [rax + rbx*8]
inc edx
mov rax, [rsp+0]
add [rax + rcx*4], edx
mov [rsp+24], ebx
test ebx, ebx
jz L_exclusiveTime__next
mov edx, [rsp+48]
inc edx
mov rax, [rsp+16]
mov [rax + rbx*8 - 8], edx
L_exclusiveTime__next:
inc dword ptr [rsp+32]
jmp L_exclusiveTime__loop
L_exclusiveTime__done:
mov [r15], r12d
mov rax, [rsp+0]
add rsp, 72
pop r15
pop r14
pop r13
pop r12
pop rbx
pop rbp
ret

.section .note.GNU-stack,"",@progbits
