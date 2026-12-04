Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8605606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 19:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pPWPdk99;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bt3MxtlL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 82E0740E99;
	Fri,  4 Dec 2026 19:12:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xjXd9EuhENri; Fri,  4 Dec 2026 19:12:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 363F840E9C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796411526;
	b=GZdFa5LK3jv+eZjz+s0wFPR56+6AhI+2pc1a2bt9NJHbTo70R3ojvk80u6wEQ26UDopT
	 iikI1+KuiUTr6sxtN1sJNqYBFMNk28y7D26Y0uVNx48fjEKjwL9HEG9OWdFI7G31PTDkg
	 iNGE+MPaMm5lqZj4z4niDBTVKOU0w7ar3LIVZtUHqP4XgPZC3RNQGpqbitq9iKmpBOWPM
	 y9U4OFlxdHbTgKSe1B8DiJYv3b2FZpYTp8SbTxTzS87LAG1dwztcbyRKKQIMtwQny5tiA
	 G6+xdiWew0/UQ+W0QGpKeoeb8XFgmYjRp80x/IpEYbZ7LVOf/stQ6zcrbD6Rr62pW1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796411526;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=RG+rc5KVJeU4oAq3h0iOnuu1p3gceydYmfUO9pqtErs=;
	b=T5dW4UEk+ERiuFi2CQvXuZg6Zvg3flQvlqjeHSgJmMjGU88UZxcpuMGglxDN66H2ndWL
	 LUrd4SeVyD9eNVFcUuFAlOI0ciARD64B3U+Tg4cbW2XYkM8TTk8XPtcUDTJv8cMlMOVHf
	 MLG+leuGi9GryrRfnnNF9CIzsrUMnkQ42KL2fyHmO8SIINqWyZZ1rLCNutuvtQRq3kSNv
	 NbLWJKjMgHOZ1k1jubT2+buT3fe7oESWzZpu4UnlavZnIkQJuY96BI18dM1sbkCluEKdk
	 OKcmBElzMW2shDkPYbDwmr1FoE4ND0E1NAXNDHdmsz/Heoi2KzRVzgYFi+kHsj288JQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bt3MxtlL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796411526;
	bh=RG+rc5KVJeU4oAq3h0iOnuu1p3gceydYmfUO9pqtErs=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pPWPdk99pZv9yeD/1/gAfMzBpkL422b6mVBUBq6d549jNymIvEEgU8EOIsTXX3RVw
	 emyqHyDmVUGRnbs3YoP5/68+od8vuWqCmXcl0QjznW4yl8mRsOf0dX7RrRf0uFenb+
	 Zb0N+9sj2/cOxSyZsxqFBGyFDb47LgmQSb8pqnv9zd01Y+iHL8hp8gCL+Y8AJprU23
	 a1SKfehJxgMk8M7KTDFDOP6iJc2wncZ7esaffe7tASi4zREP5qu4RHJxpxzLB8MPen
	 LWCU/gRigUBUJ0IzAlQFYWOx9JPzYrcDmsPaa/GSdCYc572VdLSw/lrp8ZeTF2LrT1
	 +uDnx2Yl+eSCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 363F840E9C;
	Fri,  4 Dec 2026 19:12:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1AA73158
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 19:12:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 007FD40E9C
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 19:12:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rDZIVyXyT-RW for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 19:12:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2859840E99
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.15
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=bt3MxtlL
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2859840E99
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 19:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796411524; x=1827947524; h=date:from:to:subject:message-id;
 bh=RG+rc5KVJeU4oAq3h0iOnuu1p3gceydYmfUO9pqtErs=;
 b=bt3MxtlLV0F0Rzf+2rVvcdozmzPLP2bk+Snbel2avFx8nlZw/c7kWanw
 7Xz17R8E+maeiCV683MKnZYgAvr8GlUd/G4sIFa2B5PEkgZv0eRcf+3VJ
 DZ34UH6CJ3L7gGvj+e3PLKbaW7tzjKcqBt30XoyOA55wqvokTkfUrX5mA
 xNJatd9ShBHuy2Uc0TytLcLIls+XoBdP3oGE+lEkfzKxrMqTaxe5KQEgF
 oCFgLHDGsijrQnKmx/DqVo2IfO37bFS16H64XvtDK6kOk2H2auZPp15wy
 ggVgKMlQslWDiqZyB6mkoaDIPKHy8aLXlzgGpyqXpNlQXSt1tEEpy7O5K g==;
