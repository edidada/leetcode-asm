#ifndef LEETCODE_ASM_H
#define LEETCODE_ASM_H

#include <stdbool.h>
#include <stdint.h>

struct ListNode {
    int val;
    struct ListNode *next;
};

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

struct NaryNode {
    int val;
    int numChildren;
    struct NaryNode **children;
};

struct Node {
    int val;
    struct Node *left;
    struct Node *right;
    struct Node *next;
};

struct Employee {
    int id;
    int importance;
    int *subordinates;
    int numSubordinates;
};

struct QNode {
    int val;
    int isLeaf;
    struct QNode *topLeft;
    struct QNode *topRight;
    struct QNode *bottomLeft;
    struct QNode *bottomRight;
};

/* 1. Two Sum */
int *twoSum(int *nums, int numsSize, int target, int *returnSize);

/* 7. Reverse Integer */
int reverse(int x);

/* 9. Palindrome Number */
bool isPalindrome(int x);

/* 13. Roman to Integer */
int romanToInt(char *s);

/* 14. Longest Common Prefix */
char *longestCommonPrefix(char **strs, int strsSize);

/* 20. Valid Parentheses */
bool isValid(char *s);

/* 21. Merge Two Sorted Lists */
struct ListNode *mergeTwoLists(struct ListNode *list1, struct ListNode *list2);

/* 26. Remove Duplicates from Sorted Array */
int removeDuplicates(int *nums, int numsSize);

/* 53. Maximum Subarray */
int maxSubArray(int *nums, int numsSize);

/* 66. Plus One */
int *plusOne(int *digits, int digitsSize, int *returnSize);

/* 70. Climbing Stairs */
int climbStairs(int n);

/* 88. Merge Sorted Array */
void merge(int *nums1, int m, int *nums2, int n);

/* 104. Maximum Depth of Binary Tree */
int maxDepth(struct TreeNode *root);

/* 125. Valid Palindrome (renamed in C to avoid clashing with #9) */
bool isPalindromeString(char *s);

/* 136. Single Number */
int singleNumber(int *nums, int numsSize);

/* 190. Reverse Bits */
uint32_t reverseBits(uint32_t n);

/* 191. Number of 1 Bits */
int hammingWeight(uint32_t n);

/* 198. House Robber */
int rob(int *nums, int numsSize);

/* 206. Reverse Linked List */
struct ListNode *reverseList(struct ListNode *head);

/* 283. Move Zeroes */
void moveZeroes(int *nums, int numsSize);

/* 344. Reverse String */
void reverseString(char *s, int sSize);

/* 704. Binary Search */
int search(int *nums, int numsSize, int target);

/* 912. Sort an Array */
int *sortArray(int *nums, int numsSize, int *returnSize);

/* 11. Container With Most Water */
int maxArea(int *height, int heightSize);

/* 27. Remove Element */
int removeElement(int *nums, int numsSize, int val);

/* 35. Search Insert Position */
int searchInsert(int *nums, int numsSize, int target);

/* 58. Length of Last Word */
int lengthOfLastWord(char *s);

/* 69. Sqrt(x) */
int mySqrt(int x);

/* 121. Best Time to Buy and Sell Stock */
int maxProfit(int *prices, int pricesSize);

/* 242. Valid Anagram */
bool isAnagram(char *s, char *t);

/* 268. Missing Number */
int missingNumber(int *nums, int numsSize);

/* 383. Ransom Note */
bool canConstruct(char *ransomNote, char *magazine);

/* 392. Is Subsequence */
bool isSubsequence(char *s, char *t);

/* 485. Max Consecutive Ones */
int findMaxConsecutiveOnes(int *nums, int numsSize);

/* 557. Reverse Words in a String III */
char *reverseWords(char *s);

/* 709. To Lower Case */
char *toLowerCase(char *s);

/* 876. Middle of the Linked List */
struct ListNode *middleNode(struct ListNode *head);

/* 977. Squares of a Sorted Array */
int *sortedSquares(int *nums, int numsSize, int *returnSize);

/* 1342. Number of Steps to Reduce a Number to Zero */
int numberOfSteps(int num);

/* 1480. Running Sum of 1d Array */
int *runningSum(int *nums, int numsSize, int *returnSize);

/* 1528. Shuffle String */
char *restoreString(char *s, int *indices, int n);

/* 1662. Check If Two String Arrays are Equivalent */
bool arrayStringsAreEqual(char **word1, int word1Size, char **word2, int word2Size);

/* 1672. Richest Customer Wealth */
int maximumWealth(int **accounts, int accountsSize, int *accountsColSize);

/* 1684. Count the Number of Consistent Strings */
int countConsistentStrings(char *allowed, char **words, int wordsSize);

/* 1816. Truncate Sentence */
char *truncateSentence(char *s, int k);

/* 1832. Check if the Sentence Is Pangram */
bool checkIfPangram(char *sentence);

/* 1920. Build Array from Permutation */
int *buildArray(int *nums, int numsSize, int *returnSize);

/* 1929. Concatenation of Array */
int *getConcatenation(int *nums, int numsSize, int *returnSize);

/* 2235. Add Two Integers */
int sum(int num1, int num2);

/* 2236. Root Equals Sum of Children */
bool checkTree(struct TreeNode *root);

/* 169. Majority Element */
int majorityElement(int *nums, int numsSize);

/* 338. Counting Bits */
int *countBits(int n, int *returnSize);

/* 367. Valid Perfect Square */
bool isPerfectSquare(int num);

/* 389. Find the Difference */
char findTheDifference(char *s, char *t);

/* 448. Find All Numbers Disappeared in an Array */
int *findDisappearedNumbers(int *nums, int numsSize, int *returnSize);

/* 461. Hamming Distance */
int hammingDistance(int x, int y);

/* 476. Number Complement */
int findComplement(int num);

/* 520. Detect Capital */
bool detectCapitalUse(char *word);

/* 605. Can Place Flowers */
bool canPlaceFlowers(int *flowerbed, int flowerbedSize, int n);

/* 657. Robot Return to Origin */
bool judgeCircle(char *moves);

/* 693. Binary Number with Alternating Bits */
bool hasAlternatingBits(int n);

