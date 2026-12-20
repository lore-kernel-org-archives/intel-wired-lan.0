Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC823606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 12:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=afEn0Rb8;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OnNhppLW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 837AE40A0F;
	Sun, 20 Dec 2026 12:42:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BJHp2ebW9HQH; Sun, 20 Dec 2026 12:42:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B213E408A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797770523;
	b=KOW3EmoiK0NUlKEknTpKJTmIGZX4lplL9VcT2dQ0zxrfSO52iL3Z6c1N7wm54AR2fRWD
	 2XUPSx7/I2PCXwmy2UTbq6qBd9zkF/+bGamrWpJozz81CxOSR7dLKv7OcMtQt2tKgp0Vw
	 mdI+iGqKWz6dyyct4FP78qX35ijNFhhxI1JBSLab4T5jYesDMMs7g8Y6IKH7PtgAo3SSj
	 qkFtdUkwsOJhkUzBAPXT4M1tIDAp4UyPBzj+mSnQDR3AoA0nDLpYWnhjVdMCnY+quhiDy
	 o/x75Yu+tmNNNSV59tO4G410nqZgfqzjfFHHG5gFC1PcIGwnAsda0afCMm5w0UPrAJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797770523;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=F56lNXlaobzCFLtZOF6o9HSyAXNRgk88XLt+JR9j6IA=;
	b=pwpfBUemcwXxSWt1fCv+6HpsssWOgXJ3Oil2KLXPxpbClqktqyF/tjhlYXfo6LYzAApp
	 WyCnay0f/sKu/66/cNAwevMixKj8dRQ+toTOkf7eqfZD2BkML125RBdRQFHeZma+ih3QC
	 BCMmCBdxcY1PvlSwC9xqVQUQ6wRBv6+s0QrFgEu+gLITN3kGH4uNFdH3Y+ZWX9SoRy4//
	 8bZZvIXkaPnQUhTQBPAoiRbqSHDMUP5Dto9I6SkPe2GDKnBbLZbKlhDThqjlZcDrF/hyt
	 0TRkNlv04TluJAwUsGzd9RaOITdm7e+xJkN4mP39g7G6W4+6w6sLklu9d+XNUEEObHg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797770523;
	bh=F56lNXlaobzCFLtZOF6o9HSyAXNRgk88XLt+JR9j6IA=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=afEn0Rb8Q7UiWCn6tMvQVUv8tY4uHyH4YLsNfWx+Sx3CXFAwTnKTBFn/AthPzSULM
	 zKlpVgKc2gjPjvFiUWYFxw8a5SbP2/5nwVUVLo2NV6knqCEiInKvzwrb+DZFBMqaeJ
	 6kq0d82ta4T1gFbEXtwiB0x9XA3OFz5xK9Q7iwOIuL3TM5Px9MYHJi4xIVj9LTQzBJ
	 Ac+SoCjUcICrvD1XVkYzDd0Z5bTO/KJa7sHiqUd0odi4tcRv87EzDsy2Qw/1UZWvIA
	 T33IsAH583VZuFccs7rkL1dgDPskFrLFwex455v5kA6A8x87ZjxzDSSpYXMc1RjEVR
	 orVrMdToO16GA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B213E408A5;
	Sun, 20 Dec 2026 12:42:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D98292A8
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 12:42:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BF3ED80E1A
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 12:42:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ee-OzXY4Y5O5 for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 12:42:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0C73E80E17
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.11;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=OnNhppLW
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0C73E80E17
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 12:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797770520; x=1829306520; h=date:from:to:subject:message-id;
 bh=F56lNXlaobzCFLtZOF6o9HSyAXNRgk88XLt+JR9j6IA=;
 b=OnNhppLWGHjilOxlFomZLkkbO+NuxbOu/0DYrgQ96LEiEiUxfaCvTHuY
 zOl+MLRArYJl4BcyCV+GT7zCXDEACu+hE5VUzomVPbrG9njPKMaZ5iYhk
 CINWm64CNyktfDPG/lr3mUu5gjI6Lcmzf60o11HeReuvCTWZN9CXhgD45
 8RNW34zOTTfyzupRiEs8p0Z6/Kaf3UH+7E0uPdpPhzXfDTteb9zo/QzWn
 MCYYrItP/MPQousJsTsrZNt9VKz18ad6xBif23WMCiohkIAeacWuW2vVz
 Myff4JT7t6Eq3GU+v1+9ud4Xa+qxS8QaSHVP0qTuIhb89RHDNODPFWAtt A==;
