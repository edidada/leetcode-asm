.intel_syntax noprefix
# 341. Flatten Nested List Iterator
# NestedInteger 布局：isInteger 0、value 4、list 8、size 16
# 迭代器结构体：{ int *vals; int n; int idx; } —— vals 0、n 8、idx 12
# 创建时递归摊平到 vals 数组，之后 next/hasNext 均 O(1)。
.text
.globl nestedIteratorCreate
.globl nestedIteratorNext
.globl nestedIteratorHasNext

.extern malloc

# 内部：递归遍历。rdi = NestedInteger*, rsi = out[], rdx = &cnt
ni_walk:
push rbx
push r12
push r13
push r14
push r15
cmp dword ptr [rdi], 0
je L_ni_walk__nested
mov r15d, [rdx]  # cnt
mov eax, [rdi + 4]  # value
mov [rsi + r15 * 4], eax
inc r15d
mov [rdx], r15d
jmp L_ni_walk__ret
L_ni_walk__nested:
mov r14, rsi  # out
mov r15, rdx  # &cnt
mov r12, [rdi + 8]  # list
mov r13d, [rdi + 16]  # size
xor ebx, ebx
L_ni_walk__loop:
cmp ebx, r13d
jge L_ni_walk__ret
mov rdi, [r12 + rbx * 8]
mov rsi, r14
mov rdx, r15
call ni_walk
inc ebx
jmp L_ni_walk__loop
L_ni_walk__ret:
pop r15
pop r14
pop r13
pop r12
pop rbx
ret

# NestedIterator *nestedIteratorCreate(NestedInteger **nestedList, int nestedListSize)
nestedIteratorCreate:
push rbx
push r12
push r13
push r14
push r15
mov r12, rdi  # nestedList
mov r13d, esi  # size
mov edi, 16
call malloc@PLT
mov rbx, rax
mov edi, 80000  # 20000 个 int
call malloc@PLT
mov [rbx], rax
mov dword ptr [rbx + 8], 0
mov dword ptr [rbx + 12], 0
xor r14d, r14d
L_nestedIteratorCreate__loop:
cmp r14d, r13d
jge L_nestedIteratorCreate__done
mov rdi, [r12 + r14 * 8]
mov rsi, [rbx]
lea rdx, [rbx + 8]
call ni_walk
inc r14d
jmp L_nestedIteratorCreate__loop
L_nestedIteratorCreate__done:
mov rax, rbx
pop r15
pop r14
pop r13
pop r12
pop rbx
ret

# bool nestedIteratorHasNext(NestedIterator *obj)
nestedIteratorHasNext:
xor eax, eax
mov ecx, [rdi + 12]
cmp ecx, [rdi + 8]
setl al
ret

# int nestedIteratorNext(NestedIterator *obj)
nestedIteratorNext:
mov rax, [rdi]
mov ecx, [rdi + 12]
mov eax, [rax + rcx * 4]
inc dword ptr [rdi + 12]
ret

.section .note.GNU-stack,"",@progbits
