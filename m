Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3FA606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 00:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PT/Wzcsa;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UKrzeYHx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EEA9960640;
	Sun, 20 Dec 2026 00:25:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gvl8q-cZ-RMY; Sun, 20 Dec 2026 00:25:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AD1CC60648
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797726331;
	b=ppbvDP88kdm8H7pux9n3S17Z3qYneiN2H6UzEOVS9RR4VmEIrPR1qCvj1ijU8fDw9Sxv
	 pUk/Y+bs5lrgH8CA4yAmIwGfWXWAYF2qErseXXhSmrbLZkQXljgGA0CREZHHAx/A6Tnnn
	 vkKlYlNOiLodQ+foldlXHZzIJnwnCUZ9isxd8cf/jWMn4Ryu8+g9horrkPOiZmn5BzaD8
	 Cl51xeC+ldGw0TRAuZ80luQ2+/7cDCjuUIapfJOAKBoE+kkI3KyBD17XUz0znMFsn5klR
	 9SyTCEWeAUOdUUp4b93rSEX2erlo+QzyBU6RqeWnWVabFLAHYS0TNt15LrW6uaaxgQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797726331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=kBd6pC/Fil31o8xZzq3a4sQa4Gwl0NlfJ1xm+Gcom/U=;
	b=I+yF/7jv6WiXICWymBVhfR1OUyLmjcTdN2ayNY5sLe72Dsgn4WE7hUThldJYww8s85Ej
	 KVsdhlRRNWbTLeOD5v7eV3ktYmpmSzkS4oSXmSHDThtmW6E/ECR/2neQyxmhVfN07t75+
	 E8GkkhkG7UoDTv3FOXJJKAdNueopGa5VEjF4SkIn8dUbG7AKeWRYHO1IYeUQu5MWGIEBH
	 N8C1rJgmOWciRUPTzuStBZ+r3uMEittPhvUanXjVWCNqXNIjtt7ERh5E0oSqflWNpkE6Q
	 /m6GqFTzY2gKhK/wXlI9CAX1nhcIxMQiuHw0gX3gMt1pmKc+PKaT5Tkmj1VINRLM/pw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UKrzeYHx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797726331;
	bh=kBd6pC/Fil31o8xZzq3a4sQa4Gwl0NlfJ1xm+Gcom/U=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PT/Wzcsagb0eaLuYbQcjl5lDqUXkuCZf5OLOZ0aMQESRnIdy5k1CmS0faUxOl6JbC
	 dUKc39jOAP4WC7K8/yel+U+X6Ult4thIgBCVHmxLt2IDVsL7I1N7mlvNdTyPuEjEYp
	 n4qAvtm7Vjmx/nekekRg15zZa/vMDyTawNtRt1pWoKhz/mhrz7R/P52hZ1Js7iQKqX
	 T08oDNNgJxTrYbgwcWk/lq3TQYOcUwTDtUTzGqXlRDtqwvR3E5CzLvFQAhieUL5Gca
	 3fSu/vSwUV8ENfSDv3QElUUaYM7oi6gMldxQSJvDhmhqF7iUqCWcBfDDJ5cqcFvMCG
	 CjpTANnrfw7Ow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD1CC60648;
	Sun, 20 Dec 2026 00:25:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 331B31A6
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 00:25:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 199F760648
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 00:25:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0BHyxgEv-mw2 for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 00:25:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BBECB60640
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=192.198.163.9
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.9;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=UKrzeYHx
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BBECB60640
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 00:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797726329; x=1829262329; h=date:from:to:subject:message-id;
 bh=kBd6pC/Fil31o8xZzq3a4sQa4Gwl0NlfJ1xm+Gcom/U=;
 b=UKrzeYHxap/OeOf3kA1wJmex5YcPT+/VYWR2fQ/QFH3LFEBai2jELFUW
 Ut8duZkO9JkEzamTwjCDEEgWSqJ4pF5fDS90xsiblHjPzjWxKmlJHMxxL
 gEZlNywc2gevvPZBxaBfMDZCERJDKjmUvfLG4Ub97WLLD83yaZBYaz3UG
 6WNwEnPnO6AnNTtUvvanRY2bqDof8gIBVIPeswxS7I3z58h01Ik9rzBW9
 MBslSfW5hGjd2R0/Bv/Rc02wASVt4KW0pTLyKSVJREktQAsroWsK+RbFN
 84FmLPemKP8oxJ9jjUcg+gcVTTyEZlbSqPgOcvoRfeTdsNXmwC/sCLI2h w==;
