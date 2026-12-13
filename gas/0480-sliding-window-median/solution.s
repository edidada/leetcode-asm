.intel_syntax noprefix
# LeetCode 480. Sliding Window Median

.section .rodata
.balign 8
two480: .quad 0x4000000000000000
.bss
.balign 8
w480: .zero 400020
.balign 8
res480: .zero 800040
.text
.globl medianSlidingWindow
.extern qsort

cmp480:
mov eax, [rdi]
mov ecx, [rsi]
cmp eax, ecx
jl L_cmp480__lt
jg L_cmp480__gt
xor eax, eax
ret
L_cmp480__lt:
mov eax, -1
ret
L_cmp480__gt:
mov eax, 1
ret

# double *medianSlidingWindow(int *nums, int numsSize, int k, int *returnSize)
medianSlidingWindow:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov rbx, rdi  # nums
mov r12, rcx  # returnSize
mov ebp, edx  # k
mov r14d, esi
sub r14d, edx  # n - k
xor r13d, r13d  # 窗口起点
lea r15, [rip+res480]
L_medianSlidingWindow__outer:
cmp r13d, r14d
jg L_medianSlidingWindow__done
# 复制窗口
lea rdi, [rip+w480]
xor ecx, ecx
L_medianSlidingWindow__cp:
cmp ecx, ebp
jge L_medianSlidingWindow__cpd
lea eax, [r13 + rcx]
movsxd rdx, eax
mov eax, [rbx + rdx*4]
mov [rdi + rcx*4], eax
inc ecx
jmp L_medianSlidingWindow__cp
L_medianSlidingWindow__cpd:
lea rdi, [rip+w480]
movsxd rsi, ebp
mov edx, 4
lea rcx, [rip+cmp480]
call qsort@PLT
lea rdi, [rip+w480]
mov eax, ebp
sar eax, 1
test ebp, 1
jz L_medianSlidingWindow__even
movsxd rax, eax
mov ecx, [rdi + rax*4]
cvtsi2sd xmm0, ecx
jmp L_medianSlidingWindow__store
L_medianSlidingWindow__even:
movsxd rax, eax
mov ecx, [rdi + rax*4 - 4]
mov edx, [rdi + rax*4]
movsxd rcx, ecx
movsxd rdx, edx
add rcx, rdx
cvtsi2sd xmm0, rcx
divsd xmm0, [rip+two480]
L_medianSlidingWindow__store:
movsd [r15 + r13*8], xmm0
inc r13d
jmp L_medianSlidingWindow__outer
L_medianSlidingWindow__done:
lea eax, [r14 + 1]
mov [r12], eax
lea rax, [rip+res480]
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
