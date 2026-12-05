"""Ishango-Pell: reproducible integer-only audit (Python 3.10+)."""
from math import gcd, lcm
from collections import Counter
import unittest

OBS = ([3,6,4,8,10,5,5,7], [11,13,17,19], [11,21,19,9], [20,6,18,6,20,8])
def T(v):
    x,y=v; return x+2*y,x+y

def P(v): return T(T(v))
def Q(v):
    x,y=v; return x*x-2*y*y

def pell(n):
    v=(1,0)
    for _ in range(n): v=P(v)
    return v

def closure(n):
    x,y=pell(n); return gcd(x-1,y)

def registers():
    x,y=pell(1)
    a,b=2*y*(x+y),2*x*(x+y)
    w=range(x*x,a+2)
    M=[x,2*x,2*y,4*y,2*(x+y),x+y,x+y,x+2*y]
    G=[n for n in w if gcd(n,b)==1]
    d=sorted(n for n in w if n*n%a==1)
    D=[d[i] for i in (1,3,2,0)] # accepted ordering convention
    K=[2*(x*x+1),2*x,2*x*x,2*x,2*(x*x+1),2*y*y]
    return M,G,D,K

def matrix_order(m):
    if m<2: raise ValueError('modulus must be >= 2')
    start=((1,0),(0,1)); v=start
    # P is invertible modulo m (det=1); finite group ensures a return.
    for k in range(1,m**4+1):
        v=tuple(tuple(a%m for a in P(col)) for col in v)
        if v==start: return k
    raise ArithmeticError('no return')

def channel(n): return 4*(n%2==0)+2*(n%3==0)+(n%5==0)

class Audit(unittest.TestCase):
    def test_seed(self):
        self.assertEqual(T((1,0)),(1,1)); self.assertEqual(pell(1),(3,2))
        self.assertEqual(T((3,2)),(7,5)); self.assertEqual(Q((3,2)),1)
    def test_registers(self):
        self.assertEqual(registers(),OBS)
        self.assertEqual(list(map(sum,registers())),[48,60,60,78])
        self.assertEqual(sum(map(len,registers())),22)
        self.assertEqual(sum(map(sum,registers())),246)
    def test_moduli(self):
        M,G,D,K=registers(); x,y=pell(1)
        a,b=2*y*(x+y),2*x*(x+y)
        self.assertEqual((a,b,lcm(a,b)),(20,30,60))
        self.assertEqual(gcd(G[0]+G[3],G[1]+G[2]),b)
        self.assertEqual(gcd(D[0]+D[3],D[1]+D[2]),a)
    def test_control_word(self):
        M,G,D,K=registers(); x,y=pell(1)
        self.assertTrue(all(k%2==0 for k in K))
        self.assertEqual([k//2 for k in K],[x*x+1,x,x*x,x,x*x+1,y*y])
        self.assertEqual(x*x-1,2*y*y)
        self.assertEqual(K[0]+K[4]+K[5],sum(M))
        self.assertEqual(K[1]+K[2]+K[3],30)
        self.assertEqual(sum(K)-K[2],60)
    def test_cycles(self):
        for m,k in [(20,6),(30,12),(60,12),(300,60),(140,6),(27720,12)]:
            self.assertEqual(matrix_order(m),k)
        self.assertEqual((closure(6),closure(12)),(140,27720))
        self.assertEqual((140%20,27720%30,27720%60),(0,0,0))
    def test_channels(self):
        c=Counter(map(channel,range(30)))
        self.assertEqual([c[i] for i in range(8)],[8,2,4,1,8,2,4,1])
        self.assertTrue(all(channel(n)==0 for n in registers()[1]))
        self.assertTrue(all(channel(n)==channel(n+30) for n in range(30)))

if __name__=='__main__': unittest.main(verbosity=2)
