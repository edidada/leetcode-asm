# 2122. Recover the Original Array

[LeetCode](https://leetcode.com/problems/recover-the-original-array/)

## 思路

排序后，最小值一定是某个 `arr[i] - k`，因此候选的 `2k` 只能是 `nums[i] - nums[0]`，且必须为正偶数。

固定 `k` 后从小到大扫描：用队列保存尚未配对的 `lower` 值。若最小待配对值 `x + 2k` 等于当前值就配对，答案写入 `x + k`；若小于当前值说明无法配对，候选无效；否则当前值入队作为新的 `lower`。队列最终为空且恰好配出 `n/2` 对即为合法答案。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
