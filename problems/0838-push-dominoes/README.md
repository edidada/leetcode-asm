# 838. Push Dominoes

[LeetCode](https://leetcode.com/problems/push-dominoes/)

## 思路

两次扫描：从左往右记录“向右的推力”`R[i]`（遇到 `R` 置为 n，遇到 `L` 清零，否则递减）；再从右往左记录“向左的推力”`L[i]`。比较两者大小即可决定每格最终倒向。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
