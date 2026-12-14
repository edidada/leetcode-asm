.intel_syntax noprefix
# LeetCode 719. Find K-th Smallest Pair Distance

.text
.globl smallestDistancePair
.extern qsort

cmp719:
mov eax, [rdi]
mov edx, [rsi]
cmp eax, edx
jl L_cmp719__lt
jg L_cmp719__gt
xor eax, eax
ret
L_cmp719__lt:
mov eax, -1
ret
L_cmp719__gt:
mov eax, 1
ret

# cnt719(rdi = nums, esi = n, edx = mid) -> eax = 距离 <= mid 的对数
cnt719:
xor r11d, r11d
xor r8d, r8d
xor r9d, r9d
L_cnt719__j:
cmp r9d, esi
jge L_cnt719__d
movsxd r10, r9d
mov ecx, [rdi+r10*4]
movsxd rax, r8d
sub ecx, [rdi+rax*4]
L_cnt719__w:
cmp ecx, edx
jle L_cnt719__w2
inc r8d
movsxd r10, r9d
mov ecx, [rdi+r10*4]
movsxd rax, r8d
sub ecx, [rdi+rax*4]
jmp L_cnt719__w
L_cnt719__w2:
mov eax, r9d
sub eax, r8d
add r11d, eax
inc r9d
jmp L_cnt719__j
L_cnt719__d:
mov eax, r11d
ret

# smallestDistancePair(rdi = nums, esi = n, edx = k) -> eax
smallestDistancePair:
push rbx
push rbp
push r12
push r13
push r14
sub rsp, 24
mov r12, rdi
mov r13d, esi
mov r14d, edx
mov rdi, r12
movsxd rsi, r13d
mov edx, 4
lea rcx, [rip+cmp719]
call qsort@PLT
xor ebx, ebx
mov eax, r13d
dec eax
cdqe
mov ebp, [r12+rax*4]
mov eax, [r12]
sub ebp, eax
L_smallestDistancePair__b:
cmp ebx, ebp
jge L_smallestDistancePair__d
mov eax, ebx
add eax, ebp
shr eax, 1
mov [rsp], eax
mov rdi, r12
mov esi, r13d
mov edx, eax
call cnt719
cmp eax, r14d
jge L_smallestDistancePair__hi
mov eax, [rsp]
inc eax
mov ebx, eax
jmp L_smallestDistancePair__b
L_smallestDistancePair__hi:
mov ebp, [rsp]
jmp L_smallestDistancePair__b
L_smallestDistancePair__d:
mov eax, ebx
add rsp, 24
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
