Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E35606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 06:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FzP/Y/8S;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VkwJYlxk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8321A60901;
	Wed,  9 Dec 2026 06:51:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A_qP7du4spbV; Wed,  9 Dec 2026 06:51:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 00B96608AB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796799070;
	b=lKrf/hL2bgzfBMz49jNj4GKJ/xtB7TlZC+RwZAWBH/BspX/RXzIcdOH9+X4TGqD+jz3E
	 2YnxU1QsXyxW0bfTRzPolb92aRWml/rf2Vm3jYX5OHRmE+HS9DPavpRzsdoOyX0/W7w6N
	 Kqh5RTQTJ2Ci227zRijDQfzUr1CZLMxeNBke2TO/iwUa7ulI4RkTGCBexZFlxme8ve0bO
	 nb+3phZhvlmvB7jExCo2sYABHOUGMR9LIQInexKbSf7g6QEaBm1D5ZMBGu8wc+l1FGCCN
	 cHdPlh9br5xgU6OI7W8+0PWx/VyygAr1KPtEKwpXaYDB6zhkAvS3XH/EjwI1ZOIsmtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796799070;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=EVX/4ShbDJJgvhnYrRzmdTXQvNw0HDOLteGulpct6sw=;
	b=Iheh3uvC8aK6/fmno62TusnH9ETE0sRfN29+aQB5N6CRxP/InY6RuVKDCiNs18ucbrkH
	 Ygz60lKWfI0CtUBjxe//iVzOmLlrKz3K4blXrE3p3iY82dYYIhHKdWjNR3xCX5CUV3/mG
	 2HLlcV2P0qQQ7dX7E018jGx9J1Xdd0RV8Gk0O8A44j8P3PrW2S4b8fTF7e/4HBQVUOZC5
	 bLUq1/s26JPtSQ1zdoLdLfeSjL2VDLCGwtimaSlfAbW4ZGFcDjCd6QJnZ53iFMHncO7w1
	 wGuPkrzSmqpcHbRQsbFzVbaqi1iuhVhcHAYdWdMl9mDXDtXJnHZ8qQIgtXk12G5mcAg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796799070;
	bh=EVX/4ShbDJJgvhnYrRzmdTXQvNw0HDOLteGulpct6sw=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=FzP/Y/8S8K7WKQSoIL/YVgVqidSog/qwChMMTEBK0UzqcJXpCnTYda8x2pdMcs97i
	 mxGGZVTqmyawV0khbWBATtNTxaarNdDfQPnELA+bb58vlss0ZhpAeR05TQq/Bxjjjk
	 41eezuhEmt6U2OTwg6WwSqNmGWRF0rUMgFD2btT6wef0vL8d6EKdHWPSTiYjRn2zEf
	 CukjmQHvYE4jNN+TNf6gbM8PGdd6glSMswbxTEDPsTgCKTLQNi1ibmwVax6L1cnCSy
	 A8S6yc0u0rrawmK5EdnucHgHALNeLJMZArCr6rwzvOzuezKhb/k9iwuSJTMo/bOXRb
	 dfJUNPx7xgtPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 00B96608AB;
	Wed,  9 Dec 2026 06:51:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C4E11BF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:51:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2584980CA3
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:51:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 16kw6SV1II8n for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 06:51:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 67AC580854
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=VkwJYlxk
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 67AC580854
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796799068; x=1828335068; h=date:from:to:subject:message-id;
 bh=EVX/4ShbDJJgvhnYrRzmdTXQvNw0HDOLteGulpct6sw=;
 b=VkwJYlxkgP41mDxSZRILwKMERw+2sC/lodgBT1LHr0uHwL+YFsD+zVlz
 8gtIC12W82vkyyQfvF02LYl5XlRN/iNxEwNbZ9AhHFZ8h0NM0vP8z03AK
 qUOvRgMC92KRTypAh/Ddc4y3fyTjmJKJcJ/9nHHaKYk004Vt9r6koJF0A
 uly/4ZEpyDo2OMl8Z2KfSnOp+KrpaCJtho6esqBmmiOb0UjsGmOriEwQZ
 eCPLF9K8oSfX67YETzDcfBbMaiwpM5o53Ku9I1aEc8mwpUgP4LxcMciMK
 kZjl6L5TMtcLDAS/fGMqh3Gb3YPEiJBBzPQV35mM/sHJ47k30s9M4+j/n A==;
