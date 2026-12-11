# 2806. Account Balance After Rounded Purchase（GAS 版）

[LeetCode](https://leetcode.com/problems/account-balance-after-rounded-purchase/)

## 思路

把消费金额四舍五入到最接近的 10：加 5 后整除 10 再乘 10。初始余额为 100，减去取整后的金额即为答案。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

