.intel_syntax noprefix
# 707. Design Linked List
# 结构体：{ int *buf; int cap; int size; } —— buf 0、cap 8、size 12
# 用可扩容的 int 数组模拟链表：插入/删除原地搬移元素。
.text
.globl myLinkedListCreate
.globl myLinkedListGet
.globl myLinkedListAddAtHead
.globl myLinkedListAddAtTail
.globl myLinkedListAddAtIndex
.globl myLinkedListDeleteAtIndex

.extern calloc
.extern malloc
.extern realloc

# 内部：容量不足时翻倍。rdi = obj。可能调用 realloc，需按调用约定使用。
ensure707:
mov eax, [rdi + 12]
cmp eax, [rdi + 8]
jl L_ensure707__ok
push rbx
mov rbx, rdi
mov esi, [rbx + 8]
shl esi, 1
mov [rbx + 8], esi
mov rdi, [rbx]
shl esi, 2
call realloc@PLT
mov [rbx], rax
pop rbx
L_ensure707__ok:
ret

# MyLinkedList *myLinkedListCreate(void)
myLinkedListCreate:
push rbx
mov edi, 1
mov esi, 16
call calloc@PLT
mov rbx, rax
mov edi, 64
call malloc@PLT
mov [rbx], rax
mov dword ptr [rbx + 8], 16
mov dword ptr [rbx + 12], 0
mov rax, rbx
pop rbx
ret

# int myLinkedListGet(MyLinkedList *obj, int index)
myLinkedListGet:
mov eax, [rdi + 12]
cmp esi, eax
jge L_myLinkedListGet__bad
test esi, esi
js L_myLinkedListGet__bad
mov rax, [rdi]
mov eax, [rax + rsi * 4]
ret
L_myLinkedListGet__bad:
mov eax, -1
ret

# void myLinkedListAddAtHead(MyLinkedList *obj, int val)
myLinkedListAddAtHead:
push rbx
push r12
sub rsp, 8
mov rbx, rdi
mov r12d, esi
call ensure707
mov rax, [rbx]
mov ecx, [rbx + 12]  # size
L_myLinkedListAddAtHead__shift:
test ecx, ecx
jle L_myLinkedListAddAtHead__put
mov edx, [rax + rcx * 4 - 4]
mov [rax + rcx * 4], edx
dec ecx
jmp L_myLinkedListAddAtHead__shift
L_myLinkedListAddAtHead__put:
mov [rax], r12d
inc dword ptr [rbx + 12]
add rsp, 8
pop r12
pop rbx
ret

# void myLinkedListAddAtTail(MyLinkedList *obj, int val)
myLinkedListAddAtTail:
push rbx
push r12
sub rsp, 8
mov rbx, rdi
mov r12d, esi
call ensure707
mov rax, [rbx]
mov ecx, [rbx + 12]
mov [rax + rcx * 4], r12d
inc dword ptr [rbx + 12]
add rsp, 8
pop r12
pop rbx
ret

# void myLinkedListAddAtIndex(MyLinkedList *obj, int index, int val)
myLinkedListAddAtIndex:
push rbx
push r12
push r13
mov rbx, rdi
mov r12d, esi  # index
mov r13d, edx  # val
mov eax, [rbx + 12]
cmp r12d, eax
jg L_myLinkedListAddAtIndex__done  # index > size 不插入
test r12d, r12d
jns L_myLinkedListAddAtIndex__nonneg
xor r12d, r12d
L_myLinkedListAddAtIndex__nonneg:
call ensure707
mov rax, [rbx]
mov ecx, [rbx + 12]  # size
L_myLinkedListAddAtIndex__shift:
cmp ecx, r12d
jle L_myLinkedListAddAtIndex__put
mov edx, [rax + rcx * 4 - 4]
mov [rax + rcx * 4], edx
dec ecx
jmp L_myLinkedListAddAtIndex__shift
L_myLinkedListAddAtIndex__put:
mov [rax + r12 * 4], r13d
inc dword ptr [rbx + 12]
L_myLinkedListAddAtIndex__done:
pop r13
pop r12
pop rbx
ret

# void myLinkedListDeleteAtIndex(MyLinkedList *obj, int index)
myLinkedListDeleteAtIndex:
mov eax, [rdi + 12]
cmp esi, eax
jge L_myLinkedListDeleteAtIndex__done
test esi, esi
js L_myLinkedListDeleteAtIndex__done
mov rax, [rdi]
mov ecx, esi
L_myLinkedListDeleteAtIndex__shift:
lea edx, [ecx + 1]
cmp edx, [rdi + 12]
jge L_myLinkedListDeleteAtIndex__dec
mov r8d, [rax + rcx * 4 + 4]
mov [rax + rcx * 4], r8d
inc ecx
jmp L_myLinkedListDeleteAtIndex__shift
L_myLinkedListDeleteAtIndex__dec:
dec dword ptr [rdi + 12]
L_myLinkedListDeleteAtIndex__done:
ret

.section .note.GNU-stack,"",@progbits
