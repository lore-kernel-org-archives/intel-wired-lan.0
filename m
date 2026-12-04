Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29F0606A334
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 03:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LuT+qgqa;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IC4qrXxf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 815CC40AC0;
	Fri,  4 Dec 2026 03:13:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OVnqJCvmKGmc; Fri,  4 Dec 2026 03:13:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1A93140AD2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796354017;
	b=bS/KgzcFndHyF6fzecz96sPpJajb4ok1q6E1O4tBCAGnBuKupYPon56qhClE7myEBAKq
	 MM9ver+n/z1QeYssVHQjIA/srCaFAUvVEb4Eh3M6Fmr1ho+t8M0hfIFnPioMB+FmbSfht
	 DXYm/Uo2IdARXKtiu9GLXrOim+KJv7pNckDVdAiZP5BoowO5YKTxiB+KMkk+34fTqwzbj
	 eWHf2IZEnxfVz7+fnxNUdDonZTCR1NBJqT85YbxELn/FR5H7hAgP/zgnEJWOsCACP6qxs
	 Bsm1eVndW/8mCh+cWmjLef/5Q0BIerrP6ul/WdT6cxEuDG4OZur1/FmfnL8ofz/0grA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796354017;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=I6fctEY89hbh8vcgOlHD3U5NslQCu/w79dKYhoBTO34=;
	b=BKqwTmv5Xxk5vA22/+9BtwZCSvQQQQlZ6vEE/f8oZlnz8HDRfeC1dDl+Ncpk/LnoVnNO
	 8YDF7P1TxLNLU2DNtM0dFxG9/xxK/MI5E7+wY1KzZWKnCDYv4g8idjKFk02cCnDf76j7Y
	 I8srZxydV+gZ8vhm8CchFC5+lEQEZi2R6NLtHG8Syu/vfjKLLCnx/srao5mbABRJZ6SKe
	 rYZe0M800pkL0GDlNqmgiVxrpAMzMLNrHDsnBlv+Gcg/S64vzJaZiFmCd9gt4ttIWlJm9
	 46TcCDi9dMvD4gttynjRV3tj59fSI/Yhon5m/2OqYHjkyGZGBHXLGjgimBkmmavG1/g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IC4qrXxf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796354017;
	bh=I6fctEY89hbh8vcgOlHD3U5NslQCu/w79dKYhoBTO34=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LuT+qgqasoXf9+KieSqZ29rjHXgCd9SJNdg4Q8IMrhXkltzoUmdp4YqsE6yQMwKyl
	 cLVK10KiLKF6lLCf8e3K7KL2eBHFlTv6vrhVbymcSzsDyC8crkAPu/muHJJhLPVtVg
	 MJKPH4msCHr0C94HI7QMIABUaSlUoudYsphYovSxPZcFrFh+2afeMUze74df2epqee
	 HZe1/vMfjrqEvMsuIp50ERrTs8QHZ2NdlJVjaZK4O8TPb0l5ErAASp3u5k49WuKdST
	 AHiSttabFu/juWl9hPX/5DbG2JkfofU6QlKHbmMBgrNVohGpevSthmjORWFFKyfJyk
	 DO1e/oLx9UyGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1A93140AD2;
	Fri,  4 Dec 2026 03:13:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 753629BA
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 03:13:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 675CA40AD2
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 03:13:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2BI_2Pwc0ef7 for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 03:13:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C52D240AC0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.14;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=IC4qrXxf
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C52D240AC0
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 03:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796354014; x=1827890014; h=date:from:to:subject:message-id;
 bh=I6fctEY89hbh8vcgOlHD3U5NslQCu/w79dKYhoBTO34=;
 b=IC4qrXxf6kJpkD6bT8AGFlNz/+asBpSjxf8N3u4z056jXLYkAr3koci8
 nsipyHXQZHti+MtapYFFfiTpcYJx4ftEPhYfSjDJYqYYVUYNWrv8bRLKC
 hwE+qotz4t6XZIp2BcU1fj4Er/szJzduBkd6IaOhHUDALvaW+JC0Spfi7
 do0jHWhK9NDTfrADL/HVi4+pUU65IsxINW2+RiobJ7XOeZXNE4njYSq50
 Y0usHNECDfYbb3kfYjAdL53vsD3TV6h9lY6YPR1ur1A0cE0Sn8Mvh+8Hc
 oB+fi7egJLnyMzjC2didIA0n6rOQo6jL3oaT/ak3SHzvKaG4HDubzAxL0 g==;
