.intel_syntax noprefix
# 295. Find Median from Data Stream
# 结构体：{ int *lo; int *hi; int nlo; int nhi; } —— lo 0、hi 8、nlo 16、nhi 20
# lo 为最大堆（存较小一半），hi 为最小堆（存较大一半）；
# 维持 nlo == nhi 或 nlo == nhi + 1，中位数取 lo[0] 或 (lo[0]+hi[0])/2。
.text
.globl medianFinderCreate
.globl medianFinderAddNum
.globl medianFinderFindMedian

.extern malloc
.extern calloc

# --- 内部最大堆：rdi=arr, esi=size, edx=val -> eax=new size ---
mf_push_max:
mov [rdi + rsi * 4], edx
mov ecx, esi
L_mf_push_max__up:
test ecx, ecx
jz L_mf_push_max__end
lea r8d, [rcx - 1]
shr r8d, 1
mov r9d, [rdi + r8 * 4]
mov r10d, [rdi + rcx * 4]
cmp r10d, r9d
jle L_mf_push_max__end
mov [rdi + r8 * 4], r10d
mov [rdi + rcx * 4], r9d
mov ecx, r8d
jmp L_mf_push_max__up
L_mf_push_max__end:
lea eax, [rsi + 1]
ret

# --- 内部最大堆弹出：rdi=arr, esi=size -> eax=val, edx=new size ---
mf_pop_max:
mov eax, [rdi]
dec esi
mov edx, esi
test esi, esi
jz L_mf_pop_max__done
mov r8d, [rdi + rsi * 4]
xor ecx, ecx
L_mf_pop_max__down:
lea r9d, [rcx * 2 + 1]
cmp r9d, esi
jge L_mf_pop_max__place
lea r10d, [r9d + 1]
cmp r10d, esi
jge L_mf_pop_max__noright
mov r11d, [rdi + r10 * 4]
cmp r11d, [rdi + r9 * 4]
jle L_mf_pop_max__noright
mov r9d, r10d
L_mf_pop_max__noright:
mov r11d, [rdi + r9 * 4]
cmp r8d, r11d
jge L_mf_pop_max__place
mov [rdi + rcx * 4], r11d
mov ecx, r9d
jmp L_mf_pop_max__down
L_mf_pop_max__place:
mov [rdi + rcx * 4], r8d
L_mf_pop_max__done:
ret

# --- 内部最小堆：rdi=arr, esi=size, edx=val -> eax=new size ---
mf_push_min:
mov [rdi + rsi * 4], edx
mov ecx, esi
L_mf_push_min__up:
test ecx, ecx
jz L_mf_push_min__end
lea r8d, [rcx - 1]
shr r8d, 1
mov r9d, [rdi + r8 * 4]
mov r10d, [rdi + rcx * 4]
cmp r10d, r9d
jge L_mf_push_min__end
mov [rdi + r8 * 4], r10d
mov [rdi + rcx * 4], r9d
mov ecx, r8d
jmp L_mf_push_min__up
L_mf_push_min__end:
lea eax, [rsi + 1]
ret

# --- 内部最小堆弹出：rdi=arr, esi=size -> eax=val, edx=new size ---
mf_pop_min:
mov eax, [rdi]
dec esi
mov edx, esi
test esi, esi
jz L_mf_pop_min__done
mov r8d, [rdi + rsi * 4]
xor ecx, ecx
L_mf_pop_min__down:
lea r9d, [rcx * 2 + 1]
cmp r9d, esi
jge L_mf_pop_min__place
lea r10d, [r9d + 1]
cmp r10d, esi
jge L_mf_pop_min__noright
mov r11d, [rdi + r10 * 4]
cmp r11d, [rdi + r9 * 4]
jge L_mf_pop_min__noright
mov r9d, r10d
L_mf_pop_min__noright:
mov r11d, [rdi + r9 * 4]
cmp r8d, r11d
jle L_mf_pop_min__place
mov [rdi + rcx * 4], r11d
mov ecx, r9d
jmp L_mf_pop_min__down
L_mf_pop_min__place:
mov [rdi + rcx * 4], r8d
L_mf_pop_min__done:
ret

# MedianFinder *medianFinderCreate(void)
medianFinderCreate:
push rbx
push r12
sub rsp, 8
mov edi, 1
mov esi, 24
call calloc@PLT
mov rbx, rax
mov edi, 262144  # 65536 个 int，足够 5*10^4 次插入
call malloc@PLT
mov [rbx], rax
mov edi, 262144
call malloc@PLT
mov [rbx + 8], rax
mov rax, rbx
add rsp, 8
pop r12
pop rbx
ret

# void medianFinderAddNum(MedianFinder *obj, int num)
medianFinderAddNum:
push rbx
push r12
sub rsp, 8
mov rbx, rdi
mov r12d, esi
# 1) num 入 lo（最大堆）
mov rdi, [rbx]
mov esi, [rbx + 16]
mov edx, r12d
call mf_push_max
mov [rbx + 16], eax
# 2) lo 堆顶弹出，压入 hi（最小堆）
mov rdi, [rbx]
mov esi, [rbx + 16]
call mf_pop_max  # eax = val, edx = new nlo
mov [rbx + 16], edx
mov edx, eax
mov rdi, [rbx + 8]
mov esi, [rbx + 20]
call mf_push_min
mov [rbx + 20], eax
# 3) 若 nhi > nlo，把 hi 堆顶挪回 lo
mov eax, [rbx + 20]
cmp eax, [rbx + 16]
jle L_medianFinderAddNum__done
mov rdi, [rbx + 8]
mov esi, [rbx + 20]
call mf_pop_min  # eax = val, edx = new nhi
mov [rbx + 20], edx
mov edx, eax
mov rdi, [rbx]
mov esi, [rbx + 16]
call mf_push_max
mov [rbx + 16], eax
L_medianFinderAddNum__done:
add rsp, 8
pop r12
pop rbx
ret

# double medianFinderFindMedian(MedianFinder *obj)
medianFinderFindMedian:
mov eax, [rdi + 16]
cmp eax, [rdi + 20]
jle L_medianFinderFindMedian__even
mov rax, [rdi]
cvtsi2sd xmm0, dword ptr [rax]
ret
L_medianFinderFindMedian__even:
mov rax, [rdi]
mov rdx, [rdi + 8]
mov eax, [rax]
add eax, [rdx]
cvtsi2sd xmm0, eax
mov rax, 0x3FE0000000000000  # 0.5
movq xmm1, rax
mulsd xmm0, xmm1
ret

.section .note.GNU-stack,"",@progbits
