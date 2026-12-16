.intel_syntax noprefix
# 622. Design Circular Queue
# 结构体：{ int *a; int k; int head; int size; } —— a 0、k 8、head 12、size 16
.text
.globl myCircularQueueCreate
.globl myCircularQueueEnQueue
.globl myCircularQueueDeQueue
.globl myCircularQueueFront
.globl myCircularQueueRear
.globl myCircularQueueIsEmpty
.globl myCircularQueueIsFull

.extern calloc
.extern malloc

# MyCircularQueue *myCircularQueueCreate(int k)
myCircularQueueCreate:
push rbx
push r12
sub rsp, 8
mov r12d, edi
mov edi, 1
mov esi, 24
call calloc@PLT
mov rbx, rax
mov [rbx + 8], r12d  # k
mov edi, r12d
shl edi, 2
call malloc@PLT
mov [rbx], rax
mov rax, rbx
add rsp, 8
pop r12
pop rbx
ret

# bool myCircularQueueEnQueue(MyCircularQueue *obj, int value)
myCircularQueueEnQueue:
mov eax, [rdi + 16]  # size
cmp eax, [rdi + 8]
jge L_myCircularQueueEnQueue__fail
mov eax, [rdi + 16]
add eax, [rdi + 12]  # head + size
xor edx, edx
mov r8d, [rdi + 8]  # k
div r8d  # 余数在 edx
mov r9, [rdi]
mov [r9 + rdx * 4], esi
inc dword ptr [rdi + 16]
mov eax, 1
ret
L_myCircularQueueEnQueue__fail:
xor eax, eax
ret

# bool myCircularQueueDeQueue(MyCircularQueue *obj)
myCircularQueueDeQueue:
mov eax, [rdi + 16]
test eax, eax
jle L_myCircularQueueDeQueue__fail
mov ecx, [rdi + 12]
inc ecx
cmp ecx, [rdi + 8]
jl L_myCircularQueueDeQueue__set
xor ecx, ecx
L_myCircularQueueDeQueue__set:
mov [rdi + 12], ecx
dec dword ptr [rdi + 16]
mov eax, 1
ret
L_myCircularQueueDeQueue__fail:
xor eax, eax
ret

# int myCircularQueueFront(MyCircularQueue *obj)
myCircularQueueFront:
mov eax, [rdi + 16]
test eax, eax
jle L_myCircularQueueFront__none
mov rax, [rdi]
mov ecx, [rdi + 12]
mov eax, [rax + rcx * 4]
ret
L_myCircularQueueFront__none:
mov eax, -1
ret

# int myCircularQueueRear(MyCircularQueue *obj)
myCircularQueueRear:
mov eax, [rdi + 16]
test eax, eax
jle L_myCircularQueueRear__none
add eax, [rdi + 12]
dec eax
xor edx, edx
mov ecx, [rdi + 8]
div ecx
mov rax, [rdi]
mov eax, [rax + rdx * 4]
ret
L_myCircularQueueRear__none:
mov eax, -1
ret

# bool myCircularQueueIsEmpty(MyCircularQueue *obj)
myCircularQueueIsEmpty:
xor eax, eax
cmp dword ptr [rdi + 16], 0
sete al
ret

# bool myCircularQueueIsFull(MyCircularQueue *obj)
myCircularQueueIsFull:
xor eax, eax
mov ecx, [rdi + 16]
cmp ecx, [rdi + 8]
sete al
ret

.section .note.GNU-stack,"",@progbits