/* 700. Search in a Binary Search Tree */
struct TreeNode *searchBST(struct TreeNode *root, int val);

/* 724. Find Pivot Index */
int pivotIndex(int *nums, int numsSize);

/* 747. Largest Number At Least Twice of Others */
int dominantIndex(int *nums, int numsSize);

/* 771. Jewels and Stones */
int numJewelsInStones(char *jewels, char *stones);

/* 349. Intersection of Two Arrays */
int *intersection(int *nums1, int nums1Size, int *nums2, int nums2Size, int *returnSize);

/* 350. Intersection of Two Arrays II */
int *intersect(int *nums1, int nums1Size, int *nums2, int nums2Size, int *returnSize);

/* 414. Third Maximum Number */
int thirdMax(int *nums, int numsSize);

/* 441. Arranging Coins */
int arrangeCoins(int n);

/* 492. Construct the Rectangle */
int *constructRectangle(int area, int *returnSize);

/* 496. Next Greater Element I */
int *nextGreaterElement(int *nums1, int nums1Size, int *nums2, int nums2Size, int *returnSize);

/* 575. Distribute Candies */
int distributeCandies(int *candyType, int candyTypeSize);

/* 645. Set Mismatch */
int *findErrorNums(int *nums, int numsSize, int *returnSize);

/* 674. Longest Continuous Increasing Subsequence */
int findLengthOfLCIS(int *nums, int numsSize);

/* 682. Baseball Game */
int calPoints(char **operations, int operationsSize);

/* 717. 1-bit and 2-bit Characters */
bool isOneBitCharacter(int *bits, int bitsSize);

/* 744. Find Smallest Letter Greater Than Target */
char nextGreatestLetter(char *letters, int lettersSize, char target);

/* 746. Min Cost Climbing Stairs */
int minCostClimbingStairs(int *cost, int costSize);

/* 766. Toeplitz Matrix */
bool isToeplitzMatrix(int **matrix, int matrixSize, int *matrixColSize);

/* 896. Monotonic Array */
bool isMonotonic(int *nums, int numsSize);

/* 226. Invert Binary Tree */
struct TreeNode *invertTree(struct TreeNode *root);

/* 231. Power of Two */
bool isPowerOfTwo(int n);

/* 258. Add Digits */
int addDigits(int num);

/* 263. Ugly Number */
bool isUgly(int n);

/* 292. Nim Game */
bool canWinNim(int n);

/* 326. Power of Three */
bool isPowerOfThree(int n);

/* 342. Power of Four */
bool isPowerOfFour(int n);

/* 345. Reverse Vowels of a String */
char *reverseVowels(char *s);

/* 387. First Unique Character in a String */
int firstUniqChar(char *s);

/* 409. Longest Palindrome */
int longestPalindrome(char *s);

/* 415. Add Strings */
char *addStrings(char *num1, char *num2);

/* 434. Number of Segments in a String */
int countSegments(char *s);

/* 463. Island Perimeter */
int islandPerimeter(int **grid, int gridSize, int *gridColSize);

/* 504. Base 7 */
char *convertToBase7(int num);

/* 507. Perfect Number */
bool checkPerfectNumber(int num);

/* 509. Fibonacci Number */
int fib(int n);

/* 521. Longest Uncommon Subsequence I */
int findLUSlength(char *a, char *b);

/* 551. Student Attendance Record I */
bool checkRecord(char *s);

/* 598. Range Addition II */
int maxCount(int m, int n, int **ops, int opsSize, int *opsColSize);

/* 617. Merge Two Binary Trees */
struct TreeNode *mergeTrees(struct TreeNode *root1, struct TreeNode *root2);

/* 234. Palindrome Linked List */
bool isPalindromeList(struct ListNode *head);

/* 237. Delete Node in a Linked List */
void deleteNode(struct ListNode *node);

/* 404. Sum of Left Leaves */
int sumOfLeftLeaves(struct TreeNode *root);

/* 405. Convert a Number to Hexadecimal */
char *toHex(int num);

/* 559. Maximum Depth of N-ary Tree */
int maxDepthNary(struct NaryNode *root);

/* 628. Maximum Product of Three Numbers */
int maximumProduct(int *nums, int numsSize);

/* 633. Sum of Square Numbers */
bool judgeSquareSum(int c);

/* 680. Valid Palindrome II */
bool validPalindrome(char *s);

/* 762. Prime Number of Set Bits in Binary Representation */
int countPrimeSetBits(int left, int right);

/* 844. Backspace String Compare */
bool backspaceCompare(char *s, char *t);

/* 561. Array Partition */
int arrayPairSum(int *nums, int numsSize);

/* 665. Non-decreasing Array */
bool checkPossibility(int *nums, int numsSize);

/* 671. Second Minimum Node In a Binary Tree */
int findSecondMinimumValue(struct TreeNode *root);

/* 696. Count Binary Substrings */
int countBinarySubstrings(char *s);

/* 697. Degree of an Array */
int findShortestSubArray(int *nums, int numsSize);

/* 728. Self Dividing Numbers */
int *selfDividingNumbers(int left, int right, int *returnSize);

/* 806. Number of Lines To Write String */
int *numberOfLines(int *widths, int widthsSize, char *s, int *returnSize);

/* 821. Shortest Distance to a Character */
int *shortestToChar(char *s, char c, int *returnSize);

/* 836. Rectangle Overlap */
bool isRectangleOverlap(int *rec1, int rec1Size, int *rec2, int rec2Size);

/* 860. Lemonade Change */
bool lemonadeChange(int *bills, int billsSize);

/* 905. Sort Array By Parity */
int *sortArrayByParity(int *nums, int numsSize, int *returnSize);

/* 908. Smallest Range I */
int smallestRangeI(int *nums, int numsSize, int k);

/* 917. Reverse Only Letters */
char *reverseOnlyLetters(char *s);

/* 922. Sort Array By Parity II */
int *sortArrayByParityII(int *nums, int numsSize, int *returnSize);

/* 941. Valid Mountain Array */
bool validMountainArray(int *arr, int arrSize);

/* 961. N-Repeated Element in Size 2N Array */
int repeatedNTimes(int *nums, int numsSize);

/* 965. Univalued Binary Tree */
bool isUnivalTree(struct TreeNode *root);

