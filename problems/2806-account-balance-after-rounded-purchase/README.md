# 2806. Account Balance After Rounded Purchase

[LeetCode](https://leetcode.com/problems/account-balance-after-rounded-purchase/)

## 思路

把消费金额四舍五入到最接近的 10：加 5 后整除 10 再乘 10。初始余额为 100，减去取整后的金额即为答案。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
