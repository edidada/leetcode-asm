.intel_syntax noprefix
# 641. Design Circular Deque
# 结构体：{ int *a; int k; int head; int size; } —— a 0、k 8、head 12、size 16
.text
.globl myCircularDequeCreate
.globl myCircularDequeInsertFront
.globl myCircularDequeInsertLast
.globl myCircularDequeDeleteFront
.globl myCircularDequeDeleteLast
.globl myCircularDequeGetFront
.globl myCircularDequeGetRear
.globl myCircularDequeIsEmpty
.globl myCircularDequeIsFull

.extern calloc
.extern malloc

# MyCircularDeque *myCircularDequeCreate(int k)
myCircularDequeCreate:
push rbx
push r12
sub rsp, 8
mov r12d, edi
mov edi, 1
mov esi, 24
call calloc@PLT
mov rbx, rax
mov [rbx + 8], r12d
mov edi, r12d
shl edi, 2
call malloc@PLT
mov [rbx], rax
mov rax, rbx
add rsp, 8
pop r12
pop rbx
ret

# bool myCircularDequeInsertFront(MyCircularDeque *obj, int value)
myCircularDequeInsertFront:
mov eax, [rdi + 16]
cmp eax, [rdi + 8]
jge L_myCircularDequeInsertFront__fail
mov ecx, [rdi + 12]
dec ecx
test ecx, ecx
jns L_myCircularDequeInsertFront__ok
mov ecx, [rdi + 8]
dec ecx
L_myCircularDequeInsertFront__ok:
mov [rdi + 12], ecx
mov rax, [rdi]
mov [rax + rcx * 4], esi
inc dword ptr [rdi + 16]
mov eax, 1
ret
L_myCircularDequeInsertFront__fail:
xor eax, eax
ret

# bool myCircularDequeInsertLast(MyCircularDeque *obj, int value)
myCircularDequeInsertLast:
mov eax, [rdi + 16]
cmp eax, [rdi + 8]
jge L_myCircularDequeInsertLast__fail
add eax, [rdi + 12]
xor edx, edx
mov r8d, [rdi + 8]
div r8d
mov rax, [rdi]
mov [rax + rdx * 4], esi
inc dword ptr [rdi + 16]
mov eax, 1
ret
L_myCircularDequeInsertLast__fail:
xor eax, eax
ret

# bool myCircularDequeDeleteFront(MyCircularDeque *obj)
myCircularDequeDeleteFront:
mov eax, [rdi + 16]
test eax, eax
jle L_myCircularDequeDeleteFront__fail
mov ecx, [rdi + 12]
inc ecx
cmp ecx, [rdi + 8]
jl L_myCircularDequeDeleteFront__set
xor ecx, ecx
L_myCircularDequeDeleteFront__set:
mov [rdi + 12], ecx
dec dword ptr [rdi + 16]
mov eax, 1
ret
L_myCircularDequeDeleteFront__fail:
xor eax, eax
ret

# bool myCircularDequeDeleteLast(MyCircularDeque *obj)
myCircularDequeDeleteLast:
mov eax, [rdi + 16]
test eax, eax
jle L_myCircularDequeDeleteLast__fail
dec dword ptr [rdi + 16]
mov eax, 1
ret
L_myCircularDequeDeleteLast__fail:
xor eax, eax
ret

# int myCircularDequeGetFront(MyCircularDeque *obj)
myCircularDequeGetFront:
mov eax, [rdi + 16]
test eax, eax
jle L_myCircularDequeGetFront__none
mov rax, [rdi]
mov ecx, [rdi + 12]
mov eax, [rax + rcx * 4]
ret
L_myCircularDequeGetFront__none:
mov eax, -1
ret

# int myCircularDequeGetRear(MyCircularDeque *obj)
myCircularDequeGetRear:
mov eax, [rdi + 16]
test eax, eax
jle L_myCircularDequeGetRear__none
add eax, [rdi + 12]
dec eax
xor edx, edx
mov ecx, [rdi + 8]
div ecx
mov rax, [rdi]
mov eax, [rax + rdx * 4]
ret
L_myCircularDequeGetRear__none:
mov eax, -1
ret

# bool myCircularDequeIsEmpty(MyCircularDeque *obj)
myCircularDequeIsEmpty:
xor eax, eax
cmp dword ptr [rdi + 16], 0
sete al
ret

# bool myCircularDequeIsFull(MyCircularDeque *obj)
myCircularDequeIsFull:
xor eax, eax
mov ecx, [rdi + 16]
cmp ecx, [rdi + 8]
sete al
ret

.section .note.GNU-stack,"",@progbits
