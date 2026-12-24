Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD39606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 17:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=kaeuYTua;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BaE9TKE4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 034E980BCD;
	Thu, 24 Dec 2026 17:47:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o7-xgpAg3JDa; Thu, 24 Dec 2026 17:47:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D7E0180BCE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798134432;
	b=EJuTzH93PM1GSuSCsq5pCjK41h1gyEeHXmZGV7rR8nWsYp1W3nfSzgNBUYhPSdT+gHeD
	 fdllNGEaUE4ZJozu9ynTzxY5w+vLEIN+TuSNd20icjJRCO7Jyvtu45FXUzEWUm4t9lXUx
	 YCAa8c8yQiM+ybAK6AvqS20cUVUqd6yIioH9ZP9C14OZdU0rgSVMys7J1tbaPkylE6PJk
	 XCjVgtjJSJ3h8Hbr/UQKT/XVfzsQcsCRnoKMe79oDwe/pyAMUrUjDylToaC0luzdcLr3L
	 Kaovddai+LDmgFziT5s8riXTP59SbfkSXmGJO+06lxKRUHpCkB/HuaLL5imo5YVyZ+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798134432;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=h+NVNXUb7QuqfYf11/qr3xwxFhnqhOuyU8YlfFhO5qg=;
	b=nb0BRxi/ooh/HBNr4+qhFQqIjE0qi1cJjPSyBoR4xST38sNTo8RlP4I6EHxL489ZLjIa
	 smBAyvvHpP89tMHDq5kbJ5SAAdnDfDWOMXa4LQH3lQa8d9PQkKkYd8Txb+WDkSUfN0/zT
	 RzZo79Yv3AJ5zdcUOGMRSKRhDm3vGTKYsEF96EqZpKc9EMEfQGC3KAFqx1kd6mf5lF4+q
	 UEh502Ut2hGUZ4MaYSbfu3k1WHKhWHVe6HGKLHIxOIycNbk6qCbZXzrs5/d5WH/N4uO+u
	 6z+jIUAqTAqDOiW4O+YS1UYH4QTRMMN9zBLr/Vnw+fPemIlp7hVMsK3if+zDduhjpSQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798134432;
	bh=h+NVNXUb7QuqfYf11/qr3xwxFhnqhOuyU8YlfFhO5qg=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kaeuYTuap4PuIGdxCNf0MSYeWBZA1iBOBj2zC1YCOpAr13zsbDWwmKdTapaXZO2wN
	 XFkaGon2vu1zcIwsxgHdIQtK2hnTW28dL6HQTGeBh/yAnIKJ5QttdBVm4rTaS2Q4ul
	 0Wvg1uAAVongnSbBYReCyh2qL7B1a+iOgvpLGOq9yqzC5ZCSXUcWozJlYH4Cp76KDl
	 Dca6YyYlFdYm1K7OAvUuEiKtgEvLC2PqBD+dmVPirZItioNifRKEaSZpRAWNF2+/wA
	 yNw+PAk3SGWcg3i9oFj3l3HdyCFLpxJQGG0mVPrDmv/tZ8LIG+9XEKwEvvuuPTh4N+
	 r5oXvCNikwgig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7E0180BCE;
	Thu, 24 Dec 2026 17:47:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C65972F5
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 17:47:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ACD44606DC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 17:47:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oLdQMmNS6-95 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 17:47:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 488E1606CE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=BaE9TKE4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 488E1606CE
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 17:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798134430; x=1829670430; h=date:from:to:subject:message-id;
 bh=h+NVNXUb7QuqfYf11/qr3xwxFhnqhOuyU8YlfFhO5qg=;
 b=BaE9TKE4dc8hJcttyp0GYDe7KyCemJxIr8cop/iFJGjNNH1qainMM/Bz
 pQ7LHQ09rcEW4FEKkfAn5Z7JS3Eya6vKGK0AHCY0UuD118EHyel7MhkEF
 F5e26q7ErdgC5xpSKMPyTXr9Ys4c+uaVFRHZSA1MkHal2zEfvqoiK7jr7
 WM/4XwDiV8oOE8IFgBMS3aSmWJjf6TCJcHs1Cm6H+I2kBtPE83K+8vmEF
 yVyeSyPmemVFXijktyHlMZw94RDhZoPp1DOmjzdnrJMEa8MgvwSQLKXXH
 nkGB9cL+Fs5LsMYiss7nG+1T5JFYDeYCwlJm5Jyq8EsGBXdz0v2FZSRaF w==;
