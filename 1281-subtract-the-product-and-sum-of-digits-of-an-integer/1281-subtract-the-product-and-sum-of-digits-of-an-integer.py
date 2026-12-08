class Solution(object):
    def subtractProductAndSum(self, n):
        """
        :type n: int
        :rtype: int
        """
        p=1
        s=0
        while n!=0:
            last= n%10
            p*=last
            s+=last
            n=n//10
        return p-s