/* 997. Find the Town Judge */
int findJudge(int n, int **trust, int trustSize, int *trustColSize);

/* 1009. Complement of Base 10 Integer */
int bitwiseComplement(int n);

/* 1108. Defanging an IP Address */
char *defangIPaddr(char *address);

/* ---- 早期遗留题补齐（0015 / 0017 / 0018 / 0023 / 0024 / 0025 / 0030 / 0037 / 0039） ---- */
int **threeSum(int *nums, int numsSize, int *returnSize, int **returnColumnSizes);
char **letterCombinations(char *digits, int *returnSize);
int **fourSum(int *nums, int numsSize, int target, int *returnSize, int **returnColumnSizes);
struct ListNode *mergeKLists(struct ListNode **lists, int listsSize);
struct ListNode *swapPairs(struct ListNode *head);
struct ListNode *reverseKGroup(struct ListNode *head, int k);
int *findSubstring(char *s, char **words, int wordsSize, int *returnSize);
void solveSudoku(char **board, int boardSize, int *boardColSize);
int **combinationSum(int *candidates, int candidatesSize, int target, int *returnSize, int **returnColumnSizes);

/* ---- 早期遗留题补齐（第二批：0047 / 0061 / 0077 / 0078 / 0082） ---- */
int **permuteUnique(int *nums, int numsSize, int *returnSize, int **returnColumnSizes);
int **combine(int n, int k, int *returnSize, int **returnColumnSizes);
int **subsets(int *nums, int numsSize, int *returnSize, int **returnColumnSizes);
struct ListNode *deleteDuplicates(struct ListNode *head);
struct ListNode *rotateRight(struct ListNode *head, int k);



/* ---- 早期遗留题补齐（第四批：0090 / 0093 / 0099 / 0102 / 0103 / 0107 / 0113 / 0118） ---- */
int **subsetsWithDup(int *nums, int numsSize, int *returnSize, int **returnColumnSizes);
char **restoreIpAddresses(char *s, int *returnSize);
void recoverTree(struct TreeNode *root);
int **levelOrder(struct TreeNode *root, int *returnSize, int **returnColumnSizes);
int **zigzagLevelOrder(struct TreeNode *root, int *returnSize, int **returnColumnSizes);
int **levelOrderBottom(struct TreeNode *root, int *returnSize, int **returnColumnSizes);
int **pathSum(struct TreeNode *root, int targetSum, int *returnSize, int **returnColumnSizes);
int **generate(int numRows, int *returnSize, int **returnColumnSizes);

/* ---- 早期遗留题补齐（第五批：0105 / 0106 / 0109 / 0114 / 0115） ---- */
struct TreeNode *buildTree(int *preorder, int preorderSize, int *inorder, int inorderSize);
struct TreeNode *buildTreeInPost(int *inorder, int inorderSize, int *postorder, int postorderSize);
struct TreeNode *sortedListToBST(struct ListNode *head);
void flatten(struct TreeNode *root);
int numDistinct(char *s, char *t);

/* ---- 早期遗留题补齐（第六批：0116 / 0117） ---- */
struct Node *connect(struct Node *root);
struct Node *connectII(struct Node *root);

/* ---- 早期遗留题补齐（第七批：0095） ---- */
struct TreeNode **generateTrees(int n, int *returnSize);

/* ---- 早期遗留题补齐（第八批：0124 - 0154） ---- */
int maxPathSum(struct TreeNode *root);
int longestConsecutive(int *nums, int numsSize);
int sumNumbers(struct TreeNode *root);
void solve(char **board, int boardSize, int *boardColSize);
int minCut(char *s);
int canCompleteCircuit(int *gas, int gasSize, int *cost, int costSize);
int candy(int *ratings, int ratingsSize);
struct ListNode *detectCycle(struct ListNode *head);
void reorderList(struct ListNode *head);
struct ListNode *insertionSortList(struct ListNode *head);
char *reverseWords(char *s);
int maxProductSub(int *nums, int numsSize);
int findMin(int *nums, int numsSize);
int findMinII(int *nums, int numsSize);

/* ---- 早期遗留题补齐（第九批：0149 - 0227） ---- */
int maxPoints(int **points, int pointsSize, int *pointsColSize);
int maximumGap(int *nums, int numsSize);
int compareVersion(char *version1, char *version2);
char *fractionToDecimal(int numerator, int denominator);
char *largestNumber(int *nums, int numsSize);
int *rightSideView(struct TreeNode *root, int *returnSize);
int **combinationSum3(int k, int n, int *returnSize, int **returnColumnSizes);
bool containsNearbyAlmostDuplicate(int *nums, int numsSize, int indexDiff, int valueDiff);
int calculateII(char *s);

/* ---- 早期遗留题补齐（第十批：0224 - 0700） ---- */
int calculate(char *s);
char **summaryRanges(int *nums, int numsSize, int *returnSize);
char **binaryTreePaths(struct TreeNode *root, int *returnSize);
void gameOfLife(int **board, int boardSize, int *boardColSize);
char *getHint(char *secret, char *guess);
char **fizzBuzz(int n, int *returnSize);
int findContentChildren(int *g, int gSize, int *s, int sSize);
bool repeatedSubstringPattern(char *s);
char *licenseKeyFormatting(char *s, int k);
int findPoisonedDuration(int *timeSeries, int timeSeriesSize, int duration);
char **findWords(char **words, int wordsSize, int *returnSize);
char **findRelativeRanks(int *score, int scoreSize, int *returnSize);

/* 第十一批：0701 - 0998 */
struct TreeNode *insertIntoBST(struct TreeNode *root, int val);
int minimumDeleteSum(char *s1, char *s2);
int numSubarrayProductLessThanK(int *nums, int numsSize, int k);
int maxProfit714(int *prices, int pricesSize, int fee);
int findLength(int *nums1, int nums1Size, int *nums2, int nums2Size);
struct ListNode **splitListToParts(struct ListNode *head, int k, int *returnSize);
int **floodFill(int **image, int imageSize, int *imageColSize, int sr, int sc, int color,
                int *returnSize, int **returnColumnSizes);
