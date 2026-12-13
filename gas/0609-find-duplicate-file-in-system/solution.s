.intel_syntax noprefix
# LeetCode 609. Find Duplicate File in System

.text
.extern malloc
.extern strcmp
.globl findDuplicate

# char ***findDuplicate(char **paths, int pathsSize, int *returnSize)
# 两遍扫描：先数文件个数，再切出目录/文件名/内容，最后按内容分组输出重复路径。
findDuplicate:
push rbp
push rbx
push r12
push r13
push r14
push r15
sub rsp, 72
# [rsp+0]=fulls [rsp+8]=keys [rsp+16]=n [rsp+24]=i
# [rsp+32]=p [rsp+40]=scratch [rsp+48]=scratch [rsp+56]=res [rsp+64]=cnt
mov r12, rdi
mov r13d, esi
mov r14, rdx
xor ebx, ebx
xor ecx, ecx
L_findDuplicate__cnt_i:
cmp ecx, r13d
jge L_findDuplicate__cnt_done
mov rdx, [r12 + rcx*8]
L_findDuplicate__cnt_s:
mov al, [rdx]
test al, al
jz L_findDuplicate__cnt_s_done
cmp al, '('
jne L_findDuplicate__cnt_s_next
inc ebx
L_findDuplicate__cnt_s_next:
inc rdx
jmp L_findDuplicate__cnt_s
L_findDuplicate__cnt_s_done:
inc ecx
jmp L_findDuplicate__cnt_i
L_findDuplicate__cnt_done:
mov [rsp+16], ebx
mov edi, ebx
shl edi, 3
call malloc@PLT
mov [rsp+0], rax
mov ecx, [rsp+16]
mov edi, ecx
shl edi, 3
call malloc@PLT
mov [rsp+8], rax
mov dword ptr [rsp+64], 0
mov dword ptr [rsp+24], 0
L_findDuplicate__fill_i:
mov eax, [rsp+24]
cmp eax, r13d
jge L_findDuplicate__fill_done
mov rdx, [r12 + rax*8]
mov [rsp+32], rdx
mov rcx, rdx
L_findDuplicate__fs:
mov al, [rcx]
test al, al
jz L_findDuplicate__fill_next_i
cmp al, ' '
je L_findDuplicate__fs_done
inc rcx
jmp L_findDuplicate__fs
L_findDuplicate__fs_done:
mov rax, rcx
sub rax, [rsp+32]
mov [rsp+40], rax
inc rcx
mov [rsp+48], rcx
L_findDuplicate__tok:
mov rdx, [rsp+48]
mov al, [rdx]
test al, al
jz L_findDuplicate__fill_next_i
cmp al, ' '
jne L_findDuplicate__tok_body
inc rdx
mov [rsp+48], rdx
jmp L_findDuplicate__tok
L_findDuplicate__tok_body:
mov rbx, rdx
L_findDuplicate__op:
mov al, [rdx]
test al, al
jz L_findDuplicate__fill_next_i
cmp al, '('
je L_findDuplicate__op_done
inc rdx
jmp L_findDuplicate__op
L_findDuplicate__op_done:
mov r15, rdx
sub r15, rbx
inc rdx
mov rsi, rdx
L_findDuplicate__cl:
mov al, [rdx]
test al, al
jz L_findDuplicate__fill_next_i
cmp al, ')'
je L_findDuplicate__cl_done
inc rdx
jmp L_findDuplicate__cl
L_findDuplicate__cl_done:
mov byte ptr [rdx], 0
mov rbp, rdx
mov rdi, [rsp+40]
add rdi, r15
add rdi, 2
mov [rsp+56], rsi
call malloc@PLT
mov rdx, [rsp+32]
mov rcx, [rsp+40]
xor r8d, r8d
L_findDuplicate__cp_dir:
cmp r8, rcx
jge L_findDuplicate__cp_dir_done
mov r9b, [rdx + r8]
mov [rax + r8], r9b
inc r8
jmp L_findDuplicate__cp_dir
L_findDuplicate__cp_dir_done:
mov byte ptr [rax + r8], '/'
inc r8
xor r9d, r9d
L_findDuplicate__cp_name:
cmp r9, r15
jge L_findDuplicate__cp_name_done
mov r10b, [rbx + r9]
mov [rax + r8], r10b
inc r8
inc r9
jmp L_findDuplicate__cp_name
L_findDuplicate__cp_name_done:
mov byte ptr [rax + r8], 0
mov ecx, [rsp+64]
mov rdx, [rsp+0]
mov [rdx + rcx*8], rax
mov rdx, [rsp+8]
mov rsi, [rsp+56]
mov [rdx + rcx*8], rsi
inc ecx
mov [rsp+64], ecx
lea rdx, [rbp + 1]
mov [rsp+48], rdx
jmp L_findDuplicate__tok
L_findDuplicate__fill_next_i:
inc dword ptr [rsp+24]
jmp L_findDuplicate__fill_i
L_findDuplicate__fill_done:
mov ecx, [rsp+16]
mov edi, ecx
shl edi, 3
call malloc@PLT
mov [rsp+56], rax
mov dword ptr [rsp+64], 0
mov dword ptr [rsp+24], 0
L_findDuplicate__dup_i:
mov eax, [rsp+24]
cmp eax, [rsp+16]
jge L_findDuplicate__dup_done
xor ecx, ecx
xor r15d, r15d
L_findDuplicate__dup_j:
cmp ecx, [rsp+16]
jge L_findDuplicate__dup_j_done
cmp ecx, eax
je L_findDuplicate__dup_j_next
mov rdx, [rsp+8]
mov rdi, [rdx + rax*8]
mov rsi, [rdx + rcx*8]
mov [rsp+40], rax
mov [rsp+48], rcx
call strcmp@PLT
mov r8d, eax
mov rcx, [rsp+48]
mov rax, [rsp+40]
test r8d, r8d
jne L_findDuplicate__dup_j_next
mov r15d, 1
jmp L_findDuplicate__dup_j_done
L_findDuplicate__dup_j_next:
inc ecx
jmp L_findDuplicate__dup_j
L_findDuplicate__dup_j_done:
test r15d, r15d
jz L_findDuplicate__dup_next_i
mov rdx, [rsp+0]
mov rdi, [rdx + rax*8]
mov ecx, [rsp+64]
mov rdx, [rsp+56]
mov [rdx + rcx*8], rdi
inc ecx
mov [rsp+64], ecx
L_findDuplicate__dup_next_i:
inc dword ptr [rsp+24]
jmp L_findDuplicate__dup_i
L_findDuplicate__dup_done:
mov eax, [rsp+64]
mov [r14], eax
mov rax, [rsp+56]
add rsp, 72
pop r15
pop r14
pop r13
pop r12
pop rbx
pop rbp
ret

.section .note.GNU-stack,"",@progbits
