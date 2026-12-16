Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26874606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 01:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=c5BGSvtk;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JYFdvesM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 017B2608B7;
	Wed, 16 Dec 2026 01:07:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id smHur0LjsM5q; Wed, 16 Dec 2026 01:07:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 98D69608D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797383261;
	b=O+ZOAKXU15nSnw8V153+M2pRBZ/vvSuZk6RMOsBl+A6t71BVTVCTh9QX32Mj0JkTK/rA
	 rwKVgiZ9GC82EpnddtXVEd+ExeZVOXxAab/HQev6s5+kV4ahvoLaARnqLEN8z0bKD2S/J
	 kCayKWbo7qFMbfyOOIU7BGB/yBBWQK58aVyCs3a8jsOGpLsHJmtl3v+P3ceeHSGcl3R/P
	 8ziQ/FMAlJEOC5KqrBrxcTUhxMs4MU88+d+CqdpF6YvD6NyGq9fa2nsJnsk76HqJDuuip
	 EJV2rRnvdFx6iEibRmlAatjbpU02OjMv9FewjQyLnoG2QyYZhVVL9aOdeyPvxkeZOEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797383261;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=yE4WgI6byLAxHiYlwP0i/7UB1W8ZQES8I5pRzby35q0=;
	b=D0IYZfCBT1Qk8CcA+/a6QrWrzQLouu/7Ge4CAf4pI1I+21PVmY0LcFUzC1XCCFF0HY3W
	 ZTsMPTSzpxaLe7tkC8ZT3pXnU9nOllkfaVI0KSEYS3lq9ivqKbf9wrjfc9spvF1iYey2o
	 d/jVKcRh1cHuzpgpTNxWpggGBCE/woi1+1c1CzIw9/hzukmOEoUE9hCsFn5U8ytwuOw8G
	 P6Gd/UNuzWI7mcrHbQqH7XRwNohVUQG5sB9a18FHKnAzJBNu7Q2Z1b+X+/3Q7ZC1z5PAR
	 XxvD1BvRSGKumI6W2PcmVp5ftbKfCOCQQwXGSa40dKkixTRmRBYoRf9+9T3lF3KchGw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797383261;
	bh=yE4WgI6byLAxHiYlwP0i/7UB1W8ZQES8I5pRzby35q0=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=c5BGSvtkRNxQ0JzyGL770zVqqO3rgCYrMzTYCodUIR9EDy0UD6eNBlBAhTs6B6nuY
	 aqTaBFKnJmreg1afulkf+u90qson9EZKV6Z9uojxfN/J4roVwW4fH8VXvslDGhwvIS
	 BSWDmkUc1HIwh+eCo+aa0hW1WLGPWVX/XDK2KOQByZulHec67SN7qHaESBWRjpDGk3
	 bDgLZ5KvH8/lwh4cSQnq5bPZrzghtvGfvlmSTR+d0JzWxEtBgxWD/qgygkyyytrqdh
	 hur/hklu0Vwvp3BI6weyCYFqrI9M5Joua3EeB7vyQLYJ/PrOBQuaBcHClMg0DL1hLk
	 jY/3LMG4Rwi5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98D69608D9;
	Wed, 16 Dec 2026 01:07:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D3A91BF
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:07:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2E5E64066E
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:07:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G97YuRBbtHAc for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 01:07:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 62FAD4066D
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=JYFdvesM
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 62FAD4066D
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:07:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797383260; x=1828919260; h=date:from:to:subject:message-id;
 bh=yE4WgI6byLAxHiYlwP0i/7UB1W8ZQES8I5pRzby35q0=;
 b=JYFdvesM0uHPnfe1uG9ddzn5hNYXyYF1Vw2h+Gr8o07F+JiUnYUTxhEP
 7fUpR8Q9/M6ZANsmkYxy3WFqjIpogJ1UnWk0hzWy8kRfPOSIGuGkGJDki
 HIHMpVUy7ge4R0TDMYKdVMzVD6QjSUwTDvwi9SkDxnQG9cPRAlGYyl3Dc
 a2XC/CK13NBw3zOrnYF9iVsaFGSEusTupf17CXc0S3wQCBpGzBIDmc8qP
 nV7khgJuc9Y960Y0BqVNZD8xTEeSWsFEFeSW+I6iqN1mU2sJ2Dx6eHssP
 I507vyzTNxRjuZfqWBzQNim9yoEh/XyhLIV5fFhpvcAAfcNywSrzPHFx3 Q==;
X-CSE-ConnectionGUID: bLuYIlkXS7WIpq1hPPiL9w==
X-CSE-MsgGUID: egg5Sg47R4+4mXBMc5ERCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6376825"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6376825"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 17:07:38 -0800
X-CSE-ConnectionGUID: OUanjTU4QW6M9Is/2NMsZA==
X-CSE-MsgGUID: ZhN+/Z83RqCtr3CdPPaVCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="16952471"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by orviesa004.jf.intel.com with ESMTP; 15 Dec 2026 17:07:35 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xddUT-00000000K9H-3VFO;
 Wed, 16 Dec 2026 01:07:33 +0000
Date: Wed, 16 Dec 2026 09:06:46 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:100GbE] BUILD SUCCESS
 5522001ea087422dccd05018e1b7ec9dc1060cd7
Message-ID: <20261216090646.lk0bx1qr-lkp@intel.com>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git 100GbE
branch HEAD: 5522001ea087422dccd05018e1b7ec9dc1060cd7  net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition

elapsed time: 1621m

