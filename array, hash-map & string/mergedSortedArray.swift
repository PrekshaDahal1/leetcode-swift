// Merge Sorted Array (LeetCode 88) - leetcode.com/problems/merge-sorted-array
// Approach: use three pointers to compare elements from the end of both arrays and place the larger element at the end of nums1. Copy any remaining elements from nums2.
// Time: O(m + n), Space: O(1), since we modify nums1 in place without creating an additional array.

class Solution {
    func merge(_ nums1: inout [Int], _ m: Int, _ nums2: [Int], _ n: Int) {

        var i = m - 1
        var j = n - 1
        var k = m + n - 1

        while i >= 0 && j >= 0 {

            if nums1[i] > nums2[j] {
                nums1[k] = nums1[i]
                i -= 1
            } else {
                nums1[k] = nums2[j]
                j -= 1
            }

            k -= 1
        }

        while j >= 0 {
            nums1[k] = nums2[j]
            j -= 1
            k -= 1
        }
    }
}
