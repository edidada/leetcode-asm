.intel_syntax noprefix
# 225. Implement Stack using Queues
# 结构体：{ int *q; int head; int size; int cap; } —— q 0、head 8、size 12、cap 16
# 单队列环形缓冲：push 直接入队尾；pop / top 先把前面 size-1 个依次出队再入队，
# 这样队尾（原最后入队元素）就转到了队首。
.text
.globl myStackCreate
.globl myStackPush
.globl myStackPop
.globl myStackTop
.globl myStackEmpty

.extern malloc

# MyStack *myStackCreate(void)
myStackCreate:
push rbx
mov edi, 24
call malloc@PLT
mov rbx, rax
mov qword ptr [rbx + 8], 0  # head = 0, size = 0
mov dword ptr [rbx + 16], 10005  # cap
mov edi, 10005 * 4
call malloc@PLT
mov [rbx], rax
mov rax, rbx
pop rbx
ret

# void myStackPush(MyStack *obj, int x)
myStackPush:
mov eax, [rdi + 8]  # head
add eax, [rdi + 12]  # + size = 写入位置
cmp eax, [rdi + 16]
jb L_myStackPush__ok
sub eax, [rdi + 16]
L_myStackPush__ok:
mov rdx, [rdi]
mov [rdx + rax * 4], esi
inc dword ptr [rdi + 12]
ret

# 把队首元素挪到队尾，重复 size-1 次（内部使用）
rotate225:
mov ecx, [rdi + 12]  # size
dec ecx
jle L_rotate225__ret
mov rdx, [rdi]  # q
mov esi, [rdi + 8]  # head
mov r8d, [rdi + 16]  # cap
L_rotate225__rot:
mov r9d, [rdx + rsi * 4]  # 队首值
inc esi
cmp esi, r8d
jb L_rotate225__nh
xor esi, esi
L_rotate225__nh:
mov eax, esi
add eax, [rdi + 12]
dec eax  # 队尾空位 = (head + size - 1) 位置
cmp eax, r8d
jb L_rotate225__ok
sub eax, r8d
L_rotate225__ok:
mov [rdx + rax * 4], r9d
dec ecx
jnz L_rotate225__rot
mov [rdi + 8], esi  # head 前移
L_rotate225__ret:
ret

# int myStackPop(MyStack *obj)
myStackPop:
push rbx
mov rbx, rdi
call rotate225
mov eax, [rbx + 8]  # head
mov rdx, [rbx]
mov ecx, [rdx + rax * 4]  # 栈顶值
inc eax
cmp eax, [rbx + 16]
jb L_myStackPop__nh
xor eax, eax
L_myStackPop__nh:
mov [rbx + 8], eax
dec dword ptr [rbx + 12]
mov eax, ecx
pop rbx
ret

# int myStackTop(MyStack *obj) —— 直接读队尾（不做旋转，保证 top 幂等）
myStackTop:
mov eax, [rdi + 8]
add eax, [rdi + 12]
dec eax
cmp eax, [rdi + 16]
jb L_myStackTop__ok
sub eax, [rdi + 16]
L_myStackTop__ok:
mov rdx, [rdi]
mov eax, [rdx + rax * 4]
ret

# bool myStackEmpty(MyStack *obj)
myStackEmpty:
mov eax, [rdi + 12]
test eax, eax
sete al
movzx eax, al
ret

.section .note.GNU-stack,"",@progbits