int *asteroidCollision(int *asteroids, int asteroidsSize, int *returnSize);
int monotoneIncreasingDigits(int n);
int deleteAndEarn(int *nums, int numsSize);
int orderOfLargestPlusSign(int n, int **mines, int minesSize, int *minesColSize);
int minSwapsCouples(int *row, int rowSize);
int minDiffInBST(struct TreeNode *root);
bool isBipartite(int **graph, int graphSize, int *graphColSize);
int preimageSizeFZF(int k);
char *similarRGB(char *color);
int minSwap(int *nums1, int nums1Size, int *nums2, int nums2Size);
int *eventualSafeNodes(int **graph, int graphSize, int *graphColSize, int *returnSize);
struct TreeNode *pruneTree(struct TreeNode *root);
int numComponents(struct ListNode *head, int *nums, int numsSize);
int maxProfitAssignment(int *difficulty, int difficultySize, int *profit, int profitSize,
                        int *worker, int workerSize);
int uniqueLetterString(char *s);
int leafSimilar(struct TreeNode *root1, struct TreeNode *root2);
struct TreeNode *increasingBST(struct TreeNode *root);
int flipEquiv(struct TreeNode *root1, struct TreeNode *root2);
int isCompleteTree(struct TreeNode *root);
int distributeCoins(struct TreeNode *root);
int isCousins(struct TreeNode *root, int x, int y);
struct TreeNode *insertIntoMaxTree(struct TreeNode *root, int val);
/* 第十二批：0127 - 0461 */
int ladderLength(char *beginWord, char *endWord, char **wordList, int wordListSize);
int calculateMinimumHP(int **dungeon, int dungeonSize, int *dungeonColSize);
char **findRepeatedDnaSequences(char *s, int *returnSize);
int maxProfit188(int k, int *prices, int pricesSize);
bool canFinish(int numCourses, int **prerequisites, int prerequisitesSize, int *prerequisitesColSize);
int *findOrder(int numCourses, int **prerequisites, int prerequisitesSize,
               int *prerequisitesColSize, int *returnSize);
int countDigitOne(int n);
int *findMinHeightTrees(int n, int **edges, int edgesSize, int *edgesColSize, int *returnSize);
char *removeDuplicateLetters(char *s);
int bulbSwitch(int n);
void wiggleSort(int *nums, int numsSize);
struct ListNode *oddEvenList(struct ListNode *head);
int longestIncreasingPath(int **matrix, int matrixSize, int *matrixColSize);
int minPatches(int *nums, int numsSize, int n);
bool isValidSerialization(char *preorder);
bool canMeasureWater(int x, int y, int target);
bool validUtf8(int *data, int dataSize);
char *removeKdigits(char *num, int k);
bool canCross(int *stones, int stonesSize);
int **reconstructQueue(int **people, int peopleSize, int *peopleColSize,
                       int *returnSize, int **returnColumnSizes);
int splitArray(int *nums, int numsSize, int k);
bool canPartition(int *nums, int numsSize);
int countBattleships(char **board, int boardSize, int *boardColSize);
int findMaximumXOR(int *nums, int numsSize);
int characterReplacement(char *s, int k);
int compress(char *chars, int charsSize);
int numberOfBoomerangs(int **points, int pointsSize, int *pointsColSize);
int minMoves(int *nums, int numsSize);
/* 第十三批：0462 - 0563 */
int minMoves2(int *nums, int numsSize);
int findSubstringInWraproundString(char *p);
char *validIPAddress(char *queryIP);
int findMaxForm(char **strs, int strsSize, int m, int n);
int findRadius(int *houses, int housesSize, int *heaters, int heatersSize);
int totalHammingDistance(int *nums, int numsSize);
bool predictTheWinner(int *nums, int numsSize);
int *findDiagonalOrder(int **mat, int matSize, int *matColSize, int *returnSize);
int *nextGreaterElements(int *nums, int numsSize, int *returnSize);
int findBottomLeftValue(struct TreeNode *root);
int *largestValues(struct TreeNode *root, int *returnSize);
int getMinimumDifference(struct TreeNode *root);
struct TreeNode *convertBST(struct TreeNode *root);
char *reverseStr(char *s, int k);
int diameterOfBinaryTree(struct TreeNode *root);
int findTilt(struct TreeNode *root);
char *reverseWords557(char *s);
/* 第十四批：0487 - 0547 */
int findMaxConsecutiveOnesII(int *nums, int numsSize);
int findTargetSumWays(int *nums, int numsSize, int target);
int *findMode(struct TreeNode *root, int *returnSize);
int longestPalindromeSubseq(char *s);
int change(int amount, int *coins, int coinsSize);
int findLUSlengthII(char **strs, int strsSize);
char *findLongestWord(char *s, char **dictionary, int dictionarySize);
int countArrangement(int n);
int findPairs(int *nums, int numsSize, int k);
int findMinDifference(char **timePoints, int timePointsSize);
int singleNonDuplicate(int *nums, int numsSize);
int **updateMatrix(int **mat, int matSize, int *matColSize, int *returnSize,
                   int **returnColumnSizes);
int findCircleNum(int **isConnected, int n, int *isConnectedColSize);
int **reshapeMatrix(int **nums, int numsSize, int *numsColSize, int r, int c,
                    int *returnSize, int **returnColumnSizes);
