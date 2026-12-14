.intel_syntax noprefix
# 857. Minimum Cost to Hire K Workers
# double mincostToHireWorkers(int *quality, int qualitySize, int *wage, int wageSize, int k)
# 按 wage/quality 升序排序（交叉相乘比较避免浮点），维护大小为 k 的 quality 最大堆：
# 当前工人是已考察区间里比值最大的，用它当基准，花费 = 前 k 大 quality 之和 * 它的 wage/quality。
.text
.globl mincostToHireWorkers

.extern qsort

# int cmp857(const void *a, const void *b) —— a.w * b.q 与 b.w * a.q 比较
cmp857:
movsxd rax, dword ptr [rdi + 4]
movsxd rcx, dword ptr [rsi]
imul rax, rcx
movsxd rdx, dword ptr [rsi + 4]
movsxd rcx, dword ptr [rdi]
imul rdx, rcx
cmp rax, rdx
jl L_cmp857__lt
jg L_cmp857__gt
xor eax, eax
ret
L_cmp857__lt:
mov eax, -1
ret
L_cmp857__gt:
mov eax, 1
ret

mincostToHireWorkers:
push rbp
mov rbp, rsp
push rbx
push r12
push r13
push r14
push r15
sub rsp, 40
mov [rsp + 8], rdi  # quality
mov [rsp + 16], rdx  # wage
mov [rsp + 24], esi  # n
mov r14d, r8d  # k（第 5 个参数，wageSize 未使用）

lea rbx, [rip+ww857]
xor ecx, ecx
L_mincostToHireWorkers__build:
cmp ecx, [rsp + 24]
jge L_mincostToHireWorkers__built
mov rax, [rsp + 8]
mov edx, [rax + rcx * 4]
mov [rbx + rcx * 8], edx
mov rax, [rsp + 16]
mov edx, [rax + rcx * 4]
mov [rbx + rcx * 8 + 4], edx
inc ecx
jmp L_mincostToHireWorkers__build
L_mincostToHireWorkers__built:
lea rdi, [rip+ww857]
mov esi, [rsp + 24]
mov edx, 8
lea rcx, [rip+cmp857]
call qsort@PLT

lea r12, [rip+heap857]
xor r13d, r13d  # 堆大小
xor r15d, r15d  # quality 之和
mov rax, 0x7fefffffffffffff  # 最大双精度位模式
mov [rip+ans857], rax
mov dword ptr [rsp + 0], 0  # i
L_mincostToHireWorkers__loop:
mov ecx, [rsp + 0]
cmp ecx, [rsp + 24]
jge L_mincostToHireWorkers__done
mov r8d, [rbx + rcx * 8]  # q
mov r9d, [rbx + rcx * 8 + 4]  # w

mov eax, r13d  # 入堆位置
mov [r12 + rax * 4], r8d
inc r13d
L_mincostToHireWorkers__sift_up:
test eax, eax
jz L_mincostToHireWorkers__push_done
mov edx, eax
shr edx, 1  # 父节点
mov esi, [r12 + rdx * 4]
cmp esi, r8d
jge L_mincostToHireWorkers__push_done
mov [r12 + rax * 4], esi
mov [r12 + rdx * 4], r8d
mov eax, edx
jmp L_mincostToHireWorkers__sift_up
L_mincostToHireWorkers__push_done:
movsxd rax, r8d
add r15, rax
cmp r13d, r14d
jle L_mincostToHireWorkers__check
mov r11d, [r12]  # 堆顶（最大 quality）
movsxd rax, r11d
sub r15, rax
dec r13d
mov r10d, [r12 + r13 * 4]  # 末尾元素上提
mov [r12], r10d
xor eax, eax
L_mincostToHireWorkers__sift_down:
lea edx, [rax + rax + 1]
cmp edx, r13d
jge L_mincostToHireWorkers__sd_done
lea esi, [rdx + 1]
cmp esi, r13d
jge L_mincostToHireWorkers__sd_cmp
mov edi, [r12 + rdx * 4]
cmp edi, [r12 + rsi * 4]
jge L_mincostToHireWorkers__sd_cmp
mov edx, esi
L_mincostToHireWorkers__sd_cmp:
mov edi, [r12 + rdx * 4]
cmp edi, r10d
jle L_mincostToHireWorkers__sd_done
mov [r12 + rax * 4], edi
mov [r12 + rdx * 4], r10d
mov eax, edx
jmp L_mincostToHireWorkers__sift_down
L_mincostToHireWorkers__sd_done:
L_mincostToHireWorkers__check:
cmp r13d, r14d
jne L_mincostToHireWorkers__next
cvtsi2sd xmm0, r15
cvtsi2sd xmm1, r9
mulsd xmm0, xmm1
cvtsi2sd xmm2, r8
divsd xmm0, xmm2
comisd xmm0, [rip+ans857]
jae L_mincostToHireWorkers__next
movsd [rip+ans857], xmm0
L_mincostToHireWorkers__next:
inc dword ptr [rsp + 0]
jmp L_mincostToHireWorkers__loop

L_mincostToHireWorkers__done:
movsd xmm0, [rip+ans857]
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbx
pop rbp
ret

.bss
.balign 8
ww857: .zero 80040
.balign 8
heap857: .zero 40020
.balign 8
ans857: .zero 8

.section .note.GNU-stack,"",@progbits

