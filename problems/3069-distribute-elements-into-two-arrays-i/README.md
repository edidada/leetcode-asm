# 3069. Distribute Elements Into Two Arrays I

[LeetCode](https://leetcode.com/problems/distribute-elements-into-two-arrays-i/)

## 思路

`arr1` 和 `arr2` 分别以 `nums[0]`、`nums[1]` 初始化。之后依次处理每个元素：若 `arr1` 末尾大于 `arr2` 末尾就追加到 `arr1`，否则追加到 `arr2`。最后把两个数组按顺序拼接，写入静态结果缓冲区。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