X-CSE-ConnectionGUID: zaKRUHcASiK3wgwNO7SM6g==
X-CSE-MsgGUID: /VdbR0wuQS2ZHPMzvQwI8w==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6761078"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6761078"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 04:41:57 -0800
X-CSE-ConnectionGUID: VDLlaLfCQgm0xB0wQvv5bg==
X-CSE-MsgGUID: 6R5KwdSbRFSGsWBQT3rbmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; d="scan'208";a="18982244"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
 by fmviesa006.fm.intel.com with ESMTP; 20 Dec 2026 04:41:09 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xfGDq-000000000Nj-0MRS;
 Sun, 20 Dec 2026 12:41:06 +0000
Date: Sun, 20 Dec 2026 20:40:40 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:main] BUILD SUCCESS
 e6e28890172d0a3fb71f2f349e24f463fa3de6bc
Message-ID: <20261220204040.S4bFdeVg-lkp@intel.com>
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git main
branch HEAD: e6e28890172d0a3fb71f2f349e24f463fa3de6bc  net: mscc: ocelot: hide IP multicast entries from FDB dump

elapsed time: 2271m

configs tested: 436
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261219    gcc-13.5.0
alpha        randconfig-2000-20261220    gcc-10.5.0
alpha        randconfig-2001-20261219    gcc-13.5.0
alpha        randconfig-2001-20261220    gcc-10.5.0
alpha        randconfig-2200-20261219    gcc-13.5.0 smatch
alpha        randconfig-2200-20261220    gcc-8.5.0  smatch
alpha       randconfig-r2103-20261219    clang-24   cocci
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                         defconfig    clang-22
arc          randconfig-2000-20261219    gcc-13.5.0
arc          randconfig-2000-20261220    gcc-10.5.0
arc          randconfig-2001-20261219    gcc-13.5.0
arc          randconfig-2001-20261220    gcc-10.5.0
arc          randconfig-2002-20261219    gcc-13.5.0
arc          randconfig-2002-20261220    gcc-10.5.0
arc          randconfig-2003-20261219    gcc-13.5.0
arc          randconfig-2003-20261220    gcc-10.5.0
arc          randconfig-2004-20261219    gcc-13.5.0
arc          randconfig-2004-20261220    gcc-10.5.0
arc          randconfig-2005-20261219    gcc-13.5.0
arc          randconfig-2005-20261220    gcc-10.5.0
arc          randconfig-2006-20261219    gcc-8.5.0
arc          randconfig-2006-20261220    gcc-10.5.0
arc          randconfig-2007-20261219    gcc-8.5.0
arc          randconfig-2007-20261220    gcc-10.5.0
arc          randconfig-2200-20261219    gcc-13.5.0 smatch
arc          randconfig-2200-20261220    gcc-8.5.0  smatch
arc         randconfig-r2303-20261219    gcc-8.5.0  sparse
arc         randconfig-r2309-20261219    gcc-8.5.0  sparse
arc                vdk_hs38_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-22
arm                  exynos_defconfig    gcc-16.2.0
arm                multi_v7_defconfig    gcc-16.2.0
arm          randconfig-2000-20261219    gcc-16.2.0
arm          randconfig-2000-20261220    gcc-11.5.0
arm          randconfig-2001-20261219    gcc-16.2.0
arm          randconfig-2001-20261220    gcc-11.5.0
arm          randconfig-2002-20261219    gcc-16.2.0
arm          randconfig-2002-20261220    gcc-11.5.0
arm          randconfig-2003-20261219    gcc-8.5.0
arm          randconfig-2003-20261220    gcc-10.5.0
arm          randconfig-2004-20261219    gcc-8.5.0
arm          randconfig-2004-20261220    gcc-10.5.0
arm          randconfig-2005-20261219    gcc-8.5.0
arm          randconfig-2005-20261220    gcc-10.5.0
arm          randconfig-2006-20261219    gcc-8.5.0
arm          randconfig-2006-20261220    gcc-10.5.0
arm          randconfig-2200-20261219    gcc-15.3.0 smatch
arm          randconfig-2200-20261220    gcc-16.2.0 smatch
arm                 s5pv210_defconfig    gcc-16.2.0
arm                vexpress_defconfig    gcc-16.2.0
arm64                    allmodconfig    clang-24
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261219    gcc-16.2.0
arm64        randconfig-2000-20261220    gcc-11.5.0
arm64        randconfig-2001-20261219    gcc-16.2.0
arm64        randconfig-2001-20261220    gcc-11.5.0
arm64        randconfig-2002-20261219    gcc-16.2.0
arm64        randconfig-2002-20261220    gcc-11.5.0
arm64        randconfig-2003-20261219    gcc-9.5.0
arm64        randconfig-2003-20261220    gcc-10.5.0
arm64        randconfig-2004-20261219    gcc-9.5.0
arm64        randconfig-2004-20261220    gcc-10.5.0
arm64        randconfig-2005-20261219    gcc-9.5.0
arm64        randconfig-2005-20261220    gcc-10.5.0
arm64        randconfig-2006-20261219    gcc-9.5.0
arm64        randconfig-2006-20261220    gcc-10.5.0
arm64        randconfig-2200-20261219    clang-17   smatch
arm64        randconfig-2200-20261220    gcc-9.5.0  smatch
arm64       randconfig-r2301-20261219    gcc-8.5.0  sparse
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261219    gcc-15.3.0
csky         randconfig-2000-20261220    gcc-16.2.0
csky         randconfig-2001-20261219    gcc-15.3.0
csky         randconfig-2001-20261220    gcc-16.2.0
csky         randconfig-2002-20261219    gcc-9.5.0
csky         randconfig-2002-20261220    gcc-10.5.0
csky         randconfig-2003-20261219    gcc-9.5.0
csky         randconfig-2003-20261220    gcc-10.5.0
csky         randconfig-2200-20261219    gcc-13.5.0 smatch
csky         randconfig-2200-20261220    gcc-10.5.0 smatch
csky        randconfig-r2105-20261219    clang-24   cocci
csky        randconfig-r2109-20261220    gcc-11.5.0 cocci
csky        randconfig-r2110-20261220    gcc-11.5.0 cocci
csky        randconfig-r2305-20261219    gcc-8.5.0  sparse
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261219    gcc-15.3.0
hexagon      randconfig-2000-20261220    gcc-16.2.0
hexagon      randconfig-2001-20261219    gcc-15.3.0
hexagon      randconfig-2001-20261220    gcc-16.2.0
hexagon      randconfig-2002-20261219    gcc-8.5.0
hexagon      randconfig-2002-20261220    gcc-8.5.0
hexagon      randconfig-2003-20261219    gcc-8.5.0
hexagon      randconfig-2003-20261220    gcc-8.5.0
hexagon      randconfig-2200-20261219    clang-23   smatch
hexagon      randconfig-2200-20261220    clang-24   smatch
hexagon     randconfig-r2300-20261219    gcc-8.5.0  sparse
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-22
i386         randconfig-2000-20261219    gcc-14
i386         randconfig-2000-20261220    gcc-14
i386         randconfig-2001-20261219    gcc-14
i386         randconfig-2001-20261220    gcc-14
i386         randconfig-2002-20261219    gcc-14
i386         randconfig-2002-20261220    gcc-14
i386         randconfig-2003-20261219    gcc-14
i386         randconfig-2003-20261220    gcc-14
i386         randconfig-2004-20261219    gcc-14
i386         randconfig-2004-20261220    gcc-14
i386         randconfig-2005-20261219    gcc-14
i386         randconfig-2005-20261220    gcc-14
i386         randconfig-2006-20261219    clang-23
i386         randconfig-2006-20261220    clang-23
i386         randconfig-2007-20261219    clang-23
i386         randconfig-2007-20261220    clang-23
i386         randconfig-2008-20261219    clang-23
i386         randconfig-2008-20261220    clang-23
i386         randconfig-2009-20261219    clang-23
i386         randconfig-2009-20261220    clang-23
i386         randconfig-2010-20261219    clang-23
i386         randconfig-2010-20261220    clang-23
i386         randconfig-2011-20261219    clang-23
i386         randconfig-2011-20261220    clang-23
i386         randconfig-2012-20261219    clang-23
i386         randconfig-2012-20261220    clang-23
i386         randconfig-2100-20261219    gcc-14     cocci
i386         randconfig-2100-20261220    gcc-14     cocci
i386         randconfig-2101-20261219    gcc-14     cocci
i386         randconfig-2101-20261220    gcc-14     cocci
i386         randconfig-2102-20261219    gcc-14     cocci
i386         randconfig-2102-20261220    gcc-14     cocci
i386         randconfig-2103-20261219    gcc-14     cocci
i386         randconfig-2103-20261220    gcc-14     cocci
i386         randconfig-2104-20261219    gcc-14     cocci
i386         randconfig-2104-20261220    gcc-14     cocci
i386         randconfig-2105-20261219    gcc-14     cocci
i386         randconfig-2105-20261220    gcc-14     cocci
i386         randconfig-2200-20261219    clang-23   smatch
i386         randconfig-2200-20261220    gcc-14     smatch
i386         randconfig-2300-20261219    gcc-14     sparse
i386         randconfig-2300-20261220    gcc-14     sparse
i386         randconfig-2301-20261219    gcc-14     sparse
i386         randconfig-2301-20261220    gcc-14     sparse
i386         randconfig-2302-20261219    gcc-14     sparse
i386         randconfig-2302-20261220    gcc-14     sparse
i386        randconfig-r2110-20261219    gcc-14.4.0 cocci
i386        randconfig-r2306-20261219    gcc-8.5.0  sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261219    gcc-15.3.0
loongarch    randconfig-2000-20261220    gcc-8.5.0
loongarch    randconfig-2001-20261219    gcc-15.3.0
loongarch    randconfig-2001-20261220    gcc-8.5.0
loongarch    randconfig-2002-20261219    gcc-8.5.0
loongarch    randconfig-2002-20261220    gcc-8.5.0
loongarch    randconfig-2003-20261219    gcc-8.5.0
loongarch    randconfig-2003-20261220    gcc-8.5.0
loongarch    randconfig-2200-20261219    clang-21   smatch
loongarch   randconfig-r2311-20261219    gcc-8.5.0  sparse
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261219    gcc-13.5.0
m68k         randconfig-2000-20261220    gcc-10.5.0
m68k         randconfig-2001-20261219    gcc-13.5.0
m68k         randconfig-2001-20261220    gcc-10.5.0
m68k         randconfig-2200-20261219    gcc-16.2.0 smatch
m68k         randconfig-2200-20261220    gcc-15.3.0 smatch
m68k        randconfig-r2102-20261220    gcc-10.5.0 cocci
m68k        randconfig-r2104-20261220    gcc-10.5.0 cocci
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261219    gcc-13.5.0
microblaze   randconfig-2000-20261220    gcc-10.5.0
microblaze   randconfig-2001-20261219    gcc-13.5.0
microblaze   randconfig-2001-20261220    gcc-10.5.0
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze  randconfig-r2105-20261220    gcc-10.5.0 cocci
microblaze  randconfig-r2106-20261219    gcc-14.4.0 cocci
microblaze  randconfig-r2109-20261219    gcc-14.4.0 cocci
microblaze  randconfig-r2308-20261219    gcc-8.5.0  sparse
mips                      allnoconfig    gcc-16.2.0
mips                   ip22_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261219    gcc-11.5.0
mips         randconfig-2000-20261220    gcc-12.5.0
mips         randconfig-2001-20261219    gcc-11.5.0
mips         randconfig-2001-20261220    gcc-12.5.0
mips         randconfig-2002-20261219    gcc-11.5.0
mips         randconfig-2002-20261220    gcc-12.5.0
mips         randconfig-2200-20261219    gcc-8.5.0  smatch
mips         randconfig-2200-20261220    clang-24   smatch
mips        randconfig-r2102-20261219    clang-24   cocci
mips        randconfig-r2111-20261219    gcc-14.4.0 cocci
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261219    gcc-15.3.0
nios2        randconfig-2000-20261220    gcc-8.5.0
nios2        randconfig-2001-20261219    gcc-15.3.0
nios2        randconfig-2001-20261220    gcc-8.5.0
nios2        randconfig-2002-20261219    gcc-8.5.0
nios2        randconfig-2002-20261220    gcc-8.5.0
nios2        randconfig-2003-20261219    gcc-8.5.0
nios2        randconfig-2003-20261220    gcc-8.5.0
nios2        randconfig-2200-20261219    gcc-8.5.0  smatch
nios2        randconfig-2200-20261220    gcc-11.5.0 smatch
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261219    gcc-11.5.0
openrisc     randconfig-2000-20261220    gcc-12.5.0
openrisc     randconfig-2001-20261219    gcc-11.5.0
openrisc     randconfig-2001-20261220    gcc-12.5.0
openrisc     randconfig-2002-20261219    gcc-11.5.0
openrisc     randconfig-2002-20261220    gcc-12.5.0
openrisc     randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261220    gcc-10.5.0 smatch
parisc                    allnoconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261219    gcc-15.3.0
parisc       randconfig-2000-20261220    gcc-8.5.0
parisc       randconfig-2001-20261219    gcc-15.3.0
parisc       randconfig-2001-20261220    gcc-8.5.0
parisc       randconfig-2002-20261219    clang-23
parisc       randconfig-2002-20261220    gcc-15.3.0
parisc       randconfig-2003-20261219    clang-23
parisc       randconfig-2003-20261220    gcc-15.3.0
parisc       randconfig-2200-20261219    gcc-15.3.0 smatch
parisc       randconfig-2200-20261220    gcc-16.2.0 smatch
parisc      randconfig-r2111-20261220    gcc-11.5.0 cocci
parisc64                    defconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc              ep88xc_defconfig    gcc-16.2.0
powerpc          mpc885_ads_defconfig    gcc-16.2.0
powerpc             rainier_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261219    clang-24
powerpc      randconfig-2001-20261219    clang-24
powerpc      randconfig-2002-20261219    clang-24
powerpc      randconfig-2003-20261219    clang-23
powerpc      randconfig-2003-20261220    gcc-15.3.0
powerpc      randconfig-2004-20261219    clang-23
powerpc      randconfig-2004-20261220    gcc-15.3.0
powerpc      randconfig-2200-20261219    clang-23   smatch
powerpc      randconfig-2200-20261220    gcc-11.5.0 smatch
powerpc     randconfig-r2307-20261219    gcc-8.5.0  sparse
powerpc64    randconfig-2000-20261219    clang-24
powerpc64    randconfig-2001-20261219    clang-24
powerpc64    randconfig-2002-20261219    clang-24
powerpc64    randconfig-2003-20261219    clang-23
powerpc64    randconfig-2003-20261220    gcc-15.3.0
powerpc64    randconfig-2004-20261219    clang-23
powerpc64    randconfig-2004-20261220    gcc-15.3.0
powerpc64    randconfig-2200-20261219    clang-21   smatch
powerpc64    randconfig-2200-20261220    gcc-10.5.0 smatch
powerpc64   randconfig-r2100-20261219    clang-24   cocci
powerpc64   randconfig-r2304-20261219    gcc-8.5.0  sparse
riscv                    allmodconfig    clang-24
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261219    gcc-16.2.0
riscv        randconfig-2000-20261220    gcc-8.5.0
riscv        randconfig-2001-20261219    gcc-16.2.0
riscv        randconfig-2001-20261220    gcc-8.5.0
riscv        randconfig-2002-20261219    gcc-16.2.0
riscv        randconfig-2002-20261220    gcc-8.5.0
riscv        randconfig-2003-20261219    gcc-16.2.0
riscv        randconfig-2003-20261220    gcc-8.5.0
riscv        randconfig-2004-20261219    gcc-16.2.0
riscv        randconfig-2004-20261220    gcc-8.5.0
riscv        randconfig-2005-20261219    gcc-16.2.0
riscv        randconfig-2005-20261220    gcc-8.5.0
riscv        randconfig-2006-20261219    gcc-16.2.0
riscv        randconfig-2006-20261220    gcc-10.5.0
riscv        randconfig-2007-20261219    gcc-16.2.0
riscv        randconfig-2007-20261220    gcc-10.5.0
riscv        randconfig-2200-20261219    gcc-12.5.0 smatch
riscv        randconfig-2200-20261220    clang-22   smatch
riscv       randconfig-r2100-20261220    gcc-10.5.0 cocci
riscv       randconfig-r2101-20261220    gcc-10.5.0 cocci
riscv       randconfig-r2107-20261219    gcc-14.4.0 cocci
s390                      allnoconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261219    gcc-12.5.0
s390         randconfig-2001-20261219    gcc-12.5.0
s390         randconfig-2002-20261219    gcc-12.5.0
s390         randconfig-2003-20261219    gcc-12.5.0
s390         randconfig-2004-20261219    gcc-12.5.0
s390         randconfig-2005-20261219    gcc-12.5.0
s390         randconfig-2006-20261219    gcc-16.2.0
s390         randconfig-2006-20261220    gcc-10.5.0
s390         randconfig-2007-20261219    gcc-16.2.0
s390         randconfig-2007-20261220    gcc-10.5.0
s390         randconfig-2200-20261219    clang-17   smatch
s390         randconfig-2200-20261220    gcc-8.5.0  smatch
s390        randconfig-r2107-20261220    gcc-11.5.0 cocci
s390        randconfig-r2108-20261219    gcc-14.4.0 cocci
s390               zfcpdump_defconfig    gcc-16.2.0
sh                        allnoconfig    gcc-16.2.0
sh                          defconfig    clang-24
sh           randconfig-2000-20261219    gcc-16.2.0
sh           randconfig-2000-20261220    gcc-10.5.0
sh           randconfig-2001-20261219    gcc-16.2.0
sh           randconfig-2001-20261220    gcc-10.5.0
sh           randconfig-2002-20261219    gcc-16.2.0
sh           randconfig-2002-20261220    gcc-10.5.0
sh           randconfig-2003-20261219    gcc-16.2.0
sh           randconfig-2003-20261220    gcc-10.5.0
sh           randconfig-2004-20261219    gcc-16.2.0
sh           randconfig-2004-20261220    gcc-10.5.0
sh           randconfig-2005-20261219    gcc-16.2.0
sh           randconfig-2005-20261220    gcc-10.5.0
sh           randconfig-2006-20261219    gcc-16.2.0
sh           randconfig-2006-20261220    gcc-10.5.0
sh           randconfig-2007-20261219    gcc-16.2.0
sh           randconfig-2007-20261220    gcc-10.5.0
sh           randconfig-2200-20261219    gcc-13.5.0 smatch
sh           randconfig-2200-20261220    gcc-14.4.0 smatch
sh          randconfig-r2101-20261219    clang-24   cocci
sh          randconfig-r2103-20261220    gcc-10.5.0 cocci
sh                  sdk7786_defconfig    gcc-16.2.0
sparc                    alldefconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261219    gcc-14
sparc        randconfig-2000-20261220    clang-23
sparc        randconfig-2001-20261219    gcc-14
sparc        randconfig-2001-20261220    clang-23
sparc        randconfig-2002-20261219    gcc-15.3.0
sparc        randconfig-2003-20261219    gcc-15.3.0
sparc        randconfig-2200-20261219    gcc-16.2.0 smatch
sparc        randconfig-2200-20261220    gcc-14.4.0 smatch
sparc       randconfig-r2310-20261219    gcc-8.5.0  sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261219    gcc-14
sparc64      randconfig-2000-20261220    clang-23
sparc64      randconfig-2001-20261219    gcc-14
sparc64      randconfig-2001-20261220    clang-23
sparc64      randconfig-2002-20261219    gcc-15.3.0
sparc64      randconfig-2003-20261219    gcc-15.3.0
sparc64      randconfig-2200-20261219    clang-24   smatch
sparc64      randconfig-2200-20261220    gcc-8.5.0  smatch
sparc64     randconfig-r2106-20261220    gcc-11.5.0 cocci
sparc64     randconfig-r2302-20261219    gcc-8.5.0  sparse
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261219    gcc-14
um           randconfig-2000-20261220    clang-23
um           randconfig-2001-20261219    gcc-14
um           randconfig-2001-20261220    clang-23
um           randconfig-2002-20261219    gcc-15.3.0
um           randconfig-2003-20261219    gcc-15.3.0
um           randconfig-2200-20261219    gcc-14     smatch
um           randconfig-2200-20261220    clang-24   smatch
um          randconfig-r2104-20261219    clang-24   cocci
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    gcc-16.2.0
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261219    gcc-14
x86_64       randconfig-2000-20261220    gcc-14
x86_64       randconfig-2001-20261219    gcc-14
x86_64       randconfig-2001-20261220    gcc-14
x86_64       randconfig-2002-20261219    gcc-14
x86_64       randconfig-2002-20261220    gcc-14
x86_64       randconfig-2003-20261219    gcc-14
x86_64       randconfig-2003-20261220    gcc-14
x86_64       randconfig-2004-20261219    gcc-14
x86_64       randconfig-2004-20261220    gcc-14
x86_64       randconfig-2005-20261219    gcc-14
x86_64       randconfig-2005-20261220    gcc-14
x86_64       randconfig-2006-20261219    gcc-14
x86_64       randconfig-2006-20261220    clang-23
x86_64       randconfig-2007-20261219    gcc-14
x86_64       randconfig-2007-20261220    clang-23
x86_64       randconfig-2008-20261219    gcc-14
x86_64       randconfig-2008-20261220    clang-23
x86_64       randconfig-2009-20261219    gcc-14
x86_64       randconfig-2009-20261220    clang-23
x86_64       randconfig-2010-20261219    gcc-14
x86_64       randconfig-2010-20261220    clang-23
x86_64       randconfig-2011-20261219    gcc-14
x86_64       randconfig-2011-20261220    clang-23
x86_64       randconfig-2100-20261219    gcc-14     cocci
x86_64       randconfig-2100-20261220    clang-23   cocci
x86_64       randconfig-2101-20261219    gcc-14     cocci
x86_64       randconfig-2101-20261220    clang-23   cocci
x86_64       randconfig-2102-20261219    gcc-14     cocci
x86_64       randconfig-2102-20261220    clang-23   cocci
x86_64       randconfig-2103-20261219    gcc-14     cocci
x86_64       randconfig-2103-20261220    clang-23   cocci
x86_64       randconfig-2104-20261219    gcc-14     cocci
x86_64       randconfig-2104-20261220    clang-23   cocci
x86_64       randconfig-2105-20261219    gcc-14     cocci
x86_64       randconfig-2105-20261220    clang-23   cocci
x86_64       randconfig-2200-20261219    clang-23   smatch
x86_64       randconfig-2200-20261220    gcc-14     smatch
x86_64       randconfig-2300-20261219    gcc-14     sparse
x86_64       randconfig-2300-20261220    gcc-14     sparse
x86_64       randconfig-2301-20261219    gcc-14     sparse
x86_64       randconfig-2301-20261220    gcc-14     sparse
x86_64       randconfig-2302-20261219    gcc-14     sparse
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
xtensa          nommu_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261219    gcc-15.3.0
xtensa       randconfig-2000-20261220    gcc-16.2.0
xtensa       randconfig-2001-20261219    gcc-15.3.0
xtensa       randconfig-2001-20261220    gcc-16.2.0
xtensa       randconfig-2002-20261219    gcc-15.3.0
xtensa       randconfig-2003-20261219    gcc-15.3.0
xtensa       randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261220    gcc-16.2.0 smatch
xtensa      randconfig-r2108-20261220    gcc-11.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
