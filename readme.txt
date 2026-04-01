_______________________________________________________________

A toolbox for quternionic computation, based on the structure-preserving method(SPM).

_______________________________________________________________


1. Introduction
__________________

(1) There are several folders:
      BASICOPS--contains basic operator functions.
      QGMRES-- contains gmres-based algorithms for solving quaternion linear systems..

(2) Demos are provided in the main folder:
    Demo --indicate the three-dimensional signal with applying matlab function: QGMRES.

 These demoes are selected from the following paper:
 Zhigang Jia and Michael K. Ng,''Structure Preserving Quaternion Generalized Minimal Residual Method''.               
     

2. How to use
_________________

Any quaternion matrix, A=A0+A1i+A2j+A3k, is represented as A=[A0,A2,A1,A3]. It is also true for quaternion scalars and vectors. For instance, the three-dimensional signal, X(t)=(R(t),G(t),B(t)), in quaternion matrix form, X(t)=R(t)i+G(t)j+B(t)k can be  represented as  X(t)=[0,R(t),G(t),B(t)].

Before using this toolbox, add all folders and files into the Matlab path. 

Please run Demo.m for introduction.  



3. Contact information
_________________________

  If there is any suggestion or comment, please feel free to contact the following authors:
  
	Zhigang Jia:  School of Mathematics and Statistics, Jiangsu Normal University,
                         Xuzhou, China (zhgjia@jsnu.edu.cn) 

	

4. Copyright
________________

  This work is offered without any warranty either expressed or implied; without even the 
implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE!  

  This is a freeware and can be freely used, distributed, and modified. 



5. Reference:
________________

[1] Z. Jia, M. Wei, and S. Ling. ''A New Structure-Preserving Method for
  Quaternion Hermitian Eigenvalue Problems''. J. Comput. Appl. Math.,
  239:12-24,  2013. 

[2] Z. Jia, M. Wei, M. Zhao and Y. Chen
  ``A new real structure-preserving quaternion QR algorithm''. J. Comput.
  Appl. Math., 343:26-48, 2018.

[3] Z. Jia, M. K. Ng, and G. -J. Song,``A Quaternion Framework for Robust Color Images 
 Completion'',preprint.

[4] Z. Jia, M. K. Ng, and G. -J. Song,``Lanczos Method for Large-Scale
 Quaternion Singular Value Decomposition'',preprint.