X-CSE-ConnectionGUID: 5Y03nPI8QBy+YOWYaNQUyQ==
X-CSE-MsgGUID: sgp7wvqUTCKSbVd21koNOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5403705"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5403705"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:12:03 -0800
X-CSE-ConnectionGUID: A5suJ6LRR6WqQXkDBp+xRg==
X-CSE-MsgGUID: Kgn2MoBVRlmhXRRifluU6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14143234"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by orviesa002.jf.intel.com with ESMTP; 04 Dec 2026 11:12:01 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZYhK-00000001l08-3G3o;
 Fri, 04 Dec 2026 19:11:58 +0000
Date: Sat, 05 Dec 2026 03:11:38 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-net-queue:dev-queue] BUILD SUCCESS
 3ff2a78aede999f9c3ec80462770ea4183ed40bc
Message-ID: <20261205031138.Dsa6dOHU-lkp@intel.com>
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git dev-queue
branch HEAD: 3ff2a78aede999f9c3ec80462770ea4183ed40bc  i40e: hold mac_filter_hash_lock while validating VF cloud filters

elapsed time: 1475m

configs tested: 285
configs skipped: 6

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    clang-17
arc                   randconfig-1000-20261204    gcc-14.4.0
arc                   randconfig-1001-20261204    gcc-14.4.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          lpc32xx_defconfig    clang-17
arm                   randconfig-1000-20261204    gcc-14.4.0
arm                   randconfig-1001-20261204    gcc-14.4.0
arm                   randconfig-1002-20261204    gcc-14.4.0
arm                   randconfig-1003-20261204    gcc-14.4.0
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2102-20261203    gcc-15.3.0 cocci
arm64                              allnoconfig    gcc-16.2.0
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                randconfig-r2300-20261203    gcc-12.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                 randconfig-r2302-20261203    gcc-12.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon               randconfig-1000-20261204    gcc-11.5.0
hexagon               randconfig-1001-20261204    gcc-11.5.0
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon              randconfig-r2100-20261203    clang-24   cocci
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261204    gcc-14
i386        buildonly-randconfig-1001-20261204    gcc-14
i386        buildonly-randconfig-1002-20261204    gcc-14
i386        buildonly-randconfig-1003-20261204    gcc-14
i386        buildonly-randconfig-1004-20261204    gcc-14
i386        buildonly-randconfig-1005-20261204    gcc-14
i386                  randconfig-1000-20261204    gcc-14
i386                  randconfig-1001-20261204    gcc-14
i386                  randconfig-1002-20261204    gcc-14
i386                  randconfig-1003-20261204    gcc-14
i386                  randconfig-1004-20261204    gcc-14
i386                  randconfig-1005-20261204    gcc-14
i386                  randconfig-1006-20261204    gcc-14
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2005-20261204    gcc-14
i386                  randconfig-2100-20261203    gcc-14     cocci
i386                  randconfig-2101-20261203    gcc-14     cocci
i386                  randconfig-2102-20261203    gcc-14     cocci
i386                  randconfig-2103-20261203    gcc-14     cocci
i386                  randconfig-2104-20261203    gcc-14     cocci
i386                  randconfig-2105-20261203    gcc-14     cocci
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2300-20261203    gcc-14     sparse
i386                  randconfig-2301-20261203    gcc-14     sparse
i386                  randconfig-2302-20261203    gcc-14     sparse
i386                 randconfig-r2102-20261203    clang-22   cocci
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261204    gcc-11.5.0
loongarch             randconfig-1001-20261204    gcc-11.5.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2200-20261203    clang-24   smatch
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5249evb_defconfig    clang-17
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                 randconfig-r2108-20261204    gcc-8.5.0  cocci
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze           randconfig-r2103-20261203    gcc-10.5.0 cocci
microblaze           randconfig-r2304-20261203    gcc-12.5.0 sparse
microblaze           randconfig-r2307-20261204    gcc-15.3.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2200-20261203    clang-17   smatch
mips                 randconfig-r2303-20261203    gcc-12.5.0 sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261204    gcc-11.5.0
nios2                 randconfig-1001-20261204    gcc-11.5.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2200-20261203    gcc-10.5.0 smatch
nios2                randconfig-r2110-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261204    gcc-8.5.0  cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261203    gcc-15.3.0 cocci
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261204    gcc-9.5.0
parisc                randconfig-1001-20261204    gcc-9.5.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc               randconfig-r2104-20261203    gcc-9.5.0  cocci
parisc               randconfig-r2109-20261204    gcc-8.5.0  cocci
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      kmeter1_defconfig    clang-17
powerpc               randconfig-1000-20261204    gcc-9.5.0
powerpc               randconfig-1001-20261204    gcc-9.5.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc              randconfig-r2106-20261204    gcc-8.5.0  cocci
powerpc64             randconfig-1000-20261204    gcc-9.5.0
powerpc64             randconfig-1001-20261204    gcc-9.5.0
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261204    gcc-16.2.0
riscv                 randconfig-1001-20261204    gcc-16.2.0
riscv                 randconfig-2000-20261203    clang-22
riscv                 randconfig-2001-20261203    clang-22
riscv                 randconfig-2002-20261203    clang-22
riscv                 randconfig-2003-20261203    clang-22
riscv                 randconfig-2004-20261203    clang-22
riscv                 randconfig-2005-20261203    clang-22
riscv                 randconfig-2200-20261203    gcc-8.5.0  smatch
riscv                randconfig-r2101-20261203    gcc-15.3.0 cocci
riscv                randconfig-r2309-20261204    gcc-15.3.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261204    gcc-16.2.0
s390                  randconfig-1001-20261204    gcc-16.2.0
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2200-20261203    clang-17   smatch
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                                j2_defconfig    clang-17
sh                  kfr2r09-romimage_defconfig    clang-17
sh                           kfr2r09_defconfig    clang-17
sh                    randconfig-1000-20261204    gcc-16.2.0
sh                    randconfig-1001-20261204    gcc-16.2.0
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                   randconfig-r2105-20261203    gcc-14.4.0 cocci
sh                       rts7751r2d1_defconfig    clang-17
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261203    gcc-12.5.0
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2001-20261203    gcc-8.5.0
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                randconfig-r2301-20261203    gcc-12.5.0 sparse
sparc                randconfig-r2305-20261203    gcc-12.5.0 sparse
sparc                randconfig-r2310-20261204    gcc-15.3.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261203    clang-20
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2001-20261203    gcc-11.5.0
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2200-20261203    clang-24   smatch
sparc64              randconfig-r2105-20261203    gcc-15.3.0 cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261203    gcc-14
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2200-20261203    clang-18   smatch
um                   randconfig-r2306-20261204    gcc-15.3.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261204    clang-22
x86_64                randconfig-1001-20261204    clang-22
x86_64                randconfig-1002-20261204    clang-22
x86_64                randconfig-1003-20261204    clang-22
x86_64                randconfig-1004-20261204    clang-22
x86_64                randconfig-1005-20261204    clang-22
x86_64                randconfig-2000-20261204    gcc-14
x86_64                randconfig-2001-20261204    gcc-14
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2003-20261204    gcc-14
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2100-20261203    clang-22   cocci
x86_64                randconfig-2101-20261203    clang-22   cocci
x86_64                randconfig-2102-20261203    clang-22   cocci
x86_64                randconfig-2103-20261203    clang-22   cocci
x86_64                randconfig-2104-20261203    clang-22   cocci
x86_64                randconfig-2105-20261203    clang-22   cocci
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2300-20261203    gcc-14     sparse
x86_64                randconfig-2301-20261203    gcc-14     sparse
x86_64                randconfig-2302-20261203    gcc-14     sparse
x86_64               randconfig-r2101-20261203    gcc-14     cocci
x86_64               randconfig-r2104-20261203    gcc-15.3.0 cocci
x86_64               randconfig-r2107-20261204    gcc-8.5.0  cocci
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa               randconfig-r2103-20261203    gcc-15.3.0 cocci
xtensa               randconfig-r2311-20261204    gcc-15.3.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
