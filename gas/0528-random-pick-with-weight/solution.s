.intel_syntax noprefix
# 528. Random Pick with Weight
# 结构体：{ int *pre; int n; unsigned state; } —— pre 0、n 8、state 12
# 前缀和 + 二分：随机 r in [1, total]，找第一个 pre[i] >= r。
.text
.globl pickWeightCreate
.globl pickWeightPickIndex

.extern malloc

# Solution *solutionCreate(int *w, int wSize)
pickWeightCreate:
push rbx
push r12
push r13
mov r12, rdi  # w
mov r13d, esi  # n
mov edi, 16
call malloc@PLT
mov rbx, rax
mov [rbx + 8], r13d
mov dword ptr [rbx + 12], 0x9E3779B9
mov edi, r13d
shl edi, 2
call malloc@PLT
mov [rbx], rax
xor ecx, ecx  # i
xor edx, edx  # sum
L_pickWeightCreate__loop:
cmp ecx, r13d
jge L_pickWeightCreate__done
add edx, [r12 + rcx * 4]
mov [rax + rcx * 4], edx
inc ecx
jmp L_pickWeightCreate__loop
L_pickWeightCreate__done:
mov rax, rbx
pop r13
pop r12
pop rbx
ret

# int solutionPickIndex(Solution *obj)
pickWeightPickIndex:
mov r9, [rdi]  # pre
mov ecx, [rdi + 8]  # n
mov r8d, [rdi + 12]  # state
# xorshift32
mov eax, r8d
mov edx, eax
shl edx, 13
xor eax, edx
mov edx, eax
shr edx, 17
xor eax, edx
mov edx, eax
shl edx, 5
xor eax, edx
mov r8d, eax
mov [rdi + 12], r8d
# r = state % total + 1
xor edx, edx
mov r10d, [r9 + rcx * 4 - 4]  # total
div r10d
lea r10d, [rdx + 1]  # r
# lower_bound pre[i] >= r
xor esi, esi  # lo
dec ecx  # hi = n - 1
L_pickWeightPickIndex__bs:
cmp esi, ecx
jge L_pickWeightPickIndex__fin
lea eax, [esi + ecx]
shr eax, 1  # mid
cmp dword ptr [r9 + rax * 4], r10d
jge L_pickWeightPickIndex__go_left
lea esi, [rax + 1]
jmp L_pickWeightPickIndex__bs
L_pickWeightPickIndex__go_left:
mov ecx, eax
jmp L_pickWeightPickIndex__bs
L_pickWeightPickIndex__fin:
mov eax, esi
ret

.section .note.GNU-stack,"",@progbits