X-CSE-ConnectionGUID: FVrGqMjdTBS8MmfPUZjRhw==
X-CSE-MsgGUID: oUnM8iguSsOb1PIzKhJfKw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7156544"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7156544"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 09:47:09 -0800
X-CSE-ConnectionGUID: NztWejxaQyGWJNEjw4A3Vw==
X-CSE-MsgGUID: 2mPdRNG0SzqIdzKs3+A+Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="16739801"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
 by fmviesa001.fm.intel.com with ESMTP; 24 Dec 2026 09:47:07 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xgmu8-000000008nv-2iAP;
 Thu, 24 Dec 2026 17:47:04 +0000
Date: Fri, 25 Dec 2026 01:46:48 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-net-queue:dev-queue] BUILD SUCCESS
 efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3
Message-ID: <20261225014648.yiWyTKlJ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git dev-queue
branch HEAD: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3  e1000e: add Dell Latitude 5450 to disable K1 list

elapsed time: 2872m

configs tested: 239
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-14
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261224    gcc-10.5.0
alpha        randconfig-2001-20261224    gcc-10.5.0
alpha        randconfig-2200-20261224    gcc-10.5.0 smatch
alpha       randconfig-r2305-20261224    gcc-14.4.0 sparse
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                         defconfig    clang-22
arc          randconfig-2000-20261224    gcc-8.5.0
arc          randconfig-2001-20261224    gcc-8.5.0
arc          randconfig-2002-20261224    gcc-8.5.0
arc          randconfig-2003-20261224    gcc-8.5.0
arc          randconfig-2004-20261224    gcc-8.5.0
arc          randconfig-2005-20261224    gcc-8.5.0
arc          randconfig-2006-20261224    clang-17
arc          randconfig-2007-20261224    clang-17
arc          randconfig-2200-20261224    gcc-14.4.0 smatch
arc                   tb10x_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-22
arm                  ep93xx_defconfig    gcc-16.2.0
arm               multi_v4t_defconfig    gcc-16.2.0
arm          randconfig-2000-20261224    gcc-8.5.0
arm          randconfig-2001-20261224    gcc-8.5.0
arm          randconfig-2002-20261224    gcc-8.5.0
arm          randconfig-2003-20261224    clang-17
arm          randconfig-2004-20261224    clang-17
arm          randconfig-2005-20261224    clang-17
arm          randconfig-2006-20261224    clang-17
arm          randconfig-2200-20261224    clang-17   smatch
arm64                    allmodconfig    clang-24
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261224    gcc-8.5.0
arm64        randconfig-2001-20261224    gcc-8.5.0
arm64        randconfig-2002-20261224    gcc-8.5.0
arm64        randconfig-2003-20261224    gcc-14.4.0
arm64        randconfig-2004-20261224    gcc-14.4.0
arm64        randconfig-2005-20261224    gcc-14.4.0
arm64        randconfig-2006-20261224    gcc-14.4.0
arm64        randconfig-2200-20261224    gcc-8.5.0  smatch
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261224    gcc-12.5.0
csky         randconfig-2001-20261224    gcc-12.5.0
csky         randconfig-2002-20261224    gcc-14.4.0
csky         randconfig-2003-20261224    gcc-14.4.0
csky         randconfig-2200-20261224    gcc-14.4.0 smatch
hexagon                  allmodconfig    gcc-14
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261224    gcc-12.5.0
hexagon      randconfig-2001-20261224    gcc-12.5.0
hexagon      randconfig-2002-20261223    clang-24
hexagon      randconfig-2002-20261224    gcc-11.5.0
hexagon      randconfig-2003-20261223    clang-17
hexagon      randconfig-2003-20261224    gcc-11.5.0
hexagon      randconfig-2200-20261224    clang-24   smatch
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-22
i386         randconfig-2000-20261224    gcc-14
i386         randconfig-2001-20261224    gcc-14
i386         randconfig-2002-20261224    gcc-14
i386         randconfig-2003-20261224    gcc-14
i386         randconfig-2004-20261224    gcc-14
i386         randconfig-2005-20261224    gcc-14
i386         randconfig-2006-20261224    clang-23
i386         randconfig-2007-20261224    clang-23
i386         randconfig-2008-20261224    clang-23
i386         randconfig-2009-20261224    clang-23
i386         randconfig-2010-20261224    clang-23
i386         randconfig-2011-20261224    clang-23
i386         randconfig-2012-20261224    clang-23
i386         randconfig-2200-20261224    gcc-14     smatch
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261224    gcc-12.5.0
loongarch    randconfig-2001-20261224    gcc-12.5.0
loongarch    randconfig-2002-20261223    clang-19
loongarch    randconfig-2002-20261224    gcc-11.5.0
loongarch    randconfig-2003-20261223    gcc-16.2.0
loongarch    randconfig-2003-20261224    gcc-11.5.0
loongarch    randconfig-2200-20261224    clang-24   smatch
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261224    gcc-10.5.0
m68k         randconfig-2001-20261224    gcc-10.5.0
m68k         randconfig-2200-20261224    gcc-15.3.0 smatch
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261224    gcc-10.5.0
microblaze   randconfig-2001-20261224    gcc-10.5.0
microblaze   randconfig-2200-20261224    gcc-14.4.0 smatch
microblaze  randconfig-r2100-20261224    gcc-13.5.0 cocci
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                   mtx1_defconfig    gcc-16.2.0
mips         randconfig-2200-20261224    gcc-12.5.0 smatch
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261224    gcc-12.5.0
nios2        randconfig-2001-20261224    gcc-12.5.0
nios2        randconfig-2002-20261223    gcc-8.5.0
nios2        randconfig-2002-20261224    gcc-11.5.0
nios2        randconfig-2003-20261223    gcc-9.5.0
nios2        randconfig-2003-20261224    gcc-11.5.0
nios2        randconfig-2200-20261224    gcc-10.5.0 smatch
nios2       randconfig-r2103-20261224    gcc-13.5.0 cocci
nios2       randconfig-r2303-20261224    gcc-14.4.0 sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2200-20261224    gcc-14.4.0 smatch
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261224    gcc-12.5.0
parisc       randconfig-2001-20261224    gcc-12.5.0
parisc       randconfig-2200-20261224    gcc-12.5.0 smatch
parisc64                    defconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc                  g5_defconfig    gcc-16.2.0
powerpc      randconfig-2200-20261224    gcc-15.3.0 smatch
powerpc64    randconfig-2200-20261224    clang-24   smatch
riscv                    allmodconfig    clang-24
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261224    gcc-8.5.0
riscv        randconfig-2001-20261224    gcc-8.5.0
riscv        randconfig-2002-20261224    gcc-8.5.0
riscv        randconfig-2003-20261224    gcc-8.5.0
riscv        randconfig-2004-20261224    gcc-8.5.0
riscv        randconfig-2005-20261224    gcc-8.5.0
riscv        randconfig-2006-20261224    gcc-10.5.0
riscv        randconfig-2007-20261224    gcc-10.5.0
riscv        randconfig-2200-20261224    gcc-8.5.0  smatch
riscv       randconfig-r2301-20261224    gcc-14.4.0 sparse
riscv       randconfig-r2302-20261224    gcc-14.4.0 sparse
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261224    gcc-8.5.0
s390         randconfig-2001-20261224    gcc-8.5.0
s390         randconfig-2002-20261224    gcc-8.5.0
s390         randconfig-2003-20261224    gcc-8.5.0
s390         randconfig-2004-20261224    gcc-8.5.0
s390         randconfig-2005-20261224    gcc-8.5.0
s390         randconfig-2006-20261224    gcc-10.5.0
s390         randconfig-2007-20261224    gcc-10.5.0
s390         randconfig-2200-20261224    gcc-11.5.0 smatch
sh                       allmodconfig    gcc-14
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                          defconfig    clang-24
sh           randconfig-2000-20261224    gcc-10.5.0
sh           randconfig-2001-20261224    gcc-10.5.0
sh           randconfig-2002-20261224    gcc-10.5.0
sh           randconfig-2003-20261224    gcc-10.5.0
sh           randconfig-2004-20261224    gcc-10.5.0
sh           randconfig-2005-20261224    gcc-10.5.0
sh           randconfig-2006-20261224    gcc-10.5.0
sh           randconfig-2007-20261224    gcc-10.5.0
sh           randconfig-2200-20261224    gcc-16.2.0 smatch
sh          randconfig-r2105-20261224    gcc-13.5.0 cocci
sh          randconfig-r2300-20261224    gcc-14.4.0 sparse
sh                   sh2007_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261224    clang-19
sparc        randconfig-2001-20261224    clang-19
sparc        randconfig-2002-20261224    gcc-16.2.0
sparc        randconfig-2003-20261224    gcc-16.2.0
sparc        randconfig-2200-20261224    gcc-8.5.0  smatch
sparc       randconfig-r2104-20261224    gcc-13.5.0 cocci
sparc       randconfig-r2304-20261224    gcc-14.4.0 sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261224    clang-19
sparc64      randconfig-2001-20261224    clang-19
sparc64      randconfig-2002-20261224    gcc-16.2.0
sparc64      randconfig-2003-20261224    gcc-16.2.0
sparc64      randconfig-2200-20261224    gcc-8.5.0  smatch
um                       allmodconfig    clang-24
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261224    clang-19
um           randconfig-2001-20261224    clang-19
um           randconfig-2002-20261224    gcc-16.2.0
um           randconfig-2003-20261224    gcc-16.2.0
um           randconfig-2200-20261224    clang-23   smatch
um                   x86_64_defconfig    clang-24
x86_64                   allmodconfig    gcc-14
x86_64                    allnoconfig    gcc-16.2.0
x86_64                   allyesconfig    gcc-14
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-1000-20261223    gcc-14
x86_64       randconfig-1001-20261223    gcc-14
x86_64       randconfig-1002-20261223    gcc-14
x86_64       randconfig-1003-20261223    gcc-14
x86_64       randconfig-2006-20261224    clang-23
x86_64       randconfig-2007-20261224    clang-23
x86_64       randconfig-2008-20261224    clang-23
x86_64       randconfig-2009-20261224    clang-23
x86_64       randconfig-2010-20261224    clang-23
x86_64       randconfig-2011-20261224    clang-23
x86_64       randconfig-2200-20261224    gcc-12     smatch
x86_64      randconfig-r2102-20261224    gcc-13.5.0 cocci
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa          audio_kc705_defconfig    gcc-16.2.0
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261224    gcc-12.5.0
xtensa       randconfig-2001-20261224    gcc-12.5.0
xtensa       randconfig-2002-20261224    gcc-16.2.0
xtensa       randconfig-2003-20261224    gcc-16.2.0
xtensa       randconfig-2200-20261224    gcc-16.2.0 smatch
xtensa      randconfig-r2101-20261224    gcc-13.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