/* 第十六批：0278 - 0611 */
int firstBadVersion(int n);
int guessNumber(int n);
int getMoneyAmount(int n);
int lengthLongestPath(char *input);
char **readBinaryWatch(int turnedOn, int *returnSize);
int numberOfArithmeticSlices(int *nums, int numsSize);
char *originalDigits(char *s);
int eraseOverlapIntervals(int **intervals, int intervalsSize, int *intervalsColSize);
char *frequencySort(char *s);
bool find132pattern(int *nums, int numsSize);
int magicalString(int n);
bool checkSubarraySum(int *nums, int numsSize, int k);
int findMaxLength(int *nums, int numsSize);
char *complexNumberMultiply(char *num1, char *num2);
char *optimalDivision(int *nums, int numsSize);
int arrayNesting(int *nums, int numsSize);
bool checkInclusion(char *s1, char *s2);
int triangleNumber(int *nums, int numsSize);
/* 第十七批：0148 - 0695 */
struct ListNode *sortList(struct ListNode *head);
int superPow(int a, int *b, int bSize);
char *decodeString(char *s);int *findRightInterval(int **intervals, int intervalsSize, int *intervalsColSize, int *returnSize);
bool circularArrayLoop(int *nums, int numsSize);
int poorPigs(int buckets, int minutesToDie, int minutesToTest);
int findUnsortedSubarray(int *nums, int numsSize);
int minDistance583(char *word1, char *word2);int *findRestaurant(char **list1, int list1Size, char **list2, int list2Size, int *returnSize);
char *tree2str(struct TreeNode *root);
int findMinArrowShots(int **points, int pointsSize, int *pointsColSize);
int fourSumCount(int *nums1, int *nums2, int *nums3, int *nums4, int n);
int **findSubsequences(int *nums, int numsSize, int *returnSize, int **returnColumnSizes);int *findFrequentTreeSum(struct TreeNode *root, int *returnSize);
int nextGreaterElement3(int n);
int findPaths(int m, int n, int maxMove, int startRow, int startColumn);int findIntegers(int n);
int leastInterval(char *tasks, int tasksSize, int n);

/* 第十七批续：0646 - 0695 */
int findLongestChain(int **pairs, int pairsSize, int *pairsColSize);
int countSubstrings(char *s);
int minSteps(int n);
int findNumberOfLIS(int *nums, int numsSize);
int maxAreaOfIsland(int **grid, int gridSize, int *gridColSize);

/* 第十七批续二：0662 - 0700 */
int widthOfBinaryTree(struct TreeNode *root);
struct TreeNode *trimBST(struct TreeNode *root, int low, int high);
int longestUnivaluePath(struct TreeNode *root);
int countBinarySubstrings(char *s);
int findShortestSubArray(int *nums, int numsSize);
struct TreeNode *searchBST(struct TreeNode *root, int val);

/* 第十八批：0739 - 0866 */
int *dailyTemperatures(int *temperatures, int temperaturesSize, int *returnSize);
int minimumLengthEncoding(char **words, int wordsSize);
int numFactoredBinaryTrees(int *arr, int arrSize);
int largestOverlap(int **img1, int img1Size, int *img1ColSize,
                   int **img2, int img2Size, int *img2ColSize);
int carFleet(int target, int *position, int positionSize, int *speed, int speedSize);
int primePalindrome(int n);

/* 第十八批：0878 - 0947 */
int nthMagicalNumber(int n, int a, int b);
int profitableSchemes(int n, int minProfit, int *group, int groupSize, int *profit, int profitSize);
int sumSubseqWidths(int *nums, int numsSize);
int numMusicPlaylists(int n, int goal, int k);
int distinctSubseqII(char *s);
int shortestSubarray(int *nums, int numsSize, int k);
int minRefuelStops(int target, int startFuel, int **stations, int stationsSize, int *stationsColSize);
int atMostNGivenDigitSet(char **digits, int digitsSize, int n);
int numPermsDISequence(char *s);
int snakesAndLadders(int **board, int boardSize, int *boardColSize);
int minimumMalwareSpread(int **graph, int graphSize, int *graphColSize, int *initial, int initialSize);
int minimizeMalwareSpread(int **graph, int graphSize, int *graphColSize, int *initial, int initialSize);
int *movesToStamp(char *stamp, char *target, int *returnSize);
int removeStones(int **stones, int stonesSize, int *stonesColSize);
int *distanceK(struct TreeNode *root, struct TreeNode *target, int k, int *returnSize);
struct TreeNode *subtreeWithAllDeepest(struct TreeNode *root);
int superEggDrop(int k, int n);
char *longestWord(char **words, int wordsSize);
int networkDelayTime(int **times, int timesSize, int *timesColSize, int n, int k);
int *kthSmallestPrimeFraction(int *arr, int arrSize, int k, int *returnSize);
int bestRotation(int *nums, int numsSize);
int numSimilarGroups(char **strs, int strsSize);
int numSubarrayBoundedMax(int *nums, int numsSize, int left, int right);
/* 第十九批：0433 - 0464 */
int minMutation(char *startGene, char *endGene, char **bank, int bankSize);
int *findAnagrams(char *s, char *p, int *returnSize);
struct ListNode *addTwoNumbers(struct ListNode *l1, struct ListNode *l2);
int pathSum437(struct TreeNode *root, int targetSum);
struct TreeNode *deleteNode450(struct TreeNode *root, int key);
int canIWin(int maxChoosableInteger, int desiredTotal);
/* 第二十四批：0131 - 0637 */
bool isAdditiveNumber(char *num);
int longestSubstring(char *s, int k);
bool makesquare(int *matchsticks, int matchsticksSize);
char *smallestGoodBase(char *n);
int findMinMoves(int *machines, int machinesSize);
char **updateBoard(char **board, int boardSize, int *boardColSize,
                   int *click, int clickSize, int *returnSize,
                   int **returnColumnSizes);
int leastBricks(int **wall, int wallSize, int *wallColSize);
bool validSquare(int *p1, int p1Size, int *p2, int p2Size,
                 int *p3, int p3Size, int *p4, int p4Size);
struct TreeNode *addOneRow(struct TreeNode *root, int val, int depth);
double *averageOfLevels(struct TreeNode *root, int *returnSize);
/* 第二十五批：0236 - 0440 */
struct TreeNode *lowestCommonAncestor(struct TreeNode *root, struct TreeNode *p, struct TreeNode *q);
int hIndex(int *citations, int citationsSize);
bool isRectangleCover(int **rectangles, int rectanglesSize, int *rectanglesColSize);
int **pacificAtlantic(int **heights, int heightsSize, int *heightsColSize,
                      int *returnSize, int **returnColumnSizes);
int **levelOrderNary(struct NaryNode *root, int *returnSize, int **returnColumnSizes);
int findKthNumber(int n, int k);
/* 第二十六批：0589 - 3033 */
int *preorderNary(struct NaryNode *root, int *returnSize);
int *postorderNary(struct NaryNode *root, int *returnSize);
bool findTarget(struct TreeNode *root, int k);
int **imageSmoother(int **img, int imgSize, int *imgColSize,
                    int *returnSize, int **returnColumnSizes);
