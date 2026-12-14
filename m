Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC09606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 12:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=eagwnXLt;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TXx0ZTMr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ABAA080D21;
	Mon, 14 Dec 2026 12:57:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9NoIsQWdauky; Mon, 14 Dec 2026 12:57:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 118B880C95
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797253058;
	b=cEGkVT02EEOYPHnNDQEUDxCskVUU4ZvhhtABkHCNOGDISCEX5zSOzgpcLaXEbva2nHw2
	 IPX/mTKtbULCX87l0z4hDpnEVbp/uQiPsBSMElimCNvHUF15dCoL/owj0pIX/w3HTHvNK
	 afE+Kif5EeoNp3BfWrwvmtiH9yR8RTX8Y38S0tOVcVhzbDpGmC04hpZNQAPvchWde6IqY
	 8f0QITujIrLmCOOiF+4ZDUDAvIWaitbhWDmpT1VYj1a40nqLzFey88zZ3Ln0hYC5P+ZGW
	 mSF+gkHbj1aFA777t4S5IFIE3Abo9jwhs0RPmuTggcaEotRhehCufcA4QPIV3brfXCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797253058;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=pTLJrpdj9xr0iLLyQPgm9bgk8E/2ibpd+R3w+8a9QTA=;
	b=oraObiyv73h1NxcWttUo9yvVDSttpx3vifVpKbrr3gd2nYgmQb0r2cAU3YP/MQVXISix
	 VUPEafoLK/35iqXJZtTYcgdAVSW8GQqJ7k/X5fzOzjubTSgYpRjgPRDreAsPLlJo1KRxT
	 1o2OEUnBZ2zMbruPBS/SR2ztjoPq/ZGLTZMR8ArnkBxJ4n1nPKAWzeKp3N+wAkz01PbMQ
	 XO39alU7mzvxbywcFr48LW+X9cmfucgPR+5XBvv+hdSIAKBDY8/NWig7CxBMYGdmkm55I
	 ECi54gXRcl0WxY+vP+0CoiLjUYg55Lk2Ujb5KVbmO5c7D4osgFc6Ds3OI8F9CJkb2vQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797253058;
	bh=pTLJrpdj9xr0iLLyQPgm9bgk8E/2ibpd+R3w+8a9QTA=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=eagwnXLtO6657AnfyAeqpgmVJnFyGR+89+lOyg2gsfNoY1hLJz+uG2AFHlut7bD8t
	 1pQIL7CxibkFkQegEHvcj0c2eGuw4sXODXdANGcXCUPDTGLWEwxJvBobL/GPsQzSJ1
	 003h/ocJh4OvmZzegd6oSdw3b0GdjMPhXqQWRl/L0knadMyFvyUpE91VMY2U5ujN/P
	 jDz/4oB+DzLAEKilXnPSDuIYVAxt9zHYXPCx9yT24AOqVbC1FsfDFPeRmC986FjOYw
	 o924GLlrvU7hd+wAjBUT/D52MpsTEkzlRk06B1G4eWbExpi1CcedEjyatmjrDA9Zvf
	 y4O7zfZCdFFmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 118B880C95;
	Mon, 14 Dec 2026 12:57:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 69DA11BF
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 12:57:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5AD5440133
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 12:57:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UNqQsyawU3aa for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 12:57:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4448D400E2
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=TXx0ZTMr
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4448D400E2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 12:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797253054; x=1828789054; h=date:from:to:subject:message-id;
 bh=pTLJrpdj9xr0iLLyQPgm9bgk8E/2ibpd+R3w+8a9QTA=;
 b=TXx0ZTMrOvbkTRaT0UQS89du2TwB+EHPLf7LBidCY/T4Tc1gwmQy8q3S
 cJjSDMi9+4vwBE+w6WuoZ7iFzzU2gAF/2hZdlL6s12mRybuXK/DYnq49o
 KzQ5EZYxB8eAzwk8+xo2GrME6eedoO8aYy8LiyEwVamp68pWwmANe3uoY
 n6uu3XgrRCm5DqzHjftSgwI1C9Zl9WW/yWuw5t6+OYfMaP2E3CxV3fjzV
 /A00sPoPrubCwXqt0+8NmxpRm/+i9EpxaIYjixhc76bH7quNtnLEidL3l
 NX7OwKs7m+fEI8Rxbhriz1lSMMEPAuKPuR75kG94DzY4qd6W7+x2WtmQu w==;