X-CSE-ConnectionGUID: 2B+i6UhMSm+3C1kBkF1W6g==
X-CSE-MsgGUID: fdZXX3W8QI28SoBRPFDD0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5781167"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5781167"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 22:51:06 -0800
X-CSE-ConnectionGUID: l1RLX/6vSnq4TrFwblit5w==
X-CSE-MsgGUID: mWcPEZaQRgmHmwjMCK5nCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15328659"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by fmviesa009.fm.intel.com with ESMTP; 08 Dec 2026 22:51:04 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xbBW1-0000000027V-32xd;
 Wed, 09 Dec 2026 06:51:01 +0000
Date: Wed, 09 Dec 2026 14:50:15 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:dev-queue] BUILD SUCCESS
 7f35ed0baf9e0723858340d4fb74dc92e0ef0cae
Message-ID: <20261209145015.vJykIq5d-lkp@intel.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git dev-queue
branch HEAD: 7f35ed0baf9e0723858340d4fb74dc92e0ef0cae  ixgbe: implement Total Port Shutdown for E610

elapsed time: 899m

configs tested: 413
configs skipped: 11

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261208    gcc-8.5.0
alpha        randconfig-2001-20261208    gcc-8.5.0
alpha        randconfig-2200-20261208    gcc-9.5.0  smatch
alpha       randconfig-r2102-20261208    clang-24   cocci
alpha       randconfig-r2103-20261208    gcc-12.5.0 cocci
alpha       randconfig-r2108-20261208    gcc-16.2.0 cocci
alpha       randconfig-r2110-20261208    gcc-16.2.0 cocci
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                         defconfig    gcc-16.2.0
arc             haps_hs_smp_defconfig    gcc-16.2.0
arc          randconfig-2000-20261208    gcc-8.5.0
arc          randconfig-2001-20261208    gcc-8.5.0
arc          randconfig-2002-20261208    gcc-8.5.0
arc          randconfig-2003-20261208    gcc-8.5.0
arc          randconfig-2004-20261208    gcc-8.5.0
arc          randconfig-2005-20261208    gcc-8.5.0
arc          randconfig-2006-20261208    gcc-15.3.0
arc          randconfig-2007-20261208    gcc-15.3.0
arc          randconfig-2200-20261208    gcc-9.5.0  smatch
arc         randconfig-r2101-20261208    gcc-16.2.0 cocci
arc         randconfig-r2109-20261208    gcc-12.5.0 cocci
arc         randconfig-r2111-20261208    gcc-8.5.0  cocci
arc         randconfig-r2302-20261208    gcc-8.5.0  sparse
arc         randconfig-r2303-20261208    gcc-12.5.0 sparse
arc         randconfig-r2305-20261208    gcc-8.5.0  sparse
arc                   tb10x_defconfig    clang-19
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    gcc-16.2.0
arm                    mmp2_defconfig    clang-19
arm                  moxart_defconfig    clang-19
arm               multi_v4t_defconfig    clang-19
arm                 mv78xx0_defconfig    gcc-16.2.0
arm                mvebu_v7_defconfig    gcc-16.2.0
arm                 orion5x_defconfig    clang-21
arm                  pxa910_defconfig    clang-24
arm                     pxa_defconfig    clang-24
arm          randconfig-2000-20261208    gcc-15.3.0
arm          randconfig-2001-20261208    gcc-15.3.0
arm          randconfig-2002-20261208    gcc-15.3.0
arm          randconfig-2003-20261208    gcc-15.3.0
arm          randconfig-2004-20261208    gcc-15.3.0
arm          randconfig-2005-20261208    gcc-15.3.0
arm          randconfig-2006-20261208    gcc-15.3.0
arm          randconfig-2200-20261208    gcc-8.5.0  smatch
arm         randconfig-r2102-20261208    gcc-12.5.0 cocci
arm         randconfig-r2104-20261208    gcc-16.2.0 cocci
arm         randconfig-r2105-20261208    gcc-16.2.0 cocci
arm         randconfig-r2107-20261208    clang-18   cocci
arm         randconfig-r2111-20261208    gcc-11.5.0 cocci
arm         randconfig-r2111-20261208    gcc-12.5.0 cocci
arm         randconfig-r2111-20261208    gcc-8.5.0  cocci
arm         randconfig-r2303-20261208    gcc-8.5.0  sparse
arm         randconfig-r2308-20261208    clang-24   sparse
arm64                    allmodconfig    clang-24
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261208    gcc-15.3.0
arm64        randconfig-2001-20261208    gcc-15.3.0
arm64        randconfig-2002-20261208    gcc-15.3.0
arm64        randconfig-2003-20261208    gcc-10.5.0
arm64        randconfig-2004-20261208    gcc-10.5.0
arm64        randconfig-2005-20261208    gcc-10.5.0
arm64        randconfig-2006-20261208    gcc-10.5.0
arm64        randconfig-2200-20261208    gcc-10.5.0 smatch
arm64       randconfig-r2109-20261208    gcc-8.5.0  cocci
arm64       randconfig-r2300-20261208    gcc-8.5.0  sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261208    clang-24
csky         randconfig-2001-20261208    clang-24
csky         randconfig-2002-20261208    gcc-10.5.0
csky         randconfig-2003-20261208    gcc-10.5.0
csky         randconfig-2200-20261208    gcc-13.5.0 smatch
csky        randconfig-r2100-20261208    gcc-16.2.0 cocci
csky        randconfig-r2103-20261208    gcc-14     cocci
csky        randconfig-r2105-20261208    gcc-12.5.0 cocci
csky        randconfig-r2107-20261208    gcc-8.5.0  cocci
csky        randconfig-r2108-20261208    gcc-12.5.0 cocci
csky        randconfig-r2302-20261208    gcc-8.5.0  sparse
csky        randconfig-r2303-20261208    gcc-8.5.0  sparse
csky        randconfig-r2308-20261208    gcc-16.2.0 sparse
csky        randconfig-r2311-20261208    gcc-13.5.0 sparse
hexagon                  allmodconfig    gcc-16.2.0
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261208    clang-24
hexagon      randconfig-2001-20261208    clang-24
hexagon      randconfig-2002-20261208    gcc-9.5.0
hexagon      randconfig-2003-20261208    gcc-9.5.0
hexagon      randconfig-2200-20261208    clang-24   smatch
hexagon     randconfig-r2101-20261208    clang-24   cocci
hexagon     randconfig-r2103-20261208    clang-24   cocci
hexagon     randconfig-r2103-20261208    gcc-12.5.0 cocci
hexagon     randconfig-r2106-20261208    gcc-11.5.0 cocci
hexagon     randconfig-r2300-20261208    gcc-8.5.0  sparse
i386                     allmodconfig    clang-22
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    clang-22
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261208    gcc-14
i386         randconfig-2001-20261208    gcc-14
i386         randconfig-2002-20261208    gcc-14
i386         randconfig-2003-20261208    gcc-14
i386         randconfig-2004-20261208    gcc-14
i386         randconfig-2005-20261208    gcc-14
i386         randconfig-2006-20261208    gcc-14
i386         randconfig-2007-20261208    gcc-14
i386         randconfig-2008-20261208    gcc-14
i386         randconfig-2009-20261208    gcc-14
i386         randconfig-2010-20261208    gcc-14
i386         randconfig-2011-20261208    gcc-14
i386         randconfig-2012-20261208    gcc-14
i386         randconfig-2100-20261208    clang-22   cocci
i386         randconfig-2101-20261208    clang-22   cocci
i386         randconfig-2102-20261208    clang-22   cocci
i386         randconfig-2103-20261208    clang-22   cocci
i386         randconfig-2104-20261208    clang-22   cocci
i386         randconfig-2105-20261208    clang-22   cocci
i386         randconfig-2200-20261208    clang-22   smatch
i386         randconfig-2300-20261208    clang-22   sparse
i386         randconfig-2301-20261208    clang-22   sparse
i386         randconfig-2302-20261208    clang-22   sparse
i386        randconfig-r2101-20261208    gcc-12.5.0 cocci
i386        randconfig-r2305-20261208    gcc-8.5.0  sparse
i386        randconfig-r2311-20261208    clang-24   sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261208    gcc-16.2.0
loongarch    randconfig-2001-20261208    gcc-16.2.0
loongarch    randconfig-2002-20261208    gcc-9.5.0
loongarch    randconfig-2003-20261208    gcc-9.5.0
loongarch    randconfig-2200-20261208    clang-21   smatch
loongarch   randconfig-r2107-20261208    gcc-16.2.0 cocci
loongarch   randconfig-r2108-20261208    gcc-11.5.0 cocci
loongarch   randconfig-r2109-20261208    clang-18   cocci
loongarch   randconfig-r2307-20261208    clang-24   sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                  amiga_defconfig    gcc-16.2.0
m68k                 apollo_defconfig    clang-19
m68k                 apollo_defconfig    clang-24
m68k                        defconfig    clang-24
m68k                m5272c3_defconfig    clang-19
m68k         randconfig-2000-20261208    gcc-8.5.0
m68k         randconfig-2001-20261208    gcc-8.5.0
m68k         randconfig-2200-20261208    gcc-8.5.0  smatch
m68k        randconfig-r2100-20261208    clang-24   cocci
m68k        randconfig-r2100-20261208    gcc-12.5.0 cocci
m68k        randconfig-r2105-20261208    clang-24   cocci
m68k        randconfig-r2106-20261208    gcc-8.5.0  cocci
m68k        randconfig-r2107-20261208    gcc-8.5.0  cocci
m68k        randconfig-r2108-20261208    clang-18   cocci
m68k        randconfig-r2301-20261208    gcc-8.5.0  sparse
m68k        randconfig-r2304-20261208    gcc-12.5.0 sparse
m68k        randconfig-r2308-20261208    gcc-13.5.0 sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261208    gcc-8.5.0
microblaze   randconfig-2001-20261208    gcc-8.5.0
microblaze   randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze  randconfig-r2305-20261208    gcc-14     sparse
microblaze  randconfig-r2307-20261208    clang-24   sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                  eyeq6_defconfig    clang-21
mips             loongson2k_defconfig    clang-19
mips                maltaup_defconfig    clang-21
mips         randconfig-2000-20261208    gcc-15.3.0
mips         randconfig-2001-20261208    gcc-15.3.0
mips         randconfig-2002-20261208    gcc-15.3.0
mips         randconfig-2200-20261208    clang-17   smatch
mips        randconfig-r2101-20261208    gcc-12.5.0 cocci
mips        randconfig-r2102-20261208    gcc-16.2.0 cocci
mips        randconfig-r2300-20261208    gcc-12.5.0 sparse
mips                  rm200_defconfig    gcc-16.2.0
nios2                    allmodconfig    clang-20
nios2                     allnoconfig    clang-24
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261208    gcc-16.2.0
nios2        randconfig-2001-20261208    gcc-16.2.0
nios2        randconfig-2002-20261208    gcc-9.5.0
nios2        randconfig-2003-20261208    gcc-9.5.0
nios2        randconfig-2200-20261208    gcc-11.5.0 smatch
nios2       randconfig-r2101-20261208    gcc-12.5.0 cocci
nios2       randconfig-r2104-20261208    gcc-12.5.0 cocci
nios2       randconfig-r2110-20261208    gcc-11.5.0 cocci
nios2       randconfig-r2302-20261208    gcc-11.5.0 sparse
nios2       randconfig-r2306-20261208    clang-24   sparse
nios2       randconfig-r2309-20261208    clang-24   sparse
openrisc                 allmodconfig    clang-20
openrisc                  allnoconfig    clang-24
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261208    gcc-15.3.0
openrisc     randconfig-2001-20261208    gcc-15.3.0
openrisc     randconfig-2002-20261208    gcc-15.3.0
openrisc     randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc    randconfig-r2103-20261208    gcc-12.5.0 cocci
openrisc    randconfig-r2106-20261208    gcc-12.5.0 cocci
openrisc    randconfig-r2301-20261208    gcc-12.5.0 sparse
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    clang-24
parisc                   allyesconfig    clang-17
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261208    gcc-16.2.0
parisc       randconfig-2001-20261208    gcc-16.2.0
parisc       randconfig-2002-20261208    gcc-13.5.0
parisc       randconfig-2003-20261208    gcc-13.5.0
parisc       randconfig-2200-20261208    gcc-8.5.0  smatch
parisc      randconfig-r2108-20261208    gcc-8.5.0  cocci
parisc      randconfig-r2109-20261208    gcc-8.5.0  cocci
parisc      randconfig-r2302-20261208    gcc-12.5.0 sparse
parisc      randconfig-r2304-20261208    gcc-11.5.0 sparse
parisc      randconfig-r2306-20261208    clang-24   sparse
parisc      randconfig-r2306-20261208    gcc-16.2.0 sparse
parisc64                    defconfig    clang-24
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    clang-24
powerpc             mpc5200_defconfig    clang-24
powerpc         mpc832x_rdb_defconfig    gcc-16.2.0
powerpc         mpc834x_itx_defconfig    gcc-16.2.0
powerpc              pcm030_defconfig    clang-21
powerpc              pcm030_defconfig    gcc-16.2.0
powerpc             ppa8548_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261208    clang-24
powerpc      randconfig-2001-20261208    clang-24
powerpc      randconfig-2002-20261208    clang-24
powerpc      randconfig-2003-20261208    gcc-13.5.0
powerpc      randconfig-2004-20261208    gcc-13.5.0
powerpc      randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc     randconfig-r2100-20261208    gcc-12.5.0 cocci
powerpc     randconfig-r2104-20261208    clang-24   cocci
powerpc     randconfig-r2110-20261208    gcc-8.5.0  cocci
powerpc     randconfig-r2304-20261208    gcc-8.5.0  sparse
powerpc             taishan_defconfig    clang-19
powerpc             tqm8541_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261208    clang-24
powerpc64    randconfig-2001-20261208    clang-24
powerpc64    randconfig-2002-20261208    clang-24
powerpc64    randconfig-2003-20261208    gcc-13.5.0
powerpc64    randconfig-2004-20261208    gcc-13.5.0
powerpc64    randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64   randconfig-r2101-20261208    gcc-14     cocci
powerpc64   randconfig-r2110-20261208    gcc-8.5.0  cocci
powerpc64   randconfig-r2301-20261208    gcc-11.5.0 sparse
powerpc64   randconfig-r2301-20261208    gcc-14     sparse
powerpc64   randconfig-r2301-20261208    gcc-8.5.0  sparse
powerpc64   randconfig-r2304-20261208    gcc-14     sparse
powerpc64   randconfig-r2309-20261208    gcc-13.5.0 sparse
powerpc64   randconfig-r2310-20261208    clang-24   sparse
riscv                    allmodconfig    clang-24
riscv                     allnoconfig    clang-24
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261208    clang-24
riscv        randconfig-2001-20261208    clang-24
riscv        randconfig-2002-20261208    clang-24
riscv        randconfig-2003-20261208    clang-24
riscv        randconfig-2004-20261208    clang-24
riscv        randconfig-2005-20261208    clang-24
riscv        randconfig-2006-20261208    gcc-11.5.0
riscv        randconfig-2007-20261208    gcc-11.5.0
riscv        randconfig-2200-20261208    gcc-12.5.0 smatch
riscv       randconfig-r2109-20261208    gcc-11.5.0 cocci
riscv       randconfig-r2110-20261208    gcc-12.5.0 cocci
riscv       randconfig-r2310-20261208    gcc-13.5.0 sparse
s390                     allmodconfig    clang-17
s390                      allnoconfig    clang-24
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    clang-21
s390                        defconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261208    clang-17
s390         randconfig-2001-20261208    clang-17
s390         randconfig-2002-20261208    clang-17
s390         randconfig-2003-20261208    clang-17
s390         randconfig-2004-20261208    clang-17
s390         randconfig-2005-20261208    clang-17
s390         randconfig-2006-20261208    gcc-11.5.0
s390         randconfig-2007-20261208    gcc-11.5.0
s390         randconfig-2200-20261208    clang-24   smatch
s390        randconfig-r2105-20261208    gcc-12.5.0 cocci
s390        randconfig-r2107-20261208    gcc-11.5.0 cocci
s390        randconfig-r2109-20261208    gcc-16.2.0 cocci
s390        randconfig-r2303-20261208    gcc-11.5.0 sparse
s390        randconfig-r2309-20261208    clang-24   sparse
sh                       alldefconfig    gcc-16.2.0
sh                       allmodconfig    gcc-16.2.0
sh                        allnoconfig    clang-24
sh                       allyesconfig    clang-17
sh                          defconfig    gcc-14
sh                 ecovec24_defconfig    gcc-16.2.0
sh             magicpanelr2_defconfig    gcc-16.2.0
sh           randconfig-2000-20261208    gcc-11.5.0
sh           randconfig-2001-20261208    gcc-11.5.0
sh           randconfig-2002-20261208    gcc-11.5.0
sh           randconfig-2003-20261208    gcc-11.5.0
sh           randconfig-2004-20261208    gcc-11.5.0
sh           randconfig-2005-20261208    gcc-11.5.0
sh           randconfig-2006-20261208    gcc-11.5.0
sh           randconfig-2007-20261208    gcc-11.5.0
sh           randconfig-2200-20261208    gcc-13.5.0 smatch
sh          randconfig-r2102-20261208    gcc-14     cocci
sh          randconfig-r2106-20261208    clang-18   cocci
sh          randconfig-r2107-20261208    gcc-12.5.0 cocci
sh          randconfig-r2302-20261208    gcc-14     sparse
sh          randconfig-r2305-20261208    gcc-12.5.0 sparse
sh          randconfig-r2306-20261208    gcc-13.5.0 sparse
sh                  rsk7203_defconfig    clang-21
sh           rts7751r2dplus_defconfig    gcc-16.2.0
sh                   se7206_defconfig    gcc-16.2.0
sh                   se7780_defconfig    clang-21
sh          sh7785lcr_32bit_defconfig    clang-21
sparc                     allnoconfig    clang-24
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261208    clang-20
sparc        randconfig-2001-20261208    clang-20
sparc        randconfig-2002-20261208    gcc-11.5.0
sparc        randconfig-2003-20261208    gcc-11.5.0
sparc        randconfig-2200-20261208    gcc-16.2.0 smatch
sparc       randconfig-r2103-20261208    gcc-16.2.0 cocci
sparc       randconfig-r2104-20261208    gcc-14     cocci
sparc       randconfig-r2105-20261208    gcc-12.5.0 cocci
sparc       randconfig-r2110-20261208    clang-18   cocci
sparc       randconfig-r2309-20261208    gcc-16.2.0 sparse
sparc64                  allmodconfig    clang-20
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261208    clang-20
sparc64      randconfig-2001-20261208    clang-20
sparc64      randconfig-2002-20261208    gcc-11.5.0
sparc64      randconfig-2003-20261208    gcc-11.5.0
sparc64      randconfig-2200-20261208    clang-24   smatch
sparc64     randconfig-r2104-20261208    gcc-12.5.0 cocci
sparc64     randconfig-r2111-20261208    gcc-16.2.0 cocci
um                       allmodconfig    clang-17
um                        allnoconfig    clang-24
um                       allyesconfig    gcc-16.2.0
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261208    clang-20
um           randconfig-2001-20261208    clang-20
um           randconfig-2002-20261208    gcc-11.5.0
um           randconfig-2003-20261208    gcc-11.5.0
um           randconfig-2200-20261208    gcc-14     smatch
um          randconfig-r2100-20261208    gcc-12.5.0 cocci
um          randconfig-r2100-20261208    gcc-14     cocci
um          randconfig-r2104-20261208    gcc-12.5.0 cocci
um          randconfig-r2106-20261208    gcc-8.5.0  cocci
um          randconfig-r2300-20261208    gcc-14     sparse
um          randconfig-r2305-20261208    gcc-11.5.0 sparse
um          randconfig-r2310-20261208    clang-24   sparse
um                   x86_64_defconfig    gcc-14
x86_64                   allmodconfig    clang-22
x86_64                    allnoconfig    clang-24
x86_64                   allyesconfig    clang-22
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261208    clang-22
x86_64       randconfig-2001-20261208    clang-22
x86_64       randconfig-2002-20261208    clang-22
x86_64       randconfig-2003-20261208    clang-22
x86_64       randconfig-2004-20261208    clang-22
x86_64       randconfig-2005-20261208    clang-22
x86_64       randconfig-2006-20261208    clang-22
x86_64       randconfig-2007-20261208    clang-22
x86_64       randconfig-2008-20261208    clang-22
x86_64       randconfig-2009-20261208    clang-22
x86_64       randconfig-2010-20261208    clang-22
x86_64       randconfig-2011-20261208    clang-22
x86_64       randconfig-2100-20261208    gcc-14     cocci
x86_64       randconfig-2101-20261208    gcc-14     cocci
x86_64       randconfig-2102-20261208    gcc-14     cocci
x86_64       randconfig-2103-20261208    gcc-14     cocci
x86_64       randconfig-2104-20261208    gcc-14     cocci
x86_64       randconfig-2105-20261208    gcc-14     cocci
x86_64       randconfig-2200-20261208    gcc-14     smatch
x86_64       randconfig-2300-20261208    clang-22   sparse
x86_64       randconfig-2301-20261208    clang-22   sparse
x86_64       randconfig-2302-20261208    clang-22   sparse
x86_64      randconfig-r2105-20261208    gcc-14     cocci
x86_64      randconfig-r2106-20261208    gcc-16.2.0 cocci
x86_64      randconfig-r2111-20261208    clang-18   cocci
x86_64      randconfig-r2300-20261208    gcc-11.5.0 sparse
x86_64      randconfig-r2311-20261208    gcc-16.2.0 sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa                    allnoconfig    clang-24
xtensa                   allyesconfig    clang-20
xtensa       randconfig-2000-20261208    clang-24
xtensa       randconfig-2001-20261208    clang-24
xtensa       randconfig-2002-20261208    gcc-11.5.0
xtensa       randconfig-2003-20261208    gcc-11.5.0
xtensa       randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa      randconfig-r2102-20261208    gcc-12.5.0 cocci
xtensa      randconfig-r2108-20261208    gcc-8.5.0  cocci
xtensa      randconfig-r2304-20261208    gcc-8.5.0  sparse
xtensa      randconfig-r2307-20261208    gcc-13.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