int minOperations(char *s);
bool findRotation(int **mat, int matSize, int *matColSize,
                  int **target, int targetSize, int *targetColSize);
int maxDivScore(int *nums, int numsSize, int *divisors, int divisorsSize);
int **modifiedMatrix(int **matrix, int matrixSize, int *matrixColSize,
                     int *returnSize, int **returnColumnSizes);
/* 第二十七批：0592 - 0654 */
char *fractionAddition(char *expression);
int maxDistance(int **arrays, int arraysSize, int *arraysColSize);
char *solveEquation(char *equation);
char *replaceWords(char **dictionary, int dictionarySize, char *sentence);
struct TreeNode *constructMaximumBinaryTree(int *nums, int numsSize);
/* 第二十八批：0609 - 0972 */
char **findDuplicate(char **paths, int pathsSize, int *returnSize);
int *exclusiveTime(int n, char **logs, int logsSize, int *returnSize);
char *predictPartyVictory(char *senate);
int *findClosestElements(int *arr, int arrSize, int k, int x, int *returnSize);
int *constructArray(int n, int k, int *returnSize);
int maximumSwap(int num);
int flipLights(int n, int presses);
bool checkValidString(char *s);
int *findRedundantConnection(int **edges, int edgesSize, int *edgesColSize);
int repeatedStringMatch(char *a, char *b);
double knightProbability(int n, int k, int row, int column);
double soupServings(int n);
char **subdomainVisits(char **cpdomains, int cpdomainsSize, int *returnSize);
double largestSumOfAverages(int *nums, int numsSize, int k);
char **ambiguousCoordinates(char *s, int *returnSize);
char *findReplaceString(char *s, int *indices, int indicesSize, char **sources, int sourcesSize, char **targets, int targetsSize);
double new21Game(int n, int k, int maxPts);
char *decodeAtIndex(char *s, int k);
struct TreeNode *constructFromPrePost(int *preorder, int preorderSize, int *postorder, int postorderSize);
int subarrayBitwiseORs(int *arr, int arrSize);
int largestComponentSize(int *nums, int numsSize);
bool canReorderDoubled(int *arr, int arrSize);
int minDeletionSize(char **strs, int strsSize);
int regionsBySlashes(char **grid, int gridSize);
double minAreaFreeRect(int **points, int pointsSize, int *pointsColSize);
char **spellchecker(char **wordlist, int wordlistSize, char **queries, int queriesSize, int *returnSize);
int minCameraCover(struct TreeNode *root);
int *flipMatchVoyage(struct TreeNode *root, int *voyage, int voyageSize, int *returnSize);
bool isRationalEqual(char *s, char *t);

/* 273. Integer to English Words */
char *numberToWords(int num);

/* 282. Expression Add Operators */
char **addOperators(char *num, int target, int *returnSize);

/* 301. Remove Invalid Parentheses */
char **removeInvalidParentheses(char *s, int *returnSize);

/* 315. Count of Smaller Numbers After Self */
int *countSmaller(int *nums, int numsSize, int *returnSize);

/* 321. Create Maximum Number */
int *maxNumber(int *nums1, int nums1Size, int *nums2, int nums2Size, int k, int *returnSize);

/* 327. Count of Range Sum */
int countRangeSum(int *nums, int numsSize, int lower, int upper);

/* 332. Reconstruct Itinerary */
char **findItinerary(char ***tickets, int ticketsSize, int *ticketsColSize, int *returnSize);

/* 363. Max Sum of Rectangle No Larger Than K */
int maxSumSubmatrix(int **matrix, int matrixSize, int *matrixColSize, int k);

/* 373. Find K Pairs with Smallest Sums */
int **kSmallestPairs(int *nums1, int nums1Size, int *nums2, int nums2Size, int k, int *returnSize, int **returnColumnSizes);

/* 399. Evaluate Division */
double *calcEquation(char ***equations, int equationsSize, int *equationsColSize, double *values, int valuesSize, char ***queries, int queriesSize, int *queriesColSize, int *returnSize);

/* 407. Trapping Rain Water II */
int trapRainWater(int **heightMap, int heightMapSize, int *heightMapColSize);

/* 420. Strong Password Checker */
int strongPasswordChecker(char *password);

/* 466. Count The Repetitions */
int getMaxRepetitions(char *s1, int n1, char *s2, int n2);

/* 472. Concatenated Words */
char **findAllConcatenatedWordsInADict(char **words, int wordsSize, int *returnSize);

/* 479. Largest Palindrome Product */
int largestPalindrome(int n);

/* 480. Sliding Window Median */
double *medianSlidingWindow(int *nums, int numsSize, int k, int *returnSize);

/* 493. Reverse Pairs */
int reversePairs(int *nums, int numsSize);

/* 502. IPO */
int findMaximizedCapital(int k, int w, int *profits, int profitsSize, int *capital, int capitalSize);

/* 514. Freedom Trail */
int findRotateSteps(char *ring, char *key);

/* 546. Remove Boxes */
int removeBoxes(int *boxes, int boxesSize);

/* 552. Student Attendance Record II */
int checkRecordII(int n);

/* 564. Find the Closest Palindrome */
char *nearestPalindromic(char *n);

/* 638. Shopping Offers */
int shoppingOffers(int *price, int priceSize, int **special, int specialSize, int *specialColSize, int *needs, int needsSize);

/* 652. Find Duplicate Subtrees */
struct TreeNode **findDuplicateSubtrees(struct TreeNode *root, int *returnSize);

/* 655. Print Binary Tree */
char ***printTree(struct TreeNode *root, int *returnSize, int **returnColumnSizes);

/* 659. Split Array into Consecutive Subsequences */
bool isPossible(int *nums, int numsSize);

/* 690. Employee Importance */
int getImportance(struct Employee **employees, int employeesSize, int id);

/* 692. Top K Frequent Words */
char **topKFrequent(char **words, int wordsSize, int k, int *returnSize);

/* 698. Partition to K Equal Sum Subsets */
bool canPartitionKSubsets(int *nums, int numsSize, int k);

/* 427. Construct Quad Tree */
struct QNode *construct(int **grid, int gridSize, int *gridColSize);