configs tested: 714
configs skipped: 8

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261214    gcc-13.5.0
alpha        randconfig-2000-20261215    gcc-13.5.0
alpha        randconfig-2001-20261214    gcc-13.5.0
alpha        randconfig-2001-20261215    gcc-13.5.0
alpha        randconfig-2200-20261214    gcc-12.5.0 smatch
alpha        randconfig-2200-20261215    gcc-13.5.0 smatch
alpha       randconfig-r2103-20261215    gcc-9.5.0  cocci
alpha       randconfig-r2104-20261215    gcc-14.4.0 cocci
alpha       randconfig-r2105-20261215    gcc-9.5.0  cocci
alpha       randconfig-r2106-20261215    gcc-9.5.0  cocci
alpha       randconfig-r2107-20261214    gcc-14.4.0 cocci
alpha       randconfig-r2109-20261215    gcc-14     cocci
alpha       randconfig-r2110-20261214    gcc-11.5.0 cocci
alpha       randconfig-r2301-20261215    gcc-15.3.0 sparse
alpha       randconfig-r2307-20261214    gcc-8.5.0  sparse
alpha       randconfig-r2307-20261215    gcc-16.2.0 sparse
arc                         defconfig    gcc-16.2.0
arc                 haps_hs_defconfig    gcc-16.2.0
arc                    hsdk_defconfig    gcc-16.2.0
arc          randconfig-2000-20261214    gcc-8.5.0
arc          randconfig-2000-20261215    gcc-13.5.0
arc          randconfig-2001-20261214    gcc-8.5.0
arc          randconfig-2001-20261215    gcc-13.5.0
arc          randconfig-2002-20261214    gcc-8.5.0
arc          randconfig-2002-20261215    gcc-13.5.0
arc          randconfig-2003-20261214    gcc-8.5.0
arc          randconfig-2003-20261215    gcc-13.5.0
arc          randconfig-2004-20261214    gcc-8.5.0
arc          randconfig-2004-20261215    gcc-13.5.0
arc          randconfig-2005-20261214    gcc-8.5.0
arc          randconfig-2005-20261215    gcc-13.5.0
arc          randconfig-2006-20261214    gcc-8.5.0
arc          randconfig-2006-20261215    clang-17
arc          randconfig-2007-20261214    gcc-8.5.0
arc          randconfig-2007-20261215    clang-17
arc          randconfig-2200-20261214    gcc-16.2.0 smatch
arc          randconfig-2200-20261215    gcc-9.5.0  smatch
arc         randconfig-r2101-20261214    clang-24   cocci
arc         randconfig-r2103-20261215    clang-24   cocci
arc         randconfig-r2104-20261214    clang-24   cocci
arc         randconfig-r2104-20261215    gcc-8.5.0  cocci
arc         randconfig-r2105-20261214    gcc-10.5.0 cocci
arc         randconfig-r2108-20261215    gcc-14     cocci
arc         randconfig-r2301-20261214    gcc-11.5.0 sparse
arc         randconfig-r2302-20261215    gcc-8.5.0  sparse
arc         randconfig-r2306-20261214    gcc-11.5.0 sparse
arc         randconfig-r2310-20261214    gcc-8.5.0  sparse
arc         randconfig-r2310-20261215    gcc-10.5.0 sparse
arm               aspeed_g4_defconfig    gcc-16.2.0
arm                 axm55xx_defconfig    clang-24
arm                clps711x_defconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm                  exynos_defconfig    gcc-16.2.0
arm               imx_v4_v5_defconfig    gcc-16.2.0
arm              integrator_defconfig    gcc-16.2.0
arm                  pxa168_defconfig    clang-24
arm                  pxa168_defconfig    gcc-16.2.0
arm                  pxa3xx_defconfig    gcc-16.2.0
arm                     pxa_defconfig    clang-24
arm          randconfig-2000-20261214    gcc-11.5.0
arm          randconfig-2000-20261215    clang-24
arm          randconfig-2001-20261214    gcc-11.5.0
arm          randconfig-2001-20261215    clang-24
arm          randconfig-2002-20261214    gcc-11.5.0
arm          randconfig-2002-20261215    clang-24
arm          randconfig-2003-20261214    gcc-8.5.0
arm          randconfig-2003-20261215    clang-17
arm          randconfig-2004-20261214    gcc-8.5.0
arm          randconfig-2004-20261215    clang-17
arm          randconfig-2005-20261214    gcc-8.5.0
arm          randconfig-2005-20261215    clang-17
arm          randconfig-2006-20261214    gcc-8.5.0
arm          randconfig-2006-20261215    clang-17
arm          randconfig-2200-20261214    gcc-8.5.0  smatch
arm          randconfig-2200-20261215    clang-17   smatch
arm         randconfig-r2102-20261214    clang-24   cocci
arm         randconfig-r2104-20261214    gcc-9.5.0  cocci
arm         randconfig-r2105-20261215    gcc-11.5.0 cocci
arm         randconfig-r2106-20261215    gcc-14     cocci
arm         randconfig-r2108-20261215    clang-17   cocci
arm         randconfig-r2109-20261214    gcc-11.5.0 cocci
arm         randconfig-r2110-20261215    gcc-9.5.0  cocci
arm         randconfig-r2111-20261214    clang-22   cocci
arm         randconfig-r2301-20261214    clang-20   sparse
arm         randconfig-r2301-20261215    gcc-8.5.0  sparse
arm         randconfig-r2302-20261214    clang-24   sparse
arm         randconfig-r2305-20261214    gcc-10.5.0 sparse
arm         randconfig-r2308-20261215    gcc-9.5.0  sparse
arm         randconfig-r2309-20261215    gcc-10.5.0 sparse
arm                     rpc_defconfig    gcc-16.2.0
arm                   u8500_defconfig    gcc-16.2.0
arm                 wpcm450_defconfig    gcc-16.2.0
arm64                    alldefconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261214    gcc-11.5.0
arm64        randconfig-2000-20261215    clang-24
arm64        randconfig-2001-20261214    gcc-11.5.0
arm64        randconfig-2001-20261215    clang-24
arm64        randconfig-2002-20261214    gcc-11.5.0
arm64        randconfig-2002-20261215    clang-24
arm64        randconfig-2003-20261214    gcc-16.2.0
arm64        randconfig-2003-20261215    gcc-16.2.0
arm64        randconfig-2004-20261214    gcc-16.2.0
arm64        randconfig-2004-20261215    gcc-16.2.0
arm64        randconfig-2005-20261214    gcc-16.2.0
arm64        randconfig-2005-20261215    gcc-16.2.0
arm64        randconfig-2006-20261214    gcc-16.2.0
arm64        randconfig-2006-20261215    gcc-16.2.0
arm64        randconfig-2200-20261214    gcc-8.5.0  smatch
arm64        randconfig-2200-20261215    clang-21   smatch
arm64       randconfig-r2100-20261215    clang-24   cocci
arm64       randconfig-r2105-20261215    gcc-10.5.0 cocci
arm64       randconfig-r2108-20261215    gcc-16.2.0 cocci
arm64       randconfig-r2110-20261214    clang-22   cocci
arm64       randconfig-r2303-20261214    gcc-11.5.0 sparse
arm64       randconfig-r2303-20261215    gcc-8.5.0  sparse
arm64       randconfig-r2304-20261215    gcc-8.5.0  sparse
arm64       randconfig-r2306-20261214    gcc-8.5.0  sparse
arm64       randconfig-r2306-20261215    gcc-9.5.0  sparse
arm64       randconfig-r2309-20261214    clang-24   sparse
arm64       randconfig-r2309-20261214    gcc-8.5.0  sparse
arm64       randconfig-r2310-20261214    clang-24   sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261214    gcc-14.4.0
csky         randconfig-2000-20261215    gcc-15.3.0
csky         randconfig-2001-20261214    gcc-14.4.0
csky         randconfig-2001-20261215    gcc-15.3.0
csky         randconfig-2002-20261214    gcc-16.2.0
csky         randconfig-2002-20261215    gcc-16.2.0
csky         randconfig-2003-20261214    gcc-16.2.0
csky         randconfig-2003-20261215    gcc-16.2.0
csky         randconfig-2200-20261214    gcc-12.5.0 smatch
csky         randconfig-2200-20261215    gcc-9.5.0  smatch
csky        randconfig-r2100-20261214    gcc-10.5.0 cocci
csky        randconfig-r2100-20261214    gcc-8.5.0  cocci
csky        randconfig-r2100-20261215    gcc-9.5.0  cocci
csky        randconfig-r2102-20261215    clang-24   cocci
csky        randconfig-r2104-20261214    gcc-8.5.0  cocci
csky        randconfig-r2104-20261215    clang-24   cocci
csky        randconfig-r2105-20261214    clang-24   cocci
csky        randconfig-r2107-20261214    gcc-11.5.0 cocci
csky        randconfig-r2302-20261215    gcc-8.5.0  sparse
csky        randconfig-r2304-20261215    gcc-15.3.0 sparse
csky        randconfig-r2306-20261215    gcc-14.4.0 sparse
csky        randconfig-r2307-20261215    gcc-9.5.0  sparse
csky        randconfig-r2309-20261215    gcc-9.5.0  sparse
csky        randconfig-r2311-20261215    gcc-10.5.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261214    gcc-14.4.0
hexagon      randconfig-2000-20261215    gcc-15.3.0
hexagon      randconfig-2001-20261214    gcc-14.4.0
hexagon      randconfig-2001-20261215    gcc-15.3.0
hexagon      randconfig-2002-20261214    clang-18
hexagon      randconfig-2002-20261215    clang-17
hexagon      randconfig-2003-20261214    clang-18
hexagon      randconfig-2003-20261215    clang-17
hexagon      randconfig-2200-20261214    clang-24   smatch
hexagon      randconfig-2200-20261215    clang-24   smatch
hexagon     randconfig-r2102-20261214    gcc-10.5.0 cocci
hexagon     randconfig-r2106-20261214    gcc-11.5.0 cocci
hexagon     randconfig-r2108-20261214    gcc-11.5.0 cocci
hexagon     randconfig-r2111-20261215    gcc-14     cocci
hexagon     randconfig-r2309-20261214    gcc-8.5.0  sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261214    gcc-14
i386         randconfig-2000-20261215    clang-23
i386         randconfig-2001-20261214    gcc-14
i386         randconfig-2001-20261215    clang-23
i386         randconfig-2002-20261214    gcc-14
i386         randconfig-2002-20261215    clang-23
i386         randconfig-2003-20261214    gcc-14
i386         randconfig-2003-20261215    clang-23
i386         randconfig-2004-20261214    gcc-14
i386         randconfig-2004-20261215    clang-23
i386         randconfig-2005-20261214    gcc-14
i386         randconfig-2005-20261215    clang-23
i386         randconfig-2006-20261214    gcc-14
i386         randconfig-2006-20261215    clang-23
i386         randconfig-2007-20261214    gcc-14
i386         randconfig-2007-20261215    clang-23
i386         randconfig-2008-20261214    gcc-14
i386         randconfig-2008-20261215    clang-23
i386         randconfig-2009-20261214    gcc-14
i386         randconfig-2009-20261215    clang-23
i386         randconfig-2010-20261214    gcc-14
i386         randconfig-2010-20261215    clang-23
i386         randconfig-2011-20261214    gcc-14
i386         randconfig-2011-20261215    clang-23
i386         randconfig-2012-20261214    gcc-14
i386         randconfig-2012-20261215    clang-23
i386         randconfig-2100-20261214    clang-23   cocci
i386         randconfig-2100-20261215    clang-23   cocci
i386         randconfig-2101-20261214    clang-23   cocci
i386         randconfig-2101-20261215    clang-23   cocci
i386         randconfig-2102-20261214    clang-23   cocci
i386         randconfig-2102-20261215    clang-23   cocci
i386         randconfig-2103-20261214    clang-23   cocci
i386         randconfig-2103-20261215    clang-23   cocci
i386         randconfig-2104-20261214    clang-23   cocci
i386         randconfig-2104-20261215    clang-23   cocci
i386         randconfig-2105-20261214    clang-23   cocci
i386         randconfig-2105-20261215    clang-23   cocci
i386         randconfig-2200-20261214    clang-23   smatch
i386         randconfig-2200-20261215    gcc-14     smatch
i386         randconfig-2300-20261214    clang-23   sparse
i386         randconfig-2300-20261215    clang-23   sparse
i386         randconfig-2301-20261214    clang-23   sparse
i386         randconfig-2301-20261215    clang-23   sparse
i386         randconfig-2302-20261214    clang-23   sparse
i386         randconfig-2302-20261215    clang-23   sparse
i386        randconfig-r2103-20261214    gcc-10.5.0 cocci
i386        randconfig-r2104-20261215    clang-24   cocci
i386        randconfig-r2105-20261214    gcc-12.5.0 cocci
i386        randconfig-r2107-20261215    gcc-14     cocci
i386        randconfig-r2109-20261214    gcc-14.4.0 cocci
i386        randconfig-r2109-20261215    gcc-14     cocci
i386        randconfig-r2109-20261215    gcc-9.5.0  cocci
i386        randconfig-r2110-20261215    gcc-14     cocci
i386        randconfig-r2301-20261214    gcc-8.5.0  sparse
i386        randconfig-r2303-20261215    gcc-14     sparse
i386        randconfig-r2304-20261215    gcc-14     sparse
i386        randconfig-r2305-20261215    gcc-15.3.0 sparse
i386        randconfig-r2308-20261214    gcc-11.5.0 sparse
i386        randconfig-r2310-20261214    gcc-11.5.0 sparse
i386        randconfig-r2311-20261214    gcc-11.5.0 sparse
i386        randconfig-r2311-20261214    gcc-8.5.0  sparse
loongarch                   defconfig    clang-22
loongarch        loongson64_defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261214    gcc-8.5.0
loongarch    randconfig-2000-20261215    gcc-9.5.0
loongarch    randconfig-2001-20261214    gcc-8.5.0
loongarch    randconfig-2001-20261215    gcc-9.5.0
loongarch    randconfig-2002-20261214    clang-18
loongarch    randconfig-2002-20261215    clang-17
loongarch    randconfig-2003-20261214    clang-18
loongarch    randconfig-2003-20261215    clang-17
loongarch    randconfig-2200-20261215    clang-18   smatch
loongarch   randconfig-r2100-20261215    gcc-14.4.0 cocci
loongarch   randconfig-r2101-20261215    clang-24   cocci
loongarch   randconfig-r2103-20261215    gcc-11.5.0 cocci
loongarch   randconfig-r2105-20261215    clang-24   cocci
loongarch   randconfig-r2107-20261214    gcc-14.4.0 cocci
loongarch   randconfig-r2108-20261214    clang-23   cocci
loongarch   randconfig-r2300-20261215    gcc-14     sparse
loongarch   randconfig-r2300-20261215    gcc-8.5.0  sparse
loongarch   randconfig-r2302-20261214    gcc-10.5.0 sparse
loongarch   randconfig-r2310-20261215    gcc-9.5.0  sparse
m68k                        defconfig    clang-22
m68k               m5208evb_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    gcc-16.2.0
m68k                  multi_defconfig    clang-24
m68k                mvme147_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261214    gcc-13.5.0
m68k         randconfig-2000-20261215    gcc-13.5.0
m68k         randconfig-2001-20261214    gcc-13.5.0
m68k         randconfig-2001-20261215    gcc-13.5.0
m68k         randconfig-2200-20261215    gcc-12.5.0 smatch
m68k        randconfig-r2100-20261214    gcc-12.5.0 cocci
m68k        randconfig-r2101-20261215    gcc-9.5.0  cocci
m68k        randconfig-r2103-20261215    gcc-10.5.0 cocci
m68k        randconfig-r2107-20261214    clang-22   cocci
m68k        randconfig-r2108-20261215    gcc-14     cocci
m68k        randconfig-r2110-20261215    clang-17   cocci
m68k        randconfig-r2110-20261215    gcc-16.2.0 cocci
m68k        randconfig-r2302-20261214    gcc-11.5.0 sparse
m68k        randconfig-r2303-20261214    clang-24   sparse
m68k        randconfig-r2305-20261215    gcc-14.4.0 sparse
m68k        randconfig-r2310-20261214    gcc-15.3.0 sparse
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261214    gcc-13.5.0
microblaze   randconfig-2000-20261215    gcc-13.5.0
microblaze   randconfig-2001-20261215    gcc-13.5.0
microblaze   randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze   randconfig-2200-20261215    gcc-8.5.0  smatch
microblaze  randconfig-r2102-20261215    clang-24   cocci
microblaze  randconfig-r2102-20261215    gcc-8.5.0  cocci
microblaze  randconfig-r2104-20261214    gcc-14.4.0 cocci
microblaze  randconfig-r2110-20261214    clang-22   cocci
microblaze  randconfig-r2111-20261214    gcc-14.4.0 cocci
microblaze  randconfig-r2300-20261214    gcc-10.5.0 sparse
microblaze  randconfig-r2303-20261215    gcc-15.3.0 sparse
microblaze  randconfig-r2305-20261214    gcc-11.5.0 sparse
microblaze  randconfig-r2306-20261214    clang-24   sparse
microblaze  randconfig-r2307-20261214    gcc-8.5.0  sparse
microblaze  randconfig-r2309-20261215    gcc-9.5.0  sparse
mips          cavium_octeon_defconfig    gcc-16.2.0
mips             decstation_defconfig    gcc-16.2.0
mips                  eyeq5_defconfig    gcc-16.2.0
mips             eyeq6lplus_defconfig    gcc-16.2.0
mips                   ip32_defconfig    clang-24
mips              maltaaprp_defconfig    clang-24
mips              maltasmvp_defconfig    gcc-16.2.0
mips            maltaup_xpa_defconfig    clang-24
mips         randconfig-2000-20261214    clang-17
mips         randconfig-2000-20261215    gcc-8.5.0
mips         randconfig-2001-20261214    clang-17
mips         randconfig-2001-20261215    gcc-8.5.0
mips         randconfig-2002-20261214    clang-17
mips         randconfig-2002-20261215    gcc-8.5.0
mips         randconfig-2200-20261215    clang-17   smatch
mips        randconfig-r2100-20261214    gcc-8.5.0  cocci
mips        randconfig-r2101-20261214    clang-24   cocci
mips        randconfig-r2101-20261215    gcc-14.4.0 cocci
mips        randconfig-r2102-20261214    clang-24   cocci
mips        randconfig-r2103-20261214    gcc-8.5.0  cocci
mips        randconfig-r2104-20261214    gcc-10.5.0 cocci
mips        randconfig-r2104-20261215    gcc-10.5.0 cocci
mips        randconfig-r2105-20261214    clang-24   cocci
mips        randconfig-r2106-20261214    gcc-14.4.0 cocci
mips        randconfig-r2106-20261215    gcc-14     cocci
mips        randconfig-r2107-20261215    gcc-14     cocci
mips        randconfig-r2111-20261215    gcc-9.5.0  cocci
mips        randconfig-r2300-20261215    gcc-15.3.0 sparse
mips        randconfig-r2301-20261215    gcc-14     sparse
mips        randconfig-r2306-20261215    gcc-12.5.0 sparse
mips        randconfig-r2308-20261214    clang-24   sparse
mips        randconfig-r2308-20261214    gcc-8.5.0  sparse
mips        randconfig-r2309-20261214    gcc-8.5.0  sparse
mips        randconfig-r2311-20261214    gcc-8.5.0  sparse
mips               rbtx49xx_defconfig    clang-24
mips               rbtx49xx_defconfig    gcc-16.2.0
mips                vocore2_defconfig    clang-24
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261214    gcc-8.5.0
nios2        randconfig-2000-20261215    gcc-9.5.0
nios2        randconfig-2001-20261214    gcc-8.5.0
nios2        randconfig-2001-20261215    gcc-9.5.0
nios2        randconfig-2002-20261214    clang-18
nios2        randconfig-2002-20261215    clang-17
nios2        randconfig-2003-20261214    clang-18
nios2        randconfig-2003-20261215    clang-17
nios2        randconfig-2200-20261214    gcc-8.5.0  smatch
nios2        randconfig-2200-20261215    gcc-9.5.0  smatch
nios2       randconfig-r2100-20261215    gcc-10.5.0 cocci
nios2       randconfig-r2103-20261215    gcc-8.5.0  cocci
nios2       randconfig-r2104-20261214    gcc-12.5.0 cocci
nios2       randconfig-r2106-20261215    gcc-16.2.0 cocci
nios2       randconfig-r2111-20261214    gcc-14.4.0 cocci
nios2       randconfig-r2301-20261214    gcc-10.5.0 sparse
nios2       randconfig-r2303-20261215    gcc-8.5.0  sparse
nios2       randconfig-r2305-20261215    gcc-14     sparse
nios2       randconfig-r2309-20261214    gcc-15.3.0 sparse
nios2       randconfig-r2310-20261214    gcc-8.5.0  sparse
nios2       randconfig-r2311-20261215    gcc-9.5.0  sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261214    clang-17
openrisc     randconfig-2000-20261215    gcc-8.5.0
openrisc     randconfig-2001-20261214    clang-17
openrisc     randconfig-2001-20261215    gcc-8.5.0
openrisc     randconfig-2002-20261214    clang-17
openrisc     randconfig-2002-20261215    gcc-8.5.0
openrisc     randconfig-2200-20261214    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261215    gcc-9.5.0  smatch
openrisc    randconfig-r2100-20261214    clang-24   cocci
openrisc    randconfig-r2100-20261215    clang-24   cocci
openrisc    randconfig-r2101-20261215    clang-24   cocci
openrisc    randconfig-r2104-20261215    gcc-11.5.0 cocci
openrisc    randconfig-r2105-20261214    gcc-8.5.0  cocci
openrisc    randconfig-r2111-20261215    clang-17   cocci
openrisc    randconfig-r2300-20261215    gcc-14.4.0 sparse
openrisc    randconfig-r2301-20261215    gcc-8.5.0  sparse
openrisc    randconfig-r2304-20261214    gcc-11.5.0 sparse
openrisc    randconfig-r2306-20261214    gcc-8.5.0  sparse
openrisc    randconfig-r2307-20261215    gcc-9.5.0  sparse
openrisc    randconfig-r2308-20261214    gcc-15.3.0 sparse
openrisc    randconfig-r2309-20261215    gcc-16.2.0 sparse
openrisc               virt_defconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc        generic-32bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261214    gcc-8.5.0
parisc       randconfig-2000-20261215    gcc-9.5.0
parisc       randconfig-2001-20261214    gcc-8.5.0
parisc       randconfig-2001-20261215    gcc-9.5.0
parisc       randconfig-2002-20261214    gcc-8.5.0
parisc       randconfig-2002-20261215    gcc-10.5.0
parisc       randconfig-2003-20261214    gcc-8.5.0
parisc       randconfig-2003-20261215    gcc-10.5.0
parisc       randconfig-2200-20261214    gcc-10.5.0 smatch
parisc       randconfig-2200-20261215    gcc-11.5.0 smatch
parisc      randconfig-r2107-20261214    clang-23   cocci
parisc      randconfig-r2111-20261215    gcc-16.2.0 cocci
parisc      randconfig-r2300-20261214    clang-24   sparse
parisc      randconfig-r2300-20261214    gcc-8.5.0  sparse
parisc      randconfig-r2301-20261214    clang-24   sparse
parisc      randconfig-r2309-20261215    gcc-14.4.0 sparse
parisc      randconfig-r2311-20261215    gcc-12.5.0 sparse
parisc64                    defconfig    clang-22
powerpc            adder875_defconfig    gcc-16.2.0
powerpc            amigaone_defconfig    clang-24
powerpc           bluestone_defconfig    clang-24
powerpc             mpc512x_defconfig    gcc-16.2.0
powerpc         mpc8315_rdb_defconfig    gcc-16.2.0
powerpc         mpc832x_rdb_defconfig    clang-24
powerpc              pcm030_defconfig    gcc-16.2.0
powerpc             powernv_defconfig    gcc-16.2.0
powerpc             ppa8548_defconfig    clang-24
powerpc      randconfig-2000-20261214    gcc-8.5.0
powerpc      randconfig-2000-20261215    clang-23
powerpc      randconfig-2001-20261214    gcc-8.5.0
powerpc      randconfig-2001-20261215    clang-23
powerpc      randconfig-2002-20261214    gcc-8.5.0
powerpc      randconfig-2002-20261215    clang-23
powerpc      randconfig-2003-20261214    gcc-8.5.0
powerpc      randconfig-2003-20261215    gcc-10.5.0
powerpc      randconfig-2004-20261214    gcc-8.5.0
powerpc      randconfig-2004-20261215    gcc-10.5.0
powerpc      randconfig-2200-20261214    gcc-9.5.0  smatch
powerpc      randconfig-2200-20261215    gcc-12.5.0 smatch
powerpc     randconfig-r2100-20261214    clang-24   cocci
powerpc     randconfig-r2101-20261215    gcc-11.5.0 cocci
powerpc     randconfig-r2102-20261215    gcc-14.4.0 cocci
powerpc     randconfig-r2305-20261214    gcc-8.5.0  sparse
powerpc     randconfig-r2306-20261215    gcc-10.5.0 sparse
powerpc     randconfig-r2307-20261214    clang-24   sparse
powerpc     randconfig-r2308-20261215    gcc-10.5.0 sparse
powerpc     randconfig-r2308-20261215    gcc-14.4.0 sparse
powerpc            sam440ep_defconfig    clang-24
powerpc          storcenter_defconfig    gcc-16.2.0
powerpc             stx_gp3_defconfig    gcc-16.2.0
powerpc             tqm8540_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261214    gcc-8.5.0
powerpc64    randconfig-2000-20261215    clang-23
powerpc64    randconfig-2001-20261214    gcc-8.5.0
powerpc64    randconfig-2001-20261215    clang-23
powerpc64    randconfig-2002-20261214    gcc-8.5.0
powerpc64    randconfig-2002-20261215    clang-23
powerpc64    randconfig-2003-20261214    gcc-8.5.0
powerpc64    randconfig-2003-20261215    gcc-10.5.0
powerpc64    randconfig-2004-20261214    gcc-8.5.0
powerpc64    randconfig-2004-20261215    gcc-10.5.0
powerpc64    randconfig-2200-20261214    gcc-11.5.0 smatch
powerpc64    randconfig-2200-20261215    clang-17   smatch
powerpc64   randconfig-r2101-20261214    gcc-10.5.0 cocci
powerpc64   randconfig-r2104-20261215    gcc-9.5.0  cocci
powerpc64   randconfig-r2107-20261214    gcc-14.4.0 cocci
powerpc64   randconfig-r2107-20261215    clang-17   cocci
powerpc64   randconfig-r2109-20261215    clang-17   cocci
powerpc64   randconfig-r2303-20261214    gcc-10.5.0 sparse
powerpc64   randconfig-r2303-20261214    gcc-8.5.0  sparse
powerpc64   randconfig-r2306-20261215    gcc-16.2.0 sparse
powerpc64   randconfig-r2306-20261215    gcc-9.5.0  sparse
powerpc64   randconfig-r2307-20261215    gcc-14.4.0 sparse
powerpc64   randconfig-r2310-20261215    gcc-9.5.0  sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261214    clang-20
riscv        randconfig-2000-20261215    clang-24
riscv        randconfig-2001-20261214    clang-20
riscv        randconfig-2001-20261215    clang-24
riscv        randconfig-2002-20261214    clang-20
riscv        randconfig-2002-20261215    clang-24
riscv        randconfig-2003-20261214    clang-20
riscv        randconfig-2003-20261215    clang-24
riscv        randconfig-2004-20261214    clang-20
riscv        randconfig-2004-20261215    clang-24
riscv        randconfig-2005-20261214    clang-20
riscv        randconfig-2005-20261215    clang-24
riscv        randconfig-2006-20261214    gcc-13.5.0
riscv        randconfig-2006-20261215    gcc-8.5.0
riscv        randconfig-2007-20261214    gcc-13.5.0
riscv        randconfig-2007-20261215    gcc-8.5.0
riscv        randconfig-2200-20261214    gcc-8.5.0  smatch
riscv        randconfig-2200-20261215    gcc-12.5.0 smatch
riscv       randconfig-r2103-20261214    gcc-14.4.0 cocci
riscv       randconfig-r2103-20261215    gcc-14.4.0 cocci
riscv       randconfig-r2104-20261214    clang-24   cocci
riscv       randconfig-r2108-20261214    clang-22   cocci
riscv       randconfig-r2109-20261214    gcc-14.4.0 cocci
riscv       randconfig-r2110-20261214    gcc-14.4.0 cocci
riscv       randconfig-r2307-20261214    gcc-8.5.0  sparse
riscv       randconfig-r2308-20261214    gcc-8.5.0  sparse
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261214    clang-24
s390         randconfig-2000-20261215    gcc-10.5.0
s390         randconfig-2001-20261214    clang-24
s390         randconfig-2001-20261215    gcc-10.5.0
s390         randconfig-2002-20261214    clang-24
s390         randconfig-2002-20261215    gcc-10.5.0
s390         randconfig-2003-20261214    clang-24
s390         randconfig-2003-20261215    gcc-10.5.0
s390         randconfig-2004-20261214    clang-24
s390         randconfig-2004-20261215    gcc-10.5.0
s390         randconfig-2005-20261214    clang-24
s390         randconfig-2005-20261215    gcc-10.5.0
s390         randconfig-2006-20261214    gcc-13.5.0
s390         randconfig-2006-20261215    gcc-8.5.0
s390         randconfig-2007-20261214    gcc-13.5.0
s390         randconfig-2007-20261215    gcc-8.5.0
s390         randconfig-2200-20261214    gcc-13.5.0 smatch
s390         randconfig-2200-20261215    gcc-8.5.0  smatch
s390        randconfig-r2101-20261215    gcc-10.5.0 cocci
s390        randconfig-r2102-20261214    gcc-8.5.0  cocci
s390        randconfig-r2105-20261215    clang-24   cocci
s390        randconfig-r2106-20261214    clang-22   cocci
s390        randconfig-r2106-20261214    clang-23   cocci
s390        randconfig-r2109-20261215    gcc-16.2.0 cocci
s390        randconfig-r2111-20261214    clang-22   cocci
s390        randconfig-r2300-20261214    clang-20   sparse
s390        randconfig-r2304-20261214    gcc-8.5.0  sparse
s390        randconfig-r2304-20261215    gcc-8.5.0  sparse
s390        randconfig-r2309-20261214    gcc-11.5.0 sparse
s390        randconfig-r2311-20261214    clang-24   sparse
s390        randconfig-r2311-20261215    gcc-9.5.0  sparse
sh                          defconfig    gcc-14
sh                dreamcast_defconfig    gcc-16.2.0
sh                     espt_defconfig    clang-24
sh                  kfr2r09_defconfig    clang-24
sh                  r7780mp_defconfig    clang-24
sh                  r7785rp_defconfig    clang-24
sh           randconfig-2000-20261214    gcc-10.5.0
sh           randconfig-2000-20261215    gcc-15.3.0
sh           randconfig-2001-20261214    gcc-10.5.0
sh           randconfig-2001-20261215    gcc-15.3.0
sh           randconfig-2002-20261214    gcc-10.5.0
sh           randconfig-2002-20261215    gcc-15.3.0
sh           randconfig-2003-20261214    gcc-10.5.0
sh           randconfig-2003-20261215    gcc-15.3.0
sh           randconfig-2004-20261214    gcc-10.5.0
sh           randconfig-2004-20261215    gcc-15.3.0
sh           randconfig-2005-20261214    gcc-10.5.0
sh           randconfig-2005-20261215    gcc-15.3.0
sh           randconfig-2006-20261214    gcc-13.5.0
sh           randconfig-2006-20261215    gcc-8.5.0
sh           randconfig-2007-20261214    gcc-13.5.0
sh           randconfig-2007-20261215    gcc-8.5.0
sh           randconfig-2200-20261215    gcc-13.5.0 smatch
sh          randconfig-r2101-20261214    gcc-12.5.0 cocci
sh          randconfig-r2102-20261214    gcc-12.5.0 cocci
sh          randconfig-r2102-20261215    gcc-11.5.0 cocci
sh          randconfig-r2107-20261215    gcc-9.5.0  cocci
sh          randconfig-r2108-20261214    gcc-14.4.0 cocci
sh          randconfig-r2108-20261215    gcc-9.5.0  cocci
sh          randconfig-r2111-20261214    clang-23   cocci
sh          randconfig-r2305-20261214    clang-20   sparse
sh          randconfig-r2306-20261214    gcc-15.3.0 sparse
sh          randconfig-r2308-20261215    gcc-9.5.0  sparse
sh          randconfig-r2310-20261215    gcc-16.2.0 sparse
sh                   se7721_defconfig    clang-24
sh           sh7724_generic_defconfig    clang-24
sh           sh7770_generic_defconfig    gcc-16.2.0
sparc                    alldefconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261214    clang-20
sparc        randconfig-2000-20261215    clang-21
sparc        randconfig-2001-20261214    clang-20
sparc        randconfig-2001-20261215    clang-21
sparc        randconfig-2002-20261214    gcc-14
sparc        randconfig-2002-20261215    gcc-14
sparc        randconfig-2003-20261214    gcc-14
sparc        randconfig-2003-20261215    gcc-14
sparc        randconfig-2200-20261214    gcc-12.5.0 smatch
sparc        randconfig-2200-20261215    gcc-8.5.0  smatch
sparc       randconfig-r2100-20261214    gcc-9.5.0  cocci
sparc       randconfig-r2101-20261214    gcc-8.5.0  cocci
sparc       randconfig-r2103-20261214    gcc-12.5.0 cocci
sparc       randconfig-r2104-20261214    gcc-8.5.0  cocci
sparc       randconfig-r2105-20261214    gcc-8.5.0  cocci
sparc       randconfig-r2108-20261214    gcc-14.4.0 cocci
sparc       randconfig-r2109-20261214    clang-22   cocci
sparc       randconfig-r2300-20261215    gcc-8.5.0  sparse
sparc       randconfig-r2302-20261215    gcc-15.3.0 sparse
sparc       randconfig-r2304-20261215    gcc-14.4.0 sparse
sparc       randconfig-r2307-20261214    gcc-11.5.0 sparse
sparc       randconfig-r2307-20261215    gcc-12.5.0 sparse
sparc       randconfig-r2308-20261215    gcc-16.2.0 sparse
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261214    clang-20
sparc64      randconfig-2000-20261215    clang-21
sparc64      randconfig-2001-20261214    clang-20
sparc64      randconfig-2001-20261215    clang-21
sparc64      randconfig-2002-20261214    gcc-14
sparc64      randconfig-2002-20261215    gcc-14
sparc64      randconfig-2003-20261214    gcc-14
sparc64      randconfig-2003-20261215    gcc-14
sparc64      randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64      randconfig-2200-20261215    gcc-16.2.0 smatch
sparc64     randconfig-r2102-20261215    gcc-9.5.0  cocci
sparc64     randconfig-r2103-20261214    gcc-9.5.0  cocci
sparc64     randconfig-r2103-20261215    clang-24   cocci
sparc64     randconfig-r2105-20261214    gcc-9.5.0  cocci
sparc64     randconfig-r2107-20261215    gcc-16.2.0 cocci
sparc64     randconfig-r2108-20261214    clang-22   cocci
sparc64     randconfig-r2109-20261214    clang-23   cocci
sparc64     randconfig-r2111-20261214    gcc-11.5.0 cocci
sparc64     randconfig-r2111-20261215    gcc-14     cocci
sparc64     randconfig-r2300-20261214    gcc-11.5.0 sparse
sparc64     randconfig-r2305-20261215    gcc-8.5.0  sparse
sparc64     randconfig-r2307-20261215    gcc-10.5.0 sparse
sparc64     randconfig-r2310-20261214    gcc-8.5.0  sparse
sparc64     randconfig-r2311-20261215    gcc-14.4.0 sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261214    clang-20
um           randconfig-2000-20261215    clang-21
um           randconfig-2001-20261214    clang-20
um           randconfig-2001-20261215    clang-21
um           randconfig-2002-20261214    gcc-14
um           randconfig-2002-20261215    gcc-14
um           randconfig-2003-20261214    gcc-14
um           randconfig-2003-20261215    gcc-14
um           randconfig-2200-20261215    gcc-14     smatch
um          randconfig-r2100-20261215    gcc-8.5.0  cocci
um          randconfig-r2101-20261214    gcc-9.5.0  cocci
um          randconfig-r2102-20261214    gcc-14.4.0 cocci
um          randconfig-r2103-20261214    clang-24   cocci
um          randconfig-r2106-20261215    clang-17   cocci
um          randconfig-r2302-20261215    gcc-14.4.0 sparse
um          randconfig-r2303-20261215    gcc-14.4.0 sparse
um          randconfig-r2304-20261214    clang-20   sparse
um          randconfig-r2311-20261215    gcc-16.2.0 sparse
um                   x86_64_defconfig    gcc-14
um                   x86_64_defconfig    gcc-16.2.0
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261214    gcc-14
x86_64       randconfig-2000-20261215    gcc-14
x86_64       randconfig-2001-20261214    gcc-14
x86_64       randconfig-2001-20261215    gcc-14
x86_64       randconfig-2002-20261214    gcc-14
x86_64       randconfig-2002-20261215    gcc-14
x86_64       randconfig-2003-20261214    gcc-14
x86_64       randconfig-2003-20261215    gcc-14
x86_64       randconfig-2004-20261214    gcc-14
x86_64       randconfig-2004-20261215    gcc-14
x86_64       randconfig-2005-20261214    gcc-14
x86_64       randconfig-2005-20261215    gcc-14
x86_64       randconfig-2006-20261214    gcc-14
x86_64       randconfig-2006-20261215    gcc-14
x86_64       randconfig-2007-20261214    gcc-14
x86_64       randconfig-2007-20261215    gcc-14
x86_64       randconfig-2008-20261214    gcc-14
x86_64       randconfig-2008-20261215    gcc-14
x86_64       randconfig-2009-20261214    gcc-14
x86_64       randconfig-2009-20261215    gcc-14
x86_64       randconfig-2010-20261214    gcc-14
x86_64       randconfig-2010-20261215    gcc-14
x86_64       randconfig-2011-20261214    gcc-14
x86_64       randconfig-2011-20261215    gcc-14
x86_64       randconfig-2100-20261214    clang-23   cocci
x86_64       randconfig-2100-20261215    gcc-14     cocci
x86_64       randconfig-2101-20261214    clang-23   cocci
x86_64       randconfig-2101-20261215    gcc-14     cocci
x86_64       randconfig-2102-20261214    clang-23   cocci
x86_64       randconfig-2102-20261215    gcc-14     cocci
x86_64       randconfig-2103-20261214    clang-23   cocci
x86_64       randconfig-2103-20261215    gcc-14     cocci
x86_64       randconfig-2104-20261214    clang-23   cocci
x86_64       randconfig-2104-20261215    gcc-14     cocci
x86_64       randconfig-2105-20261214    clang-23   cocci
x86_64       randconfig-2105-20261215    gcc-14     cocci
x86_64       randconfig-2200-20261214    gcc-14     smatch
x86_64       randconfig-2200-20261215    clang-23   smatch
x86_64       randconfig-2300-20261214    clang-23   sparse
x86_64       randconfig-2300-20261215    clang-23   sparse
x86_64       randconfig-2301-20261214    clang-23   sparse
x86_64       randconfig-2301-20261215    clang-23   sparse
x86_64       randconfig-2302-20261214    clang-23   sparse
x86_64       randconfig-2302-20261215    clang-23   sparse
x86_64      randconfig-r2101-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2101-20261215    gcc-8.5.0  cocci
x86_64      randconfig-r2102-20261214    gcc-8.5.0  cocci
x86_64      randconfig-r2102-20261215    gcc-10.5.0 cocci
x86_64      randconfig-r2103-20261214    clang-24   cocci
x86_64      randconfig-r2105-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2105-20261215    gcc-14.4.0 cocci
x86_64      randconfig-r2106-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2109-20261214    clang-22   cocci
x86_64      randconfig-r2109-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2110-20261214    clang-23   cocci
x86_64      randconfig-r2110-20261215    gcc-14     cocci
x86_64      randconfig-r2301-20261215    gcc-14.4.0 sparse
x86_64      randconfig-r2302-20261214    gcc-8.5.0  sparse
x86_64      randconfig-r2303-20261214    clang-20   sparse
x86_64      randconfig-r2305-20261215    gcc-8.5.0  sparse
x86_64      randconfig-r2307-20261214    gcc-15.3.0 sparse
x86_64      randconfig-r2308-20261215    gcc-12.5.0 sparse
x86_64      randconfig-r2310-20261215    gcc-12.5.0 sparse
x86_64      randconfig-r2310-20261215    gcc-14.4.0 sparse
x86_64      randconfig-r2311-20261214    gcc-15.3.0 sparse
x86_64      randconfig-r2311-20261214    gcc-8.5.0  sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                   alldefconfig    clang-24
xtensa          cadence_csp_defconfig    clang-24
xtensa       randconfig-2000-20261214    gcc-14.4.0
xtensa       randconfig-2000-20261215    gcc-15.3.0
xtensa       randconfig-2001-20261214    gcc-14.4.0
xtensa       randconfig-2001-20261215    gcc-15.3.0
xtensa       randconfig-2002-20261214    gcc-14
xtensa       randconfig-2002-20261215    gcc-14
xtensa       randconfig-2003-20261214    gcc-14
xtensa       randconfig-2003-20261215    gcc-14
xtensa       randconfig-2200-20261215    gcc-11.5.0 smatch
xtensa      randconfig-r2100-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2100-20261215    gcc-11.5.0 cocci
xtensa      randconfig-r2102-20261214    gcc-9.5.0  cocci
xtensa      randconfig-r2103-20261214    gcc-8.5.0  cocci
xtensa      randconfig-r2105-20261215    gcc-8.5.0  cocci
xtensa      randconfig-r2107-20261214    clang-22   cocci
xtensa      randconfig-r2108-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2110-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2111-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2302-20261214    clang-20   sparse
xtensa      randconfig-r2302-20261215    gcc-14     sparse
xtensa      randconfig-r2304-20261214    gcc-10.5.0 sparse
xtensa      randconfig-r2305-20261214    clang-24   sparse
xtensa      randconfig-r2306-20261214    gcc-8.5.0  sparse
xtensa      randconfig-r2309-20261215    gcc-12.5.0 sparse
xtensa                 virt_defconfig    clang-24

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
