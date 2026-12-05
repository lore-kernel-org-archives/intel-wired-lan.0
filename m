Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E39606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  5 Dec 2026 19:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=msRxDlZM;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WdQZFFMf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF7B181099;
	Sat,  5 Dec 2026 19:44:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RLQ-J0NMUgp2; Sat,  5 Dec 2026 19:44:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7DD94810A3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796499884;
	b=PYuqsMqPmTtmxBTvXVY7MRNLna/maisgZZQGMd4wsO0jVSITCLQoIc0b4P55lO+vOqbW
	 8fyziediw96c5LaWVhslj+M8/wb+B180d65ccC4BxhrqTP4JH25AyneYvbvKkTBplZbVa
	 L2ZvcFw4SKqK+bx8tw3JhcUa7Pe+ZHy1BKwmKLKSatHbWB1iReLu8oF8Xc5c4i5QjvzPh
	 bIJVp10fKlXTII9Ifl04rQC1BXV+DdFLwSkUT/hZPIReRYP1i3cSATFkLUEXVWDb4hQ46
	 jFYe0/UxDnNJHkw8FkreaNkv3A6PJCtkMlXeFHinNnlYfG3+V7+vZSzIdq9bv70whXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796499884;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=qtv9WshD8M5QnRuqMMdXsk3c3O2HZ91iTlVCWA0b/4Y=;
	b=ekF2x+ZgOT69eLBBg23JCgdxJLv5xT3OhNdL8cM0dA9BoN9HlK38oy8m2dC7RLXsnSnO
	 d5XJ4VIwwalSIHLwLPZ4TrcqZvYiaVvT1vRoEBDiKyXSProIavyHs5Hi87A1JVQHJa2TJ
	 vEZyJmlQUC6quwBUZ2v+zrlxzmNJ5I+FFanuozyBpqiAcfRgHCJVSD7tXl3cLsU4Zo3P3
	 IJrh1FQH0eKtk1hmiouFyFKSU8Y5b5L9xUVJLF5W+X2l5AwBa9r4zgNsPZcdGl50ASm/U
	 rPDuWkugEEuQPPOgH9EQmdA/gwxhVSqnfOw2US64BCs/crWoSNwe98ZgygJJnUBaisg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796499884;
	bh=qtv9WshD8M5QnRuqMMdXsk3c3O2HZ91iTlVCWA0b/4Y=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=msRxDlZMo5kqnSEzCVvmByW8sKEixs/FMP73LnUgRbv9W2YSlOcjJYK0q9hxZoqod
	 vT0djZA1VT7s7Gpd0r24GcL7X7zQ4Qg9Wo6GJdSmbQbBLkSOPePDaxkrr7WWDi9pk4
	 M09yt+PPqbn7aaDPbmdquR+53kSCvNc/s6KBMxS1mc0R8Q0WUXRscVP3qudnrI4iyh
	 FD+vZVkuDsH00QGHASBeNapwRx0v61AXCczMcSyOafFj4Zv2DNYjg7GZwYpcBHn4Rh
	 BHlewpv7jB5Kz8gmrCv2BEgMV4MhUDaw6gAsL5qSSqW5YVCHb3Ena3hLkHJtnQzkyo
	 iNF2dkApzq19w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7DD94810A3;
	Sat,  5 Dec 2026 19:44:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DCAE52BD
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 19:44:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C31424058A
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 19:44:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q1TFuLY9OX12 for <intel-wired-lan@lists.osuosl.org>;
 Sat,  5 Dec 2026 19:44:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5AF5740589
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=192.198.163.6
X-Greylist: delayed 64 seconds by postgrey-1.37 at util1.osuosl.org;
 Sat, 05 Dec 2026 19:44:41 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=WdQZFFMf
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.6;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5AF5740589
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 19:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796499882; x=1828035882; h=date:from:to:subject:message-id;
 bh=9LP31ntHfyPhiwZQQIminzfnZP0ODSVuT2iP0YxYN0U=;
 b=WdQZFFMfPId7cPp2yroFs+vVyqaj31Tdnl1+FtyuTiOF1ybJSw/Ns7+n
 vS2qT4iVSY1qsnxcabg4Wa6zqrB4mAHn5760SYEIzpY7NC95IBhZkt6K+
 AEjxBzYqf81qp4IwlJXdTT8Wy6MH8kW5FcPDRaoAB3sol7A8GapT79XJb
 ihIpM+PgLPQ3iWQyVrml7fMiKJLD3f03FWwjkD+SN58+9dppxF4+M6UU8
 NLUZNaAC/BbZ1EHQ5LDi75yWL53h6HAh922GCCUJv6sKcKtooi8/W51dk
 QOvkhsE4bk+gt0MH3evjC3ZQ7L+dhEe3H8B7A7htS0MjNxzeGcSts6Wde w==;