/* 470. Implement Rand10() Using Rand7() */
int rand10(void);
int rand7(void);

/* 535. Encode and Decode TinyURL */
char *encode(char *longUrl);
char *decode(char *shortUrl);

/* 558. Logical OR of Two Binary Grids Represented as Quad-Trees */
struct QNode *quadTreeOr(struct QNode *quadTree1, struct QNode *quadTree2);

/* 629. K Inverse Pairs Array */
int kInversePairs(int n, int k);

/* 639. Decode Ways II */
int numDecodings(char *s);

/* 664. Strange Printer */
int strangePrinter(char *s);

/* 668. Kth Smallest Number in Multiplication Table */
int findKthNumberII(int m, int n, int k);

/* 679. 24 Game */
bool judgePoint24(int *cards, int cardsSize);

/* 685. Redundant Connection II */
int *findRedundantDirectedConnection(int **edges, int edgesSize, int *edgesColSize, int *returnSize);

/* 689. Maximum Sum of 3 Non-Overlapping Subarrays */
int *maxSumOfThreeSubarrays(int *nums, int numsSize, int k, int *returnSize);

/* 719. Find K-th Smallest Pair Distance */
int smallestDistancePair(int *nums, int numsSize, int k);

/* 722. Remove Comments */
char **removeComments(char **source, int sourceSize, int *returnSize);

/* 782. Transform to Chessboard */
int movesToChessboard(int **board, int boardSize, int *boardColSize);

/* 960. Delete Columns to Make Sorted III */
int minDeletionSize(char **strs, int strsSize);

/* 730. Count Different Palindromic Subsequences */
int countPalindromicSubsequences(char *s);

/* 956. Tallest Billboard */
int tallestBillboard(int *rods, int rodsSize);

/* 741. Cherry Pickup */
int cherryPickup(int **grid, int gridSize, int *gridColSize);

/* 827. Making A Large Island */
int largestIsland(int **grid, int gridSize, int *gridColSize);

/* 842. Split Array Into Fibonacci Sequence */
int *splitIntoFibonacci(char *S, int *returnSize);

/* 906. Super Palindromes */
int superpalindromesInRange(char *left, char *right);

/* 630. Course Schedule III */
int scheduleCourse(int **courses, int coursesSize, int *coursesColSize);

/* 133. Clone Graph */
struct GraphNode {
    int val;
    int numNeighbors;
    struct GraphNode **neighbors;
};
struct GraphNode *cloneGraph(struct GraphNode *s);

/* 815. Bus Routes */
int numBusesToDestination(int **routes, int routesSize, int *routesColSize, int source, int target);

/* 632. Smallest Range Covering Elements from K Lists */
int *smallestRange(int **nums, int numsSize, int *numsColSize, int *returnSize);

/* 975. Odd Even Jump */
int oddEvenJumps(int *arr, int n);

/* 894. All Possible Full Binary Trees */
struct TreeNode **allPossibleFBT(int n, int *returnSize);

/* 857. Minimum Cost to Hire K Workers */
double mincostToHireWorkers(int *quality, int qualitySize, int *wage, int wageSize, int k);

/* 721. Accounts Merge */
char ***accountsMerge(char ***accounts, int accountsSize, int *accountsColSize, int *returnSize, int **returnColumnSizes);

/* 1008. Construct Binary Search Tree from Preorder Traversal */
struct TreeNode *bstFromPreorder(int *preorder, int preorderSize);

/* 1019. Next Greater Node In Linked List */
int *nextLargerNodes(struct ListNode *head, int *returnSize);

/* 1038. Binary Search Tree to Greater Sum Tree */
struct TreeNode *bstToGst(struct TreeNode *root);

/* 138. Copy List with Random Pointer */
struct RandomNode {
    int val;
    struct RandomNode *next;
    struct RandomNode *random;
};
struct RandomNode *copyRandomList(struct RandomNode *head);

/* 155. Min Stack */
typedef struct {
    int *vals;
    int *mins;
    int n;
} MinStack;
MinStack *minStackCreate(void);
void minStackPush(MinStack *obj, int val);
void minStackPop(MinStack *obj);
int minStackTop(MinStack *obj);
int minStackGetMin(MinStack *obj);

/* 232. Implement Queue using Stacks */
typedef struct {
    int *in;
    int *out;
    int ni;
    int no;
} MyQueue;
MyQueue *myQueueCreate(void);
void myQueuePush(MyQueue *obj, int x);
int myQueuePop(MyQueue *obj);
int myQueuePeek(MyQueue *obj);
bool myQueueEmpty(MyQueue *obj);

/* 173. Binary Search Tree Iterator */
typedef struct {
    struct TreeNode **stk;
    int top;
} BSTIterator;
BSTIterator *bstIteratorCreate(struct TreeNode *root);
int bstIteratorNext(BSTIterator *obj);
bool bstIteratorHasNext(BSTIterator *obj);

/* 208. Implement Trie (Prefix Tree) */
typedef struct Trie {
    void *next[26];
    int isEnd;
} Trie;
Trie *trieCreate(void);
void trieInsert(Trie *obj, char *word);
bool trieSearch(Trie *obj, char *word);
bool trieStartsWith(Trie *obj, char *prefix);

/* 225. Implement Stack using Queues */
typedef struct {
    int *q;
    int head;
    int size;
    int cap;
} MyStack;
MyStack *myStackCreate(void);
void myStackPush(MyStack *obj, int x);
int myStackPop(MyStack *obj);
int myStackTop(MyStack *obj);
bool myStackEmpty(MyStack *obj);

/* 297. Serialize and Deserialize Binary Tree */
char *serialize(struct TreeNode *root);
struct TreeNode *deserialize(char *data);

/* 304. Range Sum Query 2D - Immutable */
typedef struct {
    int *pre;
    int w;
} NumMatrix;
NumMatrix *numMatrixCreate(int **matrix, int matrixSize, int *matrixColSize);
int numMatrixSumRegion(NumMatrix *obj, int row1, int col1, int row2, int col2);

/* 384. Shuffle an Array */
typedef struct {
    int *orig;
    int *cur;
    int n;
    unsigned state;
} ShuffleSolution;
ShuffleSolution *shuffleCreate(int *nums, int numsSize);
int *shuffleReset(ShuffleSolution *obj, int *returnSize);
int *shuffleShuffle(ShuffleSolution *obj, int *returnSize);