X-CSE-ConnectionGUID: QTqZH6N3RGKXOdTzaoydLg==
X-CSE-MsgGUID: meGG5la1SVWdy284Kdxbww==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6130344"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6130344"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 04:57:26 -0800
X-CSE-ConnectionGUID: 0aseg2p/QkyNlm9Y3NgEnw==
X-CSE-MsgGUID: JNWW0nh3QfeW7fePf5RDpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16526023"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by orviesa003.jf.intel.com with ESMTP; 14 Dec 2026 04:57:26 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xd5cI-00000000GmX-3yzy;
 Mon, 14 Dec 2026 12:57:22 +0000
Date: Mon, 14 Dec 2026 20:56:58 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:100GbE] BUILD SUCCESS
 82560a7ce5dd73a01856b11124e81fd868e7bf54
Message-ID: <20261214205658.d2hO7jR9-lkp@intel.com>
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git 100GbE
branch HEAD: 82560a7ce5dd73a01856b11124e81fd868e7bf54  net: stmmac: update dev->mtu before reopening interface on MTU change

elapsed time: 2292m

configs tested: 470
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2001-20261212    gcc-8.5.0
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
alpha       randconfig-r2107-20261212    clang-24   cocci
alpha       randconfig-r2311-20261214    gcc-16.2.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261212    gcc-14.4.0
arc          randconfig-2000-20261214    gcc-8.5.0
arc          randconfig-2001-20261212    gcc-14.4.0
arc          randconfig-2001-20261214    gcc-8.5.0
arc          randconfig-2002-20261212    gcc-14.4.0
arc          randconfig-2002-20261214    gcc-8.5.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2003-20261214    gcc-8.5.0
arc          randconfig-2004-20261212    gcc-14.4.0
arc          randconfig-2004-20261214    gcc-8.5.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2005-20261214    gcc-8.5.0
arc          randconfig-2006-20261212    gcc-8.5.0
arc          randconfig-2006-20261214    gcc-8.5.0
arc          randconfig-2007-20261212    gcc-8.5.0
arc          randconfig-2007-20261214    gcc-8.5.0
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc          randconfig-2200-20261214    gcc-16.2.0 smatch
arc         randconfig-r2103-20261212    gcc-9.5.0  cocci
arc         randconfig-r2104-20261214    gcc-9.5.0  cocci
arc                   tb10x_defconfig    clang-21
arm                         defconfig    gcc-16.2.0
arm                  exynos_defconfig    clang-17
arm              footbridge_defconfig    clang-17
arm                  ixp4xx_defconfig    gcc-16.2.0
arm           milbeaut_m10v_defconfig    clang-21
arm                 mv78xx0_defconfig    gcc-16.2.0
arm                   omap1_defconfig    gcc-16.2.0
arm          randconfig-2000-20261212    gcc-9.5.0
arm          randconfig-2001-20261212    gcc-9.5.0
arm          randconfig-2002-20261212    gcc-9.5.0
arm          randconfig-2003-20261212    gcc-8.5.0
arm          randconfig-2003-20261214    gcc-8.5.0
arm          randconfig-2004-20261212    gcc-8.5.0
arm          randconfig-2004-20261214    gcc-8.5.0
arm          randconfig-2005-20261212    gcc-8.5.0
arm          randconfig-2005-20261214    gcc-8.5.0
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2006-20261214    gcc-8.5.0
arm          randconfig-2200-20261212    clang-17   smatch
arm          randconfig-2200-20261212    clang-24   smatch
arm         randconfig-r2104-20261212    gcc-9.5.0  cocci
arm         randconfig-r2106-20261214    gcc-9.5.0  cocci
arm                     rpc_defconfig    gcc-16.2.0
arm                   u8500_defconfig    clang-17
arm                vexpress_defconfig    clang-21
arm                vexpress_defconfig    gcc-16.2.0
arm64                    alldefconfig    clang-17
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261212    gcc-9.5.0
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2002-20261212    gcc-9.5.0
arm64        randconfig-2003-20261212    gcc-14.4.0
arm64        randconfig-2004-20261212    gcc-14.4.0
arm64        randconfig-2005-20261212    gcc-14.4.0
arm64        randconfig-2006-20261212    gcc-14.4.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
arm64       randconfig-r2100-20261212    gcc-11.5.0 cocci
arm64       randconfig-r2102-20261212    gcc-11.5.0 cocci
arm64       randconfig-r2102-20261212    gcc-9.5.0  cocci
arm64       randconfig-r2108-20261214    gcc-9.5.0  cocci
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2000-20261214    gcc-14.4.0
csky         randconfig-2001-20261212    gcc-16.2.0
csky         randconfig-2001-20261214    gcc-14.4.0
csky         randconfig-2002-20261212    gcc-14.4.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky        randconfig-r2111-20261214    gcc-9.5.0  cocci
csky        randconfig-r2305-20261212    gcc-11.5.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261212    gcc-16.2.0
hexagon      randconfig-2000-20261214    gcc-14.4.0
hexagon      randconfig-2001-20261212    gcc-16.2.0
hexagon      randconfig-2001-20261214    gcc-14.4.0
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2002-20261214    clang-18
hexagon      randconfig-2003-20261212    clang-24
hexagon      randconfig-2003-20261214    clang-18
hexagon      randconfig-2200-20261212    clang-17   smatch
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon      randconfig-2200-20261214    clang-24   smatch
hexagon     randconfig-r2110-20261214    gcc-9.5.0  cocci
hexagon     randconfig-r2308-20261212    gcc-8.5.0  sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261212    clang-22
i386         randconfig-2000-20261212    clang-23
i386         randconfig-2001-20261212    clang-22
i386         randconfig-2001-20261212    clang-23
i386         randconfig-2002-20261212    clang-22
i386         randconfig-2002-20261212    clang-23
i386         randconfig-2003-20261212    clang-22
i386         randconfig-2003-20261212    clang-23
i386         randconfig-2004-20261212    clang-22
i386         randconfig-2004-20261212    clang-23
i386         randconfig-2005-20261212    clang-22
i386         randconfig-2005-20261212    clang-23
i386         randconfig-2006-20261212    clang-22
i386         randconfig-2006-20261212    clang-23
i386         randconfig-2007-20261212    clang-22
i386         randconfig-2007-20261212    clang-23
i386         randconfig-2008-20261212    clang-22
i386         randconfig-2008-20261212    clang-23
i386         randconfig-2009-20261212    clang-22
i386         randconfig-2009-20261212    clang-23
i386         randconfig-2010-20261212    clang-22
i386         randconfig-2010-20261212    clang-23
i386         randconfig-2011-20261212    clang-22
i386         randconfig-2011-20261212    clang-23
i386         randconfig-2012-20261212    clang-22
i386         randconfig-2012-20261212    clang-23
i386         randconfig-2100-20261212    clang-22   cocci
i386         randconfig-2100-20261212    clang-23   cocci
i386         randconfig-2100-20261213    clang-23   cocci
i386         randconfig-2100-20261214    clang-23   cocci
i386         randconfig-2101-20261212    clang-22   cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2101-20261213    clang-23   cocci
i386         randconfig-2101-20261214    clang-23   cocci
i386         randconfig-2102-20261212    clang-22   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2102-20261213    clang-23   cocci
i386         randconfig-2102-20261214    clang-23   cocci
i386         randconfig-2103-20261212    clang-22   cocci
i386         randconfig-2103-20261212    clang-23   cocci
i386         randconfig-2103-20261213    clang-23   cocci
i386         randconfig-2103-20261214    clang-23   cocci
i386         randconfig-2104-20261212    clang-22   cocci
i386         randconfig-2104-20261212    clang-23   cocci
i386         randconfig-2104-20261213    clang-23   cocci
i386         randconfig-2104-20261214    clang-23   cocci
i386         randconfig-2105-20261212    clang-22   cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2105-20261213    clang-23   cocci
i386         randconfig-2105-20261214    clang-23   cocci
i386         randconfig-2200-20261212    gcc-14     smatch
i386         randconfig-2300-20261212    clang-22   sparse
i386         randconfig-2301-20261212    clang-22   sparse
i386         randconfig-2302-20261212    clang-22   sparse
i386        randconfig-r2103-20261212    gcc-11.5.0 cocci
i386        randconfig-r2105-20261212    gcc-11.5.0 cocci
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261212    gcc-10.5.0
loongarch    randconfig-2000-20261214    gcc-8.5.0
loongarch    randconfig-2001-20261212    gcc-10.5.0
loongarch    randconfig-2001-20261214    gcc-8.5.0
loongarch    randconfig-2002-20261212    clang-24
loongarch    randconfig-2002-20261214    clang-18
loongarch    randconfig-2003-20261212    clang-24
loongarch    randconfig-2003-20261214    clang-18
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch    randconfig-2200-20261214    clang-18   smatch
loongarch   randconfig-r2101-20261214    gcc-9.5.0  cocci
loongarch   randconfig-r2109-20261212    clang-24   cocci
loongarch   randconfig-r2109-20261214    gcc-9.5.0  cocci
loongarch   randconfig-r2306-20261214    gcc-16.2.0 sparse
loongarch   randconfig-r2309-20261214    gcc-16.2.0 sparse
loongarch   randconfig-r2310-20261212    gcc-8.5.0  sparse
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-24
m68k                  hp300_defconfig    gcc-16.2.0
m68k               m5275evb_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261212    gcc-8.5.0
m68k         randconfig-2001-20261212    gcc-8.5.0
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k        randconfig-r2101-20261212    gcc-11.5.0 cocci
m68k        randconfig-r2102-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2111-20261212    gcc-8.5.0  cocci
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261212    gcc-8.5.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze  randconfig-r2310-20261214    gcc-16.2.0 sparse
mips             cu1000-neo_defconfig    clang-17
mips             cu1000-neo_defconfig    clang-21
mips        econet_en751221_defconfig    gcc-16.2.0
mips                   ip32_defconfig    clang-21
mips                omega2p_defconfig    clang-17
mips         randconfig-2000-20261212    clang-22
mips         randconfig-2000-20261212    clang-24
mips         randconfig-2000-20261214    clang-17
mips         randconfig-2001-20261212    clang-22
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2001-20261214    clang-17
mips         randconfig-2002-20261212    clang-22
mips         randconfig-2002-20261212    clang-24
mips         randconfig-2002-20261214    clang-17
mips         randconfig-2200-20261212    clang-19   smatch
mips         randconfig-2200-20261212    clang-20   smatch
mips        randconfig-r2107-20261212    clang-18   cocci
mips        randconfig-r2110-20261212    gcc-8.5.0  cocci
mips                  rb532_defconfig    clang-21
mips                 rt305x_defconfig    gcc-16.2.0
nios2                 10m50_defconfig    clang-21
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261212    gcc-10.5.0
nios2        randconfig-2000-20261214    gcc-8.5.0
nios2        randconfig-2001-20261212    gcc-10.5.0
nios2        randconfig-2001-20261214    gcc-8.5.0
nios2        randconfig-2002-20261212    clang-24
nios2        randconfig-2002-20261214    clang-18
nios2        randconfig-2003-20261212    clang-24
nios2        randconfig-2003-20261214    clang-18
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2        randconfig-2200-20261214    gcc-8.5.0  smatch
nios2       randconfig-r2107-20261212    gcc-8.5.0  cocci
nios2       randconfig-r2304-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2305-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2311-20261212    gcc-8.5.0  sparse
openrisc           de0_nano_defconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261212    clang-22
openrisc     randconfig-2000-20261212    clang-24
openrisc     randconfig-2000-20261214    clang-17
openrisc     randconfig-2001-20261212    clang-22
openrisc     randconfig-2001-20261212    clang-24
openrisc     randconfig-2001-20261214    clang-17
openrisc     randconfig-2002-20261212    clang-22
openrisc     randconfig-2002-20261212    clang-24
openrisc     randconfig-2002-20261214    clang-17
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc     randconfig-2200-20261214    gcc-16.2.0 smatch
openrisc    randconfig-r2106-20261212    clang-18   cocci
openrisc    randconfig-r2300-20261212    gcc-9.5.0  sparse
openrisc    randconfig-r2302-20261212    gcc-11.5.0 sparse
openrisc    randconfig-r2307-20261212    gcc-8.5.0  sparse
openrisc    randconfig-r2307-20261214    gcc-16.2.0 sparse
openrisc    randconfig-r2309-20261212    gcc-8.5.0  sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2000-20261214    gcc-8.5.0
parisc       randconfig-2001-20261212    gcc-10.5.0
parisc       randconfig-2001-20261214    gcc-8.5.0
parisc       randconfig-2002-20261212    clang-20
parisc       randconfig-2002-20261212    clang-24
parisc       randconfig-2002-20261214    gcc-8.5.0
parisc       randconfig-2003-20261212    clang-20
parisc       randconfig-2003-20261212    clang-24
parisc       randconfig-2003-20261214    gcc-8.5.0
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc       randconfig-2200-20261213    gcc-13.5.0 smatch
parisc      randconfig-r2101-20261212    gcc-9.5.0  cocci
parisc      randconfig-r2107-20261214    gcc-9.5.0  cocci
parisc      randconfig-r2302-20261212    gcc-9.5.0  sparse
parisc64                    defconfig    clang-24
powerpc         canyonlands_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    gcc-16.2.0
powerpc              mgcoge_defconfig    clang-21
powerpc             mpc83xx_defconfig    gcc-16.2.0
powerpc              ppc44x_defconfig    clang-17
powerpc      randconfig-2000-20261212    gcc-8.5.0
powerpc      randconfig-2000-20261214    gcc-8.5.0
powerpc      randconfig-2001-20261212    gcc-8.5.0
powerpc      randconfig-2001-20261214    gcc-8.5.0
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2002-20261214    gcc-8.5.0
powerpc      randconfig-2003-20261212    clang-20
powerpc      randconfig-2003-20261212    clang-24
powerpc      randconfig-2003-20261214    gcc-8.5.0
powerpc      randconfig-2004-20261212    clang-20
powerpc      randconfig-2004-20261212    clang-24
powerpc      randconfig-2004-20261214    gcc-8.5.0
powerpc     randconfig-r2108-20261212    gcc-8.5.0  cocci
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc             tqm8555_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261212    gcc-8.5.0
powerpc64    randconfig-2000-20261214    gcc-8.5.0
powerpc64    randconfig-2001-20261212    gcc-8.5.0
powerpc64    randconfig-2001-20261214    gcc-8.5.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2002-20261214    gcc-8.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2003-20261212    clang-24
powerpc64    randconfig-2003-20261214    gcc-8.5.0
powerpc64    randconfig-2004-20261212    clang-20
powerpc64    randconfig-2004-20261212    clang-24
powerpc64    randconfig-2004-20261214    gcc-8.5.0
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64   randconfig-r2100-20261214    gcc-9.5.0  cocci
powerpc64   randconfig-r2106-20261212    gcc-8.5.0  cocci
powerpc64   randconfig-r2109-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-24   cocci
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261212    gcc-11.5.0
riscv        randconfig-2000-20261214    clang-20
riscv        randconfig-2001-20261212    gcc-11.5.0
riscv        randconfig-2001-20261214    clang-20
riscv        randconfig-2002-20261212    gcc-11.5.0
riscv        randconfig-2002-20261214    clang-20
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2003-20261214    clang-20
riscv        randconfig-2004-20261212    gcc-11.5.0
riscv        randconfig-2004-20261214    clang-20
riscv        randconfig-2005-20261212    gcc-11.5.0
riscv        randconfig-2005-20261214    clang-20
riscv        randconfig-2006-20261212    gcc-11.5.0
riscv        randconfig-2006-20261214    gcc-13.5.0
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2007-20261214    gcc-13.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv        randconfig-2200-20261213    clang-24   smatch
riscv        randconfig-2200-20261214    gcc-8.5.0  smatch
riscv       randconfig-r2104-20261212    gcc-11.5.0 cocci
riscv       randconfig-r2106-20261212    clang-24   cocci
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261212    gcc-13.5.0
s390         randconfig-2000-20261213    clang-17
s390         randconfig-2001-20261212    gcc-13.5.0
s390         randconfig-2001-20261213    clang-17
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2002-20261213    clang-17
s390         randconfig-2003-20261212    gcc-13.5.0
s390         randconfig-2003-20261213    clang-17
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2004-20261213    clang-17
s390         randconfig-2005-20261212    gcc-13.5.0
s390         randconfig-2005-20261213    clang-17
s390         randconfig-2006-20261212    gcc-11.5.0
s390         randconfig-2006-20261214    gcc-13.5.0
s390         randconfig-2007-20261212    gcc-11.5.0
s390         randconfig-2007-20261214    gcc-13.5.0
s390         randconfig-2200-20261212    clang-17   smatch
s390         randconfig-2200-20261212    clang-19   smatch
s390         randconfig-2200-20261214    gcc-13.5.0 smatch
s390        randconfig-r2100-20261212    gcc-9.5.0  cocci
s390        randconfig-r2103-20261212    gcc-8.5.0  cocci
s390        randconfig-r2105-20261212    gcc-8.5.0  cocci
sh                          defconfig    gcc-14
sh                  r7785rp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2001-20261212    gcc-16.2.0
sh           randconfig-2002-20261212    gcc-16.2.0
sh           randconfig-2003-20261212    gcc-16.2.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2005-20261212    gcc-16.2.0
sh           randconfig-2006-20261212    gcc-11.5.0
sh           randconfig-2006-20261214    gcc-13.5.0
sh           randconfig-2007-20261212    gcc-11.5.0
sh           randconfig-2007-20261214    gcc-13.5.0
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh          randconfig-r2100-20261212    gcc-8.5.0  cocci
sh          randconfig-r2105-20261214    gcc-9.5.0  cocci
sh          randconfig-r2108-20261212    clang-18   cocci
sh          randconfig-r2110-20261212    clang-24   cocci
sh          randconfig-r2303-20261212    gcc-9.5.0  sparse
sh                  rsk7203_defconfig    gcc-16.2.0
sh              rts7751r2d1_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh          sh7785lcr_32bit_defconfig    clang-17
sh          sh7785lcr_32bit_defconfig    gcc-16.2.0
sh                      ul2_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261212    gcc-8.5.0
sparc        randconfig-2000-20261214    clang-20
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2001-20261214    clang-20
sparc        randconfig-2002-20261212    clang-24
sparc        randconfig-2003-20261212    clang-24
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc        randconfig-2200-20261213    gcc-15.3.0 smatch
sparc        randconfig-2200-20261214    gcc-12.5.0 smatch
sparc       randconfig-r2110-20261212    clang-18   cocci
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2000-20261214    clang-20
sparc64      randconfig-2001-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261214    clang-20
sparc64      randconfig-2002-20261212    clang-24
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2200-20261212    clang-20   smatch
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64      randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64     randconfig-r2101-20261212    gcc-8.5.0  cocci
sparc64     randconfig-r2300-20261212    gcc-11.5.0 sparse
sparc64     randconfig-r2303-20261212    gcc-11.5.0 sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261212    gcc-8.5.0
um           randconfig-2000-20261214    clang-20
um           randconfig-2001-20261212    gcc-8.5.0
um           randconfig-2001-20261214    clang-20
um           randconfig-2002-20261212    clang-24
um           randconfig-2003-20261212    clang-24
um           randconfig-2200-20261212    clang-24   smatch
um          randconfig-r2104-20261212    gcc-8.5.0  cocci
um          randconfig-r2301-20261212    gcc-9.5.0  sparse
um          randconfig-r2304-20261212    gcc-11.5.0 sparse
um          randconfig-r2306-20261212    gcc-8.5.0  sparse
um          randconfig-r2308-20261214    gcc-16.2.0 sparse
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261212    clang-22
x86_64       randconfig-2000-20261214    gcc-14
x86_64       randconfig-2001-20261212    clang-22
x86_64       randconfig-2001-20261214    gcc-14
x86_64       randconfig-2002-20261212    clang-22
x86_64       randconfig-2002-20261214    gcc-14
x86_64       randconfig-2003-20261212    clang-22
x86_64       randconfig-2003-20261214    gcc-14
x86_64       randconfig-2004-20261212    clang-22
x86_64       randconfig-2004-20261214    gcc-14
x86_64       randconfig-2005-20261212    clang-22
x86_64       randconfig-2005-20261214    gcc-14
x86_64       randconfig-2006-20261212    clang-22
x86_64       randconfig-2006-20261212    clang-23
x86_64       randconfig-2007-20261212    clang-22
x86_64       randconfig-2007-20261212    clang-23
x86_64       randconfig-2008-20261212    clang-22
x86_64       randconfig-2008-20261212    clang-23
x86_64       randconfig-2009-20261212    clang-22
x86_64       randconfig-2009-20261212    clang-23
x86_64       randconfig-2010-20261212    clang-22
x86_64       randconfig-2010-20261212    clang-23
x86_64       randconfig-2011-20261212    clang-22
x86_64       randconfig-2011-20261212    clang-23
x86_64       randconfig-2100-20261212    clang-22   cocci
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2100-20261214    clang-23   cocci
x86_64       randconfig-2101-20261212    clang-22   cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2101-20261214    clang-23   cocci
x86_64       randconfig-2102-20261212    clang-22   cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2102-20261214    clang-23   cocci
x86_64       randconfig-2103-20261212    clang-22   cocci
x86_64       randconfig-2103-20261212    clang-23   cocci
x86_64       randconfig-2103-20261214    clang-23   cocci
x86_64       randconfig-2104-20261212    clang-22   cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2104-20261214    clang-23   cocci
x86_64       randconfig-2105-20261212    clang-22   cocci
x86_64       randconfig-2105-20261212    clang-23   cocci
x86_64       randconfig-2105-20261214    clang-23   cocci
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64       randconfig-2200-20261214    gcc-14     smatch
x86_64       randconfig-2300-20261212    clang-22   sparse
x86_64       randconfig-2301-20261212    clang-22   sparse
x86_64       randconfig-2302-20261212    clang-22   sparse
x86_64      randconfig-r2105-20261212    gcc-9.5.0  cocci
x86_64      randconfig-r2108-20261212    clang-24   cocci
x86_64      randconfig-r2109-20261212    gcc-8.5.0  cocci
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa       randconfig-2000-20261212    gcc-16.2.0
xtensa       randconfig-2000-20261214    gcc-14.4.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2001-20261214    gcc-14.4.0
xtensa       randconfig-2002-20261212    clang-24
xtensa       randconfig-2003-20261212    clang-24
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa      randconfig-r2102-20261214    gcc-9.5.0  cocci
xtensa      randconfig-r2103-20261214    gcc-9.5.0  cocci
xtensa      randconfig-r2301-20261212    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
