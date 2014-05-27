#Download a CLIP Release

-   [Download CLIP for RHEL 6.3](#clip-for-rhel-63)
-   [Download CLIP for RHEL 6.2](#clip-for-rhel-62)
-   [Download CLIP for RHEL 6.2 Beta](#clip-for-rhel-62-beta)
-   [Download CLIP for RHEL 6.2 Alpha](#clip-for-rhel-62-alpha)
-   [Download CLIP 3.1.4 RHEL 5.5](#clip-314-for-rhel-55)
-   [Download CLIP 3.1.3 RHEL 5.4](#clip-313-for-rhel-54)
-   [Download CLIP 3.1.2 RHEL 5.3](#clip-312-rhel-53)
-   [Download CLIP 3.1.1 RHEL 5.3](#clip-311-rhel-53)
-   [Download RHEL 5.3](#rhel-53)
-   [Download RHEL 5.2](#rhel-52)
-   [Download RHEL 5.1](#rhel-51)
-   [Download RHEL 5](#rhel-5)
-   [Download RHEL 4](#rhel-4)

* * * * *

##CLIP for RHEL 6.3

This is the latest release of CLIP for RHEL 6.3. The release was
officially announced on the CLIP mailing list and is archived here:

<http://oss.tresys.com/pipermail/clip/2012-December/000303.html>

### Grab the git repo and build from source

``` {.wiki}
git clone http://oss.tresys.com/git/clip.git clip
cd clip
git checkout CLIP_RHEL_6.3
make help
```

* * * * *

##CLIP for RHEL 6.2

This is the latest release of CLIP for RHEL 6.2. The release was
officially announced on the CLIP mailing list and is archived here:

<http://oss.tresys.com/pipermail/clip/2012-November/000259.html>

### Grab the git repo and build from source

``` {.wiki}
git clone http://oss.tresys.com/git/clip.git clip
cd clip
git checkout CLIP_RHEL_6.2_Final
make help
```

* * * * *

##CLIP for RHEL 6.2 Beta

Note that this is an Beta release.

### Grab the pre-rolled X86\_64 ISO {#Grabthepre-rolledX86_64ISO}

<http://oss.tresys.com/files/clip/clip-rhel6-2-x86_64-beta.iso>\
 SHA-256:
511ec463cfee13fa4d01b9de3b4bd0e251da1f2948130ec0bc27c0a1b53a49ff\

### Grab the git repo and build from source {#Grabthegitrepoandbuildfromsource2}

``` {.wiki}
git clone http://oss.tresys.com/git/clip.git clip
cd clip
git checkout tags/CLIP_RHEL_6.2_Beta
make help
```

* * * * *

* * * * *

##CLIP for RHEL 6.2 Alpha

Note that this is an Alpha release.

### Grab the pre-rolled X86\_64 ISO

<http://oss.tresys.com/files/clip/clip-rhel6-2-x86_64-alpha.iso>\
 SHA-256:
45ed4035e124fa7bee87527c7526307032da6491e39ff3e00cc4ddd683bc9f14\

### Grab the git repo and build from source

``` {.wiki}
git clone http://oss.tresys.com/git/clip.git clip
cd clip
git checkout tags/CLIP_RHEL_6.2_Alpha
make help
```

* * * * *

##CLIP 3.1.4 for RHEL 5.5

### Dependencies

The Certifiable Linux Integration Platform (CLIP) is based upon a Red
Hat Enterprise Linux 5.5 Server, so these discs are necessary to begin
installation of CLIP. This release is a minor update based on the CLIP
3.1.3 for RHEL 5.4 release. In addition to this, a kickstart script and
some userland packages are needed. The files found below should be
downloaded and installed as described in
[GettingStarted](/projects/clip/wiki/GettingStarted#RHEL5.4).

### Kickstart

> [clip.ks](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/clip-3.1.4/clip.ks)\
>  SHA-1:
> [88d4633eefac210f1e7d1d7649bc9bd061aec8c0](/projects/clip/changeset/88d4633eefac210f1e7d1d7649bc9bd061aec8c0 "No changeset 88d4633eefac210f1e7d1d7649bc9bd061aec8c0 in the repository")\

### Userland Binary Packages

**32 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.i [clip-3.1-4.i386.rpm](h
  **SHA-1 Checksum**      386.rpm](http://oss.tre ttp://oss.tresys.com/pr
                          sys.com/projects/clip/c ojects/clip/chrome/site
                          hrome/site/files/clip-3 /files/clip-3.1.4/i386/
                          .1.4/i386/checkpolicy-1 clip-3.1-4.i386.rpm)
                          .34.7-1.i386.rpm)       [81b553deb66b48084619d6
                          [e15c3df083a16bcc2d559a 6163d958ceb3470694](/pr
                          a60b4293d4a20f6b89](/pr ojects/clip/changeset/8
                          ojects/clip/changeset/e 1b553deb66b48084619d661
                          15c3df083a16bcc2d559aa6 63d958ceb3470694 "No ch
                          0b4293d4a20f6b89 "No ch angeset 81b553deb66b480
                          angeset e15c3df083a16bc 84619d66163d958ceb34706
                          c2d559aa60b4293d4a20f6b 94 in the repository")
                          89 in the repository")  
  ----------------------- ----------------------- -----------------------

**64 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.x [clip-3.1-4.x86\_64.rpm
  **SHA-1 Checksum**      86\_64.rpm](http://oss. ](http://oss.tresys.com
                          tresys.com/projects/cli /projects/clip/chrome/s
                          p/chrome/site/files/cli ite/files/clip-3.1.4/x8
                          p-3.1.4/x86_64/checkpol 6_64/clip-3.1-4.x86_64.
                          icy-1.34.7-1.x86_64.rpm rpm)
                          )                       [489585ac35dac6c5519c0d
                          [e6156f96dbb0e0b16a00cb 01a4bfdfd8c9c06ee0](/pr
                          d8d231c7269985d80c](/pr ojects/clip/changeset/4
                          ojects/clip/changeset/e 89585ac35dac6c5519c0d01
                          6156f96dbb0e0b16a00cbd8 a4bfdfd8c9c06ee0 "No ch
                          d231c7269985d80c "No ch angeset 489585ac35dac6c
                          angeset e6156f96dbb0e0b 5519c0d01a4bfdfd8c9c06e
                          16a00cbd8d231c7269985d8 e0 in the repository")
                          0c in the repository")  
  ----------------------- ----------------------- -----------------------

**Sources**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.s [clip-3.1-4.src.rpm](ht
  **SHA-1 Checksum**      rc.rpm](http://oss.tres tp://oss.tresys.com/pro
                          ys.com/projects/clip/ch jects/clip/chrome/site/
                          rome/site/files/clip-3. files/clip-3.1.4/SRPM/c
                          1.4/SRPM/checkpolicy-1. lip-3.1-4.src.rpm)
                          34.7-1.src.rpm)         [34eecd552b9b5810ae5ff4
                          [0af24a83de3377f0f537cb 4a3120a6d0768de1f1](/pr
                          ffd14185a973fc32ba](/pr ojects/clip/changeset/3
                          ojects/clip/changeset/0 4eecd552b9b5810ae5ff44a
                          af24a83de3377f0f537cbff 3120a6d0768de1f1 "No ch
                          d14185a973fc32ba "No ch angeset 34eecd552b9b581
                          angeset 0af24a83de3377f 0ae5ff44a3120a6d0768de1
                          0f537cbffd14185a973fc32 f1 in the repository")
                          ba in the repository")  
  ----------------------- ----------------------- -----------------------

### SELinux Policy

> [selinux-policy-clip-3.1-4.0.noarch.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/clip-3.1.4/x86_64/selinux-policy-clip-3.1-4.0.noarch.rpm)\
>  SHA-1:
> [c405ba23044fe9cc159d83d1ddb3f7a06f543abe](/projects/clip/changeset/c405ba23044fe9cc159d83d1ddb3f7a06f543abe "No changeset c405ba23044fe9cc159d83d1ddb3f7a06f543abe in the repository")

> [selinux-policy-clip-3.1-4.0.src.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/clip-3.1.4/SRPM/selinux-policy-clip-3.1-4.0.src.rpm)\
>  SHA-1:
> [d74ecac0b2a653c20eab0cfd40f7aa4c54404262](/projects/clip/changeset/d74ecac0b2a653c20eab0cfd40f7aa4c54404262 "No changeset d74ecac0b2a653c20eab0cfd40f7aa4c54404262 in the repository")

* * * * *

##CLIP 3.1.3 for RHEL 5.4

### Dependencies

The Certifiable Linux Integration Platform (CLIP) is based upon a Red
Hat Enterprise Linux 5.4 Server, so these discs are necessary to begin
installation of CLIP. In addition to this, a kickstart script and some
userland packages are needed. The files found below should be downloaded
installed as described in
[GettingStarted](/projects/clip/wiki/GettingStarted#RHEL5.4).

### Kickstart

> [clip.ks](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/clip-3.1.3/clip.ks)\
>  SHA-1:
> [e8eeee778318bfe8efe6f5fd4951292ad670cd76](/projects/clip/changeset/e8eeee778318bfe8efe6f5fd4951292ad670cd76 "No changeset e8eeee778318bfe8efe6f5fd4951292ad670cd76 in the repository")\

### Userland Binary Packages

**32 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.i [clip-3.1-3.i386.rpm](h
  **SHA-1 Checksum**      386.rpm](http://oss.tre ttp://oss.tresys.com/pr
                          sys.com/projects/clip/c ojects/clip/chrome/site
                          hrome/site/files/clip-3 /files/clip-3.1.3/i386/
                          .1.3/i386/checkpolicy-1 clip-3.1-3.i386.rpm)
                          .34.7-1.i386.rpm)       [0197c9eadd5e3e9a92f49c
                          [e15c3df083a16bcc2d559a 823da86c72141046ea](/pr
                          a60b4293d4a20f6b89](/pr ojects/clip/changeset/0
                          ojects/clip/changeset/e 197c9eadd5e3e9a92f49c82
                          15c3df083a16bcc2d559aa6 3da86c72141046ea "No ch
                          0b4293d4a20f6b89 "No ch angeset 0197c9eadd5e3e9
                          angeset e15c3df083a16bc a92f49c823da86c72141046
                          c2d559aa60b4293d4a20f6b ea in the repository")
                          89 in the repository")  
  ----------------------- ----------------------- -----------------------

**64 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.x [clip-3.1-3.x86\_64.rpm
  **SHA-1 Checksum**      86\_64.rpm](http://oss. ](http://oss.tresys.com
                          tresys.com/projects/cli /projects/clip/chrome/s
                          p/chrome/site/files/cli ite/files/clip-3.1.3/x8
                          p-3.1.3/x86_64/checkpol 6_64/clip-3.1-3.x86_64.
                          icy-1.34.7-1.x86_64.rpm rpm)
                          )                       [27f854c996a527b750bc6e
                          [e6156f96dbb0e0b16a00cb a34317d75a49e03526](/pr
                          d8d231c7269985d80c](/pr ojects/clip/changeset/2
                          ojects/clip/changeset/e 7f854c996a527b750bc6ea3
                          6156f96dbb0e0b16a00cbd8 4317d75a49e03526 "No ch
                          d231c7269985d80c "No ch angeset 27f854c996a527b
                          angeset e6156f96dbb0e0b 750bc6ea34317d75a49e035
                          16a00cbd8d231c7269985d8 26 in the repository")
                          0c in the repository")  
  ----------------------- ----------------------- -----------------------

**Sources**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.s [clip-3.1-3.src.rpm](ht
  **SHA-1 Checksum**      rc.rpm](http://oss.tres tp://oss.tresys.com/pro
                          ys.com/projects/clip/ch jects/clip/chrome/site/
                          rome/site/files/clip-3. files/clip-3.1.3/SRPM/c
                          1.3/SRPM/checkpolicy-1. lip-3.1-3.src.rpm)
                          34.7-1.src.rpm)         [3795a4c443783579517766
                          [0af24a83de3377f0f537cb 7966bff4dcdf38e589](/pr
                          ffd14185a973fc32ba](/pr ojects/clip/changeset/3
                          ojects/clip/changeset/0 795a4c44378357951776679
                          af24a83de3377f0f537cbff 66bff4dcdf38e589 "No ch
                          d14185a973fc32ba "No ch angeset 3795a4c44378357
                          angeset 0af24a83de3377f 95177667966bff4dcdf38e5
                          0f537cbffd14185a973fc32 89 in the repository")
                          ba in the repository")  
  ----------------------- ----------------------- -----------------------

### SELinux Policy

> [selinux-policy-clip-3.1-3.0.noarch.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/clip-3.1.3/x86_64/selinux-policy-clip-3.1-3.0.noarch.rpm)\
>  SHA-1:
> [6a4ec9b02118afc5de2066e5efc131ec22c556a0](/projects/clip/changeset/6a4ec9b02118afc5de2066e5efc131ec22c556a0 "No changeset 6a4ec9b02118afc5de2066e5efc131ec22c556a0 in the repository")

> [selinux-policy-clip-3.1-3.0.src.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/clip-3.1.3/SRPM/selinux-policy-clip-3.1-3.0.src.rpm)\
>  SHA-1:
> [3f76ff9ffeb558cec82afc68b0bfeac0bd7e2894](/projects/clip/changeset/3f76ff9ffeb558cec82afc68b0bfeac0bd7e2894 "No changeset 3f76ff9ffeb558cec82afc68b0bfeac0bd7e2894 in the repository")

### Bootable Install Disk

The bootable installation disks contain the bare minimum installation of
a CLIP system (only the packages required by CLIP are on the disk). Due
to license restrictions, these installation disks have been based on
CentOS 5.4 (not RHEL). If you would like to build a RHEL 5.4 based
installation disk, please checkout the branch: RHEL5.4-ISO, and run
"make iso" from the build directory (yum-utils is required).

  -------------- -------------- -------------- -------------- --------------
  **File**       [CLIP-i386.iso [CLIP-x86\_64.
  **Base         ](http://oss.t iso](http://os
  Distribution** resys.com/proj s.tresys.com/p
  **Architecture ects/clip/chro rojects/clip/c
  **             me/site/files/ hrome/site/fil
  **SHA-1        clip-3.1.3/i38 es/clip-3.1.3/
  Checksum**     6/CLIP-i386.is x86_64/CLIP-x8
  **Size**       o)             6_64.iso)
                 CentOS-5.4     CentOS-5.4
                 32-bit         64-bit
                 [37775ff23e8de [499961f5f0959
                 54fd3992d842c6 b4657be8e7cc60
                 f77db237f58ba] 3b6b415349205]
                 (/projects/cli (/projects/cli
                 p/changeset/37 p/changeset/49
                 775ff23e8de54f 9961f5f0959b46
                 d3992d842c6f77 57be8e7cc603b6
                 db237f58ba "No b415349205 "No
                  changeset 377  changeset 499
                 75ff23e8de54fd 961f5f0959b465
                 3992d842c6f77d 7be8e7cc603b6b
                 b237f58ba in t 415349205 in t
                 he repository" he repository"
                 )              )
                 443 MB         493 MB
  -------------- -------------- -------------- -------------- --------------

* * * * *

##CLIP 3.1.2 RHEL 5.3

### Dependencies

The Certifiable Linux Integration Platform (CLIP) is based upon a Red
Hat Enterprise Linux 5.3 Server, so these discs are necessary to begin
installation of CLIP. In addition to this, a kickstart script and some
userland packages are needed. The files found below should be downloaded
installed as described in
[GettingStarted](/projects/clip/wiki/GettingStarted#CLIP3.1.1RHEL5.1).

### Kickstart

> [clip.ks](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/clip3.1.2/clip.ks)\
>  SHA-1:
> [e688f72d2ce99962e40c7b3f21a1c595b5a588b9](/projects/clip/changeset/e688f72d2ce99962e40c7b3f21a1c595b5a588b9 "No changeset e688f72d2ce99962e40c7b3f21a1c595b5a588b9 in the repository")\

### Userland Binary Packages

**32 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.i [clip-3.1-2.i386.rpm](h
  **SHA-1 Checksum**      386.rpm](http://oss.tre ttp://oss.tresys.com/pr
                          sys.com/projects/clip/c ojects/clip/chrome/site
                          hrome/site/files/clip3. /files/clip3.1.2/i386/c
                          1.2/i386/checkpolicy-1. lip-3.1-2.i386.rpm)
                          34.7-1.i386.rpm)        [c2d43d7066c30b3327996c
                          [a1b04606b187dab44915a9 5867560983d9bfbf68](/pr
                          d7c5f560fe86e70918](/pr ojects/clip/changeset/c
                          ojects/clip/changeset/a 2d43d7066c30b3327996c58
                          1b04606b187dab44915a9d7 67560983d9bfbf68 "No ch
                          c5f560fe86e70918 "No ch angeset c2d43d7066c30b3
                          angeset a1b04606b187dab 327996c5867560983d9bfbf
                          44915a9d7c5f560fe86e709 68 in the repository")
                          18 in the repository")  
  ----------------------- ----------------------- -----------------------

**64 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.x [clip-3.1-2.x86\_64.rpm
  **SHA-1 Checksum**      86\_64.rpm](http://oss. ](http://oss.tresys.com
                          tresys.com/projects/cli /projects/clip/chrome/s
                          p/chrome/site/files/cli ite/files/clip3.1.2/x86
                          p3.1.2/x86_64/checkpoli _64/clip-3.1-2.x86_64.r
                          cy-1.34.7-1.x86_64.rpm) pm)
                          [47db98c9b9e24d8bb82e96 [a5f104279c368c11398aa1
                          4b62212fdd0a820a9f](/pr b1dada9eb616cc939a](/pr
                          ojects/clip/changeset/4 ojects/clip/changeset/a
                          7db98c9b9e24d8bb82e964b 5f104279c368c11398aa1b1
                          62212fdd0a820a9f "No ch dada9eb616cc939a "No ch
                          angeset 47db98c9b9e24d8 angeset a5f104279c368c1
                          bb82e964b62212fdd0a820a 1398aa1b1dada9eb616cc93
                          9f in the repository")  9a in the repository")
  ----------------------- ----------------------- -----------------------

**Sources**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.s [clip-3.1-2.src.rpm](ht
  **SHA-1 Checksum**      rc.rpm](http://oss.tres tp://oss.tresys.com/pro
                          ys.com/projects/clip/ch jects/clip/chrome/site/
                          rome/site/files/clip3.1 files/clip3.1.2/SRPM/cl
                          .2/SRPM/checkpolicy-1.3 ip-3.1-2.src.rpm)
                          4.7-1.src.rpm)          [b1bbd5ab387629c41b1162
                          [731fd3da3499773966cd95 e92532d052cc4b5b21](/pr
                          4f1239a45ec1700071](/pr ojects/clip/changeset/b
                          ojects/clip/changeset/7 1bbd5ab387629c41b1162e9
                          31fd3da3499773966cd954f 2532d052cc4b5b21 "No ch
                          1239a45ec1700071 "No ch angeset b1bbd5ab387629c
                          angeset 731fd3da3499773 41b1162e92532d052cc4b5b
                          966cd954f1239a45ec17000 21 in the repository")
                          71 in the repository")  
  ----------------------- ----------------------- -----------------------

### SELinux Policy

> [selinux-policy-clip-3.1-1.1.noarch.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/clip3.1.2/noarch/selinux-policy-clip-3.1-1.1.noarch.rpm)\
>  SHA-1:
> [008ca6111157f610577bead531f10be261a31ba5](/projects/clip/changeset/008ca6111157f610577bead531f10be261a31ba5 "No changeset 008ca6111157f610577bead531f10be261a31ba5 in the repository")

> [selinux-policy-clip-3.1-1.1.src.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/clip3.1.2/SRPM/selinux-policy-clip-3.1-1.1.src.rpm)\
>  SHA-1:
> [33f23dd8f779deea3b27362de30ee15d0c737faf](/projects/clip/changeset/33f23dd8f779deea3b27362de30ee15d0c737faf "No changeset 33f23dd8f779deea3b27362de30ee15d0c737faf in the repository")

* * * * *

##CLIP 3.1.1 RHEL 5.3

### Dependencies

The Certifiable Linux Integration Platform (CLIP) is based upon a Red
Hat Enterprise Linux 5.3 Server, so these discs are necessary to begin
installation of CLIP. In addition to this, a kickstart script and some
userland packages are needed. The files found below should be downloaded
installed as described in
[GettingStarted](/projects/clip/wiki/GettingStarted#CLIP3.1.1RHEL5.1).

### Kickstart

> [clip.ks](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/clip3.3.1/clip.ks)\
>  SHA-1:
> [b59d85206c82639464acd4d566c9146296f12da2](/projects/clip/changeset/b59d85206c82639464acd4d566c9146296f12da2 "No changeset b59d85206c82639464acd4d566c9146296f12da2 in the repository")\

### Userland Binary Packages

**32 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.i [clip-3.1-1.i386.rpm](h
  **SHA-1 Checksum**      386.rpm](http://oss.tre ttp://oss.tresys.com/pr
                          sys.com/projects/clip/c ojects/clip/chrome/site
                          hrome/site/files/rhel5. /files/clip3.3.1/clip-3
                          3/checkpolicy-1.34.7-1. .1-1.i386.rpm)
                          i386.rpm)               [dbecab1b0de1eaf1b6f585
                          [286b8eb7a0e7963710afe9 8f915ed6ac759e2a0b](/pr
                          fa2f662932f536d5b2](/pr ojects/clip/changeset/d
                          ojects/clip/changeset/2 becab1b0de1eaf1b6f5858f
                          86b8eb7a0e7963710afe9fa 915ed6ac759e2a0b "No ch
                          2f662932f536d5b2 "No ch angeset dbecab1b0de1eaf
                          angeset 286b8eb7a0e7963 1b6f5858f915ed6ac759e2a
                          710afe9fa2f662932f536d5 0b in the repository")
                          b2 in the repository")  
  ----------------------- ----------------------- -----------------------

**64 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.x [clip-3.1-1.x86\_64.rpm
  **SHA-1 Checksum**      86\_64.rpm](http://oss. ](http://oss.tresys.com
                          tresys.com/projects/cli /projects/clip/chrome/s
                          p/chrome/site/files/rhe ite/files/clip3.3.1/cli
                          l5.3/checkpolicy-1.34.7 p-3.1-1.x86_64.rpm)
                          -1.x86_64.rpm)          [10593990b723132a7c318e
                          [c58a6ee3a211af49d169c4 1ea852be2ea1e92503](/pr
                          0870500f029042dec7](/pr ojects/clip/changeset/1
                          ojects/clip/changeset/c 0593990b723132a7c318e1e
                          58a6ee3a211af49d169c408 a852be2ea1e92503 "No ch
                          70500f029042dec7 "No ch angeset 10593990b723132
                          angeset c58a6ee3a211af4 a7c318e1ea852be2ea1e925
                          9d169c40870500f029042de 03 in the repository")
                          c7 in the repository")  
  ----------------------- ----------------------- -----------------------

**Sources**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.s [clip-3.1-1.src.rpm](ht
  **SHA-1 Checksum**      rc.rpm](http://oss.tres tp://oss.tresys.com/pro
                          ys.com/projects/clip/ch jects/clip/chrome/site/
                          rome/site/files/rhel5.3 files/clip3.3.1/clip-3.
                          /checkpolicy-1.34.7-1.s 1-1.src.rpm)
                          rc.rpm)                 [32e6fdf84248dce910970f
                          [e1be76b001860bc331eceb 46b45fbbf6001c8954](/pr
                          14487effb287617376](/pr ojects/clip/changeset/3
                          ojects/clip/changeset/e 2e6fdf84248dce910970f46
                          1be76b001860bc331eceb14 b45fbbf6001c8954 "No ch
                          487effb287617376 "No ch angeset 32e6fdf84248dce
                          angeset e1be76b001860bc 910970f46b45fbbf6001c89
                          331eceb14487effb2876173 54 in the repository")
                          76 in the repository")  
  ----------------------- ----------------------- -----------------------

### SELinux Policy

> [selinux-policy-clip-3.1-1.1.noarch.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/clip3.3.1/selinux-policy-clip-3.1-1.1.noarch.rpm)\
>  SHA-1:
> [5fd717f6246760570624c1ffa617e63bdda10fca](/projects/clip/changeset/5fd717f6246760570624c1ffa617e63bdda10fca "No changeset 5fd717f6246760570624c1ffa617e63bdda10fca in the repository")

> [selinux-policy-clip-3.1-1.1.src.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/clip3.3.1/selinux-policy-clip-3.1-1.1.src.rpm)\
>  SHA-1:
> [f430f0502af0accf7d7be901453b43be8c172880](/projects/clip/changeset/f430f0502af0accf7d7be901453b43be8c172880 "No changeset f430f0502af0accf7d7be901453b43be8c172880 in the repository")

* * * * *

##RHEL 5.3

### Dependencies

The Certifiable Linux Integration Platform (CLIP) is based upon a Red
Hat Enterprise Linux 5.3 Server, so these discs are necessary to begin
installation of CLIP. In addition to this, a kickstart script and some
userland packages are needed. The files found below should be downloaded
installed as described in
[GettingStarted](/projects/clip/wiki/GettingStarted#RHEL5.1).

### Kickstart

> [clip.ks](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel5.3/clip.ks)\
>  SHA-1:
> [97c3e2b34cd58bf0c3fc5eee5e2e1ebf78b9bfe9](/projects/clip/changeset/97c3e2b34cd58bf0c3fc5eee5e2e1ebf78b9bfe9 "No changeset 97c3e2b34cd58bf0c3fc5eee5e2e1ebf78b9bfe9 in the repository")\

### Userland Binary Packages

**32 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.i [clip-3.1-0.i386.rpm](h
  **SHA-1 Checksum**      386.rpm](http://oss.tre ttp://oss.tresys.com/pr
                          sys.com/projects/clip/c ojects/clip/chrome/site
                          hrome/site/files/rhel5. /files/rhel5.3/clip-3.1
                          3/checkpolicy-1.34.7-1. -0.i386.rpm)
                          i386.rpm)               [67decb1a1f1a64f3dd52fe
                          [286b8eb7a0e7963710afe9 c5708a09e0f64badf6](/pr
                          fa2f662932f536d5b2](/pr ojects/clip/changeset/6
                          ojects/clip/changeset/2 7decb1a1f1a64f3dd52fec5
                          86b8eb7a0e7963710afe9fa 708a09e0f64badf6 "No ch
                          2f662932f536d5b2 "No ch angeset 67decb1a1f1a64f
                          angeset 286b8eb7a0e7963 3dd52fec5708a09e0f64bad
                          710afe9fa2f662932f536d5 f6 in the repository")
                          b2 in the repository")  
  ----------------------- ----------------------- -----------------------

**64 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.x [clip-3.1-0.x86\_64.rpm
  **SHA-1 Checksum**      86\_64.rpm](http://oss. ](http://oss.tresys.com
                          tresys.com/projects/cli /projects/clip/chrome/s
                          p/chrome/site/files/rhe ite/files/rhel5.3/clip-
                          l5.3/checkpolicy-1.34.7 3.1-0.x86_64.rpm)
                          -1.x86_64.rpm)          [5635e2c56e5491da794497
                          [c58a6ee3a211af49d169c4 1ff782caeae3418c56](/pr
                          0870500f029042dec7](/pr ojects/clip/changeset/5
                          ojects/clip/changeset/c 635e2c56e5491da7944971f
                          58a6ee3a211af49d169c408 f782caeae3418c56 "No ch
                          70500f029042dec7 "No ch angeset 5635e2c56e5491d
                          angeset c58a6ee3a211af4 a7944971ff782caeae3418c
                          9d169c40870500f029042de 56 in the repository")
                          c7 in the repository")  
  ----------------------- ----------------------- -----------------------

### SELinux Policy

> [selinux-policy-clip-3.1-0.noarch.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel5.3/selinux-policy-clip-3.1-0.noarch.rpm)\
>  SHA-1:
> [0a556dd8dc9bd236ee89865fa82c06ad6d050d46](/projects/clip/changeset/0a556dd8dc9bd236ee89865fa82c06ad6d050d46 "No changeset 0a556dd8dc9bd236ee89865fa82c06ad6d050d46 in the repository")

> [selinux-policy-clip-3.1-0.src.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel5.3/selinux-policy-clip-3.1-0.src.rpm)\
>  SHA-1:
> [edcb88aa3278f7e472bd2bfad8ae48ab79332ccc](/projects/clip/changeset/edcb88aa3278f7e472bd2bfad8ae48ab79332ccc "No changeset edcb88aa3278f7e472bd2bfad8ae48ab79332ccc in the repository")

* * * * *

##RHEL 5.2

### Dependencies

The Certifiable Linux Integration Platform (CLIP) is based upon a Red
Hat Enterprise Linux 5.2 Server, so these discs are necessary to begin
installation of CLIP. In addition to this, a kickstart script and some
userland packages are needed. The files found below should be downloaded
installed as described in
[GettingStarted](/projects/clip/wiki/GettingStarted#RHEL5.1).

### Kickstart

> [clip.ks](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel5.2/clip.ks)\
>  SHA-1:
> [aa734846c72e7796ef37198e5a4515940f95ab80](/projects/clip/changeset/aa734846c72e7796ef37198e5a4515940f95ab80 "No changeset aa734846c72e7796ef37198e5a4515940f95ab80 in the repository")\

### Userland Binary Packages

**32 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.i [clip-2.0-1.i386.rpm](h
  **SHA-1 Checksum**      386.rpm](http://oss.tre ttp://oss.tresys.com/pr
                          sys.com/projects/clip/c ojects/clip/chrome/site
                          hrome/site/files/rhel5. /files/rhel5.2/clip-2.0
                          2/checkpolicy-1.34.7-1. -1.i386.rpm)
                          i386.rpm)               [b82f7ac00b36f242688ba9
                          [539d0619f24882bc0398b1 4342a365d8e5b40b5e](/pr
                          5ae69d9d7a4bbc7d00](/pr ojects/clip/changeset/b
                          ojects/clip/changeset/5 82f7ac00b36f242688ba943
                          39d0619f24882bc0398b15a 42a365d8e5b40b5e "No ch
                          e69d9d7a4bbc7d00 "No ch angeset b82f7ac00b36f24
                          angeset 539d0619f24882b 2688ba94342a365d8e5b40b
                          c0398b15ae69d9d7a4bbc7d 5e in the repository")
                          00 in the repository")  
  ----------------------- ----------------------- -----------------------

**64 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.x [clip-2.0-1.x86\_64.rpm
  **SHA-1 Checksum**      86\_64.rpm](http://oss. ](http://oss.tresys.com
                          tresys.com/projects/cli /projects/clip/chrome/s
                          p/chrome/site/files/rhe ite/files/rhel5.2/clip-
                          l5.2/checkpolicy-1.34.7 2.0-1.x86_64.rpm)
                          -1.x86_64.rpm)          [2a1c8af92f99a51417885d
                          [1ba5b249ca74c51768117a 898d8f9dc3d7baf47e](/pr
                          e21b719226c06a5c35](/pr ojects/clip/changeset/2
                          ojects/clip/changeset/1 a1c8af92f99a51417885d89
                          ba5b249ca74c51768117ae2 8d8f9dc3d7baf47e "No ch
                          1b719226c06a5c35 "No ch angeset 2a1c8af92f99a51
                          angeset 1ba5b249ca74c51 417885d898d8f9dc3d7baf4
                          768117ae21b719226c06a5c 7e in the repository")
                          35 in the repository")  
  ----------------------- ----------------------- -----------------------

**Sources**

  ----------------------- ----------------------- -----------------------
  **Description**         checkpolicy             clip
  **RPM Package**         [checkpolicy-1.34.7-1.s [clip-2.0-1.src.rpm](ht
  **SHA-1 Checksum**      rc.rpm](http://oss.tres tp://oss.tresys.com/pro
                          ys.com/projects/clip/ch jects/clip/chrome/site/
                          rome/site/files/rhel5.2 files/rhel5.2/clip-2.0-
                          /checkpolicy-1.34.7-1.s 1.src.rpm)
                          rc.rpm)                 [1afda630de1d4f4a72f35e
                          [e1be76b001860bc331eceb 695ad603ba643d0606](/pr
                          14487effb287617376](/pr ojects/clip/changeset/1
                          ojects/clip/changeset/e afda630de1d4f4a72f35e69
                          1be76b001860bc331eceb14 5ad603ba643d0606 "No ch
                          487effb287617376 "No ch angeset 1afda630de1d4f4
                          angeset e1be76b001860bc a72f35e695ad603ba643d06
                          331eceb14487effb2876173 06 in the repository")
                          76 in the repository")  
  ----------------------- ----------------------- -----------------------

### SELinux Policy

> [selinux-policy-clip-3.0-1.noarch.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel5.2/selinux-policy-clip-3.0-1.noarch.rpm)\
>  SHA-1:
> [23571b866338aef5a8406fcda4659717e732c5ec](/projects/clip/changeset/23571b866338aef5a8406fcda4659717e732c5ec "No changeset 23571b866338aef5a8406fcda4659717e732c5ec in the repository")

> [selinux-policy-clip-3.0-1.src.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel5.2/selinux-policy-clip-3.0-1.src.rpm)\
>  SHA-1:
> [8f24a53ee772396d802465b8fdc600e2fde86945](/projects/clip/changeset/8f24a53ee772396d802465b8fdc600e2fde86945 "No changeset 8f24a53ee772396d802465b8fdc600e2fde86945 in the repository")

* * * * *

##RHEL 5.1

### Dependencies

The Certifiable Linux Integration Platform (CLIP) is based upon a Red
Hat Enterprise Linux 5.1 Server, so these discs are necessary to begin
installation of CLIP. In addition to this, a kickstart script and some
userland packages are needed. The files found below should be downloaded
installed as described in
[GettingStarted](/projects/clip/wiki/GettingStarted#RHEL5.1).

### Kickstart

> [clip.ks](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel5.1/clip.ks)\
>  SHA-1:
> [d753db1944ce365052b0e2c7cdded927b9060b5b](/projects/clip/changeset/d753db1944ce365052b0e2c7cdded927b9060b5b "No changeset d753db1944ce365052b0e2c7cdded927b9060b5b in the repository")\

### Userland Binary Packages

  ----------------------- ----------------------- -----------------------
  **Description**         clip                    clip
  **RPM Package**         [clip-2.0-2.RHEL5.1.i38 [clip-2.0-2.RHEL5.1.x86
  **SHA-1 Checksum**      6.rpm](http://oss.tresy \_64.rpm](http://oss.tr
                          s.com/projects/clip/chr esys.com/projects/clip/
                          ome/site/files/rhel5.1/ chrome/site/files/rhel5
                          clip-2.0-2.RHEL5.1.i386 .1/clip-2.0-2.RHEL5.1.x
                          .rpm)                   86_64.rpm)
                          [a2a59cf91499cc3229f0c9 [8989daa5e14a038bec053c
                          394eed24094d44bcf6](/pr 7c61da756e4ff5678a](/pr
                          ojects/clip/changeset/a ojects/clip/changeset/8
                          2a59cf91499cc3229f0c939 989daa5e14a038bec053c7c
                          4eed24094d44bcf6 "No ch 61da756e4ff5678a "No ch
                          angeset a2a59cf91499cc3 angeset 8989daa5e14a038
                          229f0c9394eed24094d44bc bec053c7c61da756e4ff567
                          f6 in the repository")  8a in the repository")
  ----------------------- ----------------------- -----------------------

### Userland Source Packages

  ----------------------- ----------------------- -----------------------
  **Description**         clip                    iptables
  **RPM Package**         [clip-2.0-2.src.rpm](ht [iptables-1.3.5-1.2.1.9
  **SHA-1 Checksum**      tp://oss.tresys.com/pro 9.src.rpm](http://oss.t
                          jects/clip/chrome/site/ resys.com/projects/clip
                          files/rhel5.1/clip-2.0- /chrome/site/files/rhel
                          2.src.rpm)              5.1/iptables-1.3.5-1.2.
                          [b08ec5b7bcad79febce800 1.99.src.rpm)
                          6fac30396ba14fe7b7](/pr [a03a4426163e56fe97ee6f
                          ojects/clip/changeset/b 9e2e5349c2f158a637](/pr
                          08ec5b7bcad79febce8006f ojects/clip/changeset/a
                          ac30396ba14fe7b7 "No ch 03a4426163e56fe97ee6f9e
                          angeset b08ec5b7bcad79f 2e5349c2f158a637 "No ch
                          ebce8006fac30396ba14fe7 angeset a03a4426163e56f
                          b7 in the repository")  e97ee6f9e2e5349c2f158a6
                                                  37 in the repository")
  ----------------------- ----------------------- -----------------------

### SELinux Policy

> [selinux-policy-clip-2.0-3.noarch.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel5.1/selinux-policy-clip-2.0-3.noarch.rpm)\
>  SHA-1:
> [eb3a836e18ac827754fd46a3857db845b1366592](/projects/clip/changeset/eb3a836e18ac827754fd46a3857db845b1366592 "No changeset eb3a836e18ac827754fd46a3857db845b1366592 in the repository")

> [selinux-policy-clip-2.0-3.src.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel5.1/selinux-policy-clip-2.0-3.src.rpm)\
>  SHA-1:
> [327f5437183878d1e79f077bfbc3ef25c4818e69](/projects/clip/changeset/327f5437183878d1e79f077bfbc3ef25c4818e69 "No changeset 327f5437183878d1e79f077bfbc3ef25c4818e69 in the repository")

* * * * *

##RHEL 5 

### Dependencies

The Certifiable Linux Integration Platform (CLIP) is based upon a Red
Hat Enterprise Linux 5 Server, so these discs are necessary to begin
installation of CLIP. In addition to this, a kickstart script and some
userland packages are needed. The files found below should be downloaded
installed as described in
[GettingStarted](/projects/clip/wiki/GettingStarted#RHEL5).

### Kickstart

> [clip.ks](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel5/clip.ks)\
>  SHA-1:
> [8979426eb4f9a062a4dd11620a2ed7e3ab890073](/projects/clip/changeset/8979426eb4f9a062a4dd11620a2ed7e3ab890073 "No changeset 8979426eb4f9a062a4dd11620a2ed7e3ab890073 in the repository")\

### Userland Binary Packages

  ----------------------- ----------------------- -----------------------
  **Description**         clip                    clip
  **RPM Package**         [clip-2.0-1.RHEL5.i386. [clip-2.0-1.RHEL5.x86\_
  **SHA-1 Checksum**      rpm](http://oss.tresys. 64.rpm](http://oss.tres
                          com/projects/clip/chrom ys.com/projects/clip/ch
                          e/site/files/rhel5/clip rome/site/files/rhel5/c
                          -2.0-1.RHEL5.i386.rpm)  lip-2.0-1.RHEL5.x86_64.
                          [c546fe953f98a7f9ab773c rpm)
                          fb97ca6f6139ab6836](/pr [452e2699aa98d19f8f6637
                          ojects/clip/changeset/c 41a163a5cf3b93741d](/pr
                          546fe953f98a7f9ab773cfb ojects/clip/changeset/4
                          97ca6f6139ab6836 "No ch 52e2699aa98d19f8f663741
                          angeset c546fe953f98a7f a163a5cf3b93741d "No ch
                          9ab773cfb97ca6f6139ab68 angeset 452e2699aa98d19
                          36 in the repository")  f8f663741a163a5cf3b9374
                                                  1d in the repository")
  ----------------------- ----------------------- -----------------------

### Userland Source Packages

  ----------------------- ----------------------- -----------------------
  **Description**         clip
  **RPM Package**         [clip-2.0-1.src.rpm](ht
  **SHA-1 Checksum**      tp://oss.tresys.com/pro
                          jects/clip/chrome/site/
                          files/rhel5/clip-2.0-1.
                          src.rpm)
                          [70a86706702695b619ccc4
                          1c4f0909ce728f919c](/pr
                          ojects/clip/changeset/7
                          0a86706702695b619ccc41c
                          4f0909ce728f919c "No ch
                          angeset 70a86706702695b
                          619ccc41c4f0909ce728f91
                          9c in the repository")
  ----------------------- ----------------------- -----------------------

### SELinux Policy

> [selinux-policy-clip-2.0-1.noarch.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel5/selinux-policy-clip-2.0-1.noarch.rpm)\
>  SHA-1:
> [e976677a9c6219fba3ccda060fa8815fdc59920e](/projects/clip/changeset/e976677a9c6219fba3ccda060fa8815fdc59920e "No changeset e976677a9c6219fba3ccda060fa8815fdc59920e in the repository")

> [selinux-policy-clip-2.0-1.src.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel5/selinux-policy-clip-2.0-1.src.rpm)\
>  SHA-1:
> [d0ffc2b506900f8d2d36e5ad91af68245429a423](/projects/clip/changeset/d0ffc2b506900f8d2d36e5ad91af68245429a423 "No changeset d0ffc2b506900f8d2d36e5ad91af68245429a423 in the repository")

* * * * *

##RHEL 4 

### Dependencies

The Certifiable Linux Integration Platform (CLIP) is based upon a Red
Hat Enterprise Linux 4 Enterprise Server, Update 5 system, so these
discs are necessary to begin installation of CLIP. In addition to this,
a kickstart script and some userland packages are needed. The files
found on this page should be downloaded and installed as described in
[GettingStarted](/projects/clip/wiki/GettingStarted#RHEL4).

### All Files

> [clip-files-1.0-5.i386.tar.gz](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel4/clip-files-1.0-5.i386.tar.gz)\
>  SHA-1:
> [ab56bce6c5612a13d88787cccc567cc1cee44355](/projects/clip/changeset/ab56bce6c5612a13d88787cccc567cc1cee44355 "No changeset ab56bce6c5612a13d88787cccc567cc1cee44355 in the repository")\
>
> [clip-files-1.0-5.x86\_64.tar.gz](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel4/clip-files-1.0-5.x86_64.tar.gz)\
>  SHA-1:
> [081d8ef211227357d40bd8e7f481a9d0a80a0be3](/projects/clip/changeset/081d8ef211227357d40bd8e7f481a9d0a80a0be3 "No changeset 081d8ef211227357d40bd8e7f481a9d0a80a0be3 in the repository")\

### Kickstart

> [clip.ks](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel4/clip.ks)\
>  SHA-1:
> [f08babe9ab29a40b8e5e39adcf2db4c09da9124a](/projects/clip/changeset/f08babe9ab29a40b8e5e39adcf2db4c09da9124a "No changeset f08babe9ab29a40b8e5e39adcf2db4c09da9124a in the repository")\

### Userland Binary Packages {#UserlandBinaryPackages8}

-   [Downloads 32 bit Userland Binary Packages](#32bit)
-   [Downloads 64 bit Userland Binary Packages](#64bit)

**32 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         libsepol                libselinux
  **RPM Package**         [libsepol-1.14-1.clip.i [libselinux-1.32-1.clip
  **SHA-1 Checksum**      386.rpm](http://oss.tre .i386.rpm](http://oss.t
                          sys.com/projects/clip/c resys.com/projects/clip
                          hrome/site/files/rhel4/ /chrome/site/files/rhel
                          libsepol-1.14-1.clip.i3 4/libselinux-1.32-1.cli
                          86.rpm)                 p.i386.rpm)
                          [9bee198374c481fb6c62ce [b775f9e9b7e52660b0702b
                          71e2d587166e089178](/pr 0b1107e66376736374](/pr
                          ojects/clip/changeset/9 ojects/clip/changeset/b
                          bee198374c481fb6c62ce71 775f9e9b7e52660b0702b0b
                          e2d587166e089178 "No ch 1107e66376736374 "No ch
                          angeset 9bee198374c481f angeset b775f9e9b7e5266
                          b6c62ce71e2d587166e0891 0b0702b0b1107e663767363
                          78 in the repository")  74 in the repository")
  ----------------------- ----------------------- -----------------------

**64 bit**

  ----------------------- ----------------------- -----------------------
  **Description**         libsepol                libselinux
  **RPM Package**         [libsepol-1.14-1.clip.x [libselinux-1.32-1.clip
  **SHA-1 Checksum**      86\_64.rpm](http://oss. .x86\_64.rpm](http://os
                          tresys.com/projects/cli s.tresys.com/projects/c
                          p/chrome/site/files/rhe lip/chrome/site/files/r
                          l4/libsepol-1.14-1.clip hel4/libselinux-1.32-1.
                          .x86_64.rpm)            clip.x86_64.rpm)
                          [1590b43e13db16e8abd760 [7478a8d68240298ad9f771
                          e22af5d295072d509c](/pr 4f17038ec6bf64b90b](/pr
                          ojects/clip/changeset/1 ojects/clip/changeset/7
                          590b43e13db16e8abd760e2 478a8d68240298ad9f7714f
                          2af5d295072d509c "No ch 17038ec6bf64b90b "No ch
                          angeset 1590b43e13db16e angeset 7478a8d68240298
                          8abd760e22af5d295072d50 ad9f7714f17038ec6bf64b9
                          9c in the repository")  0b in the repository")
  ----------------------- ----------------------- -----------------------

### Userland Source Packages

  ----------------------- ----------------------- -----------------------
  **Description**         libselinux              libsepol
  **RPM Package**         [libselinux-1.32-1.clip [libsepol-1.14-1.clip.s
  **SHA-1 Checksum**      .src.rpm](http://oss.tr rc.rpm](http://oss.tres
                          esys.com/projects/clip/ ys.com/projects/clip/ch
                          chrome/site/files/rhel4 rome/site/files/rhel4/l
                          /libselinux-1.32-1.clip ibsepol-1.14-1.clip.src
                          .src.rpm)               .rpm)
                          [52db2bc641cb001fef9a4f [fba6ad6554fa7b47551d0a
                          5d82656ea94a9d0abf](/pr 32eb682730cfc9c209](/pr
                          ojects/clip/changeset/5 ojects/clip/changeset/f
                          2db2bc641cb001fef9a4f5d ba6ad6554fa7b47551d0a32
                          82656ea94a9d0abf "No ch eb682730cfc9c209 "No ch
                          angeset 52db2bc641cb001 angeset fba6ad6554fa7b4
                          fef9a4f5d82656ea94a9d0a 7551d0a32eb682730cfc9c2
                          bf in the repository")  09 in the repository")
  ----------------------- ----------------------- -----------------------

### SELinux Policy

> [selinux-policy-clip-1.0-5.noarch.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel4/selinux-policy-clip-1.0-5.noarch.rpm)\
>  SHA-1:
> [3c331d381114a34fa4d214539211a0e399ae0d0d](/projects/clip/changeset/3c331d381114a34fa4d214539211a0e399ae0d0d "No changeset 3c331d381114a34fa4d214539211a0e399ae0d0d in the repository")\

> [selinux-policy-clip-1.0-5.src.rpm](https://raw.githubusercontent.com/wiki/TresysTechnology/clip/files/files/rhel4/selinux-policy-clip-1.0-5.src.rpm)\

> SHA-1:
> [ca48336f5e2a12475748958fd17a28e824c6c4b7](/projects/clip/changeset/ca48336f5e2a12475748958fd17a28e824c6c4b7 "No changeset ca48336f5e2a12475748958fd17a28e824c6c4b7 in the repository")\