/* 382. Linked List Random Node */
typedef struct {
    int *vals;
    int n;
    unsigned state;
} ListRandom;
ListRandom *listRandomCreate(struct ListNode *head);
int listRandomGetRandom(ListRandom *obj);

/* 398. Random Pick Index */
typedef struct {
    int *nums;
    int n;
    unsigned state;
} PickIndex;
PickIndex *pickIndexCreate(int *nums, int numsSize);
int pickIndexPick(PickIndex *obj, int target);

/* 528. Random Pick with Weight */
typedef struct {
    int *pre;
    int n;
    unsigned state;
} PickWeight;
PickWeight *pickWeightCreate(int *w, int wSize);
int pickWeightPickIndex(PickWeight *obj);

/* 622. Design Circular Queue */
typedef struct {
    int *a;
    int k;
    int head;
    int size;
} MyCircularQueue;
MyCircularQueue *myCircularQueueCreate(int k);
bool myCircularQueueEnQueue(MyCircularQueue *obj, int value);
bool myCircularQueueDeQueue(MyCircularQueue *obj);
int myCircularQueueFront(MyCircularQueue *obj);
int myCircularQueueRear(MyCircularQueue *obj);
bool myCircularQueueIsEmpty(MyCircularQueue *obj);
bool myCircularQueueIsFull(MyCircularQueue *obj);

/* 641. Design Circular Deque */
typedef struct {
    int *a;
    int k;
    int head;
    int size;
} MyCircularDeque;
MyCircularDeque *myCircularDequeCreate(int k);
bool myCircularDequeInsertFront(MyCircularDeque *obj, int value);
bool myCircularDequeInsertLast(MyCircularDeque *obj, int value);
bool myCircularDequeDeleteFront(MyCircularDeque *obj);
bool myCircularDequeDeleteLast(MyCircularDeque *obj);
int myCircularDequeGetFront(MyCircularDeque *obj);
int myCircularDequeGetRear(MyCircularDeque *obj);
bool myCircularDequeIsEmpty(MyCircularDeque *obj);
bool myCircularDequeIsFull(MyCircularDeque *obj);

/* 705. Design HashSet */
typedef struct {
    unsigned char *bits;
} MyHashSet;
MyHashSet *myHashSetCreate(void);
void myHashSetAdd(MyHashSet *obj, int key);
void myHashSetRemove(MyHashSet *obj, int key);
bool myHashSetContains(MyHashSet *obj, int key);

/* 706. Design HashMap */
typedef struct {
    int *vals;
} MyHashMap;
MyHashMap *myHashMapCreate(void);
void myHashMapPut(MyHashMap *obj, int key, int value);
int myHashMapGet(MyHashMap *obj, int key);
void myHashMapRemove(MyHashMap *obj, int key);

/* 707. Design Linked List */
typedef struct {
    int *buf;
    int cap;
    int size;
} MyLinkedList;
MyLinkedList *myLinkedListCreate(void);
int myLinkedListGet(MyLinkedList *obj, int index);
void myLinkedListAddAtHead(MyLinkedList *obj, int val);
void myLinkedListAddAtTail(MyLinkedList *obj, int val);
void myLinkedListAddAtIndex(MyLinkedList *obj, int index, int val);
void myLinkedListDeleteAtIndex(MyLinkedList *obj, int index);

/* 900. RLE Iterator */
typedef struct {
    int *enc;
    int len;
    int idx;
    int rem;
} RLEIterator;
RLEIterator *rleIteratorCreate(int *encoding, int encodingSize);
int rleIteratorNext(RLEIterator *obj, int n);

/* 901. Online Stock Span */
typedef struct {
    int *p;
    int *s;
    int top;
} StockSpanner;
StockSpanner *stockSpannerCreate(void);
int stockSpannerNext(StockSpanner *obj, int price);

/* 703. Kth Largest Element in a Stream */
typedef struct {
    int *heap;
    int size;
    int k;
} KthLargest;
KthLargest *kthLargestCreate(int k, int *nums, int numsSize);
int kthLargestAdd(KthLargest *obj, int val);

/* 146. LRU Cache */
typedef struct {
    int *key;
    int *val;
    int *prev;
    int *next;
    int *map;
    int cap;
    int used;
} LRUCache;
LRUCache *lruCacheCreate(int capacity);
int lruCacheGet(LRUCache *obj, int key);
void lruCachePut(LRUCache *obj, int key, int value);

/* 295. Find Median from Data Stream */
typedef struct {
    int *lo;
    int *hi;
    int nlo;
    int nhi;
} MedianFinder;
MedianFinder *medianFinderCreate(void);
void medianFinderAddNum(MedianFinder *obj, int num);
double medianFinderFindMedian(MedianFinder *obj);

/* 341. Flatten Nested List Iterator */
typedef struct NestedInteger {
    int isInteger;
    int value;
    struct NestedInteger **list;
    int size;
} NestedInteger;
typedef struct {
    int *vals;
    int n;
    int idx;
} NestedIterator;
NestedIterator *nestedIteratorCreate(NestedInteger **nestedList, int nestedListSize);
int nestedIteratorNext(NestedIterator *obj);
bool nestedIteratorHasNext(NestedIterator *obj);

/* 380. Insert Delete GetRandom O(1) */
typedef struct {
    int *arr;
    int *pos;
    int n;
    unsigned state;
} RandomizedSet;
RandomizedSet *randomizedSetCreate(void);
bool randomizedSetInsert(RandomizedSet *obj, int val);
bool randomizedSetRemove(RandomizedSet *obj, int val);
int randomizedSetGetRandom(RandomizedSet *obj);

/* 1016. Numbers With Repeated Digits */
int numDupDigitsAtMostN(int n);

/* 1286. Iterator for Combination */
typedef struct {
    char *chars;
    int *idx;
    int n;
    int k;
    int alive;
} CombinationIterator;
CombinationIterator *combinationIteratorCreate(char *characters, int combinationLength);
char *combinationIteratorNext(CombinationIterator *obj);
bool combinationIteratorHasNext(CombinationIterator *obj);
#endif
