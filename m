Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667B0606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 22:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fwVMJN4g;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YakV84d8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 39C8980D9F;
	Sun, 20 Dec 2026 22:55:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I1brqFjDbJd9; Sun, 20 Dec 2026 22:55:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 77E4B80D9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797807347;
	b=XkoC3c/OrhHmpzHYe8N2oHL1Wc62RuIdG/Xwq6QWcdOTxY/J6qHdswEX2S5rKblp/9s9
	 4Xs5F9f57ofax9ikWCc3CYZZBQb1rlko/zFA3MVwy/y0YXtUg4XAYCUblIvDt8jUojniP
	 ej4ZWKxGT7KYuBxgrlFmJBzzptIQ4l1zb3aG0fKVtWwODzIUUAaDQRhL+yP9aAX4yiETX
	 2SuiQ1hU3RDNFl2ZEj8YQB54Hebp+REfHsSYT0GpsSV7U/xNk7MhPqUTmWsXG3O6ADCMz
	 U/MWs189CltmiCxWHEqKK9YgCs7T3FBrV3O9+cV7fTrq7lSlhXmVEji/c1AyxeqCtAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797807347;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=tFPhsm/z6zQFxrcfkM0BAbOh7leyaYf2WJXIEM0THVw=;
	b=TJJ8uX5s4i8oFxTJgLMvXAzeh5b7351OdNbZgAY7/yh70WJcH5uCm5Bhp8lQsAAxTsrd
	 8Gj83dGKsAos4WY6/48NfDyGR4TFnO/3OFyzXy9Onb6vBLyHUEBiYsBnzI8cMkt3P+HJM
	 d09noU9VErURiM9jynyPuUnfr4hd+QxZoz1OSPUdJBeoQtTNbb6h3IspF8g7+97syYzdn
	 kQ5khx6AO9QZoy8FvPN/STLHcipKovO9SQFC8T+R9+qoaK/bZtO6Ej+OUiEbeKVow4kfL
	 E7O+QditU7M94LDPOYA6IVm/k67gsjXla00ZWeWagDvJBVMO0l1ISwpXIKhgSDvBCuQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797807347;
	bh=tFPhsm/z6zQFxrcfkM0BAbOh7leyaYf2WJXIEM0THVw=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fwVMJN4gdVCPntjb947EXraCmz0AvQL9Cpgt32NAuEZTs/MftE9Zf21xpu0fwo5/y
	 SbaZFR8MxASmdlRnGHisxAwZXCtMethyt9xnJtJYu+5Vw+8c0bHpVJomLxPgae46Ei
	 7CHcOY5ybM1VwgZgH1bxFs9PGV18tpWId0it3JuH/zVWqgNkNsO7vKMzV5D3DIRkY2
	 wfWpYdn+pP2FdCHqp97u5VH6c5hly4g6qKkip0lCy1eIUjfsAsX0CIrBXB1taA3Rjt
	 WZQnV499OY96V8TPgIkT7DAYNFaTVqyHnN/IFi+u6lYIPcNbhlD7L4Hq6R2q/R5fjj
	 1TkA1J5ayxNwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 77E4B80D9C;
	Sun, 20 Dec 2026 22:55:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 769422A8
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 22:55:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5CC4C40076
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 22:55:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P09J5f1QFBUH for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 22:55:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0B7974006F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=192.198.163.6
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.6;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=YakV84d8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0B7974006F
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 22:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797807344; x=1829343344; h=date:from:to:subject:message-id;
 bh=sPNySVcJ4Fpn7yTqav7YmKWyzoW4Y2umRaZrFVn3Jt4=;
 b=YakV84d8sfHroN8a7rX3aKnX1hcH7hNhGM6U6nyx60vtKoPTxmXyY/Dx
 aq1b2keIKTimWs7ykLduQ7cqKjksHuNaYch468ZP4oBgYO37u4Tm6/v1b
 v1XH7Hvf2l6KQ34JK1WzRfrpo76j5yBruMSB5khrQrOxY5704jnYJ6M7f
 p07kvbEqwQJaF2FidVJOUk/QuddgPIHsbYu95biWDE9JWDwfFUzdqNyTf
 MouRDIZu+WPmkJRCNL+c9vKnUpF4pXivwnIIFgYC4WEcasC6df0UPsuWF
 kmifWxoncMpwP7KyYy0q6ZTwTtjU1ZfBcdAyKtVUR8CfoF66gUo8EuXa2 A==;
