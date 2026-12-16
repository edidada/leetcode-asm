.intel_syntax noprefix
# 297. Serialize and Deserialize Binary Tree
# 先序遍历："值," 或 "X,"（空节点），末尾把最后一个逗号改成 '\0'。
# 序列化写进静态缓冲区 buf297，反序列化按同样的先序格式递归建树。
.text
.globl serialize
.globl deserialize

.extern calloc

# 把整数写入 buf297 当前位置（内部使用，调用前需要 rbx=buf, r12=&pos）
# 这里用一段连续的 `ser297` 内联逻辑，避免多次寄存器搬运。

# void ser297(struct TreeNode *node, int *pos)
ser297:
push rbx
push r12
push r13
mov r13, rdi  # node
mov r12, rsi  # &pos
lea rbx, [rip+buf297]
test r13, r13
jnz L_ser297__num
mov eax, [r12]
mov byte ptr [rbx + rax], 'X'
mov byte ptr [rbx + rax + 1], ','
add eax, 2
mov [r12], eax
jmp L_ser297__out

L_ser297__num:
mov eax, [r13]  # val
xor edi, edi  # 负数标记
test eax, eax
jge L_ser297__nn
neg eax
mov edi, 1
L_ser297__nn:
lea rsi, [rip+tmp297]
xor ecx, ecx  # 位数
mov r8d, 10
test eax, eax
jnz L_ser297__dl
mov byte ptr [rsi], '0'
mov ecx, 1
jmp L_ser297__dw
L_ser297__dl:
cmp eax, 0
je L_ser297__dw
xor edx, edx
div r8d
add edx, 48
mov [rsi + rcx], dl
inc ecx
jmp L_ser297__dl
L_ser297__dw:
mov r9d, [r12]  # pos
test edi, edi
jz L_ser297__nonneg
mov byte ptr [rbx + r9], '-'
inc r9d
L_ser297__nonneg:
mov r10d, ecx
L_ser297__dec:
dec r10d
js L_ser297__afternum
movzx eax, byte ptr [rsi + r10]
mov [rbx + r9], al
inc r9d
jmp L_ser297__dec
L_ser297__afternum:
mov byte ptr [rbx + r9], ','
inc r9d
mov [r12], r9d

mov rdi, [r13 + 8]  # left
mov rsi, r12
call ser297
mov rdi, [r13 + 16]  # right
mov rsi, r12
call ser297
L_ser297__out:
pop r13
pop r12
pop rbx
ret

# char *serialize(struct TreeNode *root)
serialize:
push rbx
sub rsp, 16
mov dword ptr [rsp], 0  # pos = 0
mov rsi, rsp
call ser297
mov eax, [rsp]
lea rbx, [rip+buf297]
dec eax
mov byte ptr [rbx + rax], 0  # 去掉末尾逗号
mov rax, rbx
add rsp, 16
pop rbx
ret

# struct TreeNode *de297(char **pp)
de297:
push rbx
push r12
push r13
mov r12, rdi
mov rbx, [r12]  # 当前字符指针
movzx eax, byte ptr [rbx]
cmp al, 'X'
je L_de297__null

xor r8d, r8d  # 负数标记
cmp al, '-'
jne L_de297__dig
mov r8d, 1
inc rbx
L_de297__dig:
xor r9d, r9d  # 数值
L_de297__dloop:
movzx eax, byte ptr [rbx]
cmp al, ','
je L_de297__dend
test al, al
jz L_de297__dend
imul r9d, r9d, 10
sub eax, 48
add r9d, eax
inc rbx
jmp L_de297__dloop
L_de297__dend:
test r8d, r8d
jz L_de297__pos
neg r9d
L_de297__pos:
cmp byte ptr [rbx], ','
jne L_de297__nc
inc rbx
L_de297__nc:
mov [r12], rbx
mov r13d, r9d  # 保存节点值
mov edi, 1
mov esi, 24
call calloc@PLT
mov [rax], r13d
mov r13, rax  # 新节点
mov rdi, r12
call de297
mov [r13 + 8], rax
mov rdi, r12
call de297
mov [r13 + 16], rax
mov rax, r13
jmp L_de297__out

L_de297__null:
inc rbx
cmp byte ptr [rbx], ','
jne L_de297__n1
inc rbx
L_de297__n1:
mov [r12], rbx
xor eax, eax
L_de297__out:
pop r13
pop r12
pop rbx
ret

# struct TreeNode *deserialize(char *data)
deserialize:
push rbp
mov rbp, rsp
sub rsp, 16
mov [rsp], rdi  # 保存当前指针
mov rdi, rsp  # &p
call de297
add rsp, 16
pop rbp
ret

.bss
.balign 8
buf297: .zero 200000
.balign 8
tmp297: .zero 32

.section .note.GNU-stack,"",@progbits