X-CSE-ConnectionGUID: dfZ3q18NRYOqeKuBrtSaJw==
X-CSE-MsgGUID: 5x6L6A27RmyIa25PYsS5CA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5246737"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5246737"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 19:13:33 -0800
X-CSE-ConnectionGUID: bVMm1giPQZ25h1erL5pTBw==
X-CSE-MsgGUID: W2CX4Ch7QDWefcLaoDgTzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14139250"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by fmviesa009.fm.intel.com with ESMTP; 03 Dec 2026 19:13:31 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZJjk-00000001iuH-1ZGS;
 Fri, 04 Dec 2026 03:13:28 +0000
Date: Fri, 04 Dec 2026 11:13:12 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:1GbE] BUILD SUCCESS
 fb7157f846ca1268c1cbeb0d09fed8039d940c93
Message-ID: <20261204111312.CVtI5SeD-lkp@intel.com>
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git 1GbE
branch HEAD: fb7157f846ca1268c1cbeb0d09fed8039d940c93  e100: prevent shift-out-of-bounds in EEPROM access

elapsed time: 1588m

configs tested: 366
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2106-20261203    gcc-8.5.0  cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261203    gcc-8.5.0
arc                   randconfig-1001-20261203    gcc-8.5.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                  randconfig-r2102-20261203    gcc-14.4.0 cocci
arc                  randconfig-r2105-20261203    gcc-14.4.0 cocci
arc                  randconfig-r2107-20261203    gcc-8.5.0  cocci
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                        imx_v6_v7_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261203    gcc-8.5.0
arm                   randconfig-1001-20261203    gcc-8.5.0
arm                   randconfig-1002-20261203    gcc-8.5.0
arm                   randconfig-1003-20261203    gcc-8.5.0
arm                   randconfig-2000-20261203    clang-24
arm                   randconfig-2001-20261203    clang-24
arm                   randconfig-2002-20261203    clang-24
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2111-20261203    gcc-9.5.0  cocci
arm                         vexpress_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261203    clang-24
arm64                 randconfig-1001-20261203    clang-24
arm64                 randconfig-1002-20261203    clang-24
arm64                 randconfig-1003-20261203    clang-24
arm64                 randconfig-2000-20261203    clang-24
arm64                 randconfig-2001-20261203    clang-24
arm64                 randconfig-2002-20261203    clang-24
arm64                 randconfig-2200-20261203    clang-21   smatch
arm64                randconfig-r2105-20261203    gcc-15.3.0 cocci
arm64                randconfig-r2304-20261203    gcc-14.4.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261203    clang-24
csky                  randconfig-1001-20261203    clang-24
csky                  randconfig-2000-20261203    clang-24
csky                  randconfig-2001-20261203    clang-24
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                 randconfig-r2104-20261203    gcc-14.4.0 cocci
csky                 randconfig-r2107-20261203    gcc-14.4.0 cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261203    gcc-11.5.0
hexagon               randconfig-1001-20261203    gcc-11.5.0
hexagon               randconfig-2000-20261203    clang-24
hexagon               randconfig-2001-20261203    clang-24
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon              randconfig-r2100-20261203    gcc-14.4.0 cocci
hexagon              randconfig-r2102-20261203    clang-22   cocci
hexagon              randconfig-r2108-20261203    gcc-9.5.0  cocci
hexagon              randconfig-r2110-20261203    gcc-9.5.0  cocci
hexagon              randconfig-r2300-20261203    gcc-9.5.0  sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261203    clang-22
i386        buildonly-randconfig-1000-20261204    gcc-14
i386        buildonly-randconfig-1001-20261203    clang-22
i386        buildonly-randconfig-1001-20261204    gcc-14
i386        buildonly-randconfig-1002-20261203    clang-22
i386        buildonly-randconfig-1002-20261204    gcc-14
i386        buildonly-randconfig-1003-20261203    clang-22
i386        buildonly-randconfig-1003-20261204    gcc-14
i386        buildonly-randconfig-1004-20261203    clang-22
i386        buildonly-randconfig-1004-20261204    gcc-14
i386        buildonly-randconfig-1005-20261203    clang-22
i386        buildonly-randconfig-1005-20261204    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261203    clang-22
i386                  randconfig-1001-20261203    clang-22
i386                  randconfig-1002-20261203    clang-22
i386                  randconfig-1003-20261203    clang-22
i386                  randconfig-1004-20261203    clang-22
i386                  randconfig-1005-20261203    clang-22
i386                  randconfig-1006-20261203    clang-22
i386                  randconfig-2000-20261203    gcc-14
i386                  randconfig-2001-20261203    gcc-14
i386                  randconfig-2002-20261203    gcc-14
i386                  randconfig-2003-20261203    gcc-14
i386                  randconfig-2004-20261203    gcc-14
i386                  randconfig-2005-20261203    gcc-14
i386                  randconfig-2100-20261203    gcc-14     cocci
i386                  randconfig-2101-20261203    gcc-14     cocci
i386                  randconfig-2102-20261203    gcc-14     cocci
i386                  randconfig-2103-20261203    gcc-14     cocci
i386                  randconfig-2104-20261203    gcc-14     cocci
i386                  randconfig-2105-20261203    gcc-14     cocci
i386                  randconfig-2200-20261203    gcc-14     smatch
i386                  randconfig-2300-20261203    gcc-14     sparse
i386                  randconfig-2301-20261203    gcc-14     sparse
i386                  randconfig-2302-20261203    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261203    gcc-11.5.0
loongarch             randconfig-1001-20261203    gcc-11.5.0
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch            randconfig-r2106-20261203    gcc-8.5.0  cocci
loongarch            randconfig-r2108-20261203    gcc-9.5.0  cocci
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                             mac_defconfig    gcc-16.2.0
m68k                           multi_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                 randconfig-r2103-20261203    gcc-14.4.0 cocci
m68k                 randconfig-r2107-20261203    gcc-8.5.0  cocci
m68k                 randconfig-r2302-20261203    gcc-14.4.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze           randconfig-r2102-20261203    gcc-15.3.0 cocci
microblaze           randconfig-r2108-20261203    gcc-8.5.0  cocci
microblaze           randconfig-r2110-20261203    gcc-8.5.0  cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2200-20261203    clang-17   smatch
mips                 randconfig-r2102-20261203    clang-22   cocci
mips                 randconfig-r2110-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2306-20261203    gcc-11.5.0 sparse
mips                 randconfig-r2306-20261203    gcc-14     sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261203    gcc-11.5.0
nios2                 randconfig-1001-20261203    gcc-11.5.0
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2200-20261203    gcc-10.5.0 smatch
nios2                randconfig-r2103-20261203    gcc-15.3.0 cocci
nios2                randconfig-r2106-20261203    gcc-13.5.0 cocci
nios2                randconfig-r2107-20261203    gcc-13.5.0 cocci
nios2                randconfig-r2108-20261203    gcc-14.4.0 cocci
nios2                randconfig-r2110-20261203    gcc-9.5.0  cocci
nios2                randconfig-r2302-20261203    gcc-9.5.0  sparse
nios2                randconfig-r2310-20261203    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261203    gcc-15.3.0 cocci
openrisc             randconfig-r2109-20261203    gcc-9.5.0  cocci
openrisc             randconfig-r2111-20261203    gcc-14.4.0 cocci
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2200-20261203    gcc-16.2.0 smatch
parisc               randconfig-r2106-20261203    gcc-14.4.0 cocci
parisc               randconfig-r2109-20261203    gcc-8.5.0  cocci
parisc               randconfig-r2307-20261203    gcc-14     sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      ep8248e_defconfig    gcc-16.2.0
powerpc                     mvme5100_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261203    gcc-8.5.0
powerpc               randconfig-2001-20261203    gcc-8.5.0
powerpc               randconfig-2002-20261203    gcc-8.5.0
powerpc               randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc              randconfig-r2100-20261203    clang-22   cocci
powerpc              randconfig-r2106-20261203    gcc-9.5.0  cocci
powerpc              randconfig-r2109-20261203    gcc-13.5.0 cocci
powerpc              randconfig-r2301-20261203    gcc-9.5.0  sparse
powerpc              randconfig-r2305-20261203    gcc-14.4.0 sparse
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261203    gcc-8.5.0
powerpc64             randconfig-2001-20261203    gcc-8.5.0
powerpc64             randconfig-2002-20261203    gcc-8.5.0
powerpc64             randconfig-2200-20261203    gcc-8.5.0  smatch
powerpc64            randconfig-r2101-20261203    clang-22   cocci
powerpc64            randconfig-r2110-20261203    gcc-14.4.0 cocci
powerpc64            randconfig-r2111-20261203    gcc-9.5.0  cocci
powerpc64            randconfig-r2308-20261203    gcc-11.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_virt_defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261203    gcc-13.5.0
riscv                 randconfig-1001-20261203    gcc-13.5.0
riscv                 randconfig-2000-20261203    clang-22
riscv                 randconfig-2001-20261203    clang-22
riscv                 randconfig-2002-20261203    clang-22
riscv                 randconfig-2003-20261203    clang-22
riscv                 randconfig-2004-20261203    clang-22
riscv                 randconfig-2005-20261203    clang-22
riscv                 randconfig-2200-20261203    gcc-8.5.0  smatch
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261203    gcc-13.5.0
s390                  randconfig-1001-20261203    gcc-13.5.0
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2200-20261203    clang-17   smatch
s390                 randconfig-r2101-20261203    clang-22   cocci
s390                 randconfig-r2108-20261203    gcc-13.5.0 cocci
s390                 randconfig-r2307-20261203    gcc-11.5.0 sparse
s390                 randconfig-r2309-20261203    gcc-11.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261203    gcc-13.5.0
sh                    randconfig-1001-20261203    gcc-13.5.0
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                   randconfig-r2109-20261203    gcc-8.5.0  cocci
sh                   randconfig-r2110-20261203    gcc-13.5.0 cocci
sh                           rsk7201_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                randconfig-r2104-20261203    gcc-15.3.0 cocci
sparc                randconfig-r2105-20261203    clang-22   cocci
sparc                randconfig-r2107-20261203    gcc-9.5.0  cocci
sparc                randconfig-r2111-20261203    gcc-13.5.0 cocci
sparc                randconfig-r2300-20261203    gcc-14.4.0 sparse
sparc                randconfig-r2310-20261203    gcc-14     sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2200-20261203    clang-24   smatch
sparc64              randconfig-r2100-20261203    clang-22   cocci
sparc64              randconfig-r2101-20261203    gcc-14.4.0 cocci
sparc64              randconfig-r2104-20261203    clang-22   cocci
sparc64              randconfig-r2106-20261203    gcc-9.5.0  cocci
sparc64              randconfig-r2107-20261203    gcc-9.5.0  cocci
sparc64              randconfig-r2109-20261203    gcc-14.4.0 cocci
sparc64              randconfig-r2305-20261203    gcc-9.5.0  sparse
sparc64              randconfig-r2309-20261203    gcc-14     sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2200-20261203    clang-18   smatch
um                   randconfig-r2101-20261203    gcc-15.3.0 cocci
um                   randconfig-r2103-20261203    clang-22   cocci
um                   randconfig-r2109-20261203    gcc-9.5.0  cocci
um                   randconfig-r2303-20261203    gcc-9.5.0  sparse
um                   randconfig-r2308-20261203    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261203    gcc-13
x86_64      buildonly-randconfig-1001-20261203    gcc-13
x86_64      buildonly-randconfig-1002-20261203    gcc-13
x86_64      buildonly-randconfig-1003-20261203    gcc-13
x86_64      buildonly-randconfig-1004-20261203    gcc-13
x86_64      buildonly-randconfig-1005-20261203    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261203    clang-22
x86_64                randconfig-1000-20261204    clang-22
x86_64                randconfig-1001-20261203    clang-22
x86_64                randconfig-1001-20261204    clang-22
x86_64                randconfig-1002-20261203    clang-22
x86_64                randconfig-1002-20261204    clang-22
x86_64                randconfig-1003-20261203    clang-22
x86_64                randconfig-1003-20261204    clang-22
x86_64                randconfig-1004-20261203    clang-22
x86_64                randconfig-1004-20261204    clang-22
x86_64                randconfig-1005-20261203    clang-22
x86_64                randconfig-1005-20261204    clang-22
x86_64                randconfig-2000-20261203    gcc-14
x86_64                randconfig-2001-20261203    gcc-14
x86_64                randconfig-2002-20261203    gcc-14
x86_64                randconfig-2003-20261203    gcc-14
x86_64                randconfig-2004-20261203    gcc-14
x86_64                randconfig-2005-20261203    gcc-14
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
x86_64               randconfig-r2103-20261203    clang-22   cocci
x86_64               randconfig-r2104-20261203    clang-22   cocci
x86_64               randconfig-r2105-20261203    clang-22   cocci
x86_64               randconfig-r2111-20261203    gcc-8.5.0  cocci
x86_64               randconfig-r2311-20261203    gcc-11.5.0 sparse
x86_64               randconfig-r2311-20261203    gcc-14     sparse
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
xtensa                randconfig-2000-20261203    clang-24
xtensa                randconfig-2001-20261203    clang-24
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa               randconfig-r2108-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2303-20261203    gcc-14.4.0 sparse
xtensa               randconfig-r2304-20261203    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