X-CSE-ConnectionGUID: 0vA1opX/TIiVvsJl6UQGvw==
X-CSE-MsgGUID: qT37s6gWQAG7v/T7RRH3Pw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="207418"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="207418"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 14:55:44 -0800
X-CSE-ConnectionGUID: CLrQfA8JTwqcimpyECPSdg==
X-CSE-MsgGUID: PNDFadTKRwasp6B5RDtARA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; d="scan'208";a="18274698"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
 by orviesa005.jf.intel.com with ESMTP; 20 Dec 2026 14:55:43 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xfPoZ-0000000012T-3qsH;
 Sun, 20 Dec 2026 22:55:39 +0000
Date: Mon, 21 Dec 2026 06:54:42 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:dev-queue] BUILD SUCCESS
 8c463bdcf8a47bbaa1aa3df2f011541f764c5588
Message-ID: <20261221065442.8lugYNbp-lkp@intel.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git dev-queue
branch HEAD: 8c463bdcf8a47bbaa1aa3df2f011541f764c5588  igb: report the EEE LPI counters in the ethtool statistics

elapsed time: 2840m

configs tested: 268
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261220    gcc-10.5.0
alpha        randconfig-2001-20261220    gcc-10.5.0
alpha        randconfig-2200-20261220    gcc-8.5.0  smatch
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    clang-22
arc          randconfig-2000-20261220    gcc-10.5.0
arc          randconfig-2001-20261220    gcc-10.5.0
arc          randconfig-2002-20261220    gcc-10.5.0
arc          randconfig-2003-20261220    gcc-10.5.0
arc          randconfig-2004-20261220    gcc-10.5.0
arc          randconfig-2005-20261220    gcc-10.5.0
arc          randconfig-2006-20261220    gcc-10.5.0
arc          randconfig-2007-20261220    gcc-10.5.0
arc          randconfig-2200-20261220    gcc-8.5.0  smatch
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-22
arm                  exynos_defconfig    gcc-16.2.0
arm          randconfig-2000-20261220    gcc-11.5.0
arm          randconfig-2001-20261220    gcc-11.5.0
arm          randconfig-2002-20261220    gcc-11.5.0
arm          randconfig-2003-20261220    gcc-10.5.0
arm          randconfig-2004-20261220    gcc-10.5.0
arm          randconfig-2005-20261220    gcc-10.5.0
arm          randconfig-2006-20261220    gcc-10.5.0
arm          randconfig-2200-20261220    gcc-16.2.0 smatch
arm                 s5pv210_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261220    gcc-11.5.0
arm64        randconfig-2001-20261220    gcc-11.5.0
arm64        randconfig-2002-20261220    gcc-11.5.0
arm64        randconfig-2003-20261220    gcc-10.5.0
arm64        randconfig-2004-20261220    gcc-10.5.0
arm64        randconfig-2005-20261220    gcc-10.5.0
arm64        randconfig-2006-20261220    gcc-10.5.0
arm64        randconfig-2200-20261220    gcc-9.5.0  smatch
arm64       randconfig-r2302-20261220    gcc-9.5.0  sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261220    gcc-16.2.0
csky         randconfig-2001-20261220    gcc-16.2.0
csky         randconfig-2002-20261220    gcc-10.5.0
csky         randconfig-2003-20261220    gcc-10.5.0
csky         randconfig-2200-20261220    gcc-10.5.0 smatch
csky        randconfig-r2109-20261220    gcc-11.5.0 cocci
csky        randconfig-r2110-20261220    gcc-11.5.0 cocci
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261220    gcc-16.2.0
hexagon      randconfig-2001-20261220    gcc-16.2.0
hexagon      randconfig-2002-20261220    gcc-8.5.0
hexagon      randconfig-2003-20261220    gcc-8.5.0
hexagon      randconfig-2200-20261220    clang-24   smatch
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-22
i386         randconfig-2000-20261220    gcc-14
i386         randconfig-2001-20261220    gcc-14
i386         randconfig-2002-20261220    gcc-14
i386         randconfig-2003-20261220    gcc-14
i386         randconfig-2004-20261220    gcc-14
i386         randconfig-2005-20261220    gcc-14
i386         randconfig-2006-20261220    clang-23
i386         randconfig-2007-20261220    clang-23
i386         randconfig-2008-20261220    clang-23
i386         randconfig-2009-20261220    clang-23
i386         randconfig-2010-20261220    clang-23
i386         randconfig-2011-20261220    clang-23
i386         randconfig-2012-20261220    clang-23
i386         randconfig-2100-20261220    gcc-14     cocci
i386         randconfig-2101-20261220    gcc-14     cocci
i386         randconfig-2102-20261220    gcc-14     cocci
i386         randconfig-2103-20261220    gcc-14     cocci
i386         randconfig-2104-20261220    gcc-14     cocci
i386         randconfig-2105-20261220    gcc-14     cocci
i386         randconfig-2200-20261220    gcc-14     smatch
i386         randconfig-2300-20261220    gcc-14     sparse
i386         randconfig-2301-20261220    gcc-14     sparse
i386         randconfig-2302-20261220    gcc-14     sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261220    gcc-8.5.0
loongarch    randconfig-2001-20261220    gcc-8.5.0
loongarch    randconfig-2002-20261220    gcc-8.5.0
loongarch    randconfig-2003-20261220    gcc-8.5.0
loongarch    randconfig-2200-20261220    clang-24   smatch
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261220    gcc-10.5.0
m68k         randconfig-2001-20261220    gcc-10.5.0
m68k         randconfig-2200-20261220    gcc-15.3.0 smatch
m68k        randconfig-r2102-20261220    gcc-10.5.0 cocci
m68k        randconfig-r2104-20261220    gcc-10.5.0 cocci
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261220    gcc-10.5.0
microblaze   randconfig-2001-20261220    gcc-10.5.0
microblaze  randconfig-r2105-20261220    gcc-10.5.0 cocci
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips         randconfig-2000-20261220    gcc-12.5.0
mips         randconfig-2001-20261220    gcc-12.5.0
mips         randconfig-2002-20261220    gcc-12.5.0
mips         randconfig-2200-20261220    clang-24   smatch
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261220    gcc-8.5.0
nios2        randconfig-2001-20261220    gcc-8.5.0
nios2        randconfig-2002-20261220    gcc-8.5.0
nios2        randconfig-2003-20261220    gcc-8.5.0
nios2        randconfig-2200-20261220    gcc-11.5.0 smatch
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261220    gcc-12.5.0
openrisc     randconfig-2001-20261220    gcc-12.5.0
openrisc     randconfig-2002-20261220    gcc-12.5.0
openrisc     randconfig-2200-20261220    gcc-10.5.0 smatch
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261220    gcc-8.5.0
parisc       randconfig-2001-20261220    gcc-8.5.0
parisc       randconfig-2002-20261220    gcc-15.3.0
parisc       randconfig-2003-20261220    gcc-15.3.0
parisc       randconfig-2200-20261220    gcc-16.2.0 smatch
parisc      randconfig-r2111-20261220    gcc-11.5.0 cocci
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc              ep88xc_defconfig    gcc-16.2.0
powerpc          mpc885_ads_defconfig    gcc-16.2.0
powerpc             rainier_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261220    clang-24
powerpc      randconfig-2001-20261220    clang-24
powerpc      randconfig-2002-20261220    clang-24
powerpc      randconfig-2003-20261220    gcc-15.3.0
powerpc      randconfig-2004-20261220    gcc-15.3.0
powerpc      randconfig-2200-20261220    gcc-11.5.0 smatch
powerpc64    randconfig-2000-20261220    clang-24
powerpc64    randconfig-2001-20261220    clang-24
powerpc64    randconfig-2002-20261220    clang-24
powerpc64    randconfig-2003-20261220    gcc-15.3.0
powerpc64    randconfig-2004-20261220    gcc-15.3.0
powerpc64    randconfig-2200-20261220    gcc-10.5.0 smatch
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261220    gcc-8.5.0
riscv        randconfig-2001-20261220    gcc-8.5.0
riscv        randconfig-2002-20261220    gcc-8.5.0
riscv        randconfig-2003-20261220    gcc-8.5.0
riscv        randconfig-2004-20261220    gcc-8.5.0
riscv        randconfig-2005-20261220    gcc-8.5.0
riscv        randconfig-2006-20261220    gcc-10.5.0
riscv        randconfig-2007-20261220    gcc-10.5.0
riscv        randconfig-2200-20261220    clang-22   smatch
riscv       randconfig-r2100-20261220    gcc-10.5.0 cocci
riscv       randconfig-r2101-20261220    gcc-10.5.0 cocci
s390                      allnoconfig    gcc-16.2.0
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261220    gcc-15.3.0
s390         randconfig-2001-20261220    gcc-15.3.0
s390         randconfig-2002-20261220    gcc-15.3.0
s390         randconfig-2003-20261220    gcc-15.3.0
s390         randconfig-2004-20261220    gcc-15.3.0
s390         randconfig-2005-20261220    gcc-15.3.0
s390         randconfig-2006-20261220    gcc-10.5.0
s390         randconfig-2007-20261220    gcc-10.5.0
s390         randconfig-2200-20261220    gcc-8.5.0  smatch
s390        randconfig-r2107-20261220    gcc-11.5.0 cocci
s390               zfcpdump_defconfig    gcc-16.2.0
sh                        allnoconfig    gcc-16.2.0
sh                          defconfig    clang-24
sh           randconfig-2000-20261220    gcc-10.5.0
sh           randconfig-2001-20261220    gcc-10.5.0
sh           randconfig-2002-20261220    gcc-10.5.0
sh           randconfig-2003-20261220    gcc-10.5.0
sh           randconfig-2004-20261220    gcc-10.5.0
sh           randconfig-2005-20261220    gcc-10.5.0
sh           randconfig-2006-20261220    gcc-10.5.0
sh           randconfig-2007-20261220    gcc-10.5.0
sh           randconfig-2200-20261220    gcc-14.4.0 smatch
sh          randconfig-r2103-20261220    gcc-10.5.0 cocci
sh          randconfig-r2301-20261220    gcc-9.5.0  sparse
sh                  sdk7786_defconfig    gcc-16.2.0
sparc                    alldefconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261220    clang-23
sparc        randconfig-2001-20261220    clang-23
sparc        randconfig-2002-20261220    gcc-16.2.0
sparc        randconfig-2003-20261220    gcc-16.2.0
sparc        randconfig-2200-20261220    gcc-14.4.0 smatch
sparc       randconfig-r2303-20261220    gcc-9.5.0  sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261220    clang-23
sparc64      randconfig-2001-20261220    clang-23
sparc64      randconfig-2002-20261220    gcc-16.2.0
sparc64      randconfig-2003-20261220    gcc-16.2.0
sparc64      randconfig-2200-20261220    gcc-8.5.0  smatch
sparc64     randconfig-r2106-20261220    gcc-11.5.0 cocci
sparc64     randconfig-r2305-20261220    gcc-9.5.0  sparse
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261220    clang-23
um           randconfig-2001-20261220    clang-23
um           randconfig-2002-20261220    gcc-16.2.0
um           randconfig-2003-20261220    gcc-16.2.0
um           randconfig-2200-20261220    clang-24   smatch
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    gcc-16.2.0
x86_64                   allyesconfig    gcc-14
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261220    gcc-14
x86_64       randconfig-2001-20261220    gcc-14
x86_64       randconfig-2002-20261220    gcc-14
x86_64       randconfig-2003-20261220    gcc-14
x86_64       randconfig-2004-20261220    gcc-14
x86_64       randconfig-2005-20261220    gcc-14
x86_64       randconfig-2006-20261220    clang-23
x86_64       randconfig-2007-20261220    clang-23
x86_64       randconfig-2008-20261220    clang-23
x86_64       randconfig-2009-20261220    clang-23
x86_64       randconfig-2010-20261220    clang-23
x86_64       randconfig-2011-20261220    clang-23
x86_64       randconfig-2100-20261220    clang-23   cocci
x86_64       randconfig-2101-20261220    clang-23   cocci
x86_64       randconfig-2102-20261220    clang-23   cocci
x86_64       randconfig-2103-20261220    clang-23   cocci
x86_64       randconfig-2104-20261220    clang-23   cocci
x86_64       randconfig-2105-20261220    clang-23   cocci
x86_64       randconfig-2200-20261220    gcc-14     smatch
x86_64       randconfig-2300-20261220    gcc-14     sparse
x86_64       randconfig-2301-20261220    gcc-14     sparse
x86_64       randconfig-2302-20261220    gcc-14     sparse
x86_64                       rhel-9.4    gcc-14
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    gcc-14
x86_64            rhel-9.4-kselftests    gcc-14
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa       randconfig-2000-20261220    gcc-16.2.0
xtensa       randconfig-2001-20261220    gcc-16.2.0
xtensa       randconfig-2002-20261220    gcc-16.2.0
xtensa       randconfig-2003-20261220    gcc-16.2.0
xtensa       randconfig-2200-20261220    gcc-16.2.0 smatch
xtensa      randconfig-r2108-20261220    gcc-11.5.0 cocci
xtensa      randconfig-r2300-20261220    gcc-9.5.0  sparse
xtensa      randconfig-r2304-20261220    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
