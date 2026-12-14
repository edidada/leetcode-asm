.intel_syntax noprefix
# 155. Min Stack
# 结构体：{ int *vals; int *mins; int n; } —— vals 0、mins 8、n 16
# 每次 push 同步记录「到目前为止的最小值」，getMin 直接取栈顶的 mins。
.text
.globl minStackCreate
.globl minStackPush
.globl minStackPop
.globl minStackTop
.globl minStackGetMin

.extern malloc

# MinStack *minStackCreate(void)
minStackCreate:
push rbx
mov edi, 24
call malloc@PLT
mov rbx, rax
mov qword ptr [rbx + 16], 0  # n = 0
mov edi, 10005 * 4
call malloc@PLT
mov [rbx + 0], rax  # vals
mov edi, 10005 * 4
call malloc@PLT
mov [rbx + 8], rax  # mins
mov rax, rbx
pop rbx
ret

# void minStackPush(MinStack *obj, int val)
minStackPush:
mov ecx, [rdi + 16]  # n
mov rax, [rdi + 0]
mov [rax + rcx * 4], esi
mov rdx, [rdi + 8]
test ecx, ecx
jz L_minStackPush__first
mov eax, [rdx + rcx * 4 - 4]  # 之前的最小值
cmp esi, eax
jl L_minStackPush__smaller
mov [rdx + rcx * 4], eax
jmp L_minStackPush__bump
L_minStackPush__smaller:
mov [rdx + rcx * 4], esi
jmp L_minStackPush__bump
L_minStackPush__first:
mov [rdx + rcx * 4], esi
L_minStackPush__bump:
inc ecx
mov [rdi + 16], ecx
ret

# void minStackPop(MinStack *obj)
minStackPop:
dec dword ptr [rdi + 16]
ret

# int minStackTop(MinStack *obj)
minStackTop:
mov ecx, [rdi + 16]
mov rax, [rdi + 0]
mov eax, [rax + rcx * 4 - 4]
ret

# int minStackGetMin(MinStack *obj)
minStackGetMin:
mov ecx, [rdi + 16]
mov rax, [rdi + 8]
mov eax, [rax + rcx * 4 - 4]
ret

.section .note.GNU-stack,"",@progbits