X-CSE-ConnectionGUID: Zf+6+2RjTpSJdp+fCMOHSg==
X-CSE-MsgGUID: lMM1uPEGQyC4elDDatNKUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="31698"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="31698"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 05 Dec 2026 11:43:37 -0800
X-CSE-ConnectionGUID: i5FbQ869Ru+MRT92/Tvg8g==
X-CSE-MsgGUID: w4YHCo40RvKBuZKYtWGu2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14650378"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by fmviesa007.fm.intel.com with ESMTP; 05 Dec 2026 11:43:36 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZvfR-00000001mpr-2NsE;
 Sat, 05 Dec 2026 19:43:33 +0000
Date: Sun, 06 Dec 2026 03:43:26 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:10GbE] BUILD SUCCESS
 bf9226055f0b164f3d353026ff14980da90c66fb
Message-ID: <20261206034326.zlWYxsgt-lkp@intel.com>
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git 10GbE
branch HEAD: bf9226055f0b164f3d353026ff14980da90c66fb  ixgbevf: Warn when mailbox API negotiation fails

elapsed time: 791m

configs tested: 338
configs skipped: 6

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261205    gcc-16.2.0
alpha                 randconfig-2001-20261205    gcc-16.2.0
alpha                 randconfig-2200-20261205    gcc-12.5.0 smatch
alpha                randconfig-r2103-20261205    gcc-14     cocci
alpha                randconfig-r2307-20261205    clang-17   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1001-20261205    gcc-15.3.0
arc                   randconfig-2000-20261205    gcc-14.4.0
arc                   randconfig-2001-20261205    gcc-14.4.0
arc                   randconfig-2002-20261205    gcc-14.4.0
arc                   randconfig-2003-20261205    gcc-14.4.0
arc                   randconfig-2004-20261205    gcc-14.4.0
arc                   randconfig-2005-20261205    gcc-14.4.0
arc                  randconfig-r2105-20261205    clang-22   cocci
arc                  randconfig-r2106-20261205    gcc-8.5.0  cocci
arc                  randconfig-r2302-20261205    gcc-11.5.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          at91_dt_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                             mmp2_defconfig    gcc-16.2.0
arm                         multi_v7_defconfig    gcc-16.2.0
arm                           pxa168_defconfig    gcc-16.2.0
arm                              pxa_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-2000-20261205    clang-18
arm                   randconfig-2001-20261205    clang-18
arm                   randconfig-2002-20261205    clang-18
arm                   randconfig-2200-20261205    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261205    clang-22   cocci
arm                          s3c6400_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261205    clang-17
arm64                 randconfig-1001-20261205    clang-17
arm64                 randconfig-1002-20261205    clang-17
arm64                 randconfig-1003-20261205    clang-17
arm64                 randconfig-2000-20261205    clang-18
arm64                 randconfig-2001-20261205    clang-18
arm64                 randconfig-2002-20261205    clang-18
arm64                 randconfig-2200-20261205    clang-24   smatch
arm64                randconfig-r2102-20261205    clang-21   cocci
arm64                randconfig-r2105-20261205    clang-21   cocci
arm64                randconfig-r2301-20261205    clang-17   sparse
arm64                randconfig-r2302-20261205    clang-17   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261205    clang-17
csky                  randconfig-1001-20261205    clang-17
csky                  randconfig-2000-20261205    clang-17
csky                  randconfig-2001-20261205    clang-17
csky                  randconfig-2200-20261205    gcc-16.2.0 smatch
csky                 randconfig-r2108-20261205    gcc-8.5.0  cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261205    gcc-8.5.0
hexagon               randconfig-1001-20261205    gcc-8.5.0
hexagon               randconfig-2000-20261205    clang-17
hexagon               randconfig-2001-20261205    clang-17
hexagon               randconfig-2200-20261205    clang-20   smatch
hexagon              randconfig-r2102-20261205    clang-22   cocci
hexagon              randconfig-r2104-20261205    gcc-14     cocci
hexagon              randconfig-r2304-20261205    clang-17   sparse
hexagon              randconfig-r2305-20261205    clang-17   sparse
hexagon              randconfig-r2311-20261205    gcc-11.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261205    gcc-14
i386                  randconfig-1001-20261205    gcc-14
i386                  randconfig-1002-20261205    gcc-14
i386                  randconfig-1003-20261205    gcc-14
i386                  randconfig-1004-20261205    gcc-14
i386                  randconfig-1005-20261205    gcc-14
i386                  randconfig-1006-20261205    gcc-14
i386                  randconfig-2000-20261205    gcc-14
i386                  randconfig-2001-20261205    gcc-14
i386                  randconfig-2002-20261205    gcc-14
i386                  randconfig-2003-20261205    gcc-14
i386                  randconfig-2004-20261205    gcc-14
i386                  randconfig-2005-20261205    gcc-14
i386                  randconfig-2100-20261205    gcc-14     cocci
i386                  randconfig-2101-20261205    gcc-14     cocci
i386                  randconfig-2102-20261205    gcc-14     cocci
i386                  randconfig-2103-20261205    gcc-14     cocci
i386                  randconfig-2104-20261205    gcc-14     cocci
i386                  randconfig-2105-20261205    gcc-14     cocci
i386                  randconfig-2200-20261205    clang-22   smatch
i386                 randconfig-r2101-20261205    clang-22   cocci
i386                 randconfig-r2303-20261205    clang-17   sparse
i386                 randconfig-r2306-20261205    clang-17   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261205    gcc-8.5.0
loongarch             randconfig-1001-20261205    gcc-8.5.0
loongarch             randconfig-2000-20261205    gcc-16.2.0
loongarch             randconfig-2001-20261205    gcc-16.2.0
loongarch             randconfig-2200-20261205    gcc-15.3.0 smatch
loongarch            randconfig-r2300-20261205    clang-17   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5282evb_defconfig    gcc-16.2.0
m68k                          nettel_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261205    gcc-16.2.0
m68k                  randconfig-2001-20261205    gcc-16.2.0
m68k                  randconfig-2200-20261205    gcc-9.5.0  smatch
m68k                 randconfig-r2101-20261205    gcc-14     cocci
m68k                 randconfig-r2110-20261205    gcc-8.5.0  cocci
m68k                 randconfig-r2305-20261205    gcc-11.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261205    gcc-16.2.0
microblaze            randconfig-2001-20261205    gcc-16.2.0
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           eyeq6_defconfig    gcc-16.2.0
mips                      eyeq6lplus_defconfig    gcc-16.2.0
mips                       maltasmvp_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261205    clang-24
mips                  randconfig-2000-20261205    gcc-16.2.0
mips                  randconfig-2001-20261205    clang-20
mips                  randconfig-2001-20261205    gcc-16.2.0
mips                  randconfig-2002-20261205    gcc-12.5.0
mips                  randconfig-2002-20261205    gcc-16.2.0
mips                  randconfig-2200-20261205    clang-17   smatch
mips                 randconfig-r2300-20261205    gcc-11.5.0 sparse
nios2                          10m50_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261205    gcc-8.5.0
nios2                 randconfig-1001-20261205    gcc-8.5.0
nios2                 randconfig-2000-20261205    gcc-16.2.0
nios2                 randconfig-2001-20261205    gcc-16.2.0
nios2                 randconfig-2200-20261205    gcc-8.5.0  smatch
nios2                randconfig-r2107-20261205    gcc-8.5.0  cocci
nios2                randconfig-r2108-20261205    gcc-8.5.0  cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261205    gcc-16.2.0
openrisc              randconfig-2001-20261205    gcc-16.2.0
openrisc              randconfig-2002-20261205    gcc-14.4.0
openrisc              randconfig-2002-20261205    gcc-16.2.0
openrisc              randconfig-2200-20261205    gcc-16.2.0 smatch
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    gcc-16.2.0
parisc                randconfig-1000-20261205    gcc-16.2.0
parisc                randconfig-1001-20261205    gcc-16.2.0
parisc                randconfig-2000-20261205    gcc-16.2.0
parisc                randconfig-2001-20261205    gcc-16.2.0
parisc                randconfig-2200-20261205    gcc-14.4.0 smatch
parisc               randconfig-r2100-20261205    clang-21   cocci
parisc               randconfig-r2110-20261205    gcc-8.5.0  cocci
parisc               randconfig-r2304-20261205    gcc-11.5.0 sparse
parisc               randconfig-r2309-20261205    clang-17   sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       cm5200_defconfig    gcc-16.2.0
powerpc                         icon_defconfig    gcc-16.2.0
powerpc                  mpc832x_rdb_defconfig    gcc-16.2.0
powerpc                       pcm030_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261205    gcc-16.2.0
powerpc               randconfig-1001-20261205    gcc-16.2.0
powerpc               randconfig-2000-20261205    gcc-10.5.0
powerpc               randconfig-2001-20261205    gcc-10.5.0
powerpc               randconfig-2002-20261205    gcc-10.5.0
powerpc              randconfig-r2301-20261205    gcc-11.5.0 sparse
powerpc64             randconfig-1000-20261205    gcc-16.2.0
powerpc64             randconfig-1001-20261205    gcc-16.2.0
powerpc64             randconfig-2000-20261205    gcc-10.5.0
powerpc64             randconfig-2001-20261205    gcc-10.5.0
powerpc64             randconfig-2002-20261205    gcc-10.5.0
powerpc64             randconfig-2200-20261205    clang-24   smatch
powerpc64            randconfig-r2107-20261205    gcc-8.5.0  cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261205    gcc-15.3.0
riscv                 randconfig-1001-20261205    gcc-15.3.0
riscv                 randconfig-2000-20261205    gcc-11.5.0
riscv                 randconfig-2001-20261205    gcc-11.5.0
riscv                 randconfig-2002-20261205    gcc-11.5.0
riscv                 randconfig-2003-20261205    gcc-11.5.0
riscv                 randconfig-2004-20261205    gcc-11.5.0
riscv                 randconfig-2005-20261205    gcc-11.5.0
riscv                 randconfig-2200-20261205    clang-24   smatch
riscv                randconfig-r2101-20261205    clang-21   cocci
riscv                randconfig-r2111-20261205    gcc-8.5.0  cocci
riscv                randconfig-r2310-20261205    clang-17   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261205    gcc-15.3.0
s390                  randconfig-1001-20261205    gcc-15.3.0
s390                  randconfig-2000-20261205    gcc-9.5.0
s390                  randconfig-2001-20261205    gcc-9.5.0
s390                  randconfig-2002-20261205    gcc-9.5.0
s390                  randconfig-2003-20261205    gcc-9.5.0
s390                  randconfig-2004-20261205    gcc-9.5.0
s390                  randconfig-2005-20261205    gcc-9.5.0
s390                  randconfig-2200-20261205    clang-17   smatch
s390                 randconfig-r2103-20261205    clang-22   cocci
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                              espt_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261205    gcc-15.3.0
sh                    randconfig-1001-20261205    gcc-15.3.0
sh                    randconfig-2000-20261205    gcc-10.5.0
sh                    randconfig-2001-20261205    gcc-10.5.0
sh                    randconfig-2001-20261205    gcc-16.2.0
sh                    randconfig-2002-20261205    gcc-10.5.0
sh                    randconfig-2003-20261205    gcc-10.5.0
sh                    randconfig-2003-20261205    gcc-12.5.0
sh                    randconfig-2004-20261205    gcc-10.5.0
sh                    randconfig-2004-20261205    gcc-16.2.0
sh                    randconfig-2005-20261205    gcc-10.5.0
sh                    randconfig-2005-20261205    gcc-16.2.0
sh                    randconfig-2200-20261205    gcc-16.2.0 smatch
sh                   randconfig-r2103-20261205    clang-21   cocci
sh                   randconfig-r2104-20261205    clang-21   cocci
sh                           rsk7201_defconfig    gcc-16.2.0
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261205    clang-24
sparc                 randconfig-1001-20261205    clang-24
sparc                 randconfig-2000-20261205    clang-22
sparc                 randconfig-2001-20261205    clang-22
sparc                 randconfig-2200-20261205    gcc-16.2.0 smatch
sparc                randconfig-r2102-20261205    gcc-14     cocci
sparc                randconfig-r2109-20261205    gcc-8.5.0  cocci
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261205    clang-24
sparc64               randconfig-1001-20261205    clang-24
sparc64               randconfig-2000-20261205    clang-22
sparc64               randconfig-2001-20261205    clang-22
sparc64               randconfig-2200-20261205    clang-20   smatch
sparc64              randconfig-r2105-20261205    gcc-14     cocci
sparc64              randconfig-r2311-20261205    clang-17   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261205    clang-24
um                    randconfig-1001-20261205    clang-24
um                    randconfig-2000-20261205    clang-22
um                    randconfig-2001-20261205    clang-22
um                    randconfig-2200-20261205    gcc-14     smatch
um                   randconfig-r2104-20261205    clang-22   cocci
um                   randconfig-r2106-20261205    gcc-8.5.0  cocci
um                   randconfig-r2109-20261205    gcc-8.5.0  cocci
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261205    gcc-14
x86_64      buildonly-randconfig-1001-20261205    gcc-14
x86_64      buildonly-randconfig-1002-20261205    gcc-14
x86_64      buildonly-randconfig-1003-20261205    gcc-14
x86_64      buildonly-randconfig-1004-20261205    gcc-14
x86_64      buildonly-randconfig-1005-20261205    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261205    gcc-14
x86_64                randconfig-1001-20261205    gcc-14
x86_64                randconfig-1002-20261205    gcc-14
x86_64                randconfig-1003-20261205    gcc-14
x86_64                randconfig-1004-20261205    gcc-14
x86_64                randconfig-1005-20261205    gcc-14
x86_64                randconfig-2000-20261205    gcc-14
x86_64                randconfig-2001-20261205    gcc-14
x86_64                randconfig-2002-20261205    gcc-14
x86_64                randconfig-2003-20261205    gcc-14
x86_64                randconfig-2004-20261205    gcc-14
x86_64                randconfig-2005-20261205    gcc-14
x86_64                randconfig-2100-20261205    clang-22   cocci
x86_64                randconfig-2101-20261205    clang-22   cocci
x86_64                randconfig-2102-20261205    clang-22   cocci
x86_64                randconfig-2103-20261205    clang-22   cocci
x86_64                randconfig-2104-20261205    clang-22   cocci
x86_64                randconfig-2105-20261205    clang-22   cocci
x86_64                randconfig-2200-20261205    clang-22   smatch
x86_64               randconfig-r2100-20261205    gcc-14     cocci
x86_64               randconfig-r2308-20261205    clang-17   sparse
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
xtensa                            alldefconfig    gcc-16.2.0
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261205    clang-24
xtensa                randconfig-1001-20261205    clang-24
xtensa                randconfig-2000-20261205    clang-17
xtensa                randconfig-2001-20261205    clang-17
xtensa                randconfig-2200-20261205    gcc-14.4.0 smatch
xtensa               randconfig-r2111-20261205    gcc-8.5.0  cocci
xtensa               randconfig-r2306-20261205    gcc-11.5.0 sparse
xtensa               randconfig-r2310-20261205    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
