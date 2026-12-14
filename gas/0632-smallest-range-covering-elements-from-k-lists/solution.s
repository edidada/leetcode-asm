.intel_syntax noprefix
# 632. Smallest Range Covering Elements from K Lists
# int *smallestRange(int **nums, int numsSize, int *numsColSize, int *returnSize)
# 把所有元素按 (值, 所属列表) 打包成 8 字节记录，整体排序后做滑动窗口：
# 窗口内覆盖全部 k 个列表时更新最优区间，随后从左侧逐个弹出直到不再全覆盖。
.text
.globl smallestRange

.extern qsort
.extern memset

# int cmp632(const void *a, const void *b) —— 只比较记录里的值
cmp632:
mov eax, [rdi]
mov edx, [rsi]
sub eax, edx
ret

smallestRange:
push rbp
mov rbp, rsp
push rbx
push r12
push r13
push r14
push r15
sub rsp, 56
mov [rsp + 0], rcx  # returnSize
mov [rsp + 40], rdi  # nums
mov [rsp + 48], rdx  # numsColSize
mov r14d, esi  # k

lea rbx, [rip+rec632]
xor r12d, r12d  # 记录数
xor ecx, ecx  # 列表下标
L_smallestRange__fill_outer:
cmp ecx, r14d
jge L_smallestRange__fill_done
mov rax, [rsp + 40]
mov rsi, [rax + rcx * 8]  # nums[list]
mov rax, [rsp + 48]
mov r9d, [rax + rcx * 4]  # 该列表长度
xor edx, edx
L_smallestRange__fill_inner:
cmp edx, r9d
jge L_smallestRange__next_list
mov eax, [rsi + rdx * 4]
mov r10d, r12d
mov [rbx + r10 * 8], eax  # 值
mov [rbx + r10 * 8 + 4], ecx  # 所属列表
inc r12d
inc edx
jmp L_smallestRange__fill_inner
L_smallestRange__next_list:
inc ecx
jmp L_smallestRange__fill_outer
L_smallestRange__fill_done:

lea rdi, [rip+rec632]
mov esi, r12d
mov edx, 8
lea rcx, [rip+cmp632]
call qsort@PLT

lea r13, [rip+cnt632]
lea rdi, [rip+cnt632]
xor esi, esi
mov edx, 1005 * 4
call memset@PLT

mov dword ptr [rsp + 32], 0  # i
mov dword ptr [rsp + 8], 0  # j
xor r9d, r9d  # have
mov dword ptr [rsp + 24], 0x7fffffff  # best
mov dword ptr [rsp + 20], 0  # bestL
mov dword ptr [rsp + 16], 0  # bestR
L_smallestRange__window:
mov r10d, [rsp + 8]
cmp r10d, r12d
jge L_smallestRange__finish
mov ecx, [rbx + r10 * 8 + 4]  # 新进入窗口的列表
mov eax, [r13 + rcx * 4]
test eax, eax
jnz L_smallestRange__no_new_list
inc r9d
L_smallestRange__no_new_list:
inc eax
mov [r13 + rcx * 4], eax  # cnt[list] = eax

cmp r9d, r14d
jne L_smallestRange__advance
L_smallestRange__shrink:
mov r11d, [rsp + 32]  # i
mov eax, [rbx + r11 * 8]  # 左端值
mov edx, [rbx + r10 * 8]  # 右端值
sub edx, eax  # diff
cmp edx, [rsp + 24]
jge L_smallestRange__shrink_pop
mov [rsp + 24], edx
mov [rsp + 20], eax
mov edx, [rbx + r10 * 8]
mov [rsp + 16], edx
L_smallestRange__shrink_pop:
mov ecx, [rbx + r11 * 8 + 4]
dec dword ptr [r13 + rcx * 4]
inc r11d
mov [rsp + 32], r11d
cmp dword ptr [r13 + rcx * 4], 0
jne L_smallestRange__shrink
dec r9d
L_smallestRange__advance:
inc r10d
mov [rsp + 8], r10d
jmp L_smallestRange__window

L_smallestRange__finish:
lea rax, [rip+ans632]
mov ecx, [rsp + 20]
mov [rax], ecx
mov ecx, [rsp + 16]
mov [rax + 4], ecx
mov rdi, [rsp + 0]
mov dword ptr [rdi], 2
add rsp, 56
pop r15
pop r14
pop r13
pop r12
pop rbx
pop rbp
ret

.bss
.balign 8
rec632: .zero 3200040
.balign 8
cnt632: .zero 4020
.balign 8
ans632: .zero 8

.section .note.GNU-stack,"",@progbits