X-CSE-ConnectionGUID: Mf24yRGrRt2wFJhDpmbJqw==
X-CSE-MsgGUID: WKM2JSLIToKklCASYgmFSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6717623"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6717623"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Dec 2026 16:25:28 -0800
X-CSE-ConnectionGUID: Z5o/+9a2Q3+N+vmBpyxcSg==
X-CSE-MsgGUID: 2idMo8YyTYaqxX2iko7nNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; d="scan'208";a="18133189"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by orviesa004.jf.intel.com with ESMTP; 19 Dec 2026 16:25:26 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xf4js-00000000UD1-1i6F;
 Sun, 20 Dec 2026 00:25:24 +0000
Date: Sun, 20 Dec 2026 08:24:37 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-net-queue:10GbE] BUILD SUCCESS
 89b1934bcd6b06eae79575415790689ba7b4f0ae
Message-ID: <20261220082437.2ischX7S-lkp@intel.com>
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
	SPF_HELO_NONE,SPF_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git 10GbE
branch HEAD: 89b1934bcd6b06eae79575415790689ba7b4f0ae  ixgbe: do not enable MDD without VFs

elapsed time: 1565m

configs tested: 327
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       allnoconfig    gcc-16.2.0
alpha                      allyesconfig    gcc-14
alpha                         defconfig    clang-22
alpha          randconfig-2000-20261219    gcc-13.5.0
alpha          randconfig-2001-20261219    gcc-13.5.0
alpha          randconfig-2200-20261219    gcc-13.5.0 smatch
alpha         randconfig-r2103-20261219    clang-24   cocci
alpha         randconfig-r2305-20261219    gcc-10.5.0 sparse
arc                        allmodconfig    clang-24
arc                         allnoconfig    gcc-16.2.0
arc                        allyesconfig    clang-24
arc                           defconfig    clang-22
arc            randconfig-2000-20261219    gcc-13.5.0
arc            randconfig-2001-20261219    gcc-13.5.0
arc            randconfig-2002-20261219    gcc-13.5.0
arc            randconfig-2003-20261219    gcc-13.5.0
arc            randconfig-2004-20261219    gcc-13.5.0
arc            randconfig-2005-20261219    gcc-13.5.0
arc            randconfig-2006-20261219    gcc-8.5.0
arc            randconfig-2007-20261219    gcc-8.5.0
arc            randconfig-2200-20261219    gcc-13.5.0 smatch
arc           randconfig-r2103-20261219    gcc-16.2.0 cocci
arc           randconfig-r2106-20261219    gcc-12.5.0 cocci
arc           randconfig-r2110-20261219    gcc-12.5.0 cocci
arc           randconfig-r2111-20261219    gcc-14.4.0 cocci
arc           randconfig-r2302-20261219    gcc-10.5.0 sparse
arc           randconfig-r2303-20261219    gcc-8.5.0  sparse
arc           randconfig-r2309-20261219    gcc-8.5.0  sparse
arc                  vdk_hs38_defconfig    gcc-16.2.0
arm                         allnoconfig    gcc-16.2.0
arm                        allyesconfig    clang-24
arm               am200epdkit_defconfig    clang-24
arm                           defconfig    clang-22
arm                footbridge_defconfig    clang-24
arm                  multi_v7_defconfig    gcc-16.2.0
arm            randconfig-2000-20261219    gcc-16.2.0
arm            randconfig-2001-20261219    gcc-16.2.0
arm            randconfig-2002-20261219    gcc-16.2.0
arm            randconfig-2003-20261219    gcc-8.5.0
arm            randconfig-2004-20261219    gcc-8.5.0
arm            randconfig-2005-20261219    gcc-8.5.0
arm            randconfig-2006-20261219    gcc-8.5.0
arm            randconfig-2200-20261219    gcc-15.3.0 smatch
arm                  vexpress_defconfig    gcc-16.2.0
arm64                      allmodconfig    clang-24
arm64                       allnoconfig    gcc-16.2.0
arm64                         defconfig    clang-22
arm64          randconfig-2000-20261219    gcc-16.2.0
arm64          randconfig-2001-20261219    gcc-16.2.0
arm64          randconfig-2002-20261219    gcc-16.2.0
arm64          randconfig-2003-20261219    gcc-9.5.0
arm64          randconfig-2004-20261219    gcc-9.5.0
arm64          randconfig-2005-20261219    gcc-9.5.0
arm64          randconfig-2006-20261219    gcc-9.5.0
arm64          randconfig-2200-20261219    clang-17   smatch
arm64         randconfig-r2101-20261219    gcc-16.2.0 cocci
arm64         randconfig-r2301-20261219    gcc-8.5.0  sparse
csky                       allmodconfig    gcc-16.2.0
csky                        allnoconfig    gcc-16.2.0
csky                          defconfig    clang-22
csky           randconfig-2000-20261219    gcc-15.3.0
csky           randconfig-2001-20261219    gcc-15.3.0
csky           randconfig-2002-20261219    gcc-9.5.0
csky           randconfig-2003-20261219    gcc-9.5.0
csky           randconfig-2200-20261219    gcc-13.5.0 smatch
csky          randconfig-r2100-20261219    gcc-16.2.0 cocci
csky          randconfig-r2102-20261219    gcc-16.2.0 cocci
csky          randconfig-r2105-20261219    clang-24   cocci
csky          randconfig-r2305-20261219    gcc-8.5.0  sparse
hexagon                    allmodconfig    gcc-14
hexagon                     allnoconfig    gcc-16.2.0
hexagon                       defconfig    clang-22
hexagon        randconfig-2000-20261219    gcc-15.3.0
hexagon        randconfig-2001-20261219    gcc-15.3.0
hexagon        randconfig-2002-20261219    gcc-8.5.0
hexagon        randconfig-2003-20261219    gcc-8.5.0
hexagon        randconfig-2200-20261219    clang-23   smatch
hexagon       randconfig-r2101-20261219    gcc-16.2.0 cocci
hexagon       randconfig-r2300-20261219    gcc-8.5.0  sparse
i386                       allmodconfig    gcc-14
i386                        allnoconfig    gcc-16.2.0
i386                       allyesconfig    gcc-14
i386                          defconfig    clang-22
i386           randconfig-2000-20261219    gcc-14
i386           randconfig-2001-20261219    gcc-14
i386           randconfig-2002-20261219    gcc-14
i386           randconfig-2003-20261219    gcc-14
i386           randconfig-2004-20261219    gcc-14
i386           randconfig-2005-20261219    gcc-14
i386           randconfig-2006-20261219    clang-23
i386           randconfig-2007-20261219    clang-23
i386           randconfig-2008-20261219    clang-23
i386           randconfig-2009-20261219    clang-23
i386           randconfig-2010-20261219    clang-23
i386           randconfig-2011-20261219    clang-23
i386           randconfig-2012-20261219    clang-23
i386           randconfig-2100-20261219    gcc-14     cocci
i386           randconfig-2101-20261219    gcc-14     cocci
i386           randconfig-2102-20261219    gcc-14     cocci
i386           randconfig-2103-20261219    gcc-14     cocci
i386           randconfig-2104-20261219    gcc-14     cocci
i386           randconfig-2105-20261219    gcc-14     cocci
i386           randconfig-2200-20261219    clang-23   smatch
i386           randconfig-2300-20261219    gcc-14     sparse
i386           randconfig-2301-20261219    gcc-14     sparse
i386           randconfig-2302-20261219    gcc-14     sparse
i386          randconfig-r2107-20261219    gcc-12.5.0 cocci
i386          randconfig-r2110-20261219    gcc-14.4.0 cocci
i386          randconfig-r2301-20261219    gcc-10.5.0 sparse
i386          randconfig-r2306-20261219    gcc-8.5.0  sparse
i386          randconfig-r2307-20261219    gcc-16.2.0 sparse
loongarch                  allmodconfig    clang-24
loongarch                   allnoconfig    gcc-16.2.0
loongarch                     defconfig    gcc-16.2.0
loongarch      randconfig-2000-20261219    gcc-15.3.0
loongarch      randconfig-2001-20261219    gcc-15.3.0
loongarch      randconfig-2002-20261219    gcc-8.5.0
loongarch      randconfig-2003-20261219    gcc-8.5.0
loongarch      randconfig-2200-20261219    clang-21   smatch
loongarch     randconfig-r2311-20261219    gcc-8.5.0  sparse
m68k                       allmodconfig    gcc-16.2.0
m68k                        allnoconfig    gcc-16.2.0
m68k                       allyesconfig    clang-24
m68k                          defconfig    gcc-16.2.0
m68k                   nettel_defconfig    gcc-16.2.0
m68k           randconfig-2000-20261219    gcc-13.5.0
m68k           randconfig-2001-20261219    gcc-13.5.0
m68k           randconfig-2200-20261219    gcc-16.2.0 smatch
m68k          randconfig-r2311-20261219    gcc-16.2.0 sparse
m68k                     virt_defconfig    gcc-16.2.0
microblaze                  allnoconfig    gcc-16.2.0
microblaze                 allyesconfig    gcc-16.2.0
microblaze                    defconfig    gcc-16.2.0
microblaze     randconfig-2000-20261219    gcc-13.5.0
microblaze     randconfig-2001-20261219    gcc-13.5.0
microblaze     randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze    randconfig-r2106-20261219    gcc-14.4.0 cocci
microblaze    randconfig-r2109-20261219    gcc-14.4.0 cocci
microblaze    randconfig-r2308-20261219    gcc-8.5.0  sparse
mips                       allmodconfig    gcc-16.2.0
mips                        allnoconfig    gcc-16.2.0
mips                       allyesconfig    gcc-16.2.0
mips                  bcm63xx_defconfig    clang-24
mips               cu1000-neo_defconfig    gcc-16.2.0
mips                     ip22_defconfig    gcc-16.2.0
mips                    malta_defconfig    gcc-16.2.0
mips                maltasmvp_defconfig    gcc-16.2.0
mips                pic32mzda_defconfig    gcc-16.2.0
mips           randconfig-2000-20261219    gcc-11.5.0
mips           randconfig-2001-20261219    gcc-11.5.0
mips           randconfig-2002-20261219    gcc-11.5.0
mips           randconfig-2200-20261219    gcc-8.5.0  smatch
mips          randconfig-r2102-20261219    clang-24   cocci
mips          randconfig-r2108-20261219    gcc-14.4.0 cocci
mips          randconfig-r2111-20261219    gcc-14.4.0 cocci
nios2                      alldefconfig    clang-24
nios2                      allmodconfig    gcc-16.2.0
nios2                         defconfig    gcc-16.2.0
nios2          randconfig-2000-20261219    gcc-15.3.0
nios2          randconfig-2001-20261219    gcc-15.3.0
nios2          randconfig-2002-20261219    gcc-8.5.0
nios2          randconfig-2003-20261219    gcc-8.5.0
nios2          randconfig-2200-20261219    gcc-8.5.0  smatch
openrisc                   allmodconfig    gcc-16.2.0
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261219    gcc-11.5.0
openrisc       randconfig-2001-20261219    gcc-11.5.0
openrisc       randconfig-2002-20261219    gcc-11.5.0
openrisc       randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc      randconfig-r2104-20261219    gcc-16.2.0 cocci
openrisc      randconfig-r2111-20261219    gcc-12.5.0 cocci
openrisc      randconfig-r2306-20261219    gcc-16.2.0 sparse
parisc                     allmodconfig    gcc-16.2.0
parisc                     allyesconfig    clang-24
parisc                        defconfig    gcc-16.2.0
parisc         randconfig-2000-20261219    gcc-15.3.0
parisc         randconfig-2001-20261219    gcc-15.3.0
parisc         randconfig-2002-20261219    clang-23
parisc         randconfig-2003-20261219    clang-23
parisc         randconfig-2200-20261219    gcc-15.3.0 smatch
parisc        randconfig-r2105-20261219    gcc-16.2.0 cocci
parisc        randconfig-r2304-20261219    gcc-10.5.0 sparse
parisc64                      defconfig    gcc-16.2.0
powerpc                    allmodconfig    gcc-16.2.0
powerpc               mpc5200_defconfig    clang-24
powerpc            mpc866_ads_defconfig    clang-24
powerpc        randconfig-2000-20261219    clang-24
powerpc        randconfig-2001-20261219    clang-24
powerpc        randconfig-2002-20261219    clang-24
powerpc        randconfig-2003-20261219    clang-23
powerpc        randconfig-2004-20261219    clang-23
powerpc        randconfig-2200-20261219    clang-23   smatch
powerpc       randconfig-r2109-20261219    gcc-12.5.0 cocci
powerpc       randconfig-r2307-20261219    gcc-8.5.0  sparse
powerpc64      randconfig-2000-20261219    clang-24
powerpc64      randconfig-2001-20261219    clang-24
powerpc64      randconfig-2002-20261219    clang-24
powerpc64      randconfig-2003-20261219    clang-23
powerpc64      randconfig-2004-20261219    clang-23
powerpc64      randconfig-2200-20261219    clang-21   smatch
powerpc64     randconfig-r2100-20261219    clang-24   cocci
powerpc64     randconfig-r2109-20261219    gcc-14.4.0 cocci
powerpc64     randconfig-r2304-20261219    gcc-8.5.0  sparse
riscv                      allmodconfig    clang-24
riscv                      allyesconfig    clang-24
riscv                         defconfig    gcc-16.2.0
riscv                         defconfig    gcc-16.2.0
riscv          randconfig-2000-20261219    gcc-16.2.0
riscv          randconfig-2001-20261219    gcc-16.2.0
riscv          randconfig-2002-20261219    gcc-16.2.0
riscv          randconfig-2003-20261219    gcc-16.2.0
riscv          randconfig-2004-20261219    gcc-16.2.0
riscv          randconfig-2005-20261219    gcc-16.2.0
riscv          randconfig-2006-20261219    gcc-16.2.0
riscv          randconfig-2007-20261219    gcc-16.2.0
riscv          randconfig-2200-20261219    gcc-12.5.0 smatch
riscv         randconfig-r2106-20261219    gcc-14.4.0 cocci
riscv         randconfig-r2107-20261219    gcc-14.4.0 cocci
riscv         randconfig-r2300-20261219    gcc-10.5.0 sparse
riscv         randconfig-r2308-20261219    gcc-16.2.0 sparse
s390                       allmodconfig    clang-24
s390                       allyesconfig    gcc-16.2.0
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261219    gcc-12.5.0
s390           randconfig-2001-20261219    gcc-12.5.0
s390           randconfig-2002-20261219    gcc-12.5.0
s390           randconfig-2003-20261219    gcc-12.5.0
s390           randconfig-2004-20261219    gcc-12.5.0
s390           randconfig-2005-20261219    gcc-12.5.0
s390           randconfig-2006-20261219    gcc-16.2.0
s390           randconfig-2007-20261219    gcc-16.2.0
s390           randconfig-2200-20261219    clang-17   smatch
s390          randconfig-r2100-20261219    gcc-16.2.0 cocci
s390          randconfig-r2108-20261219    gcc-14.4.0 cocci
sh                         allmodconfig    gcc-14
sh                         allyesconfig    clang-24
sh                            defconfig    clang-24
sh          ecovec24-romimage_defconfig    gcc-16.2.0
sh             randconfig-2000-20261219    gcc-16.2.0
sh             randconfig-2001-20261219    gcc-16.2.0
sh             randconfig-2002-20261219    gcc-16.2.0
sh             randconfig-2003-20261219    gcc-16.2.0
sh             randconfig-2004-20261219    gcc-16.2.0
sh             randconfig-2005-20261219    gcc-16.2.0
sh             randconfig-2006-20261219    gcc-16.2.0
sh             randconfig-2007-20261219    gcc-16.2.0
sh             randconfig-2200-20261219    gcc-13.5.0 smatch
sh            randconfig-r2101-20261219    clang-24   cocci
sh            randconfig-r2104-20261219    gcc-16.2.0 cocci
sh                     se7750_defconfig    clang-24
sh                     se7750_defconfig    gcc-16.2.0
sh                     se7780_defconfig    gcc-16.2.0
sparc                      alldefconfig    gcc-16.2.0
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261219    gcc-14
sparc          randconfig-2001-20261219    gcc-14
sparc          randconfig-2002-20261219    gcc-15.3.0
sparc          randconfig-2003-20261219    gcc-15.3.0
sparc          randconfig-2200-20261219    gcc-16.2.0 smatch
sparc         randconfig-r2102-20261219    gcc-16.2.0 cocci
sparc         randconfig-r2103-20261219    gcc-16.2.0 cocci
sparc         randconfig-r2105-20261219    gcc-16.2.0 cocci
sparc         randconfig-r2310-20261219    gcc-8.5.0  sparse
sparc64                    allmodconfig    gcc-16.2.0
sparc64                       defconfig    clang-24
sparc64        randconfig-2000-20261219    gcc-14
sparc64        randconfig-2001-20261219    gcc-14
sparc64        randconfig-2002-20261219    gcc-15.3.0
sparc64        randconfig-2003-20261219    gcc-15.3.0
sparc64        randconfig-2200-20261219    clang-24   smatch
sparc64       randconfig-r2302-20261219    gcc-8.5.0  sparse
um                         allmodconfig    clang-24
um                         allyesconfig    gcc-14
um                            defconfig    clang-24
um                       i386_defconfig    clang-24
um             randconfig-2000-20261219    gcc-14
um             randconfig-2001-20261219    gcc-14
um             randconfig-2002-20261219    gcc-15.3.0
um             randconfig-2003-20261219    gcc-15.3.0
um             randconfig-2200-20261219    gcc-14     smatch
um            randconfig-r2104-20261219    clang-24   cocci
um                     x86_64_defconfig    clang-24
um                     x86_64_defconfig    clang-24
x86_64                     allmodconfig    gcc-14
x86_64                     allyesconfig    gcc-14
x86_64                        defconfig    clang-24
x86_64                            kexec    gcc-14
x86_64         randconfig-2000-20261219    gcc-14
x86_64         randconfig-2001-20261219    gcc-14
x86_64         randconfig-2002-20261219    gcc-14
x86_64         randconfig-2003-20261219    gcc-14
x86_64         randconfig-2004-20261219    gcc-14
x86_64         randconfig-2005-20261219    gcc-14
x86_64         randconfig-2006-20261219    gcc-14
x86_64         randconfig-2007-20261219    gcc-14
x86_64         randconfig-2008-20261219    gcc-14
x86_64         randconfig-2009-20261219    gcc-14
x86_64         randconfig-2010-20261219    gcc-14
x86_64         randconfig-2011-20261219    gcc-14
x86_64         randconfig-2100-20261219    gcc-14     cocci
x86_64         randconfig-2101-20261219    gcc-14     cocci
x86_64         randconfig-2102-20261219    gcc-14     cocci
x86_64         randconfig-2103-20261219    gcc-14     cocci
x86_64         randconfig-2104-20261219    gcc-14     cocci
x86_64         randconfig-2105-20261219    gcc-14     cocci
x86_64         randconfig-2200-20261219    clang-23   smatch
x86_64         randconfig-2300-20261219    gcc-14     sparse
x86_64         randconfig-2301-20261219    gcc-14     sparse
x86_64         randconfig-2302-20261219    gcc-14     sparse
x86_64        randconfig-r2303-20261219    gcc-10.5.0 sparse
x86_64        randconfig-r2310-20261219    gcc-16.2.0 sparse
x86_64                         rhel-9.4    gcc-14
x86_64                     rhel-9.4-bpf    clang-23
x86_64                    rhel-9.4-func    gcc-14
x86_64              rhel-9.4-kselftests    gcc-14
x86_64                   rhel-9.4-kunit    clang-23
x86_64                     rhel-9.4-ltp    clang-23
x86_64                    rhel-9.4-rust    clang-23
xtensa                     allyesconfig    gcc-16.2.0
xtensa            nommu_kc705_defconfig    gcc-16.2.0
xtensa         randconfig-2000-20261219    gcc-15.3.0
xtensa         randconfig-2001-20261219    gcc-15.3.0
xtensa         randconfig-2002-20261219    gcc-15.3.0
xtensa         randconfig-2003-20261219    gcc-15.3.0
xtensa         randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa        randconfig-r2108-20261219    gcc-12.5.0 cocci
xtensa        randconfig-r2309-20261219    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
